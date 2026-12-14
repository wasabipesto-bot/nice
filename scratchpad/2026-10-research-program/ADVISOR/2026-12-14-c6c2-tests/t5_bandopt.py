# From the BAND dump (occupancy of square, cube thirds 0,1,2 in 360 bins of [0,p)), find shifts (da, dc) of the
# outer-third phases a, c (middle moves by -(da+dc)) that maximise the estimated union. Estimate: per bin
# max(occupancies) (lower) and min(1, sum) (upper).
import sys
lines = open(sys.argv[1]).read().split('\n')
blocks = []; cur = None
for l in lines:
    if l.startswith('k=') and 'used:' in l: cur = {'hdr': l}; blocks.append(cur)
    if l.startswith('BAND'): cur[int(l[4])] = [float(x) for x in l.split()[1:]]
NB = 360; step = int(sys.argv[2]) if len(sys.argv) > 2 else 2
for B in blocks:
    sq, t0, t1, t2 = B[0], B[1], B[2], B[3]
    def est(da, dc):
        lo = hi = 0.0
        for i in range(NB):
            o = (sq[i], t0[(i - da) % NB], t1[(i + da + dc) % NB], t2[(i - dc) % NB])
            lo += max(o); hi += min(1.0, sum(o))
        return lo / NB, hi / NB
    base = est(0, 0)
    best = max(((est(da, dc), da, dc) for da in range(0, NB, step) for dc in range(0, NB, step)), key=lambda x: x[0][0])
    print(B['hdr'].split('|')[0].strip(), "| base est (lo,hi)", tuple(round(x, 4) for x in base), "| best", tuple(round(x, 4) for x in best[0]), "at da,dc bins", best[1], best[2])
