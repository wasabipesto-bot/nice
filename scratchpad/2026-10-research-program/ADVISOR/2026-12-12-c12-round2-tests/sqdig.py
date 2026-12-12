"""Exact square digits of a two-run word without big integers.  m^2 n^2 = sum X_e b^e, from y = a b^L + (c-a) b^v - c.
digit_k(n^2) = floor(b * R_k / m^2), R_k = sum_{e > k} X_e b^(e-k-1) mod m^2 (b^s = 1 + s m mod m^2), valid when every
exponent e <= k has k - e >= 3 (the dropped tail is < 30 b^-3 / m^2 in size, far below the 1/m^2 granularity); returns
None at positions too close above an exponent or where b R_k = 0 mod m^2.  Validated against big-integer n^2 in sqdig_check."""
def terms(b, a, c, u, v):
    L = u+v
    T = {}
    def add(e, x): T[e] = T.get(e, 0) + x
    add(2*L, a*a); add(L+v, 2*a*(c-a)); add(L, -2*a*c); add(2*v, (c-a)**2); add(v, -2*c*(c-a)); add(0, c*c)
    return sorted((e, x) for e, x in T.items() if x != 0)
def sq_digit(b, T, k):
    m = b-1; m2 = m*m; R = 0
    for e, x in T:
        if e > k:
            s = e-k-1; R += x*(1 + s*m)
        elif k - e < 3:
            return None
    R %= m2
    if (b*R) % m2 == 0: return None
    return b*R // m2
