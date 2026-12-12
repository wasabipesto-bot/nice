"""Theorem M, measured from the definitions. For each base b = 1 mod 4 in [lo, hi), b mod 5 != 1:
family F(m) (brute force), J and K of every family digit (b-adic / long division), every ordered pair a != c
with K(a) + J(c) >= L (end-passing), every word of such a pair passing the full digit-sum congruence
n^2 + n^3 = m/2 (mod m), and a full niceness test of those words. Reports where the surviving pairs lie
relative to script-E (threshold dropped) and the parity claims.
Usage: exp_thm.py lo hi"""
import sys, os, math, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import family, J_of, K_of, in_E, v2, is_nice, family_tau

lo, hi = int(sys.argv[1]), int(sys.argv[2])
t0 = time.time()
nb = nfam = npairs = npairs_v2odd = nwords = nwords_cong = nnice = 0
viol = []
tau_mismatch = 0
for b in range(lo, hi):
    if b % 4 != 1 or b % 5 == 1 or b < 11:
        continue
    m = b - 1; M = m // 4; L = -(-b // 5)
    fam = family(b)
    if not fam:
        continue
    nb += 1
    if b <= 3000 and sorted(x for x, *_ in fam) != family_tau(b):
        tau_mismatch += 1
    nfam += len(fam)
    JK = {}
    for (x, r, t, p) in fam:
        J = J_of(x, b, L)
        K = K_of(x, b, L)[0]
        JK[x] = (J, K, t, p)
    for (a, ra, ta, pa) in fam:
        Ka = JK[a][1]
        for (c, rc, tc, pc) in fam:
            if a == c:
                continue
            Jc = JK[c][0]
            if Ka + Jc < L:
                continue
            ulo = max(1, L - Jc); uhi = min(Ka, L - 1)
            if ulo > uhi:
                continue
            npairs += 1
            e = v2(m)
            if e % 2 == 1 and e >= 3:
                npairs_v2odd += 1
            words = 0; cong = []
            for u in range(ulo, uhi + 1):
                v = L - u
                words += 1
                nm = (a * u + c * v) % m
                if (nm * nm + nm ** 3) % m == m // 2:
                    cong.append(u)
            nwords += words; nwords_cong += len(cong)
            # theorem's predicted constraints (threshold dropped): e odd, t = +-1, M in E, parity
            inE = in_E(M, threshold=False)
            par_ok = True
            if v2(M) == 1:
                par_ok = (pa % 2 == 1 and pc % 2 == 1)
            elif v2(M) >= 3:
                par_ok = (pa % 2 == 0 and pc % 2 == 0 and a != 2 and c != 2 and a != m - 2 and c != m - 2)
            tag = "inE" if inE else "NOT-in-E"
            ok = inE and par_ok and abs(ta) == 1 and abs(tc) == 1
            line = (b, M, a, c, ta, tc, pa % 2, pc % 2, Ka, Jc, L, len(cong), tag, "parity-ok" if par_ok else "PARITY-BAD")
            if cong:
                for u in cong:
                    v = L - u
                    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
                    if is_nice(n, b):
                        nnice += 1
                        print("NICE", b, a, c, u, v)
            print("PAIR", *line, "v2m=%d" % e, "survivesLemma5" if (e % 2 == 1 and e >= 3) else "killedByLemma5")
            if (e % 2 == 1 and e >= 3) and not ok:
                viol.append(line)
            if cong and not (e % 2 == 1 and e >= 3):
                print("LEMMA5-VIOLATION", line)
print("SUMMARY bases=%d famdigits=%d endpassing_pairs=%d pairs_with_v2m_odd>=3=%d words=%d words_digitsum=%d nice=%d "
      "theorem-shape violations=%d tau-def mismatches(b<=3000)=%d time=%.1fs" %
      (nb, nfam, npairs, npairs_v2odd, nwords, nwords_cong, nnice, len(viol), tau_mismatch, time.time() - t0))
for v in viol:
    print("VIOL", v)
