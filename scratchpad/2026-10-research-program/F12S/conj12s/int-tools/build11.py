#!/usr/bin/env python3
"""INT11 build driver, started by build-all.sh (stdlib only). Compiles every module of $MODS from the empty ./build
in two lanes and stops at the first non-zero exit or the first "declaration uses 'sorry'".

- Module table and in-package imports exactly as int-tools/toposort.py builds them; a module is started only when
  every in-package import has compiled with exit 0.
- LOCK modules (every module not in $LIGHT): `nice -n 10 python3 -I int-tools/wrap.py timeout 900 lean -o OUT SRC`,
  only while this driver holds `flock ~/research/pr-lean.lock` (fcntl.flock on the same file), ONE acquisition per
  batch of at most 8 modules, no new module after 150 s of holding, released as soon as no LOCK module is ready.
- LIGHT modules ($LIGHT: each must be Mathlib-free by its imports, checked at the start; chosen by
  int-tools/lanes11.py from recorded peaks <= 2500 MB): outside the lock, under a systemd user scope with
  MemoryMax=3000M, same command (lowered from 3500M/3000 MB after eventeo's reset of 2026-12-24 02:15 UTC). Lane B compiles only LIGHT modules; lane A compiles LOCK modules in batches and,
  when no LOCK module is ready, a ready LIGHT module (outside the lock). At most two Lean processes at once.
- EXCL modules ($EXCL, recorded peak above 8 GB): lane B is paused and drained before the lock is taken, and the
  module is compiled alone (so the two lanes never hold more than about 11 GB together).
- One line per module in the log: name, source, sha256 prefix, exit code, UTC start-end, wall and peak RSS (from
  wrap.py), lane. At the end: the axiom check of $AXCHECK ("File:count"): every line of that log containing
  "axioms" must be "depends on axioms: [..]" with a non-empty subset of propext, Classical.choice, Quot.sound, or
  "does not depend on any axioms", and the number of lines must be the count; the three kinds are counted apart.
- SIGTERM/SIGINT: running compiles are killed by process group, nothing new starts, status 130."""
import datetime, fcntl, hashlib, os, pathlib, re, signal, subprocess, sys, threading, time
pkg = pathlib.Path.cwd()
MODS = os.environ["MODS"].split()
LIGHT = set(os.environ["LIGHT"].split())
EXCL = set(os.environ.get("EXCL", "").split())
AXCHECK = [(x.split(":")[0], int(x.split(":")[1])) for x in os.environ["AXCHECK"].split()]
LOCKFILE = os.path.expanduser(os.environ.get("B11_LOCK", "~/research/pr-lean.lock"))  # B11_LOCK: test hook only
BATCH_MAX, HOLD_MAX = 8, 150.0
LEAN = os.environ.get("B11_LEAN", "lean")
NB = int(os.environ.get("B11_LANESB", "1"))       # INT13: number of lane-B workers (default 1, as INT11/INT12)
BMEM = os.environ.get("B11_BMEM", "3000M")        # INT13: MemoryMax of each lane-B scope (default 3000M)
assert 1 <= NB <= 2, "at most two lane-B workers (with lane A, at most three Lean processes)"   # test hook only (a stub for a dry run of the scheduler); unset in a build
now = lambda: datetime.datetime.now(datetime.timezone.utc)
hms = lambda: now().strftime("%H:%M:%S")

# ---- module table (as toposort.py)
files = sorted(pkg.glob("F12S/**/*.lean")) + sorted(pkg.glob("Lumen/*.lean")) + sorted(pkg.glob("*.lean")) \
    + sorted(pkg.glob("probe-tools/*.lean")) + sorted(pkg.glob("WeylTop/**/*.lean")) + sorted(pkg.glob("F12/**/*.lean")) \
    + sorted(pkg.glob("Generated/*.lean")) + sorted(pkg.glob("R6/*.lean")) + sorted(pkg.glob("R7/*.lean")) \
    + sorted(pkg.glob("R8S/*.lean")) + sorted(pkg.glob("R8N/*.lean")) + sorted(pkg.glob("R9/*.lean")) + sorted(pkg.glob("R10/*.lean")) + sorted(pkg.glob("R11/*.lean")) + sorted(pkg.glob("R12/*.lean")) + sorted(pkg.glob("R13/*.lean")) + sorted(pkg.glob("R14/*.lean")) + sorted(pkg.glob("R15/*.lean"))
src, out = {}, {}
for f in files:
    r = f.relative_to(pkg)
    flat = r.parts[0] in ("Lumen", "probe-tools", "Generated", "R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12", "R13", "R14", "R15") or len(r.parts) == 1
    name = r.stem if flat else ".".join(r.with_suffix("").parts)
    assert name not in src, name
    src[name] = str(r)
    out[name] = f"build/{name}.olean" if flat else "build/" + "/".join(r.with_suffix("").parts) + ".olean"
