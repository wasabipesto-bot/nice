"""Actual words for core bases b = 8P + 1 (P prime = 1 mod 3, P >= 12500), from the definitions.
For each base: all 6 family digits (brute-force-free CRT, checked r^3 = t mod 2M), J and K of each (b-adic / long
division, check2/lib2.py), every ordered pair a != c with K(a) + J(c) >= L (end-passing), the u-range, the u that
pass the full digit-sum congruence. Words tested: the digit-sum-passing u, and the two extreme u, of every
end-passing pair. For each word: exact n^2, n^3 (big integers, own base conversion), not nice, and the collision
the proof predicts:
  omega-omega : EVERY listed segment pair (bot,top),(bot,ntop),(top,ntop),(bot,nbot) with rho <= 0.8 has
                intersecting I-restricted digit sets (I = (0.002M, 0.29M) in segment coordinates);
  R1          : if (6) fails, every triggered condition gives its collision (d <= 0.95 or >= 3.75: the segment's
                I-digits meet the resonant (m-2) segment's digits; pair with rho <= 0.72: the two I-digit sets
                meet); if (6) holds, the x-segment (a = m-2) or y-segment (c = m-2) I-digits meet the cube digits
                at k in (0.15M, 0.29M) (high end) or s in (0.15M, 0.29M) (low end).
Usage: words.py Plo Phi [stride]"""
import sys, time, os
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
from cert2_lib import sieve, family_core
from lib2 import J_of, K_of
from dc import to_digits

Plo, Phi = int(sys.argv[1]), int(sys.argv[2])
stride = int(sys.argv[3]) if len(sys.argv) > 3 else 1
ALL = len(sys.argv) > 4 and sys.argv[4] in ('all', 'six')
SIX = len(sys.argv) > 4 and sys.argv[4] == 'six'  # only R1 pairs satisfying (6)  # test p-odd pairs at forced u, ignoring the ends
t0 = time.time()
S = sieve(Phi + 1)


def dist4(x):
    x = x % 4
    return min(x, 4 - x)


st = dict(bases=0, pairs=0, pairs_podd_only=0, words=0, nice=0, digitsum_u=0, max_digitsum_per_pair=0,
          om_words=0, om_pairs_tested=0, om_fail=0, r1_words=0, r1_six=0, r1_six_fail=0, r1_viol_checks=0, r1_viol_fail=0,
          end_pair_with_peven=0)
