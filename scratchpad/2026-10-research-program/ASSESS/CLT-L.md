# CLT-L: what a Lean proof of the central limit theorem for D(n) would cost

Assessor: one Opus agent, alone, 2026-12-15 (no proving, no builds, no eventeo; reading and `grep` on ivory only).
Read: `PUSH24/CLT/PROOF.md` (all), `CHECK.md` (all), `CHECK-B.md` (all), `NOTES.md` (all); the statement list of
`PUSH24/E/edge/Edge/*.lean` (grep; 2,877 lines, audited, Lean v4.36.0); `LEANC/README.md`;
`LEANC/digitsum-exact/DigitSumExact/LLT/Integrals.lean` (all: the only finished module of ours with real
integrals); the `PLAN-2026-12-13.md` line for CLT-L; a `grep` of Mathlib names over all 359 `.lean` files of the
program tree.

**Mathlib on ivory: none.** `find /` finds no `Mathlib.lean` and no `mathlib*` directory. `~/.elan` holds only the
toolchain `v4.33.1`, without Mathlib. `~/.cache` holds no Lean material. So **every Mathlib judgement below is
unverified**, except where the lemma is used in one of our finished packages built at the pin. Those are marked
*used-at-pin*.

## Answer

| question | answer |
|---|---|
| **Recommendation** | **Not now as one project.** The plan's kill criterion is half met: the smoothing inequality is absent (unverified) and costs > 2 legs; real-rootedness costs about 2 legs, at the line. If it is done, do it **in two stages**. **S1:** Theorem A with Esseen's inequality as an explicit named hypothesis, plus Theorem B proved directly by moments (no [B], no Esseen): ≈ 12 legs. **S2:** Esseen for a finitely supported F against Φ: ≈ 3–5 legs. Start S1 only after CONJ5-216, and only with a Fable design. |
| The theorem | Corollary A: for every b ≥ 2^100 with b mod 5 ≠ 1, sup_x \|P_{n∈I_b}(D(n) ≤ μ_b + xσ_b) − Φ(x)\| ≤ 180(ln b)^{2/3}b^{−1/6}. Here μ_b = b(1 − (1 − 1/b)^b), σ_b² = Var of the empty-box count with b balls in b boxes, D(n) = `Niceness.distinctLetters b n`, I_b = `Niceness.I b`. Also Theorem A (six-hypothesis general form), Corollary A′ (μ̃ = (1 − e⁻¹)b, σ̃² = c₀b, + 1.3/√b) and Theorem B (every fixed moment converges). |
| Cited tools | Two from the literature: **[E] Esseen's smoothing inequality** and **[B] moment convergence under uniform integrability** (Theorem B only). About eleven analytic facts are used without citation (§2). |
| In Mathlib at v4.36.0 | **[E]: no** (unverified; our own `NOTES.md` says the same, also unverified). **[B]: no ready form** (unverified); avoidable. Rolle, polynomial root counting and splitting, Gaussian integrals: yes (the Gaussian integrals are used-at-pin). Stirling numbers of the second kind and Bell numbers: probably not (unverified; cheap to define). |
| Legs and lines | **≈ 15–18 legs + 2 contingency, ≈ 8,000–10,000 lines** (F12B: 6,630 lines in 12 legs). S1 ≈ 12 legs, ≈ 6,000 lines. S2 ≈ 3–5 legs, ≈ 1,500–2,500 lines. |
| Riskiest three | (1) Esseen for finitely supported F against Φ (§4). (2) Lemma 2: real-rootedness of Σ S(g,m)(b)_m x^m and the factorisation of the generating function. (3) Corollary A's arithmetic at b ≥ 2^100: q ≈ 7.3·10⁵, ρ ≈ 5.9·10⁵, j ≈ 4.1·10⁷, and a **1 % margin** (178.2 against 180). |
| Kill criteria for the legs | S2 Esseen above 5 legs; any lemma false when stated formally; Corollary A not closing at 180 under Lean's intermediate bounds. In the last case, state a larger constant: that is not a kill, but the public label must change. |
| Biggest obstacle | Esseen's inequality: new Fourier analysis (Fejér kernel, an inversion formula for a step function minus Φ), shaped like nothing in our packages. |

## 1. The theorem, exactly (`PROOF.md` §0)

