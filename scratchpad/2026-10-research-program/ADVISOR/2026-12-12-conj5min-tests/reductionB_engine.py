"""reductionB_engine: the exact limiting count map of the advisor's rational sparse root (V -> infinity).

n = R + C + H B^(m+1), B = b^V, R = (B-1)(1+B^m)/d, C = sum_i s_i(y) B^i, s_i = C_i + sum_j D_ij y_j,
y_j = b^(x_j), x_j = t_j V; H = Hc + HL*b^T with T/V -> 0 (an 'epsilon' offset, index q).
Every exponent is a 'site' (a, form): value a + sum_{j in form} t_j (in units of V), epsilon-count as tie-break.
Cut formula: at a digit position strictly inside the gap between consecutive sites, with all exponents = 0 mod P
and b^P = 1 mod d^3, the upper fraction at the gap is F = (sum of coefficients of the sites above) mod 1, and over
the gap the digits run through the orbit of F under x -> b x mod 1; if F = 0 the digit is 0 or b-1 by the sign of
the lower part (sign of the combined coefficient of the highest lower site with non-zero coefficient).
Returns, per unit V: N(t0) (exact Fractions) and the Jacobian dN/dt_j (exact), for t in the chamber of t0.
Scaled integers: t_j = tnum[j]/TS."""
from fractions import Fraction as Fr

def conv_signed(A, Bv, nb=80):
    """exact convolution of two integer lists via big-integer packing (split by sign)."""
    def pack(L):
        x = 0
        for v in reversed(L):
            x = (x << nb) | v
        return x
    out = [0] * (len(A) + len(Bv) - 1)
    Ap = [v if v > 0 else 0 for v in A]; An = [-v if v < 0 else 0 for v in A]
    Bp = [v if v > 0 else 0 for v in Bv]; Bn = [-v if v < 0 else 0 for v in Bv]
    mask = (1 << nb) - 1
    for X, Y, sg in ((Ap, Bp, 1), (An, Bn, 1), (Ap, Bn, -1), (An, Bp, -1)):
        if not any(X) or not any(Y): continue
        z = pack(X) * pack(Y)
        k = 0
        while z:
            out[k] += sg * (z & mask); z >>= nb; k += 1
    return out

