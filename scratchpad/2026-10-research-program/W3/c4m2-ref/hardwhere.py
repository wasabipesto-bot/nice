# "Where hard triples can live" of W3/C4-M2.md: for every shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax,
# h P < B: g = gcd(3 h^2 al be P, B), A = gcd(3h, g^2); checks g^2/(B A) <= h_b (al be P)_b (the proof's bound, with
# h_b = part of h made of primes of b) and, for prime-power b = p^a, "hard => p | h".  Mutant: the bound with h_b
# replaced by 1 must fail.
from math import gcd
def part(n, primes):
    r = 1
    for p in primes:
        while n % p == 0:
            n //= p; r *= p
    return r
def primes_of(b):
    ps = []; d = 2
    while d * d <= b:
        if b % d == 0:
            ps.append(d)
            while b % d == 0: b //= d
        d += 1
    if b > 1: ps.append(b)
    return ps
tot = fail = pp_fail = mut = hard = 0
for (b, s, Pmax) in [(2, 12, 12), (3, 8, 12), (4, 6, 12), (5, 5, 12), (7, 4, 12), (9, 4, 12), (6, 5, 12), (10, 4, 12), (12, 4, 12), (30, 3, 12), (13, 3, 12)]:
    B = b ** s; ps = primes_of(b)
    for P in range(2, Pmax + 1):
        for al in range(1, P):
            be = P - al
            if gcd(al, be) != 1: continue
            h = 1
            while h * P < B:
                g = gcd(3 * h * h * al * be * P, B); A = gcd(3 * h, g * g)
                tot += 1
                lhs = g * g; rhs = B * A * part(h, ps) * part(al * be * P, ps)
                if lhs > rhs: fail += 1
                if lhs > B * A * part(al * be * P, ps): mut += 1
                if g * g > P * B * A:
                    hard += 1
                    if len(ps) == 1 and h % ps[0] != 0: pp_fail += 1
                h += 1
print('shapes %d, hard %d: bound g^2/(BA) <= h_b (al be P)_b failures %d; prime-power "hard => p | h" failures %d; mutant without h_b fails %d' % (tot, hard, fail, pp_fail, mut))
