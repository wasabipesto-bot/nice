"""Referee A, PR 248 (deep-window): own checks in exact integers, written from the Lean
definitions (Niceness.dig/lowDigits/rootLen/joinWindow; Lumen.Deep.zeta/readout/W/fiber/passes).
No contributed code is used.  Usage: python3 deepA.py [section ...]  (default: all)."""
import sys, random
from math import gcd

MAXENUM = 300000          # size limit for any single enumeration (fibre, e-set)

# ---- pinned definitions (Statements.lean / Basic.lean) ----
def dig(b, x, i): return x // b**i % b
def lowDigits(b, x, k): return [dig(b, x, i) for i in range(k)]
def rootLen(b): return (b + 3) // 5
def joinWindow(b, x, y):
    s = rootLen(b) // 2
    n = x * b**s + y
    return [dig(b, n**3, rootLen(b) + i) for i in range(s)]
def joinWindowFast(b, x, y):
    s = rootLen(b) // 2
    q = (x * b**s + y)**3 // b**rootLen(b); out = []
    for _ in range(s): q, r = divmod(q, b); out.append(r)
    return out
def joinWindowAt(b, x, y, off):          # mutant: window read at rootLen+off
    s = rootLen(b) // 2
    n = x * b**s + y
    return [dig(b, n**3, rootLen(b) + off + i) for i in range(s)]

# ---- Lumen.Deep definitions ----
def zeta(p, Q, s, d, eta, x): return eta + p**s * Q**d * x
def readout(p, Q, s, d, z, qexp=None):
    e = (s - 3*d) if qexp is None else qexp
    return Q**e * z**3 // p**(2*s)
def Wf(p, Q, s, d, eta, h): return readout(p, Q, s, d, zeta(p, Q, s, d, eta, h))
def crt(r1, m1, r2, m2):
    return (r1 + m1 * ((r2 - r1) * pow(m1, -1, m2) % m2)) % (m1 * m2)

def least_delta(p, Q, s, bfac=True):
    b = p * Q; d = 0
    lhs = (b if bfac else 1) * p**(2*s)
    while Q**d * p**(3*d) < lhs: d += 1
    return d

FAIL = []
def check(cond, tag):
    if not cond: FAIL.append(tag)
    return cond

def is_sweep(p, Q, i, v, Ws):
    """Lean structure Sweep: lower, bin, full (exists unique)."""
    b = p * Q
    lower = all(w % b**i == v % b**i for w in Ws)
    dv = dig(b, v, i)
    binok = all(dig(b, w, i) % Q == dv % Q for w in Ws)
    digs = [dig(b, w, i) for w in Ws]
    full = all(digs.count(dv % Q + Q * j) == 1 for j in range(p))   # the p letters d < pQ with d = dv mod Q
    return lower and binok and full

R = random.Random(248)

