# Referee A, pull request 252: exact check of per_value / necessary / count / exact_choices
# written from the Lean definitions (Niceness.dig, lowDigits, rootLen, joinWindow; Lumen.Deep.W, fiber,
# passes, Bins; Lumen.Every.lowerOK, works, choices). Python standard library only, exact integers.
# Window and low words by DIRECT CUBING of n = x*b^s + Y (not through the readout).
import random, sys, time

def dig(b, x, i): return x // b**i % b
def lowDigits(b, x, k): return [dig(b, x, i) for i in range(k)]
def rootLen(b): return (b + 3) // 5
def joinWindow(b, x, y):
    s = rootLen(b) // 2
    n = x * b**s + y
    return [dig(b, n**3, rootLen(b) + i) for i in range(s)]
def joinWindow_fast(b, x, y):          # same value: floor(floor(n^3/b^L)/b^i) = floor(n^3/b^(L+i))
    s = rootLen(b) // 2; L = rootLen(b)
    t = (x * b**s + y)**3 // b**L
    out = []
    for _ in range(s):
        t, d = divmod(t, b); out.append(d)
    return out
def Wfun(p, Q, s, de, eta, h):          # Lumen.Deep.W = readout(zeta) = Q^(s-3δ) * zeta^3 / p^(2s)
    z = eta + p**s * Q**de * h
    return Q**(s - 3*de) * z**3 // p**(2*s)
def gcd(a, b):
    while b: a, b = b, a % b
    return a
def crt(a1, m1, a2, m2):                # m1, m2 coprime
    k = ((a2 - a1) * pow(m1, -1, m2)) % m2 if m2 > 1 else 0
    return a1 + m1 * k

def bins_L(A, p, Q):
    b = p * Q
    return min(sum(1 for d in A if d < b and d % Q == r) for r in range(Q))

def alphabets(p, Q, rng):
    b = p * Q
    al = {}
    al['ALL'] = set(range(b))
    al['ONE'] = set(range(Q))                       # least letter of each bin
    une = set()
    for r in range(Q):
        letters = [r + Q*j for j in range(p)]
        k = rng.randint(1, p)
        une |= set(rng.sample(letters, k))
    al['UNEQ'] = une
    al['EMPTY'] = set()
    hole = rng.randrange(Q)
    al['HOLED'] = set(d for d in range(b) if d % Q != hole)
    al['HALF'] = set(d for d in range(b) if rng.random() < 0.5)   # random, typically L = 0
    return al

