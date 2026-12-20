#!/usr/bin/env python3
"""compare12.word_lengths against direct big-integer lengths (test only).   python3 -I test_lengths.py PKGDIR N SEED"""
import sys, random, types
src = open(sys.argv[1] + '/compare12.py').read().replace('\nmain()\n', '\n')
mod = types.ModuleType('c12'); exec(compile(src, 'compare12.py', 'exec'), mod.__dict__)
rnd = random.Random(int(sys.argv[3])); n = int(sys.argv[2]); bad = 0; cases = 0; summ = 0
def ndig(x, b):
    k = 0
    while x: x //= b; k += 1
    return k
for i in range(n):
    b = rnd.choice([rnd.randint(3, 40), rnd.randint(101, 3000), rnd.randint(10**5, 2 * 10**5)])
    m = b - 1
    L = rnd.choice([(b + 3) // 5, rnd.randint(2, 30)]) if b < 10**5 else rnd.randint(2, 40)
    if L < 2: L = 2
    v = rnd.randint(1, L - 1); u = L - v
    a = rnd.choice([1, 2, m, m - 1, rnd.randint(1, m)]); c = rnd.choice([0, 1, m, rnd.randint(0, m)])
    if a == c: continue
    nn = sum(c * b ** i for i in range(v)) + sum(a * b ** i for i in range(v, L))
    want = (ndig(nn * nn, b), ndig(nn ** 3, b))
    got = mod.word_lengths(b, a, c, u, v)
    cases += 1; summ += (sum(want) == b)
    if got != want:
        bad += 1
        if bad <= 10: print('MISMATCH b=%d a=%d c=%d u=%d v=%d got %s want %s' % (b, a, c, u, v, got, want))
print('word_lengths: %d random words (bases 3..2*10^5), %d with lengths summing to b, %d mismatches' % (cases, summ, bad))
sys.exit(1 if bad else 0)
