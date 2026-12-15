# Validate ends.py digit streams against direct big-integer b-adic / real expansions (small P).
import sys, itertools
sys.path.insert(0, sys.argv[1]); from ends import high_digits, low_neg, low_sq
def bigdigits_low(A, Q, b, N):  # b-adic A/Q low N digits
    z = A * pow(Q, -1, b**N) % b**N; out = []
    for _ in range(N): z, d = divmod(z, b)[0], z % b; out.append(d)
    return out
def bigdigits_high(A, Q, b, N):  # digits after the point of A/Q, 0<A<Q
    z = A * b**N // Q; out = []
    for _ in range(N): out.append(z % b); z //= b
    return out[::-1]
bad = 0; n = 0
for P in (1009, 10007):
    m = 4*P; b = m + 1; N = 40
    for x in list(range(1, 60)) + list(range(m-60, m)) + [2*P-2, 2*P+2, 2*P-1, P+1, 3*P+5, 12345 % m]:
        n += 1
        if list(itertools.islice(low_sq(x, m, b), N)) != bigdigits_low(x*x, m*m, b, N): bad += 1
        if list(itertools.islice(low_neg(x**3, m**3, b), N)) != bigdigits_low(-x**3, m**3, b, N): bad += 1
        if list(itertools.islice(high_digits(x*x, m*m, b), N)) != bigdigits_high(x*x, m*m, b, N): bad += 1
        if list(itertools.islice(high_digits(x**3, m**3, b), N)) != bigdigits_high(x**3, m**3, b, N): bad += 1
print('digits checked for', n, 'digit values x 4 streams x 40 digits; mismatches:', bad)
