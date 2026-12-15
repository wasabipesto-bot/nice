# Referee A, PR 54: section 6 residue table, own code.
M = 512
inv = lambda q: pow(q, -1, M)
S = sorted({(s * t * inv(q)) % M for t in (3, 9) for q in (1, 3, 7) for s in (1, -1)})
I = sorted(set(S) | {(s * t * inv(5)) % M for t in (3, 9) for s in (1, -1)})
print('S =', S, len(S)); print('I =', I, len(I))
lean_ends = [1, 3, 9, 145, 219, 293, 367, 503, 509, 511]
lean_int = [1, 3, 9, 103, 145, 203, 219, 293, 309, 367, 409, 503, 509, 511]
print('S == Local.ends:', S == sorted(lean_ends), ' I == Local.interiors:', I == sorted(lean_int))
roots = [A for A in range(M) if (3 * A**3) % M in S]
print('end roots', roots, len(roots))
mid = lambda a, c: 3 * a * a * (3 * c - 2 * a) % M
pairs = [(a, c) for a in roots for c in roots if mid(a, c) in I and mid(c, a) in I]
print('pairs', pairs, len(pairs), 'all diagonal:', all(a == c for a, c in pairs))
# with the full interior set at the ends
rootsI = [A for A in range(M) if (3 * A**3) % M in I]
pI = [(a, c) for a in rootsI for c in rootsI if mid(a, c) in I and mid(c, a) in I and a != c]
print('ends with I: roots', len(rootsI), 'unequal pairs', pI)
# without 7 at the ends (what sections 3-4 really leave)
S2 = sorted({(s * t * inv(q)) % M for t in (3, 9) for q in (1, 3) for s in (1, -1)})
r2 = [A for A in range(M) if (3 * A**3) % M in S2]
print('S without q=7:', S2, 'roots', r2)
bad = [(A, k) for A in roots for k in (1, 2, 3, 4) if ((3 * A * k)**2 * (3 * A * k + 5)) % M == 0]
print('last-step failures (should be empty):', bad)
# digit sum identity check: sum of digits 0..m = m(m+1)/2 = 0 mod 512 when 1024 | m(m+1)? m = 9*2^i, i >= 10
for i in (9, 10, 58):
    m = 9 * 2**i; print('i', i, 'm(m+1)/2 mod 512 =', (m * (m + 1) // 2) % M)