imps = {n: re.findall(r"^import\s+(\S+)", (pkg / s).read_text(), re.M) for n, s in src.items()}
deps = {n: [i for i in imps[n] if i in src] for n in src}
free = {}
def isfree(n):
    if n not in free:
        free[n] = all(i in src and isfree(i) for i in imps[n])
    return free[n]
assert set(MODS) == set(src) and len(MODS) == len(set(MODS)), "MODS must list every module once"
pos = {m: i for i, m in enumerate(MODS)}
assert all(pos[d] < pos[m] for m in MODS for d in deps[m]), "MODS order violates an import"
bad = [m for m in LIGHT if m not in src or not isfree(m)]
assert not bad, ("LIGHT modules that are not Mathlib-free", bad)
assert not (LIGHT & EXCL)

print(f"build11.py start {now():%Y-%m-%dT%H:%M:%SZ} pid {os.getpid()} in {pkg}; compiler {LEAN}; lane-B workers {NB} "
      f"(MemoryMax={BMEM}); modules {len(MODS)}: "
      f"{len(MODS) - len(LIGHT)} LOCK ({len(EXCL)} EXCL), {len(LIGHT)} LIGHT", flush=True)

st = {m: None for m in MODS}        # None = waiting, "run" = running, int = exit code
INCR = os.environ.get("B11_INCREMENTAL")
if INCR:   # skip a module that the previous log has with exit 0 and the same source prefix, whose .olean exists and
           # none of whose in-package imports is recompiled (MODS is in dependency order, so imports are decided first)
    prev = {}
    for l in pathlib.Path(INCR).read_text().split("\n"):
        mm = re.match(r"=== (\S+) \(\S+, sha256 ([0-9a-f]{16})\) exit (\d+) ", l)
        if mm: prev[mm.group(1)] = (mm.group(2), int(mm.group(3)))
    nskip = 0
    for m in MODS:
        h = hashlib.sha256((pkg / src[m]).read_bytes()).hexdigest()[:16]
        if prev.get(m) == (h, 0) and os.path.exists(out[m]) and all(st[d] == 0 for d in deps[m]):
            st[m] = 0; nskip += 1
    print(f"incremental from {INCR}: {nskip} modules up to date (skipped), {len(MODS) - nskip} to compile", flush=True)
cv = threading.Condition()
stop = {"flag": False, "status": 0}
pause_b = {"flag": False}
running = {}                          # lane -> (module, Popen)
nlean = {"max": 0}
plock = threading.Lock()

def say(s):
    with plock:
        print(s, flush=True)

def ready(m):
    return st[m] is None and all(st[d] == 0 for d in deps[m])

def pick(kind):
    for m in MODS:
        if ready(m) and ((kind == "light") == (m in LIGHT)):
            return m
    return None

