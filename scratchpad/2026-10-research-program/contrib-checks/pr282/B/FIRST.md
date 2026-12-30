# Referee B, pull request 282: what I expect, written before reading the contributed proof

Written from `paired-heads/TRANSFER.md` §§1 to 2.3, C4.37, C4.72, C4.73 and the statement section of the notes
(lines 1 to 53) only.

## What §2.3 states near the vertex

Notation of §1: R = R_* = b^r, N > 0 real, β = R/N, grid t_j = (j + ξ)/N (j integer, any shift ξ), intervals J of
length w, S_J(k) = mean over grid points t ∈ J of e(R(ut² + vt³)), e(x) = exp(2πix). Shell K ≤ |k|_∞ < 2K,
k = (u, v), v ≠ 0, vertex t_0 = c = −u/(3v) ∈ [1/4, 1]. Λ = RK, δ = min(β, K^(−1/3)), (3): ‖βu²/(3v)‖ ≤ 2δ.

The near-vertex sentences (§2.3, "For the remaining O(1) intervals at a vertex"): (i) on such J the derivative
differs from its vertex value by O(βKw²) = o(δ); (ii) off (3), the first estimate of §2.1 split at the vertex
gives |S_J| ≪ 1/(Nwδ) ≤ K^(1/3)/(Rw); (iii) on (3) (in fact always) |S_J| ≪ Λ^(−1/3)/w: discard
|t − c| ≤ Λ^(−1/3) trivially, piece bound with a = Λ^(−1/3) on the two sides; the rounding point is harmless as
N ≫ Λ^(1/3). Quantifiers: every k of the shell with vertex in [1/4, 1], every J among the "O(1)" intervals at
distance < w from c, uniformly in ξ; the constants absolute.

A finite replacement must contain: an explicit separation hypothesis replacing o(δ) (some CβKw² ≤ δ), the
strip from the failure of (3), a split at c with each side handled by C4.72, the window count (each J has
Nw + O(1) points, at least a constant times Nw), and for the cubic case an explicit band radius, the count of
band samples (≤ 2Na + 1), the outer sides through C4.73 `grid_sum`, and the hypotheses of `grid_sum` derived.

## My own sketch with constants

- Index derivative: f(j) = R(ut² + vt³), t = (j + ξ)/N; f′(j) = β(2ut + 3vt²). At t = c:
  c(2u + 3vc) = c·u = −u²/(3v), so f′ = −βu²/(3v) = −X.
- Difference: β[(2ut + 3vt²) − (2uc + 3vc²)] = β(t − c)(2u + 3v(t + c)) = 3βv(t − c)² (using u = −3vc).
  Sign = sign(v), the SAME on both sides; zero only at c. So f′ ∈ [−X, −X + 3β|v|(2w)²] (v > 0) or the mirror,
  and 12β|v|w² ≤ 24βKw² when |v| ≤ 2K: the derivative moves by at most δ if 24βKw² ≤ δ.
- Strip: (3) fails ⇒ ‖X‖ > 2δ ⇒ −X ∈ (z + 2δ, z + 1 − 2δ) for one integer z; adding [0, δ] or [−δ, 0] keeps the
  derivative in [z + δ, z + 1 − δ] on the whole real span within 2w of c, both sides. Failure of (3) forces
  δ < 1/4 (as ‖X‖ ≤ 1/2): for δ ≥ 1/4 the hypothesis set is empty. f″ = 6βv(t − c)/N changes sign at c: the
  derivative is monotone on each side separately, not across c, hence the split.