def orbit_table(b, M):
    """for each numerator x mod M (x != 0): (orbit id, digit counts over the orbit, orbit length)."""
    oid = [None] * M; info = []
    for x0 in range(1, M):
        if oid[x0] is not None: continue
        orb = []; x = x0
        while oid[x] is None:
            oid[x] = len(info); orb.append(x); x = b * x % M
        cnt = [0] * b
        for x in orb: cnt[b * x // M] += 1
        info.append((cnt, len(orb)))
    return oid, info

def limiting_map(b, d, m, C, D, Hc, HL, tnum, TS, want_signs_cube=True, log=print, keep_gaps=False):
    q = len(tnum); E = q   # epsilon index
    p = b - 1
    # S columns: list of dict form->int
    S = [dict() for _ in range(m + 2)]
    for i in range(m):
        S[i][()] = C[i]
        for j in range(q):
            if D[i][j]: S[i][(j,)] = D[i][j]
    S[m + 1][()] = Hc
    if HL: S[m + 1][(E,)] = HL
    forms1 = sorted({f for col in S for f in col})
    seq = {f: [S[i].get(f, 0) for i in range(m + 2)] for f in forms1}
    # S^2 exact
    S2 = {}
    for x, f in enumerate(forms1):
        for g in forms1[x:]:
            cv = conv_signed(seq[f], seq[g])
            mult = 1 if f == g else 2
            fg = tuple(sorted(f + g))
            for a, v in enumerate(cv):
                if v: S2[(a, fg)] = S2.get((a, fg), 0) + mult * v
    S2 = {k: v for k, v in S2.items() if v}
    S2band = {}
    for (a, f), v in S2.items(): S2band.setdefault(a, []).append((f, v))
    S3cache = {}
    def S3_band(a):
        if a in S3cache: return S3cache[a]
        out = {}
        for i in range(m + 2):
            lst = S2band.get(a - i)
            if not lst: continue
            for f1, v1 in S[i].items():
                for g, v2 in lst:
                    k = tuple(sorted(f1 + g)); out[k] = out.get(k, 0) + v1 * v2
        S3cache[a] = {k: v for k, v in out.items() if v}
        return S3cache[a]
    Rn = {m + 1: 1, m: -1, 1: 1, 0: -1}           # R = Rn/d (a-index only)
    def polymul_a(P1, P2):
        out = {}
        for a1, v1 in P1.items():
            for a2, v2 in P2.items():
                out[a1 + a2] = out.get(a1 + a2, 0) + v1 * v2
        return {k: v for k, v in out.items() if v}
    R2n = polymul_a(Rn, Rn); R3n = polymul_a(R2n, Rn)
    def times_R(Pa, Sd):   # Pa: dict a->int (powers of B only), Sd: dict (a,form)->int
        out = {}
        for (a, f), v in Sd.items():
            for a1, v1 in Pa.items():
                k = (a + a1, f); out[k] = out.get(k, 0) + v1 * v
        return out
    Sd = {(i, f): v for i in range(m + 2) for f, v in S[i].items()}
    RS = times_R(Rn, Sd); R2S = times_R(R2n, Sd); RS2 = times_R(Rn, S2)
    TSv = TS
    def val(key):
        a, f = key
        return (a * TSv + sum(tnum[j] for j in f if j != E), sum(1 for j in f if j == E))
    results = {}
    # ---------- square: exact combined value * d^2 = R2n + 2 d RS + d^2 S2
    M2 = d * d
    sites2 = {}
    for a, v in R2n.items(): sites2[(a, ())] = sites2.get((a, ()), 0) + v
    for k, v in RS.items(): sites2[k] = sites2.get(k, 0) + 2 * d * v
    for k, v in S2.items(): sites2[k] = sites2.get(k, 0) + d * d * v
    # ---------- cube: * d^3 = R3n + 3 d R2S + 3 d^2 RS2 + d^3 S3 ; fractional part needs only the first three
    M3 = d ** 3
    frac3 = {}
    for a, v in R3n.items(): frac3[(a, ())] = frac3.get((a, ()), 0) + v
    for k, v in R2S.items(): frac3[k] = frac3.get(k, 0) + 3 * d * v
    for k, v in RS2.items(): frac3[k] = frac3.get(k, 0) + 3 * d * d * v
    out = {}
    for power, sites, M, exact in ((2, sites2, M2, True), (3, frac3, M3, False)):
        oid, info = orbit_table(b, M)
        keys = sorted(sites, key=val, reverse=True)
        vals = [val(k) for k in keys]
        for x in range(len(vals) - 1):
            assert vals[x] != vals[x + 1], ("tie", keys[x], keys[x + 1])
        acc = {}   # class -> [const, coef list]
        gaps = []
        F = 0; zero_len = 0; zero_gaps = []; bandsites = {}
        for x in range(len(keys) - 1):
            ku, kl = keys[x], keys[x + 1]
            F = (F + sites[ku]) % M
            L0 = vals[x][0] - vals[x + 1][0]
            if L0 == 0: continue   # epsilon gap: finite length, nothing per V
            if F:
                cls = ('o', oid[F])
            else:
                if exact:
                    y = x + 1
                    while y < len(keys) and sites[keys[y]] == 0: y += 1
                    sg = 0 if y == len(keys) else (1 if sites[keys[y]] > 0 else -1)
                    cls = ('s', sg)
                else:
                    zero_gaps.append((ku, kl, L0)); zero_len += L0
                    # resolve: sub-gaps cut by S^3 sites, sign of the highest lower site with non-zero combined coefficient
                    a_lo = kl[0]; a_hi = ku[0]
                    def comb3(k):
                        return sites.get(k, 0) + d ** 3 * S3_band(k[0]).get(k[1], 0)
                    inner = []
                    for a in range(a_lo, a_hi + 1):
                        for f in S3_band(a):
                            k = (a, f)
                            if val(k) < vals[x] and val(k) > vals[x + 1]: inner.append(k)
                    inner.sort(key=val, reverse=True)
                    chain = [ku] + inner + [kl]
                    def sign_below(k):
                        # highest site at or below k (value-wise) with non-zero combined coefficient
                        a = k[0]; vk = val(k)
                        while a >= 0:
                            cand = set(kk for kk in sites if kk[0] == a) if a not in bandsites else bandsites[a]
                            bandsites[a] = cand
                            cs = sorted((kk for kk in cand | set((a, f) for f in S3_band(a)) if val(kk) <= vk), key=val, reverse=True)
                            for kk in cs:
                                cv = comb3(kk)
                                if cv: return 1 if cv > 0 else -1
                            a -= 1; vk = (10 ** 30, 10 ** 9)
                        return 0
                    for z in range(len(chain) - 1):
                        su, sl = chain[z], chain[z + 1]
                        Lz = val(su)[0] - val(sl)[0]
                        if Lz == 0: continue
                        sg = sign_below(sl)
                        cl = ('s', sg)
                        if keep_gaps: gaps.append((val(su)[0], val(sl)[0], cl, 0))
                        ac = acc.setdefault(cl, [0, [0] * q]); ac[0] += Lz
                        for j in su[1]:
                            if j != E: ac[1][j] += 1
                        for j in sl[1]:
                            if j != E: ac[1][j] -= 1
                    continue
            if keep_gaps: gaps.append((vals[x][0], vals[x + 1][0], cls, F))
            ac = acc.setdefault(cls, [0, [0] * q])
            ac[0] += L0
            for j in ku[1]:
                if j != E: ac[1][j] += 1
            for j in kl[1]:
                if j != E: ac[1][j] -= 1
        Nv = [Fr(0)] * b; J = [[Fr(0)] * q for _ in range(b)]
        unresolved = 0
        for cls, (c0, cf) in acc.items():
            if cls[0] == 'o':
                cnt, ln = info[cls[1]]
                fr = [Fr(c, ln) for c in cnt]
            elif cls[0] == 's':
                fr = [Fr(0)] * b; fr[p if cls[1] < 0 else 0] = Fr(1)
            else:
                unresolved += c0; continue
            for c in range(b):
                if fr[c]:
                    Nv[c] += fr[c] * Fr(c0, TS)
                    for j in range(q):
                        if cf[j]: J[c][j] += fr[c] * cf[j]
        out[power] = dict(gaps=gaps, info=info, N=Nv, J=J, zero_gaps=zero_gaps, zero_len=Fr(zero_len, TS), nsites=len(keys))
        log(f"power {power}: {len(keys)} sites, F=0 gaps (resolved by sign) total length {float(Fr(zero_len, TS)):.6g} V ({len(zero_gaps)} gaps)")
    return out
