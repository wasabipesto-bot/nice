import random
random.seed(20261214)
def primes(lo, hi):
    s = bytearray([1]) * (hi + 1); s[0] = s[1] = 0
    for i in range(2, int(hi ** .5) + 1):
        if s[i]: s[i*i::i] = bytearray(len(range(i*i, hi + 1, i)))
    return [M for M in range(lo, hi) if s[M]]
P = primes(1000000, 1777778)
ext = [P[0], P[1], P[-2], P[-1]]
rest = random.sample([M for M in P if M not in ext], 496)
allc5 = ext + rest                      # 500 bases for Corollary 5
pa = allc5[:250]                        # of which 250 with the Proposition A search
c5only = allc5[250:]
Q = primes(1777778, 5000000)
big = sorted(random.sample(Q, 50))
open('listA1.txt', 'w').write('\n'.join(map(str, pa[:125])) + '\n')
open('listA2.txt', 'w').write('\n'.join(map(str, pa[125:])) + '\n')
open('listBig.txt', 'w').write('\n'.join(map(str, big)) + '\n')
open('listC5.txt', 'w').write('\n'.join(map(str, c5only)) + '\n')
print(len(P), ext, len(pa), len(c5only), big[:3], big[-1])
