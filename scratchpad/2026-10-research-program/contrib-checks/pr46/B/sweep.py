# Referee B, PR 46 §4 (G = 2): x = m/2 + 2*eps. Test the sweep's conclusion exactly: along k = eta*(j + 4i),
# j in {3, 4}, 0 <= i <= isqrt(P) (eta = -1 low, +1 high) some cube digit D(k) equals a square digit y_p with
# 2 <= p <= E-3. Own square-digit inversion (y_p = N_p + [N_p >= sigma'], N_p an AP of step s = 4 mod m).
import math, sys

def run(e):
    m = 2 ** e; b = m + 1; P = m // 8; E = -(-m // 10); Q3 = m ** 3
    res = []
    for eps in (1, -1):
        x = m // 2 + 2 * eps
        X = x ** 3; B, s = divmod(x * x, m)
        assert s == 4
        inv4 = None
        for low in (True, False):
            thr = s if low else m - s
            off = (s - B - 1) % m if low else (B - s) % m
            hit = None
            for i in range(0, math.isqrt(P) + 1):
                for j in (3, 4):
                    k = (-(j + 4 * i)) if low else (j + 4 * i)
                    if low:
                        R = X * pow(b, k, Q3) % Q3      # D(k), k <= -1: X * b^{k} (b^{-1} mod m^3)
                    else:
                        R = X * pow(b, k, Q3) % Q3
                    y = b * R // Q3
                    if y == thr:
                        continue
                    N = y - (1 if y > thr else 0)
                    diff = (N - off) % m
                    if diff % 4:
                        continue
                    # p * 4 = diff (mod m)  ->  p = diff/4 (mod m/4); least p >= 0
                    p = (diff // 4) % (m // 4)
                    # low digit index p uses N_p = [(p+1)s - B - 1] = p*s + off ; high N_p = [B + (p-1)s] = p*s + off
                    if 2 <= p <= E - 3:
                        Q2 = m * m
                        if low:
                            ysq = b * ((Q2 - x * x) * pow(b, -(p + 1), Q2) % Q2) // Q2
                        else:
                            ysq = b * (x * x * pow(b, p - 1, Q2) % Q2) // Q2
                        assert ysq == y, (e, eps, low, p)
                        assert (low and -E <= k <= -1) or (not low and 2 <= k <= E - 5)
                        hit = (i, j, k, p, y)
                        break
                if hit:
                    break
            res.append((eps, "low" if low else "high", hit, None if not hit else round(hit[3] / P, 4)))
    return res

for e in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
    print(e, run(e))
