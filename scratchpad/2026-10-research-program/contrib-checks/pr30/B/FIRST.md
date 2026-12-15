# PR 30 referee B — FIRST.md (written before reading the proof beyond its Results section)

## Foundations read first

- `conj3` (pinned): ∃B ∀b ∈ ℬ (= 2^k, k ≥ 3, 4 ∤ k), b ≥ B ⇒ e^(−0.85b)|A_b| ≤ #{n ∈ A_b : exterior (b − L
  letters: all of n², cube positions < L and ≥ 2L) Nodup ∧ no middle letter (cube positions L..2L−1) occurs in the
  exterior}. The leftover set is root-dependent and generic.
- `conj6` (pinned): ∃θ > 1 − 1/e ∃B ∀b ≥ B, Admissible b (b mod 5 ≠ 1 ∧ b mod 4 ≠ 3) ⇒ ∃n ∈ I_b, θb ≤ #distinct
  letters of digits(n²) ++ digits(n³). Our results: θ = 0.635 written (C6.1, b mod 5 ≠ 1, B ≈ 2^16000), θ = 0.633
  and 0.6405 in Lean (b ≥ 2^100, b mod 5 ≠ 1). Constructive form (3b/4 for b = 2^k, program) open as a program;
  witnesses exist at every k of ℬ.
- PUSH24/III: model exponent 0.8; W1 (proved, worst-case greedy, D4.10: ≤ 10j + 5 children excluded per step,
  so s ≤ b/10 low digits, density ≥ e^(−0.1b−O(log b))); W2 (sketch only: L middle cube digits in a union of k
  intervals T of density τ, (1+o(1))τ^L|A_b|, when k(ln b + 3)/τ < b^(1/4−ε)); W1 ∧ W2 sketch with s up to
  ≈ (b − 2L)/6. Judged out of reach: the 2L middle-regime exterior letters must be pairwise distinct (ℓ¹ mass m!),
  and the leftover set is generic (fixing it costs C(b, L) = e^(−0.5004b), total e^(−1.30b) < e^(−0.85b)).

## My own model computation (independent digits), before reading the contribution's derivation

Positions: low 2s ≈ 2L (prescribable by the low part of n; at most 2L letters in all can be prescribed, since
s + t ≤ L for a suffix s and prefix t), middle L, the other ≈ 2L exterior positions ("free", middle regime).
Only digit-product restrictions (each free position in a set of density ≥ b^(−1/4+ε), interval-like) are
controllable by a W2-type argument. With prescribed letters filling a set P (|P| = pb ≤ 0.4b) and the remaining
(1 − p)b free letters restricted to reserved sets partitioning P^c, the uncovered mass Σ σ_j e^(−λ_j/σ_j) is
minimised (convexity) at equal loads 1: uncovered (1 − p)/e, so D/b → 1 − 3/(5e) = 0.779272 at p = 2/5.
This is the "reserved alphabets" optimum; the essential point is that the free letters avoid P.

Exponents (my computation, script-free, natural logs, per b):
- middle in a fixed L-set: 0.2 ln 5 = 0.321888;
- 2L low letters distinct inside a 4L-set: ∫₀^0.4 −ln(0.8 − x)dx = 0.211999;
- 2L free exterior letters inside the 4L-set: −0.4 ln 0.8 = 0.089257;
  total 0.623144 (claimed 0.624 for (i)).
- (ii) with |P| = 0.4b, M (0.2b) for the middle, V (0.4b) for the free exterior: 0.321888 + 0.766516 + 0.366516
  = 1.454920 (claimed 1.455); common alphabet P^c for middle + free: 0.766516 + 0.306495 = 1.073012 (claimed 1.074).
- Coverage in (i)'s scheme (free letters uniform on the 4L-set U = M^c): D/b = 0.2(1 − 1/e) + 0.4 + 0.4(1 − e^(−1/2))
  = 0.683812; D_ext/b = 0.557388 (claimed 0.6838, 0.5573: margins 1.2e-5 and 8.8e-5 — need o(b) errors only).

## Statement in my words (Results section)

(i) ∃b₀ ∀b ≥ b₀ with b mod 5 ≠ 1: ∃ an L-set M (union of O((log b)^4) intervals) such that for EVERY residue class
c mod b − 1, #{n ∈ I_b, n ≡ c : (1) all L middle digits ∈ M; (2) the 2s low digits of n², n³ (s = L − 1 − ⌈b/√ln b⌉)
pairwise distinct and ∉ M; (3) every exterior digit outside a fixed set of ≤ 4T + 5 positions ∉ M;
(4) D_ext ≥ 0.5573b, D ≥ 0.6838b} ≥ e^(−0.624b)·#{n ∈ I_b, n ≡ c}.
(ii) ∀θ < 1 − 3/(5e) ∃b₀ ∀b ≥ b₀, b mod 5 ≠ 1: ∃n ∈ I_b with D ≥ θb (via fraction ≥ e^(−1.455b) per class).
(ii) implies `conj6` with any θ ∈ (1 − 1/e, 0.77927) (Admissible ⊂ {b mod 5 ≠ 1}), if digits are counted only at
positions below the lengths.

What it gives for conj3: not Nodup of the exterior (only 2s low letters distinct), not the avoidance at 4T + 5
positions, and M is a fixed set rather than "the complement of the exterior". It is a partial result (the W1 ∧ W2
type statement with s ≈ L instead of L/2, and the exterior mostly avoiding M).

## What would refute / test

- The worst-case greedy (D4.10 / W1∧W2) stops at s ≈ L/2: with M forbidden the per-step exclusion is ≈ 2L + 6j,
  positive only for j < 0.1b. s = L − o(L) with density e^(−0.212b) needs an AVERAGE count of the tree (model
  density), not a worst-case floor: the weakest point. Test: exact tree counts at small b with the M-avoidance.
- Equidistribution of ≈ 3L middle-regime digits in fixed sets at relative precision, with s ≈ L: only
  b^(L−s) = b^(1+T) choices of the high part x remain once a is fixed — the Weyl/Fourier saving must come from
  averaging over a, not x. Expect the weakest point to be the uniformity over all preimages of short denominators
  (§3) and the second moment (§4).
- Uncovered exterior positions 4T + 5 = O(b/√ln b): o(b), harmless for D.
- Small exact cases: the density claims are asymptotic; only the model constants and the greedy-step counts are
  testable.