Notation: b ≥ 2^100, b mod 5 ≠ 1, L = ⌊(b + 3)/5⌋, ℓ = ⌊log₂ b⌋, ℒ = ln b. **Theorem A:** for real Ω ≥ 1, even
q ≥ 2 and integers ρ, j ≥ 1, put λ = (161j + 53ρ + 4)(ℓ + 1), κ = 26(3j + ρ) + 1 and η = 6λ + 2κ + 13. Assume
(A1) q ≥ 4e²Ω²; (A2) j ≥ e²q and j ≥ ρℒ; (A3) b^ρ ≥ 5e(q+1)²(49.28Ω√b)^q; (A4) 3λ + κ + 2 ≤ L; (A5) η ≤ 0.001b;
(A6) Ω ≤ 0.15√b and q ≤ 0.24b. Then some integer g ∈ [b − η, b] has σ_g ≥ 0.3√b and

sup_x |P_{I_b}(D ≤ μ_b + xσ_b) − Φ(x)| ≤ 3/b + (6.34·2^{−q} + 0.66/σ_g)/π + 3.048/Ω + 2η/(σ_g√(2π)) + 2.42η/σ_g²
 + (2Ω/π + 0.4)·10e·b^{1−ρ}/σ_g.

**Corollary A** takes Ω = 0.0255·b^{1/6}ℒ^{−2/3} with the ceilings of §4. The arithmetic inputs are the audited
`Edge` lemmas: `binom_moment`, `card_excE_le`, `card_I_ge`, `card_partial_le`, `card_block_fibres`, `block_mod`,
`card_midE`, `distinct_vs_missing`, `mu_near`. Both checks used them exactly as stated (CHECK.md table). That part
is **already in Lean**, at the right pin, and is reused as a path package.

## 2. The analytic tools, with exact statements, and Mathlib

