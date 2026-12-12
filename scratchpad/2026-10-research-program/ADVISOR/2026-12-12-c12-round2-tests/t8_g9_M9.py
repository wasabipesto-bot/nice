"""T8 (round-2 turn-2 Theorem M9): g = 9, tau = +-27 family, defined directly: 9 | m, x = 3r, gcd(x^2, m) = 9,
x^3 = p m + 27t (t = +-1).  M = m/9, h = gcd(p, 27, m).  For each digit: run = max(J(x), K(x) - 5) (true J, K).
Claim: for b > 100,001 a digit with run >= 0.798 M has x not in {3, m-3}, h != 27, and M of Type II (M = 2^s C, s >= 3,
gcd(C,6) = 1, h*C <= 216) or Type III (M = 3^f B, f >= 2, 3 does not divide B, h*B <= 108).
Mode 'range lo hi': every base with 9 | m.  Mode 'special lo hi': only bases with M of the Type II/III shape (C <= 71, B <= 108)
plus every 50th other base with 9 | m."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from math import gcd
def v(n, p):
    e = 0
    while n % p == 0: n //= p; e += 1
    return e
def classify(M, h):
    f = v(M, 3); s = v(M, 2); B = M // 3**f; C = M // 2**s
    if f == 0 and s >= 3 and C % 3 and h*C <= 216: return 'II'
    if f >= 2 and h*B <= 108: return 'III'
    return None
def family(b):
    m = b-1; out = []
    for x in range(3, m, 3):
        X = pow(x, 3, m)
        if X not in (27, m-27) or gcd(x*x, m) != 9: continue
        t = 1 if X == 27 else -1; p = (x**3 - 27*t)//m; out.append((x, t, gcd(gcd(p, 27), m)))
    return out
if __name__ == "__main__":
    mode, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    bases = digits = long_ = viol = 0; maxrun_bad = (0, None); maxrun_all = (0, None)
    for b in range(lo, hi+1):
        m = b-1
        if m % 9 or b % 5 == 1: continue
        M = m//9
        if mode == 'special':
            f = v(M, 3); s = v(M, 2)
            shaped = (f == 0 and s >= 3 and (M >> s) <= 71) or (f >= 2 and M // 3**f <= 108)
            if not shaped and (b // 9) % 50: continue
        bases += 1; L = -(-b//5)
        for x, t, h in family(b):
            digits += 1
            run = max(J(b, x, L), K(b, x, L) - 5)
            r = run / M
            if r > maxrun_all[0]: maxrun_all = (r, (b, x, h))
            if r >= 0.798:
                long_ += 1
                cl = classify(M, h)
                ok = x not in (3, m-3) and h != 27 and cl is not None
                print("LONG", b, "M", M, "x", x, "t", t, "h", h, "run/M %.3f" % r, "type", cl, "OK" if ok else ("VIOLATION" + (" (b<=100001)" if b <= 100001 else "")), flush=True)
                if not ok and b > 100001: viol += 1
            elif not (classify(M, h) or x in (3, m-3)):
                if r > maxrun_bad[0]: maxrun_bad = (r, (b, x, h))
    print(f"mode {mode} {lo}-{hi}: bases {bases}, family digits {digits}, long (>= 0.798M) {long_}, violations above 100,001: {viol}; max run/M overall {maxrun_all[0]:.3f} at {maxrun_all[1]}; max run/M among digits outside Types II/III and not 3, m-3: {maxrun_bad[0]:.3f} at {maxrun_bad[1]}")
