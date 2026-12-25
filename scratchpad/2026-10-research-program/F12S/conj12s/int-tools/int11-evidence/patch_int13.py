# one-off patch (INT13: rounds 13, 14; and later 15) of the build tools; applied once with python3 -I -B from the package dir
import pathlib
def ed(path, pairs):
    p=pathlib.Path(path); t=p.read_text()
    for a,b in pairs:
        assert t.count(a)>=1, (path,a[:70]); t=t.replace(a,b)
    p.write_text(t)
for f in ("int-tools/toposort.py","int-tools/lanes11.py","int-tools/build11.py"):
    ed(f,[('sorted(pkg.glob("R12/*.lean"))','sorted(pkg.glob("R12/*.lean")) + sorted(pkg.glob("R13/*.lean")) + sorted(pkg.glob("R14/*.lean"))\n    + sorted(pkg.glob("R15/*.lean"))'),
          ('"R10", "R11", "R12")','"R10", "R11", "R12", "R13", "R14", "R15")')])
ed("int-tools/build11.py",[
 ('''        cmd = ["systemd-run", "--user", "--scope", "--quiet", "-p", "MemoryMax=3000M", "-p", "MemorySwapMax=0"] + cmd''',
  '''        cmd = ["systemd-run", "--user", "--scope", "--quiet", "-p", f"MemoryMax={BMEM}", "-p", "MemorySwapMax=0"] + cmd'''),
 ('''LEAN = os.environ.get("B11_LEAN", "lean")''','''LEAN = os.environ.get("B11_LEAN", "lean")
NB = int(os.environ.get("B11_LANESB", "1"))       # INT13: number of lane-B workers (default 1, as INT11/INT12)
BMEM = os.environ.get("B11_BMEM", "3000M")        # INT13: MemoryMax of each lane-B scope (default 3000M)
assert 1 <= NB <= 2, "at most two lane-B workers (with lane A, at most three Lean processes)"'''),
 ('''def lane_b():
    while True:''','''def lane_b(name="B"):
    while True:'''),
 ('''        compile1(m, "B")''','''        compile1(m, name)'''),
 ('''                while "B" in running:''','''                while any(k.startswith("B") for k in running):'''),
 ('''    ta = threading.Thread(target=lane_a); tb = threading.Thread(target=lane_b)
    tm = threading.Thread(target=monitor, daemon=True)
    ta.start(); tb.start(); tm.start()
    while ta.is_alive() or tb.is_alive():
        ta.join(1); tb.join(1)''','''    ta = threading.Thread(target=lane_a)
    tbs = [threading.Thread(target=lane_b, args=("B" if k == 0 else f"B{k + 1}",)) for k in range(NB)]
    tm = threading.Thread(target=monitor, daemon=True)
    ta.start(); [tb.start() for tb in tbs]; tm.start()
    while ta.is_alive() or any(tb.is_alive() for tb in tbs):
        ta.join(1); [tb.join(1) for tb in tbs]'''),
 ('''print(f"build11.py start {now():%Y-%m-%dT%H:%M:%SZ} pid {os.getpid()} in {pkg}; compiler {LEAN}; modules {len(MODS)}: "''',
  '''print(f"build11.py start {now():%Y-%m-%dT%H:%M:%SZ} pid {os.getpid()} in {pkg}; compiler {LEAN}; lane-B workers {NB} "
      f"(MemoryMax={BMEM}); modules {len(MODS)}: "'''),
])
ed("int-tools/lanes11.py",[
 ('''for fn in ("r10a-run.log", "r11a-run.log", "r12a-run.log"):   # INT12: the round 10-12 auditors' logs''',
  '''for fn in ("r13a-krun.log", "r14a-krun.log"):   # INT13: the round 13/14 auditors' runner logs (Mathlib-free runs)
    for line in (ev / fn).read_text().split("\\n"):
        m = re.match(r"END (\\S+) exit 0 wall_s ([\\d.]+) peak_rss_MB (\\d+)", line)
        if m and m.group(1) in mod and m.group(1) not in cost:
            cost[m.group(1)] = (float(m.group(2)), float(m.group(3)), fn)
for fn in ("r10a-run.log", "r11a-run.log", "r12a-run.log", "r13a-A.run.log", "r13a-B.run.log", "r14a-A.run.log",
           "r14a-B.run.log"):   # INT12/INT13: the round 10-14 auditors' logs'''),
])
# (applied 2026-12-25 01:4x UTC; the R15 glob was first inserted on its own line, which broke the expression; corrected at once by joining it to the previous line in the three files)
