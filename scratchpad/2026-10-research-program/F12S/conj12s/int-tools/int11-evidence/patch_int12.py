# one-off patch (INT12: rounds 11 and 12) of the INT11 tools; applied once with python3 -I from the package dir
import pathlib
def ed(path, pairs):
    p=pathlib.Path(path); t=p.read_text()
    for a,b in pairs:
        assert t.count(a)>=1, (path,a[:70]); t=t.replace(a,b)
    p.write_text(t)
for f in ("int-tools/toposort.py","int-tools/lanes11.py","int-tools/build11.py"):
    ed(f,[('sorted(pkg.glob("R10/*.lean"))','sorted(pkg.glob("R10/*.lean")) + sorted(pkg.glob("R11/*.lean")) + sorted(pkg.glob("R12/*.lean"))'),
          ('"R8S", "R8N", "R9", "R10")','"R8S", "R8N", "R9", "R10", "R11", "R12")')])
ed("int-tools/gen_readme12.py",[('("R6", "R7", "R8S", "R8N", "R9", "R10")','("R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12")'),
   ('''sorted(pkg.glob("R10/*.lean"))]''','''sorted(pkg.glob("R10/*.lean"))
           + sorted(pkg.glob("R11/*.lean")) + sorted(pkg.glob("R12/*.lean"))]''')])
ed("int-tools/lanes11.py",[
 ('''mods = sys.argv[2].split()''','''for fn in ("r10a-run.log", "r11a-run.log", "r12a-run.log"):   # INT12: the round 10-12 auditors' logs
    for line in (ev / fn).read_text().split("\\n"):
        m = re.match(r"(\\S+) exit 0 start \\S+ wall ([\\d.]+) s peak (\\d+) MB", line)
        if m and m.group(1) in mod and m.group(1) not in cost:
            cost[m.group(1)] = (float(m.group(2)), float(m.group(3)), fn)
mods = sys.argv[2].split()''')])
ed("int-tools/gen_build_all11.py",[
 ('''    new += r10 + ["F12S.Remaining16"]''','''    new += r10 + ["F12S.Remaining16"]
if (pkg / "R11").exists():          # INT12: rounds 11, 12 in their auditors' build orders (order.txt of each), then the stages
    ev = pkg / "int-tools/int11-evidence"
    r11 = (ev / "r11a-order.txt").read_text().split(); r12 = (ev / "r12a-order.txt").read_text().split()
    assert len(r11) == 64 and len(r12) == 89
    new += r11 + ["F12S.Remaining17"] + r12 + ["F12S.Remaining18"]'''),
 ('''if (pkg / "R10").exists():
    AX += " F12S.Remaining16:2"''','''if (pkg / "R10").exists():
    AX += " F12S.Remaining16:2"
if (pkg / "R11").exists():
    AX += " F12S.Remaining17:2 F12S.Remaining18:2"'''),
 ('''{" R10" if (pkg / "R10").exists() else ""} Lumen Generated; do''','''{" R10" if (pkg / "R10").exists() else ""}{" R11 R12" if (pkg / "R11").exists() else ""} Lumen Generated; do'''),
 ("round 10: R10/, F12S/Remaining16).","round 10: R10/, F12S/Remaining16; INT12: rounds 11, 12: R11/, R12/,\n# F12S/Remaining17, F12S/Remaining18)."),
])
