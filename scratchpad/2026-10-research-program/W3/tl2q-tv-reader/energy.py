#!/usr/bin/env python3
"""Second reader of Proposition TV (W3/TL-2Q-PE-REFEREE.md section 3): tests of steps (i)-(iv).

Written from the statement only.  Usage:
  energy.py direct  b m r      exact, every w in [0,P): steps (i),(ii),(iii) per w, energy E_w|nu_w(h,l)|^2
  energy.py formula b m r      exact energy via the differenced phase (step iv) with FFTs, per (h,l) bounds
  energy.py both    b m r      both, and their agreement
Definitions: B=b^m, P=b^r, Y=B^3, H=floor(B*b^(m/8)), X=w+B*y (y<Y), Z=(X^2,X^3)/(PB) mod 1,
cell of Z = (floor(X^2/P) mod B, floor(X^3/P) mod B).  TV = half L1 = sup over sets.
"""
import sys, math
import numpy as np

def iroot8_floor(n):
    x = int(round(n ** 0.125))
    while x ** 8 > n: x -= 1
    while (x + 1) ** 8 <= n: x += 1
    return x

def tau(n):
    t, p = 1, 2
    while p * p <= n:
        e = 0
        while n % p == 0: n //= p; e += 1
        t *= e + 1; p += 1
    return t * (2 if n > 1 else 1)

def params(b, m, r):
    B, P = b ** m, b ** r
    Y = B ** 3
    H = iroot8_floor(B ** 8 * b ** m)   # floor(B b^(m/8)) exactly
    return B, P, Y, H

def fejer_tail_2d(H, rho):
    """exact K-mass outside the sup-box of radius rho, K = F_H x F_H"""
    j = np.arange(1, H + 1)
    inner = rho + np.sum((1 - j / (H + 1)) * np.sin(2 * np.pi * j * rho) / (np.pi * j))  # int_0^rho F_H
    t = 1 - 2 * inner   # 1-D mass outside [-rho,rho]
    return 1 - (1 - t) ** 2

