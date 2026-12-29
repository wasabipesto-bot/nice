# PR 250 (tuple-loss), referee A: what I expect before reading the proofs

Index: the notes write the final step as i -> i+1 with j = i - n (i = SHORTER depth); the record (C4.36 §5, C4.44 §3.2)
writes i - 1 -> i with j = i - h, h = n + 1. Same step; "deadline >= i" of C4.44 §3.2 becomes "d_q > i" here.

## The statements, from the record, with quantifiers

Fixed: coprime p, R >= 1, b = pR; a frozen legal history of j pairs (r lower + k frozen), S its unused nonzero letters;
the continued square-first draw (C4.51) of n + 1 further pairs. A test: finitely many atoms (tuples of arity a <= n),
weights >= 0 summing to <= 1, coordinate deadlines d_q shared by all atoms. H_l = weight of atoms whose every
coordinate q has a nonzero letter absent from the first min(l, d_q) pairs. A = #{q : d_q > i}.

(L) For every such test with distinct letters in each positive-weight atom, under Balanced/WordTests/Windows at (S, u, D):
    | E[H_i - H_(i+1)] - 2A H_j/(b u) | <= 2A K_n (D + 1/p)/(b u) + 4 A^2 9^(n+1)/b^2.
(C) With u = lambda_j, 2(i+1) <= b, centre c_l = w prod_q lambda_min(l,d_q) (weighted) or lambda_l^a (ordinary, ALL d_q > i):
    -E - B0 <= E Z + M delta_j <= E, Z = delta_(i+1) - delta_i, M = 2A/(bu), B0 = 4wA(a-1)(n+1)/b^2.
(U) Adding |delta_j| <= D and the mask J (survival through depth i): |E[J Z]| <= C_n (D + 1/p)/b,
    C_n = 3n(K_n + 1) + 4n^2(9^(n+1) + n + 1). This should be the third bound of (4) (record: J = survival through
    the first n pairs, D = max over all tests of |delta_(H,j)|).

## Derivation I expect (to check against the Lean)

Per atom alive at j: loss at the last pair = alive at i AND (square or cube letter equals an active coordinate letter).
Lower event (q, slot): first n pairs avoid the whole tuple F (|F| = a <= n), slot = z_q; z_q in S since alive at j and
d_q > j. Upper event: first n pairs avoid {z_q}, slot = z_q. Each is (5) (`estimate_five`): |b u P - 1| <= K_n(D + 1/p).
Distinctness makes the hits within one slot disjoint (else the union bound overcounts and (L) can fail: a repeated
letter would count twice in 2A/(bu)). Inclusion-exclusion: subtract double hits (square = z_q, cube = z_q'), q != q',
at most A(A-1) <= A^2 ordered pairs, each <= 4 9^(n+1)/b^2 (C4.53 `final_hits`). Sum with weights over atoms alive at j:
weights sum to H_j <= 1, so the errors (which do not depend on the atom) are at most E. Atoms dead at j: 0 = 0.
(C) is (L) plus C4.52 `correction` with W = w, a = A (weighted) or a = arity (ordinary; needs A = a, i.e. all d_q > i).
(U): M D + E + B0 with 2A/u <= 8n/3 <= 3n, w <= 1, a - 1 < n, 1/b <= 1/p <= D + 1/p; mask removed by C4.54 under Balanced.

## What would refute it / small cases

Refuted by: a deadline convention off by one (A counting d_q >= i); expired coordinates (d_q <= j, letter possibly used
after d_q) breaking the lower event; atoms with a repeated letter; u not equal to lambda at the right depth; a mask at the
wrong depth; the constant C_n at n = 800 outside (10^770, 10^771). Small exact cases: p = 5..9, R = 1..2, n = 1..2, full
enumeration of the continued draw from a frozen history with tuples of arity 1..2 and deadlines j+1, i, i+1, > i+1.

## Where I expect it to be weakest

1. Whether the Lean `live`/`touched` uses min(l, d_q) with l and d_q on the same (absolute) depth scale as A's "> i".
2. Whether the averaged statement is over atoms alive at j with H_j the actual frozen-data value (not an expectation).
3. The hypotheses of `uniform_drift`: is one D used for bins, word tests AND the initial test discrepancy; can they hold
   together; is u = lambda_j consistent with 3/4 <= u (j <= b/8); is "every ordinary-centred deadline > i" a hypothesis.
4. Whether J in the Lean is survival through the shorter depth (the record's J) and whether it is removed or kept.
5. Sizes: C_800 dominated by 4n^2 9^801 ~ 10^770.4; content only for D + 1/p below ~10^(-771) b-relative: vacuous at
   any computable size, as C4.57.
