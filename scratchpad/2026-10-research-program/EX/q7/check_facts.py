"""Numerical sanity checks of facts used in the proof of Theorem W (EX/Q-FOURFOLD.md):
 (F1) sum_{H = h mod Q} |D(H)|^2 = 1;  (F2) sum_{H = h mod Q} |D(H) kC(H)| <= 3.5 + delta ln b;
 (F3) tail sum over |H|_lambda > M0 <= b^delta Q / M0 (M0 >= 4Q);
 (S)  #{x mod b^mu : x^2 mod b^mu in [b^mu-C+1, b^mu-1]} <= C + 2.37(1+mu ln b) b^(mu/2), C = b^(mu-delta);
 (G)  the identity G(n) = sum_H g^(H) e(H n^2/b^lambda) (spot check).
usage: python3 check_facts.py"""
import cmath, math, random
def e(x): return cmath.exp(2j*math.pi*x)
ok = True
for (b, mu, w, delta) in [(3,3,2,1),(5,2,2,1),(5,3,1,2),(7,2,2,1),(3,4,2,2)]:
    lam = mu + w; Q = b**w; Bl = b**lam; C = b**(mu-delta)
    def D(H): return sum(e(-H*c/Bl) for c in range(b**mu)) / b**mu
    def kC(H): return sum(e(H*c/Bl) for c in range(C)) / C
    worst1 = 0; worst2 = 0; worst3 = 0
    for h in range(Q):
        Hs = [h + k*Q for k in range(b**mu)]
        vals = [(H, D(H), kC(H)) for H in Hs]
        s1 = sum(abs(d)**2 for _, d, _ in vals); worst1 = max(worst1, abs(s1-1))
        s2 = sum(abs(d*c) for _, d, c in vals); worst2 = max(worst2, s2)
        for M0 in [4*Q, 6*Q, 9*Q]:
            if 2*M0 >= Bl: continue
            t = sum(abs(d*c) for H, d, c in vals if min(H % Bl, Bl - H % Bl) > M0)
            worst3 = max(worst3, t / (b**delta * Q / M0))
    bound2 = 3.5 + delta*math.log(b)
    # (S)
    M = b**mu; bad = set(range(M - C + 1, M)); cnt = sum(1 for x in range(M) if (x*x) % M in bad)
    boundS = C + 2.37*(1 + mu*math.log(b))*b**(mu/2)
    print(f"b={b} mu={mu} w={w} delta={delta}: |F1-1|max={worst1:.1e}  F2max={worst2:.3f} (bound {bound2:.3f})"
          f"  F3 ratio max={worst3:.3f} (<=1)  S: count={cnt} bound={boundS:.1f}")
    ok &= worst1 < 1e-9 and worst2 <= bound2 and worst3 <= 1 and cnt <= boundS
# (G) identity at b=5, mu=2, w=2
b, mu, w = 5, 2, 2; lam = mu + w; Q = b**w; Bl = b**lam
random.seed(1); Fv = [e(random.random()) for _ in range(Q)]
def g(m): return Fv[(m // b**mu) % Q]
gh = [sum(g(m)*e(-H*m/Bl) for m in range(Bl))/Bl for H in range(Bl)]
err = max(abs(Fv[(n*n // b**mu) % Q] - sum(gh[H]*e(H*n*n/Bl) for H in range(Bl))) for n in range(0, 300, 7))
Fh = [sum(Fv[y]*e(-h*y/Q) for y in range(Q))/Q for h in range(Q)]
err2 = max(abs(gh[H] - Fh[H % Q]*sum(e(-H*c/Bl) for c in range(b**mu))/b**mu) for H in range(Bl))
print(f"(G) max |G(n) - sum_H g^(H)e(Hn^2/b^lam)| = {err:.1e};  max |g^ - F^ D| = {err2:.1e}")
ok &= err < 1e-9 and err2 < 1e-9
print("all checks passed" if ok else "CHECK FAILED")
