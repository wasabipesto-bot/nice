"""Referee B, PR 82: cube-cube collision search for digits with small tau = x^3 mods m.
I(k) = tau*binom(k,2) + P*k (mod m) with X = P*m + tau; label(k) = I(k) + small correction, so a pair k, k-delta
with I(k) - I(k-delta) = j (|j| <= 3) is a candidate; I(k)-I(k-delta) = delta*tau*k - delta*tau*(delta+1)/2 + delta*P.
Every candidate is checked by C(k) == C(k-delta) from the definition (modular powers)."""
import sys, math
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/contrib-checks/pr82/B")
from certify import Dig
def search(i, x, hi, dmax=200000, lim=None):
    m = 7 << i; d = Dig(m, x); E = lim or -(-9 * m // 100)
    tau = d.X % m
    if tau > m // 2: tau -= m
    P = (d.X - tau) // m
    lo_k, hi_k = (2, E - 5) if hi else (-E, -1)
    for delta in range(1, dmax):
        a = delta * tau % m
        g = math.gcd(a, m)
        for j in range(-3, 4):
            rhs = (j + delta * tau * (delta + 1) // 2 - delta * P) % m
            if rhs % g: continue
            mg = m // g
            k0 = (rhs // g) * pow(a // g, -1, mg) % mg if mg > 1 else 0
            # smallest k >= lo_k + delta in class k0 mod mg
            start = lo_k + delta
            k = start + ((k0 - start) % mg)
            cnt = 0
            while k <= hi_k and cnt < 50:
                if d.C(k) == d.C(k - delta):
                    return (k - delta, k, d.C(k), tau, delta)
                k += mg; cnt += 1
    return None
if __name__ == "__main__":
    i, x, hi = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3] == "hi"
    lim = int(sys.argv[4]) if len(sys.argv) > 4 else None
    r = search(i, x, hi, lim=lim)
    print(i, x, "hi" if hi else "lo", "->", r, flush=True)
