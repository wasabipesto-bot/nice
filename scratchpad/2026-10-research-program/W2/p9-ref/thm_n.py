#!/usr/bin/env python3
"""Referee check of Theorem N (W2/P9-EVEN.md section 3), written independently.

Members: A(X) = (1 - X^s) + p*H(X) + p^2*T(X), B = b^m, W_t = sum_{nu<=t} [A^3]_nu B^(t-nu) mod p^3.
Positive tests: random full-reset members (H_i = (J_i p - m)/3, J_i in {1,2,3}), random H0, Hs, T.
Checks (a) iff, (b) delta mod 3 = J_i mod 3, (c) delta0 - delta2 = (m/3)(y0 - y2 + s m) mod p, (e) 3 | y0, y2.
Random non-reset members: (a) iff at every block.
Negative controls (designed here):
  NC1: full reset dropped at one block i' only (H_i' off its class): (c) checked at blocks i != i' with y_a read
       from W_{as}; expected to fail at blocks after i'.
  NC2: hypothesis |y0 - y2| < sm < p - |y0 - y2| of (d) dropped: H0 + Hs chosen so y0 - y2 + sm = 0 mod p and T chosen
       as a member with constant slopes (l0, J): expected lambda0 == lambda2 (conclusion of (d) fails).
Usage: python3 thm_n.py SEED
"""
import random, sys


def w_seq(k, m, s, H, T):
    b = 1 << k
    p = b - 1
    P3 = p ** 3
    A = [p * H[i] + p * p * T[i] for i in range(s + 1)]
    A[0] += 1
    A[s] -= 1
    # A^3 by naive convolution (mod p^3)
    A2 = [0] * (2 * s + 1)
    for i in range(s + 1):
        for j in range(s + 1):
            A2[i + j] += A[i] * A[j]
    A3 = [0] * (3 * s + 1)
    for i in range(2 * s + 1):
        for j in range(s + 1):
            A3[i + j] += A2[i] * A[j]
    Bm = pow(b, m, P3)
    W = []
    w = 0
    for t in range(3 * s + 1):
        w = (w * Bm + A3[t]) % P3
        W.append(w)
    return W


