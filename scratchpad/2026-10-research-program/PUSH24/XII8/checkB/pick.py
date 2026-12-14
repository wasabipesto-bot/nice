"""pick fresh primes M for test 2 (seeded); prints the command lines"""
import random
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n ** 0.5) + 1))
def cubres(r, M): return M % 3 == 2 or pow(r % M, (M - 1) // 3, M) == 1
R = random.Random(7141214)
def draw(lo, hi, cond, k):
    out = []
    while len(out) < k:
        M = R.randrange(lo, hi)
        if isprime(M) and cond(M) and M not in out: out.append(M)
    return sorted(out)
# G = 3: generic needs M = 1 mod 3 and 3 a cubic residue; family needs only a cubic-residue 3 (or M = 2 mod 3)
g3gen_edge = draw(343544, 367000, lambda M: M % 3 == 1 and cubres(3, M), 2)
g3gen = draw(367000, 900000, lambda M: M % 3 == 1 and cubres(3, M), 4)
g3fam = draw(367000, 900000, lambda M: cubres(3, M), 6)
g8gen_edge = draw(48314, 55875, lambda M: True, 2)
g8gen = draw(55875, 200000, lambda M: True, 4)
g8fam = draw(55875, 200000, lambda M: True, 6)
g9gen_edge = draw(38184, 105445, lambda M: M % 3 == 1 and cubres(2, M), 2)
g9gen = draw(105445, 300000, lambda M: M % 3 == 1 and cubres(2, M), 4)
g9fam = draw(105445, 300000, lambda M: cubres(2, M), 6)
for name, v in [('g3gen_edge', g3gen_edge), ('g3gen', g3gen), ('g3fam', g3fam), ('g8gen_edge', g8gen_edge),
                ('g8gen', g8gen), ('g8fam', g8fam), ('g9gen_edge', g9gen_edge), ('g9gen', g9gen), ('g9fam', g9fam)]:
    print(name, *v)
