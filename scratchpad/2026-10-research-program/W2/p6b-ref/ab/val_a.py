# Validate the referee's Part A tau check on classes of the author's test output (TEST lines: b, r, alt list).
# usage: python3 -I val_a.py TESTFILE b1 b2 ...   (for each listed b: run tau_check with the recorded alternatives,
# and once with defaults only to show where the default layout fails); also timing per class.
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, time, ast
from common import interval
from verify_a import tau_check

want = set(map(int, sys.argv[2:]))
for line in open(sys.argv[1]):
    if not line.startswith("TEST"):
        continue
    f = dict(x.split("=", 1) for x in line.split()[1:6])
    b, r = int(f["b"]), int(f["r"])
    if b not in want:
        continue
    alt = dict(ast.literal_eval(line.split("alt=", 1)[1].strip()))
    K, lo, hi = interval(b)
    t0 = time.time(); e1 = tau_check(b, r, K, lo, hi, alt); t1 = time.time()
    e2 = tau_check(b, r, K, lo, hi, {}) if alt else "(no alternatives recorded)"
    print(f"b={b} K={K} r={r} alt={alt} with_alt={'PASS' if e1 is None else e1} ({t1 - t0:.2f}s) "
          f"defaults_only={'PASS' if e2 is None else e2}", flush=True)
