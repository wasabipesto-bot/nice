# PR 220 (low-sampler), referee A: statement before the proofs

Written after reading only NOTES §1 (lines 1-98), issue 219, the record (`W3/C4-QS.md` §1-§3, Lemma 1.1 of
`W3/C4-PROVE.md`, Lemma S / Theorem P of `W3/C4-Q.md`) and P §1-§2 (the statement and the trial of PR 218).

## What is claimed, in my words

Setting: b = pQ, p > 5 prime, p not dividing Q, 10 | b (so 10 | Q), s = b/10, so L = 2s, e = 0, U = B = b^s.
Range (1): p^6 <= Q <= p^A, A >= 7 an integer, A = O((log log p)^(1/10)), and log_b p = o(1) (the last forces
A -> infinity along the sequence of bases, since log_b p >= 1/(A+1); A = 7 fixed is excluded by it).

Public data (drawn once, independent of the vectors): a uniform permutation of the b digits giving d <= floor(b/100)
ordered markers M, Z of floor(3b/4) letters, T of the rest (l = b - z - d, about .24b), and a uniform residue r mod b-1.

(i) SUF. For every V subset of M (V fixed before the draws): a poly(b) randomized trial that returns FAIL or y with
Q^s | y, y < B, y = r mod (b-1), E(y) (the 2s low digits of y^2 and y^3) without repeat, V subset of E(y) subset of
T u V. Claimed: Pr_{public, private}[success] >= 2^(-o(b)), the o(b) uniform in V. NOT: for every public draw.
Refuted by: a V and a sequence of bases where the averaged success is 2^(-Omega(b)); or an output that is not
checked for (2).

(ii) Joint. With in addition a shared uniform shift H (prefixes x = p^s H + p^(2s) t, so p^s || x in general, x is
NOT in family G, Lemma S fails at the prime p and the window depends on x through H), for any I subset of [0, s)
of size o(b) and one fixed pair (U, V): one trial succeeds w.p. >= 2^(-o(b)) over all draws, giving y as in (i), x
in the opposite residue with D(x) repeat-free and U subset of D(x) subset of Z u U, and every window digit at a
position of I in T minus E(y). Plus: for any lists encoded with the same public data, every retained pair passes
the modified join (window tested only on I) iff the supports are disjoint.
My own expectation of the window: e = 0, n^3 - y^3 = b^(3s) x^3 + 3 b^(2s) x^2 y + 3 b^s x y^2; mod b^(3s) the
first two vanish (p^(4s) Q^(3s) divides the second) and the third is Q^(3s) p^(2s) (3 H eta^2 mod p^s), so
W(x, y) depends on (H, y) and not on t. To be checked against §8.

(iii) §9. If the pinned time bound C b^k (1 + M^(2-delta)) held for the join with clause (iv) restricted to a
computable set I(b) of o(b) positions, randomized OV would fail. A statement about a different predicate.

## What would refute it / where I expect it to break

1. §3 (growing A): every constant of O that depends on block sizes must be uniform as A, k0, t0, n grow. Danger:
   an error p^(-c/(A+1)) or p^(-i/(1000(A+1))) must beat 2^(10 i) and exp(O(n^2)) at the depth where it is used;
   a sum over p^(A+1) steps must beat the per-step error; the check reports R1/R2 cover A <= 9 only.
2. §5-§6: conditioning on the marker schedule; a mean bound replaced by a bound on typical paths without the
   union over the four type pairs; (b+1)^5 histogram cost against the margin.
3. §7: P's deterministic background (derandomised 200th moment, "for every vector with the same Z") is replaced by
   a random Z; P's grid is homogeneous (multiples of P^(2s)), here a translate by p^s H; P's cited inputs (C4.37
   projection, C4.38 band) were checked for which grids/offsets? A step of P that used the homogeneous grid (xi in
   P §2, the cell interval structure, the residue offset) or its own theta, delta must be redone, not cited.
4. §8: Pr over H that the window bin is in T \ E(y): needs eta coprime to p (if p | eta the term 3 H eta^2 mod p^s
   is not uniform); the carry of y^3 into the window; independence of H from the suffix draw.
5. §9: Theorem I needs ALL vectors encoded with the SAME public data in one run; with averaged guarantees a
   given public draw may fail for the witness. Fine for a decision only if the whole pipeline is repeated with fresh
   public data and failing vectors are dropped (soundness from verified outputs, completeness from the witness
   pair's 2^(-o(b))). Check: retained non-witness pairs never pass unless orthogonal (needs window on I disjoint
   from D(x): T vs Z u M); repetitions count N^(o(1)); b = Theta(d) with b <= kappa d; R_b nonempty (10 | b:
   b = 0 mod 5, b not 3 mod 4: fine); interval (i) for x B + y at the translated grid.
6. The predicate of §9 is not the pinned JoinPasses: the record may not carry (iii) as a statement on conj4 in
   either direction (a bound for the full join does not give one for the restricted join, nor conversely,
   in general: restricted join has more passing pairs on general inputs).

Small exact tests possible: the window identity under the shift at p = 7, Q = 10, b = 70, s = 7 (my formula
above against direct digits of (xB+y)^3); the uniformity of 3 H eta^2 mod p^s over H; (7)/(8) on seven symbols.
