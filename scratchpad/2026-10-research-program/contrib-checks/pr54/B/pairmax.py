# for each i: largest J(c)+K(a) over a != c (1<=a<=m-1, 0<=c<=m), versus L; and exact J,K of m-3
for i in range(5, 18):
    m = 9 << i; b = m + 1; L = -(-b // 5); E = -(-888 * m // 10000)
    J = [0] * (m + 1); K = [0] * (m + 1)
    for ln in open(f"c_{i}.txt"):
        x, j, k = map(int, ln.split()); J[x] = j; K[x] = k
    J[m] = 2
    Jt = sorted(((J[c], c) for c in range(m + 1)), reverse=True)[:2]
    Kt = sorted(((K[a], a) for a in range(1, m)), reverse=True)[:2]
    best = max(jc + ka for jc, c in Jt for ka, a in Kt if a != c)
    print(f"i={i} L={L} E={E} J(m-3)={J[m-3]} K(m-3)={K[m-3]} J+K(m-3)={J[m-3]+K[m-3]} (>=L: {J[m-3]+K[m-3]>=L})"
          f" max_(a!=c) J(c)+K(a)={best} (<L: {best<L})  top J {Jt} top K {Kt}")
