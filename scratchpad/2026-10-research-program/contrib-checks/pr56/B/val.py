# validate ends9 (C) against the exact long-division definitions (truth_pr46.py, our pr46 referee code)
import sys, subprocess
sys.path.insert(0, '.')
from truth_pr46 import J, K
for i in range(1, int(sys.argv[1]) + 1):
    m = 9 << i; b = m + 1
    out = subprocess.run(['./ends9', str(i)], capture_output=True, text=True, env={'DUMP': '1'}).stdout
    got = {}
    for ln in out.splitlines():
        if ln.startswith('D '):
            _, x, j, k = ln.split(); got[int(x)] = (int(j), int(k))
    bad = sum(1 for x in range(1, m) if got.get(x) != (J(x, b), K(x, b)))
    print('i', i, 'm', m, 'digits', len(got), 'mismatches', bad, flush=True)
