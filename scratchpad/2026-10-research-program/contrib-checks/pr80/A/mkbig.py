import sys
sys.path.insert(0, '.')
from ctl80 import is_prime
def np2(n):
    while not (is_prime(n) and n % 3 == 2): n += 1
    return n
L = []
def add(lab, fac, cls):
    m = 1
    for p, e in fac.items(): m *= p**e
    L.append((lab, m, fac, cls))
C3, C48, C416, C416b, C7, C8 = (3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64)
for M in (10**9, 10**12, 10**13):
    add('g3 12P', {2:2, 3:1, np2(M//12):1}, C3)
    add('g3 3PQ bal', {3:1, np2(int((M/3)**.5)):1, np2(int((M/3)**.5)+1000):1}, C3)
    add('g3 3*11*2^i', {2:(M//33).bit_length(), 3:1, 11:1}, C3)
    add('g3 3*2003*2^i', {2:(M//6009).bit_length(), 3:1, 2003:1}, C3)
    add('g4 12P (4,1,16)', {2:2, 3:1, np2(M//12):1}, C416b)
    add('g4 8PQ (4,2,16)', {2:3, np2(int((M/8)**.5)):1, np2(int((M/8)**.5)+1000):1}, C416)
    add('g4 4P^2 (4,1,16)', {2:2, np2(int((M/4)**.5)):2}, C416b)
    add('g4 2^i*257 (4,2,16)', {2:(M//257).bit_length(), 257:1}, C416)
    add('g4 2^i*11 (4,1,8)', {2:(M//11).bit_length(), 11:1}, C48)
    add('g7 7P', {7:1, np2(M//7):1}, C7)
    add('g7 7*3*2^i', {2:(M//21).bit_length(), 3:1, 7:1}, C7)
    add('g7 28P', {2:2, 7:1, np2(M//28):1}, C7)
    add('g8 8P', {2:3, np2(M//8):1}, C8)
    add('g8 8PQ', {2:3, np2(int((M/8)**.5)):1, np2(int((M/8)**.5)+1000):1}, C8)
with open('cases_big.py', 'w') as f:
    f.write('CASES = [\n' + ''.join('    (%r, %d, %r, %r),\n' % c for c in L) + ']\n')
print(len(L))