def compile1(m, lane):
    cmd = ["nice", "-n", "10", "python3", "-I", "int-tools/wrap.py", "timeout", "900", LEAN, "-o", out[m], src[m]]
    if m in LIGHT:
        cmd = ["systemd-run", "--user", "--scope", "--quiet", "-p", f"MemoryMax={BMEM}", "-p", "MemorySwapMax=0"] + cmd
    os.makedirs(os.path.dirname(out[m]), exist_ok=True)
    h = hashlib.sha256((pkg / src[m]).read_bytes()).hexdigest()[:16]
    t0 = hms()
    with open(f"logs-all/{m}.log", "w") as log:
        p = subprocess.Popen(cmd, stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
        with cv:
            running[lane] = (m, p)
            nlean["max"] = max(nlean["max"], len(running))
        e = p.wait()
        with cv:
            running.pop(lane, None)
    txt = pathlib.Path(f"logs-all/{m}.log").read_text(errors="replace")
    last = [l for l in txt.split("\n") if l.startswith("=== wall")]
    info = last[-1][4:] if last else "no wrap line"
    say(f"=== {m} ({src[m]}, sha256 {h}) exit {e} {t0}-{hms()} [{info}] lane {lane}")
    sorry = re.search(r"declaration uses .sorry", txt, re.I) is not None
    with cv:
        st[m] = e
        if e != 0 or sorry:
            if not stop["flag"]:
                stop["flag"] = True
                stop["status"] = e if e != 0 else 3
                say(f"--- STOP at {m}: " + ("exit %d" % e if e else "declaration uses 'sorry'"))
                for l in [l for l in txt.split("\n") if "error" in l.lower() or "sorry" in l.lower()][:5]:
                    say("    " + l)
        cv.notify_all()

def finished():
    return all(isinstance(v, int) for v in st.values())

def lane_b(name="B"):
    while True:
        with cv:
            while True:
                if stop["flag"] or all(isinstance(st[m], int) for m in LIGHT):
                    return
                m = None if pause_b["flag"] else pick("light")
                if m:
                    st[m] = "run"; break
                cv.wait(20)
        compile1(m, name)

def lane_a():
    while True:
        with cv:
            if stop["flag"] or finished():
                cv.notify_all(); return
            m = pick("lock")
            if m is None:
                m2 = pick("light")
                if m2 is None:
                    if not any(v == "run" for v in st.values()) and not finished():
                        say("--- STOP: nothing ready and nothing running (dependency deadlock)")
                        stop["flag"] = True; stop["status"] = 6; cv.notify_all(); return
                    cv.wait(20); continue
                st[m2] = "run"
        if m is None:
            compile1(m2, "A-light"); continue
        # a LOCK module is ready: one acquisition for a batch
        if m in EXCL:
            with cv:
                pause_b["flag"] = True
                while any(k.startswith("B") for k in running):
                    cv.wait(5)
            say(f"--- lane B paused for {m} (EXCL) at {hms()}")
        fd = os.open(LOCKFILE, os.O_RDWR | os.O_CREAT, 0o664)
        tw = time.monotonic(); tws = hms()
        fcntl.flock(fd, fcntl.LOCK_EX)
        th = time.monotonic()
        say(f"--- LOCK taken {hms()} (requested {tws}, waited {th - tw:.0f} s)")
        n = 0
        try:
            while n < BATCH_MAX and time.monotonic() - th < HOLD_MAX:
                with cv:
                    if stop["flag"]:
                        break
                    m = pick("lock")
                    if m is None:
                        break
                    if m in EXCL and (n > 0 or not pause_b["flag"]):
                        break                       # an EXCL module starts its own batch, with lane B paused
                    st[m] = "run"
                compile1(m, "A")
                n += 1
                if m in EXCL:
                    break
        finally:
            fcntl.flock(fd, fcntl.LOCK_UN); os.close(fd)
            say(f"--- LOCK released {hms()} after {time.monotonic() - th:.0f} s, {n} modules")
            with cv:
                if pause_b["flag"]:
                    pause_b["flag"] = False; say(f"--- lane B resumed at {hms()}")
                cv.notify_all()

def monitor():
    """every 180 s one log line with MemAvailable, the load and the running compiles (evidence if the machine resets)"""
    while True:
        try:
            ma = next(l for l in open("/proc/meminfo") if l.startswith("MemAvailable")).split()[1]
            la = open("/proc/loadavg").read().split()[:3]
            with cv:
                run = ", ".join(f"{lane}:{m}" for lane, (m, _) in running.items())
            say(f"--- monitor {hms()} MemAvailable {int(ma) // 1024} MB, load {' '.join(la)}, running [{run}]")
        except Exception as e:
            say(f"--- monitor error {e}")
        t_next = time.monotonic() + 180
        with cv:
            while time.monotonic() < t_next:
                if stop["flag"] or finished():
                    return
                cv.wait(t_next - time.monotonic())

def on_signal(sig, frame):
    stop["flag"] = True; stop["status"] = 130
    for lane, (m, p) in list(running.items()):
        try:
            os.killpg(p.pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
    say(f"--- signal {sig}: stopping, running compiles killed")
signal.signal(signal.SIGTERM, on_signal)
signal.signal(signal.SIGINT, on_signal)

if os.environ.get("B11_AXONLY"):    # test hook only: no compile, re-run the axiom check on the logs in logs-all/
    st = {m: 0 for m in MODS}
else:
    ta = threading.Thread(target=lane_a)
    tbs = [threading.Thread(target=lane_b, args=("B" if k == 0 else f"B{k + 1}",)) for k in range(NB)]
    tm = threading.Thread(target=monitor, daemon=True)
    ta.start(); [tb.start() for tb in tbs]; tm.start()
    while ta.is_alive() or any(tb.is_alive() for tb in tbs):
        ta.join(1); [tb.join(1) for tb in tbs]
ndone = sum(isinstance(v, int) for v in st.values())
print(f"files compiled: {ndone} of {len(MODS)} (at most {nlean['max']} Lean compiles at once)", flush=True)
status = stop["status"]
if status == 0 and not all(v == 0 for v in st.values()):
    status = 7
if status == 0:
    STD = {"propext", "Classical.choice", "Quot.sound"}
    for f, want in AXCHECK:
        lines = [l for l in pathlib.Path(f"logs-all/{f}.log").read_text().split("\n") if "axioms" in l]
        three = sub = none = other = 0
        for l in lines:
            m = re.search(r"depends on axioms: \[([^\]]*)\]\s*$", l)
            if m:
                ax = {a.strip() for a in m.group(1).split(",")}
                if ax == STD: three += 1
                elif ax and ax < STD: sub += 1
                else: other += 1
            elif re.search(r"does not depend on any axioms\s*$", l):
                none += 1
            else:
                other += 1
        ok = other == 0 and len(lines) == want
        print(f"--- axioms {f}: {len(lines)} lines (expected {want}): {three} exactly the three, {sub} a proper "
              f"subset, {none} no axioms, {other} other -> {'OK' if ok else 'FAILED'}")
        for l in lines:
            if not l.endswith("[propext, Classical.choice, Quot.sound]"):
                print("    " + l)
        if not ok:
            status = 4
print(f"build-all.sh end {now():%Y-%m-%dT%H:%M:%SZ} status {status}", flush=True)
sys.exit(status)
