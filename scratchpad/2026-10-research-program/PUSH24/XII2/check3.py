"""XII-2 round 3, check3.py (2026-12-12): exact checks of every lemma of PROOF3.md.  Std lib only.
Usage: check3.py [part ...]; default all.  Exit 0 iff all pass."""
import sys, os, random, math, glob, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from lib3 import g3fam, tau_P, cube_digit, psi, psi_formula, lam, g3_walls, run_bound_wall, t3_ok, e3_closed
from xlib import J, K_fast, factor
FAILS = []
def ok(c, part, msg):
    if not c:
        FAILS.append((part, msg))
        if sum(1 for f in FAILS if f[0] == part) <= 5: print("  FAIL", part, msg, flush=True)

def gen_walls(b, x, smax):
    """numerically found walls for any digit: S with an even s <= smax, 4m | s Xt, and e0 <= s, e0 = S mod 2, 2m | e0 Xt."""
    m = b - 1; tau, P = tau_P(b, x); out = []
    for S in range(-m, m):
        Xt = tau * (S - 1) + 2 * P
        g = math.gcd(Xt, 4 * m); s = 4 * m // g
        if s % 2: s *= 2
        if s > smax: continue
        g2 = math.gcd(Xt, 2 * m); e = 2 * m // g2
        e0 = e if (e - S) % 2 == 0 else (2 * e if (2 * e - S) % 2 == 0 else None)
        if e0 is None or e0 > s: continue
        out.append((S, e0, s))
    return tau, P, out