# ---------------- section W: Lemma W, quotient, window, locality, low_power ----------------
def sec_W():
    out = []
    cases = [(2, 45, 9), (2, 65, 13), (2, 85, 17), (2, 95, 19), (5, 196, 98), (7, 1000, 700)]
    for (p, Q, s) in cases:
        b = p * Q; assert b == 10 * s and gcd(p, 3 * Q) == 1
        assert rootLen(b) == 2 * s and rootLen(b) // 2 == s
        d = least_delta(p, Q, s); m = s - 3 * d; k = s - d; M = p**(2*s) * Q**(2*d); B = b**s
        ok = 3 * d <= s
        nt = 6 if s > 100 else 30
        bad = {'quot': 0, 'win': 0, 'low': 0, 'mutL': 0, 'mutR': 0, 'mutQp': 0, 'mutQm': 0, 'd1': 0}
        for _ in range(nt):
            eta = R.randrange(p**s * Q**d)
            h = R.randrange(M); t = R.choice([0, 1, R.randrange(1, 10**6)])
            x = h + M * t; y = Q**k * eta; n = x * B + y
            if n**3 // b**(2*s) != readout(p, Q, s, d, zeta(p, Q, s, d, eta, x)): bad['quot'] += 1
            ref = lowDigits(b, readout(p, Q, s, d, zeta(p, Q, s, d, eta, h)) % B, s)
            if joinWindow(b, x, y) != ref: bad['win'] += 1
            if joinWindowAt(b, x, y, -1) == ref: bad['mutL'] += 1      # must differ
            if joinWindowAt(b, x, y, +1) == ref: bad['mutR'] += 1
            if lowDigits(b, readout(p, Q, s, d, zeta(p, Q, s, d, eta, h), m + 1) % B, s) == ref: bad['mutQp'] += 1
            if m >= 1 and lowDigits(b, readout(p, Q, s, d, zeta(p, Q, s, d, eta, h), m - 1) % B, s) == ref: bad['mutQm'] += 1
            # low_power: any seed yy with eta = Q^d yy mod p^s
            if gcd(Q, p) == 1:
                yy = eta * pow(Q, -d, p**s) % p**s
                for dd in (2, 3, 4):
                    if lowDigits(b, n**dd, s) != lowDigits(b, (Q**s * yy)**dd, s): bad['low'] += 1
                if lowDigits(b, n, s) == lowDigits(b, Q**s * yy, s): bad['d1'] += 1   # mutant d=1 must differ
        out.append(f"W ({p},{Q},{s}) delta={d} m={m} 3d<=s:{ok} n={nt} quot/win/low fails={bad['quot']}/{bad['win']}/{bad['low']}"
                   f" ; mutants NOT failing: win@2s-1 {bad['mutL']}, win@2s+1 {bad['mutR']}, Q^(m+1) {bad['mutQp']}, Q^(m-1) {bad['mutQm']}, d=1 {bad['d1']}")
        check(bad['quot'] == bad['win'] == bad['low'] == 0, f"W {p,Q,s}")
    # locality at every j, and the mutant modulus p^(2s+j-1)
    for (p, Q, s, d) in [(7, 117650, 13, 4), (2, 85, 17, 5), (11, 1771570, 16, 5), (5, 2**21, 7, 2)]:
        b = p * Q; m = s - 3 * d; tot = fl = mut = 0
        for j in range(0, s + 1):
            for _ in range(8):
                x = R.randrange(p**(3*s) * Q**s)
                qm = Q**max(0, j - m)
                y = crt(x % p**(2*s+j), p**(2*s+j), x % qm, qm) + p**(2*s+j) * qm * R.randrange(1, 10**9)
                tot += 1
                if readout(p, Q, s, d, x) % b**j != readout(p, Q, s, d, y) % b**j: fl += 1
                if j >= 1:
                    y2 = y + p**(2*s+j-1) * qm * R.randrange(1, p)   # agrees mod p^(2s+j-1) only
                    if readout(p, Q, s, d, x) % b**j == readout(p, Q, s, d, y2) % b**j: mut += 1
        out.append(f"locality ({p},{Q},{s},{d}) tests={tot} fails={fl}; mutant p^(2s+j-1) not failing {mut}/{8*s}")
        check(fl == 0, f"loc {p,Q,s,d}")
    return out

