# Second referee of P16: own exhaustive check of Proposition S (a) sign identity and (c) exact projection,
# and of the kernel formula K and Chapman-Kolmogorov, written without reading verify16.py or propS_check.py.
# Letters 0..b-1; R = first r letters' chosen labels; A forbidden list. G^sigma(A): R-counts = sigma, other letters
# distinct and not in A (and not in R, automatically, since R letters are counted).
import itertools, math
from fractions import Fraction as Fr

def in_G(word, R, sig, A):
    cnt = {x: 0 for x in R}
    seen = set()
    for c in word:
        if c in cnt:
            cnt[c] += 1
        else:
            if c in A or c in seen:
                return False
            seen.add(c)
    return all(cnt[x] == sig[i] for i, x in enumerate(R))

def K(b, r, u, n, sp, s, nprime):
    # kernel sigma' -> sigma for nprime further iid letters after n letters in state sp
    d = [s[i] - sp[i] for i in range(len(s))]
    if min(d) < 0:
        return Fr(0)
    D = sum(d)
    if D > nprime:
        return Fr(0)
    F = b - r - u - (n - sum(sp))
    arr = math.factorial(nprime) // (math.factorial(nprime - D) * math.prod(math.factorial(x) for x in d))
    ff = math.perm(F, nprime - D) if F >= nprime - D and F >= 0 else 0
    return Fr(arr * ff, b ** nprime)

def T(word, R, s, A, eps, sign):
    # count on R equal s; non-R letters distinct, not in A, all with eps = sign
    if not in_G(word, R, s, A):
        return 0
    return int(all(eps[c] == sign for c in word if c not in R))

def check(b, R, A, lo, lw, k, sig):
    r, u = len(R), len(A)
    nonR = [x for x in range(b) if x not in R]
    N = lo + lw - sum(sig)
    svals = list(itertools.product(*[range(x + 1) for x in sig]))
    signs = list(itertools.product((1, -1), repeat=len(nonR)))
    bad_a = bad_c = pairs = 0
    for o in itertools.product(range(b), repeat=lo):
        for w in itertools.product(range(b), repeat=lw):
            pairs += 1
            lhs = int(in_G(o + w, R, sig, A))
            tot = Fr(0)
            for sv in signs:
                eps = dict(zip(nonR, sv))
                for s in svals:
                    ws = tuple(sig[i] - s[i] for i in range(r))
                    tot += T(o, R, s, A, eps, 1) * T(w, R, ws, A, eps, -1)
            if Fr(2 ** N, len(signs)) * tot != lhs:
                bad_a += 1
    # (c) projection: average over completions of w above its first k letters
    for o in itertools.product(range(b), repeat=lo):
        for wk in itertools.product(range(b), repeat=k):
            tot = Fr(0)
            for sv in signs:
                eps = dict(zip(nonR, sv))
                for s in svals:
                    ws = tuple(sig[i] - s[i] for i in range(r))
                    sub = Fr(0)
                    for wc in itertools.product(range(b), repeat=lw - k):
                        sub += T(o, R, s, A, eps, 1) * T(wk + wc, R, ws, A, eps, -1)
                    tot += sub / b ** (lw - k)
            lhs = Fr(2 ** N, len(signs)) * tot
            # predicted: 1[o+wk in G^{sp}] K(sp -> sig), sp = R-counts of o+wk
            ow = o + wk
            sp = tuple(sum(1 for c in ow if c == x) for x in R)
            pred = Fr(0)
            if all(sp[i] <= sig[i] for i in range(r)) and in_G(ow, R, sp, A):
                pred = K(b, r, u, lo + k, sp, sig, lw - k)
            if lhs != pred:
                bad_c += 1
    return pairs, bad_a, bad_c

def ck_check(b, R, A, n0, n1, n2):
    # Chapman-Kolmogorov and kernel = brute force probability
    r, u = len(R), len(A)
    bad = 0
    states = list(itertools.product(range(3), repeat=r))
    for sp in states:
        for s in states:
            comp = sum(K(b, r, u, n0, sp, t, n1 - n0) * K(b, r, u, n1, t, s, n2 - n1) for t in states)
            if comp != K(b, r, u, n0, sp, s, n2 - n0):
                bad += 1
    # brute: probability from a fixed word in G^{sp} of length n0
    for sp in states:
        # build a word with counts sp and distinct other letters
        word = []
        for i, x in enumerate(R):
            word += [x] * sp[i]
        pool = [x for x in range(b) if x not in R and x not in A]
        need = n0 - len(word)
        if need < 0 or need > len(pool):
            continue
        word += pool[:need]
        word = tuple(word)
        for s in states:
            cnt = sum(1 for ext in itertools.product(range(b), repeat=n2 - n0) if in_G(word + ext, R, s, A))
            if Fr(cnt, b ** (n2 - n0)) != K(b, r, u, n0, sp, s, n2 - n0):
                bad += 1
    return bad

cases = [
    # b, R, A, |o|, |w|, k, sigma
    (4, (0,), (), 1, 2, 1, (2,)),
    (4, (0,), (3,), 2, 2, 1, (1,)),
    (5, (0,), (4,), 1, 3, 1, (2,)),
    (5, (0, 1), (), 1, 3, 1, (2, 1)),
    (5, (0, 1), (4,), 2, 2, 0, (1, 1)),
    (4, (0, 1), (), 2, 2, 1, (2, 2)),
    (5, (2,), (0, 1), 1, 2, 0, (0,)),
]
tp = ta = tc = 0
for c in cases:
    p, a, cc = check(*c)
    tp += p; ta += a; tc += cc
    print("case", c, "pairs", p, "sign-identity mismatches", a, "projection mismatches", cc)
print("total pairs", tp, "mismatches (a)", ta, "(c)", tc)
print("Chapman-Kolmogorov + brute-force kernel mismatches:",
      ck_check(4, (0,), (), 1, 2, 4), ck_check(5, (0, 1), (4,), 1, 2, 4), ck_check(6, (0, 1), (), 2, 3, 5))

# mutation test: a deliberately wrong kernel (F off by one) must be caught
Korig = K
def K(b, r, u, n, sp, s, nprime):
    return Korig(b, r, u, n + 1, sp, s, nprime)
p, a, cc = check(5, (0, 1), (), 1, 3, 1, (2, 1))
print("mutated kernel: projection mismatches", cc, "(must be > 0)")