def run_case(p, Q, s, de, seeds, nfib, rng, out, mutants=True):
    b = p * Q; B = b**s; k = s - de; m = s - 3*de
    P = p**(2*s); V = p**(s + m); R = Q**(2*de); M = P * R
    assert b == 10*s and 3*de <= s and b * p**(2*s) <= Q**de * p**(3*de) and gcd(p, 3*Q) == 1
    assert rootLen(b) == 2*s
    least = min(d for d in range(0, s//3 + 1) if b * p**(2*s) <= Q**d * p**(3*d))
    out.append(f"CASE p={p} Q={Q} s={s} delta={de} (least {least}) m={m} fibre={p**(3*de)} R={R}")
    agg = dict(cand=0, lower_ok=0, perval_fail=0, nec_fail=0, cnt_fail=0, Lplus_survive=0, zoneL_mismatch=0,
               uniq_fail=0, low_fail=0, fast_mismatch=0, evals=0)
    for sd in range(seeds):
        als = alphabets(p, Q, rng)
        Ls = {nm: bins_L(A, p, Q) for nm, A in als.items()}
        while True:
            y = rng.randrange(1, 10**6)
            if gcd(p, y) == 1: break
        a = (Q**de * y) % p**s + p**s * rng.randrange(p**s) + (P * rng.randrange(3) if sd % 2 else 0)  # a ≥ P allowed
        r = rng.randrange(0, 3 * b)
        h0 = rng.randrange(M) + M * rng.randrange(0, 4)                                             # unreduced
        seedlow = {d: (Q**s * y)**d % B for d in (2, 3, 4, 5)}
        seedlowlist = {d: lowDigits(b, (Q**s * y)**d, s) for d in (2, 3)}
        h0V = h0 % V
        if p == 1:
            fibs = list(range(R))
        else:
            fibs = sorted(set([h0 % R, 0, R - 1] + [rng.randrange(R) for _ in range(max(0, nfib - 3))]))
        es = [e for e in range(a % P, P * p**m, P)]
        nchoices = {nm: 0 for nm in als}
        line = []
        for e in es:
            agg['cand'] += 1
            Wlow = Wfun(p, Q, s, de, e, h0)
            lok = {nm: all(dig(b, Wlow, i) in A for i in range(m)) for nm, A in als.items()}
            for nm in als:
                if lok[nm]: nchoices[nm] += 1
            # every u < b-1: residue solutions
            us = [u for u in range(b - 1) if (Q**k * (e + p**(3*s - 3*de) * u) - r) % (b - 1) == 0]
            if len(us) != 1: agg['uniq_fail'] += 1
            u = us[0]
            eta = e + p**(3*s - 3*de) * u
            Y = Q**k * eta
            basic = (Y < B) and gcd(p, eta) == 1
            cnts = {nm: [] for nm in als}
            for c in fibs:
                cnt = {nm: 0 for nm in als}
                for t in range(p**(3*de)):
                    H = crt(h0V + V * t, P, c, R) if R > 1 else h0V + V * t
                    assert H < M and H % V == h0V and H % R == c % R
                    xs = (H, H + M * (1 + rng.randrange(5)))
                    good = {nm: True for nm in als}
                    for x in xs:
                        agg['evals'] += 1
                        n = x * B + Y
                        if any(n**d % B != seedlow[d] for d in (2, 3, 4, 5)):
                            agg['low_fail'] += 1; good = {nm: False for nm in als}; continue
                        win = joinWindow_fast(b, x, Y)
                        if rng.random() < 0.002:
                            if win != joinWindow(b, x, Y): agg['fast_mismatch'] += 1
                            if any(lowDigits(b, n**d, s) != seedlowlist[d] for d in (2, 3)): agg['fast_mismatch'] += 1
                        if win[:m] != [dig(b, Wlow, i) for i in range(m)]: agg['zoneL_mismatch'] += 1
                        for nm, A in als.items():
                            if good[nm] and not all(w in A for w in win): good[nm] = False
                    for nm in als:
                        if good[nm]: cnt[nm] += 1
                for nm in als: cnts[nm].append(cnt[nm])
            for nm in als:
                L = Ls[nm]
                works = basic and all(cn >= L**(3*de) for cn in cnts[nm])
                if lok[nm] and not works: agg['perval_fail'] += 1
                if L > 0 and works and not lok[nm]: agg['nec_fail'] += 1
                if L > 0 and not lok[nm] and any(cn != 0 for cn in cnts[nm]): agg['nec_fail'] += 1
                if lok[nm] and L >= 1 and all(cn >= (L)**(3*de + 1) for cn in cnts[nm]) and L >= 2: agg['Lplus_survive'] += 1
                line.append(f"  e={e} lok[{nm},L={L}]={int(lok[nm])} works={int(works)} cnt min/max={min(cnts[nm])}/{max(cnts[nm])}")
            agg['lower_ok'] += sum(lok.values())
        for nm in als:
            if nchoices[nm] < Ls[nm]**m: agg['cnt_fail'] += 1
        out.append(f" seed {sd}: y={y} a<P:{a < P} r={r} h0>=M:{h0 >= M} fibres={len(fibs)} "
                   f"#choices={ {nm: nchoices[nm] for nm in als} } L={Ls} L^m={ {nm: Ls[nm]**m for nm in als} }")
        out.extend(line[:12] if len(line) > 12 else line)
        if len(line) > 12: out.append(f"  ... {len(line) - 12} more lines")
        if mutants and sd == 0:
            mut_case(p, Q, s, de, y, a, r, h0, als, Ls, fibs[:2], rng, out)
    out.append(f" TOTAL {agg}")
    return agg

def count_fibre(p, Q, s, de, Y, h0V, c, A, seedlow, rng):
    b = p*Q; B = b**s; P = p**(2*s); V = p**(2*s - 3*de); R = Q**(2*de); M = P*R
    cnt = 0
    for t in range(p**(3*de)):
        H = crt(h0V + V*t, P, c, R) if R > 1 else h0V + V*t
        ok = True
        for x in (H, H + 3*M):
            n = x*B + Y
            if any(n**d % B != seedlow[d] for d in (2, 3)) or not all(w in A for w in joinWindow_fast(b, x, Y)):
                ok = False; break
        cnt += ok
    return cnt

def mut_case(p, Q, s, de, y, a, r, h0, als, Ls, fibs, rng, out):
    b = p*Q; B = b**s; k = s - de; m = s - 3*de; P = p**(2*s); V = p**(s+m); R = Q**(2*de)
    seedlow = {d: (Q**s*y)**d % B for d in (2, 3)}
    C = p**(3*s - 3*de)
    def resid_u(e): return ((r * pow(Q**k, -1, b-1) - e) * pow(C, -1, b-1)) % (b-1)
    # (1) two u: u and u + (b-1) when the bound u < b-1 is dropped
    e = a % P
    u = resid_u(e); u2 = u + (b - 1)
    Y2 = Q**k * (e + C*u2)
    msg = f" MUT two-u: u={u}, u+(b-1)={u2}: Y<B for second? {Y2 < B}  (residue holds for both)"
    if Y2 < B:
        eta2 = e + C*u2
        Wl = Wfun(p, Q, s, de, e, h0)
        for nm in ('ALL', 'ONE', 'UNEQ'):
            A = als[nm]; L = Ls[nm]
            if not all(dig(b, Wl, i) in A for i in range(m)): continue
            cs = [count_fibre(p, Q, s, de, Y2, h0 % V, c, A, seedlow, rng) for c in fibs[:2]]
            msg += f"; {nm} L={L}: second u fibre counts {cs} vs L^(3δ)={L**(3*de)}, p∤η2 {gcd(p, eta2) == 1}"
    out.append(msg)
    # (2) range: e + C*j is the same η as e with u - j; so step by C*(b-1): first j with Y >= B
    first = None
    for j in range(1, 200):
        e2 = a % P + C * (b - 1) * j
        if Q**k * (e2 + C*resid_u(e2)) >= B: first = j; break
    out.append(f" MUT range: e' = e + C(b-1)j (outside e < p^(3s-3δ)), first j with Y >= B: {first}; "
               f"slack Q^δp^(3δ)/(b p^(2s)) = {Q**de * p**(3*de) / (b * p**(2*s)):.3f}")
    # (3) class of e modulo p^(2s-1) only: the extra candidates e ≡ a mod p^(2s-1), e ≢ a mod p^(2s)
    extra = [e for e in range(a % p**(2*s-1), P * p**m, p**(2*s-1)) if (e - a) % P != 0]
    res = []
    for nm in ('ALL', 'ONE', 'UNEQ'):
        A = als[nm]; L = Ls[nm]
        okc = 0; fail = 0
        for e in extra[:4]:
            Wl = Wfun(p, Q, s, de, e, h0)
            if not all(dig(b, Wl, i) in A for i in range(m)): continue
            okc += 1
            u = resid_u(e); eta = e + C*u; Y = Q**k*eta
            if not (Y < B and gcd(p, eta) == 1) or any(count_fibre(p, Q, s, de, Y, h0 % V, c, A, seedlow, rng) < L**(3*de) for c in fibs[:1]):
                fail += 1
        res.append(f"{nm}: lowerOK {okc}, works-fail {fail}")
    out.append(f" MUT class mod p^(2s-1): {len(extra)} extra candidates; " + "; ".join(res) + " (expected: survives)")
    # (4) seed class broken: e with e ≢ Q^δ y mod p^s (low words must fail)
    e = (a + 1) % P
    if p > 1:
        u = resid_u(e); Y = Q**k*(e + C*u); x = h0 % (P*R)
        n = x*B + Y
        out.append(f" MUT e not ≡ Q^δ y mod p^s: low words equal? sq {n**2 % B == seedlow[2]}, cube {n**3 % B == seedlow[3]} (expected False)")

def theirs(p, Q, s, out):
    # the data of the contributed check.py, taken as DATA (y, r, h0, a, coordinates, masks); my own code
    b = p*Q; B = b**s; P = p**(2*s)
    de = min(d for d in range(s//3 + 1) if b*P <= Q**d * p**(3*d))
    k = s - de; m = s - 3*de; V = p**(s+m); R = Q**(2*de); M = P*R; C = p**(3*s-3*de)
    h0 = 2*M + V//3; y = 3; r = b//3; a = (Q**de*y) % p**s + (p**s//3)*p**s
    masks = {'evenfull': {d for d in range(b) if d < Q or d % Q % 2 == 0}, 'one': set(range(Q)),
             'all': set(range(b)), 'none': set()}
    Ls = {nm: bins_L(A, p, Q) for nm, A in masks.items()}
    coords = list(range(R)) if p == 1 else [0, R//3, R-1]
    seedlow = {d: (Q**s*y)**d % B for d in (2, 3)}
    pairs = 0; sel = {nm: 0 for nm in masks}; fails = 0; exact = 0; cmin = {nm: None for nm in masks}
    for e in range(a % P, C, P):
        Wl = Wfun(p, Q, s, de, e, h0)
        lok = {nm: all(dig(b, Wl, i) in A for i in range(m)) for nm, A in masks.items()}
        for nm in masks: sel[nm] += lok[nm]
        us = [u for u in range(b-1) if (Q**k*(e + C*u) - r) % (b-1) == 0]
        u = us[0]; eta = e + C*u; Y = Q**k*eta
        basic = len(us) == 1 and Y < B and gcd(p, eta) == 1
        for c in coords:
            cnt = {nm: 0 for nm in masks}
            for t in range(p**(3*de)):
                H = crt(h0 % V + V*t, P, c, R) if R > 1 else h0 % V + V*t
                pairs += 1
                ok = {nm: True for nm in masks}
                for x in (H, H + 3*M):
                    n = x*B + Y
                    win = joinWindow(b, x, Y) if pairs % 97 == 0 else joinWindow_fast(b, x, Y)
                    lw = all(n**d % B == seedlow[d] for d in (2, 3))
                    for nm, A in masks.items():
                        ok[nm] = ok[nm] and lw and all(w in A for w in win)
                for nm in masks: cnt[nm] += ok[nm]
            for nm in masks:
                L = Ls[nm]; works = basic and cnt[nm] >= L**(3*de)
                if lok[nm] and not works: fails += 1
                if L > 0 and works != lok[nm]: fails += 1
                if nm in ('one', 'all') and lok[nm] and cnt[nm] != L**(3*de): fails += 1
                if nm == 'none' and m > 0 and not (works and not lok[nm]): fails += 1
                cmin[nm] = cnt[nm] if cmin[nm] is None else min(cmin[nm], cnt[nm])
    out.append(f"THEIRS {(p, Q, s, de)} m={m} coords={len(coords)} pairs={pairs} lower={sel} L={Ls} "
               f"min counts={cmin} failures={fails}")
    return pairs

def main():
    rng = random.Random(25202)
    which = sys.argv[1] if len(sys.argv) > 1 else 'all'
    if which == 'theirs':
        out = []; tot = 0
        for (p, Q, s) in ((1, 40, 4), (2, 45, 9), (2, 65, 13), (2, 85, 17)):
            tot += theirs(p, Q, s, out)
            print(out[-1]); sys.stdout.flush()
        print(f"TOTAL pairs {tot}\nDONE"); return
    out = []
    t0 = time.time()
    plan = {'p1': [(1, 40, 4, 1, 3, 0), (1, 50, 5, 1, 2, 0)],
            'small': [(2, 45, 9, 3, 3, 6), (2, 65, 13, 4, 3, 6)],
            'big': [(2, 85, 17, 5, 2, 4), (2, 95, 19, 5, 1, 3), (2, 95, 19, 6, 1, 2)]}
    keys = ['p1', 'small', 'big'] if which == 'all' else which.split(',')
    for kk in keys:
        for (p, Q, s, de, seeds, nfib) in plan[kk]:
            run_case(p, Q, s, de, seeds, nfib, rng, out)
            out.append(f" elapsed {time.time() - t0:.0f} s")
            print("\n".join(out)); sys.stdout.flush(); out.clear()
    print("DONE")

if __name__ == '__main__':
    main()
