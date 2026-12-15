# Reading B of Theorem M3 (PUSH24/XII2/PROOF3.md): findings before reading CHECK3

## 1. The statement in my own words (written before the proof of M3 was read in detail)

Base b ≥ 3, m = b − 1, L = ⌈b/5⌉. Assume 3 ∥ m, M = m/3 (3 ∤ M), M = 2^f M′ with M′ odd.
G3(m) = { x = 3r : 0 < r < M, 3r³ ≡ t (mod M) for some t ∈ {+1, −1} }; then x³ = Pm + 9t, 3 | P.

Theorem M3: for EVERY base b (with 3 ∥ m), if n = [a]^u [c]^v (u, v ≥ 1, a ≠ c, both in G3(m)) is nice, then
b > 100,001 (so M ≥ 33,334) and M ∈ 𝓔₃, where 𝓔₃ = { M ≥ 33,334, 3 ∤ M : none of items 1–3 holds }:
 1. ∃ d (odd prime d | M′, or d = 1 when f ≥ 2) with s = 2^{f+2} d, s′ = s·⌈16/s⌉, 9s′² ≤ 4M and 2R + 6 < (3M+1)/5,
    R = M/(2d) + 2d + s′ (f = 0) or M/(2^f d) + 2^{f+1} d + s′ (f ≥ 1);
 2. ∃ prime D ∥ M′ with T3(D, M): w = 18D(m+1)/m² < 1/4, N = ⌊(⌈0.29M⌉ − 1 − 2D)/H⌋ (H = M/D), n = ⌊(N−1)/2⌋ ≥ 1,
    n²/D ≥ 2w;  (and 0.58M + 6 < (3M+1)/5, true for M > 290);
 3. ∃ prime D ≥ 37, D² | M, with 2(8M/D + 1) + 6 < (3M+1)/5.
Each item is claimed to give K(a) + J(c) < L, contradicting [C12] (u + v = L, u ≤ K(a), v ≤ J(c)).

Quantifiers: "for all b, all a ≠ c in G3(m), all u, v". The claim is uniform in t_a, t_c (each ±1 separately) and
in P (any value); the run bounds must hold for each digit separately, with its own P and t, but the same M.

## 2. What would refute it
- A nice two-run word with a, c ∈ G3 for some b ≤ 100,001 other than [C12]'s 69 (impossible if [C12] holds; 69
  base 10: m = 9, 9 | m so G3 is undefined, consistent).
- A digit x ∈ G3(m), with M satisfying item 1/2/3, whose low-end distinct run (J) or high-end run exceeds the
  claimed bound. Directly testable: compute D(k) for all k in a window and the longest distinct run for small M
  (the bounds are stated for all M with the inequality, not only M ≥ 33,334, for the lemma parts).
