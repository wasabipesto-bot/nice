# Recompute the forced exponent/prime ranges of every shape in 16e6 < m < 9e12 (exact integers).
lo, hi = 16_000_000, 9 * 10**12
def exps(c, b):
    r = [i for i in range(0, 200) if lo < c * b**i < hi]; return (min(r), max(r))
rows = {  # shape: (c, base, recorded range)
  '2^i (C12.37, i>=24)': (1, 2, (24, None)), '3*2^i (C12.41, i>=23)': (3, 2, (23, None)),
  '7*2^i (C12.58, 22<=i<=43)': (7, 2, (22, 43)), '3^e (C12.35, e>=16)': (1, 3, (16, None)),
  '4*3^j (C12.38, j>=14)': (4, 3, (14, None)), '9*2^i (C12.40, 21<=i<=57)': (9, 2, (21, 57))}
for k, (c, b, (rl, rh)) in rows.items():
    a, z = exps(c, b); ok = a >= rl and (rh is None or z <= rh)
    print(f'{k}: forced {a}..{z}  inside record: {ok}')
for g, P0 in [(3, 3_700_000), (4, 4_000_000), (8, 2_000_000), (9, 1_000_000)]:
    Pmin = lo // g + 1
    print(f'{g}P: forced P >= {Pmin}  (record P >= {P0}): {Pmin >= P0}')
print('3P also >= 631 (C12.15E):', lo // 3 + 1 >= 631)
sm = sorted(2**i * 3**j for i in range(3, 60) for j in range(3, 40) if lo < 2**i * 3**j < hi)
print('2^i3^j, i,j>=3 in range:', len(sm), 'max', sm[-1], '< 1e16:', sm[-1] < 10**16)
print('2^i*3^k with i=1 (≡2 mod 4):', all((2 * 3**k) % 4 == 2 for k in range(60)))
