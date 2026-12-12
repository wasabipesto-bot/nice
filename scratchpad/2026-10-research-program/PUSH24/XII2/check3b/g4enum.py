"""G4' (gcd(x^2,m)=4, x^3 = tau mod m, tau in +-8..+-32, x not in F) and F pairs, not both in F, from the definitions.
End-passing pairs, digit-sum survivors: v2(m) must be odd >= 3 (Prop. G4'-5); none nice; and for every end-passing
word (high m/2 +- 2, low m - 2) with v2(m) = 3, M >= 526: the Lemma H(d) collision (n^2's top digit = a low digit).
Usage: g4enum.py lo hi"""
import sys, math, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2b')
from lib2 import J_of, K_of, v2, family
from dc import to_digits
lo, hi = int(sys.argv[1]), int(sys.argv[2])
t0 = time.time()
st = dict(bases=0, pairs=0, words=0, surv=0, surv_bad_v2=0, nice=0, Hwords=0, Hfail=0, Hpairs=0, other_orient=0)
for b in range(lo, hi):
    m = b - 1
    if m % 4 or b % 5 == 1 or b < 11: continue
    M = m // 4; L = -(-b // 5)
    F = set(x for x, r, t, p in family(b))
    G = set()
    for x in range(1, m):
        if math.gcd(x * x, m) == 4 and x not in F:
            c3 = x ** 3 % m
            if any((c3 - tau) % m == 0 for tau in (8, -8, 16, -16, 24, -24, 32, -32)):
                G.add(x)
    if not G: continue
    st['bases'] += 1
    digs = G | F
    JK = {x: (J_of(x, b, L), K_of(x, b, L)[0]) for x in digs}
    for a in digs:
        for c in digs:
            if a == c or (a in F and c in F): continue
            ulo = max(1, L - JK[c][0]); uhi = min(JK[a][1], L - 1)
            if ulo > uhi: continue
            st['pairs'] += 1
            isH = (c == m - 2 and a in (m // 2 + 2, m // 2 - 2))
            if a == m - 2 and c in (m // 2 + 2, m // 2 - 2): st['other_orient'] += 1; print("OTHER-ORIENT", b, a, c)
            if isH and v2(m) == 3 and M >= 526: st['Hpairs'] += 1
            for u in range(ulo, uhi + 1):
                v = L - u; st['words'] += 1
                nm = (a * u + c * v) % m
                ds = (nm * nm + nm ** 3) % m == m // 2
                if isH and v2(m) == 3 and M >= 526:
                    st['Hwords'] += 1
                    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
                    d2 = to_digits(n * n, b)
                    top = d2[-1] if len(d2) == 2 * L else None
                    if top is None or top not in d2[1:v]:
                        st['Hfail'] += 1; print("H-NOCOLL", b, a, c, u, top)
                if ds:
                    st['surv'] += 1
                    e = v2(m)
                    if a % 2 == 0 and c % 2 == 0 and not (e % 2 == 1 and e >= 3):
                        st['surv_bad_v2'] += 1; print("LEMMA5-VIOL", b, a, c, u)
                    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
                    d2 = to_digits(n * n, b); d3 = to_digits(n ** 3, b)
                    if len(d2) + len(d3) == b and len(set(d2) | set(d3)) == b:
                        st['nice'] += 1; print("NICE", b, a, c, u)
    if time.time() - t0 > 270:
        print("stopped at", b); break
print("G4' [%d,%d): %s; %.1fs" % (lo, hi, st, time.time() - t0))
