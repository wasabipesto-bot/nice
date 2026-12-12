# Line E: the edge model as a theorem — SKETCH (written 2026-12-12 02:20 UTC, before the work)

Engine: `LEAN610/BLUEPRINT-6.md` §4 (D1–D4), cited "D·". Parameters chosen as functions of (j, ρ, σ, h):
d = 3j + ρ, δ = b^−d, κ = 26d + 1, λ = 4[(160j + 53ρ + σ + 5)(⌊log₂ b⌋ + 1) + j + 4] (λ = O(j log b)).

## What I will claim

Roots are cut as n = H·b^m + x·b^s + a, m = L − 1 − h (H = the top h + 1 digits of n), a < b^s (low block),
x < X = b^(m−s) (the free middle), λ ≤ s, 2s + λ + κ ≤ m. **Middle positions** 𝓜(s, m):
(2, t) with s + λ ≤ t ≤ 2m − κ − 2, (3, t) with s + λ ≤ t ≤ 3m − κ − 2. Everything else is "edge":
O(s + λ + κ + h) positions in all, O(j log b) when s = λ.

- **E1.** For b ≥ 2^100 and b ≥ 64(W + h) log₂ b (W = 160j + 53ρ + σ + 5) there is ONE set E of residues
  mod b^λ, #E ≤ b^(λ−σ), depending only on (b, j, ρ, σ), such that for EVERY s, EVERY top block H, EVERY low
  part a with a mod b^λ ∉ E, EVERY set J ⊂ 𝓜(s, m) of ≤ j positions and EVERY digit vector v:
  |#{x < X : digits of n², n³ at J equal v} − X·b^−|J|| ≤ 2·X·b^(−|J|−ρ).
  Quantifiers: ∀ j, ρ, σ, h ∀ b ≥ B ∃ E ∀ s, H, a ∉ E, J, v. E is independent of the positions, the values,
  s and H; it depends on j (through λ, κ). Over the roots of I_b this covers all but a proportion
  ≤ b^−σ + 3·b^(−1/3−h) (low parts in E; the two partial top blocks at the ends of I_b).
  New against D4: no coprimality of a with b (a stronger resonance Res⁺ with a factor a, and an exclusion of
  prefixes with gcd(a, b^λ) > 2^(λ/2), counted by a Rankin bound Σ_{g | b^∞} g^−1/2 ≤ b^1.78);
  general δ; Markov instead of "exists one prefix".
- **E2.** For every A ⊂ ℕ, N_A(n) = #{v < b : #{p ∈ 𝓜 : digit_p = v} ∈ A}, every q ≥ 1, ρ ≥ 1, with
  j = 2⌈e²q + ρ ln b⌉: |E[(N_A)_q] − E_model[(N_A)_q]| ≤ 8e^(2q)·b^(q−ρ) for each block (H, a ∉ E), hence over
  the covered roots (model: g = #𝓜 independent uniform digits). Via a multivariate Bonferroni identity for
  1[Y = y] and the mixed factorial moments of the value counts. Then: Chebyshev LLN for the number of distinct
  values (all digits of n², n³): (1 − e^−1)·b + O(t√b + j log b) outside a proportion 2/t² + b^−σ + …;
  transfer of every fixed-order normalised moment (ρ > q/2), hence the CLT **if** the model's occupancy
  CLT holds in moment form (that model statement is not proved here).
- **E3.** Conditional form: the bound of E1 holds for each fixed (H, a ∉ E) — the low digits of n², n³ below s
  are functions of a, the top digits of n are H; leading digits of n², n³ handled by refining H (cost: 2 more
  top positions per extra digit). Positions in [s, s + λ) are NOT claimed, and position s itself is provably
  not uniform given a when b is even (parity of 2a·x) — to probe.

## Probes before proving
Exact counts at b ∈ {5, 6, 7, 10}, j = 5, 6 (chi-square against the uniform count), for generic a, for
a ≡ 0 mod b^r (must fail), and position s for even b (must fail).

## Kill criteria
Stop and report if (1) the passage from "a small proportion of low parts mod b^λ" to "almost every root"
fails (e.g. the non-coprime low parts cannot be handled and are a positive proportion), or (2) the moments
need j growing with b faster than the constants allow (E1 must allow j ≥ C·log b for E2's Bonferroni tails).
Expectation: neither triggers (E1 should allow j up to ≈ b/(10⁴ log₂ b)).
