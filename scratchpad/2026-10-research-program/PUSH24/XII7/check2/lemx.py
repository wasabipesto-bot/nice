"""Lemma X by own definitional code: J(1)=0, K(1)=7, J(m-1)<=1, K(m-1)=7."""
import sys, os, random
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from myprobe import brute_low, brute_high, J_brute, K_brute

bad = 0; n = 0; jm = {}
for b in range(9, 1501):
    m = b - 1; L = -(-b // 5)
    r = (J_brute(b, 1, L), K_brute(b, 1, L), J_brute(b, m - 1, L), K_brute(b, m - 1, L))
    n += 1
    ok = r[0] == 0 and r[2] <= 1 and (r[1] == 7 or L - 1 < 8) and (r[3] == 7 or L - 1 < 8)
    if L - 1 >= 8 and not (r[1] == 7 and r[3] == 7): ok = False
    jm[r[2]] = jm.get(r[2], 0) + 1
    if not ok: bad += 1; print('BAD', b, r, L)
print('b = 9..1500: %d bases, %d bad; J(m-1) distribution %s' % (n, bad, jm))

def u8_collision(b, x):
    S, C = brute_high(b, x, 12)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    vals7 = S[z2:4] + C[z3:3]; vals8 = S[z2:5] + C[z3:4]
    return len(vals8) != len(set(vals8))   # repeat at u=8, so K = 7 (convention)

r = random.Random(5); bad = 0; cnt = 0
ms = [6880931, 6880943, 14287961, 14287921, 10 ** 9 + 7] + [r.randrange(10 ** 4, 10 ** 12) for _ in range(300)]
for m in ms:
    b = m + 1; cnt += 1
    S, C = brute_low(b, 1, 3); A = S[0] == C[0]
    S2, C2 = brute_low(b, m - 1, 3); B = len({S2[0], C2[0], S2[1], C2[1]}) < 4
    if not (A and B and u8_collision(b, 1) and u8_collision(b, m - 1)): bad += 1; print('BAD large', m)
print('large m: %d values, %d bad' % (cnt, bad))
