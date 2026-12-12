# CLT line: notes (2026-12-12 05:50 UTC)

## Proved (paper, `PROOF.md`; not yet independently checked)

- **Corollary A:** for every b ≥ 2^100, b mod 5 ≠ 1, n uniform in I_b:
  sup_x |P(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 180 (ln b)^(2/3) b^(−1/6), μ_b = b(1 − (1 − 1/b)^b), σ_b² = occupancy variance
  (b balls, b boxes). Corollary A′: same with (1 − e⁻¹)b and b e⁻¹(1 − 2e⁻¹), extra 1.3/√b. |σ_b² − c₀b| ≤ 0.7.
- **Theorem A:** the same with free parameters (Ω, q, ρ, j) under six explicit hypotheses (A1)–(A6).
- **Theorem B:** every fixed moment of (D − μ_b)/σ_b converges to the Gaussian one (no rate).
- The model's CLT is proved, not cited: the occupied-box count is 1 + a sum of independent Bernoullis (Lemma 2, real
  zeros of Σ S(g,m)(b)_m x^m by a Rolle induction), then a direct characteristic-function estimate (Lemma 5).

## Dependence

Machine-checked inputs (Lean `PUSH24/E/edge`, audited): `binom_moment`, `card_excE_le`, `card_I_ge`,
`card_partial_le`, `card_block_fibres`, `block_mod`, `card_midE`, `distinct_vs_missing`, `mu_near`, the definitions in
`Defs.lean`. **`binom_moment` is better than the paper's E2**: it needs only K ≤ j (not j ≥ 2K − 1) and gives
|ΔE(N)_k| ≤ 5e^k b^(k−ρ) once j ≥ max(e²k, ρ ln b) (Lemma 6). Nothing from the unformalised `E/PROOF.md` is used.
Cited: Esseen's smoothing inequality (Feller II §XVI.3 Lemma 2); Billingsley Thm 25.12 + Corollary (Theorem B only).

## Where the edge went

Deterministic sandwich D_mid ≤ D ≤ D_mid + η (Lean `distinct_vs_missing`), η = b − g ≤ 6λ + 2κ + 13; one global
centring μ_b works. But λ is linear in j and j ≳ ρ ln b ≳ q ln b ≈ 30Ω² ln b, so η ≈ 3.4·10⁴ Ω² (ln b)². Balancing the
Esseen term 3/Ω against η/σ_b gives the exponent 1/6. This is the method's limit, not the truth (model: b^(−1/2)).

## Measured (`check_out.txt`, exit 0, 30 PASS)

Probe, 20,000 uniform roots per base, all b digits of n², n³, against the (b, b) model:
b = 20: mean 12.64 vs 12.83, var ratio 1.11, skew −0.13 vs −0.03, kurt 3.16 vs 2.95;
b = 40: 25.34 vs 25.47, 1.03, −0.015 vs −0.021, 2.97 vs 2.97;
b = 60: 38.01 vs 38.11, 1.005, −0.022 vs −0.017, 3.006 vs 2.982.
The mean sits 0.04–0.26 below the model (2.8–23 s.e.): the edge digits (leading digits, low digits of squares) take
fewer values than uniform; variance excess shrinks from 11 % to 0.5 % with b. Consistent with an O(1) edge shift.
Model alone: Kolmogorov distance to Φ is 0.083, 0.059, 0.046 at b = 60, 120, 200 (≈ 0.202/σ).

## Guessed, not proved

- The true Kolmogorov rate for D over I_b is O(b^(−1/2)) (lattice effects make b^(−1/2) the right order).
- Theorem B holds with rate O_i((log b)²/√b) (extractable, not written).

## First step for an independent checker

Lemma 8 + the choice (A3): the Taylor/central-moment bookkeeping (B_{i+1}/i! ≤ (i+1)e^(i+1), σ_g ≥ 0.3√b, the factor
2^q in 49.28 = 2·24.64), then §4's arithmetic (η ≤ 34,030Ω²ℒ², the 178.4 total). Second: Lemma 2's Rolle induction
(the d = b case). Third: that `GoodFibre` holds with s = λ, m = L − 2 − h under (P) (Lemma 6; mirrors `paramsL`).

## For a Lean formalisation

All inputs on the arithmetic side exist. New: Lemma 2 (polynomial recurrence, Rolle on (−∞,1) with a limit at −∞;
Mathlib has `exists_deriv_eq_zero` and `Polynomial` root counting; the Bernoulli factorisation via
`Polynomial.splits`/real roots); Lemmas 4–5 (Bennett mgf bound, complex log estimate); Esseen's inequality is **not in
Mathlib** (largest item: Fourier inversion with a smoothing kernel); Stirling-number moment conversion; §4 arithmetic.
A cheaper Lean target: Theorem A's conclusion with the Esseen step taken as a hypothesis, or a moment-form CLT
(Theorem B) where only [B] (uniform integrability) is missing.

## After the check (2026-12-12 05:46 UTC; `CHECK.md`: no ERROR, one GAP, four slips)

First version kept as `PROOF-v1.md`. Changes in `PROOF.md`, nothing else in the statements:
- **GAP (Esseen's mean-zero hypothesis):** §6 [E] now quotes Feller II §XVI.3 Lemma 2 with all its hypotheses
  (F with vanishing expectation; |g| ≤ m; γ(0) = 1, γ′(0) = 0). Lemma 9 applies it to Z − E_R Z, using the checker's
  repair: |E_R Z| ≤ 10e·b^(1−ρ)/σ_g (Lemma 7, i = 1). Theorem A and Lemma 9 carry the extra term
  (2Ω/π + 0.4)·10e·b^(1−ρ)/σ_g. §4 shows it is at most b^(3−ρ) ≤ b^(−5·10⁵) at the corollary's parameters.
  `check.py` §3 includes it in the bound: it is 2^(−5.9·10⁷) at b = 2^100 + 1. **Corollary A's constant 180 survives**,
  verified on the grid and at b = 2^100 + 1.
- **Slip, line 38:** "0.0325 at b = 2^100" became "0.0292 at the least admissible base 2^100 + 1". The computed
  bound there is 0.0289, a 1 % margin. Corollary A now says b ≥ 2^100, b mod 5 ≠ 1, and that 2^100 itself is excluded.
- **Slip, coefficient 2.42:** kept, with a note that it is not sharp (1.02 suffices).
- **Slip, NOTES:** "≈ 0.64/σ" became "≈ 0.202/σ".
- **Slip, check.py:** |f′| is now tested on the full range 0 ≤ t ≤ b (max 0.140).
`check.py` re-run: exit 0.
