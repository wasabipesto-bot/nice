# Referee A, PR 338: mutants, exact integers only.
def ndig(b, n):
    c = 0
    while n: n //= b; c += 1
    return c

# M7: b = 7 in length_power, k = 3 (needs 2^3 <= b): smallest s, x on the band with (x b^s)^3 of length != 6s
b = 7
for s in range(1, 5):
    B = b**s
    bad = [x for x in range(B) if B <= 2 * x and ndig(b, (x * B)**3) != 6 * s]
    print(f"M7 b=7 s={s}: band x with cube length != 6s: {len(bad)}; first: {bad[:3]}",
          [ndig(b, (x * B)**3) for x in bad[:3]])
# k = 2 at b = 7 (2^2 <= 7): no failure expected
print("M7' b=7 k=2 failures s<=4:", sum(1 for s in range(1, 5) for x in range(7**s)
      if 7**s <= 2 * x and ndig(7, (x * 7**s)**2) != 4 * s))
# b = 8 and b = 10 at k = 3: none expected
for bb in (8, 10):
    print(f"b={bb} k=3 failures s<=3:", sum(1 for s in range(1, 4) for x in range(bb**s)
          if bb**s <= 2 * x and ndig(bb, (x * bb**s)**3) != 6 * s))

# M5: stride (b-1) p^s in place of (b-1) p^(2s): does a + stride*n stay = p^s h mod p^(2s) for all n?
for (p, Q) in [(2, 5), (2, 10), (5, 4), (3, 10), (2, 15)]:
    b = p * Q; s = b // 10; M = p**(2 * s); D5 = (b - 1) * p**s
    print(f"M5 p={p} b={b}: (b-1)p^s mod p^(2s) = {D5 % M} (nonzero => n=1 leaves the translate)")

# M4: b = 9s: #E = 2s, #W = s disjoint leaves 6s < 7s (alphabet fails); example s = 2, b = 18
s = 2; b = 9 * s; E = set(range(2 * s)); W = set(range(2 * s, 3 * s))
print("M4 b=9s: #(range b minus E u W) =", len(set(range(b)) - (E | W)), " 7s =", 7 * s)

# M1: right endpoint included: the extra point t = 199/200 gives x = 199B/200 < B, so `bounds` still holds
for (p, Q) in [(3, 10)]:
    b = p * Q; s = b // 10; B = b**s
    print("M1 x=199B/200 integer?", 199 * B % 200 == 0, " and < B:", 199 * B // 200 < B)
