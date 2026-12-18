import sys, math
# control: long ends (>= ceil(m/10)) of g=9 digits in the data, by H = part of m prime to 6
cnt = {}; tot = 0; g9 = 0
for line in open(sys.argv[1]):
    p = line.split()
    if len(p) < 5 or p[0] != 'E': continue
    b, x = int(p[1]), int(p[2]); m = b - 1; tot += 1
    if math.gcd(x * x, m) != 9: continue
    g9 += 1
    H = m
    while H % 2 == 0: H //= 2
    while H % 3 == 0: H //= 3
    key = 'H=1' if H == 1 else ('H>=7' if H >= 7 else 'H=5')
    cnt.setdefault(key, []).append((b, x, p[3], int(p[4])))
print('lines', tot, 'g=9 lines', g9)
for k, v in cnt.items():
    print(k, len(v), v[:8], 'max m with long g=9 end:', max(b for b, *_ in v) - 1)
