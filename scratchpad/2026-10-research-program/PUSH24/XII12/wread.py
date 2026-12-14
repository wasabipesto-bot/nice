"""wread.py FILE.bin -- list the digit-ends without a witness in a wit.c block file (and basic counts)."""
import struct, sys
d = open(sys.argv[1], 'rb').read()
assert d[:8] == b'XII12W1\0'
Mlo, Mhi = struct.unpack_from('<QQ', d, 8)
o = 24; fails = []; np = nd = 0
while d[o:o + 8] != b'XII12END':
    M, n = struct.unpack_from('<IB', d, o); o += 5; np += 1
    for i in range(n):
        x, t, lc, ls, hc, hs = struct.unpack_from('<Ibiiii', d, o); o += 21; nd += 1
        if lc < 0: fails.append((M, x, t, 'J'))
        if hc < 0: fails.append((M, x, t, 'K'))
print('block', Mlo, Mhi, 'primes', np, 'digits', nd, 'fails', len(fails))
for f in fails: print('F', *f)
