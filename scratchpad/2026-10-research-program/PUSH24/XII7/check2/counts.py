"""Own sieve + Euler-criterion digit counts per author's block; compare with every B line of the gap file."""
import sys
sys.dont_write_bytecode = True
LO, HI = 6880923, 14287922
N = HI
sv = bytearray([1]) * N; sv[0] = sv[1] = 0
i = 2
while i * i < N:
    if sv[i]:
        sv[i * i::i] = bytes(len(range(i * i, N, i)))
    i += 1
gap = '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII7/gap_6880923_14287922.out'
blocks = [tuple(map(int, l.split()[1:])) for l in open(gap) if l.startswith('B ')]
TAUS = [t for t in range(-12, 13) if t]
tot_p = tot_d = 0; mism = 0
prev_last = LO - 1
for (f, l, npr, nd, mx, nu) in blocks:
    assert f == prev_last + 1, (f, prev_last)
    prev_last = l
    p = d = 0
    for m in range(f, l + 1):
        if not sv[m]: continue
        p += 1
        if m % 3 == 2:
            d += len(TAUS) - 2
        else:
            e = (m - 1) // 3
            d += sum(3 for t in TAUS if pow(t % m, e, m) == 1) - 2
    if p != npr or d != nd or nu != 0:
        mism += 1; print('MISMATCH', f, l, (p, npr), (d, nd), nu)
    tot_p += p; tot_d += d
print('blocks', len(blocks), 'last', prev_last, 'needed', HI - 1)
print('primes in [%d,%d): %d ; digits (|tau|<=12, x not 1,m-1): %d ; block mismatches %d' % (LO, HI, sum(sv[LO:HI]), tot_d, mism))
print('primes counted via blocks', tot_p)
# also |tau| <= 10 digits count (what G1 needs)
d10 = 0
for m in range(LO, HI):
    if sv[m]:
        if m % 3 == 2: d10 += 18
        else:
            e = (m - 1) // 3; d10 += sum(3 for t in range(-10, 11) if t and pow(t % m, e, m) == 1) - 2
print('digits with |tau|<=10:', d10)
