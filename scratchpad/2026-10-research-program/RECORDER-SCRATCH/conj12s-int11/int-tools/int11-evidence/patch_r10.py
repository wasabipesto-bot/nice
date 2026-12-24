# one-off patch (INT11, stage 16 / round 10) of the INT11 tools; applied once with python3 -I from the package dir
import pathlib
def ed(path, pairs):
    p=pathlib.Path(path); t=p.read_text()
    for a,b in pairs:
        assert t.count(a)>=1, (path,a[:70]); t=t.replace(a,b)
    p.write_text(t)
for f in ("int-tools/toposort.py","int-tools/lanes11.py","int-tools/build11.py"):
    ed(f,[('sorted(pkg.glob("R9/*.lean"))','sorted(pkg.glob("R9/*.lean")) + sorted(pkg.glob("R10/*.lean"))'),
          ('"R8S", "R8N", "R9")','"R8S", "R8N", "R9", "R10")')])
ed("int-tools/gen_readme12.py",[('("R6", "R7", "R8S", "R8N", "R9")','("R6", "R7", "R8S", "R8N", "R9", "R10")'),
   ('''           + sorted(pkg.glob("R9/*.lean"))]''','''           + sorted(pkg.glob("R9/*.lean")) + sorted(pkg.glob("R10/*.lean"))]''')])
ed("int-tools/gen_build_all11.py",[
 ('''    new += [m for m in r9 if m not in checks9] + ["F12S.Remaining15"] + checks9''',
  '''    new += [m for m in r9 if m not in checks9] + ["F12S.Remaining15"] + checks9
if (pkg / "R10").exists():          # round 10 (stage 16): section A order of R10/MANIFEST-R10.txt, then Remaining16
    r10 = re.findall(r"^(R10\\w+) \\| ", (pkg / "R10/MANIFEST-R10.txt").read_text().split("## A'.")[0], re.M)
    assert len(r10) == 36
    new += r10 + ["F12S.Remaining16"]'''),
 ('''    AX += " F12S.Remaining15:2 R9CheckM3:1 R9CheckAllA:35 R9CheckL11:4"''',
  '''    AX += " F12S.Remaining15:2 R9CheckM3:1 R9CheckAllA:35 R9CheckL11:4"
if (pkg / "R10").exists():
    AX += " F12S.Remaining16:2"'''),
 ('''for d in R6 R7 R8S{" R8N R9" if R9 else ""} Lumen Generated; do''','''for d in R6 R7 R8S{" R8N R9" if R9 else ""}{" R10" if (pkg / "R10").exists() else ""} Lumen Generated; do'''),
 ("round 9: R9/, the\n# track-N modules it imports in R8N/, F12S/Remaining15).","round 9: R9/, the\n# track-N modules it imports in R8N/, F12S/Remaining15; round 10: R10/, F12S/Remaining16)."),
])

# --- part 2: incremental mode (B11_INCREMENTAL=<log of record>), used once for stage 16
ed("int-tools/gen_build_all11.py",[
 ('''rm -rf build logs-all
mkdir -p build logs-all
exec > >(tee build-all.log) 2>&1''',
  '''if [ -n "$B11_INCREMENTAL" ]; then   # incremental (not a run of record): keep build/, log to build-incr.log
  mkdir -p build logs-all; exec > >(tee -a build-incr.log) 2>&1
else
  rm -rf build logs-all
  mkdir -p build logs-all
  exec > >(tee build-all.log) 2>&1
fi'''),
 ("# Usage (in the package directory on eventeo, default ~/research/f12s-int11; override with INTDIR=...):",
  "# Incremental (NOT a run of record): B11_INCREMENTAL=<log of a previous run> keeps build/ and skips a module when that log has\n"
  "# it with exit 0 and the same source sha256 prefix, its .olean exists, and none of its in-package imports is recompiled.\n"
  "# Usage (in the package directory on eventeo, default ~/research/f12s-int11; override with INTDIR=...):"),
])
ed("int-tools/build11.py",[
 ('''st = {m: None for m in MODS}        # None = waiting, "run" = running, int = exit code''',
  '''st = {m: None for m in MODS}        # None = waiting, "run" = running, int = exit code
INCR = os.environ.get("B11_INCREMENTAL")
if INCR:   # skip a module that the previous log has with exit 0 and the same source prefix, whose .olean exists and
           # none of whose in-package imports is recompiled (MODS is in dependency order, so imports are decided first)
    prev = {}
    for l in pathlib.Path(INCR).read_text().split("\\n"):
        mm = re.match(r"=== (\\S+) \\(\\S+, sha256 ([0-9a-f]{16})\\) exit (\\d+) ", l)
        if mm: prev[mm.group(1)] = (mm.group(2), int(mm.group(3)))
    nskip = 0
    for m in MODS:
        h = hashlib.sha256((pkg / src[m]).read_bytes()).hexdigest()[:16]
        if prev.get(m) == (h, 0) and os.path.exists(out[m]) and all(st[d] == 0 for d in deps[m]):
            st[m] = 0; nskip += 1
    print(f"incremental from {INCR}: {nskip} modules up to date (skipped), {len(MODS) - nskip} to compile", flush=True)'''),
])
