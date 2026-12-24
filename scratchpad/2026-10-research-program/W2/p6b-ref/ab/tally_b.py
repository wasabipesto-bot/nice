# Final accounting of the Part B verification: every class of the referee's own enumeration (admissible 101..809,
# r with r^2(r+1) = b(b-1)/2 mod b-1) must have exactly one complete "CLASS b r ok s=.. ..s" line across the logs.
# A line counts only if newline-terminated. Also reports FAIL lines and per-log headers/summaries.
# usage: python3 -I tally_b.py LOG [LOG ...]
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, re
from collections import defaultdict
from common import roots_of, admissible
pat = re.compile(r"^CLASS (\d+) (\d+) ok s=\d+( CERTP)? \d+\.\d+s$")
where = defaultdict(list); fails = []
for lg in sys.argv[1:]:
    txt = open(lg).read(); lines = txt.split("\n")
    trunc = not txt.endswith("\n")
    if trunc:
        print(f"{lg}: last line not newline-terminated, ignored: {lines[-1][:60]!r}")
        lines = lines[:-1]
    n = 0
    for l in lines:
        mm = pat.match(l)
        if mm:
            where[(int(mm.group(1)), int(mm.group(2)))].append(lg); n += 1
        elif l.startswith("FAIL") or (l.startswith("CLASS") and " FAIL " in l):
            fails.append((lg, l))
        elif l.startswith(("mode", "SUMMARY")):
            print(f"{lg}: {l}")
    print(f"{lg}: complete ok lines {n}")
expected = [(b, r) for b in range(101, 810) if admissible(b) for r in roots_of(b)]
E = set(expected)
none = [c for c in expected if c not in where]
multi = [(c, where[c]) for c in expected if len(where.get(c, [])) > 1]
extra = [c for c in where if c not in E]
per_log = defaultdict(int)
for c in expected:
    if len(where.get(c, [])) == 1: per_log[where[c][0]] += 1
bases = sorted({b for b, r in expected})
print(f"TALLY bases {len(bases)} classes {len(expected)} exactly_one {sum(per_log.values())} none {len(none)} "
      f"more_than_one {len(multi)} not_expected {len(extra)} FAIL_lines {len(fails)}")
for lg, k in sorted(per_log.items()): print(f"  {lg}: {k}")
for c in none[:20]: print("NONE", c)
for c, l in multi[:20]: print("MULTI", c, l)
for c in extra[:20]: print("EXTRA", c)
for f in fails[:20]: print("FAIL", f)
print("(364, 264) in", where.get((364, 264)))
