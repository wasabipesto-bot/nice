# PR 124 (`contrib/lumen/fejer-all/`): check B, statement audit and numerical tests

Referee B (statements read as mathematics, no Lean compiled). Report written 2026-12-20, ~14:35 UTC.

## Verdict

**`lemmaC` is EXACTLY XII15 Lemma C (§3) as written, and `rho_le` is the line "in both cases ϱ_T(r) ≤ 1/√r + √r/T"
of the same lemma.** Same sum, same weights, same centre convention, same two branches with the same split
(T ≤ r ↔ r ≥ T), same generality (any r ≥ 1, composite or even, any integer centre, arbitrary real β, γ, any
representative θ of the class a/r). The hypothesis "class of θ mod 1 is a/r in lowest terms" is stated as
"a ∈ ℤ, gcd(a, r) = 1 (Bézout), θ − a/r ∈ ℤ", which is equivalent. No statement was refuted: about 1.46 million
evaluations (r from 1 to 400 densely, plus six r up to 2000), largest ratio of the true average to the bound
1 + 3.3·10⁻¹³ (floating-point rounding at cases where the bound is attained exactly).

The theorem in one line: for all integers r, T ≥ 1, a with gcd(a, r) = 1, z, n and reals β, γ,
|Σ_{|k|<T} (T − |k|)/T² · e((a/r + n)·C(z + k, 2) + β(z + k) + γ)| ≤ √r/T if T ≤ r, and ≤ 1/√r + r^{3/2}/(4T²)
if T > r; in both cases ≤ 1/√r + √r/T.

## Definitions

- `WeylTop.ee x = Complex.exp(2·π·I·x)` (`LEANC/weyl-top/WeylTop/Basic.lean` line 17): the genuine e(x). The
  contributed files `open WeylTop` and define no `ee` of their own.
- `phase θ β γ x = θ·(x(x − 1)/2) + β·x + γ` for x ∈ ℤ cast to ℝ (`Quadratic.lean`): θ·C(x, 2) + βx + γ.
- `tent T z f = Σ_{k ∈ [1−T, T−1]} ((T − |k|)/T²)·f(z + k)` (`Tent.lean`), real weights cast to ℂ; for T ≥ 1 this is
  E_T f around the centre z, with w_T(κ) = (T − |κ|)₊/T² as in XII15 §3.
- `rho T r = √r/T if T ≤ r, else 1/√r + r·√r/(4T²)` (real division; r√r = r^{3/2}).
- `‖·‖` on ℂ is the modulus.

## The statements in ordinary mathematics

1. **`lemmaC`.** Hypotheses: r, T natural numbers with r > 0 and T > 0; a ∈ ℤ with IsCoprime a r (∃ u, v ∈ ℤ:
   ua + vr = 1, i.e. gcd(a, r) = 1; for r = 1 every a, including a = 0, qualifies); θ, β, γ ∈ ℝ; ∃ n ∈ ℤ with
   θ = a/r + n; z ∈ ℤ. Conclusion: |Σ_{|k|≤T−1} (T − |k|)/T²·e(θ·C(z + k, 2) + β(z + k) + γ)| ≤ rho(T, r).
   No sign, parity or primality restriction; a may be negative or ≥ r; z and n are signed.