def digits(w, p):
    return w % p, (w // p) % p, w // (p * p)


def check_reset_member(k, m, s, J, H0, Hs, T, report):
    b = 1 << k
    p = b - 1
    H = [H0] + [(J[i] * p - m) // 3 for i in range(1, s)] + [Hs]
    W = w_seq(k, m, s, H, T)
    P2 = p * p
    bad = 0
    y = [digits(W[a * s], p)[1] for a in range(3)]
    for i in range(1, s):
        deltas = []
        for a in range(3):
            t = a * s + i
            nodrift = (W[t] - W[t - 1]) % P2 == 0
            if not nodrift:
                bad += 1
                report.append(f"FAIL (a) k={k} m={m} s={s} i={i} a={a}")
                continue
            d = ((W[t] - W[t - 1]) // P2) % p
            deltas.append(d)
            if d % 3 != J[i] % 3:
                bad += 1
                report.append(f"FAIL (b) k={k} i={i} a={a} d%3={d%3} J={J[i]}")
        if len(deltas) == 3:
            lhs = (deltas[0] - deltas[2]) % p
            rhs = ((m // 3) * (y[0] - y[2] + s * m)) % p
            if lhs != rhs:
                bad += 1
                report.append(f"FAIL (c) k={k} m={m} s={s} i={i}")
    if y[0] % 3 or y[2] % 3:
        bad += 1
        report.append(f"FAIL (e) y0={y[0]} y2={y[2]}")
    return bad


def main():
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    rng = random.Random(seed)
    report = []
    npos = 0
    nbad = 0
    for k in (6, 8, 10, 12, 14, 16):
        p = (1 << k) - 1
        for rep in range(10):
            m = 3 * rng.randrange(1, min(200, p // 3))
            s = rng.randrange(2, 25)
            J = [None] + [rng.choice((1, 2, 3)) for _ in range(1, s)]
            if rep % 2 == 0:  # constant J (the members of the report) every other time
                J = [None] + [J[1]] * (s - 1)
            H0, Hs = rng.randrange(p), rng.randrange(p)
            T = [rng.randrange(p) for _ in range(s + 1)]
            nbad += check_reset_member(k, m, s, J, H0, Hs, T, report)
            npos += 1
    print(f"positive: {npos} random full-reset members at k=6..16, failures {nbad}")
    for r in report[:20]:
        print(r)

    # random non-reset members: (a) iff
    iff_bad = 0
    nblocks = 0
    nreset = 0
    for k in (6, 10, 14):
        b = 1 << k
        p = b - 1
        for rep in range(10):
            m = rng.randrange(1, 300)
            s = rng.randrange(2, 20)
            H = [rng.randrange(p) for _ in range(s + 1)]
            # put some blocks on the class when 3 | m
            if m % 3 == 0:
                for i in range(1, s):
                    if rng.random() < 0.5:
                        H[i] = (rng.choice((1, 2, 3)) * p - m) // 3
            T = [rng.randrange(p) for _ in range(s + 1)]
            W = w_seq(k, m, s, H, T)
            for i in range(1, s):
                cond = (m + 3 * H[i]) % p == 0
                nblocks += 1
                nreset += cond
                for a in range(3):
                    t = a * s + i
                    nd = (W[t] - W[t - 1]) % (p * p) == 0
                    if nd != cond:
                        iff_bad += 1
    print(f"(a) iff on random members: {nblocks} blocks ({nreset} on the class), mismatches {iff_bad}")

    # NC1: drift at one block i' only; (c) with y_a from W_{as}
    print("NC1 (full reset dropped at one block i'):")
    for k in (10, 14):
        b = 1 << k
        p = b - 1
        m, s = 60, 12
        J = [None] + [1] * (s - 1)
        H0, Hs = rng.randrange(p), rng.randrange(p)
        T = [rng.randrange(p) for _ in range(s + 1)]
        ip = 4
        H = [H0] + [(J[i] * p - m) // 3 for i in range(1, s)] + [Hs]
        H[ip] += 1  # off its class
        W = w_seq(k, m, s, H, T)
        P2 = p * p
        y = [digits(W[a * s], p)[1] for a in range(3)]
        res = []
        for i in range(1, s):
            if i == ip:
                res.append(f"{i}:drift")
                continue
            ok03 = all((W[a * s + i] - W[a * s + i - 1]) % P2 == 0 for a in (0, 2))
            if not ok03:
                res.append(f"{i}:drift?")
                continue
            d0 = ((W[i] - W[i - 1]) // P2) % p
            d2 = ((W[2 * s + i] - W[2 * s + i - 1]) // P2) % p
            rhs = ((m // 3) * (y[0] - y[2] + s * m)) % p
            res.append(f"{i}:{'holds' if (d0 - d2) % p == rhs else 'FAILS'}")
        print(f"  k={k} m={m} s={s} i'={ip}: " + " ".join(res))

    # NC2: (d)'s hypothesis on |y0 - y2| dropped: H0 + Hs chosen so that y0 - y2 + s m = 0 mod p,
    # T chosen as a member with constant slopes (l0 = J at third 0)
    print("NC2 ((d) hypothesis |y0-y2| < sm < p-|y0-y2| dropped):")
    for k in (10, 14):
        b = 1 << k
        p = b - 1
        m, s = 60, 9
        Jc = 1
        D = (Jc * p - m) // 3
        # y0 = 3H0 mod p, y2 = -m - 3Hs mod p; need 3(H0 + Hs) = -(s + 1) m mod p
        target = (-(s + 1) * (m // 3)) % (p // 3)
        H0 = rng.randrange(p // 3)
        Hs = (target - H0) % (p // 3)
        H = [H0] + [D] * (s - 1) + [Hs]
        # T_i chosen so that third-0 slope is l0 = 1 at every block: delta0(i) = J + m*y0 + beta + 3T_i + 3[H^2]_i (mod p)
        beta = m * (m - 1) // 2
        y0 = (3 * H0) % p
        T = [rng.randrange(p) for _ in range(s + 1)]
        for i in range(1, s):
            H2i = sum(H[u] * H[i - u] for u in range(0, i + 1))
            num = (1 - Jc - m * y0 - beta - 3 * H2i) % p
            assert num % 3 == 0
            T[i] = num // 3
        W = w_seq(k, m, s, H, T)
        P2 = p * p
        y = [digits(W[a * s], p)[1] for a in range(3)]
        sl = []
        for a in range(3):
            row = []
            for i in range(1, s):
                t = a * s + i
                assert (W[t] - W[t - 1]) % P2 == 0
                d = ((W[t] - W[t - 1]) // P2) % p
                row.append(d if d < p // 2 else d - p)
            sl.append(row)
        print(f"  k={k} m={m} s={s} y0-y2+sm mod p = {(y[0]-y[2]+s*m) % p}; |y0-y2|={abs(y[0]-y[2])} sm={s*m} p={p}")
        print(f"   slopes third0 {sorted(set(sl[0]))} third1 {sorted(set(sl[1]))} third2 {sorted(set(sl[2]))}")


if __name__ == "__main__":
    main()
