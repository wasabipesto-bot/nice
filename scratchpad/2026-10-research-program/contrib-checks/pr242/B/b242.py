"""Referee B, PR 242: exact checks rebuilt from the recorded definitions (C4.47 shift/digit/path/fresh/used/spare,
bin-signs offset/available, C4.51 rate/under/run, C4.47 odds/draw for the killed draw, C4.49 roll for the proposal).
Standard library only. Memory is bounded by the leaf guard MAXLEAVES (no leaf is stored)."""
import sys, json
from fractions import Fraction as F
from itertools import product

MAXLEAVES = 1_000_000


def E(i, eta, const=4, mode="pow"):
    g = (F(3, 2) ** i - 1) if mode == "pow" else F(i)  # mode "lin": (3/2)^i replaced by 1+i
    return const * g * eta


class Proc:
    def __init__(s, p, R, m, x, w, k, mut=()):
        s.p, s.R, s.m, s.x, s.w, s.k, s.mut = p, R, m, tuple(x), tuple(w), k, set(mut)
        s.B = p * R
        s.r2 = len(x)

    def avail(s, c):
        if "zero" in s.mut:
            return s.p
        return s.p - (1 if c == 0 else 0)

    def digit(s, w, j):
        return (w // s.B ** j) % s.B

    def shift(s, w, j, a):
        return (w + s.B ** j * s.R ** (s.m - j) * a) % s.B ** s.m

    def letter(s, v, j):  # path x v j
        if j < s.r2:
            return s.x[j]
        q = j - s.r2
        return s.digit(v[0] if q % 2 == 0 else v[1], q // 2)

    def hist(s, v, n):
        return [s.letter(v, j) for j in range(n)]

    def used(s, h, c):
        return sum(1 for z in h if z % s.R == c)

    def fresh(s, h, z):
        return z != 0 and z not in h

    def spare(s, h, c):  # filter of the bin by fresh, counted directly
        return sum(1 for z in range(s.B) if z % s.R == c and s.fresh(h, z))

    def rate(s, h, z, square_hist=None):
        c = z % s.R
        if not s.fresh(h, z):
            return F(0)
        q = s.used(square_hist if square_hist is not None else h, c)
        if "after" in s.mut:
            q += 1
        den = max(0, s.avail(c) - q)
        return F(s.p, den) if den > 0 else F(0)

    def odds(s, h, z):
        c = z % s.R
        q = s.used(h, c)
        if not s.fresh(h, z) or not (q < s.p // 2):
            return F(0)
        den = max(0, s.avail(c) - q)
        return F(s.p, den) if den > 0 else F(0)

    def under(s, h):
        return all(s.used(h, c) <= s.p // 2 for c in range(s.R))


def legal(h):
    return all(z != 0 for z in h) and len(set(h)) == len(h)


def run_case(name, p, R, m, x, w, k, l, u=None, D=None, mut=(), expect_balanced=True):
    P = Proc(p, R, m, x, w, k, mut)
    t = 2 * l
    j0 = P.r2 + 2 * k
    h0 = P.hist(w, j0)
    assert k + l <= m
    if p ** t > MAXLEAVES:
        return {"case": name, "skipped": "too many leaves"}
    spares = [P.spare(h0, c) for c in range(R)]
    if u is None:
        u = 1 - F(j0, P.B)  # lambda_j at the starting depth: 2j letters, b = pR
    devs = [abs(F(sp, p) - u) for sp in spares]
    if D is None:
        D = max(devs)
    bal = legal(h0) and F(3, 4) <= u <= 1 and D <= F(1, 10) and 20 * t <= 3 * p and all(dv <= D for dv in devs)
    eta = D + F(t, p)
    out = {"case": name, "p": p, "R": R, "m": m, "k": k, "l": l, "hist_len": j0, "spares": spares, "u": str(u),
           "D": str(D), "eta": str(eta), "balanced": bal, "mut": sorted(mut)}
    cls = {"legal": 0, "zero": 0, "repeat": 0}
    viol = {"fraction": 0, "half": 0, "no_cap": 0, "pointwise": 0, "off_legal": 0, "draw_ne_run": 0, "mask_fail": 0,
            "pointwise_c2": 0, "pointwise_lin": 0}
    worst = [F(0)] * (t + 1)   # max |u^i L_i - 1| on legal prefixes
    ratio = F(0)
    sums = {"P1": F(0), "M1": F(0), "Q1": F(0), "K1": F(0), "Pill": F(0), "Mill": F(0), "Qill": F(0),
            "Pw": F(0), "Mw": F(0), "Qw": F(0), "Kw": F(0)}
    masked = [F(0)] * (l + 1)
    fsq, fpair = {}, {}
    w8 = F(1, p ** t)
    for props in product(range(p), repeat=t):
        v = w
        L = F(1)
        K = F(1)
        Ls = [F(1)]
        for s_ in range(l):
            kk = k + s_
            v = (P.shift(v[0], kk, props[2 * s_]), P.shift(v[1], kk, props[2 * s_ + 1]))
            jj = P.r2 + 2 * kk
            hsq = P.hist(v, jj)
            zsq = P.letter(v, jj)
            hcu = hsq + [zsq]
            zcu = P.letter(v, jj + 1)
            r1 = P.rate(hsq, zsq)
            r2 = P.rate(hcu, zcu, square_hist=hsq if "cube" in mut else None)
            L *= r1; Ls.append(L)
            L *= r2; Ls.append(L)
            K *= P.odds(hsq, zsq) * P.odds(hcu, zcu)
        hT = P.hist(v, j0 + t)
        new = hT[j0:]
        # nominal counts, cap, pointwise bound, on every prefix of every path
        for i in range(t + 1):
            hi = hT[:j0 + i]
            for c in range(R):
                qn = max(0, P.avail(c) - P.used(hi, c))
                if not (2 * qn >= p):
                    viol["half"] += 1
                if not (F(1, 2) <= F(qn, p) and abs(F(qn, p) - u) <= eta):
                    viol["fraction"] += 1
            if not P.under(hi):
                viol["no_cap"] += 1
            Ii = 1 if legal(hi) else 0
            x_ = u ** i * Ls[i]
            if Ii == 0 and Ls[i] != 0:
                viol["off_legal"] += 1
            if abs(x_ - Ii) > E(i, eta) * Ii:
                viol["pointwise"] += 1
            if abs(x_ - Ii) > E(i, eta, const=2) * Ii:
                viol["pointwise_c2"] += 1
            if abs(x_ - Ii) > E(i, eta, mode="lin") * Ii:
                viol["pointwise_lin"] += 1
            if Ii and i > 0:
                dev = abs(x_ - 1)
                if dev > worst[i]:
                    worst[i] = dev
                if E(i, eta) > 0 and dev / E(i, eta) > ratio:
                    ratio = dev / E(i, eta)
        I = 1 if legal(hT) else 0
        if I:
            cls["legal"] += 1
        else:
            for z_i in range(t):
                hz = hT[:j0 + z_i]
                z = hT[j0 + z_i]
                if z == 0:
                    cls["zero"] += 1; break
                if z in hz:
                    cls["repeat"] += 1; break
        if K != L:
            viol["draw_ne_run"] += 1
        for n in range(l + 1):
            if P.under(hT[:P.r2 + 2 * (k + n)]):
                masked[n] += w8 * L
            elif L != 0:
                viol["mask_fail"] += 1
        sums["P1"] += w8 * L; sums["M1"] += w8 * I; sums["Q1"] += w8; sums["K1"] += w8 * K
        bad = 0 if I else 1
        sums["Pill"] += w8 * L * bad; sums["Mill"] += w8 * I * bad; sums["Qill"] += w8 * bad
        fw = 1 + sum((i + 1) * z for i, z in enumerate(new))
        sums["Pw"] += w8 * L * fw; sums["Mw"] += w8 * I * fw; sums["Qw"] += w8 * fw; sums["Kw"] += w8 * K * fw
        zs = new[-2]
        a_ = fsq.setdefault(zs, [F(0), F(0), F(0)])
        a_[0] += w8 * L; a_[1] += w8 * I; a_[2] += w8
        key = (new[-2], new[-1])
        b_ = fpair.setdefault(key, [F(0), F(0), F(0)])
        b_[0] += w8 * L; b_[1] += w8 * I; b_[2] += w8
    Et = E(t, eta)
    ut = u ** t

    def tr(Pv, Mv, Qv):
        return {"base": abs(ut * Pv - Mv) <= Et * Mv,
                "no_u": abs(Pv - Mv) <= Et * Mv,
                "c2": abs(ut * Pv - Mv) <= E(t, eta, const=2) * Mv,
                "lin": abs(ut * Pv - Mv) <= E(t, eta, mode="lin") * Mv,
                "errQ": abs(ut * Pv - Mv) <= Et * Qv,
                "noI": abs(ut * Pv - Qv) <= Et * Qv}

    res = {"one": tr(sums["P1"], sums["M1"], sums["Q1"]), "illegal_only": tr(sums["Pill"], sums["Mill"], sums["Qill"]),
           "weighted": tr(sums["Pw"], sums["Mw"], sums["Qw"])}
    agg = {}
    for nm, dct in (("final_square", fsq), ("final_pair", fpair)):
        cnt = {}
        for key, (Pv, Mv, Qv) in dct.items():
            for kind, ok in tr(Pv, Mv, Qv).items():
                cnt[kind] = cnt.get(kind, 0) + (0 if ok else 1)
        cnt["events"] = len(dct)
        cnt["M_zero_events"] = sum(1 for (Pv, Mv, Qv) in dct.values() if Mv == 0)
        cnt["M_zero_but_P_nonzero"] = sum(1 for (Pv, Mv, Qv) in dct.values() if Mv == 0 and Pv != 0)
        agg[nm] = cnt
    out.update({"classes": cls, "violations": viol, "worst_dev": [str(z) for z in worst],
                "worst_dev_float": [float(z) for z in worst], "E_t": float(Et), "max_dev_over_E": float(ratio),
                "P1": str(sums["P1"]), "M1": str(sums["M1"]), "K1": str(sums["K1"]), "Pill": str(sums["Pill"]),
                "masked_P1": [str(z) for z in masked], "draw_eq_run_weighted": sums["Kw"] == sums["Pw"],
                "transfer_fail": {kk: [kind for kind, ok in vv.items() if not ok] for kk, vv in res.items()},
                "events_fail_counts": agg})
    return out


def binseq(name, p, spares, avail, u, D, t, const=4, mode="pow", allseq=True):
    """Bin-sequence level: nominal counts on every bin sequence (legal or not), and the product on legal paths."""
    R = len(spares)
    eta = D + F(t, p)
    used0 = [avail[c] - spares[c] for c in range(R)]
    res = {"case": name, "p": p, "R": R, "t": t, "spares": spares, "u": str(u), "D": str(D), "eta": str(eta),
           "const": const, "mode": mode, "cap_fail": 0, "half_fail": 0, "pointwise_fail": 0, "seqs": 0}
    worst = F(0); worst_ratio = F(0)
    seqs = product(range(R), repeat=t) if allseq else [tuple([min(range(R), key=lambda c: spares[c])] * t)]
    for sq in seqs:
        res["seqs"] += 1
        cnt = list(used0)
        L = F(1)
        for i, c in enumerate(sq, start=1):
            left = avail[c] - cnt[c]
            L *= F(p, left)  # a fresh letter in bin c: spare count before the letter
            cnt[c] += 1
            if any(x > p // 2 for x in cnt):
                res["cap_fail"] += 1
            if any(2 * max(0, avail[cc] - cnt[cc]) < p for cc in range(R)):
                res["half_fail"] += 1
            dev = abs(u ** i * L - 1)
            if dev > E(i, eta, const, mode):
                res["pointwise_fail"] += 1
            if i == t:
                worst = max(worst, dev)
                worst_ratio = max(worst_ratio, dev / E(t, eta, const, mode))
    res["worst_dev_t"] = float(worst); res["E_t"] = float(E(t, eta, const, mode)); res["ratio"] = float(worst_ratio)
    return res


def main(which):
    outs = []
    h1 = (3, 1, 2, 4)
    if which in ("small", "all"):
        outs.append(run_case("C1 p16 R3 t2 (check.py row 1; bin 0, shared bin)", 16, 3, 1, h1, (0, 0), 0, 1))
        outs.append(run_case("C5 frozen prefix k=1", 16, 3, 2, (3, 1), (2 + 48 * 5, 4 + 48 * 7), 1, 1))
        outs.append(run_case("C5b frozen prefix k=1, high digits", 16, 3, 2, (3, 1), (2 + 48 * 13, 4 + 48 * 40), 1, 1))
        outs.append(run_case("C3 R=1 p14", 14, 1, 1, (5, 9), (0, 0), 0, 1))
        outs.append(run_case("C6 R=6 p17 t2", 17, 6, 1, tuple(range(1, 13)), (0, 0), 0, 1))
        outs.append(run_case("C6b R=6 p17 t2 words in bin 5", 17, 6, 1, tuple(range(1, 13)), (5, 11), 0, 1))
        bnd = tuple(3 * i for i in range(1, 9)) + tuple(3 * i + 1 for i in range(14)) + tuple(3 * i + 2 for i in range(8))
        outs.append(run_case("C7 p40 R3 t2 u=3/4 D=1/10, low bin shared", 40, 3, 1, bnd, (1, 1), 0, 1))
        outs.append(run_case("C7b p40 R3 t2 u=3/4 D=1/10, bins 0,2", 40, 3, 1, bnd, (0, 2), 0, 1))
        outs.append(run_case("C9 R=1 p100 t2 u=3/4 (u^t mutant)", 100, 1, 1, tuple(range(1, 26)), (0, 0), 0, 1))
        outs.append(run_case("C10 noncoprime p16 R2 m2", 16, 2, 2, (2, 4, 1, 3), (0, 1), 0, 1))
        outs.append(run_case("C8 unbalanced p16 R3 (bin 1 heavy)", 16, 3, 1, (1, 4, 7, 10, 13, 16, 19), (1, 1), 0, 1))
        for mu in ("zero", "after", "cube"):
            outs.append(run_case("C1 mutant " + mu, 16, 3, 1, h1, (0, 0), 0, 1, mut=(mu,)))
            outs.append(run_case("C7 mutant " + mu, 40, 3, 1, bnd, (1, 1), 0, 1, mut=(mu,)))
    if which in ("big", "all"):
        outs.append(run_case("C2 p27 R4 t4 (check.py row 2)", 27, 4, 2, tuple(range(1, 21)), (0, 0), 0, 2))
    if which in ("bins", "all"):
        q = F
        outs.append(binseq("B1 p40 R3 t6 all thresholds at equality", 40, [31, 26, 32], [39, 40, 40], q(3, 4), q(1, 10), 6))
        outs.append(binseq("B1 const 2", 40, [31, 26, 32], [39, 40, 40], q(3, 4), q(1, 10), 6, const=2))
        outs.append(binseq("B1 lin", 40, [31, 26, 32], [39, 40, 40], q(3, 4), q(1, 10), 6, mode="lin"))
        outs.append(binseq("B2 mutant 20t<=4p: p40 t8", 40, [30, 26, 30], [39, 40, 40], q(3, 4), q(1, 10), 8))
        outs.append(binseq("B3 mutant D<=1/5: p40 t6", 40, [30, 22, 30], [39, 40, 40], q(3, 4), q(1, 5), 6))
        for qq in range(1, 21):  # R = 1, p = 20 qq, t = 3 qq (20t = 3p), spare 13 qq (u-D) or 11 qq (u-1/5)
            p = 20 * qq; t = 3 * qq
            outs.append(binseq(f"B4 R1 p{p} t{t} D=1/10", p, [13 * qq], [p - 1], q(3, 4), q(1, 10), t, allseq=False))
            outs.append(binseq(f"B4 R1 p{p} t{t} D=1/10 lin", p, [13 * qq], [p - 1], q(3, 4), q(1, 10), t, mode="lin", allseq=False))
            outs.append(binseq(f"B5 R1 p{p} t{t} D=1/5 (mutant)", p, [11 * qq], [p - 1], q(3, 4), q(1, 5), t, allseq=False))
    for o in outs:
        print(json.dumps(o), flush=True)


if __name__ == "__main__":
    main(sys.argv[1])
