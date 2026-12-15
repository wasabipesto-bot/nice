# Referee C, PR 50: my own recomputation of section 5 (pairs (q,|t|), residues mod 6561, final filter)
# and comparison with the bit set of Local.lean.  Standard library only; written from the mathematics.
import sys, math, re
sys.path.insert(0, sys.argv[1])
from fractions import Fraction as Fr
from exact import f_hi

m29 = 4 * 3**29
THR = Fr('0.445')

def v(p, n):
    n = abs(n); k = 0
    while n % p == 0 and n:
        n //= p; k += 1
    return k

def grid(j):
    r = 4 // math.gcd(j, 4)
    return r, j * r // 4

def active(q):
    out = []
    for j in range(1, 216):
        r, p = grid(j)
        # p/q + [r>1]/2 integral  <=>  (2p + q[r>1]) divisible by 2q
        if (2*p + (q if r > 1 else 0)) % (2*q) == 0:
            out.append((j, r))
    return out

W = {j: min(Fr(1), 2*f_hi(Fr(j, 108)) + Fr(2, m29)) for j in range(1, 216)}
Wf = {j: float(W[j]) for j in W}
C = {1: 1.0, 2: 0.708, 4: 0.5}
CF = {1: Fr(1), 2: Fr('0.708'), 4: Fr(1, 2)}

def bound_float(q, t, act):
    return sum(Wf[j] * C[r] * min(1.0, (7.18*4*q/(j*t))**2) for j, r in act)

def bound_exact(q, t, act):
    return sum(W[j] * CF[r] * min(Fr(1), (Fr('7.18')*4*q/(j*t))**2) for j, r in act)

pairs = []; border = 0
for q in range(3, 431, 3):
    act = active(q)
    gq = 3**v(3, q)
    gcdqm = 2**min(v(2, q), 2) * gq
    for t in range(1, 1201):
        if v(3, t) != v(3, q):
            continue
        if math.gcd(q, t) != gcdqm:
            continue
        bf = bound_float(q, t, act)
        if abs(bf - 0.445) < 1e-6:
            border += 1
        if bf >= 0.445 - 1e-6:
            if bound_exact(q, t, act) >= THR:
                pairs.append((q, t))
print('retained pairs (q,|t|):', len(pairs), ' borderline (float within 1e-6):', border)
print(pairs)
S = set()
for q, t in pairs:
    g = 3**v(3, q)
    inv = pow(q // g, -1, 6561)
    for s in (1, -1):
        S.add((s * (t // g) * inv) % 6561)
print('residues mod 6561:', len(S))
roots = [A for A in range(2187) if pow(A, 3, 6561) in S]
print('roots mod 2187:', len(roots), roots)
pr = [(A, Cc) for A in roots for Cc in roots if A % 3 == Cc % 3 and A % 9 != Cc % 9]
print('ordered pairs agreeing mod 3, differing mod 9:', len(pr))
p7 = [(A, Cc) for A, Cc in pr if ((3*Cc - 2*A) * A * A) % 6561 in S]
print('after (3C-2A)A^2 test:', len(p7))
p1 = [(A, Cc) for A, Cc in p7 if ((3*A - 2*Cc) * Cc * Cc) % 6561 in S]
print('after (3A-2C)C^2 test:', len(p1))
# reverse order of the two interior tests, as a cross-check
q1 = [(A, Cc) for A, Cc in pr if ((3*A - 2*Cc) * Cc * Cc) % 6561 in S]
print('(other order) after (3A-2C)C^2 test first:', len(q1))
# compare with Local.lean
src = open(sys.argv[2]).read()
hexs = re.search(r'\(0x([0-9a-f]+) : ℕ\)', src).group(1)
N = int(hexs, 16)
lean = {i for i in range(N.bit_length()) if (N >> i) & 1}
print('Lean bit set size:', len(lean), ' max bit:', max(lean), ' equal to my S:', lean == S)
lroots = [int(x) for x in re.search(r'def roots : List ℤ := \[([^\]]*)\]', src).group(1).split(',')]
print('Lean roots equal mine:', lroots == roots)
# sanity: every residue in S prime to 3?
print('all residues prime to 3:', all(s % 3 for s in S), ' odd/even mix:', sum(s % 2 for s in S))
