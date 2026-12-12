"""t5: advisor's column predictions (5), (6), (7) in base 8, the configuration of t3 (m columns, one offset x).
Square: in columns i and m+i, at offset y, digit = [2 c_i(y)]_p if nonzero mod p; else p on (x, 2x), 0 elsewhere.
Cube: in columns i, m+i, 2m+i, any window of p consecutive digits = {0..p} minus {p - a}, a = mult*(c_{i-1}-c_i) mod p
(mult 3, 6, 3), unless a = 0. c_i(y) = C_i + D_i (y > x) or C_i + D_{i-1} (y < x)."""
import sys
b = 8; p = 7; P = 49
m, Vm, xm = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
V = Vm * P; B = b ** V; x = xm * P
R = (B - 1) * (1 + B ** m) // p
Cs = [100 * p + i for i in range(m)]; Ds = [-100 * p + i * i for i in range(m)]
C = sum(Cs[i] * B ** i for i in range(m)) + b ** x * sum(Ds[i] * B ** i for i in range(m))
n = R + C + B ** (m + 1)
s2 = format(n * n, 'o')[::-1]; s3 = format(n ** 3, 'o')[::-1]   # s[i] = digit i
def c(i, y):
    if i < 0 or i >= m: return 0
    D = Ds[i] if y > x else (Ds[i - 1] if i >= 1 else 0)
    return (Cs[i] + D) % p
margin = 3 * P
ys = [y for y in range(margin, V - margin, 37) if all(abs(y - t) > margin for t in (x, 2 * x, 3 * x))]
ok2 = bad2 = 0; badlist = []
for band in (0, m):
    for i in range(1, m - 1):
        for y in ys:
            r = (2 * c(i, y)) % p
            if r:
                want = r
            else:
                want = p if x < y < 2 * x else 0
            got = int(s2[(band + i) * V + y])
            if got == want: ok2 += 1
            else:
                bad2 += 1
                if len(badlist) < 6: badlist.append((band, i, y, got, want))
print(f"square: {ok2} agree, {bad2} disagree; first disagreements (band,i,y,got,want): {badlist}")
ok3 = bad3 = skip = 0; badlist = []
for band, mult in ((0, 3), (m, 6), (2 * m, 3)):
    for i in range(1, m - 1):
        for y in ys:
            if y + p >= V - margin: continue
            a = (mult * (c(i - 1, y) - c(i, y))) % p
            if a == 0: skip += 1; continue
            pos = (band + i) * V + y
            win = sorted(int(ch) for ch in s3[pos:pos + p])
            want = sorted(set(range(p + 1)) - {p - a})
            if win == want: ok3 += 1
            else:
                bad3 += 1
                if len(badlist) < 6: badlist.append((band, i, y, win, want))
print(f"cube: {ok3} agree, {bad3} disagree, {skip} skipped (a = 0); first disagreements: {badlist}")
# per-column breakdown
import collections
agg = collections.Counter()
for band in (0, m):
    for i in range(1, m - 1):
        for y in ys:
            r = (2 * c(i, y)) % p
            want = r if r else (p if x < y < 2 * x else 0)
            agg[(band, i, y < x, int(s2[(band + i) * V + y]) == want)] += 1
for k in sorted(agg): print("square", k, agg[k])
agg = collections.Counter()
for band, mult in ((0, 3), (m, 6), (2 * m, 3)):
    for i in range(1, m - 1):
        for y in ys:
            if y + p >= V - margin: continue
            a = (mult * (c(i - 1, y) - c(i, y))) % p
            if a == 0: continue
            pos = (band + i) * V + y
            win = sorted(int(ch) for ch in s3[pos:pos + p])
            agg[(band, i, win == sorted(set(range(p + 1)) - {p - a}))] += 1
for k in sorted(agg): print("cube", k, agg[k])