| # | tool (where used) | exact statement as used | Mathlib at v4.36.0 | cost if missing |
|---|---|---|---|---|
| E | **Esseen's smoothing inequality** (Lemma 9) | F a probability distribution with vanishing expectation and characteristic function φ; F − G → 0 at ±∞; G′ = g with \|g\| ≤ m; g has a C¹ Fourier transform γ with γ(0) = 1 and γ′(0) = 0. Then for all x and T > 0: \|F(x) − G(x)\| ≤ π⁻¹∫_{−T}^{T}\|φ(t) − γ(t)\|/\|t\| dt + 24m/(πT). Used with F = law of Z − E_R Z (finitely supported), G = Φ, m = 1/√(2π), γ = e^{−t²/2} | **absent** (unverified). Available ingredients (unverified): Fourier integral and an inversion theorem. Used-at-pin: `fourierIntegral_gaussian`, `integrable_cexp_quadratic`, `integral_rpow_mul_exp_neg_mul_rpow`, `Real.Gamma_nat_add_half`, `integral_Ioi_of_hasDerivAt_of_tendsto'`, `intervalIntegral.*` | **3–5 legs**, specialised to finitely supported F: the Fejér kernel v_T and its transform (1 − \|t\|/T)₊ by direct integration; (F − Φ) ∗ v_T as a finite sum plus a Gaussian integral; Feller's real-variable lemma (from \|Δ ∗ v_T\| ≤ η to \|Δ\| ≤ 2η + 24m/(πT)) |
| B | **Moments under uniform integrability** (Theorem B) | X_n ⇒ X and sup_n E\|X_n\|^{r+ε} < ∞ ⇒ E X_n^r → E X^r (Billingsley 25.12 + Cor.) | convergence in distribution and `UniformIntegrable` exist (unverified); this theorem in usable form: unverified | **avoid**: prove Theorem B directly. E_R Z^i ≈ E Z_mod^i (Lemma 7), and E Z_mod^i → E G^i for normalised sums of independent bounded Bernoullis (Lemma 2 plus cumulants), plus the sandwich and the off-R bound: **≈ 2 legs**, no weak convergence at all |
| 1 | Rolle (Lemma 2) | a differentiable F on [z_{i+1}, z_i] with equal end values has F′ = 0 inside; also a version on (−∞, z_d) with F → 0 at −∞ | `exists_deriv_eq_zero`, `exists_hasDerivAt_eq_zero` (unverified). The infinite-interval form: unverified | the infinite case can be replaced by degree counting (decision 4) |
| 2 | real-rooted ⇒ factorisation (Lemma 2) | a degree-d real polynomial with d distinct real zeros 0 = z₁ > ⋯ > z_d is c·x∏(x + r_i), r_i > 0, hence A_g(x)/A_g(1) = x∏((1 − p_i) + p_i x), also for complex x | `Polynomial.roots`, `card_roots'`, `C_leadingCoeff_mul_prod_multiset_X_sub_C` (unverified; `Polynomial` is used in 59 of our files, its root API in none) | inside Lemma 2's ≈ 2 legs |
| 3 | Taylor for e^{iy} (Lemma 8) | \|e^{iy} − Σ_{i<q}(iy)^i/i!\| ≤ \|y\|^q/q! for all real y | `Complex.exp_bound` covers only ‖x‖ ≤ 1 (unverified); a Lagrange remainder for real cos/sin: unverified | ≈ ⅓ leg (a factor 2 from cos + sin is harmless) |
| 4 | complex log (Lemma 5) | \|log(1 + z) − z\| ≤ \|z\|²/(2(1 − \|z\|)) for \|z\| < 1 | a bound of this shape exists (name unverified) | ≈ ⅓ leg, or avoid log by comparing products directly |
| 5 | Stirling bounds (Lemmas 4, 8) | n! ≤ e√n(n/e)^n; q! ≥ √(2πq)(q/e)^q | `Stirling.stirlingSeq` and its monotonicity and limit (unverified) | ≈ ½ leg |
| 6 | Gaussian integrals (Lemma 5) | ∫u²e^{−au²}du = √π/(2a^{3/2}) | **used-at-pin** (`gauss_fourth`'s route in LEANC) | — |
| 7 | elementary inequalities (Lemmas 3–5) | e^u − 1 − u ≤ (u²/2)e^u; t^{2k}z^{2k}/(2k)! ≤ cosh(tz); ln(1 − u) ∈ [−u − u², −u] for u ≤ ½; E e^{θX} ≤ exp(v(e^{\|θ\|} − 1 − \|θ\|)) for \|X\| ≤ 1, E X = 0 | `Real.add_one_le_exp` and the exp series bounds are used-at-pin; the rest by hand | ≈ ½ leg in total |
| 8 | Stirling numbers S(r,k), Bell numbers (Lemma 7) | (N − μ)^i = Σ_r C(i,r)(−μ)^{i−r}Σ_k S(r,k)(N)_k; Σ_r C(i,r)B_r = B_{i+1}; B_n ≤ n^n | probably absent (unverified) | ≈ ½ leg (local recursive definitions, the identity by induction) |
| 9 | calculus of (1 − 1/b)^t (Lemma 3(b)) | \|f′(t)\| ≤ 4.03 on 0 ≤ t ≤ b | rpow derivatives exist (unverified) | **avoid**: only integer g is used, so bound f(g+1) − f(g) instead |
| 10 | Gaussian comparison (Lemma 12) | sup_x\|Φ(rx + c) − Φ(x)\| ≤ \|c\|/√(2π) + \|r − 1\|/(min(r,1)√(2πe)) | Φ itself: `gaussianReal`/`cdf` (unverified), or define Φ as ∫_{−∞}^x φ | ≈ ½ leg |

## 3. The ledger

| part | content | legs |
|---|---|---|
| Defs, statement | Φ, μ_b, σ_g², the model, the Kolmogorov statement over a `Finset` average on I_b; import `Edge` | ½ |
| Lemma 1 | the law of O_mod and E C(N_mod, k) = C(b,k)(1 − k/b)^g over `Fin g → Fin b` | ½ |
| Lemma 2 | the recurrence A_{g+1} = x[(1 − x)A_g′ + bA_g], the Rolle induction (both cases d < b, d = b), the factorisation | 2 |
| Lemma 3 | σ_g² closed form, discrete Lipschitz bound, \|f(b) − c₀b\| ≤ 0.7, \|μ_b − (1 − e⁻¹)b\| ≤ 1 | 1 |
| Lemmas 4, 5 | mgf moment bound; characteristic function estimate and its integral 0.66/σ_g | 1½ |
| Lemmas 6, 7 | the fibre moments from `binom_moment`; central moments on R (S(r,k), B_n) | 1 |
| Lemma 8 | characteristic functions on R against the model (Taylor, Bell, Stirling, (A1), (A3)) | 1 |
| Lemma 9 | centring and Esseen (as a hypothesis in S1) | ½ |
| Lemmas 10–12, Theorem A | covering, sandwich, Gaussian comparison, assembly | 1½ |
| Corollaries A, A′ | §4: (A1)–(A6) and the total bound with exact ceilings, variable exponents (F12B's `Scale` style), real logs | 1½ |
| Theorem B | direct moment proof (replaces [B]) | 2 |
| **S1 total** | | **≈ 12–13** |
| **S2: Esseen** | finitely supported F against Φ | **3–5** |
| contingency | | 2 |

**About 8,000–10,000 lines in all.** That is about 1.3× F12B, which had no real analysis beyond what LEANC had
already done.

## 4. The three riskiest statements

1. **[E] for finitely supported F.** Nothing of ours touches it. LEANC's local limit theorem used Fourier
   *series* on [−½, ½] and Gaussian integrals, not a smoothing inequality. Its proof needs an inversion formula for
   (F − Φ) ∗ v_T: F is a step function, so (F − Φ) is not integrable at the jumps' scale, and Fubini over the finite
   support carries the argument. The mean-zero hypothesis (GAP 1 of CHECK.md) is already handled by Lemma 9's
   centring. **This is the item behind the kill criterion.**
2. **Lemma 2.** It needs a Rolle induction on F = A_g(1 − x)^{−b} (a rational function on (−∞, 1)), the degree drop
   when d = b (the x^b coefficients cancel and G(0) = b ≠ 0), and simple zeros. Then the passage to
   E x^{O} = x∏((1 − p_i) + p_i x) as a polynomial identity over ℂ. The checks verified it by hand for all b, g, but
   numerically only to b = 120 (CHECK.md) and by exact Sturm sequences to b = 11 (CHECK-B).
3. **Corollary A's arithmetic.** The margin is 1 % at the least admissible base (bound 0.0289 against 0.0292). The
   parameters are of size 10⁵–10⁷ inside exponents (b^ρ, 2^{−q}, b^{3−ρ}). Lean's crude intermediate bounds may
   lose the 1 %. The program's practice (F12B, LEANC X5) is an exact ledger and the numeral only in one module.

## 5. Decisions for the designer (a stronger model), and whether the text fixes them

| # | decision | fixed by the written proof? |
|---|---|---|
| 1 | probability as `Finset` averages over I_b (and over `Fin g → Fin b` for the model), or Mathlib measures/PMF; how Φ is defined | no |
| 2 | Esseen: prove it (S2) or carry it as a named hypothesis (S1); Feller's route with mean zero plus centring (as written) or a general form without mean zero (Petrov, constant to be checked) | no (it is cited only) |
| 3 | the model's law: Stirling surjection count (Lemma 1 as written) or the direct recurrence on g-tuples (no Stirling numbers there) | the mathematics yes, the representation no |
| 4 | real-rootedness: Rolle with a limit at −∞ (as written), or Rolle on the finite intervals plus degree counting (the last zero is real because the quotient is linear, then its sign); whether to state a Bernoulli law at all, or only the factorised generating function that Lemmas 4 and 5 use | the mathematics yes (one route) |
| 5 | Lemma 3(b): real derivative or a discrete difference | written uses the derivative; the discrete form suffices |
| 6 | Lemma 7: S(r,k), B_n local definitions and the bound B_{i+1} ≤ (i+1)^{i+1} | yes |
| 7 | Lemma 8: the Taylor remainder for e^{iy} beyond Mathlib's ‖x‖ ≤ 1 | yes (statement), no (route) |
| 8 | Theorem B: via [B] (as written) or directly by moments | no |
| 9 | constants: keep 180 and 2.42, or state looser ones; an exact ledger script before legs | constants yes; ledger no |
| 10 | the interface with `Edge` (path package; `Niceness.I`, `distinctLetters`, `Conj6.LL` pins) | yes (the lemma names are listed and checked twice) |

## Not read

`PROOF-v1.md`, `SKETCH.md`, `check.py` and its output, the check scripts; `E/PROOF.md` and the `Edge` proofs
(statements only, via grep); `F12B/BLUEPRINT-F12B.md`, `F6A/*`, `F5/*` (for this question), `LEANC/weyl-top`,
`digitsum-crude`, `PUSH24/T/digitsum-low`, `PUSH24/V/knice` (not needed here: none contains probability or
smoothing). No Mathlib source was available, so every lemma name in §2 that is not marked used-at-pin is from
memory and must be checked on eventeo before a design is written.
