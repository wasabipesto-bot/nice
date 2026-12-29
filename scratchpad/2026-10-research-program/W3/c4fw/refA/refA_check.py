# Referee A, C4-FW: own exact checks of Lemma W, D2, D3, D4, D5 and SUF+ steps (2)-(5).
# Written from the pinned definitions (Statements.lean: joinWindow = digits L..L+s-1 of n^3,
# low words = lowDigits of n^2, n^3; n = x*b^s + y) with the window placed at 2s..3s-1 as when
# rootLen b = 2s. Nothing taken from the author's code. Pure integer arithmetic, small memory.
# Usage: python3 -I refA_check.py [quick]
import random, sys, time

def isprime(n):
    if n < 2: return False
    f = 2
    while f * f <= n:
        if n % f == 0: return False
        f += 1
    return True

def thm_ok(p, Q, s, dl):
    """Every inequality Theorem D uses, with dl the LEAST integer satisfying the first."""
    b = p * Q
    f = lambda d: Q**d * p**(3*d) >= b * p**(2*s)
    from math import gcd
    return (isprime(p) and p > 5 and gcd(p, Q) == 1 and b % 10 == 0 and f(dl) and not f(dl - 1)
            and 3*dl < s and 2*(s - dl) >= s)

class Split:
    def __init__(s_, p, Q, s, dl):
        s_.p, s_.Q, s_.s, s_.dl = p, Q, s, dl
        s_.b = p*Q; s_.B = s_.b**s; s_.k = s - dl
        s_.M = p**(2*s) * Q**(2*dl); s_.top = p**s * Q**dl
        s_.P2 = p**(2*s); s_.Q2 = Q**(2*dl)
        s_.zL = s - 3*dl
    def digits(s_, v, cnt):
        out = []
        for _ in range(cnt):
            v, r = divmod(v, s_.b); out.append(r)
        return out
    def window(s_, x, y):
        n = x * s_.B + y
        return s_.digits((n**3 // s_.B**2) % s_.B, s_.s)
    def lows(s_, x, y):
        n = x * s_.B + y
        return s_.digits(n**2 % s_.B, s_.s) + s_.digits(n**3 % s_.B, s_.s)
    def Wform(s_, eta, h):
        zeta = eta + s_.p**s_.s * s_.Q**s_.dl * h
        G = s_.Q**(s_.s - 3*s_.dl) * zeta**3
        return s_.digits((G // s_.P2) % s_.B, s_.s)
    def crt(s_, hp, hq):
        return (hp + s_.P2 * ((hq - hp) * pow(s_.P2, -1, s_.Q2) % s_.Q2)) % s_.M

def setdig(v, p, depth, z):
    return v + (z - (v // p**depth) % p) * p**depth

def bin_sweep(vals, Q, p):
    return len(set(vals)) == p and len({v % Q for v in vals}) == 1

def checks(S, rng, reps):
    p, Q, s, dl, b = S.p, S.Q, S.s, S.dl, S.b
    F = {}
    def rec(name, ok):
        a = F.setdefault(name, [0, 0]); a[0] += 1; a[1] += (not ok)
    def rand_eta():
        while True:
            e = rng.randrange(S.top)
            if e % p: return e
    for _ in range(reps):
        eta = rand_eta(); y = S.Q**S.k * eta; h = rng.randrange(S.M)
        # Lemma W: window independent of t, equal to the closed form
        w0 = S.window(h + S.M, y)
        rec('W t-indep+form', w0 == S.window(h + S.M * rng.randrange(2, 10**6), y) == S.Wform(eta, h))
        # Lemma W locality: W mod b^(i+1) unchanged when zeta moves by p^(2s+i+1)*Q^c*w
        i = rng.randrange(s); c = max(0, i + 1 - s + 3*dl)
        e2 = eta + p**(2*s + i + 1) * Q**c * rng.randrange(1, 50)
        rec('W locality', S.Wform(e2, h)[:i+1] == S.Wform(eta, h)[:i+1])
        # mutant MW: modulus with Q^(2dl-1) must make the window depend on t
        Mm = S.P2 * Q**(2*dl - 1)
        rec('MUTANT MW (must fail)', S.window(h + Mm, y) == S.window(h + 2*Mm, y))
        # D2: low words of n equal those of Q^s*eta', eta' = Q^(-dl)*eta mod p^s
        ep = pow(Q, -dl, p**s) * eta % p**s
        x = h + S.M
        rec('D2 low words', S.lows(x, y) == S.lows(x, Q**s * ep))
        epm = pow(Q, dl, p**s) * eta % p**s
        rec('MUTANT M2 (must fail)', S.lows(x, y) == S.lows(x, Q**s * epm))
        # D3: every zone-L level, all z: functional in eta mod p^(2s+i+1), lower digits and
        # low words fixed, digit i sweeps one bin
        for i in range(S.zL):
            base = rng.randrange(p**(2*s + i)); base += (1 - base % p) if base % p == 0 else 0
            vals = []; ok = True; ref = None
            for z in range(p):
                e = base + p**(2*s + i) * z
                # two random completions above depth 2s+i+1, kept below top
                room = S.top // p**(2*s + i + 1)
                c1 = e + p**(2*s + i + 1) * rng.randrange(room)
                c2 = e + p**(2*s + i + 1) * rng.randrange(room)
                w1 = S.window(x, Q**S.k * c1); w2 = S.window(x, Q**S.k * c2)
                ok &= (w1[:i+1] == w2[:i+1]) and c1 < S.top and c2 < S.top
                key = (tuple(w1[:i]), tuple(S.lows(x, Q**S.k * c1)))
                if ref is None: ref = key
                ok &= key == ref
                vals.append(w1[i])
            rec('D3 zone L step', ok and bin_sweep(vals, Q, p))
        # mutant M3: the same step at the first zone-T position must fail
        i = S.zL
        base = rng.randrange(p**(2*s + i)); base += (1 - base % p) if base % p == 0 else 0
        vals = []; okm = True; ref = None
        for z in range(p):
            c1 = base + p**(2*s + i) * z
            w1 = S.window(x, Q**S.k * c1)
            if ref is None: ref = w1[:i]
            okm &= w1[:i] == ref; vals.append(w1[i])
        rec('MUTANT M3 (must fail)', okm and bin_sweep(vals, Q, p))
        # D4: every zone-T position, all z; and digit i does not depend on higher h_p digits
        hp, hq = h % S.P2, h % S.Q2
        for j in range(3*dl):
            i = S.zL + j; vals = []; ok = True; ref = None
            for z in range(p):
                hz = S.crt(setdig(hp, p, 2*s - 3*dl + j, z), hq)
                w = S.window(hz + S.M, y)
                if ref is None: ref = w[:i]
                ok &= w[:i] == ref; vals.append(w[i])
                if j + 1 < 3*dl:
                    hz2 = S.crt(setdig(setdig(hp, p, 2*s - 3*dl + j, z), p, 2*s - 1,
                                       rng.randrange(p)), hq)
                    ok &= S.window(hz2 + S.M, y)[:i+1] == w[:i+1] or (2*s - 1 == 2*s - 3*dl + j)
            rec('D4 zone T step', ok and bin_sweep(vals, Q, p))
        # mutant M4: same digit change added as a plain integer (moves h mod Q^(2dl)) must fail.
        # (At j < dl it moves W mod Q^s only at Q-depth >= s-2dl, so it is no mutant there: use j = dl.)
        j = dl; i = S.zL + j; vals = []; okm = True; ref = None
        for z in range(p):
            hz = (h + p**(2*s - 3*dl + j) * z) % S.M
            w = S.window(hz + S.M, y)
            if ref is None: ref = w[:i]
            okm &= w[:i] == ref; vals.append(w[i])
        rec('MUTANT M4 (must fail)', okm and bin_sweep(vals, Q, p))
    return F

def make_alphabet(S, rng, c):
    A = set()
    for cl in range(S.Q):
        A |= set(rng.sample([cl + S.Q * r for r in range(S.p)], c))
    return A

def suf_plus(S, rng, A, r):
    """Steps (2)-(5) of SUF+ from a random unit eta' mod p^s (stand-in for step (1)).
    Returns (y, h, record) where record checks D3 counts, D5, residue, low words."""
    p, Q, s, dl, b = S.p, S.Q, S.s, S.dl, S.b
    while True:
        etap = rng.randrange(p**s)
        if etap % p: break
    h = rng.randrange(S.M); x = h + S.M
    a = Q**dl * etap % p**s
    e = a + p**s * rng.randrange(p**s)
    counts = []
    for i in range(S.zL):
        keep = []
        for z in range(p):
            ez = e + p**(2*s + i) * z
            if S.window(x, Q**S.k * ez)[i] in A: keep.append(ez)
        counts.append(len(keep))
        if not keep: return None, h, {'dead': True}
        e = rng.choice(keep)
    m = Q**S.k * p**(3*s - 3*dl) % (b - 1)
    u = ((r - Q**S.k * e) * pow(m, -1, b - 1)) % (b - 1)
    eta = e + p**(3*s - 3*dl) * u
    y = Q**S.k * eta
    w = S.window(x, y)
    rec = {'dead': False, 'counts': counts, 'u<b-1': u < b - 1, 'eta<top': eta < S.top,
           'y<B': y < S.B, 'res': y % (b - 1) == r % (b - 1), 'p!|eta': eta % p != 0,
           'lows': S.lows(x, y) == S.lows(x, Q**s * etap), 'zoneL in A': all(d in A for d in w[:S.zL])}
    return y, h, rec

def zoneT_count(S, y, h, A, brute):
    """Number of assignments of the top 3dl base-p digits of h_p (h_Q and lower digits fixed)
    for which every zone-T window digit lies in A. Brute force over all p^(3dl), or exact DFS."""
    p, s, dl = S.p, S.s, S.dl
    hp, hq = h % S.P2, h % S.Q2
    low = hp % p**(2*s - 3*dl)
    if brute:
        n = 0
        for t in range(p**(3*dl)):
            w = S.window(S.crt(low + p**(2*s - 3*dl) * t, hq) + S.M, y)
            n += all(d in A for d in w[S.zL:])
        return n
    def dfs(j, cur):
        if j == 3*dl: return 1
        tot = 0
        for z in range(p):
            nxt = cur + p**(2*s - 3*dl + j) * z
            w = S.window(S.crt(nxt, hq) + S.M, y)   # digits above depth 2s-3dl+j are 0 here
            if w[S.zL + j] in A: tot += dfs(j + 1, nxt)
        return tot
    return dfs(0, low)

if __name__ == '__main__':
    quick = len(sys.argv) > 1
    rng = random.Random(4242)
    splits = [(7, 40353610, 7, 2), (7, 117650, 13, 4), (7, 117650, 25, 7), (11, 1771570, 16, 5), (11, 1771570, 16, 4)]
    for sp in splits:
        print(sp, 'meets every inequality of Theorem D:', thm_ok(*sp), flush=True)
    for sp in splits:
        if not thm_ok(*sp): continue
        S = Split(*sp); t0 = time.time()
        F = checks(S, rng, 3 if quick else 40)
        print(sp, 'zoneL', S.zL, 'zoneT', 3*S.dl, {k: f"{v[1]} fail / {v[0]}" for k, v in F.items()},
              f"{time.time()-t0:.1f}s", flush=True)
    # end to end, exact counts: every bin holds exactly c letters of the alphabet
    for sp, cs, brute, runs in [((7, 40353610, 7, 2), (1, 2, 3), True, 2 if quick else 6),
                                ((7, 117650, 13, 4), (1, 2), False, 2 if quick else 6),
                                ((7, 117650, 25, 7), (1,), False, 2 if quick else 6),
                                ((11, 1771570, 16, 5), (1, 2), False, 2 if quick else 4),
                                # MUTANT MD: dl one below the least value (meets only Q^dl p^(3dl) >= p^(2s)): must fail
                                ((11, 1771570, 16, 4), (1,), False, 2 if quick else 6)]:
        S = Split(*sp)
        for c in cs:
            bad = 0; tot = 0; t0 = time.time()
            for _ in range(runs):
                A = make_alphabet(S, rng, c); r = rng.randrange(S.b - 1)
                y, h, rec = suf_plus(S, rng, A, r)
                ok = (not rec['dead'] and all(v == c for v in rec['counts'])
                      and all(rec[k] for k in ('u<b-1', 'eta<top', 'y<B', 'res', 'p!|eta', 'lows', 'zoneL in A')))
                n = zoneT_count(S, y, h, A, brute) if ok else -1
                ok = ok and n == c**(3*S.dl)
                tot += 1; bad += (not ok)
                if not ok: print('  FAIL', sp, c, rec, n, flush=True)
            print(sp, f'c={c}: end-to-end runs {tot}, failures {bad} (zone-T count must equal c^(3dl) = {c**(3*S.dl)} of p^(3dl) = {S.p**(3*S.dl)}; '
                  f"{'brute force' if brute else 'exact DFS'}) {time.time()-t0:.1f}s", flush=True)
