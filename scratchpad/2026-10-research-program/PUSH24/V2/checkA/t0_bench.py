import sys, time, random
sys.path.insert(0, '.')
from ra import *
# benchmark big multiplication and digit counting
for bits in (3_000_000, 18_000_000):
    n = random.getrandbits(bits) | (1 << (bits-1))
    t=time.time(); n2 = n*n; t1=time.time()-t
    t=time.time(); n3 = n2*n; t2=time.time()-t
    t=time.time(); c = digit_counts(n3, 8); t3=time.time()-t
    print(bits, 'sq %.2fs cube %.2fs count %.2fs'%(t1,t2,t3), sum(c))
# digit_counts general vs naive
for b in (7,9,12,20,3):
    n = random.getrandbits(20000)
    c1 = digit_counts(n,b); dl = digits_list(n,b)
    c2=[dl.count(c) for c in range(b)]
    assert c1==c2 and sum(c1)==ndigits(n,b), b
t=time.time(); n = random.getrandbits(1_500_000); c=digit_counts(n,7); print('base7 1.5Mbit', time.time()-t, sum(c), ndigits(n,7))
