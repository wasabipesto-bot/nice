"""Referee B, PR 144: real digits from the definitions (base-b long division; b-adic expansion).
For rows read from allrows.txt (ROW lines of rows.py with a direct collision at term n):
  (a) at k = eps*(r + n h) and j = X C + floor(P/h^2) + i, the cube digit of the end at position k
      equals the square digit at the address rho = R j mod m (the collision that contradicts Lemma B(b));
      the cube digit is computed from its definition, not from D(k);
  (b) the exact ends J(x) and K(x) (first repetition) against ceil(m/10).
Usage: python3 digits.py allrows.txt COUNT SEED
"""
import sys
from random import Random


def high_digit(num, den, b, j):
    """digit j >= 1 after the point of num/den in base b (0 <= num < den)."""
    return b * (num * pow(b, j - 1, den) % den) // den


def badic_iter(p, q, b, count):
    """first `count` b-adic digits of p/q (gcd(q, b) = 1), by the defining iteration."""
    qi = pow(q, -1, b)
    out, n = [], p
    for _ in range(count):
        d = n * qi % b
        out.append(d)
        n = (n - d * q) // b
    return out


def badic_digit(p, q, b, kappa):
    """b-adic digit kappa >= 2 of p/q with -q < p < q: n_kappa is the representative of p*b^-kappa mod q in
    (-q, 0] (validated against the iteration in check_closed_form)."""
    r = p * pow(b, -kappa, q) % q
    n = r - q if r else 0
    return n * pow(q, -1, b) % b


def check_closed_form(p, q, b, upto):
    it = badic_iter(p, q, b, upto)
    return all(badic_digit(p, q, b, k) == it[k] for k in range(2, upto))


def ends(x, m):
    b = m + 1
    L = -(-b // 5)
    s2, c3 = x * x, x ** 3
    m2, m3 = m * m, m ** 3
    # K: forced digits; leading zeros z2, z3
    hs = [high_digit(s2, m2, b, j) for j in range(1, 4)]
    z2 = next(i for i, d in enumerate(hs) if d != 0)
    hc = [high_digit(c3, m3, b, j) for j in range(1, 5)]
    z3 = next(i for i, d in enumerate(hc) if d != 0)
    seen, K, u = set(), None, 1
    r2, r3 = s2, c3   # long-division remainders
    sq_next, cu_next = 1, 1
    sqd, cud = {}, {}
    while u <= L - 1:
        new = []
        if u - 3 >= z2 + 1:
            while sq_next <= u - 3:
                d = b * r2 // m2; r2 = b * r2 % m2; sqd[sq_next] = d; sq_next += 1
            new.append(sqd[u - 3])
        else:
            while sq_next <= u - 3:
                d = b * r2 // m2; r2 = b * r2 % m2; sqd[sq_next] = d; sq_next += 1
        if u - 4 >= z3 + 1:
            while cu_next <= u - 4:
                d = b * r3 // m3; r3 = b * r3 % m3; cud[cu_next] = d; cu_next += 1
            new.append(cud[u - 4])
        else:
            while cu_next <= u - 4:
                d = b * r3 // m3; r3 = b * r3 % m3; cud[cu_next] = d; cu_next += 1
        bad = False
        for d in new:
            if d in seen:
                bad = True
            seen.add(d)
        if bad:
            break
        K = u
        u += 1
    K = max(K or 0, 7)
    # J: low digits of x^2/m^2 and -x^3/m^3
    qs, qc = pow(m2, -1, b), pow(m3, -1, b)
    ns, nc = s2, -c3
    seen, J, v = set(), 0, 1
    while v <= L - 1:
        ds = ns * qs % b; ns = (ns - ds * m2) // b
        dc = nc * qc % b; nc = (nc - dc * m3) // b
        if ds in seen or dc in seen or ds == dc:
            break
        seen.add(ds); seen.add(dc)
        J = v
        v += 1
    return J, K


def main():
    rows = [l.split() for l in open(sys.argv[1]) if l.startswith("ROW") and l.split()[14] != "-1"]
    rng = Random(int(sys.argv[3]))
    pick = rng.sample(rows, int(sys.argv[2]))
    st = dict(rows=0, collide=0, collide_fail=0, closed_ok=0, closed_fail=0, ends_long=0, i1=0, z2=0)
    maxend = 0
    for f in pick:
        Z, h, a, N, eps, d, r, i, n = map(int, f[6:15])
        m, x = h * N, Z + a * N
        b, X, s2 = m + 1, x ** 3, x * x
        m2, m3 = m * m, m ** 3
        D = Z * Z
        R = pow(s2, -1, m)
        u = (D * R - 1) // N
        c, e = (s2 - D) // N, (X - Z ** 3) // N
        psi = (e - 3 * D * a) // N
        k = eps * (r + n * h)
        C = k * (k - 1) // 2
        P = h * e * k + psi - eps * c * h
        j = X * C + P // (h * h) + i
        rho = R * j % m
        if eps == 1:
            cube = high_digit(X, m3, b, k + 1)          # digit k+1 of (x/m)^3 carries D(k), k in [2, E-5]
            square = high_digit(s2, m2, b, rho + 1)     # digit rho+1 of (x/m)^2, rho in A = {1..E-4}
        else:
            pos = -k - 1                                # low digit pos of -X/m^3 carries D(k), k in [-E,-1]
            cube = badic_digit(-X, m3, b, pos) if pos >= 2 else badic_iter(-X, m3, b, 3)[pos]
            square = badic_digit(s2, m2, b, rho - 1)    # b-adic digit rho-1 of x^2/m^2, rho in {3..E-2}
        st["rows"] += 1
        st["i1"] += i
        st["z2"] += abs(Z) == 2
        if cube == square:
            st["collide"] += 1
        else:
            st["collide_fail"] += 1
            print("COLLIDE-FAIL", Z, h, a, N, eps, r, i, n, k, rho, cube, square)
        if st["rows"] <= 40:
            ok = check_closed_form(s2, m2, b, 400) and check_closed_form(-X, m3, b, 400)
            st["closed_ok" if ok else "closed_fail"] += 1
        J, K = ends(x, m)
        E = -(-m // 10)
        maxend = max(maxend, J, K)
        if J >= E or K >= E:
            st["ends_long"] += 1
            print("LONG-END", Z, h, a, N, J, K)
    print("SUMMARY", st, "max end", maxend)


main()
