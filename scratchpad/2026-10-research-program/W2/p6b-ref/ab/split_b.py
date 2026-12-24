# After the reboot: list the Part B classes that still need a complete run, split them into NPROC base ranges of equal
# estimated weight (m^4 per class), write one spec file per range. A class counts as done only if a cut log has a
# complete line "CLASS b r ok s=<int>[ CERTP] <float>s" (terminated by a newline).
# usage: python3 -I split_b.py NPROC OUTPREFIX LOG [LOG ...]
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, re
from common import roots_of, admissible
nproc, pref, logs = int(sys.argv[1]), sys.argv[2], sys.argv[3:]
pat = re.compile(r"^CLASS (\d+) (\d+) ok s=\d+( CERTP)? \d+\.\d+s$")
done = {}
for lg in logs:
    txt = open(lg).read()
    lines = txt.split("\n")
    if not txt.endswith("\n"):
        lines = lines[:-1]          # a truncated last line does not count
    for l in lines:
        mm = pat.match(l)
        if mm:
            done[(int(mm.group(1)), int(mm.group(2)))] = lg
expected = [(b, r) for b in range(101, 810) if admissible(b) for r in roots_of(b)]
todo = [c for c in expected if c not in done]
extra_done = [c for c in done if c not in set(expected)]
print(f"expected {len(expected)} done_in_cut_logs {len(done)} (not expected: {len(extra_done)}) todo {len(todo)}")
w = [(b - 1) ** 4 for b, r in todo]; tot = sum(w)
groups, acc, g = [[] for _ in range(nproc)], 0, 0
for (c, x) in zip(todo, w):
    # never split one base across two groups
    if acc >= tot * (g + 1) / nproc and g < nproc - 1 and groups[g] and groups[g][-1][0] != c[0]:
        g += 1
    groups[g].append(c); acc += x
for i, gr in enumerate(groups):
    lo, hi = gr[0][0], gr[-1][0]
    open(f"{pref}{i + 1}.spec", "w").write("".join(f"{b} {r}\n" for b, r in gr))
    print(f"group {i + 1}: bases {lo}-{hi} classes {len(gr)} weight {sum((b - 1) ** 4 for b, r in gr) / tot:.3f} "
          f"spec {pref}{i + 1}.spec")
open(f"{pref}done_cut1.txt", "w").write("".join(f"{b} {r} {done[(b, r)]}\n" for b, r in sorted(done)))
