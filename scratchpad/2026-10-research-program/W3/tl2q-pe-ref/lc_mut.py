"""Referee check of Lemma C of W3/TL-2Q-PE.md, written from the statement only (no code of W3/tl2q-pe/ read).

For b = 2q, a used set U, n >= 2 and a class c = (c2, c3) mod 2^n:
  * G_n(S; c) by a direct count (all n square and n cube digits, distinct, in S, congruences mod 2^n);
  * the lower configurations (n-1 digits each, classes mod 2^(n-1)), their completions, formula (2.1);
  * the involutions tau_l of the proof (matching in S_l by increasing order), the glued tau = tau_{l*},
    checked to be an involution off Fix_x that flips rho2 and keeps rho3 and Delta'; the same for cubes;
  * |Fix_x|, |Fix_y| <= Lambda * G_{n-1};  theta exactly, against Lambda*(2D/F' + max(D^2,F')/(F'(F'-1))).
Usage: python3 lc.py MODE   (MODE = all10 | all14 | adv)
"""
import sys, itertools, random
from fractions import Fraction as Fr

def enum(S, n, c2, c3, b, mod):
    """all (xs, ys) of length n, 2n distinct letters of S, sum x_l b^l = c2, sum y_l b^l = c3 (mod mod)."""
    out = []
    S = sorted(S)
    def rec(l, xs, ys, X, Y, used):
        if l == n:
            if X % mod == c2 % mod and Y % mod == c3 % mod:
                out.append((tuple(xs), tuple(ys)))
            return
        bl = b ** l
        m = min(mod, 2 ** (l + 1))  # prune on the bits already fixed
        for y in S:
            if y in used: continue
            Y2 = Y + y * bl
            if (Y2 - c3) % m: continue
            for x in S:
                if x in used or x == y: continue
                X2 = X + x * bl
                if (X2 - c2) % m: continue
                used.add(x); used.add(y)
                rec(l + 1, xs + [x], ys + [y], X2, Y2, used)
                used.discard(x); used.discard(y)
    rec(0, [], [], 0, 0, set())
    return out

def imb(Sp, h, par):
    tot = 0
    for a in range(par, 2 ** (h - 1), 2):
        n1 = sum(1 for s in Sp if s % 2 ** h == a)
        n2 = sum(1 for s in Sp if s % 2 ** h == a + 2 ** (h - 1))
        tot += abs(n1 - n2)
    return tot

def partner(Sl, x, h):
    """matching of the proof in S_l: classes a mod 2^(h-1), halves a and a+2^(h-1) mod 2^h, increasing order."""
    a = x % 2 ** (h - 1)
    L1 = sorted(s for s in Sl if s % 2 ** h == a)
    L2 = sorted(s for s in Sl if s % 2 ** h == a + 2 ** (h - 1))
    if x in L1:
        i = L1.index(x); return L2[i] if i < len(L2) else None
    i = L2.index(x); return L1[i] if i < len(L1) else None

def tau(om, S, n, which):
    """glued involution; which = 'x' (square letters) or 'y'. Returns (image or None if fixed)."""
    xs, ys = list(om[0]), list(om[1])
    if which == 'y': xs, ys = ys, xs
    for l in range(n - 1):
        h = n - l
        H = set(xs[:l]) | set(ys[:l + 1])
        Sl = [s for s in S if s not in H]
        a2 = partner(Sl, xs[l], h)
        if a2 is None: continue
        x0 = xs[l]
        nx = [a2 if v == x0 else (x0 if v == a2 else v) for v in xs]
        ny = list(ys)  # MUTATION: no exchange at the other word
        if which == 'y': nx, ny = ny, nx
        return (tuple(nx), tuple(ny))
    return None

