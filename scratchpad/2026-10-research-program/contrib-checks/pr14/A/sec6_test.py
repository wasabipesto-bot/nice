"""Referee A, PR 14: exact check of the section 6 synthetic example and of the section 4.1 marginal on it.

m = q(q+1), X = q+1, t = q-1 (q even), F = P(i) - (i+1)X/m + X/m^2, P(i) = X*C(-i-1,2) = X(i+1)(i+2)/2.
d = floor((m+1){F/m}) computed exactly with integers (F/m = num/m^3).
Reports: gcd(X,m), order q, gcd(t,m); the average of e((1+t)d/m) over 0 <= i < m/5 against
5*int_0^{1/5} e(-x) dx; max |(1+t)d/m - (-(i+1)/m + 1/m^2)| mod 1; and the total variation of the
(d mod R, floor(R2*d/b)) histogram from the uniform label count (the marginal law of section 4.1).
"""
import cmath, math, sys

def run(q, R=7, R2=4):
    m = q * (q + 1); b = m + 1
    X = q + 1; t = q - 1
    N = -(-m // 5)
    den = m ** 3
    s = 0j
    maxerr = 0.0
    hist = {}
    for i in range(N):
        P = X * (i + 1) * (i + 2) // 2
        num = P * m * m - (i + 1) * X * m + X      # F/m = num/m^3
        r = num % den
        d = (m + 1) * r // den
        ph = ((1 + t) * d) % m / m
        s += cmath.exp(2j * math.pi * ph)
        ref = (-(i + 1) / m + 1 / m ** 2) % 1.0
        e = abs(ph - ref); e = min(e, 1 - e)
        maxerr = max(maxerr, e)
        key = (d % R, R2 * d // b)
        hist[key] = hist.get(key, 0) + 1
    avg = s / N
    pred = 5 * (1 - cmath.exp(-2j * math.pi / 5)) / (2j * math.pi)
    # uniform label count over 0..m on the same cells
    uni = {}
    for d in range(b):
        key = (d % R, R2 * d // b)
        uni[key] = uni.get(key, 0) + 1
    tv = 0.5 * sum(abs(hist.get(k, 0) / N - uni.get(k, 0) / b) for k in set(hist) | set(uni))
    return dict(q=q, m=m, gcdXm=math.gcd(X, m), order=m // math.gcd(X, m), gcd_t_m=math.gcd(t, m),
                avg=avg, pred=pred, maxerr=maxerr, bound=1 / (q + 1), tv=tv, R=R, m_mod_R=m % R)

if __name__ == '__main__':
    for q in (32, 128, 512):
        print(run(q))
