# Referee B, pull request 344: derivation written before reading the contributed proofs

Source of the target: C4.38 §3 (full-heads NOTES lines 280 to 339), the sentence "At the fixed T, replacing
continuous measure in §2 by that grid costs O(b^T/N) uniformly, by counting on the O(b^T) intervals cut by the
powers", and C4.41 §5 (1) ("At a fixed depth T the set is cut out by O(b^T) intervals ... Counting each interval
on the shifted grid costs O(1) points, uniformly in ξ. With |I|N + O(1) grid points this gives error O(b^T/N) in
the fraction"). Objects as recorded (C4.97, C4.103, C4.104 as printed): `letter b k x` = ⌊b^(k+1)x⌋ − b⌊b^k x⌋
(fractional digit k+1), `event b T Z t`: the 2T letters of positions 1..T of t², t³ pairwise distinct and each
in Z; `sample ξ N j` = (j+ξ)/N; `wide N ξ` = Ico ⌈N/2 − ξ⌉ ⌈199N/200 − ξ⌉; `share` = #good/#wide (Lean 0 if
#wide = 0); `normalizer b n T` = n^(falling 2T)/b^(2T).

## The statement in my own words

For every integer b ≥ 1, T ≥ 0, finite Z ⊂ ℕ, real ξ (any), real N > 0, with I = [1/2, 199/200),
E = {t ∈ I : event b T Z t}, H = #{j ∈ ℤ : (j+ξ)/N ∈ E}, W = #{j : (j+ξ)/N ∈ I}, λ = 99/200:
(D) |H − N·vol(E)| ≤ 2b^T − 1;  (P) if N ≥ 5: |H/W − vol(E)/λ| ≤ 8b^T/N;
(S) if 2α ≤ vol(E)/λ and 8b^T ≤ αN (and N ≥ 5): α ≤ (H/W)/p_T, p_T = (#Z)_(2T)/b^(2T).

## My derivation

1. The letters at positions 1..T of x depend only on ⌊b^T x⌋ (⌊⌊y⌋/m⌋ = ⌊y/m⌋ for integer m ≥ 1). So E is a
   union of level sets of (A, B) = (⌊b^T t²⌋, ⌊b^T t³⌋) on I. Each level set is [√(A/b^T), √((A+1)/b^T)) ∩
   [∛(B/b^T), ∛((B+1)/b^T)) ∩ I: an interval closed on the left, open on the right (floors: right-continuous).
2. Along I both A and B are nondecreasing and each jumps by exactly one at each integer crossing, so A + B is
   strictly increasing across pieces; the number of pieces is (A_max − A_min) + (B_max − B_min) + 1 minus the
   number of simultaneous internal cuts. On I, A ∈ [⌊b^T/4⌋, ⌈39601 b^T/40000⌉ − 1], B ∈ [⌊b^T/8⌋,
   ⌈7880599 b^T/8000000⌉ − 1]: about 1.6075·b^T + 3 pieces. The trivial count (A + B ∈ [0, 2b^T − 2]) gives
   2b^T − 1. So 2b^T − 1 is a valid count and there is room of about 0.39·b^T for large b^T.
3. For a half-open [x, y) and N > 0, #{j : x ≤ (j+ξ)/N < y} = ⌈Ny − ξ⌉ − ⌈Nx − ξ⌉, within (−1, 1) of N(y − x).
   Hence |H − N vol E| < (number of clean pieces) ≤ 2b^T − 1. (Strict inequality; merging adjacent clean pieces
   gives fewer terms.) Any ξ real, N real: no integrality used. Z: only Z ∩ [0, b) matters.
4. W = ⌈199N/200 − ξ⌉ − ⌈N/2 − ξ⌉, |W − λN| < 1. With v = vol E ≤ λ and H ≤ W:
   H/W − v/λ = ((H − Nv)λ + v(λN − W))/(λW), so |·| ≤ (2b^T − 1 + 1)/W = 2b^T/W, and W > λN − 1 ≥ N/4 iff
   N ≥ 200/49 ≈ 4.08. So 8 is what this argument gives with N ≥ 5 (any N ≥ 200/49 would do). Also: since both
   H/W and v/λ lie in [0, 1] (Lean: H/0 = 0), (P) is trivially true whenever 8b^T/N ≥ 1, i.e. N ≤ 8b^T; so the
   hypothesis N ≥ 5 is never needed for truth (expected room for the mutant N ≥ 4) and (P) has content only for
   N > 8b^T.
5. (S): H/W ≥ v/λ − 8b^T/N ≥ 2α − α = α; then divide by p_T, which needs 0 < p_T ≤ 1. p_T ≤ 1 needs #Z ≤ b
   (e.g. Z ⊆ range b). **Expected weak point:** if `start` allows Z with #Z > b, it is false (b = 2, T = 1,
   Z = {0, …, 9}: p_1 = 22.5, v/λ ≈ 0.175). If p_T = 0 then E = ∅ when Z ⊆ range b, so α ≤ 0 and the conclusion
   α ≤ 0 holds.
6. `ample`: payment gives 8·4^s ≤ αN, useless for b^T; use N ≥ b^((3/4+ε)s) (density_bound) and α ≥ 8/s:
   αN ≥ (8/s)·b^((3/4+ε)s) ≥ 8b^(s/2) ≥ 8b^T when T ≤ s/2. Some condition beyond T ≤ s is needed: at s = T,
   N < b^s = b^T (δ = 1, α = 1, p = 1, Q = b = 10T: 8b^T ≤ b^T/(b − 1) false).

## What would refute it; tests

- (D): an (b, T, Z, N, ξ) with |H − N vol E| > 2b^T − 1; expected impossible; T = 0 gives |W − λN| ≤ 1.
  Mutant 2b^T − 2 fails at T = 0 (N = 1, ξ = 0: W = 0, λN = 0.495). Mutant b^T: needs more than b^T clean runs
  with aligned errors; expected room.
- Simultaneous cuts: t = p/q in lowest terms with q³ | b^T: (8,2): 3/4; (27,1): 2/3; (27,2): 2/3, 5/9, 7/9, 8/9.
  Six in the listed range. At t = 2/3, b = 27, T = 1: (A, B) jumps from (11, 7) to (12, 8); Z = {8, 12} clean
  exactly from 2/3 on (closed left end).
- Tests in exact rationals: grid points (j+ξ)/N rational, membership by integer comparison with A/b^T, B/b^T;
  volumes at 60 digits from roots, error stated.

## Where a proof of this shape is weakest

The volume (measurability, `volume.real` of a finite union), the ⌈ ⌉ counting at both ends of I, the treatment of
pieces cut by I's ends, simultaneous jumps (pieces empty), W = 0 and division by zero, Z not inside range b, the
normalizer above one, and whether the normalised start fed to C4.105 has the same Z, ξ quantifiers and depth.
