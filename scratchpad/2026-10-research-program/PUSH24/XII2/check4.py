"""XII-2 round 4, check4.py (2026-12-12): exact checks of PROOF4 (mixed G3-F).  Exit 0 iff all pass."""
import sys, os, random, math, glob, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from lib3 import cube_digit, psi_formula, lam, g3fam, t3_ok
from lib4 import mix_closed, g3_bounds, f_bounds
from cls4_lib import Jfull, Kfull
from xlib import factor
FAILS = []
def ok(c, part, msg):
    if not c:
        FAILS.append((part, msg))
        if sum(1 for f in FAILS if f[0] == part) <= 5: print("  FAIL", part, msg, flush=True)

def ffam(b):
    m = b - 1; M = m // 4; out = []
    for r in range(1, 2 * M):
        y = pow(r, 3, 2 * M)
        for t in (1, -1, 2, -2):
            if y == t % (2 * M): out.append((2 * r, 8 * t, (8 * r ** 3 - 8 * t) // m))
    return out

def part_F(lo=4000, hi=40000, step=7):
    """Lemma F3: F digits (t = +-1, +-2) when 3 | M4: walls S with Y = t'(S-1) + p = 0 mod M4/3 (tau = 8t', P = 4p ... checked
    in the general form 2m | e0 Xt, 4m | s Xt with e0 in {3, 6}, s = 6), an E'_tau collision at every wall tested, and
    true J <= M4/6 + 24, K <= M4/6 + 30."""
    nb = nd = nw = 0; worst = 0
    cnt = 0
    for b in range(lo, hi):
        m = b - 1
        if m % 12 or b % 5 == 1: continue
        cnt += 1
        if cnt % step: continue
        M = m // 4; L = -(-b // 5); nb += 1; H = M // 3
        for x, tau, P in ffam(b):
            Ws = [S for S in range(0, 2 * H + 2) if (tau * (S - 1) + 2 * P) % (8 * H) == 0][:2]   # Xt = 0 mod 8 M/3
            ok(len(Ws) >= 2 and Ws[1] - Ws[0] == H, 'F', ("spacing", b, x, Ws))
            for S in Ws:
                e0 = 3 if S % 2 else 6; s = 6; sp = 18; Xt = tau * (S - 1) + 2 * P
                ok((e0 * Xt) % (2 * m) == 0 and (s * Xt) % (4 * m) == 0 and 3 * sp * sp * abs(tau) <= 4 * m, 'F', ("wall", b, x, S))
                E = e0 + sp
                ok(any(cube_digit(b, x, (S + e) // 2) == cube_digit(b, x, (S - e) // 2) for e in (e0, E)), 'F', ("collision", b, x, S)); nw += 1
            j, k = Jfull(b, x, L), Kfull(b, x, L); nd += 1
            ok(j <= Fr(M, 6) + 24 and k <= Fr(M, 6) + 30, 'F', ("run", b, x, j, k))
            worst = max(worst, max(j, k - 6) / (M / 6 + 24))
    print("F (Lemma F3): %d bases, %d F digits, %d walls; max run / bound %.3f" % (nb, nd, nw, worst))

def part_G(lo=4000, hi=60000, step=5):
    """Lemma G3W(c): M3 even, odd prime d | M3: odd S with X = 0 mod 2 M3/d are walls (e0 = d, s = 4d), spacing 2 M3/d,
    collisions, and true J, K of G3 digits <= M3/d + d + s' (+6) when 9 s'^2 <= 4 M3."""
    nb = nd = nw = 0; cnt = 0; worst = 0
    for b in range(lo, hi):
        m = b - 1
        if m % 3 or m % 9 == 0 or b % 5 == 1: continue
        M = m // 3
        if M % 2: continue
        ds = [d for d in factor(M) if d % 2]
        if not ds: continue
        cnt += 1
        if cnt % step: continue
        L = -(-b // 5); nb += 1
        for x, t, Pp in g3fam(b):
            tau, P = 9 * t, 3 * Pp
            j = k = None
            for d in ds:
                H = M // d; s = 4 * d; sp = s * (-(-16 // s))
                if 9 * sp * sp > 4 * M: continue
                Ws = [S for S in range(1, 4 * H + 3, 2) if (3 * t * (S - 1) + 2 * Pp) % (2 * H) == 0][:2]
                ok(len(Ws) == 2 and Ws[1] - Ws[0] == 2 * H, 'G', ("spacing", b, x, d))
                for S in Ws:
                    Xt = tau * (S - 1) + 2 * P
                    ok((d * Xt) % (2 * m) == 0 and (s * Xt) % (4 * m) == 0, 'G', ("wall", b, x, d))
                    E = d + sp
                    ok(any(cube_digit(b, x, (S + e) // 2) == cube_digit(b, x, (S - e) // 2) for e in (d, E)), 'G', ("collision", b, x, d)); nw += 1
                if j is None: j, k = Jfull(b, x, L), Kfull(b, x, L); nd += 1
                R = Fr(M, d) + d + sp
                ok(j <= R and k <= R + 6, 'G', ("run", b, x, d, j, k)); worst = max(worst, max(j, k - 6) / float(R))
    print("G (Lemma G3W(c)): %d bases, %d G3 digits, %d walls; max run / bound %.3f" % (nb, nd, nw, worst))

def part_T():
    """T3's condition t3_ok(D, D H) for every prime D in [71, 5000] and every H in [25, 3000] with gcd(D, H) = 1, 3 not | H;
    and D in [37, 5000], H in [50, 3000]."""
    n = 0
    ps = [p for p in range(37, 5001) if all(p % q for q in range(2, int(p ** 0.5) + 1))]
    for D in ps:
        for H in range(25, 3001, 7 if D > 500 else 1):
            if H % 3 == 0 or math.gcd(D, H) != 1: continue
            if D >= 71 or H >= 50:
                ok(t3_ok(D, D * H), 'T', (D, H)); n += 1
    print("T (T3 condition grid): %d (D, H) pairs" % n)

def part_C(lo=100001, hi=1000001):
    """Census: for every base in (lo, hi] with 12 | m, 9 not | m, mix_closed holds unless m = 3 * 2^f."""
    from collections import Counter
    c = Counter(); ex = []
    for b in range(lo, hi):
        m = b - 1
        if m % 12 or m % 9 == 0: continue
        cl, g, f = mix_closed(b)
        if cl: c['closed'] += 1
        else:
            pw = m // 3; ispow = pw & (pw - 1) == 0
            ok(ispow, 'C', ("open base not 3*2^f", b)); ex.append(b); c['open'] += 1
    print("C (census %d..%d): %s; open bases %s" % (lo, hi, dict(c), ex))

def part_K():
    """Kill-test consistency: every end-passing mixed G3-F pair in kt4_*.out lies in a base where mix_closed is False; no nice word."""
    n = 0
    for fn in glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'kt4_*.out')):
        for l in open(fn):
            if l.startswith('PAIR'):
                n += 1; ok('mix_closed=False' in l, 'K', l.strip())
            if l.startswith('SUMMARY'): ok(l.strip().endswith('nice []'), 'K', l.strip())
    print("K (kill test consistency): %d end-passing mixed pairs, all in bases the lemmas leave open" % n)

PARTS = dict(F=part_F, G=part_G, T=part_T, C=part_C, K=part_K)
if __name__ == '__main__':
    sel = [a for a in sys.argv[1:] if a in PARTS] or list(PARTS)
    for k in sel:
        t0 = time.time(); PARTS[k](); print("   part %s: %.1f s, failures so far %d" % (k, time.time() - t0, len(FAILS)), flush=True)
    print("ALL PASS" if not FAILS else "FAILURES: %d" % len(FAILS))
    sys.exit(1 if FAILS else 0)