# ---------------- section S: both sweeps, boundary, mutants, stronger invariants ----------------
def sec_S():
    out = []
    splits = [(7, 117650, 13, 4), (7, 40353610, 7, 2), (2, 85, 17, 5), (2, 95, 19, 5), (5, 196, 98, None),
              (25, 4, 10, 3), (35, 8, 28, 5), (11, 1771570, 16, 5)]
    for (p, Q, s, d) in splits:
        if d is None: d = least_delta(p, Q, s)
        if 3 * d > s or gcd(p, 3 * Q) != 1: out.append(f"S skip {p,Q,s,d}"); continue
        b = p * Q; m = s - 3 * d; M = p**(2*s) * Q**(2*d)
        st = {'L': 0, 'Lf': 0, 'T': 0, 'Tf': 0, 'mutC1': 0, 'mutQ': 0, 'D3atm': 0, 'invQs': 0, 'invHi': 0, 'n': 0}
        reps = 3 if s > 40 else 6
        for _ in range(reps):
            eta = R.randrange(p**s * Q**d)
            while gcd(eta, p) != 1: eta = R.randrange(p**s * Q**d)
            h = R.randrange(M)
            v = Wf(p, Q, s, d, eta, h)
            for i in range(s):
                if s > 40 and i not in (0, 1, m - 1, m, m + 1, s - 1): continue
                if i < m or i == m:
                    # D3 suffix sweep (at i = m it is the boundary MUTANT 'D3 at first zone-T position')
                    es = [crt((eta + p**(2*s+i) * c) % p**(2*s+i+1), p**(2*s+i+1), 0, 1) + p**(2*s+i+1) * R.randrange(p**s * Q**d) for c in range(p)]
                    Hs = [h % p**(s+i+1) + p**(s+i+1) * R.randrange(p**s * Q**(2*d)) for c in range(p)]
                    Ws = [Wf(p, Q, s, d, es[c], Hs[c]) for c in range(p)]
                    sw = is_sweep(p, Q, i, v, Ws)
                    if i < m:
                        st['L'] += 1; st['Lf'] += (not sw)
                        # stronger invariant: W mod Q^s fixed under the step (claimed to FAIL)
                        if any(w % Q**s != v % Q**s for w in Ws): st['invQs'] += 1
                    else:
                        st['D3atm'] += sw
                if i >= m:
                    # D4 shift sweep: H_c = h + p^(s+i) c mod p^(s+i+1), H_c = h mod Q^(2d), arbitrary above
                    Hs = []
                    for c in range(p):
                        lowp = (h + p**(s+i) * c) % p**(s+i+1) + p**(s+i+1) * R.randrange(p**s)
                        Hs.append(crt(lowp % p**(2*s), p**(2*s), h % Q**(2*d), Q**(2*d)) + M * R.randrange(5))
                    Ws = [Wf(p, Q, s, d, eta, H) for H in Hs]
                    sw = is_sweep(p, Q, i, v, Ws)
                    st['T'] += 1; st['Tf'] += (not sw)
                    # stronger invariant: bins of higher digits constant (claimed to FAIL)
                    if i + 1 < s and len({tuple(dig(b, w, j) % Q for j in range(i + 1, s)) for w in Ws}) > 1: st['invHi'] += 1
                    # mutant: C = 1 in zone T (suffix step at depth 2s+i, integer eta changed)
                    es = [eta + p**(2*s+i) * c for c in range(p)]
                    if is_sweep(p, Q, i, v, [Wf(p, Q, s, d, e, h) for e in es]): st['mutC1'] += 1
                    # mutant: Q coordinate not held fixed
                    Hq = [crt((h + p**(s+i) * c) % p**(2*s), p**(2*s), R.randrange(Q**(2*d)), Q**(2*d)) for c in range(p)]
                    if is_sweep(p, Q, i, v, [Wf(p, Q, s, d, eta, H) for H in Hq]): st['mutQ'] += 1
        out.append(f"S ({p},{Q},{s},{d}) m={m}: zoneL sweeps {st['L']} fail {st['Lf']} | zoneT sweeps {st['T']} fail {st['Tf']}"
                   f" | stronger invariants fail as notes say: W mod Q^s moved in {st['invQs']}/{st['L']}, higher bins moved in {st['invHi']}/{st['T']}"
                   f" | mutants still sweeping: C=1 in zone T {st['mutC1']}/{st['T']}, Q not fixed {st['mutQ']}/{st['T']}, D3 at i=m {st['D3atm']}")
        check(st['Lf'] == 0 and st['Tf'] == 0, f"S {p,Q,s,d}")
    # negative controls: p = 3 (gcd(p,3)>1) and a non-unit seed
    for (p, Q, s, d, tag) in [(3, 1000, 14, 4, 'p=3'), (7, 117650, 13, 4, 'p|eta')]:
        b = p * Q; m = s - 3 * d; fails = 0; tot = 0
        for _ in range(6):
            eta = R.randrange(p**s * Q**d)
            if tag == 'p|eta': eta = p * R.randrange(p**(s-1) * Q**d)
            h = R.randrange(p**(2*s) * Q**(2*d)); v = Wf(p, Q, s, d, eta, h)
            for i in range(m):
                Ws = [Wf(p, Q, s, d, eta + p**(2*s+i) * c, h) for c in range(p)]
                tot += 1; fails += (not is_sweep(p, Q, i, v, Ws))
        out.append(f"negative control {tag} ({p},{Q},{s},{d}): sweep fails at {fails}/{tot} zone-L levels (must be > 0)")
    return out