def check(b, U, n, c2, c3, do_tau=True, direct=True):
    q = b // 2
    S = [s for s in range(b) if s not in U]
    f = [sum(1 for s in S if s % 2 == p) for p in (0, 1)]
    fmin, fmax = min(f), max(f)
    if fmin < 2 * n: return None
    Fp = b - len(U) - 2 * (n - 1)
    mod_lo = 2 ** (n - 1)
    lower = enum(S, n - 1, c2 % mod_lo, c3 % mod_lo, b, mod_lo)
    G1 = len(lower)
    Gn = len(enum(S, n, c2, c3, b, 2 ** n)) if direct else None
    # (2.1) and completions
    tot21 = Fr(0); totc = 0; D = 0
    info = {}
    for om in lower:
        X = sum(x * b ** l for l, x in enumerate(om[0])); Y = sum(y * b ** l for l, y in enumerate(om[1]))
        r2 = ((c2 - X) // 2 ** (n - 1)) % 2 if (c2 - X) % 2 ** (n - 1) == 0 else None
        r2 = (((c2 - X) % 2 ** n) >> (n - 1)) & 1
        r3 = (((c3 - Y) % 2 ** n) >> (n - 1)) & 1
        rem = set(om[0]) | set(om[1])
        fp = [sum(1 for s in S if s % 2 == p and s not in rem) for p in (0, 1)]
        comp = fp[r2] * (fp[r3] - (r2 == r3))
        totc += comp
        Dp = fp[0] - fp[1]; D = max(D, abs(Dp))
        e2, e3 = (-1) ** r2, (-1) ** r3
        tot21 += Fr(Fp * (Fp - 1) + (e2 + e3) * (Fp - 1) * Dp + e2 * e3 * (Dp * Dp - Fp), 4)
        info[om] = (r2, r3, Dp)
    bad = []
    if Gn is None: Gn = totc
    if totc != Gn: bad.append("completions != direct G_n")
    if tot21 != Gn: bad.append("(2.1) != G_n")
    # Lambda
    Lam = Fr(1)
    for l in range(n - 1):
        h = n - l
        I = max(imb(S, h, 0), imb(S, h, 1))
        Lam *= Fr(fmax * (I + 2 * l + 1), (fmin - 2 * l) * (fmin - 2 * l - 1))
    fixx = fixy = 0
    if do_tau:
        lowset = set(lower)
        for which in ('x', 'y'):
            nfix = 0; s_e_delta = 0; s_e_phi = 0; fsum_delta = 0; fsum_phi = 0
            for om in lower:
                r2, r3, Dp = info[om]
                eA = (-1) ** (r2 if which == 'x' else r3); eB = (-1) ** (r3 if which == 'x' else r2)
                t = tau(om, S, n, which)
                s_e_delta += eA * Dp; s_e_phi += eA * eB * (Dp * Dp - Fp)
                if t is None:
                    nfix += 1; fsum_delta += eA * Dp; fsum_phi += eA * eB * (Dp * Dp - Fp); continue
                if t not in lowset: bad.append(f"tau_{which} leaves the lower configurations"); break
                if tau(t, S, n, which) != om: bad.append(f"tau_{which} not an involution"); break
                s2, s3, Dq = info[t]
                if which == 'x' and not (s2 != r2 and s3 == r3 and Dq == Dp): bad.append("tau_x parity/Delta"); break
                if which == 'y' and not (s3 != r3 and s2 == r2 and Dq == Dp): bad.append("tau_y parity/Delta"); break
            if s_e_delta != fsum_delta or s_e_phi != fsum_phi: bad.append(f"sum identity fails ({which})")
            if Fr(nfix) > Lam * G1: bad.append(f"|Fix_{which}| > Lambda G_(n-1)")
            if which == 'x': fixx = nfix
            else: fixy = nfix
    theta = Fr(4 * Gn, Fp * (Fp - 1) * G1) - 1
    bound = Lam * (Fr(2 * D, Fp) + Fr(max(D * D, Fp), Fp * (Fp - 1)))
    if abs(theta) > bound: bad.append("theta bound fails")
    if theta > Fr(b * b, Fp * (Fp - 1)) - 1 or theta < -1: bad.append("trivial theta range fails")
    return dict(G1=G1, Gn=Gn, theta=theta, bound=bound, Lam=Lam, fixx=fixx, fixy=fixy, bad=bad)

def run(cases, do_tau=True, label="", direct=True):
    nc = nb = 0; worst = (0, None); tight = (0, None)
    for (b, U, n, c2, c3) in cases:
        r = check(b, U, n, c2, c3, do_tau, direct)
        if r is None: continue
        nc += 1
        if r['bad']:
            nb += 1
            if nb <= 10: print("FAIL", b, sorted(U), n, c2, c3, r['bad'])
        if abs(r['theta']) > worst[0]: worst = (abs(r['theta']), (b, sorted(U), n, c2, c3, float(r['theta']), float(r['bound'])))
        if r['bound'] > 0 and abs(r['theta']) / r['bound'] > tight[0]:
            tight = (abs(r['theta']) / r['bound'], (b, sorted(U), n, c2, c3, float(r['theta']), float(r['bound'])))
    print(f"{label}: cases {nc}, failures {nb}; largest |theta| {float(worst[0]):.4f} at {worst[1]}; "
          f"largest |theta|/bound {float(tight[0]):.4f} at {tight[1]}", flush=True)

mode = sys.argv[1]
if mode == 'mut':
    random.seed(1)
    cs=[(14,{0,1},3,c2,c3) for c2 in range(8) for c3 in range(8)]
    run(cs[:20],True,'MUTANT b=14 n=3 U={0,1} 20 classes')
    sys.exit()
random.seed(20261224)
if mode == 'all10':
    for n in (2,):
        cs = [(10, set(U), n, c2, c3) for k in range(0, 11, 2) for U in itertools.combinations(range(10), k)
              for c2 in range(2 ** n) for c3 in range(2 ** n)]
        run(cs, True, f"b=10 n={n}, every U of even size, every c")
elif mode == 'all14':
    cs = [(14, set(U), 2, c2, c3) for k in range(0, 15, 2) for U in itertools.combinations(range(14), k)
          for c2 in range(4) for c3 in range(4)]
    run(cs, False, "b=14 n=2, every U of even size, every c (no tau)")
    cs = [(14, set(U), 2, c2, c3) for k in range(0, 15, 2) for U in itertools.combinations(range(14), k)
          if random.random() < 0.05 for c2 in range(4) for c3 in range(4)]
    run(cs, True, "b=14 n=2, 5% of the U, every c, with tau")
elif mode == 'adv':
    def adv_sets(b, n):
        q = b // 2; out = []
        lim = q - 2 * n  # largest u_pi allowed by f_min >= 2n
        for r in range(4):
            cls = [s for s in range(b) if s % 4 == r]
            for k in range(2, min(len(cls), lim) + 1, 2):
                out.append(set(cls[:k])); out.append(set(cls[-k:]))
        for r in range(8):
            cls = [s for s in range(b) if s % 8 == r]
            for k in range(2, min(len(cls), lim) + 1, 2): out.append(set(cls[:k]))
        for p in (0, 1):
            par = [s for s in range(b) if s % 2 == p]
            for k in range(2, lim + 1, 2): out.append(set(par[:k])); out.append(set(random.sample(par, k)))
        for _ in range(12):
            k = 2 * random.randint(1, lim)
            out.append(set(random.sample(range(b), min(k, b - 4 * n))))
        # mixed: one parity filled to the limit inside a class mod 4, plus the other parity in a class mod 4
        out.append(set([s for s in range(b) if s % 4 == 0][:lim]) | set([s for s in range(b) if s % 4 == 1][:2]))
        return out
    for (b, n, ncl) in ((22, 3, 12), (26, 3, 12), (22, 4, 2), (26, 4, 2)):
        cs = []
        for U in adv_sets(b, n):
            cl = [(c2, c3) for c2 in range(2 ** n) for c3 in range(2 ** n)]
            for c2, c3 in (cl if len(cl) <= ncl else random.sample(cl, ncl)):
                cs.append((b, U, n, c2, c3))
        if n == 4:
            cs = random.sample(cs, min(len(cs), 8))
            run(cs[:2], True, f"b={b} n=4, 2 adversarial cases WITH tau, G_n via completions", direct=False)
            run(cs[2:], False, f"b={b} n=4, 6 adversarial cases, no tau, G_n via completions", direct=False)
        else:
            run(cs, True, f"b={b} n={n}, adversarial U (classes mod 4, 8, one parity, random), {ncl} random classes each")
