# Numerical check of Theorem N (P9-EVEN.md section 3) on random full-reset members, even k:
# m any multiple of 3 (gcd(m/3, p) = 1 not required for (a), (b)), H_iota = (J_iota p - m)/3 with J_iota random in {1,2,3}
# for 0 < iota < s, h, z, T_iota arbitrary. Checks, from the exact prefix residues W_t of A^3 mod p^3 (Kronecker):
#  (a) W_t = W_{t-1} (mod p^2) inside every third (no drift of the first two base-p digits);
#  (b) delta_a(i) := (W_{as+i} - W_{as+i-1})/p^2 mod p is = J_i (mod 3) for a = 0, 1, 2 and 1 <= i < s;
#  (c) delta_0(i) - delta_2(i) = (m/3)(v0 - v2 + s m) (mod p), with v_a the second base-p digit of W in third a.
# Negative control: one H_iota off the reset class must make (a) fail at that block.
import random, sys

def kron_pow(A, e, M):
    n = len(A)
    sh = (e * M.bit_length() + e * n.bit_length() + 8)
    X = 0
    for i, ci in enumerate(A): X += (ci % M) << (sh * i)
    Y = X
    for _ in range(e - 1): Y = Y * X
    mask = (1 << sh) - 1
    return [((Y >> (sh * i)) & mask) % M for i in range(e * (n - 1) + 1)]

def run(k, m, s, rng, control=False):
    b = 1 << k; p = b - 1; M = p ** 3
    J = [None] + [rng.choice((1, 2, 3)) for _ in range(1, s)]
    H = [rng.randrange(p)] + [(J[i] * p - m) // 3 for i in range(1, s)] + [rng.randrange(p)]
    bad_i = None
    if control:
        bad_i = rng.randrange(1, s); H[bad_i] = (H[bad_i] + 1) % p
    T = [rng.randrange(p) for _ in range(s + 1)]
    A = [p * H[i] + p * p * T[i] for i in range(s + 1)]
    A[0] += 1; A[s] -= 1
    C = kron_pow(A, 3, M)
    B = pow(b, m, M)
    W = []; w = 0
    for t in range(3 * s):
        w = (w * B + C[t]) % M; W.append(w)
    fa = fb = fc = 0
    for a_ in range(3):
        for i in range(1, s):
            t = a_ * s + i
            if (W[t] - W[t - 1]) % (p * p) != 0:
                fa += 1; continue
            d = ((W[t] - W[t - 1]) % M) // (p * p) % p
            if (d - J[i]) % 3 != 0: fb += 1
    v = [(W[a_ * s] // p) % p for a_ in range(3)]
    for i in range(1, s):
        d0 = ((W[i] - W[i - 1]) % M) // (p * p) % p
        d2 = ((W[2 * s + i] - W[2 * s + i - 1]) % M) // (p * p) % p
        if (d0 - d2 - (m // 3) * (v[0] - v[2] + s * m)) % p != 0: fc += 1
    return fa, fb, fc, bad_i

if __name__ == "__main__":
    rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 7)
    tot = 0; bad = 0
    for k in (6, 10, 14, 18, 22, 8, 12):          # 8, 12: 4 | k, still 3 | p (the theorem needs only 3 | p)
        for _ in range(6):
            m = 3 * rng.randint(1, 40); s = rng.randint(2, 25)
            fa, fb, fc, _ = run(k, m, s, rng)
            tot += 1; bad += (fa + fb + fc > 0)
            print("k=%d m=%d s=%d  drift-failures=%d  mod3-failures=%d  difference-failures=%d" % (k, m, s, fa, fb, fc))
    print("members: %d, members with a failure: %d" % (tot, bad))
    ctl = 0
    for k in (10, 14, 18):
        for _ in range(4):
            m = 3 * rng.randint(1, 40); s = rng.randint(3, 25)
            fa, fb, fc, bi = run(k, m, s, rng, control=True)
            ctl += (fa >= 3)
            print("control k=%d m=%d s=%d perturbed block %d: drift-failures=%d (expected 3: one per third)" % (k, m, s, bi, fa))
    print("controls detected: %d of 12" % ctl)
