# Referee B, PR 44: exact collision tests on real bases b = 8P+1 for the residual digit classes of PROOF §§2.3-5.
# Uses ends.py (my own digit generators, self-tested against big-int arithmetic).
import sys, time, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ends import badic_digits, frac_digits

def isprime(n):
    if n < 2: return False
    for p in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]:
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]:
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def cube_roots_mod_P(t, P):
    t %= P
    return [x for x in range(1, P) if pow(x, 3, P) == t] if P < 100 else _cr(t, P)

def _cr(t, P):
    # all x in [1,P) with x^3 = t mod P; brute-force-free: find via exponent when P = 2 mod 3, else by a primitive root
    if P % 3 == 2:
        return [pow(t, (2 * P - 1) // 3, P)]
    # P = 1 mod 3: find one root by Adleman-Manders-Miller-like brute over a cosets: simple search over g^k
    # find primitive cube root of unity w
    for g in range(2, 1000):
        w = pow(g, (P - 1) // 3, P)
        if w != 1: break
    # one root: search x = r^((P-1)/3 stuff) -- simple: try candidates x = t^e * w^j for exponent e solving 3e=1 mod (P-1)/3^k
    q = P - 1; k = 0
    while q % 3 == 0: q //= 3; k += 1
    # if t is a cube: x0 = t^{inv(3) mod q} lands in coset; fix by search over 3^k-th roots of unity
    e = pow(3, -1, q)
    x0 = pow(t, e, P)
    # x0^3 = t * zeta with zeta a 3^k-th root of unity; search zeta-correction among 3^k-th roots
    for g in range(2, 2000):
        z = pow(g, q, P)  # generator candidate of 3-Sylow
        Z = [pow(z, i, P) for i in range(3 ** k)]
        if len(set(Z)) == 3 ** k: break
    for c in Z:
        x = x0 * c % P
        if pow(x, 3, P) == t % P:
            return sorted({x, x * w % P, x * w * w % P})
    return []

def lift(xP, P, cond):
    """odd A in (0,4P) with A = xP mod P satisfying cond(A)."""
    return [A for A in (xP, xP + P, xP + 2 * P, xP + 3 * P) if A % 2 == 1 and 0 < A < 4 * P and cond(A)]

from array import array
class seqs(dict):
    def __init__(self, digit, P, count):
        self.d = digit; self.P = P; self.n = count
    def __missing__(self, key):
        b = 8 * self.P + 1; m = 8 * self.P; end, k = key
        if end == 'low':
            v = array('q', badic_digits(self.d ** k, m ** k, b, self.n, k == 3))
        else:
            v = array('q', [0] + frac_digits(self.d ** k, m ** k, b, self.n))  # index i = depth from top
        self[key] = v
        return v

def main(P, out):
    assert isprime(P)
    b = 8 * P + 1; m = 8 * P; L = -(-b // 5)
    l = -(-6 * P // 10); Bl = L - l
    cache = {}
    def S(digit):
        if digit not in cache:
            cache[digit] = seqs(digit, P, Bl + 2)
        return cache[digit]
    cases = []
    for eps in (1, -1):
        # (3,1): 3A^3 = 4P + eps mod 8P
        t = (4 * P + eps) * pow(3, -1, P) % P
        for r in cube_roots_mod_P(t, P):
            for A in lift(r, P, lambda A: (3 * A ** 3 - 4 * P - eps) % (8 * P) == 0):
                cases.append(('3,1', eps, A))
        # (2,2): A^3 = 2P + eps mod 4P
        for r in cube_roots_mod_P(eps, P):
            for A in lift(r, P, lambda A: (A ** 3 - 2 * P - eps) % (4 * P) == 0):
                cases.append(('2,2' + ('triv' if pow(A, 2, P) == 1 else 'nontriv'), eps, A))
        # (2,6): A^3 = 2P + 3 eps mod 4P
        for r in cube_roots_mod_P(3 * eps, P):
            for A in lift(r, P, lambda A: (A ** 3 - 2 * P - 3 * eps) % (4 * P) == 0):
                cases.append(('2,6', eps, A))
    # keep one root per (class, eps) except keep all classes 2,2nontriv/triv distinct
    seen = set(); sel = []
    for c in cases:
        if (c[0], c[1]) not in seen: seen.add((c[0], c[1])); sel.append(c)
    print('P', P, 'P mod 3', P % 3, 'cases', len(cases), 'selected', sel, file=out, flush=True)
    total_hits_min = None
    for cls, eps, A in sel:
        cache.clear()
        y = A
        partners = sorted({(A + 2 * P) % (4 * P), (4 * P - A) % (4 * P)})
        for ys in partners:
            assert ys % 2 == 1 and ((ys - A) % P == 0 or (ys + A) % P == 0)
            sign = '+' if (ys - A) % P == 0 else '-'
            cube_digit, sq_digit = 2 * y, 2 * ys
            # four orientations: cube digit on top/bottom, short/long
            for cube_end in ('top', 'low'):
                for cube_short in (True, False):
                    cube_len = l if cube_short else Bl
                    sq_end = (('low' if cube_end == 'top' else 'top') if cube_short else cube_end)
                    sq_dig = sq_digit if cube_short else cube_digit
                    d = min(cube_len / P, 0.8)
                    Sw = int((0.7998 - d / 2) * P)
                    sqs = S(sq_dig)[(sq_end, 2)]
                    cbs = S(cube_digit)[(cube_end, 3)]
                    sq_win = [sqs[p] for p in range(2, 2 * Sw + 1)]
                    cb_win = [cbs[k] for k in range(2, cube_len - 4)]
                    sqset = set(sq_win)
                    rep = len(sq_win) - len(sqset)
                    hits = sum(1 for x in set(cb_win) if x in sqset)
                    rec = (cls, eps, sign, cube_end, 'short' if cube_short else 'long', len(sq_win), len(cb_win), rep, hits)
                    print(*rec, file=out, flush=True)
                    if total_hits_min is None or hits + rep < total_hits_min: total_hits_min = hits + rep
            # direct-sweep check of s' = 1 case: squares p/P in [.54,.59] at low (eps=1) or top (eps=-1)
            if cls == '2,2triv':
                for end, rng in ((('low' if eps == 1 else 'top'), (0.54, 0.59)), (('top' if eps == 1 else 'low'), (0.10, 0.14))):
                    sqs = S(cube_digit)[(end, 2)]; cbs = S(cube_digit)[(end, 3)]
                    sw = set(sqs[p] for p in range(int(rng[0] * P), int(rng[1] * P) + 1))
                    cb = set(cbs[k] for k in range(2, l - 4))
                    print('sweep', cls, eps, end, rng, 'hits', len(sw & cb), file=out, flush=True)
    print('min over configs of (repeats+hits):', total_hits_min, file=out, flush=True)

if __name__ == '__main__':
    t0 = time.time()
    for P in map(int, sys.argv[1:]):
        main(P, sys.stdout)
    print('elapsed', round(time.time() - t0, 1))
