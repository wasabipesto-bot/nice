"""Referee B, PR 88: summarize ends.c output (m x J K lines with '# m=' headers)."""
import sys, math
for fn in sys.argv[1:]:
    per = {}; part = {}; cur = None; seg = "struct"; top = []; n = 0; longs = []
    for line in open(fn):
        if line.startswith("#"):
            if "random-begin" in line: seg = "random"
            else: seg = "struct"; cur = line.split()[1]
            continue
        m, x, J, K = map(int, line.split()); n += 1
        assert math.gcd(x, m) == 1
        E = -(-m // 10); e = max(J, K)
        if e >= E: longs.append((m, x, J, K))
        key = (m, seg)
        if key not in per or e > per[key][0]: per[key] = (e, x, J, K)
        part[key] = part.get(key, 0) + 1
        top.append((e / m, m, x, J, K))
        top.sort(reverse=True); top = top[:12]
    print(fn, "digits", n, "LONG UNIT ENDS (>= ceil(m/10)):", len(longs), longs[:10])
    for (m, seg), (e, x, J, K) in sorted(per.items()):
        print("  m=%d %-6s n=%6d max end %8d = %.6f m (x=%d J=%d K=%d) ; /sqrt(m) = %.2f" % (m, seg, part[(m, seg)], e, e / m, x, J, K, e / math.sqrt(m)))
    print("  top:", [(round(f, 6), m, x, J, K) for f, m, x, J, K in top])
