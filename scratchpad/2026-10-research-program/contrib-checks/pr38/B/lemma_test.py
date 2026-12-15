# Referee B, PR 38: exact tests of the counting Lemma of PROOF.md section 1 and of the NOTES counterexample.
# W = sum_{k,p} A(k) B(p) C(u_p) [Q(k) = u_p mod N], N = 2P.
# main = (H^2/N) * (Sigma0 + [a even] (-1)^C0 Sigma1), Sigma0 = sum B C, Sigma1 = sum B C (-1)^u.
# claim: |W - main| <= sqrt(P) H S R.  Test: (W - main)^2 <= P (HSR)^2 (exact integers / fractions).
import sys, random
from fractions import Fraction as Fr


def cdist(z, N):
    z %= N
    return min(z, N - z)


def count(P, H, S, R, k0, p0, z0, Y, a, C0, c, sp):
    N = 2 * P
    alpha = {}
    for k in range(k0 - H + 1, k0 + H):
        w = H - abs(k - k0)
        q = (Y * k * (k - 1) + a * k + C0) % N
        alpha[q] = alpha.get(q, 0) + w
    W = 0; S0 = 0; S1 = 0
    for p in range(p0 - S + 1, p0 + S):
        wb = S - abs(p - p0)
        u = (c + p * sp) % N
        wc = max(0, R - cdist(u - z0, N))
        if wc == 0:
            continue
        S0 += wb * wc
        S1 += wb * wc * (1 if u % 2 == 0 else -1)
        W += wb * wc * alpha.get(u, 0)
    sgn = 1 if C0 % 2 == 0 else -1
    main = Fr(H * H, N) * (S0 + (sgn * S1 if a % 2 == 0 else 0))
    return W, main, S0, S1


def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


if __name__ == "__main__":
    # NOTES counterexample
    P = 10007; H = 10006; S = 1667; R = 5003
    W, main, S0, S1 = count(P, H, S, R, 0, 0, 0, 1, 0, 1, 0, P + 2)
    print("counterexample: W", W, "S0", S0, "S1", S1, "main(with M1)", main,
          "H^2*S0/N", Fr(H * H * S0, 2 * P), "sqrtP*HSR ~", round(P ** 0.5 * H * S * R),
          "one-term main exceeds error:", (Fr(H * H * S0, 2 * P)) ** 2 > P * (H * S * R) ** 2)
    # random tests
    rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    primes = [p for p in range(101, 2000) if is_prime(p)]
    worst = Fr(0); fails = 0; n = 0
    for it in range(int(sys.argv[2]) if len(sys.argv) > 2 else 600):
        P = rng.choice(primes); N = 2 * P
        H = 2 * rng.randint(1, P // 2)
        S = rng.randint(1, P); R = rng.randint(1, P)
        Y = rng.randint(1, 10 * P)
        if Y % P == 0:
            continue
        a = rng.randint(-5 * P, 5 * P); C0 = rng.randint(-N, N); c = rng.randint(-N, N)
        sp = rng.randrange(1, N, 2)
        if sp % P == 0:
            continue
        k0 = rng.randint(-3 * N, 3 * N); p0 = rng.randint(-3 * N, 3 * N); z0 = rng.randrange(N)
        W, main, S0, S1 = count(P, H, S, R, k0, p0, z0, Y, a, C0, c, sp)
        n += 1
        dev = (W - main) ** 2 / (P * (H * S * R) ** 2)
        if dev > 1:
            fails += 1
            print("FAIL", P, H, S, R, k0, p0, z0, Y, a, C0, c, sp, W, main)
        worst = max(worst, dev)
    print("random lemma tests", n, "fails", fails, "worst (W-main)^2/(P (HSR)^2) = %.4f" % float(worst))