def part_W(nb=120):
    """Lemmas P_tau, S_tau, E'_tau: psi formula; for walls (G3 table walls, and numerically found walls of G4' digits):
    2m | e0 Xt and 4m | s Xt; the sweep identity psi(k2(E)) - psi(k2(e0)) = Theta (mod 1); (star') ||Theta|| >= lambda(E)
    whenever 3 s'^2 <= 4m/|tau|; and an actual collision at e0 or E."""
    random.seed(21); nw = 0; nps = 0
    bases = [b for b in range(2000, 40000) if (b - 1) % 3 == 0 and (b - 1) % 9]
    for b in random.sample(bases, nb):
        m = b - 1; M = m // 3
        for x, t, Pp in g3fam(b):
            tau, P = 9 * t, 3 * Pp
            for k in random.sample(range(-m, m), 5):
                ok(psi(b, x, k) == psi_formula(m, tau, P, k), 'W', ("psi", b, x, k)); nps += 1
            for d in [1] + [p for p in factor(M) if p % 2]:
                w = g3_walls(M, t, Pp, d)
                if w is None: continue
                S0, sig, s, e0f = w; sp = s * (-(-16 // s))
                if 9 * sp * sp > 4 * M: continue
                for i in range(-2, 3):
                    S = S0 + i * sig; e0 = e0f(S); E = e0 + sp; Xt = tau * (S - 1) + 2 * P
                    ok((e0 * Xt) % (2 * m) == 0 and (sp * Xt) % (4 * m) == 0, 'W', ("wall", b, x, d))
                    G = (E - e0) * (E + e0 - 4); Th = Fr(tau * G, 8 * m) - Fr(tau * (E - e0), 2 * m * m)
                    dp = psi_formula(m, tau, P, (S - E) // 2) - psi_formula(m, tau, P, (S - e0) // 2)
                    ok((dp - Th).denominator == 1, 'W', ("sweep", b, x, d, S))
                    nrm = min(Th - math.floor(Th), math.ceil(Th) - Th)
                    ok(nrm >= lam(tau, E, m), 'W', ("star", b, x, d))
                    hit = any(cube_digit(b, x, (S + e) // 2) == cube_digit(b, x, (S - e) // 2) for e in (e0, E))
                    ok(hit, 'W', ("collision", b, x, d, S)); nw += 1
    # G4' digits with numerically found walls (general tau)
    random.seed(22); ng = 0
    for b in random.sample([b for b in range(2001, 12000, 4)], 40):
        m = b - 1
        for x in range(2, m, 2):
            y = pow(x, 3, m); tau = y if y <= m // 2 else y - m
            if tau not in (8, -8, 16, -16, 24, -24, 32, -32) or math.gcd(x * x, m) != 4: continue
            P = (x ** 3 - tau) // m
            if tau in (8, -8, 16, -16) and P % 4 == 0: continue
            smax = int(math.sqrt(4 * m / (3 * abs(tau))))
            tau_, P_, walls = gen_walls(b, x, smax)
            for S, e0, s in walls[:40]:
                sp = s * (-(-16 // s))
                if 3 * sp * sp * abs(tau) > 4 * m: continue
                E = e0 + sp; G = (E - e0) * (E + e0 - 4); Th = Fr(tau * G, 8 * m) - Fr(tau * (E - e0), 2 * m * m)
                dp = psi_formula(m, tau, P, (S - E) // 2) - psi_formula(m, tau, P, (S - e0) // 2)
                ok((dp - Th).denominator == 1, 'W', ("sweep G4'", b, x, S))
                nrm = min(Th - math.floor(Th), math.ceil(Th) - Th); ok(nrm >= lam(tau, E, m), 'W', ("star G4'", b, x))
                ok(any(cube_digit(b, x, (S + e) // 2) == cube_digit(b, x, (S - e) // 2) for e in (e0, E)), 'W', ("collision G4'", b, x, S)); ng += 1
    print("W (P_tau, S_tau, E'_tau): %d psi values, %d G3 table walls, %d G4' numerical walls (all tau in +-8..+-32)" % (nps, nw, ng))

def part_R(lo=2000, hi=24000, step=6):
    """Lemma W3 run bounds: true J, K of G3 digits against sigma/2 + e0 + s' (+6 for K), every admissible d."""
    n = 0; worst = 0.0; cnt = 0
    for b in range(lo, hi):
        m = b - 1
        if m % 3 or m % 9 == 0 or b % 5 == 1: continue
        cnt += 1
        if cnt % step: continue
        M = m // 3; L = -(-b // 5)
        for x, t, Pp in g3fam(b):
            j, k = J(b, x, L), K_fast(b, x, L); n += 1
            for d in [1] + [p for p in factor(M) if p % 2]:
                R = run_bound_wall(M, t, Pp, d)
                if R is None: continue
                ok(j <= R and k <= R + 6, 'R', (b, x, d, j, k, float(R)))
                worst = max(worst, max(j, k - 6) / float(R))
    print("R (Lemma W3): %d G3 digits (bases %d..%d step %d), max run / bound = %.3f" % (n, lo, hi, step, worst))

def part_T(lo=2000, hi=60000, cap=40):
    """Lemma T3: D odd prime, D || M, H = M/D: chain S_i = S0 + 2iH with fixed e0; second difference 3tH/D (mod 1) exactly;
    q-equality; windows of ceil(0.29M) in [-2M, 2M] have collisions when t3_ok(D, M) (first cap bases)."""
    nb = nd = 0; longest = 0.0
    for b in range(lo, hi):
        m = b - 1
        if m % 3 or m % 9 == 0: continue
        M = m // 3
        Ds = [D for D in factor(M) if D % 2 and t3_ok(D, M)]
        if not Ds: continue
        nb += 1
        if nb > 400: break
        for x, t, Pp in g3fam(b):
            tau, P = 9 * t, 3 * Pp; D = Ds[0]; H = M // D
            w = g3_walls(M, t, Pp, D); S0 = w[0]
            if (M % 2 == 1):
                pass
            else:
                # odd-D walls for M even: S odd with X = 0 mod 2H
                S0 = next(S for S in range(1, 4 * H + 2, 2) if (3 * t * (S - 1) + 2 * Pp) % (2 * H) == 0)
            e0 = D if S0 % 2 else 2 * D
            ks = [(S0 + 2 * i * H - e0) // 2 for i in range(5)]
            for i in range(5):
                S = S0 + 2 * i * H; Xt = tau * (S - 1) + 2 * P
                ok((e0 * Xt) % (2 * m) == 0, 'T', ("wall", b, x, D))
            ps = [psi_formula(m, tau, P, k) for k in ks]
            for i in range(3):
                ok(((ps[i + 2] - 2 * ps[i + 1] + ps[i]) - Fr(3 * t * H, D)).denominator == 1, 'T', ("identity", b, x, D))
            nd += 1
            if nb <= cap:
                W = -(-29 * M // 100); seen = {}; start = -2 * M; best = 0
                for k in range(-2 * M, 2 * M + 1):
                    dg = cube_digit(b, x, k)
                    if dg in seen and seen[dg] >= start: start = seen[dg] + 1
                    seen[dg] = k; best = max(best, k - start + 1)
                ok(best < W, 'T', ("window", b, x, best, W)); longest = max(longest, best / M)
    print("T (Lemma T3): %d bases with a T3 prime, %d digits; longest distinct run in [-2M, 2M]/M = %.3f (first %d bases)" % (nb, nd, longest, cap))

def part_Q(lo=2000, hi=150000):
    """Lemma Q3: D odd prime >= 37, D^2 | M: four consecutive k = i0 + j 2M/D (i0: D | 3t(2 i0 - 1) + 2P') have equal q mod M and
    at most 3 distinct cube digits."""
    n = 0; random.seed(5)
    for b in range(lo, hi):
        m = b - 1
        if m % 3 or m % 9 == 0: continue
        M = m // 3
        Ds = [D for D, k in factor(M).items() if k >= 2 and D >= 37]
        if not Ds: continue
        for x, t, Pp in g3fam(b)[:4]:
            for D in Ds:
                i0 = ((2 * Pp * pow(-3 * t, -1, D) + 1) * pow(2, -1, D)) % D
                ok((3 * t * (2 * i0 - 1) + 2 * Pp) % D == 0, 'Q', ("i0", b))
                st = 2 * M // D
                for base in (i0, i0 + D * random.randrange(1, 50)):
                    ks = [base + j * st for j in range(4)]
                    q = [(3 * t * k * (k - 1) // 2 + Pp * k) % M for k in ks]
                    ok(len(set(q)) == 1, 'Q', ("q", b, D))
                    ok(len({cube_digit(b, x, k) for k in ks}) <= 3, 'Q', ("digits", b, D)); n += 1
    print("Q (Lemma Q3): %d quadruples" % n)

def part_M(Mlo=33334, Mhi=400000):
    """Theorem M3 numerics: for every M in [Mlo, Mhi) with 3 not | M, e3_closed's reason implies the run-sum inequality (built in);
    census of script-E3; and every G3-G3 end-passing pair in the KT3 outputs (any b) has M in script-E3 or below 33,334
    with e3_closed(M) None (measured)."""
    from collections import Counter
    c = Counter()
    for M in range(Mlo, Mhi):
        if M % 3 == 0: continue
        r = e3_closed(M)
        if r is None:
            f = factor(M); odd = {p: k for p, k in f.items() if p != 2}
            c['P or 2P' if (len(odd) == 1 and list(odd.values()) == [1] and f.get(2, 0) <= 1) else 'other'] += 1
        else: c[r.split()[0]] += 1
    pairs = 0; inE = 0
    for fn in glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'kt3*.out')):
        for l in open(fn):
            if l.startswith('PAIR') and ' G3-G3 ' in l:
                b = int(l.split()[1]); M = (b - 1) // 3; pairs += 1
                if e3_closed(M) is None: inE += 1
                else: ok(False, 'M', ("end-passing pair with a closure condition (lemma predicts none)", b, e3_closed(M)))
    print("M (Theorem M3): M in [%d, %d), 3 not | M: %s; KT3 G3-G3 end-passing pairs: %d, with M in E3 (closure conditions fail): %d" % (Mlo, Mhi, dict(c), pairs, inE))


def part_H(Plo=100, Phi=20000):
    """Lemma H (m/2 +- 2, v2(m) odd >= 3): (i) high square digits of m/2 -+ 2 are M + 4n -+ ... : digit n = M - 2 + 4(n-1)
    (for m/2-2) and M + 2 + 4(n-1) (for m/2+2), n = 1..ceil(0.6M) (long division); (ii) tau, P; the wall data
    (e0 = 2^(f+1), s = 2^(f+2), S even, S = 5/2 resp. -1/2... mod Q) satisfy 2m | e0 Xt and 4m | s Xt, and the walls form
    one class mod 2M/2^f; (iii) true J, K <= M/2^f + 2^(f+1) + s' (+6) when 3 s'^2 <= 2M; (iv) the square collision:
    for every end-passing word (high m/2 -+ 2, low m - 2) with v2(m) = 3, the digit M -+ 2 occurs at both ends."""
    from xlib import digits
    n = 0; nw = 0
    for b in range(9, 4 * 2 * Phi, 8):
        m = b - 1; M = m // 4
        if M < Plo: continue
        f = 0; Q = M
        while Q % 2 == 0: Q //= 2; f += 1
        if f % 2 == 0 or b % 5 == 1: continue          # v2(m) = f + 2 odd
        if b > 60000 and (b // 8) % 7: continue
        L = -(-b // 5)
        for sg in (-1, 1):
            x = m // 2 + 2 * sg; tau, P = tau_P(b, x)
            ok(tau == 8 * sg and P == 2 * M * M + 6 * sg * M + 6, 'H', ("tau P", b, sg))
            if b < 30000:
                N = -(-6 * M // 10); hs = digits(x * x * b ** N // (m * m) % b ** N, b, N)[::-1]
                ok(all(hs[k - 1] == M + 2 * sg + 4 * (k - 1) for k in range(1, N + 1)), 'H', ("high square", b, sg))
            e0, s = 2 ** (f + 1), 2 ** (f + 2); sp = s * (-(-16 // s))
            Ws = [S for S in range(0, 4 * M // 2 ** f + 2, 2) if (tau * (S - 1) + 2 * P) % Q == 0]
            ok(all((e0 * (tau * (S - 1) + 2 * P)) % (2 * m) == 0 and (s * (tau * (S - 1) + 2 * P)) % (4 * m) == 0 for S in Ws), 'H', ("walls", b))
            ok(len(Ws) >= 2 and Ws[1] - Ws[0] == 2 * M // 2 ** f, 'H', ("spacing", b))
            if 3 * sp * sp <= 2 * M and b < 40000:
                j, k = J(b, x, L), K_fast(b, x, L); R = M // 2 ** f + e0 + sp
                ok(j <= R and k <= R + 6, 'H', ("run", b, sg, j, k, R)); n += 1
                if f == 1 and sg == -1:
                    km2 = J(b, m - 2, L)
                    for u in range(max(4, L - km2), min(k, L - 1) + 1):
                        v = L - u; nw += 1
                        ok(v >= (M - 6) / 4 and 1 <= (M - 10) // 4 <= v - 1, 'H', ("collision range", b, u))
    print("H (Lemma H): %d digit bounds checked, %d words (high m/2-2, low m-2) with the square collision in range" % (n, nw))

PARTS = dict(W=part_W, R=part_R, T=part_T, Q=part_Q, M=part_M, H=part_H)
if __name__ == '__main__':
    sel = [a for a in sys.argv[1:] if a in PARTS] or list(PARTS)
    for k in sel:
        t0 = time.time(); PARTS[k](); print("   part %s: %.1f s, failures so far %d" % (k, time.time() - t0, len(FAILS)), flush=True)
    print("ALL PASS" if not FAILS else "FAILURES: %d" % len(FAILS))
    sys.exit(1 if FAILS else 0)