- Each side: C4.72 (`shifted_grid`, bend 2u + 6vt = 6v(t − c) of one sign on each side's open span) gives
  ≤ 2/(πδ); two sides ≤ 4/(πδ). A sample exactly at c goes to one side (closed side); empty sides give 0.
- Cubic: band |t − c| ≤ a, a = Λ^(−1/3), at most ⌊2Na⌋ + 1 samples (1 if 2Na < 1). Outer sides:
  |bend| = 6|v||t − c| ≥ 6|v|a ≥ 2Ka (K ≤ 3|v|), ≤ 12|v|w ≤ 24Kw =: U. `grid_sum` with B = 2Ka: RB/N² =
  2/(Na)² ≤ 1/4 iff Na ≥ 2√2; span ≤ 2w so w′ = 2w and (R/N)(2w)(24Kw) = 48βKw² ≤ 1/2. Each side
  ≤ 13N/√(2RKa) = 13Na/√2 ≈ 9.19Na. Total ≤ 1 + 2Na + 18.39Na ≤ 1 + 20.4Na (28 leaves room). For Na < 2√2:
  96βKw² ≤ 1 gives (Nw)² ≤ (Na)³/96, so ≤ 4Nw + 1 ≤ 1 + 0.69Na samples: the trivial bound suffices.
- Window: #{j : x ≤ t_j < x + w} is ⌊Nw⌋ or ⌈Nw⌉, strictly within 1 of Nw, so > Nw − 1 ≥ Nw/2 for Nw ≥ 2.
- Means: off: (4/(πδ))·2/(Nw); 1/δ = max(N/R, d) gives max(8/(πRw), 8d/(πNw)) ≤ 4d/(Rw) iff d ≥ 2/π and
  β ≤ π/2. Cubic: 2(1 + 28Na)/(Nw) = 2/(Nw) + 56a/w ≤ 57a/w iff Na ≥ 2; Nw ≥ 2 with 96βKw² ≤ 1 forces
  (Na)³ ≥ 96·4, Na ≥ 7.26, so this holds without a stated lower bound on Na.
- Implied hypotheses: c ∈ [1/4, 1] gives |u| = 3|v|c ∈ [3|v|/4, 3|v|]; max(|u|, |v|) < 2K gives |v| < 2K;
  max ≥ K gives 3|v| ≥ K. t ∈ [x, x + w) and x − w ≤ c ≤ x + 2w give t − c ∈ [−2w, 2w).
- Record's parameters: β ≤ b^(−5γi), w ≍ b^(−m−3γi), K ≤ 2D ≍ b^(m+γi): βKw² ≪ b^(−m−10γi),
  βK^(4/3)w² ≪ b^(−2m/3−(29/3)γi), Kw² ≪ b^(−m−5γi); so 24βKw² ≤ min(β, K^(−1/3)) and 96βKw² ≤ 1 for b large.

## Where each bound must fail if a hypothesis is dropped (my mutants)

- 24βKw² ≤ δ dropped: long spans, the derivative crosses an integer (a stationary point off the vertex): the sum
  grows like N(R|v|w)^(−1/2) and exceeds 4/(πδ).
- (3) holding: X integer, the derivative stays within δ of an integer near c: sum ≈ number of samples or the
  Airy integral N(R|v|)^(−1/3)·0.84; exceeds 4/(πδ) once NwRKw²... large.
- 2/(πδ) in place of 4/(πδ): the derivative moves only by δ inside a strip at distance 2δ, so each side is
  ≲ 1/sin(2πδ): I expect this mutant NOT to fail (room), to be reported as room.
- 28 lowered: the Airy constant ≈ 3^(1/3)·0.84 ≈ 1.2 at resonance; I expect failure near 1.2 to 1.5 for large Na,
  larger factor only through the "1 +" at small Na.
- 96βKw² ≤ 1 dropped: Na small with many samples (all aligned at resonance), sum ≈ 4Nw ≫ 1 + 28Na.
- Window "at least Nw": fails whenever the count is ⌊Nw⌋ < Nw.
- Samples farther than 2w from c: the separation fails, a stationary point enters.

## Degenerate cases to test

No sample; one sample; a sample exactly at c (t_j = c, rational c); a sample exactly at |t − c| = a or 2w; all
samples on one side (empty side); c outside the grid span; a < 1/N (band shorter than a mesh); equality
‖X‖ = 2δ (resonant: off_resonance does not apply; cubic does); δ ≥ 1/4 (empty); both signs of v, both signs of u,
negative and large ξ, negative indices.

## Where I expect a formal statement to be weakest

The handling of small Na in `cubic` (C4.73's RB/N² ≤ 1/4 is not available there); whether `s` may be any set of
consecutive indices within 2w (not only the window's samples); whether the strip is derived on the open real
span on both sides (and not only at samples); the window count with signed indices and arbitrary ξ; that
`near_off` uses N = R/β and d ≥ 1 correctly; whether "consecutive" is required (a set with a gap breaks the
monotone-difference structure).
