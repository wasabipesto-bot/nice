# PR 286, referee A: FIRST (written before reading the contributed proofs; 2026-12-30, after 20:21 UTC)

## What the record's §2.3 states for one shell (TRANSFER.md §1, §2.2, §2.3)

Objects. I = [1/2, 3/4); grid t_j = (j + ξ)/N, any 0 ≤ ξ < 1, N > 0 real; R_* = b^r, β = R_*/N; I cut into
equal half-open intervals J of length w; Pr(J) = (grid points of J)/(grid points of I); S_J(k) = mean over the
grid points of J (its own count) of e(k·z(t)), z(t) = R_*(t², t³) mod 1, so for k = (u, v) the phase is
R_*(ut² + vt³) (mod 1 irrelevant for integer k). Display (2) is Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|².

The step: for each dyadic K with 1 ≤ K ≤ 2D, the shell is the set of integer k = (u, v) with K ≤ max(|u|, |v|) < 2K
(closed below, open above, all signs, axes and v = 0 included; about 12K² pairs). For this shell,

  Σ_{k in shell} Σ_J Pr(J)|S_J(k)|² ≪ K(1 + log(1/w))/(w²R_*) + K^(8/3)/(wR_*²) + K/(wR_*^(2/3)),

uniformly in ξ, under the record's parameter relations (β ≤ b^(−5γi), Nw ≫ 1, Dw ≪ b^(−2γi)); the implied
constant absolute.

## The three terms and where each comes from (Λ = R_*K)

1. Every frequency of the shell (≍ K² of them) pays the far/exterior cost (1 + log(1/w))/(w²Λ):
   K²·(1 + log(1/w))/(w²R_*K) = K(1 + log(1/w))/(w²R_*).
2. Frequencies with v ≠ 0, vertex −u/(3v) in [1/4, 1] and NOT (3): vertex intervals of probability O(w), with
   |S_J| ≪ K^(1/3)/(R_*w); at most ≍ K² of them: K²·w·K^(2/3)/(R_*²w²) = K^(8/3)/(wR_*²). (Exterior modes and v = 0
   have no vertex term; a formal version may charge them this term too, harmless.)
3. Frequencies with a vertex in [1/4, 1] AND (3) (radius 2δ, δ = min(β, K^(−1/3)), ≤): at most O(K^(5/3)) of them by
   §2.2, each costing w·(Λ^(−1/3)/w)²: K^(5/3)Λ^(−2/3)/w = K/(wR_*^(2/3)).

## What a finite statement must contain to replace it

- the exact shell set (integer pairs, K integer ≥ 1, v = 0 and axes included), any subset allowed;
- the weights and means of C4.77 (P_i over all of I, S_i over its own piece), the same unreduced real phase;
- a partition into "resonant" (counted by C4.75's `shell_bound`, whose `Resonant` has v ≠ 0, the closed vertex
  interval, (3) with ≤ and radius 2·min(β, 1/R), R³ = K) and the rest, each of which must meet `mode_off`'s
  hypothesis ¬(Vertex ∧ Resonance (R/N) δ) with δ = min(R/N, 1/D); D = K^(1/3) on both sides;
- the finite hypotheses of C4.77's `Scales`, `mode_off` (β ≤ 1, D ≥ 1, 24βKw² ≤ δ), `mode_cubic` (a > 0,
  RKa³ = 1, 96βKw² ≤ 1) derived from stated hypotheses that the record's parameters meet (R_* ≤ N, Nw ≥ 2,
  24Kw ≤ 1 or similar);
- explicit constants consistent with 12·2704, 12·16224 (times H_m), 12·36·16, 525π²·36·57².

## Where a formal statement could fall short

- the predicate for "exceptional" not matching both C4.75's `Resonant` and the negation in `mode_off` (v = 0
  handled by Lean's x/0 = 0: Vertex requires v ≠ 0 so v = 0 is non-exceptional and must be covered by mode_off,
  which it is iff ¬Vertex; but Resonant at v = 0 is false anyway); the sign of βu²/(3v) vs −X; the radius 2δ vs δ;
  min(β, 1/D) with D = ∛K real vs K^(−1/3) (the same if `root` is the exact real cube root);
- count 12K² must be ≥ #band (12K² − 4K) and the count of the non-exceptional ones bounded by 12K² too;
- a hypothesis (24Kw ≤ 1, R ≤ N) that the record's parameters might not meet at K = 2D;
- the bound might exceed the trivial #S at every reachable size (no content, not an error);
- a loss in m (H_m vs 1 + log(1/w)): H_m ≤ 1 + ln m = 1 + ln(1/(4w)), the same order.
