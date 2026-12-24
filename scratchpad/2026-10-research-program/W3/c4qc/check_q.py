"""C4Q independent check (plain Python, exact integers).

1. `pinned_*`: the pinned definitions transcribed afresh from
   Z12/src-df752ab/conjectures/lean/NicenessConjectures/{Basic,Statements}.lean
   (len, dig, lowDigits, rootLen, rootBound, lengthRoots, DigitSumOK, sieveRoots = A,
   commonTop, forcedDigits, joinWindow, JoinPasses, JoinInput), with the window optionally
   cut to its lowest w digits (w = s is the pinned test).
2. `frontier_closure`: the exact frontier F(k) (k suffixes, F(k) = largest common
   neighbourhood among prefixes) by a different algorithm from frontier.c: the closure system
   of intersections of neighbourhoods N(y) (every common neighbourhood is such an
   intersection), each closed set C paired with its extent {y : C subset of N(y)}.
3. `verify`: re-check a witness rectangle pair by pair with the pinned definitions.

Usage: python3 -I check_q.py brute b_from b_to w   (w = -1 means w = s)
       python3 -I check_q.py verify file            (witness lines of frontier.c output)
"""
import sys


def digits(b, x):
    out = []
    while x > 0:
        out.append(x % b)
        x //= b
    return out


def plen(b, x):
    return len(digits(b, x))


def dig(b, x, i):
    return x // b ** i % b


def low_digits(b, x, k):
    return [dig(b, x, i) for i in range(k)]


def root_len(b):
    return (b + 3) // 5


def root_bound(b, e1, e2):
    return max(b - 2, 0) // (e1 + e2) + 1


def in_A(b, n):
    if n >= b ** root_bound(b, 2, 3):
        return False
    if plen(b, n ** 2) + plen(b, n ** 3) != b:
        return False
    m = b - 1
    return (n ** 2 + n ** 3) % m == (b * (b - 1) // 2) % m  # Nat.ModEq m a c : a % m = c % m


def common_top(b, u, v, k):
    if plen(b, u) != plen(b, v):
        return []
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
    out = []
    for p, q in zip(du, dv):
        if p != q:
            break
        out.append(p)
    return out[:k]


def forced(b, x, y):
    s = root_len(b) // 2
    B = b ** s
    n = x * B + y
    return (low_digits(b, n ** 2, s) + low_digits(b, n ** 3, s)
            + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def window(b, x, y):
    s = root_len(b) // 2
    n = x * b ** s + y
    return [dig(b, n ** 3, root_len(b) + i) for i in range(s)]


def passes(b, x, y, w=None):
    s = root_len(b) // 2
    if w is None:
        w = s
    n = x * b ** s + y
    if not in_A(b, n):
        return False
    f = forced(b, x, y)
    if len(set(f)) != len(f):
        return False
    win = window(b, x, y)[:w]
    return all(d not in win for d in f)


def valid_x(b, x):
    L = root_len(b); s = L // 2
    return b ** max(L - s - 1, 0) <= x < b ** (L - s)  # Nat subtraction: L - s - 1 >= 0 here


def frontier_closure(b, w):
    L = root_len(b); s = L // 2
    U, B = b ** (L - s), b ** s
    xs = range(b ** (L - s - 1), U)
    Ny = {}
    for y in range(B):
        nb = frozenset(x for x in xs if passes(b, x, y, w))
        if nb:
            Ny[y] = nb
    closed = set()
    for y, nb in Ny.items():
        new = {nb}
        for C in closed:
            I = C & nb
            if I:
                new.add(I)
        closed |= new
    F = {}
    for C in closed:
        ext = sum(1 for nb in Ny.values() if C <= nb)
        for k in range(1, ext + 1):
            if F.get(k, 0) < len(C):
                F[k] = len(C)
    edges = sum(len(v) for v in Ny.values())
    return edges, [F[k] for k in sorted(F)]


def main():
    if sys.argv[1] == 'brute':
        b0, b1, w = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        for b in range(b0, b1 + 1):
            s = root_len(b) // 2
            ww = s if w < 0 or w > s else w
            edges, F = frontier_closure(b, ww)
            print(f"b={b} s={s} w={ww} edges={edges} frontier=" +
                  " ".join(f"{k + 1}:{v}" for k, v in enumerate(F)), flush=True)
    elif sys.argv[1] == 'verify':
        bad = good = 0
        for line in open(sys.argv[2]):
            if line.startswith('b=') and ' w=' in line:
                parts = dict(p.split('=', 1) for p in line.split() if '=' in p and p.split('=')[0] in ('b', 'w', 'mode'))
                b, w, mode = int(parts['b']), int(parts['w']), parts['mode']
            if line.startswith('witness'):
                toks = line.split()
                k, F = int(toks[1][2:]), int(toks[2][2:])
                A = [int(t) for t in toks[3].split('=')[1].strip('[]').split(',')]
                Bv = [int(t) for t in toks[4].split('=')[1].strip('[]').split(',')]
                if toks[3].startswith('Y'):
                    Y, X = A, Bv
                else:
                    X, Y = A, Bv
                s = root_len(b) // 2
                assert mode == 'lo'
                ok = (len(set(X)) == len(X) and len(set(Y)) == len(Y)
                      and all(valid_x(b, x) for x in X) and all(0 <= y < b ** s for y in Y)
                      and all(passes(b, x, y, w) for x in X for y in Y))
                ok = ok and len(A) == k and len(Bv) == F
                good += ok
                bad += (not ok)
                if not ok:
                    print('FAIL', line.strip())
        print(f"verified witnesses: {good} ok, {bad} failed")


if __name__ == '__main__':
    main()
