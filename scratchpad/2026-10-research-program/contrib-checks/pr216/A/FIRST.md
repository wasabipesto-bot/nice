# PR 216 (markers), referee A: FIRST (written before the contribution's proofs were read)

Written after the record (W3/C4-QS §1, §3; W3/C4-PROVE Lemma 1.1; the PR 204/206/208/210 checks), before NOTES.md.

**What Proposition E asks.** For every d ≥ 2, computable in d^κ: a base b ∈ [5d−3, κd], moduli (Mx, My) with the
family conditions, residues r₁ + r₂ ∈ R_b, distinct markers a₁..a_d, disjoint digit sets Z_D, Z_S free of markers,
and RANDOMIZED encoders PRE, SUF of cost d^κ with success ≥ 2^(−ε(d)d) whose outputs satisfy (P1)–(P3), (S1)–(S3):
set D(x) = (Z_D-part) ∪ A_u exactly on the markers, S(y) = set E(y) ∪ set W(y) ⊆ Z_S ∪ A_v exactly on the markers,
no repeats, E ∩ W = ∅. Theorem I needs the encoders: the reduction runs them on N vectors. An existence statement
(a matrix exists at each d) gives NO reduction (OV is a uniform conjecture; tabulating 2^d entries costs N^c).
So existence-only is at most "the combinatorial half" of E: the dimension d linear in b (b ≤ 10⁷·d would meet
b ≤ κd with κ = 10⁷), the separation pattern, one residue pair, no efficient construction, no sampler.

**Existence-only disjointness matrix on the pinned join**, clause by clause (Lemma 1.1, x in [U/b, U), y < B,
n = xB + y): injective f, g on 2^[d] with images valid JoinInput lists (no repeats, ranges) and for all A, C:
JoinPasses(b, f(A), g(C)) ⟺ A ∩ C = ∅. Clause by clause, needed:
- (i) n_lo ≤ n < n_hi for ALL 4^d pairs (band choice: x/B in a band where len n² + len n³ = b for every y).
- (ii) (x + y) mod (b−1) ∈ R_b for all pairs: constant residues r₁ on the image of f, r₂ on g, r₁ + r₂ ∈ R_b.
- (iii) D(f(A)) nodup, E(g(C)) nodup for every A, C; D(f(A)) ∩ E(g(C)) = ∅ when A ∩ C = ∅.
- (iv) the window W(f(A), g(C)) misses D ∪ E when A ∩ C = ∅. The window depends on x AND y in general; on PR 214's
  progression x = p^s h + p^(2s) t with ONE shift h it should depend on (h, y) only — must be checked, with carries.
- Conversely when A ∩ C ≠ ∅ some clause must fail for EVERY such pair: (i),(ii) hold, so (iii) or (iv) must fail,
  i.e. a marker of A ∩ C lies in D(f(A)) ∩ (E(g(C)) ∪ W(g(C))). Needed: marker j ∈ A ⇒ a_j ∈ D(f(A)); j ∈ C ⇒
  a_j ∈ S(g(C)); and no non-marker coincidence ever (Z_D-part of every D against Z_S-part of every S, uniformly
  over all 4^d pairs), else a disjoint pair fails.

**Where such a construction most likely breaks.**
1. Quantifier order on the suffix side: one shift h is fixed for all 4^d pairs; then 2^d suffixes are needed with
   DISTINCT marker traces C. If, after fixing h, the eligible suffixes concentrate on few low SETS (many suffixes,
   few sets), no shattering is possible. A count of suffixes is not a count of sets: watch for this replacement,
   and for an average over h used at one h without a pigeonhole cost.
2. The uniform separation of non-marker letters: every D(f(A)) \ markers must miss every S(g(C)) \ markers.
   Shattering (Sauer–Shelah type) gives "trace on M = A" but not that the rest of the set avoids a fixed Z_S;
   one needs a prescribed-intersection count (D ∩ M = A and D \ M ⊆ Z_D) — an UPPER bound for prescribed
   intersections and a lower bound for the restricted family, with losses compatible with d = b/10⁷.
3. The prefix side cube list (statement (C) of C4-QS §3): D(x) must contain the marker set A exactly; with PR
   214/208 counts one gets many x with D(x) avoiding a set, not containing prescribed letters. Containment of
   prescribed markers in D(x) and in W(y) (or E(y)) is a positive condition: where does it come from? Also the
   window part of S(y) may contain markers outside C, which then must be accounted on the prefix side.
Also: the conditional inputs (PR 212 §3–5 "with changes" is under check; PR 206's C4.36 extension is outline-only).