def direct(b, m, r):
    B, P, Y, H = params(b, m, r)
    PB = P * B
    hs = np.arange(-H, H + 1, dtype=np.int64)
    T = np.exp(2j * np.pi * np.arange(PB) / PB)
    y = np.arange(Y, dtype=np.int64)
    Khat1 = 1 - np.abs(hs) / (H + 1)
    Khat = np.outer(Khat1, Khat1)
    E = np.zeros((2 * H + 1, 2 * H + 1))
    rho_a = 1.0 / (B * b ** (m / 16))                    # the author's rho
    rhos = [rho_a] + [c / B for c in (0.02, 0.05, 0.1, 0.2)]
    tails = [fejer_tail_2d(H, rr) for rr in rhos]
    worst_iii = [-1e9] * len(rhos)      # max over w of TV_w - (tail + 4B rho + ||nu*K-1||_2)
    worst_iii_auth = [-1e9] * len(rhos) # max over w of TV_w - (1/(H rho) + 4B rho + sqrt(energy_w))
    sumTVw = 0.0
    lawX = np.zeros(B ** 3)             # law of (a, C(X))
    ii_fail = 0
    for w in range(P):
        X = w + B * y
        s2 = (X * X) % PB
        s3 = (s2 * X) % PB
        c2 = s2 // P; c3 = s3 // P
        if w % 97 == 0:   # step (ii) check against the definition, exact integers (sampled w)
            Xo = [int(v) for v in X]
            d2 = np.array([(v * v // P) % B for v in Xo]); d3 = np.array([(v ** 3 // P) % B for v in Xo])
            ii_fail += int(np.sum(d2 != c2) + np.sum(d3 != c3))
        cell = c2 * B + c3
        cnt = np.bincount(cell, minlength=B * B) / Y
        TVw = 0.5 * np.abs(cnt - 1.0 / B ** 2).sum()
        sumTVw += TVw
        a = w % B
        lawX[a * B * B:(a + 1) * B * B] += cnt / P
        A = T[(hs[:, None] * s2[None, :]) % PB]
        C = T[(hs[:, None] * s3[None, :]) % PB]
        nu = A @ C.T / Y
        nu2 = np.abs(nu) ** 2
        E += nu2 / P
        en = nu2.sum() - 1.0
        l2 = math.sqrt(max((nu2 * Khat ** 2).sum() - 1.0, 0.0))
        for i, rr in enumerate(rhos):
            worst_iii[i] = max(worst_iii[i], TVw - (tails[i] + 4 * B * rr + l2))
            worst_iii_auth[i] = max(worst_iii_auth[i], TVw - (1 / (H * rr) + 4 * B * rr + math.sqrt(max(en, 0))))
    # law of (a, C(x)) for x uniform in [0,P)
    x = np.arange(P, dtype=object)
    a = np.array([int(v) % B for v in x]); c2 = np.array([(int(v) ** 2 // P) % B for v in x])
    c3 = np.array([(int(v) ** 3 // P) % B for v in x])
    lawx = np.bincount(a * B * B + c2 * B + c3, minlength=B ** 3) / P
    U = 1.0 / B ** 3
    TVx = 0.5 * np.abs(lawx - U).sum(); TVX = 0.5 * np.abs(lawX - U).sum()
    TVxX = 0.5 * np.abs(lawx - lawX).sum()
    # TV between L(w+By) and Unif[0,P): exact
    # mass of point t under X: #{(w,y): w+By=t}/(PY)
    return dict(B=B, P=P, Y=Y, H=H, E=E, TVx=TVx, TVX=TVX, TVxX=TVxX, wrapbound=B ** 4 / P,
                EwTVw=sumTVw / P, rhos=rhos, tails=tails, worst_iii=worst_iii,
                worst_iii_auth=worst_iii_auth, ii_fail=ii_fail)

def formula(b, m, r):
    """E_w|nu_w(h,l)|^2 = sum_v Pr(v) (1/P) sum_{X mod P} e((3lv X^2 + (2hv+3lBv^2) X + hBv^2 + lB^2v^3)/P)"""
    B, P, Y, H = params(b, m, r)
    E = np.zeros((2 * H + 1, 2 * H + 1))
    Xs = np.arange(P, dtype=np.int64)
    X2 = (Xs * Xs) % P
    pv0 = 1.0 / Y
    E += pv0
    # per-(h,l) bound of step (iv): Pr(v=0) + sum_{v!=0} Pr(v) sqrt(gcd(6lv,P)/P) for l != 0; =1/Y for l=0
    Bnd = np.zeros_like(E)
    l0_max_dev = 0.0
    for v in range(1, Y):
        pv = (Y - v) / Y ** 2          # Pr(y'-y = v) = Pr(= -v)
        # l = 0: G = (1/P) sum_X e((2hv X + hBv^2)/P) -> P | 2hv ?
        for hi, h in enumerate(range(-H, H + 1)):
            if h != 0 and (2 * h * v) % P == 0:
                E[hi, H] += 2 * pv * math.cos(2 * math.pi * ((h * B * v * v) % P) / P)
        for l in range(1, H + 1):
            al = (3 * l * v) % P
            f = np.exp(2j * np.pi * ((al * X2) % P) / P)
            F = np.fft.ifft(f)          # (1/P) sum_X f(X) e(beta X / P)
            g = math.gcd(6 * l * v, P)
            sb = math.sqrt(g / P)
            for hi, h in enumerate(range(-H, H + 1)):
                beta = (2 * h * v + 3 * l * B * v * v) % P
                gam = (h * B * v * v + l * B * B * v ** 3) % P
                G = F[beta] * np.exp(2j * np.pi * gam / P)
                E[hi, H + l] += 2 * pv * G.real          # v and -v are conjugate
                Bnd[hi, H + l] += 2 * pv * sb
    # l < 0 by (h,l) -> (-h,-l)
    for l in range(1, H + 1):
        for hi in range(2 * H + 1):
            E[2 * H - hi, H - l] = E[hi, H + l]
            Bnd[2 * H - hi, H - l] = Bnd[hi, H + l]
    Bnd += pv0
    for hi in range(2 * H + 1):
        Bnd[hi, H] = pv0
    return dict(B=B, P=P, Y=Y, H=H, E=E, Bnd=Bnd)

def aggregate(b, m, r, E, Bnd=None):
    B, P, Y, H = params(b, m, r)
    tP = tau(P)
    mask = np.ones_like(E, dtype=bool); mask[H, H] = False
    tot = E[mask].sum()
    out = {}
    out['energy_exact'] = tot
    out['l0_terms_minus_1/Y_maxabs'] = float(np.max(np.abs(E[np.arange(2 * H + 1) != H, H] - 1.0 / Y)))
    if Bnd is not None:
        out['perhl_bound_sum'] = Bnd[mask].sum()
        out['perhl_max_ratio'] = float(np.max(E[mask] / Bnd[mask]))
        ml = mask.copy(); ml[:, H] = False
        out['perhl_max_ratio_l_nonzero'] = float(np.max(E[ml] / Bnd[ml]))
        out['perhl_min_slack_l_nonzero'] = float(np.min(Bnd[ml] - E[ml]))
        out['perhl_violations'] = int(np.sum(E[mask] > Bnd[mask] + 1e-9))
    # intermediate (proof) bound: ((2H+1)^2-1)/Y + sqrt6/sqrtP (2H+1) sum_l gcd(l,P) * E_{v!=0} gcd(|v|,P)
    sl = sum(math.gcd(l, P) for l in range(1, H + 1)) * 2
    ev = sum(2 * (Y - t) * math.gcd(t, P) for t in range(1, Y)) / (Y * (Y - 1))
    out['mid_bound'] = ((2 * H + 1) ** 2 - 1) / Y + math.sqrt(6 / P) * (2 * H + 1) * sl * ev
    out['final_bound'] = 9 * H * H / Y + 12 * math.sqrt(6) * H * H * tP ** 2 / math.sqrt(P)
    out['final_bound_in_b'] = 9 * b ** (-3 * m / 4) + 29.4 * tP ** 2 * b ** (-m / 4)
    out['tau'] = tP; out['sum_gcd_l'] = sl; out['2Htau'] = 2 * H * tP; out['E_gcd_v'] = ev; out['2tau'] = 2 * tP
    return out

if __name__ == '__main__':
    mode, b, m, r = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
    B, P, Y, H = params(b, m, r)
    print(f"b={b} m={m} r={r} B={B} P={P} Y={Y} H={H} tau(P)={tau(P)}", flush=True)
    D = F = None
    if mode in ('direct', 'both'):
        D = direct(b, m, r)
        print(f"[direct] step(ii) mismatches (sampled w): {D['ii_fail']}")
        print(f"[direct] TV(a,C(x)) = {D['TVx']:.6f}; TV(a,C(X)) = {D['TVX']:.6f}; TV(x-law,X-law images) = {D['TVxX']:.6f} "
              f"<= B^4/P = {D['wrapbound']:.6f}: {D['TVxX'] <= D['wrapbound'] + 1e-12}")
        print(f"[direct] TV(a,C(X)) <= E_w TV_w = {D['EwTVw']:.6f}: {D['TVX'] <= D['EwTVw'] + 1e-12}; "
              f"chain TVx <= B^4/P + E_w TV_w: {D['TVx'] <= D['wrapbound'] + D['EwTVw'] + 1e-12}")
        for rr, tl, w1, w2 in zip(D['rhos'], D['tails'], D['worst_iii'], D['worst_iii_auth']):
            print(f"[direct] rho*B={rr * B:.4f} tail2d={tl:.4f} (<=1/(H rho)={1 / (H * rr):.4f}: {tl <= 1 / (H * rr)}) "
                  f"max_w[TV_w - (tail+4B rho+||nu*K-1||_2)] = {w1:.4f} (<=0 ok: {w1 <= 1e-12}); "
                  f"max_w[TV_w - (1/(H rho)+4B rho+sqrt(en_w))] = {w2:.4f} ({w2 <= 1e-12})")
        print("[direct] aggregate:", aggregate(b, m, r, D['E']), flush=True)
    if mode in ('formula', 'both'):
        F = formula(b, m, r)
        print("[formula] aggregate:", aggregate(b, m, r, F['E'], F['Bnd']), flush=True)
    if D is not None and F is not None:
        dif = np.abs(D['E'] - F['E']); dif[F['H'], F['H']] = 0.0   # (0,0) excluded (1 vs 1/Y by construction)
        print(f"[both] max over (h,l) != 0 of |E_direct - E_formula| = {dif.max():.3e}")
    print("END")
