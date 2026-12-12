"""XII-2 round 2, check2.py (2026-12-12): exact checks of every new lemma of PROOF2.md.  Std lib only.
Usage: check2.py [part ...]; default all parts.  Exit 0 iff all pass.  Lemma names follow PROOF2.md."""
import sys, os, random, math, subprocess, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
import check
from check import fam1, cube_digit, psi_formula, qf, lam, factor
from lib2 import hcoef, segments, seg_model, seg_exact, seg_digits, cube_root_unity, is_prime
from xlib import digits

FAILS = []
def ok(cond, part, msg):
    if not cond:
        FAILS.append((part, msg))
        if sum(1 for f in FAILS if f[0] == part) <= 5: print("  FAIL", part, msg, flush=True)

# ---------------- Lemma T (transverse wall sweep) ----------------
def part_T(lo=1001, hi=40001, cap_window=60):
    """Lemma T: M = D H, D odd >= 23, H even >= 32, gcd(D, H) = 1, family digit (t = +-1).
    (i) second difference of psi along k_i = k_0 + iH/2 equals tH/(2D) mod 1 (exact), q(k_i + d) = q(k_i) mod M;
    (ii) every window of ceil(0.29 M) consecutive positions in [-2M, 2M] has two equal cube digits (first cap_window bases);
    (iii) the inequality chain for every D in [23, 2000] odd, H in {32, 34, ..., 400}: N >= 0.58D - 2(2D+1)/H - 1,
          n = floor((N-1)/2), n^2/D >= 2 * (4M+1)/(HM) (with M = DH), 4w < 1."""
    nb = nd = 0; longest = 0.0
    for b in range(lo, hi + 1, 4):
        m = b - 1; M = m // 4
        choices = []
        for D in sorted(d for d in divisors_odd(M) if d >= 23):
            H = M // D
            if H % 2 == 0 and H >= 32 and math.gcd(D, H) == 1: choices.append((D, H))
        if not choices: continue
        nb += 1
        for x, t, p in fam1(b):
            for D, H in choices[:2]:
                S0 = (1 - t * p) % H; d = D if S0 % 2 else 2 * D
                k0 = (S0 - d) // 2
                ks = [k0 + i * (H // 2) for i in range(6)]
                ps = [psi_formula(M, t, p, k) for k in ks]
                for i in range(4):
                    sd = ps[i + 2] - 2 * ps[i + 1] + ps[i]
                    ok((sd - Fr(t * H, 2 * D)).denominator == 1, 'T', ("identity", b, x, D))
                for k in ks:
                    ok((qf(t, p, k + d) - qf(t, p, k)) % M == 0, 'T', ("q", b, x, D))
            nd += 1
            if nb <= cap_window:
                W = -(-29 * M // 100); seen = {}; start = -2 * M; best = 0
                for k in range(-2 * M, 2 * M + 1):
                    dg = cube_digit(b, x, k)
                    if dg in seen and seen[dg] >= start: start = seen[dg] + 1
                    seen[dg] = k; best = max(best, k - start + 1)
                ok(best < W, 'T', ("window", b, x, best, W)); longest = max(longest, best / M)
    for D in range(23, 2001, 2):
        for H in range(32, 401, 2):
            if math.gcd(D, H) != 1: continue
            M = D * H; w = Fr(4 * M + 1, H * M)
            N = 0.58 * D - 2 * (2 * D + 1) / H - 1; n = math.floor((math.floor(N) - 1) / 2)
            ok(4 * w < 1 and n >= 1 and Fr(n * n, D) > 2 * w, 'T', ("ineq", D, H))
    print("T (Lemma T): %d qualifying bases %d..%d, %d digits; longest distinct run in [-2M, 2M] / M = %.3f (first %d bases); inequality grid D <= 2000, H <= 400" % (nb, lo, hi, nd, longest, cap_window))
def divisors_odd(M):
    f = factor(M); ds = [1]
    for p, k in f.items():
        if p == 2: continue
        ds = [d * p ** i for d in ds for i in range(k + 1)]
    return ds

# ---------------- Lemma Sq (square segments) ----------------
def part_S(nw=80):
    """Lemma Sq: model digit (eps = 0) = true digit of n^2 at every position >= 3 above a segment start (big integers);
    Z is an AP along each of the four segments with slope R, 2U - R, 2U - T, T (j coordinate, up/down as stated),
    and d = 4 f0 is congruent mod 4 to -C*, C* - B*, B* - A*, A*."""
    random.seed(3); n = 0
    for _ in range(nw):
        b = 4 * random.randrange(60, 500) + 1; m = b - 1; M = m // 4
        a = 2 * random.randrange(1, m // 2); c = 2 * random.randrange(1, m // 2)
        if a == c: continue
        u = random.randrange(8, 90); v = random.randrange(8, 90); L = u + v
        nn = a * ((b ** u - 1) // m) * b ** v + c * ((b ** v - 1) // m)
        d2 = digits(nn * nn, b, 2 * L)
        R, T, U = c * c // 4, a * a // 4, a * c // 4
        As, Bs, Cs = Fr(a * a, m), Fr(2 * a * c, m), Fr(c * c, m)
        slope = {'bot': R, 'nbot': 2 * U - R, 'ntop': 2 * U - T, 'top': T}
        icpt = {'bot': -Cs, 'nbot': Cs - Bs, 'ntop': Bs - As, 'top': As}
        for name, (lo, hi, dr) in segments(u, v).items():
            prev = None
            for j in range(0, hi - lo):
                l = lo + j if dr == 1 else hi - 1 - j
                dm, Z, d, f0 = seg_model(b, a, c, u, v, l)
                if l - lo >= 3:
                    ok(dm == d2[l], 'S', ("digit", b, a, c, u, v, l)); n += 1
                ok(((d - icpt[name]) / 4).denominator == 1, 'S', ("intercept", name))
                if prev is not None: ok((Z - prev - slope[name]) % M == 0, 'S', ("slope", name, b))
                prev = Z
    print("S (Lemma Sq): %d positions against big-integer n^2, slopes and intercepts on all segment positions" % n)

# ---------------- covering lemmas ----------------
def eis_val(V, w, P): return (V[0] + V[1] * w) % P
def eis_abs(V): return math.sqrt(V[0] * V[0] - V[0] * V[1] + V[1] * V[1])
def odd_lift(x, P): x %= P; return x if x % 2 else x + P
def part_C(ntests=300):
    """Lemma Cov2 and Cov3 by brute force: random P = 1 mod 3 in [12500, 60000], random slopes from the core set,
    random shifts and target points: an AP solution exists within the stated coordinate errors (Cov2: rho_J = 2/(3 sqrt P),
    rho_Z = 2|V|/(3 sqrt P); Cov3: 2|B|, 2|A|, 2|AB| over 3 sqrt P on a random attained plane point);
    plane spacing: g | M always, g | P when alpha + beta - gamma is odd (gcd of the form over a lattice basis)."""
    random.seed(17); n2 = n3 = 0
    primes = [P for P in range(12505, 60000, 6) if is_prime(P)]
    for _ in range(ntests):
        P = random.choice(primes); M = 2 * P; w0 = cube_root_unity(P)
        w = random.choice([w0, w0 * w0 % P]); t = random.choice([1, -1])
        Vs = [(0, 1), (2 * t, 2 * t - 1), (2 * t - 1, 2 * t), (2 * t, -1), (2 * t + 1, 1)]
        V = random.choice(Vs); Vi = odd_lift(eis_val(V, w, P), P); C0 = random.randrange(M)
        rJ = 2 / (3 * math.sqrt(P)); rZ = 2 * eis_abs(V) / (3 * math.sqrt(P))
        J0, Z0 = random.random(), random.random()
        found = False
        for j in range(math.ceil((J0 - rJ) * M), math.floor((J0 + rJ) * M) + 1):
            Z = (Vi * j + C0) % M
            for Zl in (Z - M, Z, Z + M):
                if abs(Zl / M - Z0) <= rZ: found = True
        ok(found, 'C', ("Cov2", P, V)); n2 += 1
    rel = []  # (A, B, (alpha, beta, gamma)) Eisenstein pairs used in PROOF2
    for eps in (1, -1):
        N = 5 + 2 * eps
        rel += [((0, 1), (-1, -1), (1, 1, -1)), ((0, 1), (2 * eps, -1), (1, N, 2 * eps)), ((-1, -1), (2 * eps + 1, 1), (1, N, 2 * eps)),
                ((0, 1), (2 * eps + 1, 1), (1, -N, -1 - 2 * eps)), ((-1, -1), (2 * eps, -1), (1, -N, -1 - 2 * eps))]
    for t in (1, -1):
        N = 5 - 2 * t; Cc = (2 * t, 2 * t - 1); Dd = (2 * t - 1, 2 * t)
        rel += [((0, 1), Cc, (1 - 2 * t, N, 2 * t)), ((0, 1), Dd, (-2 * t, N, 2 * t - 1)), (Cc, Dd, (2, -1, 1) if t == 1 else (-14, 21, -5))]
    for A, B, (al, be, ga) in rel:
        # exact relation alpha B + beta A = gamma A B in Z[w] (w^2 = -1 - w)
        def mul(X, Y): return (X[0] * Y[0] - X[1] * Y[1], X[0] * Y[1] + X[1] * Y[0] - X[1] * Y[1])
        lhs = (al * B[0] + be * A[0], al * B[1] + be * A[1]); AB = mul(A, B)
        ok(lhs == (ga * AB[0], ga * AB[1]), 'C', ("relation", A, B))
        ok(math.gcd(math.gcd(al, be), ga) == 1, 'C', ("primitive", A, B))
        for _ in range(12):
            P = random.choice(primes); M = 2 * P; w0 = cube_root_unity(P)
            Ai, Bi = odd_lift(eis_val(A, w0, P), P), odd_lift(eis_val(B, w0, P), P)
            C1, C2 = random.randrange(M), random.randrange(M)
            # lattice L = {(j,k,Z): Z = Ai j = Bi k mod M}; basis (1, Bi^-1 Ai, Ai), (0, Bi^-1 M?, ...) -> use generators
            iB = pow(Bi, -1, M)
            gens = [(1, iB * Ai % M, Ai), (0, M, 0), (0, 0, M), (M, 0, 0)]
            g = 0
            for x in gens: g = math.gcd(g, al * x[0] + be * x[1] - ga * x[2])
            ok(M % g == 0 and ((al + be - ga) % 2 == 0 or P % g == 0), 'C', ("spacing", A, B, g))
            # Cov3: random point of an attained plane near the centre; brute-force search in the error box
            j0 = random.randrange(M); Z0 = (Ai * j0 + C1) % M; k0 = (iB * (Z0 - C2)) % M
            # move along the plane by a random real vector in its direction (solve for Z from J, K)
            J = j0 + random.uniform(-0.2, 0.2) * M; K = k0 + random.uniform(-0.2, 0.2) * M
            Zr = (al * J + be * K - (al * j0 + be * k0 - ga * Z0)) / ga
            rho = [2 * eis_abs(B) / (3 * math.sqrt(P)) * M, 2 * eis_abs(A) / (3 * math.sqrt(P)) * M, 2 * eis_abs(A) * eis_abs(B) / (3 * math.sqrt(P)) * M]
            found = False
            for j in range(math.ceil(J - rho[0]), math.floor(J + rho[0]) + 1):
                Z = (Ai * j + C1) % M; k = (iB * (Z - C2)) % M
                for dz in range(-3, 4):
                    Zl = Z + dz * M
                    if abs(Zl - Zr) <= rho[2]:
                        for dk in range(-3, 4):
                            if abs(k + dk * M - K) <= rho[1]: found = True
            ok(found, 'C', ("Cov3", A, B, P)); n3 += 1
    print("C (Cov2, Cov3, relations, spacing): %d Cov2 tests, %d relations, %d Cov3 tests" % (n2, len(rel), n3))

# ---------------- core digits, intercepts, omega-omega ----------------
def core_bases(Plo, Phi, step=1):
    out = []
    for P in range(Plo, Phi):
        if P % 6 == 1 and is_prime(P): out.append(P)
    return out[::step]
def core_info(P):
    M = 2 * P; m = 4 * M; b = m + 1
    fam = [(x, t, p) for x, t, p in fam1(b) if p % 2 == 1]
    return b, m, M, fam
def part_W(Plo=12500, Phi=100000, step=1, nwords_step=60):
    """Core facts and the omega-omega elimination: for M = 2P: exactly three p-odd digits, m-2 among them; for the
    omega-omega pair (both orders): (4) B* = eps/P mod 4 (as rationals), (5) A* + C* = odd/2 - 1/(2P); the pigeonhole:
    one listed pair of segments has intercept distance <= 0.8; and on sampled words (every nwords_step-th core prime,
    three u values) that pair's I-restricted model digit sets intersect."""
    nb = nwd = 0; worst = 0
    for P in core_bases(Plo, Phi, step):
        b, m, M, fam = core_info(P); nb += 1
        ok(len(fam) == 3 and any(x == m - 2 for x, t, p in fam), 'W', ("three", P))
        om = [(x, t) for x, t, p in fam if x != m - 2]
        for (a, ta), (c, tc) in ((om[0], om[1]), (om[1], om[0])):
            ra, rc = a // 2, c // 2; eps = ta * tc
            As, Bs, Cs = Fr(a * a, m), Fr(2 * a * c, m), Fr(c * c, m)
            ok(((Bs - Fr(eps, P)) / 4).denominator == 1, 'W', ("(4)", P))
            s = As + Cs + Fr(1, 2 * P); ok(s.denominator == 2 and s.numerator % 2 == 1, 'W', ("(5)", P))
            d = {'bot': -Cs, 'nbot': Cs - Bs, 'ntop': Bs - As, 'top': As}
            def cd(x, y): z = (x - y) % 4; return min(z, 4 - z)
            pairs = [('bot', 'top'), ('bot', 'nbot'), ('top', 'ntop'), ('bot', 'ntop'), ('top', 'nbot')]
            best = min(pairs, key=lambda pr: cd(d[pr[0]], d[pr[1]]))
            ok(cd(d[best[0]], d[best[1]]) <= Fr(4, 5), 'W', ("pigeonhole", P)); worst = max(worst, float(cd(d[best[0]], d[best[1]])))
            if (nb - 1) % nwords_step == 0:
                L = -(-b // 5)
                for u in (math.ceil(0.2929 * M), L // 2, L - math.ceil(0.2929 * M)):
                    v = L - u; sg = segments(u, v)
                    def dset(name):
                        return set(seg_digits(b, a, c, u, v, name, range(int(0.002 * M) + 1, math.ceil(0.29 * M)))[0])
                    ok(dset(best[0]) & dset(best[1]), 'W', ("collision", P, a, c, u)); nwd += 1
    print("W (core, omega-omega): %d primes in [%d, %d); worst best-pair intercept distance %.3f (<= 0.8 needed); %d words with the collision found" % (nb, Plo, Phi, worst, nwd))

def part_R(Plo=12500, Phi=40000, step=1, nwords_step=60):
    """R1 (m-2 with an omega-digit, both orders): (a) the nonresonant slopes reduce mod P into {w, 2t+(2t-1)w, 2t-1+2tw};
    (b) the m-2 square: class-0 digits 4z, 1 <= z <= 0.29M (high, digits after the point of (a/m)^2 by long division) and
    3 <= z <= 0.29M (low, b-adic); (c) box floors: the m-2 cube digit at every k in the box ranges equals 4 zbar + floor
    (1 in H1, 2 in H2, 3 in L); (d) on sampled words: (6) violated => class-0 or pairwise collision found;
    (6) holds => (7) holds and the box collision is found."""
    nb = nwd = 0; n6 = n7 = 0
    for P in core_bases(Plo, Phi, step):
        b, m, M, fam = core_info(P); nb += 1; w0 = cube_root_unity(P)
        om = [(x, t) for x, t, p in fam if x != m - 2]
        allowed = set()
        for w in (w0, w0 * w0 % P):
            for t in (1, -1):
                for V in ((0, 1), (2 * t, 2 * t - 1), (2 * t - 1, 2 * t)): allowed.add(eis_val(V, w, P))
        for x, tx in om:
            for a, c in ((m - 2, x), (x, m - 2)):
                R, T, U = c * c // 4, a * a // 4, a * c // 4
                non = [s for s, nm in ((R, 'bot'), (2 * U - R, 'nbot'), (2 * U - T, 'ntop'), (T, 'top'))
                       if not ((a == m - 2 and nm == 'top') or (c == m - 2 and nm == 'bot'))]
                ok(all(s % P in allowed for s in non), 'R', ("slopes", P))
        # (b), (c) on every nwords_step-th prime
        if (nb - 1) % nwords_step == 0:
            a = m - 2; N = math.ceil(0.29 * M) + 6
            hs = digits(a * a * b ** N // (m * m) % b ** N, b, N)[::-1]   # digits 1..N after the point
            ok(all(hs[j - 1] == 4 * j - 8 for j in range(3, N + 1)), 'R', ("high class 0", P))
            ls = digits(a * a * pow(m * m, -1, b ** N) % b ** N, b, N)
            ok(all(ls[k] == 4 * k + 8 for k in range(1, N)), 'R', ("low class 0", P))
            for k in range(int(0.15 * M) + 1, math.ceil(0.29 * M), 97):
                for sg, ks, lo_, hi_, fl in ((1, k, 0.005, 0.285, 1), (1, k, 0.61, 0.90, 2), (-1, -k, 0.715, 0.96, 3)):
                    z = (-k * k + sg * 4 * k - 2) % M
                    if lo_ < z / M < hi_:
                        ok(cube_digit(b, m - 2, ks) == 4 * z + fl, 'R', ("box floor", P, k, fl))
        # (d) intercepts of every R1 ordered pair; words for every (6)-pair and for sampled violating pairs
        L = -(-b // 5)
        for x, tx in om:
            for a, c in ((m - 2, x), (x, m - 2)):
                As, Bs, Cs = Fr(a * a, m), Fr(2 * a * c, m), Fr(c * c, m)
                icpt = {'bot': -Cs, 'nbot': Cs - Bs, 'ntop': Bs - As, 'top': As}
                names = [nm for nm in ('bot', 'nbot', 'ntop', 'top') if not ((a == m - 2 and nm == 'top') or (c == m - 2 and nm == 'bot'))]
                dval = {nm: icpt[nm] % 4 for nm in names}
                ds = sorted(dval.values())
                def cd(p_, q_): z = (p_ - q_) % 4; return min(z, 4 - z)
                viol6 = any(not (Fr(95, 100) < d < Fr(375, 100)) for d in ds) or any(cd(ds[i], ds[j]) <= Fr(72, 100) for i in range(3) for j in range(i + 1, 3))
                ok(sum(ds) % 4 in (Fr(1, M), 4 - Fr(1, M)), 'R', ("sum", P))
                if viol6:
                    n6 += 1
                    if (n6 - 1) % nwords_step: continue
                else:
                    n7 += 1; xx, yy = ds[0], ds[1]
                    ok(Fr(121, 100) < xx < Fr(196, 100) and Fr(248, 100) < yy < Fr(303, 100), 'R', ("(7)", P, a, c, float(xx), float(yy)))
                for u in (math.ceil(0.2929 * M), L - math.ceil(0.2929 * M)):
                    v = L - u; sg = segments(u, v); nwd += 1
                    js = range(int(0.002 * M) + 1, math.ceil(0.29 * M))
                    dsets = {}
                    for nm in names:
                        dl, d = seg_digits(b, a, c, u, v, nm, js); dsets[nm] = set(dl)
                        ok(d == dval[nm], 'R', ("intercept", P))
                    if viol6:
                        zero = {4 * z for z in range(3, int(0.29 * M) + 1)}
                        sqcol = any(dsets[n1] & dsets[n2] for i, n1 in enumerate(names) for n2 in names[i + 1:]) or any(dsets[n] & zero for n in names)
                        ok(sqcol, 'R', ("(6) violated but no square collision", P, a, c, u))
                    else:
                        if a == m - 2:
                            nm = [n for n in names if dval[n] == xx][0]; lo_, hi_, fl = (0.005, 0.285, 1) if xx <= Fr(17, 10) else (0.61, 0.90, 2); sgn = 1
                        else:
                            nm = [n for n in names if dval[n] == yy][0]; lo_, hi_, fl = 0.715, 0.96, 3; sgn = -1
                        cube = set()
                        for k in range(int(0.15 * M) + 1, math.ceil(0.29 * M)):
                            z = (-k * k + sgn * 4 * k - 2) % M
                            if lo_ < z / M < hi_: cube.add(4 * z + fl)
                        ok(cube & dsets[nm], 'R', ("box collision", P, a, c, u))
    print("R (R1): %d core primes [%d, %d); ordered R1 pairs: %d violate (6), %d satisfy (6) ((7) checked, box collision found in both extreme u); %d words built" % (nb, Plo, Phi, n6, n7, nwd))

def part_L():
    """Lemma Box numbers: inequality (10) for each box (l_I = 0.14, l_K = 0.288, l_H in {0.28, 0.29, 0.245}, |V| = sqrt 7)
    at P = 200000 and on a grid up to 1e12 (left side increasing, right side decreasing in P); and the certificate
    cert.py for 12,500 <= P < 200,000 (exit code 0)."""
    for lH in (0.28, 0.29, 0.245):
        for P in [200000, 200003, 250000, 10 ** 6, 10 ** 8, 10 ** 12]:
            lhs = (0.07 - 1 / P) * (0.144 - 4 / (3 * math.sqrt(P))) * (lH / 2 - 4 * math.sqrt(7) / (3 * math.sqrt(P)))
            ok(lhs > 1 / (2 * math.sqrt(P)), 'L', ("(10)", lH, P))
    t0 = time.time()
    r = subprocess.run([sys.executable, '-I', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cert.py'), '12500', '200000'], capture_output=True, text=True)
    print("   cert.py 12500 200000:", r.stdout.strip(), "exit", r.returncode, "(%.1f s)" % (time.time() - t0))
    ok(r.returncode == 0, 'L', "certificate")
    print("L (Lemma Box (10) and the certificate)")

PARTS = dict(T=part_T, S=part_S, C=part_C, W=part_W, R=part_R, L=part_L)
if __name__ == '__main__':
    sel = [a for a in sys.argv[1:] if a in PARTS] or list(PARTS)
    for k in sel:
        t0 = time.time(); PARTS[k](); print("   part %s: %.1f s, failures so far %d" % (k, time.time() - t0, len(FAILS)), flush=True)
    print("ALL PASS" if not FAILS else "FAILURES: %d" % len(FAILS))
    sys.exit(1 if FAILS else 0)
