# Pull request 276, referee B: FIRST.md (written 2026-12-30 12:08 UTC, before reading the contributed proofs)

Sources read for this file: `paired-heads/TRANSFER.md` §1, §2.1 (both paragraphs), §2.3; C4.37 in `EXPERIMENTS.md`;
the statements of 276 as the assignment quotes them. Nothing of the contributed NOTES or Lean beyond that.

## The record's second estimate (TRANSFER.md §2.1, second paragraph)

Notation: e(x) = exp(2πix); a real phase f on an interval I of length M ≥ 1 of the summation variable (the index j);
S = Σ_{j ∈ I ∩ Z} e(f(j)), unnormalised. Hypothesis: μ ≤ |f''| ≤ Cμ throughout I (C ≥ 1 fixed; the sign of f'' is
then constant by Darboux, since μ > 0). Conclusion: |S| = O_C(M√μ + 1/√μ). Sketch in the record: trivial bound
for μ ≥ 1/16; otherwise the derivative crosses O_C(1 + Mμ) unit intervals; within √μ of each integer there are
O(1 + 1/√μ) summands (by the lower derivative change); the first estimate on the remaining pieces.

## My proof (constants I expect)

d_j = f(j+1) − f(j), j < m = n − 1. (i) Gap: d_{j+1} − d_j = G(x+1) − G(x), G(z) = f(z+1) − f(z), = g(z+1) − g(z)
for ONE z in (x, x+1) (MVT on G), = h(τ) for τ in (z, z+1) ⊂ (x, x+2): so |d_{j+1} − d_j| ≥ μ, one direction for
all j (h one sign), and the points used lie in the open span (r, r+m) when j + 2 < n. Two separate MVT points for d_j
and d_{j+1} would give g(ξ_{j+1}) − g(ξ_j) with ξ_{j+1} − ξ_j ∈ (0, 2) possibly tiny: no lower bound. (ii) Range:
d_j = g(ξ_j), ξ_j ∈ (r+j, r+j+1), so max d − min d ≤ Cμ·m ≤ CμM =: V.
(iii) Discrete bound for δ = √μ ≤ 1/2 (μ ≤ 1/4): charge term j < m to a = ⌊d_j⌋. In fibre a: outer pieces
d ∈ [a, a+δ) and (a+1−δ, a+1): a half-open interval of length δ holds at most ⌈δ/μ⌉ ≤ 1 + δ/μ = 1 + 1/δ values of a
sequence with gaps ≥ μ. Middle d ∈ [a+δ, a+1−δ]: by monotonicity of d a run of consecutive indices j0..j1; sum the
TERMS j0..j1 (differences d_{j0}..d_{j1−1}, all in the strip, monotone): first estimate ≤ q(δ/2) ≤ 2/(πδ) ≤ 1/δ.
Fibre cost ≤ 2 + 2/δ + 1/δ ≤ 4/δ (2 ≤ 1/δ). Floors attained lie in [⌊min d⌋, ⌊max d⌋]: at most ⌊V⌋ + 2 ≤ V + 2
(empty fibres cost nothing). Term n − 1 (no increment) costs 1. |S| ≤ 1 + 4(V + 2)/√μ.
(iv) With V = CMμ: 1 + 4CM√μ + 8/√μ ≤ 4CM√μ + 9/√μ (μ ≤ 1). For μ > 1/4: |S| ≤ n ≤ m + 1 ≤ 2M ≤ 4CM√μ (C ≥ 1,
M ≥ max(1, m)). So the record's cutoff 1/16 is replaced by 1/4; the O_C is explicit, linear in C.

## Where it must fail if a hypothesis is dropped

- Lower gap μ dropped: d_j ≡ 0 gives |S| = n, unbounded at fixed V = 0.
- Direction allowed to change: d = 0, μ, 0, μ, …: |S| ≈ n while V = μ.
- Range V dropped (discrete): f_j = j²/(2q): |S| ≈ n/√q grows with n.
- μ ≤ 1/4 dropped in `discrete`: n = 2 (no gap condition is active), d_0 = 0, V = 0: |S| = 2 > 1 + 8/√μ for μ > 64.
- Upper bound Cμ dropped in `second_derivative`: V unbounded in terms of M, μ.
- V + 1 floors, 3/δ a band, last term uncharged: I expect these mutated bounds NOT to fail on real sums (room ≈ the
  ratio between 4/δ per fibre and the true coherent block size, about 1/δ times a Fresnel constant); I will measure
  the room on adversarial sequences (near-integer runs on both sides of an integer, phase-aligned jumps).
- Non-strict outer pieces: a term with d exactly a + δ or a + 1 − δ counted twice: a partition check sees it.

## n = 0, 1, 2

n = 0: S = 0. n = 1: |S| = 1, m = 0, no increments, no hypotheses active. n = 2: one increment, no gap condition;
|S| ≤ 2 ≤ 1 + 8/√μ needs μ ≤ 64 at least (so μ ≤ 1/4 is safe). In the derivative form n ≤ 1 makes the open span
empty; M ≥ 1 still required.

## What the record's §2.3 piece bound needs on the shifted grid

t_j = (k + j + ξ)/N, phase R_*(ut² + vt³) (R_* = b^r, N real, ξ real). In the index x: F'(x) = (R/N)(2ut + 3vt²),
F''(x) = (R/N²)(2u + 6vt). On a piece: |2u + 6vt| ≥ B = c·K·a gives μ = RB/N² (the record's Λa/N²); constant sign
follows from the lower bound since 2u + 6vt is linear in t; μ ≤ 1/4 is √(RB)/N ≤ 1/2 (the record's √Λ/N = o(1));
the variation of F' across the piece ≤ (R/N)·(m/N)·U ≤ (R/N)·w·U with U ≥ |2u + 6vt| (record: O(βKw) = o(1), U ≍ K),
so V ≤ 1 and |S| ≤ 1 + 12/√μ ≤ 13N/√(RB), independent of the length. m/N ≤ w holds for a piece inside a
half-open partition interval of length w. Expected weak spots: index ranges of `Gaps`/`Span` (every consecutive
pair of increments covered?), the last index of the middle run, the floors count across empty fibres, which points
the derivative hypotheses are imposed on (open span only), and whether `grid_sum`'s hypotheses are met by a record
piece for large b (they should be: all three are o(1) or ≤ 1 conditions).
