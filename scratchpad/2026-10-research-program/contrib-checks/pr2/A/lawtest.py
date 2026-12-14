"""Referee A, PR2, step 4: empirical joint laws vs PROOF.md (7) and (9).

For a cube interval [lo, hi) of a two-run word (constant X), and a modulus R:
  * observed: cell counts of (d mod R, floor(NB*d/(m+1))) over positions;
  * position-wise prediction of (7): for each position k, with w_k = F(k) mod R
    exact, take y uniform on [0,1) and ell uniform on 0..R-1 independent, and
    r = floor(w_k + y) - m*ell mod R.  (This is (4) with Y, ell independent of w.)
  * limiting prediction of (7) in the fixed case: w uniform on the affine image,
    built from the per-class drift only (C_s from the first position of class s,
    slope -tau/(q m)); in the free case f = alpha (uniform).
  * membership (9): for a long square block A of the same word, rho_A(cell) =
    share of labels of the cell in A's image; predicted hits = rho_A * mass.
Reports total-variation style errors normalised by the number of positions.
Standard library only; no files read or written except stdout."""
import sys
from math import gcd, comb
from fractions import Fraction as Fr

def Zc(a, c, u, v, p):
    L = u + v
    A = {0: -c}
    A[v] = A.get(v, 0) + (c - a)
    A[L] = A.get(L, 0) + a
    res = {0: 1}
    for _ in range(p):
        nr = {}
        for e1, t1 in res.items():
            for e2, t2 in A.items():
                nr[e1 + e2] = nr.get(e1 + e2, 0) + t1 * t2
        res = nr
    return res

def pieces(Z, p, L):
    ex = sorted(Z)
    out = []
    for i, e0 in enumerate(ex):
        hi = ex[i + 1] if i + 1 < len(ex) else p * L
        above = [(e, t) for e, t in Z.items() if e > e0]
        if not above or hi - e0 < p + 2:
            continue
        out.append((e0 + p + 1, hi, above))
    return out

def G_of(k, above, m, p):
    """m^{p-1} * F(k) as an exact integer (F as in PROOF (1))."""
    X = sum(t for _, t in above)
    W = sum(e * t for e, t in above)
    if p == 2:
        return X + m * (W - (k + 1) * X)
    P = sum(t * comb(e - k - 1, 2) for e, t in above)
    return m * m * P + m * (W - (k + 1) * X) + X

def digit(G, m, p):
    rem = G % m**p
    return ((m + 1) * rem) // m**p, rem

