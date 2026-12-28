# Referee B, pull request 225: first statement, written before the contribution's proofs were read

Written 2026-12-28 12:39 UTC (date -u). Read so far: O (offset-words NOTES) §2, §3.1 to §3.4; low-sampler NOTES §2,
§3.1; pr220 CHECK-C (R4); W3/C4-QS §1; the assignment's summary of 223 and 225. Not yet read: any file of bin-signs.

## The step of C4.36 that 225 says it formalises (O §3.3), in my words

Data: prime p, R prime to p, b = pR, depth i = r + m, m = floor(i/100) (O) or floor(i/(100(A+1))) (C4.37/C4.44),
1 <= l <= h. Root y uniform mod p^i, y = 2 mod p. Words V_e = R^i (R^{-i} y^e mod p^i), e = 2, 3, read low-first,
zeros kept; pair d = (digit d of V_2, digit d of V_3), square first. Lower part: pairs 0..r-1 (2r letters, a function
of y mod p^r); upper part: pairs r..i-1 = the m digits of W_e = floor(V_e / b^r) (2m letters).

Weight of a 2i-letter prefix: 0 if some letter is 0, two letters are equal (anywhere: lower-lower, upper-upper,
cross), or some bin c (letter mod R) holds more than floor(p/2) letters; otherwise prod_c F_c(k_c),
F_c(k) = p^k/(m_c)_k, m_0 = p - 1, m_c = p (c != 0), falling factorial, k_c = total count in bin c of all 2i letters.
Test "U subset S", S = nonzero letters unused: = 1 iff no letter lies in U AND 0 not in U (S never contains 0).

Claim of O §3.3 to be replaced: for every fixed U, the bound (1) |E G(x)(phi - Pi_l phi)(W)| <= eps for all
unit-bounded G, phi implies |nu_i[U subset S] - E_projected[weight on the refreshed path · 1(U subset S_end)]| <=
cost · eps with cost = 4^i·16^{2i} = 1024^i, uniformly in the number of bins (empty ones included); the refreshed
path's weight is computed with FRESH counts and fresh repeat checks on the concatenation (lower prefix, new upper
words). Then the exponential tests exp(sigma t (H(S) - u)), t >= 0, 0 <= u <= 1, H a mixture of U-subset-S tests,
cost e^{2t} more. C4.44 §3.1 (R4, A1-A5): the same with deadlines: coordinate q counts at depth i iff its letter is
nonzero and not among the pairs 0..min(i, j_q)-1; a product over positions of indicators with per-position
forbidden sets F_d = {x_q : j_q > d}, deadlines on either side of the cut, fixed before the root; evaluated on the
drawn path in (2). Absorption: R4 needs log p >= 4621(A+1) (natural log: 10 ln 2 · 2000/3 = 4620.98).

## What would refute a formal replacement

1. K_U differs from O's weight by a string-dependent factor (a different m_0, a cutoff at < vs <=, a cap on the total
   instead of per bin, counts taken per side instead of jointly, zero allowed, 0 in U treated differently).
2. A factor of modulus > 1 on some leaf of the tree (then the averaging is not of unit-bounded tests).
3. The strings in `delta` read in another order (high-first, cube before square, leading zeros dropped) in a way that
   changes the event set; for a symmetric kernel the ORDER inside each side is harmless, the SPLIT is not.
4. The refreshed term scored with the old counts or old repeat checks; the two refreshes tied.
5. absorb's 100^(2000N) <= p^3 not implied by the record's hypotheses (fixed N with p bounded; N = A+1 vs 4621(A+1)).
6. A deadline that crosses the cut making A_j not a product of a lower and an upper predicate.

## Small exact tests I plan

p in {2,3,5}, R in {1,2,3}, short strings: tree average vs K_U/100^i on every pair; max |factor| on leaves; mutants
(3/5 -> 4/5, m_0 = p, cutoff moved, coin without 2, deadline moved). delta on every root for tiny (p,R,r,m,l)
against a direct sum. exp(t(H-u)) as a product, exact at rational e^{tw} replaced by symbols where needed.

## Where I expect a formal statement to fall short

The normalisation (100^i vs 1024^i, harmless if K_U is O's weight exactly); 0 in U; the cutoff at floor(p/2) for
p = 2, 3; the link from Lean's `delta` to O's (2) (is the projected term the class-refresh of 223 composed with the
weight on the refreshed path); the deadline A_j factorisation; whether the final "absorb"/"budget" condition is met
on C4.44's range (it must be stated, not assumed).
