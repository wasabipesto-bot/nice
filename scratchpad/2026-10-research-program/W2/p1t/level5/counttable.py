# counttable.py (W2/P1T level 5): level 5 and level 6 from the exact class tallies (mtree "ALL" lines) on file.
import sys, re
rows = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'b=(\d+) i=(\d+) ALL N=(\d+) S=(\d+) ratio=([\d.]+) excess=(-?\d+)', line)
        if m:
            b, i = int(m.group(1)), int(m.group(2))
            if i in (5, 6): rows[(b, i)] = (int(m.group(3)), int(m.group(4)), m.group(5), int(m.group(6)))
print("| b | q | level | T_i | T_{i+1} | ratio T_{i+1}/((b−2i)T_i) | margin b(1 − ratio) | (b − 2i)T_i − T_{i+1} |")
print("|---|---|---|---|---|---|---|---|")
for (b, i) in sorted(rows):
    N, S, r, ex = rows[(b, i)]
    print(f"| {b} | {b//2} | {i} | {N} | {S} | {r} | {b*(1-float(r)):.3f} | {-ex} |")
