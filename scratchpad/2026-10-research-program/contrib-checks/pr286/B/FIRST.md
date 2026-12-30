# FIRST.md, referee B of pull request 286 (written 2026-12-30, after 20:22 UTC, before reading the contributed argument)

Sources read so far: TRANSFER.md §§1 to 2.3 (C4.37), EXPERIMENTS.md C4.75 to C4.77, the sections on 280, 282, 284
of compile-2026-12-30c/REPORT.md, and the statement of 286 as the assignment prints it. Nothing of shell-energy read.

## What §2.3 states for one shell

- Grid: t_j = (j + ξ)/N, j integer, 0 ≤ ξ < 1 (C4.77 allows any real ξ), N > 0 real; I = [1/2, 3/4) cut into
  m equal half-open intervals J of length w (mw = 1/4 exactly, from "⌈|I|b^(m+3γi)⌉ equal half-open intervals").
- Two normalisations: Pr(J) = #(samples in J)/#(samples in I) (the share of the WHOLE of I); S_J(k) = mean of
  e(k·z(t)) over J's OWN samples, k·z(t) = R_*(ut² + vt³) mod 1, so e(k·z) = e(R_*(ut² + vt³)).
- Frequencies: one shell K ≤ max(|u|, |v|) < 2K, integer pairs, all signs, axes included (v = 0 is in the shell);
  in (2) the shells cover 0 < |k|_∞ ≤ 2D with 1 ≤ K ≤ 2D. The shell has (4K − 1)² − (2K − 1)² = 12K² − 4K pairs.
- The quantity: Σ_J Pr(J) Σ_{k in shell} |S_J(k)|². Claimed per shell:
  ≪ K(1 + log(1/w))/(w²R_*) + K^(8/3)/(wR_*²) + K/(wR_*^(2/3)).
  * term 1: every frequency (all ≪ K² of them), far/exterior pieces, (1 + log(1/w))/(w²Λ), Λ = R_*K;
  * term 2: every frequency off (3) (incl. v = 0 and vertex outside [1/4, 1]), vertex pieces, prob O(w) times
    |S_J|² ≪ (K^(1/3)/(R_*w))², times ≪ K² frequencies: K²·K^(2/3)/(wR_*²);
  * term 3: frequencies with a vertex in [1/4, 1] AND (3), count ≪ K^(5/3) (§2.2), prob O(w) times
    (Λ^(−1/3)/w)²: K^(5/3)·K^(−2/3)R_*^(−2/3)/w = K/(wR_*^(2/3)).
  (3): ‖βu²/(3v)‖ ≤ 2δ, δ = min(β, K^(−1/3)), closed, β = R_*/N; the vertex t_0 = −u/(3v) in the closed [1/4, 1].

## My proof sketch with the constants I expect (from C4.75, C4.77 as recorded)

Exchange the finite sums: mass(S) = Σ_{k∈S} Σ_i P_i|S_i(k)|². Split S into E (vertex in [1/4,1] and (3)) and S\E.
For k ∉ E: `mode_off` (D = K^(1/3), so 4D/(Rw) is the record's K^(1/3)/(R_*w)): ≤ B + 36w·16D²/(R²w²) = B + 576D²/(wR²),
B = (2704 + 16224H_m)/(w²RK). For k ∈ E: `mode_cubic` with a = Λ^(−1/3) = 1/(QD), Q = R^(1/3): ≤ B + 36·57²a²/w.
#S ≤ 12K², #(S\E) ≤ 12K², #E ≤ 525π²D⁵ (`shell_bound` with C4.75's R := D, D³ = K). Sum:
12K²B = (32448 + 194688H_m)K/(w²R); 12K²·576D²/(wR²) = 6912·K²D²/(wR²) = 6912K^(8/3)/(wR²);
525π²D⁵·36·3249/(wQ²D²) = 61406100π²·K/(wR^(2/3)). These are exactly the three coefficients of `rate`; so I expect
the Lean bound K·rate(m, R, w, ∛K, ∛R) to be this sum with the generous 12K² used twice (one could use #S and #(S\E)).
Hypotheses to derive from Grid (R, N, w > 0, mw = 1/4, Nw ≥ 2, R ≤ N) and 24Kw ≤ 1 (K ≥ 1 integer):
β ≤ 1 (R ≤ N); D ≥ 1; 16βKw ≤ 16/24; RK/N² = βKw/(Nw) ≤ 1/48; 24βKw² ≤ βw ≤ β and ≤ w ≤ 1/(24K) ≤ 1/D, so
24βKw² ≤ δ on both sides; 96βKw² ≤ 4w ≤ 1/6; RKa³ = 1 by construction. I expect all to hold; the one I would watch is
whether `mode_off` is applied with the SAME δ = min(β, 1/D) as the exceptional set and C4.75's radius.

## Where it must fail if a hypothesis is dropped

- the exceptional set narrower than C4.75's Resonant ∩ band in any clause (open vertex interval, strict (3), radius δ,
  flipped sign, a different min): a frequency with a vertex and (3) is then neither covered by `mode_off` nor counted;
  wider than Resonant: `shell_bound` cannot be applied to it.
- R ≤ N dropped: β > 1 and both `mode_off` (β ≤ 1) and `shell_bound` (β ≤ 1) lose a hypothesis.
- 24Kw ≤ 1 dropped: 16βKw ≤ 1 (Scales) and 24βKw² ≤ δ can fail (e.g. β = 1, w large).
- weights by each piece's own count: ΣP_i = m, the per-frequency bound is no longer the mean square.
- 12K² replaced by 12K² − 4K − 1: false for S = whole band.

## Degenerate cases to compute

v = 0 (in the band, never a vertex; in Lean −u/0 = 0 < 1/4, so no vertex either way); vertex exactly 1/4 (u = −3v/4,
4 | v) and exactly 1 (u = −3v); equality in (3) (rational β gives exact ties); β < K^(−1/3), β = K^(−1/3) (K a cube),
β > K^(−1/3); S empty (mass 0, bound ≥ 0); clipped band with L < K (empty), K ≤ L < 2K − 1 (partial), L ≥ 2K − 1
(whole); K = 1 (8 pairs, D = 1, δ = min(β, 1)).

## Expected weak points

(i) the hinge: the three sets must agree clause by clause; (ii) whether `short_shell`'s D = ∛K and Q = ∛R are real
cube roots used consistently with C4.75's R³ = K; (iii) the size: since 24Kw ≤ 1 forces 1/w² ≥ 576K², term 1 is
≥ 1.87·10⁷K³/R and term 3 ≥ 1.47·10¹⁰K²/R^(2/3), so the bound is below the trivial 12K² only for R above about
10^14 (I will compute the exact threshold): no directly computable size can test the constants sharply.