# ---------------- section F: fit, parameters, fiber_size ----------------
def sec_F():
    out = []
    p, Q, s = 7, 1000, 700; b = p * Q
    d1, d0 = least_delta(p, Q, s), least_delta(p, Q, s, bfac=False)
    out.append(f"(7,1000,700): least delta with b factor {d1}, without {d0}; zone L {s-3*d1} / {s-3*d0}; Q<p^6: {Q < p**6}")
    for d in (d1, d0):
        e = p**(3*s-3*d) - 1; u = b - 2; eta = e + p**(3*s-3*d) * u; Y = Q**(s-d) * eta
        out.append(f"  delta={d}: extreme e,u: Y<B {Y < b**s}, eta<p^sQ^d {eta < p**s * Q**d}")
    # fit at many splits with random e,u
    bad = 0; n = 0
    for (p, Q, s) in [(2, 45, 9), (2, 85, 17), (2, 95, 19), (7, 117650, 13), (11, 1771570, 16), (5, 196, 98)]:
        b = p * Q; d = least_delta(p, Q, s)
        if 3 * d > s: continue
        for _ in range(50):
            e = R.randrange(p**(3*s-3*d)); u = R.randrange(b - 1); eta = e + p**(3*s-3*d) * u
            n += 1; bad += not (eta < p**s * Q**d and Q**(s-d) * eta < b**s)
    out.append(f"fit: {n} random (e,u) at least splits, failures {bad}")
    check(bad == 0, "fit")
    # parameters: D>=6, p^D <= Q, s>=16 -> least delta <= floor((2s+2D+3)/(D+3)), 3d<s, s<=2(s-d)
    cnt = viol = tight = 0
    for p in (1, 2, 3, 5, 7, 11, 13):
        for D in (6, 7, 8, 10, 13):
            for Q in sorted({p**D, p**D + 1, 2 * p**D + 3, p**(D+1)}):
                if Q < p**D or Q == 0: continue
                for s in (16, 17, 20, 31, 64, 100, 257):
                    d = least_delta(p, Q, s)
                    bound = (2*s + 2*D + 3) // (D + 3)
                    cnt += 1
                    if not (d <= bound and 3 * d < s and s <= 2 * (s - d)): viol += 1
                    tight += (d == bound)
    out.append(f"parameters: {cnt} cases, violations {viol}, bound attained in {tight}")
    check(viol == 0, "parameters")
    # parameters below its range: smallest s with failure at D=6 (p=2)
    ex = []
    for s in range(1, 16):
        p, D = 2, 6; Q = p**D; d = least_delta(p, Q, s)
        if not (d <= (2*s+2*D+3)//(D+3) and 3*d < s): ex.append(s)
    out.append(f"parameters at p=2, Q=2^6, D=6 fails for s in {ex} (hypothesis s>=16)")
    # fiber_size by full enumeration (small, b arbitrary)
    for (p, Q, s, d) in [(2, 3, 3, 1), (2, 5, 4, 1), (5, 2, 3, 1), (2, 3, 6, 1), (3, 2, 3, 1), (4, 3, 3, 1)]:
        M = p**(2*s) * Q**(2*d); m = s - 3*d
        assert M <= MAXENUM
        for h in R.sample(range(M), 4):
            c = sum(1 for H in range(M) if (H - h) % p**(s+m) == 0 and (H - h) % Q**(2*d) == 0)
            check(c == p**(3*d), f"fiber {p,Q,s,d}")
            c2 = sum(1 for H in range(M) if (H - h) % p**(s+m-1) == 0 and (H - h) % Q**(2*d) == 0) if s + m >= 1 else None
        out.append(f"fiber_size ({p},{Q},{s},{d}): count p^(3d)={p**(3*d)} confirmed on 4 h; modulus p^(s+m-1) gives {c2}")
    return out

# ---------------- section T: deep_trial by full enumeration at complete p=2 cases ----------------
def alphabet(p, Q, kind, R):
    b = p * Q; A = set()
    for r in range(Q):
        letters = [r + Q * j for j in range(p)]
        if kind == 'c1': A.update(R.sample(letters, 1))
        elif kind == 'c2': A.update(letters)
        elif kind == 'uneq': A.update(R.sample(letters, 1 if r % 3 else 2))
        elif kind == 'gap': A.update(R.sample(letters, 0 if r == R.randrange(Q) or r == 0 else 1))
    return A

def bins_L(p, Q, A):
    return min(sum(1 for dd in A if dd < p * Q and dd % Q == r) for r in range(Q))

def sec_T(which):
    out = []
    for (p, Q, s, kinds, nh) in which:
        b = p * Q; d = least_delta(p, Q, s); m = s - 3 * d; k = s - d
        M = p**(2*s) * Q**(2*d); B = b**s
        assert b == 10 * s and 3 * d <= s and p**(3*d) <= MAXENUM
        for kind in kinds:
            A = alphabet(p, Q, kind, R); L = bins_L(p, Q, A)
            y = R.randrange(p**s)
            while gcd(y, p) != 1: y = R.randrange(p**s)
            a = Q**d * y % p**s + p**s * R.randrange(p**s)
            r = R.randrange(b - 1); h0 = R.randrange(p**(s+m))
            # all e < p^(2s+m), e = a mod p^(2s), zone-L digits of W(e,h0) in A
            Eall = [e for e in (a + p**(2*s) * j for j in range(p**m))
                    if all(dig(b, Wf(p, Q, s, d, e, h0), i) in A for i in range(m))]
            cnt_e_ok = len(Eall) >= L**m
            rows = []; mutfib = []
            for e in Eall[:4]:
                u = next(u for u in range(b - 1) if Q**k * (e + p**(3*s-3*d) * u) % (b - 1) == r % (b - 1))
                eta = e + p**(3*s-3*d) * u; Y = Q**k * eta
                base = (Y < B, Y % (b-1) == r % (b-1), gcd(p, eta) == 1)
                check(all(base), f"T base {p,Q,s,kind}")
                for _ in range(nh):
                    # random h in the class of h0 mod p^(s+m), random Q coordinate, random top digits
                    hp = h0 + p**(s+m) * R.randrange(p**(3*d))
                    h = crt(hp, p**(2*s), R.randrange(Q**(2*d)), Q**(2*d))
                    passing = 0; lowbad = 0; zoneLbad = 0
                    for tt in range(p**(3*d)):
                        H = crt((h % p**(s+m)) + p**(s+m) * tt, p**(2*s), h % Q**(2*d), Q**(2*d))
                        x = H + M * R.choice([0, 1, 3])
                        n = x * B + Y
                        win = joinWindowFast(b, x, Y)
                        if tt % 211 == 0: check(win == joinWindow(b, x, Y), "fast window")
                        if any(win[i] not in A for i in range(m)): zoneLbad += 1
                        if all(w in A for w in win): passing += 1
                        if tt % 97 == 0:
                            for dd in (2, 3):
                                if lowDigits(b, n**dd, s) != lowDigits(b, (Q**s * y)**dd, s): lowbad += 1
                    # mutant: fibre taken modulo p^(s+m-1): zone-L digits no longer constant on it
                    mutz = 0
                    if m >= 1 and len(mutfib) == 0:
                        for tt in range(p**(3*d+1)):
                            H = crt((h % p**(s+m-1)) + p**(s+m-1) * tt, p**(2*s), h % Q**(2*d), Q**(2*d))
                            if any(wv not in A for wv in joinWindowFast(b, H, Y)[:m]): mutz += 1
                        mutfib.append(mutz)
                    exact = (kind in ('c1', 'c2'))
                    rows.append(passing)
                    check(passing >= L**(3*d), f"T count {p,Q,s,kind}")
                    if exact: check(passing == L**(3*d), f"T exact {p,Q,s,kind}")
                    check(lowbad == 0 and zoneLbad == 0, f"T low/zoneL {p,Q,s,kind}")
            out.append(f"T ({p},{Q},{s}) delta={d} m={m} A={kind} L={L}: |E_all|={len(Eall)} (L^m={L**m}, ok {cnt_e_ok});"
                       f" fibre p^(3d)={p**(3*d)}; passing counts {rows} vs L^(3d)={L**(3*d)}"
                       f" (mutant L^(3d+1)={L**(3*d+1)} fails: {any(c < L**(3*d+1) for c in rows)};"
                       f" mutant L^(m+1)={L**(m+1)} fails: {len(Eall) < L**(m+1)}; fibre mod p^(s+m-1), zone-L failures {mutfib})")
            check(cnt_e_ok, f"T Ecount {p,Q,s,kind}")
    return out

def sec_P():
    """Single path at (7,1000,700) and at the least p=5 complete case: zone L by suffix steps, a few zone-T positions."""
    out = []
    for (p, Q, s) in [(7, 1000, 700), (5, 196, 98)]:
        b = p * Q; d = least_delta(p, Q, s); m = s - 3 * d; k = s - d; B = b**s; M = p**(2*s) * Q**(2*d)
        A = {dd for dd in range(b) if dd // Q < 3}       # first three letters of each bin
        y = 2; a = Q**d * y % p**s
        h = R.randrange(M); e = a; dead = 0
        for i in range(m):
            v = Wf(p, Q, s, d, e, h)
            kids = [c for c in range(p) if dig(b, Wf(p, Q, s, d, e + p**(2*s+i) * c, h), i) in A]
            if not kids: dead += 1; break
            e = e + p**(2*s+i) * kids[0]
        r = R.randrange(b - 1)
        u = next(u for u in range(b - 1) if Q**k * (e + p**(3*s-3*d) * u) % (b - 1) == r)
        eta = e + p**(3*s-3*d) * u; Y = Q**k * eta
        # zone T: greedy shift path through the top 3d p-digits of h, Q coordinate fixed
        H = h; tdead = 0
        for i in range(m, s):
            ok = None
            for c in range(p):
                Hc = crt(((H % p**(s+i)) + p**(s+i) * c) % p**(2*s), p**(2*s), H % Q**(2*d), Q**(2*d))
                if dig(b, Wf(p, Q, s, d, eta, Hc), i) in A: ok = Hc; break
            if ok is None: tdead += 1; break
            H = ok
        x = H + 3 * M
        win = joinWindow(b, x, Y)
        out.append(f"P ({p},{Q},{s}) delta={d} m={m}: zone-L dead ends {dead}, zone-T dead ends {tdead}, "
                   f"all {s} window letters in A by direct cubing: {all(w in A for w in win)}, Y<B {Y < B}, "
                   f"low words = seed's: {all(lowDigits(b, (x*B+Y)**dd, s) == lowDigits(b, (Q**s*y)**dd, s) for dd in (2,3))}")
        check(dead == 0 and tdead == 0 and all(w in A for w in win), f"P {p,Q,s}")
    return out

def sec_U():
    """Counts of DeepCount/DeepStages through the readout (window at depth 2s; b need not be 10s), with
    1 < c < p letters per bin, full fibres.  Alphabets implicit: allowed(d) = ((d//Q - off(d%Q)) mod p) < c(d%Q)."""
    out = []
    def mk(p, Q, kind, seed):
        if kind[0] == 'first': ell = kind[1]; return (lambda dd: dd // Q < ell), ell
        c = kind[1]
        off = lambda r: (r * 2654435761 + seed) % p
        if kind[0] == 'rand': return (lambda dd: (dd // Q - off(dd % Q)) % p < c), c
        if kind[0] == 'uneq': return (lambda dd: (dd // Q - off(dd % Q)) % p < c + (dd % Q) % 2), c
    for (p, Q, s, kinds, contrib) in [(5, 2**21, 7, [('first', 2), ('first', 1), ('first', 3), ('rand', 2), ('uneq', 2)], True),
                                      (7, 40353610, 7, [('rand', 2), ('rand', 3), ('uneq', 1)], False)]:
        b = p * Q; d = least_delta(p, Q, s); m = s - 3 * d; k = s - d; B = b**s
        P2, RQ = p**(2*s), Q**(2*d); M = P2 * RQ; low = p**(s+m)
        assert p**(3*d) <= MAXENUM and gcd(p, 3*Q) == 1 and b * p**(2*s) <= Q**d * p**(3*d)
        for kind in kinds:
            allowed, L = mk(p, Q, kind, 17)
            if contrib:   # the contributed check's data, taken as data
                y = 2; a = Q**d * y % p**s + p**s * (p**s // 3); r = b // 3; h0 = low // 3; hq = RQ // 2
            else:
                y = R.randrange(1, p**s)
                while gcd(y, p) != 1: y = R.randrange(1, p**s)
                a = Q**d * y % p**s + p**s * R.randrange(p**s); r = R.randrange(b - 1); h0 = R.randrange(low); hq = R.randrange(RQ)
            h = crt(h0, P2, hq, RQ)
            Eok = [e for e in (a + P2 * j for j in range(p**m)) if all(allowed(dig(b, Wf(p, Q, s, d, e, h0), i)) for i in range(m))]
            counts = []; pairs = 0; dchk = 0
            for e in (a + P2 * j for j in range(p**m)):
                u = (r - Q**k * e) * pow(Q**k * p**(2*s+m), -1, b - 1) % (b - 1)
                eta = e + p**(2*s+m) * u
                check(eta < p**s * Q**d and Q**k * eta < B and Q**k * eta % (b-1) == r % (b-1), "U fit")
                good = 0
                for z in range(p**(3*d)):
                    H = crt(h0 + low * z, P2, hq, RQ); pairs += 1
                    w = Wf(p, Q, s, d, eta, H) % B
                    if z % 997 == 0:   # direct cubing at depth 2s, t = 2
                        n = (H + 2 * M) * B + Q**k * eta
                        check(n**3 // B**2 % B == w, "U direct"); dchk += 1
                        check(all(pow(n, dd, B) == pow(Q**s * y, dd, B) for dd in (2, 3)), "U low")
                    if all(allowed(dig(b, w, i)) for i in range(s)): good += 1
                if good: counts.append(good)
            exact = kind[0] in ('first', 'rand')
            check(len(Eok) >= L**m and (len(Eok) == L**m or not exact), f"U E {p,Q,s,kind}")
            check(all(c >= L**(3*d) for c in counts) and (not exact or all(c == L**(3*d) for c in counts)), f"U S {p,Q,s,kind}")
            out.append(f"U ({p},{Q},{s},{d}) m={m} alphabet={kind} L={L}: pairs {pairs}, extensions passing zone L {len(Eok)} (L^m={L**m}),"
                       f" passing shifts per successful e {counts} (L^(3d)={L**(3*d)}; L^(3d+1)={L**(3*d+1)}), direct-cubing spot checks {dchk}")
    return out

if __name__ == '__main__':
    secs = sys.argv[1:] or ['W', 'S', 'F', 'T', 'P', 'U']
    for sname in secs:
        if sname == 'W': res = sec_W()
        elif sname == 'S': res = sec_S()
        elif sname == 'F': res = sec_F()
        elif sname == 'T':
            res = sec_T([(2, 45, 9, ['c1', 'c2', 'uneq', 'gap'], 3), (2, 65, 13, ['c1', 'c2', 'uneq', 'gap'], 3),
                         (2, 85, 17, ['c1', 'c2', 'uneq'], 2), (2, 95, 19, ['c1', 'uneq'], 1)])
        elif sname == 'P': res = sec_P()
        elif sname == 'U': res = sec_U()
        for line in res: print(line, flush=True)
    print("FAILURES:", FAIL if FAIL else "none")