2. **`rho_le`.** For natural T, r ≥ 1: rho(T, r) ≤ 1/√r + √r/T.
3. **`tent_identity`.** For every natural T (also T = 0, where both sides are 0 in Lean's conventions), z ∈ ℤ and
   f: ℤ → ℂ: Σ_{|k|<T} (T − |k|)/T²·f(z + k) = T⁻²·Σ_{0≤i,j<T} f(z + i − j). True: #{(i, j) ∈ [0, T)²: i − j = k}
   = (T − |k|)₊.
4. Intermediate (`unnormalised`, `normalise`, `energy_*`): with E = Σ_{u<r} n_u², n_u = #{0 ≤ i < T: i ≡ u (mod r)},
   |Σ_{i,j<T} e(P(z + i − j))| ≤ E·√r for θ = a/r, and E·√r/T² ≤ rho(T, r); E = T for T ≤ r and
   rE = T² + r²/4 − (s − r/2)² for T = qr + s, 0 ≤ s < r (I checked E = qT + s(q + 1) equals the paper's
   T(2N + 1) − rN(N + 1), N = ⌊(T − 1)/r⌋, in both cases s ≥ 1 and s = 0, so E√r/T² is exactly the paper's
   intermediate quantity r^{1/2}·Σ_{r|κ} w_T(κ)).

There are no hidden hypotheses and none is vacuous; the statement is not weakened by the reduction to a/r
(`phase_congr`: n·C(x, 2) is an integer for every signed x, a correct one-line fact).

## Comparison with XII15 §3 Lemma C (`PUSH24/XII15/PROOF.md`, lines 185–203)

| | XII15 Lemma C | `lemmaC` / `rho_le` |
|---|---|---|
| sum | Σ_κ w_T(κ)e(θC(k₀ + κ, 2) + β(k₀ + κ) + γ) | the same, centre z = k₀ |
| weights | (T − |κ|)₊/T² | (T − |k|)/T² on |k| ≤ T − 1 |
| θ | class mod 1 is a/r in lowest terms, r ≥ 1 | θ = a/r + n, gcd(a, r) = 1, r ≥ 1 |
| β, γ, k₀, T | real, real, any integer, T ≥ 1 | the same |
| bound, r ≥ T | √r/T | √r/T (branch T ≤ r) |
| bound, r < T | 1/√r + r^{3/2}/(4T²) | 1/√r + r√r/(4T²) |
| both cases | ≤ 1/√r + √r/T | `rho_le`, the same |

EXACT. (The paper's proof ends with the further "≤ 1/√r + √r/(4T)" for r < T; that is a remark inside the proof,
not part of the statement, and it is not formalised. It is true: r^{3/2}/(4T²) < √r/(4T) when r < T.)

The proof in Lean is not the paper's (no Gauss expansion [X5.7]; an energy/Cauchy–Schwarz argument). I read it as
mathematics and it is correct: Σ_{i<r}|R_i|² = Σ_{j,k<T} Σ_{i<r} e(a(k − j)i/r)·(unimodular) ≤ r·#{j ≡ k (mod r)}
= rE by coprimality; |R_i| depends only on i mod r; |Σ_{i<T} R_i| ≤ Σ_u n_u|R_u| ≤ E^{1/2}(rE)^{1/2}. The numerical
tests below confirm that this intermediate bound E√r/T² is itself attained (ratio 1 to 12 digits, both branches).

**Uses in the chain.** (i) Corollary D (XII15 §4): "Lemma C with r = r_Q(v) ≤ m ... and ϱ_T(r) ≤ r^{−1/2} + √m/T":
this is `rho_le` followed by √r ≤ √m; the hypotheses are met by writing θ_Q(v) in lowest terms a/r_Q(v) and φ_v
in the C(·, 2) basis (any real quadratic Ak² + Bk + C is 2A·C(k, 2) + (A + B)k + C, so this is no restriction;
the C(·, 2)-coefficient is the one given in Corollary D). (ii) XII15 §9.2 (line 457): Lemma C at the reduced
denominator r₀/gcd(j, r₀) of j·θ_Q(v₀), giving (gcd(j, r₀)/r₀)^{1/2} + √m/T₂: again `rho_le` with that r. (iii) PR 130
`PROOF.md` line 123 uses both branches of the sharp form (√r/T for r ≥ T; 1/√r + r√r/(4T²) otherwise) at the
reduced denominator r ∈ [1, m]: exactly `lemmaC`. Nothing used is missing from the Lean statement.

What it is NOT: it discharges no hypothesis of `Remaining6` by itself, and it says nothing about Lemmas D–H.

## Numerical tests (own code, `B/tent.c`, run on the M4)

Program: for each case (r, a, n, T, z) the average is computed directly from the stated formula in double
precision, and again with the large parts reduced exactly in 128-bit integers (a·C(x, 2) mod r; n·C(x, 2) dropped as
an integer); the two agree to ≤ 7.4·10⁻¹⁰ wherever both are meaningful (|z| ≤ 1000). Four β per case: the
maximum over β (16T-point FFT grid of the trigonometric polynomial in β, golden-section refinement of the six best
local maxima, then an integer added to β), a uniform β in [0, 1), a uniform β in [−10, 10], and β = t/r + tiny.
γ uniform; z uniform in [−1000, 1000] (one in five in [−3, 3]); n uniform in [−3, 3]; a's representative shifted
by a random multiple of r in [−3r, 3r] (so a is often negative). Violation threshold: ratio > 1 + 10⁻¹¹ (exact
reduction) or > 1 + 10⁻⁸ (naive formula). Ratios are reported to the bound rho and, as a diagnostic, to the sharp
intermediate E√r/T².

| range | cases (β evaluations) | max true/rho, T ≤ r | max true/rho, T > r | violations |
|---|---|---|---|---|
| r = 1..60, every a coprime to r, every T = 1..6r | 1,061,544 | 1 + 2.6·10⁻¹³ | 0.99908 | 0 |
| r = 61..400, a ∈ {1, −1, r − 1, 3 random in [−5r, 5r]}, 21 T's (1, 2, √r, r/2, r − 1, r, r + 1, r + 2, 3r/2, 2r − 1, 2r, 2r + 1, 3r, 3r + r/2, 4r, 6 random ≤ 5r) | 171,360 | 1 + 3.3·10⁻¹³ | 0.99943 | 0 |
| r = 1, T = 1..3000 | 12,000 | 1 (T = 1) | 0.99999997 | 0 |
| r = 2..40, every a, T = 1..4r, centres |z| up to 10¹² (exact reduction only) | 209,760 | 1 + 5.1·10⁻¹⁵ | 0.99730 | 0 |
| r ∈ {512, 997, 1000, 1024, 1331, 2000}, as the second row | 3,024 | 1 + 1.8·10⁻¹³ | 0.99966 | 0 |

By category over all runs: T = r: max 1 + 3.3·10⁻¹³ (the bound √r/T is attained); T = r + 1: max 0.941 (r = 1,
T = 2: true 1, bound 17/16), about 0.80 for large r; r = 1: max 1 (T = 1); r even: 1 + 2.6·10⁻¹³; a < 0:
1 + 2.8·10⁻¹³; random β alone: ≤ 1 − 2·10⁻⁹. The excesses of order 10⁻¹³ occur only where the bound is attained
exactly (T = r with β resonant) and shrink to 10⁻¹⁵ when the phases are reduced exactly first (large-z run, where
β·k replaces β·x): rounding in a sum of 2T − 1 terms, not a violation. In the long branch the bound is not attained
(true/rho ≤ 0.9997), but the intermediate E√r/T² is (ratio 1.000000000000), as the formula
rho − E√r/T² = (s − r/2)²/(r^{1/2}T²) predicts.

Outputs: `contrib-checks/pr124/B/out_*.txt`, `out2_*.txt`; scripts `run.sh`, `run2.sh`; first reading `FIRST.md`.

## What was not checked

- The Lean files were not compiled (referee A's job); I read `LemmaC.lean`, `Tent.lean`, `Quadratic.lean`,
  `Residues.lean` in full as mathematics. A quick reading found no `sorry`, `axiom`, `native_decide` or meta
  commands besides `#print axioms`, but the formal scan is A's.
- Whether `F12.quad_diff` / `F12.sum_ee_full_period` in our `F12/conj12p/F12/Expsum.lean` are the declarations the
  files compile against in our tree (the contributor's `reproduce.sh` truncates `Expsum.lean` and narrows the
  imports of `WeylTop.Basic`; I did not run it). I read both lemmas' statements: they say what the proof uses.
- Numerically: r > 400 only at six values; β maximisation is numerical (grid + refinement), not certified; T up to
  6r (r ≤ 60), 5r (r > 60), 3000 (r = 1).

## Rule breaches of my own

None that I know of. All computation ran on the M4 in `~/claude/contrib-check-pr124-b/`, one niced process at a
time (two detached runs in sequence, 6 and 4 minutes, PIDs recorded, polled by sleeps on the M4). On ivory only
file writes and text edits of my own C source; one of these edits was done by a one-shot `python3` string
substitution (well under a second), which strictly is a short script on ivory; I report it. Nothing written under `/tmp`. Nothing of mine is left
running on the M4 (the one `run.sh` still running there at the end belongs to `~/claude/contrib-check-pr122-b/`).