def cell_pred(w, R, NB, m, acc, wt=1.0):
    """add the law of (r, ybin) for y~U[0,1), ell~U{0..R-1}, r=floor(w+y)-m*ell."""
    w = float(w)
    for jb in range(NB):
        y0, y1 = jb / NB, (jb + 1) / NB
        f0 = int((w + y0) // 1)
        cut = f0 + 1 - w
        if cut >= y1:
            segs = ((f0, y1 - y0),)
        else:
            segs = ((f0, cut - y0), (f0 + 1, y1 - cut))
        for fv, ln in segs:
            for ell in range(R):
                r = (fv - m * ell) % R
                acc[(r, jb)] = acc.get((r, jb), 0.0) + wt * ln / R

def run(b, a, c, u, v, R, NB=16, label=''):
    m = b - 1
    L = u + v
    Z3, Z2 = Zc(a, c, u, v, 3), Zc(a, c, u, v, 2)
    # square image of the low and top square pieces (actual labels)
    sq = []
    for lo, hi, above in pieces(Z2, 2, L):
        img = set()
        for k in range(lo, min(hi, 2 * L)):
            d, rem = digit(G_of(k, above, m, 2), m, 2)
            if rem:
                img.add(d)
        sq.append((lo, hi, sum(t for _, t in above), img))
    sq = [s for s in sq if s[1] - s[0] > m // 40]
    lab_cell = {}
    for d in range(m + 1):
        key = (d % R, (NB * d) // (m + 1))
        lab_cell[key] = lab_cell.get(key, 0) + 1
    for lo, hi, above in pieces(Z3, 3, L):
        hi = min(hi, 3 * L)
        n = hi - lo
        if n < m // 40:
            continue
        X = sum(t for _, t in above)
        g = gcd(X, m)
        # classify X: smallest q<=12 with q*X = tau mod m, |tau| <= 60
        fixed = None
        for q in range(1, 7):
            t = (q * X) % m
            if t > m // 2:
                t -= m
            if abs(t) <= 12:
                fixed = (q, t)
                break
        obs, pre = {}, {}
        hits = [dict() for _ in sq]
        ws_first = {}
        top, bot = [0] * R, [0] * R
        whist = {}
        drift_ok = True
        for k in range(lo, hi):
            G = G_of(k, above, m, 3)
            d, rem = digit(G, m, 3)
            if rem == 0:
                continue
            key = (d % R, (NB * d) // (m + 1))
            obs[key] = obs.get(key, 0) + 1
            if 64 * d >= 63 * (m + 1):
                top[d % R] += 1
            elif 64 * d < (m + 1):
                bot[d % R] += 1
            w = Fr(G % (R * m * m), m * m)
            wb = int(w * 8192)
            whist[wb] = whist.get(wb, 0) + 1
            for i, s in enumerate(sq):
                if d in s[3]:
                    hits[i][key] = hits[i].get(key, 0) + 1
            if fixed and fixed[1] != 0:
                q, tau = fixed
                T = 2 * q * R
                s_ = (k - lo) % T
                if s_ not in ws_first:
                    ws_first[s_] = (k, w)
                else:
                    k0, w0 = ws_first[s_]
                    pred_w = (w0 - Fr((k - k0) * tau, q * m)) % R
                    if pred_w != w:
                        drift_ok = False
        for wb, cntw in whist.items():
            cell_pred((wb + 0.5) / 8192, R, NB, m, pre, wt=cntw)
        N = sum(obs.values())
        keys = set(obs) | set(pre)
        tv_pos = sum(abs(obs.get(kk, 0) - pre.get(kk, 0)) for kk in keys) / N
        # limiting prediction
        lim = {}
        if fixed and fixed[1] != 0:
            q, tau = fixed
            T = 2 * q * R
            # sample w on a fine grid of each class's affine image
            S = 200
            for s_, (k0, w0) in ws_first.items():
                cnt_s = len(range(k0, hi, T))
                for j in range(S):
                    kk = k0 + (cnt_s * T) * (j + Fr(1, 2)) / S
                    wv = (w0 - (kk - k0) * Fr(tau, q * m)) % R
                    cell_pred(wv, R, NB, m, lim, wt=(N / len(ws_first)) / S)
            kind = f'fixed q={q} tau={tau}'
        else:
            for kk in lab_cell:
                lim[kk] = N / (R * NB)
            kind = 'free-ish' if fixed is None else f'split q={fixed[0]}'
        tv_lim = sum(abs(obs.get(kk, 0) - lim.get(kk, 0)) for kk in set(obs) | set(lim)) / N
        tv_unif = sum(abs(obs.get(kk, 0) - N / (R * NB)) for kk in lab_cell) / N
        # seam: class r top bin vs class r-1 bottom bin (densities)
        seam = max(abs(top[r] - bot[(r - 1) % R]) for r in range(R)) * R * 64 / N
        seam_wrong = max(abs(top[r] - bot[r]) for r in range(R)) * R * 64 / N
        # membership product law
        mem = []
        for i, s in enumerate(sq):
            img = s[3]
            rho = {}
            for kk, nl in lab_cell.items():
                rho[kk] = 0
            for d in img:
                kk = (d % R, (NB * d) // (m + 1))
                rho[kk] += 1
            err = sum(abs(hits[i].get(kk, 0) - rho[kk] / lab_cell[kk] * obs.get(kk, 0)) for kk in lab_cell) / N
            tot = sum(hits[i].values()) / N
            sX = (-s[2]) % m
            gg = gcd(sX, m)
            M = m // gg
            tinv = pow(sX // gg, -1, M) if M > 1 else 0
            tf = None
            for j in range(1, 7):
                hh = (j * tinv) % m
                if hh > m // 2:
                    hh -= m
                if abs(hh) <= 12:
                    tf = (j, hh)
                    break
            mem.append(f'sq[{s[0]},{s[1]}) g={gg} t:{"fixed" + str(tf) if tf else "free-ish"} hits/N={tot:.4f} err={err:.4f}')
        print(f'{label} b={b} m={m} R={R} (m%R={m % R}) a={a} c={c} u={u} v={v} cube[{lo},{hi}) n={n} X%m={X % m} gcd={g} {kind} '
              f'drift_exact={drift_ok if fixed and fixed[1] else "-"} N={N} TVpos={tv_pos:.4f} TVlim={tv_lim:.4f} TVunif={tv_unif:.4f} seam(r,r-1)={seam:.3f} seam(r,r)={seam_wrong:.3f}')
        for s in mem:
            print('    ', s)
        sys.stdout.flush()

def cube_roots(m, tau):
    return [x for x in range(1, m) if (x * x % m * x - tau) % m == 0]

def main():
    import random
    rng = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 5)
    bases = [int(x) for x in sys.argv[1].split(',')]
    for b in bases:
        m = b - 1
        L = -(-b // 5)
        h = L // 2
        roots = {}
        for tau in (1, -1, 2, -2, 3, -3, 5, 7):
            rr = cube_roots(m, tau)
            if rr:
                roots[tau] = rr
        z = [x for x in range(1, m) if x * x % m * x % m == 0]
        cand = [R for R in (8, 12, 9, 10, 6, 4, 3, 2) if gcd(R, m) > 1]
        Rs = cand[:2]
        nd = [R for R in cand if m % R]
        if nd and nd[0] not in Rs:
            Rs.append(nd[0])
        cop = [R for R in (7, 11, 13) if gcd(R, m) == 1]
        Rs.append(cop[0])
        words = []
        words.append(('generic', rng.randrange(2, m), rng.randrange(2, m), L - h, h))
        slow = [(t, r) for t, rs in roots.items() for r in rs if r not in (1, m - 1)]
        if slow:
            t1, c1 = slow[0]
            words.append((f'fixed-c(tau={t1})', rng.randrange(2, m), c1, L - h, h))
            if len(slow) > 1:
                t2, a2 = slow[-1]
                words.append((f'fixed-both({t2},{t1})', a2, c1, L - h, h))
                words.append((f'fixed-both-unbal', a2, c1, L - L // 5, L // 5))
        if z:
            words.append(('degenerate c^3=0', rng.randrange(2, m), z[len(z) // 2], L - h, h))
        fac = max(f for f in range(2, m) if m % f == 0) if any(m % f == 0 for f in range(2, m)) else None
        if fac and fac < m // 3:
            words.append((f'large-gcd(c mult of {fac})', rng.randrange(2, m), fac * 2 % m, L - h, h))
        words.append(('negligible v=2', rng.randrange(2, m), rng.randrange(2, m), L - 2, 2))
        if slow:
            words.append(('negligible v=2 slow a', slow[0][1], rng.randrange(2, m), L - 2, 2))
        for (lab, a, c, u, v) in words:
            for R in Rs:
                run(b, a, c, u, v, R, NB=8, label=lab)

if __name__ == '__main__':
    main()
