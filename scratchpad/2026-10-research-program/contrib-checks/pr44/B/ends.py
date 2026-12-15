# Referee B, PR 44: exact end digits of two-run n = [a]^u [c]^v in base b = 8P+1 at P ~ 2e6, from first principles.
# Low end (positions < v): n = -c/m mod b^v (b-adic), so n^2 = c^2/m^2, n^3 = -c^3/m^3 mod b^v.
# High end: m^k n^k = a^k b^{kL} + lower; for positions well inside the top run the digit at depth i below the
# top of the expansion is the i-th base-b digit of the real number a^k/m^k (long division), lower terms contribute
# < 1/m^k after division (checked in FIRST notes: exact unless m^k | a^k, excluded since P does not divide a).
# Output: for chosen digit pairs, the square window (longer end, positions 2..2S) and the cube window of a chosen
# end (indices 2..W0-5 from that end's edge), count repeated square digits and square/cube collisions.
import sys

def badic_digits(x, D, b, count, neg):
    """first `count` b-adic digits of r = (-1)^neg * x / D, gcd(D,b)=1, 0 < x <= D."""
    # write r = q + y/D with y in [-D, 0): purely periodic part y/D; digits via y_{k+1} = (y_k - d_k D)/b
    sgn = -1 if neg else 1
    X = sgn * x
    # X/D = qint + y/D with -D <= y < 0
    qint = -((-X) // D) if X % D else X // D  # ceil
    y = X - qint * D
    if y == 0:
        qint -= 1; y = -D
    Dinv = pow(D, -1, b)
    digs = []
    carry = qint  # integer part added at position 0 (may be negative); handle by b-adic addition
    for k in range(count):
        d = (y * Dinv) % b
        y = (y - d * D) // b
        t = d + carry
        digs.append(t % b)
        carry = t // b
    return digs

def frac_digits(x, D, b, count):
    """digits 1..count of the base-b expansion of x/D (fractional digits, top first)."""
    r = x % D
    out = []
    for _ in range(count):
        r *= b
        out.append(r // D)
        r %= D
    return out

def selftest():
    # compare with exact big-int arithmetic on small bases b = 8P+1
    import random
    random.seed(44)
    bad = 0; n_t = 0
    for P in [3, 5, 7, 11, 13, 101, 103]:
        b = 8 * P + 1; m = b - 1; L = -(-b // 5)
        for _ in range(30):
            a = random.randrange(1, b); c = random.randrange(0, b)
            if a == c or a % P == 0 or c % P == 0: continue
            u = random.randrange(1, L); v = L - u
            n = 0
            for _i in range(u): n = n * b + a
            for _i in range(v): n = n * b + c
            for k, sq in [(2, n * n), (3, n ** 3)]:
                ds = []
                z = sq
                while z: ds.append(z % b); z //= b
                low = badic_digits(c ** k, m ** k, b, v, neg=(k == 3))
                # low positions < v
                for p in range(v):
                    n_t += 1
                    if ds[p] != low[p]: bad += 1
                top = frac_digits(a ** k, m ** k, b, u)
                # digit at position kL - 1 - i (i>=1 from the top of the expansion a^k b^{kL}/m^k):
                # position kL - i  for i-th fractional digit; skip the last 3 of the top run as edge
                for i in range(1, u - 2):
                    pos = k * L - i
                    if pos < len(ds):
                        n_t += 1
                        if ds[pos] != top[i - 1]: bad += 1
    print('selftest: compared', n_t, 'digits, mismatches', bad)

if __name__ == '__main__':
    selftest()