idx = 0
for P in range(Plo, Phi):
    if not S[P] or P % 3 != 1:
        continue
    idx += 1
    if (idx - 1) % stride:
        continue
    st['bases'] += 1
    M = 2 * P; m = 4 * M; b = m + 1; L = -(-b // 5)
    fam = family_core(P)
    if ALL:
        info = {x: (t, p, None, None) for x, t, p, r in fam if p % 2 == 1}
    else:
        info = {x: (t, p, J_of(x, b, L), K_of(x, b, L)[0]) for x, t, p, r in fam}
    jlo = (2 * M) // 1000 + 1; jhi = (290 * M - 1) // 1000
    klo = (150 * M) // 1000 + 1; khi = (290 * M - 1) // 1000
    for a in info:
        for c in info:
            if a == c:
                continue
            if ALL:
                ulo = int(0.2935 * M) + 6; uhi = L - int(0.2935 * M) - 1
            else:
                Ka = info[a][3]; Jc = info[c][2]
                ulo = max(1, L - Jc); uhi = min(Ka, L - 1)
            if ulo > uhi:
                continue
            if SIX:
                if m - 2 not in (a, c):
                    continue
                hi_ = (a == m - 2)
                d_ = {"bot": Fr(-c * c, m) % 4, "nbot": Fr(c * c - 2 * a * c, m) % 4,
                      "ntop": Fr(2 * a * c - a * a, m) % 4, "top": Fr(a * a, m) % 4}
                ds_ = [d_[q] for q in (("bot", "nbot", "ntop") if hi_ else ("nbot", "ntop", "top"))]
                if not (all(Fr(95, 100) < x < Fr(375, 100) for x in ds_) and all(
                        dist4(ds_[i] - ds_[j]) > Fr(72, 100) for i in range(3) for j in range(i + 1, 3))):
                    continue
            st['pairs'] += 1
            if info[a][1] % 2 == 0 or info[c][1] % 2 == 0:
                st['end_pair_with_peven'] += 1
                print("END-PASSING PAIR WITH p EVEN", P, a, c)
            us = [u for u in range(ulo, uhi + 1)
                  if (lambda nm: (nm * nm + nm ** 3) % m == m // 2)((a * u + c * (L - u)) % m)]
            st['digitsum_u'] += len(us)
            st['max_digitsum_per_pair'] = max(st['max_digitsum_per_pair'], len(us))
            kind = "R1" if m - 2 in (a, c) else "OM"
            for u in sorted(set(us + [ulo, uhi] + ([L // 2] if ALL else []))):
                v = L - u
                n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
                d2 = to_digits(n * n, b); d3 = to_digits(n ** 3, b)
                st['words'] += 1
                if len(d2) + len(d3) == b and len(set(d2) | set(d3)) == b:
                    st['nice'] += 1; print("NICE", P, a, c, u)
                d2p = d2 + [0] * (2 * L - len(d2))

                def segdig(name):
                    if name == "bot":
                        pos = [j for j in range(jlo, jhi + 1) if j < v]
                        return {d2p[j] for j in pos}
                    if name == "nbot":
                        end = min(2 * v, L)
                        return {d2p[v + j] for j in range(jlo, jhi + 1) if v + j < end}
                    if name == "ntop":
                        st_ = max(2 * v, L)
                        return {d2p[L + v - 1 - j] for j in range(jlo, jhi + 1) if L + v - 1 - j >= st_}
                    if name == "top":
                        return {d2p[2 * L - 1 - j] for j in range(jlo, jhi + 1) if 2 * L - 1 - j >= L + v}

                def segall(name):
                    rng = {"bot": range(0, v), "top": range(L + v, 2 * L)}[name]
                    return {d2p[i] for i in rng}
                dI = {"bot": Fr(-c * c, m) % 4, "nbot": Fr(c * c - 2 * a * c, m) % 4,
                      "ntop": Fr(2 * a * c - a * a, m) % 4, "top": Fr(a * a, m) % 4}
                if kind == "OM":
                    st['om_words'] += 1
                    for p1, p2 in (("bot", "top"), ("bot", "ntop"), ("top", "ntop"), ("bot", "nbot")):
                        if dist4(dI[p1] - dI[p2]) <= Fr(4, 5):
                            st['om_pairs_tested'] += 1
                            if not (segdig(p1) & segdig(p2)):
                                st['om_fail'] += 1; print("OM-NOCOLL", P, a, c, u, p1, p2, float(dist4(dI[p1] - dI[p2])))
                else:
                    st['r1_words'] += 1
                    high = (a == m - 2)
                    res = "top" if high else "bot"
                    nonres = ("bot", "nbot", "ntop") if high else ("nbot", "ntop", "top")
                    ds = [dI[q] for q in nonres]
                    six = all(Fr(95, 100) < x < Fr(375, 100) for x in ds) and all(
                        dist4(ds[i] - ds[j]) > Fr(72, 100) for i in range(3) for j in range(i + 1, 3))
                    if six:
                        st['r1_six'] += 1
                        order = sorted(zip(ds, nonres))
                        seg = order[0][1] if high else order[1][1]   # x-segment (a = m-2) or y-segment (c = m-2)
                        if high:
                            cube = {d3[3 * L - 1 - k] for k in range(klo, khi + 1) if 3 * L - 1 - k < len(d3)}
                        else:
                            cube = {d3[s - 1] for s in range(klo, khi + 1)}
                        if not (segdig(seg) & cube):
                            st['r1_six_fail'] += 1; print("R1-BOX-NOCOLL", P, a, c, u, seg)
                    else:
                        resd = segall(res)
                        for q, x in zip(nonres, ds):
                            if x <= Fr(95, 100) or x >= Fr(375, 100):
                                st['r1_viol_checks'] += 1
                                if not (segdig(q) & resd):
                                    st['r1_viol_fail'] += 1; print("R1-CLASS0-NOCOLL", P, a, c, u, q, float(x))
                        for i in range(3):
                            for j in range(i + 1, 3):
                                if dist4(ds[i] - ds[j]) <= Fr(72, 100):
                                    st['r1_viol_checks'] += 1
                                    if not (segdig(nonres[i]) & segdig(nonres[j])):
                                        st['r1_viol_fail'] += 1; print("R1-PAIR-NOCOLL", P, a, c, u, nonres[i], nonres[j])
    if time.time() - t0 > 265:
        print("stopping early at P =", P)
        break
print("words [%d,%d) stride %d: %s; last P %d; %.1fs" % (Plo, Phi, stride, st, P, time.time() - t0))
