# Referee A, PR 268: exact constants (own code, from the Lean definitions as read).
# coeff n M = constant n n + (4n+1)*stepSize n M*coarse n n
#   stepSize a M = 2a(M+1); coarse n a = (2+4*9^(n+1))*a; constant n a = max(rateK n, 10*coarse n a)
#   rateK n = 3n(AvoidC n + 1) + 4n^2(9^(n+1) + n + 1)
#   AvoidC n = (8((3/2)^(2(n+1)) - 1)*2(n+1) + 4 + cost n n)*(4/3)^(2n+1), cost n f = n*n + 5nf + 2n + 1
from fractions import Fraction as F
import sys
sys.set_int_max_str_digits(0)

def coeff(n, M=4):
    cost = n*n + 5*n*n + 2*n + 1
    avoid = (8*(F(3, 2)**(2*(n+1)) - 1)*(2*(n+1)) + 4 + cost)*F(4, 3)**(2*n+1)
    rate = 3*n*(avoid + 1) + 4*n*n*(9**(n+1) + n + 1)
    coarse = (2 + 4*9**(n+1))*n
    step = 2*n*(M+1)
    return max(rate, 10*coarse) + (4*n+1)*step*coarse, rate, 10*coarse

def block(a):
    return (a+1)*((a+1)**2 + a + 2) + a + 10

def log10_frac(x):
    q = x.numerator // x.denominator
    s = str(q)
    return len(s) - 1 + float('0.' + s[:15]) * 10 / 10 if False else (len(s) - 1, s[:8])

for n in (1, 2, 13, 800, 1129):
    C, rate, tenc = coeff(n)
    X = 100*C
    ip = X.numerator // X.denominator
    print(f"n={n}: rateK>10coarse? {rate > tenc}; floor(100C) has {len(str(ip))} digits, leading {str(ip)[:10]}")
    print(f"   C >= 640 n^3: {C >= 640*n**3}; C >= stepSize(n,4)=10n: {C >= 10*n}; Taylor share (4n+1)10n*coarse/C = {float(((4*n+1)*10*n*(2+4*9**(n+1))*n)/C):.6f}")
    if n <= 2:
        print(f"   C exact = {C} (float {float(C):.6g})")

# Ready p H L : 10000*H*L <= log p, from 100*C <= log p (the `ready` step), both rows
for a, H, n in [(8, 1, 800)] + [(a, a+1, block(a)) for a in range(0, 10)]:
    L = 9*(800+46) if n == 800 else (a+1)*(n+46)
    C = coeff(n)[0]
    ok1 = H*L <= n*n*(n+46)
    ok2 = 10000*H*L <= 100*C
    print(f"row a={a} n={n} H={H} L={L}: HL<=n^2(n+46) {ok1}; 10000HL <= 100C {ok2}; ratio 100C/(10000HL) ~ 10^{len(str((100*C/(10000*H*L)).numerator//(100*C/(10000*H*L)).denominator))-1}")

# arithmetic of `ready`: 10000 n^2 (n+46) <= 64000 n^3 for n >= 10 (fails at n = 8)
print("ready poly: smallest n with 10000*(n+46) <= 64000 n:", min(n for n in range(1, 100) if 10000*(n+46) <= 64000*n))
# `geometric`: 16 n^2 <= 9^(n+1), all n up to 2000
print("geometric holds n<=2000:", all(16*n*n <= 9**(n+1) for n in range(0, 2001)))
# scale: 1 + X/5 >= 32 at X = 160 ; exponent sum
print("scale: 1+160/5 =", 1 + F(160, 5), "; 26/100+2/5+34/100 =", F(26, 100) + F(2, 5) + F(34, 100))
# scale_dev: 4K <= 1 + 34X/100 from K <= X/100 and X >= 0
print("scale_dev slack: 34/100 - 4/100 =", F(34, 100) - F(4, 100))
# Family.room with N=1, D=7614: 204000 <= log p and 2000*7614 <= d0 ; d0 >= 801?
print("fixed: 2000*1*7614 =", 2000*7614, ">= 801:", 2000*7614 >= 801)
for a in range(0, 4):
    n = block(a); D = (a+1)*(n+46)
    print(f"growing a={a}: n={n}, 2000(a+1)D = {2000*(a+1)*D} >= n+1 = {n+1}")
