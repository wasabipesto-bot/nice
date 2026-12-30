"""Referee B, pull request 268: exact checks of the early-depth lemmas, written from the recorded
definitions (C4.36 §2, C4.44 §2, the family of C4.63, `nu` of C4.65). Standard library only; exact
fractions. One process, a size limit (WORK_LIMIT) on the number of (path, test) evaluations."""
import sys
from fractions import Fraction as F
from itertools import product
from math import gcd

WORK_LIMIT = 400_000_000
work = 0


def tick(k=1):
    global work
    work += k
    if work > WORK_LIMIT:
        raise SystemExit("size limit reached")


def digit(b, q, x):
    return x // b**q % b


# ---------- tests (C4.63 family; C4.48 Test) ----------
# a test: dict(arity, atoms=[(w, letters tuple)], due=tuple, weighted=bool, name)
def lam(b, j):
    return 1 - F(2 * j, b)


def centre(z, i, b):
    if z["weighted"]:
        tot = sum((w for w, _ in z["atoms"]), F(0))
        pr = F(1)
        for t in z["due"]:
            pr *= lam(b, min(i, t))
        return tot * pr
    return lam(b, i) ** z["arity"]


def total(z):
    return sum((w for w, _ in z["atoms"]), F(0))


def deficit(z, b):
    return centre(z, 0, b) - total(z)


def charge_M(z, p):
    """least M with every coordinate putting at most M/p on any letter (ChargeBound)."""
    best = F(0)
    for q in range(z["arity"]):
        marg = {}
        for w, xs in z["atoms"]:
            marg[xs[q]] = marg.get(xs[q], F(0)) + w
        if marg:
            best = max(best, max(marg.values()))
    return best * p


def value(z, i, path):
    # fresh at 2*min(i, due): nonzero and not among the first 2*min(i,due) letters
    used = {}
    v = F(0)
    ws = {w for w, _ in z["atoms"]}
    if len(ws) == 1:  # equal weights: count alive atoms, multiply once
        w0 = next(iter(ws))
        cnt = 0
        for _, xs in z["atoms"]:
            ok = True
            for q, x in enumerate(xs):
                n = 2 * min(i, z["due"][q])
                if n not in used:
                    used[n] = set(path[:n])
                if x == 0 or x in used[n]:
                    ok = False
                    break
            cnt += ok
        return w0 * cnt
    for w, xs in z["atoms"]:
        if w == 0:
            continue
        ok = True
        for q, x in enumerate(xs):
            n = 2 * min(i, z["due"][q])
            if n not in used:
                used[n] = set(path[:n])
            if x == 0 or x in used[n]:
                ok = False
                break
        if ok:
            v += w
    return v


def dev(z, i, path, b):
    tick(len(z["atoms"]) + 1)
    return value(z, i, path) - centre(z, i, b)


def bin_test(p, R, c, t):
    b = p * R
    return dict(name=f"bin c={c} t={t}", arity=1, due=(t,), weighted=True,
                atoms=[(F(1, p), (x,)) for x in range(c, b, R)])


def word_test(p, R, n, E, C, s, renormalise=False):
    b = p * R
    mod = R**n * E
    X = [x for x in range(b**n) if x % mod == C % mod]
    good = [x for x in X if len({digit(b, q, x) for q in range(n)}) == n]
    den = len(good) if renormalise else len(X)
    atoms = [(F(1, den), tuple(digit(b, q, x) for q in range(n))) for x in good] if den else []
    kind = "ordinary" if E == 1 else "narrow"
    return dict(name=f"word {kind} C={C}", arity=n, due=(s,) * n, weighted=False, atoms=atoms,
                population=len(X), repeats=len(X) - len(good), kind=kind)


def family(p, R, n, s, extras):
    T = [bin_test(p, R, c, t) for c in range(R) for t in range(s + 1)]
    T += [word_test(p, R, n, 1, C, s) for C in range(R**n)]
    T += [word_test(p, R, n, R, C, s) for C in range(R**(n + 1))]
    return T + extras


def vacant():
    return dict(name="vacant", arity=0, due=(), weighted=True, atoms=[])


def empty_ordinary():
    return dict(name="empty ordinary", arity=0, due=(), weighted=False, atoms=[])


def weighted_extra(p, R, s):
    # arity 3, deadlines (0, 1, s): pairs of consecutive letters, weight 1/(2p) each (M = 1/2... per coordinate)
    b = p * R
    return dict(name="weighted extra", arity=3, due=(0, 1, s), weighted=True,
                atoms=[(F(1, 2 * p), (u % b, (u + 1) % b, (u + 2) % b)) for u in range(p)])


def ordinary_extra(p, R, n, s):
    # ordinary centre, all deadlines s, total weight 1 - 1/p: deficit 1/p <= n^2 M / p
    b = p * R
    w = (1 - F(1, p)) / p
    return dict(name="ordinary extra (deficit 1/p)", arity=2, due=(s, s), weighted=False,
                atoms=[(w, (u % b, (u + 3) % b)) for u in range(1, p + 1)])


# ---------- paths, weight (C4.36 §2, Law.mass) ----------
def root_path(p, R, i, a0, a):
    b = p * R
    m = p**i
    c = pow(R**i, -1, m) if m > 1 else 0
    y = a0 + p * a
    W = [R**i * (c * pow(y, e, m) % m) for e in (2, 3)]
    out = []
    for l in range(i):
        out.append(digit(b, l, W[0]))
        out.append(digit(b, l, W[1]))
    return tuple(out)


def mass_and_factors(p, R, path):
    """weight through len(path) letters; returns (weight, list of (k, factor)) with k = letters
    already used in the bin before this letter; zero on a zero, a repeat or over the cap."""
    w = F(1)
    used = [0] * R
    seen = set()
    facs = []
    for x in path:
        c = x % R
        m = p - (1 if c == 0 else 0)
        k = used[c]
        if x == 0 or x in seen:
            return F(0), facs, "illegal"
        if not k < p // 2:
            return F(0), facs, "cap"
        f = F(p, m - k)
        facs.append((k, f))
        w *= f
        used[c] += 1
        seen.add(x)
    return w, facs, "live"


def stepsize(a, M):
    return 2 * a * (M + 1)


def windows(p, R, n, k, t):
    b = p * R
    return (2 * R**(n + 1) <= b**n and R**(n + 1) * p**(n - k) <= b**n
            and R**(n + 1) <= b**(n - t) and R**(n + 1) * p**(n - t) <= b**(n - k))


def has_windows(p, R, n):
    return any(windows(p, R, n, k, t) for k in range(n) for t in range(n + 1))
