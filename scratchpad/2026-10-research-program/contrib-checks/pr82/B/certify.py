"""Referee B, PR 82: my own necessary list at m = 7*2^i and an independent certifier.
List (my reading of the necessary conditions, taken as a superset):
  row g=1: x = y odd, 7 !| y, Z = y^3,     N in 1..13,  |N Z|_m <= B1
  row g=4: x = 2y, y odd, 7 !| y, Z = y^3, N in 1..111, |N Z|_m <= B1
  row g=7: x = 7y, y odd,        Z = 49y^3, N in 1..13, |N Z|_m <= B7
  (+ at i = 22, 23 the rule |2Z|_m <= B2 for the g = 7 row)
Certifier: for each listed x and each end, two equal labels inside the window at l = E (positions
square 2 <= p <= E-3, cube 2 <= k <= E-5 high or -E <= k <= -1 low), labels recomputed from the definitions
S(p) = floor(b [lam x^2 b^(lam p - 1)]_{m^2} / m^2), C(k) = floor(b [x^3 b^k]_{m^3} / m^3) by modular powers.
usage: python3 certify.py i [B1 B7 B2] """
import sys, math, os
STRICT = os.environ.get("STRICT") == "1"

def cube_roots_odd(w, n):
    """all odd y mod 2^n with y^3 = w mod 2^n (w odd): exactly one (cubing permutes odd residues)."""
    if n <= 0:
        return [0]
    y = 1
    for k in range(1, n):            # y correct mod 2^k -> lift to 2^(k+1)
        if (y ** 3 - w) % (1 << (k + 1)):
            y += 1 << k
    assert (y ** 3 - w) % (1 << n) == 0
    return [y]

def solve(c, t, i, hmax):
    """odd y with 0 < y < hmax and c y^3 = t mod 7*2^i"""
    m = 7 << i
    e = (c & -c).bit_length() - 1
    if e >= i:
        return []
    if t == 0 or ((t & -t).bit_length() - 1) != e:
        return []
    n = i - e
    Q = 1 << n
    w = ((t >> e) * pow(c >> e, -1, Q)) % Q
    out = []
    for y0 in cube_roots_odd(w, n):
        y = y0
        while y < hmax:
            if y > 0 and (c * y ** 3 - t) % m == 0:
                out.append(y)
            y += Q
    return out

def make_list(i, B1, B7, B2):
    m = 7 << i
    xs = {}
    for N in range(1, 14):
        if STRICT and N == 7: continue
        for t in range(-B1, B1 + 1):
            for y in solve(N, t, i, m):
                if y % 7:
                    xs.setdefault(y, set()).add(("g1", N, t))
    for N in range(1, 112):
        if STRICT and N % 7 == 0 and N not in (7, 14): continue
        for t in range(-B1, B1 + 1):
            for y in solve(N, t, i, m // 2):
                if y % 7:
                    xs.setdefault(2 * y, set()).add(("g4", N, t))
    for N in range(1, 14):
        for t in range(-B7, B7 + 1):
            for y in solve(49 * N, t, i, m // 7):
                xs.setdefault(7 * y, set()).add(("g7", N, t))
    if B2:
        for t in range(-B2, B2 + 1):
            if t % 2 == 0 and t % 4 == 2:
                for y in solve(98, t, i, m // 7):
                    xs.setdefault(7 * y, set()).add(("g7two", 2, t))
    return xs

class Dig:
    def __init__(s, m, x):
        s.m, s.b, s.x = m, m + 1, x
        s.M2, s.M3 = m * m, m ** 3
        s.X = x ** 3
        s.x2 = x * x
        s.q2, s.s = divmod(s.x2, m)
    def S(s, p, hi):                       # from the definition
        e = p - 1 if hi else -p - 1
        v = (s.x2 if hi else -s.x2) * pow(s.b, e, s.M2) % s.M2
        return s.b * v // s.M2
    def C(s, k):
        return s.b * (s.X * pow(s.b, k, s.M3) % s.M3) // s.M3

def sq_positions_for_label(d, v, hi, E):
    """p in [2, E-3] with S(p) = v, via the closed form of S (candidates are re-checked by S itself)"""
    m, s, q2 = d.m, d.s, d.q2
    g = math.gcd(s, m)
    mg = m // g
    inv = pow(s // g, -1, mg) if mg > 1 else 0
    out = []
    for N in (v, v - 1):
        if not (0 <= N < m):
            continue
        if hi:   # N = q2 + (p-1)s mod m
            rhs, off = N - q2, 1
        else:    # N = m-1-q2 + (p+1)s mod m
            rhs, off = N - (m - 1 - q2), -1
        if rhs % g:
            continue
        r = (rhs // g) * inv % mg
        p = r + off
        while p < 2:
            p += mg
        while p <= E - 3:
            out.append(p)
            p += mg
            if len(out) > 4:
                break
    return out

def certify_end(d, hi, E, budget=200000):
    m = d.m
    if hi:
        ks = range(2, E - 4)
    else:
        ks = range(-1, -E - 1, -1)
    seen = {}
    Y = d.X * pow(d.b, ks[0], d.M3) % d.M3
    step = d.b if hi else pow(d.b, -1, d.M3)
    n = 0
    for k in ks:
        v = d.b * Y // d.M3
        for p in sq_positions_for_label(d, v, hi, E):
            if d.S(p, hi) == v and d.C(k) == v:
                return ("SC", k, p, v)
        if v in seen:
            k2 = seen[v]
            if d.C(k) == d.C(k2) and k != k2:
                return ("CC", k2, k, v)
        seen[v] = k
        Y = Y * step % d.M3
        n += 1
        if n >= budget:
            break
    # second pass: cube positions spread over the whole window (deterministic pseudo-random)
    import random
    rng = random.Random(m * 1000003 + d.x * 2 + (1 if hi else 0))
    for _ in range(budget // 4):
        k = rng.choice(ks)
        v = d.C(k)
        for p in sq_positions_for_label(d, v, hi, E):
            if d.S(p, hi) == v:
                return ("SC", k, p, v)
    return None

def main():
    i = int(sys.argv[1])
    B1 = int(sys.argv[2]) if len(sys.argv) > 2 else 164
    B7 = int(sys.argv[3]) if len(sys.argv) > 3 else 46
    B2 = int(sys.argv[4]) if len(sys.argv) > 4 else 0
    only = sys.argv[5] if len(sys.argv) > 5 else None
    m = 7 << i
    E = -(-9 * m // 100)
    Lp = -(-92 * m // 1000)
    xs = make_list(i, B1, B7, B2)
    rows = {}
    for x, tags in xs.items():
        for tg in tags:
            rows.setdefault(tg[0], set()).add(x)
    print(f"i={i} m={m} E={E} Lp={Lp} listed={len(xs)} rows=" + " ".join(f"{k}:{len(v)}" for k, v in sorted(rows.items())), flush=True)
    if only == "count":
        return
    fails = []
    nsc = ncc = 0
    rowsel = os.environ.get("ROWS")
    for x in sorted(xs):
        if rowsel and not any(tg[0] == rowsel for tg in xs[x]):
            continue
        d = Dig(m, x)
        for hi in (True, False):
            w = certify_end(d, hi, E)
            if w is None:
                fails.append((x, "hi" if hi else "lo"))
                print("NOCERT", x, "hi" if hi else "lo", sorted(xs[x])[:3], flush=True)
            else:
                if w[0] == "SC": nsc += 1
                else: ncc += 1
    print(f"i={i} ends certified: SC={nsc} CC={ncc} failed={len(fails)}", flush=True)

if __name__ == "__main__":
    main()
