import sys, subprocess
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/contrib-checks/pr82/B")
from certify import Dig
exe = sys.argv[1]
for m, x in [(7168, 7*13), (7168, 7*101), (7168, 3), (14336, 7*55), (28672, 7*1001), (28672, 2*9)]:
    d = Dig(m, x); K = m
    S = {}
    for p in range(2, K + 5):
        S.setdefault(d.S(p, False), []).append(p)
    best = None
    for k in range(1, K + 1):
        v = d.C(-k)
        for p in S.get(v, []):
            l = max(k, p + 3)
            if best is None or l < best[0]: best = (l, k, p)
    out = subprocess.run([exe, str(m), str(x), str(K), "0"], capture_output=True, text=True).stdout
    line = [ln for ln in out.split("\n") if ln.startswith("# min")][0]
    print(m, x, "python", best, "| C:", line)
