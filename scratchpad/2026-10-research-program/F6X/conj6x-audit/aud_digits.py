# Check (4): build F6A.root k from its definition (auditor's transcription), compute the true base-2^k digits of
# its square and cube, and compare with the digits predicted by all seven families (re-typed from the Lean
# definitions of fS0, fS1, fT0, fT1, fT2 and of the index sets IS, IT02, IT1, IT00, IT23).
import sys, time
sys.path.insert(0, sys.argv[1])
from aud_defs import K

def digits_of(x, k):
    B = x.to_bytes((x.bit_length() + 7) // 8 + 8, 'little')
    mask = (1 << k) - 1
    w = (k + 7) // 8 + 1
    def dig(i):
        o = k * i
        return (int.from_bytes(B[o // 8: o // 8 + w], 'little') >> (o % 8)) & mask
    return dig

def ndigits(x, k):
    return (x.bit_length() + k - 1) // k   # length of Nat.digits (2^k) x for x > 0

for k in [int(a) for a in sys.argv[2:]]:
    t0 = time.time()
    P = K(k)
    n = P.root()
    n2 = n * n
    n3 = n2 * n
    b = P.b
    L2, L3 = ndigits(n2, k), ndigits(n3, k)
    d2, d3 = digits_of(n2, k), digits_of(n3, k)
    print(f"k={k}: root has {ndigits(n, k)} digits (LL={P.LL}); len n^2 + len n^3 = {L2}+{L3} = {L2 + L3} (b={b}); "
          f"n < b^((b-2)/5+1): {n.bit_length() <= k * ((b - 2) // 5 + 1)}  [{time.time() - t0:.0f} s]")
    print(f"   Side={P.side()}\n   Big fails={[x for x, v in P.big().items() if not v]}  Head={P.head()}  t1={0 <= P.bT1hi}")
    ss = P.ss
    fam = {}
    fam['S0'] = [((i, r), d2(P.posS(0, i, r)), P.fS0(i, r)) for i in range(ss) for r in P.rowsS]
    fam['S1'] = [((i, r), d2(P.posS(1, i, r)), P.fS1(i, r)) for i in range(ss) for r in P.rowsS]
    IT02 = [(i, r) for i in range(ss) for r in P.rowsC if r % 4 in (1, 2)]
    fam['T0'] = [(x, d3(P.posC(0, *x)), P.fT0(*x)) for x in IT02]
    fam['T2'] = [(x, d3(P.posC(2, *x)), P.fT2(*x)) for x in IT02]
    IT1 = [(i, r) for i in range(ss) for r in P.rowsC if r >= 1 and P.selT1(i, r)]
    fam['T1'] = [(x, d3(P.posC(1, *x)), P.fT1(*x)) for x in IT1]
    IT00 = [(i, r) for r in P.rows00() for i in range(ss) if P.lo00(r) <= i < P.hi00(r)]
    IT23 = [(i, r) for r in P.rows23() for i in range(ss) if P.lo23(r) <= i < P.hi23(r)]
    fam['T00'] = [(x, d3(P.posC(0, *x)), P.fT0(*x)) for x in IT00]
    fam['T23'] = [(x, d3(P.posC(2, *x)), P.fT2(*x)) for x in IT23]
    vals = {}
    for name, L in fam.items():
        bad = [(x, t, f) for (x, t, f) in L if t != f]
        vals[name] = [f for (_, _, f) in L]
        print(f"   family {name}: {len(L)} positions, predicted = true digit at all: {not bad} "
              f"(mismatches {len(bad)}{', first ' + str(bad[:3]) if bad else ''}); distinct values {len(set(vals[name]))}")
    G = set().union(*(set(vals[x]) for x in ['S0', 'S1', 'T0', 'T1', 'T2']))
    s00, s23 = set(vals['T00']), set(vals['T23'])
    print(f"   |Gset| = {len(G)}  (2|IS|+2|IT02|+|IT1| = {len(fam['S0']) * 2 + len(IT02) * 2 + len(IT1)})")
    print(f"   T00 injective: {len(s00) == len(vals['T00'])}; T23 injective: {len(s23) == len(vals['T23'])}; "
          f"T00∩Gset={len(s00 & G)}, T23∩Gset={len(s23 & G)}, T00∩T23={len(s00 & s23)}")
    GX = G | s00 | s23
    allword = set(d2(i) for i in range(L2)) | set(d3(i) for i in range(L3))
    print(f"   |GsetX| = {len(GX)} = {len(GX) / b:.5f} b; GsetX ⊆ digits of n^2,n^3: {GX <= allword}; "
          f"true distinctLetters = {len(allword)} = {len(allword) / b:.5f} b  [{time.time() - t0:.0f} s]")
    bp = P.boundX_parts()
    print(f"   boundX = {bp['boundX']} (T00 {bp['t00']} = |IT00| {len(IT00)}, T23 {bp['t23']} = |IT23| {len(IT23)})")
    sys.stdout.flush()