- An arithmetic slip in a threshold (E′_τ step 3, the T3 window, Q3's 18/D).

## 3. Small exact cases
- Lemma N(i) for G3 digits (digits of (x/m)³ and of −x³/m³ b-adic vs D(k)).
- Lemma P_τ and S_τ: exact rational arithmetic on random k, S, e.
- G3W: wall condition 2m | e X̃ for the stated S classes.
- E′_τ: for every wall in a range, one of e₀, E collides.
- Maximum distinct run of D(k) over a long window of k vs W3/T3/Q3 bounds, for M where the item's inequality
  holds (lemma-level, any M ≥ 50).
- Q3: 4 consecutive k of the class have at most 3 digit values.

## 4. Where a proof of this shape is usually weakest
- The wall-class/period argument (W_τ): a residue class mod σ must have a member inside a sub-interval of the run,
  with BOTH e₀ and E fitting; off-by-one in σ/2 + E.
- E′_τ "no wrap" and "windows nested": λ(e) increasing, sign of τ; Θ sign; E ≤ s + s′?
- T3: "Lemma T's argument" imported from PROOF2 with a different window w and pair count; the second-difference
  argument needs the ψ to lie in windows of width w for ALL pairs, and the denominator-D claim must account for
  t and gcd(3H, D) = 1 (needs D ∤ 3H: D ∥ M and D ≠ 3).
- Q3: "W moves by 18/D": W(k) step is 3t·(2M/D)/M = 6t/D per step of k by 2M/D; over three steps 18/D. Also the
  integer part of F needs 3q(i₀) to be the same mod m — needs q(k) ≡ q(i₀) mod M times 3 = mod m. Check.
- The step from distinct-run bounds to K (offset 6) and the strictness of inequalities in the items.

## 5. Findings from my own reading and computation (written 2026-12-15 03:00 UTC, before opening CHECK3*)

Verdict before comparison: **PROVED AS STATED** (conditional on [C12], as the proof says). No gap found.

Line by line (all recomputed by hand):
- ψ formula (S_τ, first line): ψ(k) ≡ F(k+1)/m (mod 1) because b·b^k = b^{k+1} and the polynomial B_k ≡ b^k mod m³
  holds for negative k too (C(−s,2) = C(s+1,2)). Expansion with X = Pm + τ correct.
- S_τ difference: with κ = (S − e)/2 + 1, the e-part of τC(κ,2) + Pκ is τe²/8 − τe(S+1)/4 − Pe/2
  = τ(e² − 4e)/8 − eX̃/4 exactly; τκ/m² gives −τe/(2m²). Correct (an exact identity, not only mod 1).
- P_τ: F(k₁) − F(k₂) = Pm·e(S−1)/2 + eX̃/2 + τe/m, checked; e(S−1) even since e ≡ S (mod 2). Correct.
- E′_τ: step 1 correct (s | s′, 4m | s′X̃ makes the middle term integral). Step 2: G ≤ s′(3s′ − 4) uses e₀ ≤ s ≤ s′;
  Θ has the sign of τ and 0 < |Θ| < 1/2. Step 3: exact expansion is s′(s′−12)/8 + e₀(s′/4 − 1) − (e₀ + 1.5s′)/m;
  the proof's −(e₀ + 2s′)/m is weaker, fine. Positivity needs (e₀ + 2s′)/m < 11, which the proof does not write;
  it follows from e₀ ≤ s′ and s′ ≤ √(4m/3) (so 3s′/m < 0.5 for m ≥ 50). Slip of omission only.
- W_τ: the counting of Lemma W carries over verbatim (2|I| − 1 − 2Ē ≥ σ integers, so a wall S; all four positions
  in I). The bound |I| ≤ σ/2 + Ē follows from |I| < (σ+1)/2 + Ē for integer |I|.
- G3W: X̃ = 3X; (a) and (b) re-derived; class counts confirmed by code (2 per 2σ in (a), 1 per σ in (b)).
- W3: σ/2 + Ē with Ē = 2d + s′ (f = 0) or 2^{f+1}d + s′ (f ≥ 1); E′_τ condition 3s′² ≤ 4m/9 = 4M/3. Correct.
- T3: second difference of a quadratic with leading coefficient τ/(2m) = 3t/(2M) at step H is 3tH/D; gcd(3H, D) = 1
  as D ∥ M, D ≠ 3. For f ≥ 1 the odd S with X ≡ 0 (mod 2H) form one class mod 2H (3t invertible mod H), and
  2M | DX ⇔ 2H | X. Pair count: k_i ∈ [A, A + |I| − 1 − e₀] has ≥ ⌊(|I| − 1 − 2D)/H⌋ = N points of a step-H
  progression. y_{2n} − 2y_n + y₀ = n²η exactly; 4w < 1 makes all second differences the same real; |n²η| < 2w
  contradicts n²/D ≥ 2w. Correct, and self-contained (it does not actually need Lemma T's numeric constants).
- Q3: F(k) ≡ 3q(k) + W(k) (mod m) re-derived; q(i₀ + 2jM/D) − q(i₀) as stated; W step 6t/D, three steps 18/D < 1/2
  for D ≥ 37; four class members need a run ≥ 4·(2M/D) = 8M/D. Correct (at most 2 digit values actually occur).
- Theorem: J ≤ bound, K ≤ bound + 6, L ≥ (3M+1)/5; item 2's inequality holds for M ≥ 291; item 3 is conservative.
  The first base with 3 ∥ m above 100,001 is 100,003 (M = 33,334); b = 100,001 has 3 ∤ m, so the mod-5 remark is
  not even needed.

Computation (own code `rb.py`; eventeo, one niced process; outputs `*.out` here):
- A: Lemma N(i) for every G3 digit of every base 50–400 with 3 ∥ m (114 digits, 25 high + 25 low digits each,
  by long division and by the b-adic inverse): all equal D(k).
- B: bases 500–15,000 (all with 3 ∥ m) plus six bases with D² | M, D ∈ {41, 47, 73, 89}: 115k random P_τ pairs
  (congruence + digit equality), 46k S_τ and ψ identities (exact fractions), 20.9k G3W walls (both directions,
  every odd divisor d), 34k E′_τ walls in [−2M, 2M] (actual collision AND |Θ| ∈ [λ(E), 1/2) exactly), 24.8k T3
  second differences, 1.7k Q3 quadruples. No failure.
- C: longest cube-distinct run over k ∈ [−3M, 3M) plus a random window of 3M positions, against every applicable
  lemma bound (W3/T3/Q3 hypotheses only): 1,000–3,000 all; 3,001–12,000 every 4th; 12 bases with square factors;
  100,003–106,000 every 29th (40 bases, 58 digits). No violation. W3 is nearly sharp (run/bound 0.998 at
  b = 105,397, f = 2, d = 1: run 8,790, bound 8,807); T3 is loose (≤ 0.34); Q3 ≤ 0.37.
- E: 𝓔₃ for 33,334 ≤ M < 400,000: 46,449 elements = 30,291 primes + 16,056 2P + 102 others; the 102 are all
  2^f·Q with Q made of primes ≤ 31 (f ≥ 6) or 2·29³, 2·31³ — matches the proof's description.

Not checked: [C12] (cited); the sections on G4′ and mixed pairs (not part of M3).
