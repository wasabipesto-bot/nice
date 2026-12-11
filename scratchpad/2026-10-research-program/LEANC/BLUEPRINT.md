# LEANC blueprint: Theorems B and C in Lean (`DigitSumCore`, `DigitSumCrude`, `DigitSumExact`)

Written 2026-12-11 16:00–17:15 UTC by the blueprint runner. The mathematics is `DAN12/C10U/PROOF.md` (cited as
"PROOF §x"); Theorem A is package `WeylTop` (taken as given). Checks behind this file: `LEANC/blueprint_check.py`
(output `blueprint_check_out.txt`, cited as [bc §n]) and the scratch Lake package `~/research/leanc/scratch/` on
eventeo (what was compiled there: `LEANC/BLUEPRINT-NOTES.md`). Lean 4 v4.36.0, Mathlib v4.36.0 (rev fc4f59e5).
Every Mathlib name printed in `code font` below was checked with `#check` in that Mathlib unless marked (to
prove). Difficulty marks: ★ routine, ★★ needs care, ★★★ long or risky.

## 0. Verdict

**The generic-core architecture stands, in a sharper form than proposed.** The core does not take "the standing
inequalities of Lemma 7.4" as hypotheses; it proves one *raw* comparison theorem (`core_main`) whose hypotheses
are a dozen structural inequalities between natural numbers (the structure `CoreHyp`, §2.9) and whose conclusion
is an explicit error made of natural powers. Everything numerical is outside the core:

- which parameters (m₀, K₁, K₂, D, the dyadic levels) are chosen, and the simplification of the raw error to
  `2·b^(−1.2A−3/2)` (exact, real exponents) or to `b^(−(A+2))` (crude, natural exponents);
- what is known about the law U_N of a sum of uniform digits. The core needs only two numbers `Lo ≤ U_N ≤ Hi`
  on the integer interval `[s − 2D(b−1), s]` (`core_B`). The exact package supplies them from Lemma 8.1 (a real
  local limit theorem with integrals); the crude package from an elementary argument with finite sums only.

Three parts of the written proof are **not** generic and are done per package: (1) the summation of the dyadic
shells in Proposition 7.5 (ratio 2 and cube roots as written; ratio 4 and square roots in the crude package, so
that every quantity is a natural number); (2) §8, §9.3, §9.4 (the local limit input); (3) Lemma 7.4 and §10.2
(the choice of parameters and the range conditions). Parts made *constant-free* in the core although the written
proof has constants there: ρ and (τ) (one elementary lemma gives ρ = 24/25 for every b ≥ 10, enough for both
packages, see D2), the arc lemma (constant 2), the envelope sum (≤ ln b + 4).

The crude Theorem C (§5) has the window |s − w(b−1)/2| ≤ b√w/10, the threshold b ≥ 2^max(2g(2⌈log₂g⌉+3), 2a+c+4),
and the error 4·10⁵·D/√w with D = 2g(⌊log₂b⌋+2)(a′+A+5). Its window is a fixed fraction (0.35) of a standard
deviation, not C ≤ 0.33√(ln w): that is the price of having no integral in the crude package. If the wide window
is wanted in the crude package too, plug Lemma 8.1 of the exact package into `core_B` (open choice O1, §8).

## 1. Architecture

### 1.1 Packages and libraries

| Lake package (directory) | Lean libraries | requires |
|---|---|---|
| `weyl-top` | `WeylTop` (exists) | mathlib |
| `digitsum-crude` | `DigitSumCore` (generic), `DigitSumCrude` | mathlib, `WeylTop` (path `../weyl-top`) |
| `digitsum-exact` | `DigitSumExact` | mathlib, `WeylTop`, `digitsum-crude` (path; uses only `DigitSumCore`) |

`DigitSumCore` uses from `WeylTop` only `WeylTop.distInt`, `WeylTop.ee`, `WeylTop.weyl`, `WeylTop.InvTop` and the
basic lemmas of `WeylTop/Basic.lean`. **Theorem A enters the core as a hypothesis** `hA : InvTop d a e c f` (the
Prop defined in `WeylTop/Main.lean`), for abstract exponents `(a, e, c, f)`. So the core is `sorry`-free
independently of the state of package A, and it never looks at the recursion `expo`. Only the two final modules
(`DigitSumCrude/Main`, `DigitSumExact/TheoremB`) apply `WeylTop.invTop d hd` and `WeylTop.expo_props`.
Namespace for everything below: `DigitSum`.

### 1.2 Modules, contents, sizes (lines of Lean, estimated)

**`DigitSumCore`** (≈ 3,900 lines)

| module | contents (PROOF §) | lines | imports |
|---|---|---|---|
| `Basic` | digits, `dsum`, bridge to `Nat.digits`; `avg`, `prob`; `pval`, `sP`, `sEdge`, `sMid`, `nu`, `RP`, `Zc`, `PolyData`, `InArc`, `QT`, `VT`, `pT`, `sT` (§0.1; `CoreHyp`, `Ebig` are in `Compare`) | 180 | WeylTop.Basic |
| `Dist` | `distInt`: triangle, multiples, rationals, `‖x‖ = abs (x − n)` if `abs (x − n) ≤ 1/2` (§0.1, A6, A10) | 160 | Basic |
| `Fourier` | orthogonality on ℤ/n; digit-product transform and inversion (Lemma 2.1); extraction of a coefficient (D1) | 220 | Basic |
| `Phi` | φ₁: periodicity, `≤ 1`, `≤ 1/(2b‖t‖)`, Lipschitz (3.3), Dirichlet kernel (3.4), telescoping (3.5), near bound and ρ = 24/25 (D2) | 320 | Dist, Fourier |
| `Envelope` | γ, the one-digit envelope, cells (2.2), `Σ_a ≤ ln b + 4` (3.1) | 260 | Phi |
| `Arc` | separation of rationals, the arc-mass lemma with constant 2 (4.1, D3) | 320 | Fourier |
| `Transfer` | Lemma 5.1 from `InvTop` | 200 | Basic, Dist, WeylTop.Main |
| `Smooth` | `BSmooth`, `xJ`, Lemma 6.1 (a)–(d), `StabIndex`, the crude stabilisation index (D5) | 380 | Dist |
| `Uniform` | `U`: recursion, support, mass, convolution, characteristic function | 280 | Fourier, Phi |
| `Model` | χ, χ_J, the two expansions (7.2), the model's coefficients, inversion on ℤ/N₁ (7.1, 7.3, D1) | 420 | Uniform, Phi |
| `Compare` | the raw Proposition 7.5 (`compare`), shells (D4) | 520 | Envelope, Arc, Transfer, Smooth, Model |
| `Residue` | Lemma 9.1, the zero case (7.1) | 170 | Basic |
| `Generic` | `core_main`, `core_B`, `core_rel` (generic Theorem B) | 220 | Compare, Residue, Uniform |
| `PolySize` | Lemma 10.1 (D7), digit length, the reduction of Theorem C to `PolyData` with κ₀ = 1 (§10.1) | 260 | Basic |

**`DigitSumCrude`** (≈ 1,400 lines)

| module | contents | lines | imports |
|---|---|---|---|
| `Unimodal` | U_N symmetric and unimodal; total variation | 140 | Core.Uniform |
| `Moments` | second moment, fourth-moment bound, Chebyshev, the lower bound `U_N ≥ 1/(48bR)` (D6) | 220 | Unimodal |
| `MaxLip` | `U_N ≤ 13/(bR)` by Fourier on ℤ/bR; Lipschitz bound (D6) | 260 | Unimodal, Core.Phi |
| `Flat` | the flatness pair (Lo, Hi) for `core_B` | 160 | Moments, MaxLip |
| `Params` | the crude parameters, `CoreHyp` for them, `E_small + E_big ≤ b^(−(A+2))` (§5.3) | 330 | Core.Generic |
| `Main` | `crude_C` (and `crude_C_tendsto`, last) | 300 | Flat, Params, Core.PolySize, WeylTop |
| `Check` | `#print axioms` | 10 | Main |

**`DigitSumExact`** (≈ 3,650 lines)

| module | contents (PROOF §) | lines | imports |
|---|---|---|---|
| `Defs` | `lam`, `x0`, `B0`, `params`, `epsU`, `cen`, `sig2`, `uB`, `nuP`, `nuM`, `epsB`, `height` (§0.1, §0.3) | 150 | Core.Basic, WeylTop.Expo |
| `Threshold` | Lemma 7.4 (a), (b); `x0_spec`, `B0_le_iff` | 220 | Defs |
| `Lambda` | `1 ≤ lam b ≤ log₂ b`, prime powers, `StabIndex b K ⌈lam b·K⌉₊` (6.1 (b)) | 150 | Defs, Core.Smooth |
| `Params` | Lemma 7.4 (c) items 1–8 ⇒ `CoreHyp` for the written parameters | 380 | Threshold, Lambda, Core.Generic |
| `Eadd` | `E_small + E_big ≤ 2·b^(−1.2A−3/2)` (the end of Prop. 7.5) | 260 | Params |
| `LLT.Kernel` | 𝒟, `U_N = ∫ 𝒟^N cos`, the two bounds for log 𝒟 (8.1 (a), (b), D8) | 300 | Core.Uniform |
| `LLT.Integrals` | T₁, T₂, T₃, the Gaussian integrals (8.1 (c)–(e), A5) | 300 | LLT.Kernel |
| `LLT.Main` | Lemma 8.1 (`U_gaussian`), `ε_U*(N) ≤ 0.21/N` | 250 | LLT.Integrals |
| `Edge` | Lemma 8.2 as a flatness pair; §9.3 (`epsB ≤ 25λ + 0.43w^(−1/3)`) | 300 | LLT.Main, Defs |
| `TheoremB` | Theorem B (i), (ii), (iii) (§9.2, §9.4) | 300 | Eadd, Edge |
| `Range` | §10.2 (W_low ≤ w and λ ≤ 10⁻³ when w ≥ b) | 320 | Params |
| `TheoremC` | Theorem C, both index sets, the Remark on large a′, the limit (§10.1, §10.3) | 300 | TheoremB, Range, Core.PolySize |
| `Numbers` | §11: thresholds, tables, the d = 3 corollaries | 420 | TheoremC |
| `Check` | `#print axioms` | 10 | Numbers |

### 1.3 Dependency graph and what runs in parallel

```
WeylTop.Basic ─ Core.Basic ─┬─ Dist ──┬─ Smooth ───────────────┐
                            ├─ Fourier ┼─ Phi ─ Envelope ───────┤
                            │          ├─ Arc ─ Transfer ───────┼─ Compare ─ Generic ─┬─ Crude.Params ─ Crude.Main
                            │          └─ Uniform ─ Model ──────┘                     └─ Exact.Params ─ Eadd ─ TheoremB ─ TheoremC ─ Numbers
                            ├─ Residue ────────────────────────────────────────┘ (into Generic)
                            └─ PolySize ────────────────────────────────────────── (into Crude.Main, Exact.TheoremC)
Core.Uniform ─ Crude.Unimodal ─┬─ Moments ─┬─ Flat ─ Crude.Main
                               └─ MaxLip ──┘
Core.Uniform ─ Exact.LLT.Kernel ─ LLT.Integrals ─ LLT.Main ─ Edge ─ TheoremB
Exact.Defs ─ Threshold, Lambda ─ Exact.Params ;  Exact.Params ─ Range ─ TheoremC
```

After the skeleton (C0) every module compiles against the *statements* of the modules it imports, so any two
modules can be proved at the same time. Natural pairs for two formalisers: {Compare} ∥ {Arc, Envelope, Phi};
{Model, Fourier} ∥ {Smooth, Transfer}; {Crude uniform modules} ∥ {Crude.Params}; and the whole `LLT` chain runs
beside everything else from C0 on (it needs only the statement `U_char` of `Core.Uniform`).

## 2. Representations, decided once

All of this section was compiled in the scratch package (`Scratch/Defs.lean`: 12 statements with `sorry`,
no error; `Scratch/Try1.lean`: six small lemmas proved; `Scratch/Defs2.lean`: `xJ` and the definitions `gam`,
`env`, `chi`, `Fhat`, `FhatJ`, `chiJ`, `Delta`, `Dker` of §3, with `tau_ineq` (D2.3) and `(24/25)^17 ≤ 1/2`
proved). Do not change these without a note in the package's
`NOTES.md`; the audit compares the final statements with this section.

**2.1 e(x) and ‖x‖: package A's.** `WeylTop.ee (x : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * (x : ℂ))`,
`WeylTop.distInt (x : ℝ) : ℝ := |x - round x|`. Available in `WeylTop/Basic.lean`: `distInt_nonneg`,
`distInt_le_half`, `distInt_le (x) (z : ℤ) : distInt x ≤ |x - z|`, `distInt_add_int`, `distInt_intCast`,
`norm_ee`, `ee_add`, `ee_intCast`, `ee_mul_conj`, `four_distInt_le_norm_ee_sub_one : 4 * distInt x ≤ ‖ee x - 1‖`.
Mathlib behind them: `round_le`, `abs_sub_round`, `abs_sub_round_eq_min`, `Complex.norm_exp_I_mul_ofReal_sub_one`,
`Real.mul_le_sin`. Why: one definition of each in the whole program; `Circle`/`AddCircle` would cost coercions
everywhere and buy nothing.

**2.2 Digits and digit sums, with padding.**

```lean
def digit (b i N : ℕ) : ℕ := N / b ^ i % b                       -- digit_i(N)
def dsum (b w N : ℕ) : ℕ := ∑ i ∈ range w, digit b i N           -- the w lowest digits, zeros included
theorem dsum_eq_digits_sum (hb : 2 ≤ b) (h : N < b ^ w) : dsum b w N = (Nat.digits b N).sum
```

Proofs work with `digit`/`dsum` (sums over `range w`, no lists); **final theorems are stated with
`(Nat.digits b N).sum` and `(Nat.digits b N).length`** so that the audit reads Mathlib's own notions. The bridge
is proved (scratch) by induction on `w` from `dsum_succ : dsum b (w+1) N = N % b + dsum b w (N / b)` and
`Nat.digits_def'`. "N has w digits" is `w = (Nat.digits b N).length`; use `Nat.digits_length_le_iff : (digits b
n).length ≤ k ↔ n < b ^ k` and `Nat.lt_digits_length_iff : k < (digits b n).length ↔ b ^ k ≤ n` (both need `1 <
b`). The bijection N ↔ digit strings is `finFunctionFinEquiv : (Fin n → Fin m) ≃ Fin (m ^ n)` with
`finFunctionFinEquiv_symm_apply_val : ((finFunctionFinEquiv.symm a) i : ℕ) = a / m ^ i % m`; with
`Fintype.prod_sum` it gives the product formula in seven lines (scratch, `sum_digitProd`).

**2.3 The frequency h and its fractional digits.** h is a natural number in `range (b ^ w)`, α is the real
`(h : ℝ) / (b : ℝ) ^ w`, never a rational. The fractional digit that governs position i of N is
`digit b (w - 1 - i) h` (the written a_{i+1}(h)); there is no separate definition of a_j. Lemma 2.2 becomes
`cell` (§3.5): `b^i·α − z ∈ [δ/b, (δ+1)/b)` for the integer `z = h / b^(w−i)` and `δ = digit b (w−1−i) h`.
Positions of N are always indexed from the low end; the envelope of a product is a product over `i ∈ range w`
of a function of `digit b (w-1-i) h`, and the arc lemma is stated for weights indexed by the digit index of h.

**2.4 Finite averages and probabilities: finite sums over `range M`, no measure theory.**

```lean
noncomputable def avg (M : ℕ) (F : ℕ → ℝ) : ℝ := (∑ t ∈ range M, F t) / M
noncomputable def prob (M : ℕ) (p : ℕ → Prop) [DecidablePred p] : ℝ := ((range M).filter p).card / M
```

The interval is I = {m₁ + t : t < M} with `m₁ : ℤ`; all averages are over `t ∈ range M`. Complex averages
(χ, Z) are written out as `(M : ℂ)⁻¹ * ∑ t ∈ range M, …`. There is no law ω_s in Lean: (7.1) is stated with
`avg M (fun t => if P(m₁+t) ≡ s then U … (s − sEdge t) else 0)`, which is ν_I(s)·Σ_v ω_s(v)U(s − v).

**2.5 U_N: by counting, used through its recursion and its characteristic function.**

```lean
noncomputable def U (b N : ℕ) (x : ℤ) : ℝ :=
  ((univ.filter fun f : Fin N → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card : ℝ) / (b : ℝ) ^ N
```

This is literally "the probability that N independent uniform digits sum to x" (the audit wants that). `x : ℤ`
because the proof subtracts (`s − v`, `x − a`). Work with: `U_succ : U b (N+1) x = (b:ℝ)⁻¹ * ∑ a ∈ range b, U b N
(x - a)` (proved in scratch with `Fin.consEquiv`, `Fintype.sum_prod_type`, `Fin.sum_univ_succ`) and the
"change of variables" `sum_U_mul` (§3.9), never with the definition. c_N and σ_N² appear only in the exact
package: `cen b N := N * (b - 1) / 2`, `sig2 b N := N * (b^2 - 1) / 12` (reals).

**2.6 The polynomial and its values.** `P : ℤ[X]` (`Polynomial ℤ`), `P.natDegree = d`, `0 < P.leadingCoeff`,
value `P.eval (m₁ + (t : ℤ)) : ℤ`. Digits are taken of `pval P m₁ t := (P.eval (m₁ + t)).toNat`; the hypothesis
`0 ≤ P.eval (m₁+t) < b^w` makes `toNat` harmless (`Int.toNat_of_nonneg`). The shifted polynomial for Theorem A is
`Polynomial.taylor m₁ P` (`Polynomial.taylor_eval : eval s (taylor r f) = eval (s + r) f`, `natDegree_taylor`,
`leadingCoeff_taylor`), its real coefficients feed `WeylTop.weyl` through `Polynomial.eval_eq_sum_range`.
Residues: `P.eval n ≡ s [ZMOD ((b:ℤ) - 1)]` (`Int.ModEq`); `Polynomial.sub_dvd_eval_sub : a - b ∣ eval a p - eval b
p` gives that the class of P(n) depends on n mod b − 1.

```lean
noncomputable def pval (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ := (P.eval (m₁ + t)).toNat
noncomputable def sP (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ := dsum b w (pval P m₁ t)
noncomputable def sEdge (b w D : ℕ) (P : ℤ[X]) (m₁ : ℤ) (t : ℕ) : ℕ :=
  ∑ i ∈ range D, digit b i (pval P m₁ t) + ∑ i ∈ Ico (w - D) w, digit b i (pval P m₁ t)
noncomputable def nu (b : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) (s : ℤ) : ℝ :=
  prob M fun t => P.eval (m₁ + t) ≡ s [ZMOD ((b : ℤ) - 1)]                      -- ν_I(s)
noncomputable def RP (b : ℕ) (P : ℤ[X]) (s : ℤ) : ℕ :=
  ((range (b - 1)).filter fun x : ℕ => P.eval (x : ℤ) ≡ s [ZMOD ((b : ℤ) - 1)]).card   -- R_P(s)
structure PolyData (b w d a' κ₀ : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M : ℕ) : Prop where
  deg : P.natDegree = d
  lead_pos : 0 < P.leadingCoeff
  lead_le : P.leadingCoeff ≤ (b : ℤ) ^ a'
  range : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w
  size : (b : ℤ) ^ w ≤ 2 * P.leadingCoeff * (M : ℤ) ^ d * (b : ℤ) ^ κ₀            -- (S), no subtraction
```

(S) is written multiplicatively so that κ₀ > w needs no case. `size` with d ≥ 1 forces M ≥ 1.

**2.7 The local factor, Z, arcs, smoothness.**

```lean
noncomputable def phi (b : ℕ) (t : ℝ) : ℂ := (b : ℂ)⁻¹ * ∑ a ∈ range b, ee (-(a : ℝ) * t)     -- φ₁
noncomputable def Zc (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M h : ℕ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M, ee ((h : ℝ) * (pval P m₁ t : ℝ) / (b : ℝ) ^ w)                   -- Z(h)
def InArc (b w Q V h : ℕ) : Prop :=
  ∃ r : ℚ, r.den ≤ Q ∧ |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (V : ℝ) / (b : ℝ) ^ w
def BSmooth (b : ℕ) (q : ℚ) : Prop := ∃ i : ℕ, q.den ∣ b ^ i
def StabIndex (b K Λ : ℕ) : Prop := ∀ δ : ℕ, δ ≤ b ^ K → (∃ i, δ ∣ b ^ i) → δ ∣ b ^ Λ
noncomputable def xJ (b J : ℕ) : ℚ := (J : ℚ) / ((b : ℚ) - 1)                                 -- x_J
```

μ(y) is `phi b (-y)`; μ_J = `phi b (xJ b J - θ)`. Rationals r are Mathlib's `ℚ` (`Rat.den`, `Rat.sub_den_dvd`,
`Rat.den_dvd`, `Rat.reduced`); Q and V are **natural numbers** (in the proof T only takes the values
T₀·2^j or T₀·4^j, natural numbers, so Q_T = 2^a b^a′ T^e and V_T = 2^(c+1) b^κ₀ T^f are natural numbers).
`InArc` uses |α − r|, not ‖α − r‖: Lemma 5.1 gives the absolute value, and the arc lemma is simpler with it
(D3). "b-smooth" is "den divides a power of b": equivalent to the written definition (every prime of den divides
b) and never appears in a final statement. λ_b appears only in the exact package (§2.10); the core asks for
*any* stabilisation index `Λ` (`StabIndex b K₁ Λ`, Lemma 6.1 (b) abstracted).

**2.8 Levels.**

```lean
def QT (b a e a' T : ℕ) : ℕ := 2 ^ a * b ^ a' * T ^ e
def VT (b c f κ₀ T : ℕ) : ℕ := 2 ^ (c + 1) * b ^ κ₀ * T ^ f
def pT (b a e a' T : ℕ) : ℕ := Nat.clog b (2 * QT b a e a' T ^ 2)        -- ⌈log_b(2Q_T²)⌉
def sT (b c f κ₀ T : ℕ) : ℕ := Nat.clog b (2 * VT b c f κ₀ T + 1)       -- ⌈log_b(2V_T + 1)⌉
```

`Nat.clog` with `Nat.le_pow_clog : 1 < b → x ≤ b ^ clog b x`, `Nat.pow_pred_clog_lt_self : 1 < x → b ^ (clog b
x).pred < x`, `Nat.clog_le_iff_le_pow : clog b x ≤ y ↔ x ≤ b ^ y`.

**2.9 The generic hypotheses and the generic error.**

```lean
structure CoreHyp (b w D a e c f a' κ₀ K₁ K₂ Lam T₀ : ℕ) (G : ℝ) (T : ℕ → ℕ) (Esmall : ℝ) : Prop where
  hb : 10 ≤ b
  hw : 2 * D ≤ w
  hG : Real.log b + 4 ≤ G
  hT0 : 1 ≤ T₀
  hQ : QT b a e a' T₀ ≤ b ^ K₁                       -- 7.4 (c) 1
  hV : VT b c f κ₀ T₀ ≤ b ^ K₂                       -- 7.4 (c) 1
  hD : K₁ + K₂ + 2 ≤ D                               -- 7.4 (c) 5
  hLam : StabIndex b K₁ Lam                          -- 6.1 (b)
  hLamD : Lam ≤ D                                    -- 7.4 (c) 5
  hp : pT b a e a' T₀ ≤ D                            -- 7.4 (c) 4
  hs : sT b c f κ₀ T₀ ≤ D                            -- 7.4 (c) 4
  hTmono : StrictMono T                              -- the levels T_j
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    2 * (b : ℝ) * G ^ (pT b a e a' (T (j + 1)) + sT b c f κ₀ (T (j + 1))) / (T j : ℝ) ≤ Esmall
noncomputable def Ebig (b w D a e c f a' κ₀ K₁ K₂ T₀ : ℕ) (G : ℝ) : ℝ :=
  2 * G ^ (pT b a e a' T₀ + sT b c f κ₀ T₀) *
    (2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
      + (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) + (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D))
```

There is no hypothesis on (a, e, c, f), on g, on (K), on L: they are needed only to *establish* `CoreHyp` in the
two packages. `hsmall` is a family of finite sums (no infinite series, D4).

**2.10 The parameters of §0.3 and the threshold (exact package).** Real powers are `Real.rpow` (`(b:ℝ) ^ (-1.2 * A
- 3/2)`, `(w:ℝ) ^ (-(1/3 : ℝ))`); decimal literals are Lean's (`1.2`, `0.43`: `norm_num` reads them as rationals).
Natural powers are used wherever the exponent is a natural number, and the two are connected only by
`Real.rpow_natCast`, `Real.rpow_add`, `Real.rpow_le_rpow_left_iff`, `Real.rpow_le_rpow_of_exponent_le`,
`Real.rpow_def_of_pos`, `Real.exp_log`, `Real.log_pow`, `Real.log_rpow`. L = log₂ b is `Real.logb 2 b`; ⌈·⌉ of a
non-negative real is `⌈·⌉₊` (`Nat.ceil`, `Nat.ceil_le`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.ceil_eq_iff`).

```lean
noncomputable def lam (b : ℕ) : ℝ :=                                             -- λ_b
  if h : 1 < b then b.primeFactors.sup' (Nat.nonempty_primeFactors.mpr h)
    fun p => Real.log b / (b.factorization p * Real.log p) else 1
noncomputable def x0 (g : ℝ) : ℝ := sInf {x : ℝ | 3 * g - 4 < x ∧ 0 ≤ x - 3 * g * Real.log (x + 4)}
theorem x0_spec (g : ℝ) (hg : 10 ≤ g) : 3 * g - 4 < x0 g ∧ x0 g - 3 * g * Real.log (x0 g + 4) = 0 ∧
    ∀ y : ℝ, 3 * g - 4 < y → y - 3 * g * Real.log (y + 4) = 0 → y = x0 g
def gE (d : ℕ) : ℕ := 2 * expE d + expF d                                         -- g_d
noncomputable def B0 (d : ℕ) : ℝ :=
  max (Real.exp (x0 (gE d))) (max ((2 : ℝ) ^ (2 * expA d + expC d + 4)) (Real.exp 40))
structure Params where (m₀ K₁ K₂ D Wlow : ℕ) (τ₁ Y cρ : ℝ)
noncomputable def params (d b a' κ₀ : ℕ) (A : ℝ) : Params :=
  let g := gE d
  let m₀ := ⌈1.8 * A + (2 * a' + κ₀ : ℝ) / (2 * g)⌉₊ + 4
  let K₁ := expE d * m₀ + a' + 1
  let K₂ := expF d * m₀ + κ₀ + 1
  let τ₁ : ℝ := (2 * a' + κ₀ + 2 : ℝ) / (3 * g)
  let Y : ℝ := m₀ / 3 + 1.2 * A + 2 + τ₁
  let cρ : ℝ := 17 * Y
  let D := ⌈lam b * K₁⌉₊ + K₂ + a' + ⌈2.2 * A + (m₀ : ℝ) / 3⌉₊ + 4
  { m₀ := m₀, K₁ := K₁, K₂ := K₂, D := D, τ₁ := τ₁, Y := Y, cρ := cρ,
    Wlow := 2 * D + (K₁ + 2) * ⌈cρ * Real.logb 2 b⌉₊ }
noncomputable def epsU (N : ℕ) : ℝ :=                                             -- ε_U*(N)
  0.2001 / N + (1 + 0.7237 * Real.sqrt N) * Real.exp (-0.4111 * N)
    + 0.7237 * Real.sqrt N * 2 ^ (1 - (N : ℤ)) / (N - 1)
noncomputable def cen (b N : ℕ) : ℝ := N * ((b : ℝ) - 1) / 2
noncomputable def sig2 (b N : ℕ) : ℝ := N * ((b : ℝ) ^ 2 - 1) / 12
noncomputable def uB (b w D : ℕ) (s : ℤ) : ℝ := (s - cen b w) ^ 2 / (2 * sig2 b (w - 2 * D))
noncomputable def nuP (b w D : ℕ) (s : ℤ) : ℝ := |s - cen b w| * (D * ((b : ℝ) - 1)) / sig2 b (w - 2 * D)
noncomputable def nuM (b w D : ℕ) (s : ℤ) : ℝ :=
  (2 * |s - cen b w| * (D * ((b : ℝ) - 1)) + (D * ((b : ℝ) - 1)) ^ 2) / (2 * sig2 b (w - 2 * D))
noncomputable def epsB (b w D : ℕ) (s : ℤ) : ℝ :=                                 -- ε(b, w, s)
  (Real.exp (nuP b w D s) - Real.exp (-nuM b w D s) + 2 * epsU (w - 2 * D) * Real.exp (uB b w D s))
    / (Real.exp (-nuM b w D s) - epsU (w - 2 * D) * Real.exp (uB b w D s))
noncomputable def height (P : ℤ[X]) : ℕ := max 1 ((range P.natDegree).sup fun i => (P.coeff i).natAbs)
```

**Deviations in form from §0.3–§0.4, each with its lemma** (the statements are otherwise word for word):
(F1) `x0` is defined as an infimum; `x0_spec` says it is *the unique zero on (3g − 4, ∞)*, which is the written
definition. (F2) The hypothesis "b ≥ B₀(d)" is literally `B0 d ≤ (b : ℝ)`; the usable form is
`B0_le_iff : B0 d ≤ b ↔ (3g − 4 < log b ∧ 3g·log(log b + 4) ≤ log b) ∧ 2^(2a+c+4) ≤ b ∧ 40 ≤ log b` (for `2 ≤ d`,
`2 ≤ b`). (F3) "κ₀ ∈ {1, …, g}" is `1 ≤ κ₀ ∧ κ₀ ≤ gE d`. (F4) I is `{m₁ + t : t < M}`; Pr and E are `prob`, `avg`.
(F5) H is `height P`; the theorem is also proved for any `H` with `1 ≤ H` and `∀ i < d, |P.coeff i| ≤ H`
(`theoremC'`), and `theoremC` is its instance. (F6) "{0,…,m−1} or {1,…,m}" is `Ico m₁ (m₁ + m)` with `m₁ ≤ 1`.
(F7) "= R_P(s)(1 + η), |η| ≤ (b−1)/m" and "= …(1 + ϑ)" are existential statements `∃ η, …`, `∃ ϑ, …`.
(F8) The limit sentence of Theorem C is `theoremC_tendsto` (§3.16): for fixed d, b, P, a′ and every ε > 0 there
is m₀ such that for all m ≥ m₀ (and both index sets) case (α) holds and the three error terms and (b−1)/m are
≤ ε for every admissible C.

## 3. Every lemma, module by module

Conventions: implicit binders are omitted; `α` abbreviates `(h : ℝ) / (b : ℝ) ^ w`; `N'` abbreviates `w - 2 * D`
(the written M′ = N); "(scratch)" = proved in `Scratch/Try1.lean`. A statement may be adjusted in form by the
formaliser (binders, casts) but not in content; record the final form in `NOTES.md`.

### 3.1 `Core/Basic` (§0.1, Lemma 7.1)

| name | statement | needs | |
|---|---|---|---|
| `digit_lt` | `0 < b → digit b i N < b` | `Nat.mod_lt` | ★ |
| `digit_succ` | `digit b (i+1) N = digit b i (N / b)` (scratch) | `Nat.div_div_eq_div_mul`, `pow_succ'` | ★ |
| `dsum_succ`, `dsum_eq_digits_sum` | §2.2 (scratch) | `Finset.sum_range_succ'`, `Nat.digits_def'`, `Nat.div_lt_of_lt_mul` | ★ |
| `sum_digit_mul_pow` | `N < b^w → ∑ i ∈ range w, digit b i N * b^i = N` | induction, `Nat.div_add_mod` | ★ |
| `dsum_le` | `dsum b w N ≤ w * (b - 1)` | `Finset.sum_le_card_nsmul` | ★ |
| `dsum_modEq` | `2 ≤ b → N < b^w → (dsum b w N : ℤ) ≡ N [ZMOD ((b:ℤ) - 1)]` (Lemma 7.1) | `sum_digit_mul_pow`, `Int.ModEq.pow`, or `Nat.modEq_digits_sum` | ★ |
| `sP_eq` | `2*D ≤ w → sP b w P m₁ t = sEdge b w D P m₁ t + sMid b w D P m₁ t` (`sMid := ∑ i ∈ Ico D (w-D), …`) | `Finset.sum_range_add`, `Finset.sum_Ico_consecutive` | ★ |
| `sEdge_le` | `sEdge … ≤ 2 * D * (b - 1)` | `digit_lt` | ★ |
| `prob_eq_avg`, `avg_mono`, `prob_nonneg`, `prob_le_one`, `avg_const` | elementary | `Finset.card_filter`, `Finset.sum_le_sum` | ★ |

### 3.2 `Core/Dist` (§0.1, A6, A10)

| name | statement | needs | |
|---|---|---|---|
| `distInt_neg`, `distInt_sub_int` | `distInt (-x) = distInt x`, `distInt (x - z) = distInt x` | `distInt_le` both ways (Mathlib has no `round_neg`) | ★ |
| `distInt_le_abs` | `distInt x ≤ abs x` | `distInt_le x 0` | ★ |
| `distInt_add_le` | `distInt (x + y) ≤ distInt x + distInt y` | `distInt_le` with `round x + round y` | ★ |
| `distInt_ge_sub` | `distInt x - abs y ≤ distInt (x + y)` | previous | ★ |
| `distInt_eq_abs` | `abs (x - (n:ℤ)) ≤ 1/2 → distInt x = abs (x - n)` | `distInt_le`; for m ≠ n, `abs (x - m) ≥ 1 - abs (x - n)` | ★★ |
| `distInt_rat_ge` | `0 < q → (∃ n : ℤ, x * q = n) → (¬ ∃ z : ℤ, x = z) → 1 / (q:ℝ) ≤ distInt x` | `Int.one_le_abs`, `Int.cast_abs` | ★★ |
| `norm_geom_ee_le` | `0 < distInt t → ‖∑ a ∈ range k, ee (-(a:ℝ) * t)‖ ≤ 1 / (2 * distInt t)` (A6) | `geom_sum_eq`, `four_distInt_le_norm_ee_sub_one`, `norm_ee` | ★★ |

### 3.3 `Core/Fourier` (Lemma 2.1, A2, D1)

| name | statement | needs | |
|---|---|---|---|
| `sum_ee_div` | `0 < n → ∑ k ∈ range n, ee ((k:ℝ) * (t:ℤ) / n) = if (n:ℤ) ∣ t then (n:ℂ) else 0` (scratch, as `sum_exp_div`) | `geom_sum_eq`, `Complex.exp_eq_one_iff`, `Complex.exp_int_mul_two_pi_mul_I`, `Complex.exp_nat_mul` | ★ |
| `sum_digitProd` | `∑ N ∈ range (b^w), ∏ i ∈ range w, f i (digit b i N) = ∏ i ∈ range w, ∑ a ∈ range b, f i a` for `f : ℕ → ℕ → R`, `CommSemiring R` (scratch) | `finFunctionFinEquiv`, `finFunctionFinEquiv_symm_apply_val`, `Fintype.prod_sum`, `Equiv.sum_comp`, `Finset.sum_range`, `Finset.prod_range` | ★ |
| `digitProd_transform` | `∑ N ∈ range (b^w), (∏ i ∈ range w, f i (digit b i N)) * ee (-(N:ℝ) * x) = ∏ i ∈ range w, ∑ a ∈ range b, f i a * ee (-(a:ℝ) * ((b:ℝ)^i * x))` (`f : ℕ → ℕ → ℂ`, `x : ℝ`) | `sum_digitProd`, `sum_digit_mul_pow`, `ee_add`, `Complex.exp_sum` | ★★ |
| `digitProd_inversion` | `2 ≤ b → N < b^w → ∏ i ∈ range w, f i (digit b i N) = ∑ h ∈ range (b^w), (∏ i ∈ range w, (b:ℂ)⁻¹ * ∑ a ∈ range b, f i a * ee (-(a:ℝ) * ((b:ℝ)^i * α))) * ee ((h:ℝ) * N / (b:ℝ)^w)` | transform at `x = α`, `Finset.sum_comm`, `sum_ee_div` | ★★ |
| `coeff_extract` | `0 < n → (∀ k < n, ‖∑ v ∈ range n, c v * ee ((k:ℝ) * v / n)‖ ≤ E) → s < n → ‖c s‖ ≤ E` (D1) | `sum_ee_div`, `norm_sum_le` | ★ |

### 3.4 `Core/Phi` (§3, D2)

| name | statement | needs | |
|---|---|---|---|
| `phi_add_int`, `phi_neg` | `phi b (t + (z:ℤ)) = phi b t`; `phi b (-t) = conj (phi b t)` | `ee_add`, `ee_intCast`, `Complex.exp_conj` | ★ |
| `norm_phi_le_one`, `phi_zero` | `0 < b → ‖phi b t‖ ≤ 1`, `phi b 0 = 1` | `norm_sum_le`, `norm_ee` | ★ |
| `norm_phi_le_inv` | `0 < b → 0 < distInt t → ‖phi b t‖ ≤ 1 / (2 * b * distInt t)` | `norm_geom_ee_le` | ★ |
| `norm_phi_sub_le` | `‖phi b x - phi b y‖ ≤ Real.pi * b * abs (x - y)` (Lemma 3.3) | `Real.norm_exp_I_mul_ofReal_sub_one_le`, `Finset.sum_range_id_mul_two` | ★★ |
| `prod_phi_pow` | `∏ i ∈ range k, phi b ((b:ℝ)^(D+i) * y) = phi (b^k) ((b:ℝ)^D * y)` (Lemma 3.4) | `digitProd_transform` with `f = 1` | ★★ |
| `norm_prod_sub_prod_le` | `(∀ i < n, ‖x i‖ ≤ 1) → (∀ i < n, ‖y i‖ ≤ 1) → ‖∏ i ∈ range n, x i - ∏ i ∈ range n, y i‖ ≤ ∑ i ∈ range n, ‖x i - y i‖` (Lemma 3.5; Mathlib has no such lemma) | `Finset.prod_range_succ`, `norm_mul` | ★ |
| `norm_phi_le_near` | `2 ≤ b → distInt t ≤ 1 / b → ‖phi b t‖ ≤ 1 - ((b:ℝ) - 1)^3 * distInt t ^ 2 / (2 * b)` (D2) | `four_distInt_le_norm_ee_sub_one`, `distInt_eq_abs`, parallelogram identity `‖1 + z‖^2 + ‖1 - z‖^2 = 4` for `‖z‖ = 1` | ★★★ |
| `norm_phi_le_rho` | `10 ≤ b → 1 / (3 * (b:ℝ)) ≤ distInt t → ‖phi b t‖ ≤ 24 / 25` (replaces Lemma 3.2) | the two previous bounds; `25(b−1)³ ≥ 18b³` by `b = 10 + k`, `positivity` | ★ |
| `tau_ineq` | `10 ≤ b → 1 / (3 * (b:ℝ)) ≤ 1 / (b + 1) - 1 / (b:ℝ)^3 - 1 / (2 * ((b:ℝ) - 1))` (replaces Lemma 6.2) | `field_simp`, then the polynomial inequality of D2.3 by `nlinarith`/`positivity` (`div_le_div_iff` does not exist under that name in this Mathlib) | ★ |

### 3.5 `Core/Envelope` (Lemmas 2.2, 3.1)

```lean
noncomputable def gam (m : ℕ) : ℝ := if m ≤ 1 then 1 else 1 / (2 * ((m : ℝ) - 1))
noncomputable def env (b : ℕ) (c : ℝ) (a : ℕ) : ℝ :=
  let j := (a + b - ⌊(b : ℝ) * Int.fract c⌋₊ % b) % b                 -- (a − a_c) mod b
  gam (min j (b - j))
```

| name | statement | needs | |
|---|---|---|---|
| `env_nonneg`, `env_le_one` | `0 ≤ env b c a ≤ 1` | | ★ |
| `cell` | `2 ≤ b → i < w → ∃ z : ℤ, (digit b (w-1-i) h : ℝ) / b ≤ (b:ℝ)^i * α - z ∧ (b:ℝ)^i * α - z < ((digit b (w-1-i) h : ℝ) + 1) / b` (Lemma 2.2, any `h : ℕ`) | `z = h / b^(w-i)`; `Nat.div_add_mod`, `Nat.mod_lt` | ★★ |
| `norm_phi_le_env` | `2 ≤ b → a < b → (a:ℝ)/b ≤ t - (z:ℤ) → t - z < ((a:ℝ)+1)/b → ‖phi b (t - c)‖ ≤ env b c a` (Lemma 3.1 (a)) | `norm_phi_le_inv`, `distInt_ge_sub`, `Int.fract`, `Nat.floor` | ★★★ |
| `sum_env_le` | `2 ≤ b → ∑ a ∈ range b, env b c a ≤ Real.log b + 4` (Lemma 3.1 (b), D9) | `Finset.sum_nbij'` (shift mod b), `harmonic_le_one_add_log`, `harmonic_eq_sum_Icc`, `Real.log_le_log` | ★★ |

### 3.6 `Core/Arc` (Lemma 4.1, D3)

| name | statement | needs | |
|---|---|---|---|
| `rat_sep` | `r.den ≤ Q → r'.den ≤ Q → r ≠ r' → 1 / (Q:ℝ)^2 ≤ abs ((r:ℝ) - r')` (A10) | `Rat.num_div_den`, `Rat.cast_def`, `Int.one_le_abs` | ★★ |
| `arc_close` | `2 ≤ b → 1 ≤ Q → 2*Q^2 ≤ b^p → 2*V+1 ≤ b^s → p + s ≤ w → h < b^w → h' < b^w → InArc b w Q V h → InArc b w Q V h' → h / b^(w-p) = h' / b^(w-p) → abs ((h:ℤ) - h') ≤ 2 * V` | `rat_sep` | ★★ |
| `arc_mass` | hypotheses of `arc_close` (not `h, h'`), `1 ≤ G`, `g : ℕ → ℕ → ℝ` with `0 ≤ g i a ≤ 1`, `∀ i, ∑ a ∈ range b, g i a ≤ G` ⟹ `∑ h ∈ (range (b^w)).filter (InArc b w Q V), (∏ i ∈ Ico (w-p) w, g i (digit b i h)) * ∏ i ∈ range s, g i (digit b i h) ≤ 2 * G^(p+s)` (Lemma 4.1 (a)) | `arc_close`, `sum_digitProd`, `Finset.sum_fiberwise_of_maps_to`, `Finset.card_le_two`, `Nat.div_add_mod` | ★★★ |
| `arc_mass_full` | same without `p + s ≤ w`: `∑ h ∈ filter, ∏ i ∈ range w, g i (digit b i h) ≤ 2 * G^(p+s)` (Lemma 4.1 (b)) | `arc_mass`, `Finset.prod_le_one₀`, `sum_digitProd`, `pow_le_pow_right₀` | ★ |

`g i a` is the weight of the value `a` of the digit of **h** with index `i` (low end). In `Compare` it is applied
with `g i a := env b c_i a` where `c_i` is the centre of position `w-1-i`.

### 3.7 `Core/Transfer` (Lemma 5.1) ★★

```lean
theorem transfer (hA : InvTop d a e c f) (hd : 1 ≤ d) (hb : 2 ≤ b) (PD : PolyData b w d a' κ₀ P m₁ M)
    (hT : 1 ≤ T) (hh : h < b ^ w) (hZ : 1 / (T : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    InArc b w (QT b a e a' T) (VT b c f κ₀ T) h
```

Route: `γ i := α * ((Polynomial.taylor m₁ P).coeff i : ℝ)`; `weyl d γ M = M * Zc …` by `Polynomial.taylor_eval`,
`Polynomial.eval_eq_sum_range`, `natDegree_taylor` (and `Int.toNat_of_nonneg` from `PD.range`); apply `hA γ M _ (1/T)`;
`r := (round (Q * ℓ * α) : ℚ) / (Q * ℓ)`, `r.den ∣ Q * ℓ` by `Rat.den_dvd` (after `Rat.divInt_eq_div`), `Nat.le_of_dvd`;
`|α − r| = distInt (Qℓα)/(Qℓ)`; `PD.size` gives `1/(ℓM^d) ≤ 2b^κ₀/b^w`.

### 3.8 `Core/Smooth` (Lemma 6.1, D5)

| name | statement | needs | |
|---|---|---|---|
| `xJ_fixed` | `2 ≤ b → ∃ z : ℤ, (b:ℚ)^i * xJ b J - xJ b J = z` | `sub_one_dvd_pow_sub_one` | ★ |
| `den_sub_xJ_dvd` | `2 ≤ b → (r - xJ b J).den ∣ r.den * (b - 1)` (6.1 (a)) | `Rat.sub_den_dvd`, `Rat.den_dvd` | ★ |
| `smooth_den_dvd` | `2 ≤ b → BSmooth b (r - xJ b J) → (r - xJ b J).den ∣ r.den` (6.1 (b), first half) | `Nat.Coprime.dvd_of_dvd_mul_right`, `Nat.Coprime.pow_right`, coprimality of `b − 1` and `b` (`Nat.coprime_self_sub_left` or directly) | ★★ |
| `smooth_stab` | `StabIndex b K Λ → r.den ≤ b^K → BSmooth b (r - xJ b J) → Λ ≤ i → ∃ z : ℤ, (b:ℚ)^i * (r - xJ b J) = z` | `smooth_den_dvd`, `Rat.mul_den_eq_num`, `Nat.pow_dvd_pow` | ★★ |
| `smooth_unique` | `2 ≤ b → J < b - 1 → J' < b - 1 → BSmooth b (r - xJ b J) → BSmooth b (r - xJ b J') → J = J'` (6.1 (d)) | `Rat.sub_den_dvd`, `Nat.Coprime.eq_one_of_dvd`, `Rat.den_eq_one_iff` | ★★ |
| `not_smooth_dist` | `2 ≤ b → ¬ BSmooth b (r - xJ b J) → 1 / ((r.den:ℝ) * ((b:ℝ) - 1)) ≤ distInt ((b:ℝ)^i * ((r - xJ b J : ℚ) : ℝ))` (6.1 (c), first half) | `distInt_rat_ge`, `den_sub_xJ_dvd`, `Rat.reduced` | ★★ |
| `dist_mul_step` | `2 ≤ b → τ ≤ 1 / ((b:ℝ) + 1) → distInt z < τ → distInt (b * z) < τ → distInt (b * z) = b * distInt z` | `distInt_eq_abs` | ★★ |
| `not_smooth_recur` | `2 ≤ b → r.den ≤ b^K → ¬ BSmooth b (r - xJ b J) → ∃ i, i₀ ≤ i ∧ i ≤ i₀ + K + 1 ∧ 1 / ((b:ℝ) + 1) ≤ distInt ((b:ℝ)^i * ((r - xJ b J : ℚ) : ℝ))` (6.1 (c), recurrence, τ = 1/(b+1)) | `dist_mul_step`, `not_smooth_dist`, `distInt_le_half` | ★★★ |
| `stabIndex_log` | `2 ≤ b → StabIndex b K (K * (Nat.log 2 b + 1))` (D5) | `Nat.lt_pow_succ_log_self`, `Nat.gcd_dvd_left`, `Nat.Coprime.eq_one_of_dvd` | ★★ |

### 3.9 `Core/Uniform` (§0.1, A3)

| name | statement | needs | |
|---|---|---|---|
| `U_nonneg`, `U_zero` | `0 ≤ U b N x`; `U b 0 x = if x = 0 then 1 else 0` | | ★ |
| `U_succ` | `0 < b → U b (N+1) x = (b:ℝ)⁻¹ * ∑ a ∈ range b, U b N (x - a)` (scratch) | `Fin.consEquiv`, `Fintype.sum_prod_type`, `Fin.sum_univ_succ`, `Finset.card_filter` | ★ |
| `U_support` | `U b N x ≠ 0 → 0 ≤ x ∧ x ≤ N * ((b:ℤ) - 1)` | definition | ★ |
| `sum_U_mul` | `0 < b → Finset.Icc 0 (N * ((b:ℤ) - 1)) ⊆ S → ∑ x ∈ S, U b N x * F x = ((b:ℝ)^N)⁻¹ * ∑ f : Fin N → Fin b, F (∑ i, ((f i : ℕ) : ℤ))` (`F : ℤ → ℝ`; also a `ℂ` version) | `Finset.sum_comm`, `Finset.sum_ite_eq` | ★★ |
| `sum_U` | `∑ x ∈ Icc 0 (N*((b:ℤ)-1)), U b N x = 1` | `sum_U_mul` | ★ |
| `U_char` | `0 < b → (phi b (-y))^N = ∑ x ∈ Icc 0 (N*((b:ℤ)-1)), (U b N x : ℂ) * ee (y * x)` | `sum_U_mul`, `Fintype.prod_sum`, `ee_add` | ★★ |
| `U_conv` | `0 < b → U b (N₁+N₂) x = ∑ v ∈ Icc 0 (N₁*((b:ℤ)-1)), U b N₁ v * U b N₂ (x - v)` | induction on `N₁` with `U_succ` (or `Fin.appendEquiv`) | ★★ |

### 3.10 `Core/Model` (Lemmas 7.2, 7.3, D1)

```lean
noncomputable def chi (b w) (P) (m₁) (M) (θ : ℝ) : ℂ := (M:ℂ)⁻¹ * ∑ t ∈ range M, ee (θ * sP b w P m₁ t)
noncomputable def Fhat (b w : ℕ) (θ : ℝ) (h : ℕ) : ℂ := ∏ i ∈ range w, phi b ((b:ℝ)^i * α - θ)
noncomputable def FhatJ (b w D : ℕ) (θ : ℝ) (J h : ℕ) : ℂ :=
  (∏ i ∈ range D ∪ Ico (w - D) w, phi b ((b:ℝ)^i * α - θ)) *
    ∏ i ∈ Ico D (w - D), (phi b (xJ b J - θ) * phi b ((b:ℝ)^i * α - xJ b J))
noncomputable def chiJ (b w D) (P) (m₁) (M) (θ : ℝ) (J : ℕ) : ℂ :=
  (phi b (xJ b J - θ)) ^ (w - 2 * D) * ((M:ℂ)⁻¹ * ∑ t ∈ range M,
    ee ((θ - xJ b J) * sEdge b w D P m₁ t) * ee ((J:ℝ) * pval P m₁ t / ((b:ℝ) - 1)))
```

| name | statement | needs | |
|---|---|---|---|
| `chi_expansion` | `PD.range → 2 ≤ b → chi … θ = ∑ h ∈ range (b^w), Fhat b w θ h * Zc b w P m₁ M h` (7.2) | `digitProd_inversion` with `f i a = ee (θ * a)` | ★★ |
| `chiJ_expansion` | `2*D ≤ w → 3 ≤ b → J < b - 1 → chiJ … θ J = ∑ h ∈ range (b^w), FhatJ b w D θ J h * Zc … h` (7.2) | `digitProd_inversion` with `f i a = ee (θ a)` on the edge and `μ_J * ee (x_J a)` in the middle; `dsum_modEq`, `xJ` periodicity | ★★★ |
| `chi_coeff` | `chi … θ = ∑ v ∈ range (w*(b-1)+1), (prob M (fun t => sP … t = v) : ℂ) * ee (θ * v)` | `Finset.sum_fiberwise_of_maps_to`, `dsum_le` | ★ |
| `chiMod_coeff` | `2*D ≤ w → 3 ≤ b → ∑ J ∈ range (b-1), chiJ … θ J = ∑ v ∈ range (w*(b-1)+1), (qmod v : ℂ) * ee (θ * v)` with `qmod v := ((b:ℝ)-1) * avg M (fun t => if ((b:ℤ)-1) ∣ ((sP … t : ℤ) - v) then U b N' (v - sEdge … t) else 0)` (D1) | `U_char`, `sum_ee_div` (modulus b − 1), `sP_eq`, `U_support` | ★★★ |
| `inversion` | `2*D ≤ w → 3 ≤ b → PD.range → (∀ θ, ‖chi … θ - ∑ J ∈ range (b-1), chiJ … θ J‖ ≤ E) → abs (prob M (fun t => (sP … t : ℤ) = s) - ((b:ℝ)-1) * avg M (fun t => if P.eval (m₁+t) ≡ s [ZMOD ((b:ℤ)-1)] then U b N' (s - sEdge … t) else 0)) ≤ E` for every `s : ℤ` (7.1) | `coeff_extract` with `n = w*(b-1)+1`, `chi_coeff`, `chiMod_coeff`, `dsum_modEq`; `s ∉ [0, w(b−1)]`: both terms 0 | ★★ |

### 3.11 `Core/Compare` (Proposition 7.5 in raw form, D4) ★★★

```lean
noncomputable def Delta (b w D) (θ : ℝ) (h : ℕ) : ℂ := Fhat b w θ h - ∑ J ∈ range (b - 1), FhatJ b w D θ J h
theorem compare (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall) (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ‖chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J‖
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G
```

Sub-lemmas (all under `H`, `PD`; `Z h := Zc b w P m₁ M h`):

| name | statement | from | |
|---|---|---|---|
| `chi_sub` | `chi θ - ∑ J, chiJ θ J = ∑ h ∈ range (b^w), Delta b w D θ h * Z h` | 3.10 | ★ |
| `norm_Zc_le_one` | `‖Z h‖ ≤ 1` | `norm_sum_le`, `norm_ee` | ★ |
| `norm_Fhat_le`, `norm_FhatJ_le` | `‖Fhat b w θ h‖ ≤ ∏ i ∈ range w, env b θ (digit b (w-1-i) h)`; same for `FhatJ` with centre `xJ` on `Ico D (w-D)` | `cell`, `norm_phi_le_env`, `Finset.prod_le_prod₀` | ★★ |
| `level_mass` | `1 ≤ T' → ∑ h ∈ (range (b^w)).filter (fun h => 1/(T':ℝ) ≤ ‖Z h‖), ‖Delta b w D θ h‖ ≤ 2 * b * G^(pT b a e a' T' + sT b c f κ₀ T')` | `transfer`, `arc_mass_full` for the b envelopes (`Finset.sum_range_reflect` to pass from position i to digit index w−1−i), `sum_env_le`, `Nat.le_pow_clog` | ★★ |
| `shells` | `∑ h ∈ (range (b^w)).filter (fun h => ‖Z h‖ < 1/(T₀:ℝ)), ‖Delta b w D θ h‖ * ‖Z h‖ ≤ Esmall` | `level_mass`, `H.hsmall`, `H.hTmono` (`StrictMono.id_le`), `Nat.find` (D4) | ★★★ |
| `mid_nonsmooth` | `r.den ≤ b^K₁ → abs (α - r) ≤ b^K₂/b^w → ¬ BSmooth b (r - xJ b J) → ‖∏ i ∈ Ico D (w-D), phi b ((b:ℝ)^i * α - xJ b J)‖ ≤ (b:ℝ)^(K₁+1) / (2 * (b:ℝ)^N')` | `prod_phi_pow`, `norm_phi_le_inv`, `not_smooth_dist`, `distInt_ge_sub`, `xJ_fixed` | ★★ |
| `mid_smooth` | `… → BSmooth b (r - xJ b J) → ‖∏ i ∈ Ico D (w-D), phi b ((b:ℝ)^i*α - θ) - ∏ i ∈ Ico D (w-D), (phi b (xJ b J - θ) * phi b ((b:ℝ)^i*α - xJ b J))‖ ≤ 2 * Real.pi * N' * (b:ℝ)^K₂ / (b:ℝ)^D` | `smooth_stab` (`H.hLam`, `H.hLamD`), `norm_phi_sub_le`, `norm_prod_sub_prod_le`, `phi_add_int` | ★★★ |
| `mid_none` | `… → (∀ J < b - 1, ¬ BSmooth b (r - xJ b J)) → ‖∏ i ∈ Ico D (w-D), phi b ((b:ℝ)^i*α - θ)‖ ≤ (24/25)^(N' / (K₁+2))` | `not_smooth_recur`, `tau_ineq`, `norm_phi_le_rho`, a block lemma `prod_le_pow_of_blocks` (induction, `Finset.prod_Ico_consecutive`) | ★★★ |
| `mid_bound` | for `h` with `1/(T₀:ℝ) ≤ ‖Z h‖`: `‖Mid − ∑ J, μ_J^N' Mid_J‖ ≤ 2π N' b^K₂/b^D + (24/25)^(N'/(K₁+2)) + b^(K₁+2)/b^N'` | the three previous, `smooth_unique`, `transfer` at `T₀`, `H.hQ`, `H.hV` | ★★ |
| `big_sum` | `∑ h ∈ (range (b^w)).filter (fun h => 1/(T₀:ℝ) ≤ ‖Z h‖), ‖Delta b w D θ h‖ * ‖Z h‖ ≤ Ebig …` | `mid_bound`, `arc_mass` with `p = pT … T₀ ≤ D`, `s = sT … T₀ ≤ D` (`H.hp`, `H.hs`, `H.hw`) | ★★ |
| `G_pow_le` (for the packages) | `2 ≤ b → 1 ≤ G → 2^(2*a+c+4) ≤ b → G^(k*(2*e+f)) ≤ (b:ℝ) → 1 ≤ T' → (G^(pT b a e a' T' + sT b c f κ₀ T' - (2*a'+κ₀+3)))^k ≤ (T':ℝ)` (7.4 (c) 3 in natural form; proof in D4) | `Nat.pow_pred_clog_lt_self`, `lt_of_pow_lt_pow_left₀` | ★★ |

### 3.12 `Core/Residue` (Lemma 9.1, the zero case of 7.1)

| name | statement | needs | |
|---|---|---|---|
| `eval_modEq` | `n ≡ n' [ZMOD q] → P.eval n ≡ P.eval n' [ZMOD q]` | `Polynomial.sub_dvd_eval_sub`, `Int.modEq_iff_dvd` | ★ |
| `nu_bracket` | `2 ≤ b → 1 ≤ M → abs (((b:ℝ)-1) * nu b P m₁ M s - RP b P s) ≤ RP b P s * (((b:ℝ)-1) / M)` | `Int.Ico_filter_modEq_card`, `Int.ceil_le`, `Int.lt_ceil`; b = 2 separately (modulus 1) | ★★ |
| `RP_zero` | `2 ≤ b → PD.range → RP b P s = 0 → nu b P m₁ M s = 0 ∧ prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0` | `eval_modEq`, `dsum_modEq`, `Int.emod_emod_of_dvd` | ★★ |

### 3.13 `Core/Generic` (generic Theorem B)

`core_main` and `core_B` are stated in full in §2 of `Scratch/Defs.lean` and here:

```lean
theorem core_main (hA : InvTop d a e c f) (hd : 1 ≤ d) (H : CoreHyp …) (PD : PolyData …) (s : ℤ) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s)
      - ((b:ℝ) - 1) * avg M (fun t => if P.eval (m₁ + t) ≡ s [ZMOD ((b:ℤ) - 1)]
          then U b (w - 2*D) (s - sEdge b w D P m₁ t) else 0)|
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G                       -- compare + inversion  ★
theorem core_B … (s : ℤ) (Lo Hi : ℝ) (hLo : 0 < Lo)
    (hflat : ∀ v : ℤ, 0 ≤ v → v ≤ 2 * D * ((b:ℤ) - 1) →
      Lo ≤ U b (w - 2*D) (s - v) ∧ U b (w - 2*D) (s - v) ≤ Hi) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b:ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ (Hi - Lo) / Lo * (((b:ℝ) - 1) * nu b P m₁ M s * U b w s)
        + (Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G)                    -- ★★
theorem core_rel … (hflat …) (mlow Eadd : ℝ) (hm : 0 < mlow)
    (hmain : mlow ≤ ((b:ℝ) - 1) * nu b P m₁ M s * U b w s) (hE : Esmall + Ebig … ≤ Eadd) :
    ∃ ϑ : ℝ, |ϑ| ≤ (Hi - Lo) / Lo + Eadd / mlow ∧
      prob M (fun t => (sP b w P m₁ t : ℤ) = s) = ((b:ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)   -- ★
```

Proof of `core_B` (§9.2 made generic): `U b w s = ∑ v ∈ Icc 0 (2D(b−1)), U b (2*D) v * U b N' (s - v)` (`U_conv`,
`w = 2D + N'`), so `Lo ≤ U b w s ≤ Hi` (`sum_U`); each `U b N' (s - sEdge t) ∈ [Lo, Hi]` (`sEdge_le`); hence
`|avg(…) − ν·U_w| ≤ ν·(Hi − Lo) ≤ ν·((Hi − Lo)/Lo)·U_w`; add `core_main`.

### 3.14 `Core/PolySize` (Lemma 10.1, §10.1, D7)

| name | statement | needs | |
|---|---|---|---|
| `pow_sub_pow_le` | `n ≤ m → (m:ℤ)^i - n^i ≤ i * (m - n) * m^(i-1)` and `(m - n) * m^i ≤ m^(i+1) - n^(i+1)` (ℤ, `0 ≤ n`) | induction | ★ |
| `poly_size` | `P.natDegree = d → 2 ≤ d → 0 < P.leadingCoeff → 1 ≤ H → (∀ i < d, abs (P.coeff i) ≤ H) → (d*H)^2 ≤ m → P.leadingCoeff * m^d ≤ 2 * P.eval (m:ℤ) ∧ P.eval (m:ℤ) < 2 * P.leadingCoeff * m^d` (10.1 (b)) | `Polynomial.eval_eq_sum_range`, `Finset.sum_range_succ`, `geom_sum_mul` | ★★ |
| `poly_mono` | same hypotheses, `n ≤ m` ⟹ `P.eval (n:ℤ) ≤ P.eval (m:ℤ)` (10.1 (a), D7) | `pow_sub_pow_le` | ★★ |
| `polyData_C` | hypotheses of Theorem C (`hpos`, `ha'`, `m₁ ≤ 1`, `w = (Nat.digits b (P.eval m).toNat).length`, `2 ≤ b`) ⟹ `PolyData b w d a' 1 P m₁ m` | `poly_size`, `poly_mono`, `Nat.digits_length_le_iff`, `Nat.lt_digits_length_iff` | ★★ |
| `count_eq` | under `PolyData`: `(((Ico m₁ (m₁+m)).filter fun n => ((Nat.digits b (P.eval n).toNat).sum : ℤ) = s).card : ℝ) = m * prob m (fun t => (sP b w P m₁ t : ℤ) = s)` | `dsum_eq_digits_sum`, `Finset.card_nbij'` (shift by m₁) | ★ |

### 3.15 `DigitSumCrude` (statements; proofs in §4 D6 and §5)

| module | name | statement | |
|---|---|---|---|
| Unimodal | `U_symm` | `0 < b → U b N (N*((b:ℤ)-1) - x) = U b N x` | ★ |
| | `U_unimodal` | `0 < b → abs (2*x - N*((b:ℤ)-1)) ≤ abs (2*y - N*((b:ℤ)-1)) → U b N y ≤ U b N x` | ★★ |
| | `U_tv` | `0 < b → (∀ x, U b N x ≤ m) → ∑ x ∈ Icc (-1) (N*((b:ℤ)-1)), abs (U b N (x+1) - U b N x) ≤ 2 * m` | ★★ |
| Moments | `U_var` | `0 < b → ∑ x ∈ Icc 0 (N*((b:ℤ)-1)), U b N x * (2*x - N*(b-1))^2 = N * (b^2-1) / 3` | ★★ |
| | `U_fourth` | `2 ≤ b → ∑ x ∈ Icc 0 (N*((b:ℤ)-1)), U b N x * (2*x - N*(b-1))^4 ≤ N^2 * (b^2-1)^2 / 3` | ★★ |
| | `U_lower` | `2 ≤ b → 1 ≤ N.sqrt → 4 * abs (2*x - N*((b:ℤ)-1)) ≤ b * N.sqrt → 1 / (48 * b * N.sqrt) ≤ U b N x` | ★★★ |
| MaxLip | `U_le` | `10 ≤ b → 1 ≤ R → R^2 ≤ N → 4*b*N ≤ 2^N → U b N x ≤ 13 / (b * R)` | ★★★ |
| | `U_lip` | `0 < b → (∀ x, U b N₁ x ≤ m₁) → (∀ x, U b N₂ x ≤ m₂) → abs (U b (N₁+N₂) (x+1) - U b (N₁+N₂) x) ≤ 2 * m₁ * m₂` | ★★ |
| Flat | `U_flat` | `10 ≤ b → 3 ≤ N.sqrt → 8*b*N ≤ 2^(N/2) → (∀ v : ℤ, 0 ≤ v → v ≤ 2*D*((b:ℤ)-1) → 4 * abs (2*(s - v) - N*((b:ℤ)-1)) ≤ b * N.sqrt) → ∃ Lo Hi : ℝ, 1/(48*b*N.sqrt) ≤ Lo ∧ (Hi - Lo)/Lo ≤ 292032 * D / N.sqrt ∧ ∀ v : ℤ, 0 ≤ v → v ≤ 2*D*((b:ℤ)-1) → Lo ≤ U b N (s - v) ∧ U b N (s - v) ≤ Hi` | ★★ |
| Params | `crude_threshold` | `10 ≤ g → 2^(2*g*(2*Nat.clog 2 g+3)) ≤ b → ((Nat.log 2 b : ℝ) + 5)^(2*g) ≤ b` | ★★ |
| | `log_le_G` | `2 ≤ b → Real.log b + 4 ≤ (Nat.log 2 b : ℝ) + 5` | ★ |
| | `crude_coreHyp` | the `CoreHyp` instance of §5.2 with `Esmall = 8 / b^(A+3)` | ★★★ |
| | `crude_Eadd` | `8 / (b:ℝ)^(A+3) + Ebig … ≤ 1 / (b:ℝ)^(A+2)` for the crude parameters and `W ≤ w ≤ b^A` | ★★ |
| Main | `crude_C` | §5.1 (type-checked in `Scratch/Defs.lean`) | ★★ |
| | `crude_C_tendsto` | §5.5 (last milestone) | ★★ |

### 3.16 `DigitSumExact`

The four main statements `theoremB_i`, `theoremB_ii`, `theoremB_iii`, `theoremC` and `U_gaussian` are in
`Scratch/Defs.lean` exactly as they are to be proved (hypotheses bundled in `structure HypB`: `2 ≤ d`,
`B0 d ≤ b`, `PolyData b w d a' κ₀ P m₁ M`, `1 ≤ κ₀ ∧ κ₀ ≤ gE d`, `1 ≤ A`, `(params d b a' κ₀ A).Wlow ≤ w ∧ (w:ℝ) ≤
(b:ℝ)^A`); copy them from there. With `p := params d b a' κ₀ A`:

- `theoremB_i (h : HypB …) (s : ℤ) (hpos : epsU (w - 2*p.D) * exp (uB b w p.D s) < exp (-nuM b w p.D s)) :
  |prob M (sP = s) - (b-1) * nu … s * U b w s| ≤ epsB b w p.D s * ((b-1) * nu … s * U b w s) + 2 * (b:ℝ)^(-1.2*A - 3/2)`.
- `theoremB_ii (h) (s) (C) (0 ≤ C) (C ≤ 0.33 * √(log w)) (|s - cen b w| ≤ C*b*√w) ((C+1)*p.D/√w ≤ 1/1000) :
  hpos ∧ epsB b w p.D s ≤ 25 * ((C+1)*p.D/√w) + 0.43 * (w:ℝ)^(-(1/3:ℝ))`.
- `theoremB_iii` (same hypotheses): `(RP b P s = 0 → prob … = 0 ∧ nu … = 0) ∧ (RP b P s ≠ 0 → 1.36 * (b:ℝ)⁻¹ *
  (w:ℝ)^(-1.1535:ℝ) ≤ (b-1)*nu*U b w s ∧ ∃ ϑ, |ϑ| ≤ 25*((C+1)*p.D/√w) + 0.43*(w:ℝ)^(-(1/3:ℝ)) +
  1.48*(b:ℝ)^(-1.2*A-1/2)*(w:ℝ)^(1.1535:ℝ) ∧ prob … = (b-1)*nu*U b w s*(1+ϑ)) ∧ 1.48*(b:ℝ)^(-1.2*A-1/2)*(w:ℝ)^(1.1535:ℝ)
  ≤ 1.48*(b:ℝ)^(-(1/2:ℝ))`; and `theoremB_bracket : |(b-1)*nu - RP| ≤ RP * ((b-1)/M) ∧ ((b:ℝ)-1)/M <
  2*(b:ℝ)^(1 - ((w:ℝ) - κ₀ - a')/d)` (no window needed).
- `theoremC`: as in `Scratch/Defs.lean` (hypothesis `hcase : b ≤ w ∨ ((params d b a' 1 1).Wlow ≤ w ∧ w < b ∧
  (C+1)*(params d b a' 1 1).D/√w ≤ 1/1000)`, `A = max 1 (Real.logb b w)`, `(a':ℝ) ≤ Real.logb 2 b`);
  `theoremC_large` (the Remark: `(a':ℝ) ≤ logb 2 b` dropped, (α) replaced by `max b (2^a') ≤ w`);
  `theoremC_tendsto` (F8).
- `U_gaussian (hb : 64 ≤ b) (hN : 4 ≤ N) (x : ℤ) : |√(sig2 b N) * √(2*π) * U b N x - exp (-((x:ℝ) - cen b N)^2 /
  (2 * sig2 b N))| ≤ epsU N` (Lemma 8.1) and `epsU_le (hN : 64 ≤ N) : epsU N ≤ 0.21 / N`.

Internal lemmas, by module:

| module | name | statement (PROOF) | |
|---|---|---|---|
| Threshold | `phi_g_strictMono` | `10 ≤ g → 3*g - 4 ≤ x → x < y → x - 3*g*log (x+4) < y - 3*g*log (y+4)` (7.4 (a); no derivative: `log t ≤ t − 1` on `t = (y+4)/(x+4)`, `Real.log_le_sub_one_of_pos`, strict by `Real.add_one_lt_exp`) | ★★ |
| | `x0_spec`, `x0_gt` | F1; `10 ≤ g → 151 < x0 g` (`intermediate_value_Icc` on `[3g−4, 36g²+12]`; N1 of §6) | ★★ |
| | `B0_le_iff` | F2 | ★★ |
| | `K_of_B0` | `B0 d ≤ b → (Real.log b + 4)^(3 * gE d) ≤ b` (7.4 (b), (K)) and `2^151 ≤ b`, `2^(2a+c+4) ≤ b` | ★★ |
| Lambda | `one_le_lam`, `lam_le_logb`, `lam_prime_pow` | `1 ≤ lam b ≤ logb 2 b` (`2 ≤ b`); `lam (p^j) = 1` (`p` prime, `1 ≤ j`) | ★★ |
| | `stabIndex_lam` | `2 ≤ b → StabIndex b K ⌈lam b * K⌉₊` (6.1 (b)) (`Nat.factorization_le_iff_dvd`, `Nat.factorization_pow`, `Nat.Prime.pow_dvd_iff_le_factorization`, `Real.log_pow`) | ★★★ |
| Params | `item1`…`item8` | Lemma 7.4 (c) 1–8 for `params d b a' κ₀ A`, as written (item 6 with the bound `log_b(2π) ≤ 1`) | ★★ each |
| | `exact_coreHyp` | `HypB → CoreHyp b w p.D a e c f a' κ₀ p.K₁ p.K₂ ⌈lam b * p.K₁⌉₊ (b^p.m₀) (log b + 4) (fun j => b^p.m₀ * 2^j) Es` with `Es := 6.82 * b * (log b + 4)^(3+2a'+κ₀) * (b:ℝ)^(-(2*p.m₀:ℝ)/3)` (D4) | ★★★ |
| Eadd | `Es_le`, `Ebig_le`, `Eadd_le` | `Es ≤ (b:ℝ)^(-1.2*A-3/2)`, `Ebig … ≤ (b:ℝ)^(-1.2*A-3/2)` (end of Prop. 7.5) | ★★★ |
| LLT.Kernel | `Dker`, `phi_eq_Dker` | `Dker b θ := if θ = 0 then 1 else sin (π*b*θ) / (b * sin (π*θ))`; `abs θ ≤ 1/2 → phi b (-θ) = ee (θ*(b-1)/2) * Dker b θ` | ★★ |
| | `U_eq_integral` | `2 ≤ b → U b N x = ∫ θ in (-1/2:ℝ)..(1/2), Dker b θ ^ N * cos (2*π*θ*((x:ℝ) - cen b N))` (8.1 (a)) (`integral_exp_mul_complex`, `U_char`) | ★★★ |
| | `Dker_le`, `Dker_ge` | `0 < abs θ → abs θ < 1/b → 0 < Dker b θ ∧ Dker b θ ≤ exp (-(π^2/6)*(b^2-1)*θ^2)`; `abs θ ≤ 1/(2b) → exp (-(π^2/6)*(b^2-1)*θ^2 - (π^4/135)*(b*θ)^4) ≤ Dker b θ` (8.1 (b), D8) | ★★★ |
| LLT.Integrals | `gauss_cos`, `gauss_fourth` | `0 < a → ∫ θ : ℝ, exp (-a*θ^2) * cos (2*π*θ*y) = √(π/a) * exp (-π^2*y^2/a)`; `∫ θ : ℝ, θ^4 * exp (-a*θ^2) = (3/4) * √π * a^(-(5/2:ℝ))` (A5) | ★★ |
| | `T1_le`, `T2_le`, `T3_le` | 8.1 (c), (d), (e) | ★★★ |
| LLT.Main | `U_gaussian`, `epsU_le` | Lemma 8.1 | ★★ |
| Edge | `edge_pair` | `64 ≤ b → 4 ≤ N' → hpos → flatness pair for `core_B` with `Lo := (exp (-uB) * exp (-nuM) - epsU N') / (√(sig2 b N') * √(2π))`, `Hi := (exp (-uB) * exp nuP + epsU N') / (…)`, and `(Hi - Lo)/Lo = epsB b w D s` (Lemma 8.2) | ★★ |
| | `epsB_le` | §9.3 (= `theoremB_ii`) | ★★★ |
| TheoremB | `main_lower` | §9.4: `1.36 * b⁻¹ * w^(-1.1535) ≤ (b-1)*nu*U b w s` | ★★ |
| Range | `range_alpha` | §10.2: under the hypotheses of `theoremC` with `b ≤ w` (so `A = logb b w`): `(params d b a' 1 A).Wlow ≤ w ∧ (C+1)*(params d b a' 1 A).D/√w ≤ 1/1000` | ★★★ |
| Numbers | §6.4 | | ★★ each |

## 4. Departures from the written proof, proved in full

Each departure changes a route, never a statement of Theorem B or C. D1–D5, D7, D9 are in the core (so both
packages use them); D6 is the crude package only; D8 the exact package only.

### D1. Lemma 7.3 by a finite Fourier transform; no law ω_s, no integral

**Statement.** Let b ≥ 3, 2D ≤ w, N′ := w − 2D, 0 ≤ P(n) < b^w on I, N₁ := w(b − 1) + 1. For v ∈ {0, …, N₁ − 1} put
p(v) := Pr_{n∈I}(s_P(n) = v) and
q(v) := (b − 1)·E_{n∈I}[1[(b − 1) | s_P(n) − v]·U_{N′}(v − Σ^edge(n))]. Then for every real θ
(i) χ(θ) = Σ_{v<N₁} p(v)e(θv); (ii) χ_mod(θ) := Σ_{J<b−1} χ_J(θ) = Σ_{v<N₁} q(v)e(θv); and (iii) if
|χ(θ) − χ_mod(θ)| ≤ E at the N₁ points θ = k/N₁, then for every integer s
|Pr(s_P(n) = s) − (b − 1)·E_n[1[P(n) ≡ s (mod b − 1)]·U_{N′}(s − Σ^edge(n))]| ≤ E.

**Proof.** (i) s_P(n) ∈ [0, w(b − 1)]; group n by the value of s_P(n). (ii) By `U_char` with y = θ − x_J,
μ_J^{N′} = φ₁(x_J − θ)^{N′} = Σ_{y=0}^{N′(b−1)} U_{N′}(y)e((θ − x_J)y). Insert in the definition of χ_J:
χ_J(θ) = E_n Σ_y U_{N′}(y)·e(θ(Σ^edge(n) + y))·e(J(P(n) − Σ^edge(n) − y)/(b − 1)). Sum over J with (A2)
(`sum_ee_div`, modulus b − 1): Σ_J e(Jk/(b − 1)) = (b − 1)·1[(b − 1) | k], k = P(n) − Σ^edge(n) − y. Put
v := Σ^edge(n) + y ∈ [0, w(b − 1)] (U_{N′}(v − Σ^edge(n)) = 0 for the other v, `U_support`): k = P(n) − v, and
P(n) ≡ s_P(n) (mod b − 1) (`dsum_modEq`). (iii) For 0 ≤ s < N₁, c := p − q satisfies
c(s) = N₁^{−1}Σ_{k<N₁}(Σ_v c(v)e(kv/N₁))e(−ks/N₁) by (A2) (the frequencies v, s lie in one period), so
|c(s)| ≤ max_k |χ(k/N₁) − χ_mod(k/N₁)| ≤ E (`coeff_extract`). In q(s), (b − 1) | s_P(n) − s ⟺ P(n) ≡ s. For s < 0
or s ≥ N₁ both terms vanish: s_P(n) ≠ s, and U_{N′}(s − Σ^edge(n)) = 0 because s − Σ^edge(n) < 0, resp.
> w(b − 1) − 2D(b − 1) = N′(b − 1); and 0 ≤ E. ∎ [bc §7: the three identities on four examples, error < 10⁻¹³.]

Nothing is lost: the written (7.1) is (iii) with sup over all θ. Proposition 7.5 is still proved for every
real θ (it costs nothing), but only N₁ values are used.

### D2. One elementary lemma replaces Lemma 3.2 and Lemma 6.2: ρ = 24/25 and τ = 1/(b + 1) for every b ≥ 10

**Lemma D2.1.** For an integer b ≥ 2 and real t with ‖t‖ ≤ 1/b: |φ₁(t)| ≤ 1 − (b − 1)³‖t‖²/(2b).

*Proof.* Let H := ⌊b/2⌋ ≥ 1 and r := b − 2H ∈ {0, 1}. Pairing a with a + H,
Σ_{a<b} e(−at) = (1 + e(−Ht))·Σ_{a<H} e(−at) + r·e(−2Ht), so |Σ_{a<b} e(−at)| ≤ H·|1 + e(−Ht)| + r. For a
complex z of modulus 1, |1 + z|² + |1 − z|² = 4, and |1 − e(u)| ≥ 4‖u‖ (`four_distInt_le_norm_ee_sub_one`), so
|1 + e(u)|² ≤ 4 − 16‖u‖² ≤ (2 − 4‖u‖²)², and 2 − 4‖u‖² ≥ 0 (‖u‖ ≤ 1/2): |1 + e(u)| ≤ 2 − 4‖u‖². Write
t = n + η with n ∈ ℤ, |η| = ‖t‖ ≤ 1/b; then Ht = Hn + Hη and |Hη| ≤ H/b ≤ 1/2, so ‖Ht‖ = H‖t‖
(`distInt_eq_abs`). Hence |Σ_{a<b} e(−at)| ≤ H(2 − 4H²‖t‖²) + r = b − 4H³‖t‖², and 4H³ ≥ (b − 1)³/2 because
H ≥ (b − 1)/2. Divide by b. ∎

**Lemma D2.2 (ρ).** For an integer b ≥ 10 and ‖t‖ ≥ 1/(3b): |φ₁(t)| ≤ 24/25.

*Proof.* If ‖t‖ ≥ 1/b: |φ₁(t)| ≤ 1/(2b‖t‖) ≤ 1/2 (`norm_phi_le_inv`). Otherwise D2.1 gives
|φ₁(t)| ≤ 1 − (b − 1)³/(18b³), and (b − 1)³/b³ ≥ 18/25 ⟺ 25(b − 1)³ − 18b³ ≥ 0; with b = 10 + k this is
7k³ + 135k² + 675k + 225 ≥ 0. ∎ (At b = 9 it fails: 25·512 < 18·729. The true supremum is about 0.827, PROOF Lemma
3.2.) [bc §1: the bound of D2.1 on a grid for twelve bases; max |φ₁| = 0.8285 on ‖t‖ ≥ 1/(3b).]

**Lemma D2.3 (τ′).** For b ≥ 10: 1/(b + 1) − 1/b³ − 1/(2(b − 1)) ≥ 1/(3b).

*Proof.* Multiply by 6b³(b + 1)(b − 1) > 0: the claim is b⁴ − 9b³ − 4b² + 6 ≥ 0; with b = 10 + k:
k⁴ + 31k³ + 326k² + 1220k + 606 ≥ 0. ∎ (Fails at b = 9.) [bc §1, exact for 10 ≤ b ≤ 5000.]

**Use in Proposition 7.5** ("no J\*"): τ := 1/(b + 1) (allowed in Lemma 6.1 (c)), |b^i(α − r)| ≤ b^(K₂−D−1) ≤ b⁻³
because D ≥ K₂ + 2 (from `hD`), |θ′| ≤ 1/(2(b − 1)); so ‖b^iα − θ‖ ≥ 1/(3b) by D2.3 and |φ₁(b^iα − θ)| ≤ 24/25 by
D2.2. The written proof needs D ≥ K₂ + 4, b ≥ 128, sin y ≥ y − y³/6 and the monotonicity of sin y/y; none of these
is needed now. **Both packages use ρ = 24/25**: Theorem B does not mention ρ; it only needs ρ^(c_ρ L) ≤ b^(−Y)
with c_ρ = 17Y, i.e. ρ¹⁷ ≤ 1/2, and (24/25)¹⁷ = 0.49959 ≤ 1/2 [bc §1] (`norm_num`).

Also in "model terms with y_J not b-smooth" use den(y_J) | den(r)·(b − 1) directly:
‖b^D y_J‖ ≥ 1/(b^K₁(b − 1)), |b^D(α − r)| ≤ b^(D+K₂−w) ≤ b^(−K₁−2) (w ≥ 2D, D ≥ K₁ + K₂ + 2), and
1/(b^K(b − 1)) − 1/b^(K+2) ≥ 1/b^(K+1) (⟺ b² − b + 1 ≥ b² − b) [bc §1]; so ‖b^D(α − x_J)‖ ≥ b^(−K₁−1),
|Mid_J| ≤ b^(K₁+1)/(2b^N′), and the at most b − 1 such J contribute ≤ b^(K₁+2)/b^N′.

### D3. The arc lemma with absolute distance and constant 2

**Statement.** Let b ≥ 2, w ≥ 1, Q ≥ 1, V ≥ 0 integers, p, s ≥ 0 integers with 2Q² ≤ b^p, 2V + 1 ≤ b^s, p + s ≤ w;
𝒜 := {h ∈ [0, b^w) : |h/b^w − r| ≤ V/b^w for some rational r with den(r) ≤ Q}. (a) If h, h′ ∈ 𝒜 have the same
p leading digits (⌊h/b^(w−p)⌋ = ⌊h′/b^(w−p)⌋), then |h − h′| ≤ 2V. (b) Hence for each value π of the p leading
digits, the set T_π := {⌊h/b^s⌋ : h ∈ 𝒜, ⌊h/b^(w−p)⌋ = π} has at most 2 elements. (c) For weights g_i(a) ∈ [0, 1]
with Σ_a g_i(a) ≤ G (G ≥ 1): Σ_{h∈𝒜} ∏_{w−p≤i<w} g_i(digit_i h)·∏_{i<s} g_i(digit_i h) ≤ 2G^(p+s).

**Proof.** (a) Let r, r′ be rationals for h, h′. |h − h′| < b^(w−p), so
|r − r′| ≤ |r − h/b^w| + |h − h′|/b^w + |h′/b^w − r′| < 2V/b^w + b^(−p) < 2b^(−p) ≤ 1/Q², using 2V < b^s ≤ b^(w−p).
Two different rationals with denominators q, q′ ≤ Q differ by at least 1/(qq′) ≥ 1/Q² (`rat_sep`: the difference
is a non-zero integer over qq′). So r = r′ and |h − h′|/b^w ≤ |h/b^w − r| + |r − h′/b^w| ≤ 2V/b^w. (b) If u₀ is the
least element of T_π, every element u = ⌊h/b^s⌋ has u ≥ u₀ and u·b^s ≤ h ≤ h₀ + 2V < (u₀ + 1)b^s + b^s, so
u ≤ u₀ + 1. (c) Write A(π) := ∏_{j<p} g_{w−p+j}(digit_j π), B(l) := ∏_{i<s} g_i(digit_i l); for h < b^w,
digit_i(h) = digit_{i−(w−p)}(⌊h/b^(w−p)⌋) for i ≥ w − p and digit_i(h) = digit_i(h mod b^s) for i < s, and
h ↦ (⌊h/b^s⌋, h mod b^s) is injective. So the sum is
≤ Σ_π A(π)·Σ_{u∈T_π} Σ_{l<b^s} B(l) ≤ Σ_{π<b^p} A(π)·2·G^s ≤ 2G^p·G^s, by `sum_digitProd` twice
(Σ_l B(l) = ∏_{i<s}Σ_a g_i(a) ≤ G^s, Σ_π A(π) ≤ G^p). ∎ [bc §2: 77 parameter sets, never more than 2 values per
prefix; worst mass ratio 0.245.]

The written lemma has ‖·‖ and the constant 4. Lemma 5.1 gives |α − r| ≤ V_T b^(−w) without "mod 1", so the
stronger hypothesis costs nothing; the constant 2 only improves the errors. Part (b) of the written lemma
(`arc_mass_full`): if p + s ≤ w use (c) and g ≤ 1; otherwise the whole sum Σ_{h<b^w} ∏_{i<w} g_i(digit_i h) =
∏_iΣ_a g_i(a) ≤ G^w ≤ G^(p+s).

### D4. The small frequencies: finitely many shells, natural-number levels

**Statement (`shells`).** Let 1 ≤ T₀ = T(0) < T(1) < … be natural numbers and Γ : [0, b^w) → [0, ∞),
Z : [0, b^w) → ℂ, and F(T′) ≥ Σ_{h : |Z(h)| ≥ 1/T′} Γ(h) for every natural T′ ≥ 1. If
Σ_{j<J} F(T(j + 1))/T(j) ≤ E for every J, then Σ_{h : |Z(h)| < 1/T₀} Γ(h)|Z(h)| ≤ E.

**Proof.** The h with Z(h) = 0 contribute 0. Let S be the finite set of h with 0 < |Z(h)| < 1/T₀. T is strictly
increasing in ℕ, so T(j) ≥ j; choose J with 1/T(J) ≤ min_{h∈S}|Z(h)|. For h ∈ S let j(h) < J be the least j with
|Z(h)| ≥ 1/T(j + 1) (`Nat.find`); then |Z(h)| < 1/T(j(h)) (for j(h) = 0 because h ∈ S, otherwise by minimality).
Therefore Σ_{h∈S}Γ(h)|Z(h)| ≤ Σ_{j<J} T(j)^(−1)·Σ_{h : |Z(h)| ≥ 1/T(j+1)} Γ(h) ≤ Σ_{j<J} F(T(j + 1))/T(j) ≤ E. ∎

In `Compare`, Γ(h) := |Δ_θ(h)| and F(T′) := 2b·G^(p_T′ + s_T′) (`level_mass`: Lemma 5.1 puts {h : |Z(h)| ≥ 1/T′}
inside 𝒜(w, Q_T′, V_T′); each of the b envelope products has mass ≤ 2G^(p_T′+s_T′) there by D3).

**Lemma (`G_pow_le`, item 3 of Lemma 7.4 (c) without logarithms).** Let b ≥ 2, G ≥ 1, g := 2e + f,
2^(2a+c+4) ≤ b, G^(kg) ≤ b for an integer k ≥ 1, T′ ≥ 1 a natural number, c₀ := 2a′ + κ₀ + 3 and
n := max(0, p_T′ + s_T′ − c₀). Then (G^n)^k ≤ T′.

*Proof.* If n = 0 this is 1 ≤ T′. Otherwise b^(p_T′−1) < 2Q_T′² and b^(s_T′−1) < 2V_T′ + 1 ≤ 4V_T′
(`Nat.pow_pred_clog_lt_self`; V_T′ ≥ 1), so b^(p_T′+s_T′−2) < 8Q_T′²V_T′ = 2^(2a+c+4)·b^(2a′+κ₀)·T′^g ≤
b^(2a′+κ₀+1)·T′^g, i.e. b^n < T′^g. Then ((G^n)^k)^g = (G^(kg))^n ≤ b^n < T′^g, so (G^n)^k < T′
(`lt_of_pow_lt_pow_left₀`). ∎

**The two summations.** *Crude* (k = 2, T(j) = b^(2m₁)·4^j): T(j + 1) = (b^m₁·2^(j+1))², so
G^n ≤ b^m₁·2^(j+1) and F(T(j + 1))/T(j) ≤ 2b·G^c₀·b^m₁·2^(j+1)/(b^(2m₁)4^j) = 4b·G^c₀·b^(−m₁)·2^(−j); the sum
over j < J is ≤ 8b·G^c₀·b^(−m₁): natural powers and a finite geometric sum only. *Exact* (k = 3,
T(j) = b^m₀·2^j): G^n ≤ T(j + 1)^(1/3) (`Real.rpow`), F(T(j + 1))/T(j) ≤ 2b·G^c₀·2^(1/3)·b^(−2m₀/3)·(2^(−2/3))^j,
and Σ_{j<J}(2^(−2/3))^j ≤ 1/(1 − 2^(−2/3)); with 2^(1/3) ≤ 1.26 (1.26³ ≥ 2) and 2^(−2/3) ≤ 0.63 (0.63³ ≥ 1/4):
2·1.26/(1 − 0.63) ≤ 6.82 [bc §8]. So `Es = 6.82·b·G^c₀·b^(−2m₀/3)`, half of the written 13.62·b·G^c₀·b^(−2m₀/3).

### D5. A stabilisation index without λ_b (crude package)

**Lemma.** Let b ≥ 2 and δ ≥ 1 with δ | b^i for some i. If δ < 2^n then δ | b^n. Consequently
`StabIndex b K (K·(⌊log₂ b⌋ + 1))`.

*Proof.* Induction on n. n = 0: δ < 1 is impossible. Step: let δ < 2^(n+1). If δ = 1, done. Otherwise
γ := gcd(δ, b) ≥ 2: if γ = 1 then δ is coprime to b^i and divides it, so δ = 1. δ′ := δ/γ < 2^n divides b^i,
so δ′ | b^n by induction and δ = γδ′ | b·b^n. For the index: δ ≤ b^K < 2^(K(⌊log₂b⌋+1)) because
b < 2^(⌊log₂b⌋+1) (`Nat.lt_pow_succ_log_self`). ∎

The exact package keeps ⌈λ_bK₁⌉ (`stabIndex_lam`, Lemma 6.1 (b) as written). The core sees only `StabIndex`.

### D6. Sums of uniform digits without integrals (crude package): flatness of U_N near the centre

Notation: b ≥ 2, S := N(b − 1), z(x) := 2x − S. The recursion U_{N+1}(x) = b^(−1)Σ_{a<b}U_N(x − a) (`U_succ`) gives
for every F: Σ_x U_{N+1}(x)F(x) = b^(−1)Σ_{a<b}Σ_x U_N(x)F(x + a) (R).

**D6.1 (symmetric, unimodal).** U_N(S − x) = U_N(x), and |z(x)| ≤ |z(y)| implies U_N(y) ≤ U_N(x).

*Proof.* Symmetry: induction with (R)/`U_succ` and a ↦ b − 1 − a. Unimodality by induction on N. N = 0:
U₀ = 1[x = 0]. Step N → N + 1, S′ := S + b − 1: by `U_succ` the window sums telescope,
U_{N+1}(x + 1) − U_{N+1}(x) = b^(−1)(U_N(x + 1) − U_N(x + 1 − b)). If 2x + 1 ≤ S′, then ζ := 2(x + 1) − S ≤ b,
so |ζ| ≤ 2b − ζ = |ζ − 2b| and the induction hypothesis gives U_N(x + 1 − b) ≤ U_N(x + 1):
U_{N+1}(x) ≤ U_{N+1}(x + 1) whenever 2x + 1 ≤ S′ (M). Given |2x − S′| ≤ |2y − S′|, replace x, y by S′ − x, S′ − y
if needed (symmetry) so that 2x ≤ S′ and 2y ≤ S′; then y ≤ x, and (M) applied to t = y, …, x − 1
(2t + 1 ≤ 2x − 1 ≤ S′) gives U_{N+1}(y) ≤ U_{N+1}(x). ∎

**D6.2 (total variation).** If U_N ≤ m everywhere, Σ_{x=−1}^{S}|U_N(x + 1) − U_N(x)| ≤ 2m.

*Proof.* Let k := ⌈S/2⌉. For x ≤ k − 1, 2x + 1 ≤ S and the difference is ≥ 0 (D6.1); for x ≥ k,
|z(x)| ≤ |z(x + 1)| and it is ≤ 0. The two telescoping sums are U_N(k) − U_N(−1) = U_N(k) and
U_N(k) − U_N(S + 1) = U_N(k). ∎

**D6.3 (Lipschitz).** If U_{N₁} ≤ m₁ and U_{N₂} ≤ m₂ everywhere, then
|U_{N₁+N₂}(x + 1) − U_{N₁+N₂}(x)| ≤ 2m₁m₂.

*Proof.* By `U_conv`, the difference is Σ_v U_{N₂}(v)·(U_{N₁}(x + 1 − v) − U_{N₁}(x − v)), of modulus
≤ m₂·Σ_y|U_{N₁}(y + 1) − U_{N₁}(y)| ≤ 2m₁m₂ (D6.2; the differences vanish outside −1 ≤ y ≤ S₁). ∎

**D6.4 (moments).** Σ_x U_N(x)z(x)² = N(b² − 1)/3 =: V, and Σ_x U_N(x)z(x)⁴ ≤ N²(b² − 1)²/3 = 3V².

*Proof.* Let ξ_a := 2a − (b − 1). Σ_{a<b}ξ_a = 0, Σ_{a<b}ξ_a³ = 0 (a ↦ b − 1 − a changes the sign),
Σ_{a<b}ξ_a² = 4Σa² − 4(b − 1)Σa + b(b − 1)² = b(b² − 1)/3, and Σ_{a<b}ξ_a⁴ ≤ (b − 1)²·b(b² − 1)/3
(|ξ_a| ≤ b − 1). In (R) with S′ = S + b − 1: z′(x + a) = z(x) + ξ_a. Second moment:
V_{N+1} = V_N + 2·0 + (b² − 1)/3. Fourth moment, expanding (z + ξ)⁴: with v := (b² − 1)/3,
F_{N+1} ≤ F_N + 6V_N·v + (b − 1)²v = F_N + 6Nv² + (b − 1)²v; if F_N ≤ 3N²v² then
F_{N+1} ≤ 3N²v² + 6Nv² + 3v² = 3(N + 1)²v², as (b − 1)² ≤ b² − 1 = 3v. F₀ = 0. ∎

**D6.5 (lower bound near the centre).** Let b ≥ 2, N ≥ 1, R := ⌊√N⌋ (`Nat.sqrt N`). If |z(x₀)| ≤ bR/4, then
U_N(x₀) ≥ 1/(48bR).

*Proof.* V = N(b² − 1)/3 ≥ b²N/4 ≥ b²R²/4 (b ≥ 2). (1) Let A₁ := {x : z(x)² > V/4} and π := U_N(A₁). Then
V = Σ U_N z² ≤ (V/4)(1 − π) + Σ_{A₁}U_N z² ≤ V/4 + (F·π)^(1/2) by Cauchy–Schwarz
(`Finset.sum_mul_sq_le_sq_mul_sq` with f = √U·z², g = √U·1_{A₁}; or in squared form
(Σ_{A₁}U z²)² ≤ (Σ U z⁴)(Σ_{A₁}U)), so (3V/4)² ≤ F·π ≤ 3V²π and π ≥ 3/16. (2) Chebyshev with t := 5bR:
U_N{|z| ≥ t} ≤ V/t² = N(b² − 1)/(75b²R²) < (R + 1)²/(75R²) ≤ 4/75 ≤ 1/16, as N < (R + 1)² ≤ 4R²
(`Nat.lt_succ_sqrt'`). (3) So the set B := A₁ ∩ {|z| < t} has U_N(B) ≥ 3/16 − 1/16 = 1/8. Each x ∈ B has
z(x)² > V/4 ≥ (bR/4)² ≥ z(x₀)², so U_N(x) ≤ U_N(x₀) (D6.1); and #B ≤ #{x ∈ ℤ : |2x − S| < 5bR} ≤ 5bR + 1 ≤ 6bR.
Hence 1/8 ≤ 6bR·U_N(x₀). ∎ [bc §5: for b = 10, 11, 16 and N ≤ 128 the least value of U_N·bR in the window is 0.74.]

**D6.6 (maximum).** Let b ≥ 10, R ≥ 1 with R² ≤ N, and 4bN ≤ 2^N. Then U_N(x) ≤ 13/(bR) for every x.

*Proof.* Let n := bR. By `U_char` and (A2), for an integer x₀:
n^(−1)Σ_{k<n} φ₁(−k/n)^N·e(−kx₀/n) = Σ_{x ≡ x₀ (mod n)} U_N(x) ≥ U_N(x₀), so
U_N(x₀) ≤ n^(−1)Σ_{k<n}|φ₁(k/n)|^N (|φ₁(−t)| = |φ₁(t)|). For 0 < k < n put j := min(k, n − k), so ‖k/n‖ = j/n.
If j ≤ R, ‖k/n‖ ≤ 1/b and D2.1 gives |φ₁(k/n)| ≤ 1 − c_b j²/R² with c_b := (b − 1)³/(2b³) ≥ 9/25 (b ≥ 10,
as in D2.2); for 0 ≤ y ≤ 1, (1 − y)^N ≤ 1/(1 + Ny) ((1 − y)(1 + y) ≤ 1 and Bernoulli, `one_add_mul_le_pow`),
so |φ₁(k/n)|^N ≤ 1/(1 + N c_b j²/R²) ≤ 25/(9j²) (N ≥ R²). If j > R, ‖k/n‖ > 1/b and |φ₁(k/n)| ≤ 1/2
(`norm_phi_le_inv`), so |φ₁(k/n)|^N ≤ 2^(−N). With ψ(j) := 25/(9j²) for 1 ≤ j ≤ R and 2^(−N) for j > R,
|φ₁(k/n)|^N ≤ ψ(k) + ψ(n − k), so Σ_{k<n}|φ₁(k/n)|^N ≤ 1 + 2Σ_{j=1}^{n−1}ψ(j) ≤ 1 + (50/9)·2 + 2n·2^(−N), using
Σ_{j=1}^{R} j^(−2) ≤ 2 (induction: ≤ 2 − 1/R). Dividing by n = bR: U_N(x₀) ≤ (109/9)/(bR) + 2^(1−N) ≤ 13/(bR),
because 2^(1−N) ≤ (8/9)/(bR) ⟸ 4bN ≤ 2^N (R ≤ N). ∎ [bc §5: observed max U_N·bR = 1.39.]

**D6.7 (flatness: the pair for `core_B`).** Let b ≥ 10, N with R := ⌊√N⌋ ≥ 3 and 8bN ≤ 2^⌊N/2⌋, D ≥ 0, s an
integer, and assume |2(s − v) − S| ≤ bR/4 for every integer 0 ≤ v ≤ 2D(b − 1). Then there are Lo, Hi with
Lo ≤ U_N(s − v) ≤ Hi for all these v, Lo ≥ 1/(48bR), and (Hi − Lo)/Lo ≤ 292032·D/R.

*Proof.* N₁ := ⌊N/2⌋, N₂ := N − N₁ ≥ N₁, R′ := ⌊R/2⌋ ≥ 1; R′² ≤ R²/4 ≤ N/4 ≤ N₁ and 4bN_i ≤ 4bN ≤ 2^N₁ ≤ 2^N_i, so
D6.6 gives U_{N_i} ≤ 13/(bR′) ≤ 39/(bR) (R′ ≥ R/3 for R ≥ 3). By D6.3, |U_N(x + 1) − U_N(x)| ≤ 2·39²/(bR)² =
3042/(bR)², so two values on the interval differ by at most 2D(b − 1)·3042/(bR)² ≤ 6084·D/(bR²). Let Lo be the
least value of U_N(s − v) on the interval and Hi := Lo + 6084·D/(bR²). Lo ≥ 1/(48bR) by D6.5, hence
(Hi − Lo)/Lo ≤ 6084·D/(bR²)·48bR = 292032·D/R. ∎ [bc §5: Lipschitz constant observed 2.9/(bR)² against 3042.]

The constants are far from the truth (13 against 1.39, 1/48 against 0.74, 3042 against 2.9); they were chosen
so that every step is one line of `norm_num`/`nlinarith`.

### D7. Lemma 10.1 without a derivative

**Statement** (as written): P ∈ ℤ[X] of degree d ≥ 2, leading coefficient ℓ ≥ 1, |γ_i| ≤ H for i < d, H ≥ 1,
m ≥ (dH)². Then (a) P(n) ≤ P(m) for every integer 0 ≤ n ≤ m; (b) ℓm^d/2 ≤ P(m) < 2ℓm^d.

**Proof.** (b) m ≥ 4H² ≥ 2H + 1, so 2H·Σ_{i<d}m^i ≤ (m − 1)Σ_{i<d}m^i = m^d − 1 < m^d (`geom_sum_mul`), and
|P(m) − ℓm^d| ≤ HΣ_{i<d}m^i < m^d/2 ≤ ℓm^d/2. (a) For integers 0 ≤ n ≤ m and i ≥ 1:
m^i − n^i ≤ i(m − n)m^(i−1) and m^i − n^i ≥ (m − n)m^(i−1) (induction on i:
m^(i+1) − n^(i+1) = m(m^i − n^i) + n^i(m − n)). Hence
P(m) − P(n) = ℓ(m^d − n^d) + Σ_{i=1}^{d−1}γ_i(m^i − n^i) ≥ (m − n)m^(d−1) − H(m − n)Σ_{i=1}^{d−1} i·m^(i−1)
≥ (m − n)m^(d−2)(m − H(d − 1)²) ≥ 0, since each of the d − 1 terms i·m^(i−1) is ≤ (d − 1)m^(d−2) and
m ≥ (dH)² ≥ H(d − 1)². ∎ [bc §6: 4000 random polynomials, exact.] No monotonicity of P on a real interval, no
case n < x₁.

### D8. The two bounds for log 𝒟 through finite products (exact package, Lemma 8.1 (b))

**Statement.** Let b ≥ 2 and 0 < |θ| < 1/b, x := bθ, 𝒟(θ) = sin(πbθ)/(b·sin(πθ)). Then 𝒟(θ) > 0 and
(U) 𝒟(θ) ≤ exp(−(π²/6)(b² − 1)θ²); and if |x| ≤ 1/2, (L) 𝒟(θ) ≥ exp(−(π²/6)(b² − 1)θ² − (π⁴/135)x⁴).
(π⁴/135 = (2/3)ζ(4) is the written c₄.)

**Proof.** By `Real.tendsto_euler_sin_prod` (at x and at θ) and sin(πθ) ≠ 0,
𝒟(θ) = lim_n ∏_{k=1}^{n} ρ_k, ρ_k := (1 − x²/k²)/(1 − θ²/k²) = 1 − (b² − 1)θ²/(k² − θ²) ∈ (0, 1). (U):
ρ_k ≤ 1 − (b² − 1)θ²/k² ≤ exp(−(b² − 1)θ²/k²) (`Real.add_one_le_exp`), so
∏_{k≤n}ρ_k ≤ exp(−(b² − 1)θ²Σ_{k≤n}k^(−2)), and the right side tends to exp(−(π²/6)(b² − 1)θ²)
(`hasSum_zeta_two`, `HasSum.tendsto_sum_nat`); conclude with `le_of_tendsto_of_tendsto'`. (L): for
0 ≤ u ≤ 1/4, log(1 − u) ≥ −u − (2/3)u²: by `Real.abs_log_sub_add_sum_range_le` with n = 3,
log(1 − u) ≥ −u − u²/2 − u³/3 − u⁴/(1 − u), and u³/3 ≤ u²/12, u⁴/(1 − u) ≤ u²/12. With u = x²/k² ≤ 1/4:
1 − x²/k² ≥ exp(−x²/k² − (2/3)x⁴/k⁴); and 1 − y ≤ e^(−y) with y = θ²/k² gives 1/(1 − θ²/k²) ≥ exp(θ²/k²). So
ρ_k ≥ exp(−(b² − 1)θ²/k² − (2/3)x⁴/k⁴); take the product and the limit with `hasSum_zeta_four`
(Σ k^(−4) = π⁴/90, (2/3)·π⁴/90 = π⁴/135). Positivity: 0 < b|θ| < 1 and 0 < |θ| < 1, so sin(πb|θ|) > 0 and
sin(π|θ|) > 0 (`Real.sin_pos_of_pos_of_lt_pi`), and 𝒟 is even. ∎

The written proof expands log(sin πz/πz) in the double series −Σ_j ζ(2j)z^(2j)/j; the product route needs only
ζ(2) and ζ(4), which Mathlib has, and no rearrangement of series.

### D9. The envelope sum without the parity cases

**Statement** (Lemma 3.1 (b), weaker form sufficient for both packages): Σ_{a<b} g_c(a) ≤ ln b + 4 for b ≥ 2.

**Proof.** a ↦ (a − a_c) mod b permutes {0, …, b − 1}, so the sum is Σ_{j<b}γ(min(j, b − j)). The terms j = 0, 1,
b − 1 are ≤ 1 each. For 2 ≤ j ≤ ⌊b/2⌋ the term is 1/(2(j − 1)); for ⌊b/2⌋ < j ≤ b − 2 it is 1/(2(b − j − 1)) with
2 ≤ b − j ≤ ⌈b/2⌉ − 1 ≤ ⌊b/2⌋. So the sum is ≤ 3 + 2·Σ_{l=2}^{⌊b/2⌋}1/(2(l − 1)) = 3 + H_{⌊b/2⌋−1}
≤ 3 + 1 + ln(max(1, ⌊b/2⌋ − 1)) ≤ ln b + 4 (`harmonic_le_one_add_log`). ∎ (The written lemma has the exact value
and ≤ ln b + 3.33; only ≤ G = ln b + 4 is used.)

## 5. The crude package: constants, theorem, proof of the generic hypotheses

### 5.1 The crude Theorem C

Let d ≥ 2, (a, e, c, f) := (a_d, e_d, c_d, f_d), g := 2e + f. For integers b ≥ 2, a′ ≥ 0, A ≥ 1 put
L₂ := ⌊log₂ b⌋ + 1 and **D_cr := 2g·(L₂ + 1)·(a′ + A + 5)**.

**Theorem C (crude).** Let d ≥ 2, b an integer with

  **b ≥ 2^(2g(2⌈log₂ g⌉ + 3)) and b ≥ 2^(2a+c+4)**,

P ∈ ℤ[X] of degree d with leading coefficient ℓ ≥ 1 and P(n) ≥ 0 for every integer n ≥ 0, a′ ≥ 0 an integer
with ℓ ≤ b^a′, H ≥ 1 an integer with |γ_i| ≤ H for all i < d, m ≥ (dH)², w := the number of base-b digits of
P(m), A := max(1, ⌈log_b w⌉) (`Nat.clog b w`), D := D_cr, and assume **w ≥ 10¹²·D²**. Let s be an integer with
**|s − w(b − 1)/2| ≤ b√w/10** (in Lean: `25 * (2*s - w*(b-1))^2 ≤ b^2 * w` in ℤ). Then, for I = {0, …, m − 1} and
for I = {1, …, m}: (b − 1)ν_I(s) = R_P(s)(1 + η) with |η| ≤ (b − 1)/m; #{n ∈ I : s_b(P(n)) = s} = 0 if R_P(s) = 0;
and otherwise

  **#{n ∈ I : s_b(P(n)) = s} = m·(b − 1)·ν_I(s)·U_w(s)·(1 + ϑ),  |ϑ| ≤ 4·10⁵·D/√w.**

For fixed d, b, P (and a′) the hypothesis w ≥ 10¹²D² holds for all large m and 4·10⁵D/√w → 0 (§5.5): D grows like
log w. The thresholds are 2^220, 2^1380, 2^8284 for d = 2, 3, 4 (the written B₀(d) are 2^218.4, 2^1365.1,
2^8152.3) [bc §3]; no a′ ≤ log₂ b is needed. The Lean statement is `crude_C` in `Scratch/Defs.lean`.

### 5.2 The complete list of crude constants

| constant | value | where |
|---|---|---|
| ρ | 24/25, valid for ‖t‖ ≥ 1/(3b), b ≥ 10; 17 blocks halve: (24/25)¹⁷ ≤ 1/2 | core (D2) |
| τ | 1/(b + 1); slack b⁻³ (needs D ≥ K₂ + 2) | core (D2) |
| arc constant | 2 | core (D3) |
| G | ⌊log₂ b⌋ + 5 (≥ ln b + 4) | `Params` |
| k (exponent in (K)) | 2: G^(2g) ≤ b | `crude_threshold` |
| κ₀ | 1 | |
| m₁ | a′ + A + 5 | |
| T₀, T(j) | b^(2m₁), b^(2m₁)·4^j | |
| K₁, K₂ | 2e·m₁ + a′ + 1, 2f·m₁ + 2 | |
| Y | 2m₁ | |
| Λ (stabilisation) | K₁·L₂ | D5 |
| D | 2g(L₂ + 1)m₁ | |
| W (lower end of w) | 2D + 34·g·L₂·m₁² (≤ D²) | |
| E_small, E_big, E_add | 8/b^(A+3), 6/b^(A+4), 1/b^(A+2) | §5.3 |
| uniform digits | U_N ≤ 13/(bR); Lipschitz 3042/(bR)²; U_N ≥ 1/(48bR) for |2x − S| ≤ bR/4; R = ⌊√N⌋ | D6 |
| flatness | (Hi − Lo)/Lo ≤ 292032·D/R | D6.7 |
| window, range, error | b√w/10; w ≥ 10¹²D²; 4·10⁵·D/√w | §5.4 |

### 5.3 The generic hypotheses hold (`crude_coreHyp`, `crude_Eadd`)

Facts about the exponents used (from `WeylTop.expo_props`, `expE_succ`): g ≥ 10, f ≥ e ≥ 2 (hence 2e + 1 ≤ g
and 2e + 2f + 4 ≤ 2g), e + f ≥ 8. Facts about b: from b ≥ 2^(2g(2⌈log₂g⌉+3)): b ≥ 2^220; from b ≥ 2^(2a+c+4):
2^a ≤ b, 2^(2a+1) ≤ b, 2^(c+1) ≤ b, 2^(c+3) ≤ b; and b < 2^L₂.

**(K′) G^(2g) ≤ b** (`crude_threshold`; the crude form of (K), exponent 2g instead of 3g). Let n := ⌊log₂ b⌋ ≥ E := 2g·t, t := 2⌈log₂ g⌉ + 3; G = n + 5 and
b ≥ 2^n. Claim: (n + 5)^(2g) ≤ 2^n for all n ≥ E. Base: 2^t = 8·(2^⌈log₂g⌉)² ≥ 8g² and
E + 5 = 4g⌈log₂ g⌉ + 6g + 5 ≤ 4g² + 6g + 5 ≤ 8g² (⌈log₂ g⌉ ≤ g by `Nat.clog_le_iff_le_pow`, `Nat.lt_two_pow_self`;
g ≥ 3), so (E + 5)^(2g) ≤ (2^t)^(2g) = 2^E. Step: for μ := n + 5 ≥ 4g, (μ + 1)^(2g) ≤ 2μ^(2g), because
(μ + 1)^k·(μ − k) ≤ μ^(k+1) for k ≤ μ (induction on k: (μ + 1)(μ − k − 1) ≤ μ(μ − k)) and μ − 2g ≥ μ/2. [bc §3.]
**`hG`**: ln b < L₂·ln 2 ≤ L₂ (`Real.log_two_lt_d9` or ln 2 ≤ 1), so ln b + 4 ≤ L₂ + 4 = G.

**`hQ`, `hV`, `hp`, `hs`.** Q_T₀ = 2^a·b^a′·b^(2em₁) ≤ b^(1+a′+2em₁) = b^K₁. V_T₀ = 2^(c+1)·b·b^(2fm₁) ≤ b^K₂.
2Q_T₀² = 2^(2a+1)·b^(2a′+4em₁) ≤ b^(2K₁−1), so p₀ ≤ 2K₁ − 1 (`Nat.clog_le_iff_le_pow`). 2V_T₀ + 1 ≤ 4V_T₀ =
2^(c+3)·b^(1+2fm₁) ≤ b^K₂, so s₀ ≤ K₂. And with a′ + 1 ≤ m₁, A + 3 ≤ m₁, L₂ ≥ 1, 4e + 2f = 2g:
- 2K₁ − 1 = 4em₁ + 2a′ + 1 ≤ (4e + 2)m₁ ≤ D;  K₂ = 2fm₁ + 2 ≤ D;
- **`hD`**: K₁ + K₂ + 2 = 2(e + f)m₁ + a′ + 5 ≤ (2e + 2f + 1)m₁ ≤ D;
- **`hLamD`**: Λ = K₁L₂ ≤ (2e + 1)m₁L₂ ≤ D; **`hLam`** is D5;
- (used below) K₂ + A + Y + 1 = (2f + 2)m₁ + A + 3 ≤ (2f + 3)m₁ ≤ D.
**`hw`**: 2D ≤ W ≤ w. **`hTmono`, `hT`, `hT0`**: clear.

**`hsmall` with E_small = 8/b^(A+3).** By D4 (crude summation) the sum is ≤ 8b·G^(2a′+4)·b^(−m₁)
(c₀ = 2a′ + 4; if p_T + s_T < c₀ use G^(p_T+s_T) ≤ G^c₀). G^(2a′+4) ≤ (G^(2g))^(a′+1) ≤ b^(a′+1), as
2a′ + 4 ≤ 2g(a′ + 1) and G ≥ 1. So the sum is ≤ 8·b^(a′+2−m₁) = 8/b^(A+3).

**E_big ≤ 6/b^(A+4) when W ≤ w ≤ b^A.** p₀ + s₀ ≤ 2K₁ − 1 + K₂ = 2g·m₁ + 2a′ + 3 ≤ 2g(m₁ + a′ + 1), so
G^(p₀+s₀) ≤ b^(m₁+a′+1). Each of the three terms of the bracket is ≤ b^(−Y) = b^(−2m₁):
(i) 2πN′·b^K₂/b^D ≤ 8·b^A·b^K₂/b^D ≤ b^(A+1+K₂−D) ≤ b^(−Y) (π ≤ 4: `Real.pi_le_four`; 8 ≤ b);
(ii) N′ ≥ W − 2D = 34gL₂m₁² ≥ 17·(K₁ + 2)·Y·L₂, because K₁ + 2 = 2em₁ + a′ + 3 ≤ (2e + 1)m₁ ≤ g·m₁ and Y = 2m₁;
so ⌊N′/(K₁ + 2)⌋ ≥ 17YL₂ and (24/25)^⌊N′/(K₁+2)⌋ ≤ ((24/25)¹⁷)^(YL₂) ≤ 2^(−YL₂) ≤ b^(−Y);
(iii) N′ ≥ 17(K₁ + 2)YL₂ ≥ K₁ + 2 + Y, so b^(K₁+2)/b^N′ ≤ b^(−Y).
Hence E_big ≤ 2·b^(m₁+a′+1)·3·b^(−2m₁) = 6/b^(A+4), and
**E_small + E_big ≤ 8/b^(A+3) + 6/b^(A+4) ≤ 1/b^(A+2)** (8b + 6 ≤ b²).
[bc §4: all of this in exact integers for 64 parameter sets, d = 2, …, 6; the shell sums with the true values of
p_T, s_T for d ≤ 3.] Also W ≤ D²: 2D + 34gL₂m₁² ≤ 4g(L₂+1)m₁ + 34g(L₂+1)²m₁² ≤ 40g(L₂+1)²m₁² ≤ 4g²(L₂+1)²m₁².

### 5.4 Proof of the crude Theorem C from the core

1. `polyData_C` (D7): `PolyData b w d a′ 1 P m₁ m` for m₁ ∈ {0, 1}; `count_eq`: the count is m·Pr.
2. A := max(1, `Nat.clog b w`) gives w ≤ b^A (`Nat.le_pow_clog`); w ≥ 10¹²D² ≥ D² ≥ W. So `crude_coreHyp`,
   `crude_Eadd` apply: `Esmall + Ebig ≤ 1/b^(A+2)`.
3. Flatness. N := w − 2D, R := ⌊√N⌋. From w ≥ 10¹²D² and D ≥ 1: √w ≥ 10⁶D, R ≥ √(w − 2D) − 1 ≥ 0.9√w, R ≥ 3,
   and 8bN ≤ 2^⌊N/2⌋ (b < 2^L₂, L₂ + 3 ≤ D ≤ N/8, N ≤ 2^(N/4)). For 0 ≤ v ≤ 2D(b − 1):
   2(s − v) − N(b − 1) = (2s − w(b − 1)) + 2(D(b − 1) − v), of modulus ≤ b√w/5 + 2Db ≤ 0.2000021·b√w ≤ bR/4.
   So D6.7 gives Lo ≥ 1/(48bR), (Hi − Lo)/Lo ≤ 292032·D/R ≤ 324480·D/√w. [bc §5.]
4. R_P(s) = 0: `RP_zero`. Otherwise `nu_bracket` gives (b − 1)ν ≥ R_P(1 − (b − 1)/m) ≥ 1/2: by `PolyData.size`,
   b^w ≤ 2b^(a′+1)m^d, and w ≥ D ≥ a′ + 2d + 2 (D ≥ 2g(a′ + 6), g ≥ d), so m^d ≥ b^(2d), m ≥ b² ≥ 2(b − 1).
   U_w(s) ≥ Lo (proof of `core_B`). So the main term is ≥ mlow := 1/(96bR).
5. `core_rel`: |ϑ| ≤ 292032·D/R + 96bR/b^(A+2) ≤ 324480·D/√w + 96/(b√w) ≤ 4·10⁵·D/√w
   (R ≤ √w ≤ b^A/√w). ∎

### 5.5 The limit (`crude_C_tendsto`, last milestone of the crude package)

For fixed d, b, a′: with k := `Nat.clog 2 w` (so w > 2^(k−1), and ⌈log_b w⌉ ≤ k), D_cr ≤ c₁(k + c₂) with
c₁ := 2g(L₂ + 1), c₂ := a′ + 6. `tendsto_pow_const_div_const_pow_of_one_lt` (k⁴/2^k → 0) gives: for every ε > 0
there is w₀ with 10¹²D_cr² ≤ w and 4·10⁵D_cr/√w ≤ ε for all w ≥ w₀. And w → ∞ with m: P(m) ≥ ℓm^d/2 ≥ m
(`poly_size`) and `Nat.lt_digits_length_iff`. State: `∀ ε > 0, ∃ m₀, ∀ m ≥ m₀, ∀ w, w = (digits b P(m)).length →
10^12 * D^2 ≤ w ∧ 4*10^5*D/√w ≤ ε ∧ (b-1)/m ≤ ε`.

## 6. The exact package: how it uses the core, and its numerical inequalities

### 6.1 Instantiating the core

`exact_coreHyp`: for `p := params d b a' κ₀ A` under `HypB`, the instance is `CoreHyp b w p.D a e c f a' κ₀ p.K₁
p.K₂ ⌈lam b * p.K₁⌉₊ (b^p.m₀) (Real.log b + 4) (fun j => b^p.m₀ * 2^j) Es` with (a, e, c, f) = expo d. Fields:
`hb` from N2; `hG` trivial; `hQ`, `hV` = item 1; `hD`, `hLamD` = item 5; `hLam` = `stabIndex_lam`; `hp`, `hs` =
items 2, 4; `hw` = item 4; `hsmall` = D4 (exact summation) with `G_pow_le` (k = 3, (K)). Then
`Eadd_le : Es + Ebig … ≤ 2·b^(−1.2A−3/2)`: Es ≤ 6.82·b^(1+(3+2a′+κ₀)/(3g)−2m₀/3) ≤ 6.82·b^(−1.2A−5/3+1/g) ≤
b^(−1.2A−3/2) (item 7, N10); Ebig ≤ 2·b^((g·m₀+2a′+κ₀+2)/(3g))·3·b^(−Y) = 6·b^(−1.2A−2) ≤ b^(−1.2A−3/2) (items 2,
6, 8, N11, N14). The three terms of the bracket of `Ebig` are ≤ b^(−Y) exactly as in PROOF "Each term of η′",
with ρ = 24/25. Theorem B (i) is then `core_B` with the pair of `edge_pair` (Lemma 8.2: (Hi − Lo)/Lo = ε(b, w, s)
identically, after division by e^(−u)); (iii) is `core_rel` with mlow := 1.36·b⁻¹w^(−1.1535) (`main_lower`).
Lemma 8.2's interval: for 0 ≤ v ≤ 2X, y := y₀ + X − v has y₀² − 2|y₀|X ≤ y² ≤ y₀² + 2|y₀|X + X² (as written).

Only the **final** constants of Theorems B and C are fixed by the statements; every intermediate rounded
value of §7.3, §9.3, §9.4, §10.2 may be replaced by a cruder one that still gives the final constant. The list
below uses that freedom and says so.

### 6.2 The inequalities, with the cheapest strategy

Cost: c = cheap (a few lines of `norm_num`/`linarith`), m = moderate (10–40 lines, `Real.rpow` or several steps),
E = expensive.

| id | inequality | where | strategy | cost |
|---|---|---|---|---|
| N1 | e^(151/30) < 155 (so φ₁₀(151) < 0, x₀(g) > 151) | 7.4 (a) | e^5 = (e¹)⁵ (`Real.exp_one_pow`), `Real.exp_one_lt_d9`; e^(1/30) ≤ 30/29 from `Real.one_sub_le_exp_neg`; `norm_num` | c |
| N2 | ln b > 151 ⟹ 2^151 ≤ b; then 8 ≤ b, 36 ≤ b, 7^15 ≤ b, b² ≥ 6.1·10⁷ in ℕ | 7.4 (b) | b = exp(ln b) ≥ (exp 1)^151 ≥ 2^151 (`Real.add_one_le_exp`); the rest `norm_num` in ℕ. Replaces "12 ≤ b^(1/2), 13.62 ≤ b^(1/15), b² − 1 ≥ 10^131" | c |
| N3 | (K): 3g·ln(ln b + 4) ≤ ln b ⟹ (ln b + 4)^(3g) ≤ b | 7.4 (b) | `Real.log_pow`, `Real.log_le_log_iff`, `Real.exp_log` | c |
| N4 | 2^(2a+c+4) ≤ b used directly in ℕ (2^a ≤ b, 2^(c+3) ≤ b, …); L ≥ 2a + c + 4 never needed as a real statement except in item 8 (L ≥ 1) | 7.4 (c) | `pow_le_pow_right₀` | c |
| N5 | log_b(2π) ≤ 1 (written: ≤ 0.05; 1 suffices in item 6 because K₁ + a′ + 2 ≥ a′ + 3 ≥ a′/15 + 0.4 + 1) | 7.4 (c) 6 | `Real.pi_le_four`, `Real.logb_le_logb` | c |
| N6 | ln(ln b + 4) ≥ 5, hence g ≤ ln b/15 | §10.2 | e⁵ < 155 as N1 | c |
| N7 | (24/25)^17 ≤ 1/2 and (25/24)^17 ≥ 2 | 7.5 | `norm_num` | c |
| N8 | 2^(1/3) ≤ 1.26, 2^(−2/3) ≤ 0.63, 2·1.26/(1 − 0.63) ≤ 6.82 | 7.5 small sums | cube both sides (`Real.rpow_natCast`, `← Real.rpow_mul`), 1.26³ ≥ 2, 0.63³ ≥ 1/4 | m |
| N9 | Σ_{j<J} r^j ≤ 1/(1 − r) for 0 < r < 1 | 7.5 | `geom_sum_lt` | c |
| N10 | 6.82 ≤ b^(1/15) ≤ b^(1/6−1/g) | 7.5 | 6.82^15 ≤ 2^151 ≤ b [bc §8]; `Real.rpow_le_rpow_of_exponent_le` (g ≥ 10) | m |
| N11 | 6 ≤ b^(1/2) | 7.5 large sums | `Real.le_sqrt`, 36 ≤ b | c |
| N12 | exponent arithmetic of items 6, 7 and of E_small, E_big (linear in A, a′, κ₀, m₀ after clearing 3g) | 7.4, 7.5 | `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `field_simp`, `nlinarith` with g ≥ 10 | m |
| N13 | G^n ≤ b^(n/(3g)) from (K) | 7.5 | `Real.rpow_natCast`, `Real.rpow_le_rpow`, `← Real.rpow_mul` | m |
| N14 | (24/25)^N_ρ ≤ b^(−Y) from N_ρ ≥ c_ρ·L, c_ρ = 17Y | 7.5 (ii) | exp/log: 17·ln(25/24) ≥ ln 2 from N7 (`Real.log_pow`, `Real.log_le_log`); `Real.rpow_def_of_pos` | m |
| N15 | ζ(2) = π²/6, ζ(4) = π⁴/90 | 8.1 (b) | `hasSum_zeta_two`, `hasSum_zeta_four` | c |
| N16 | 0.2·(b²/(b² − 1))² ≤ 0.2001 for b ≥ 64 | 8.1 (c) | b² ≥ 4096, rational | c |
| N17 | π²(1 − b⁻²)/24 ≥ 0.4111 for b ≥ 64 | 8.1 (d), (e) | `Real.pi_gt_d6` | c |
| N18 | √(π/6) ≤ 0.7237; σ_N√(2π) ≤ 0.7237·b√N | 8.1 (d), §9.4 | `Real.pi_lt_d6`, `Real.sqrt_le_left` | c |
| N19 | √π·√(aθ₀²) ≥ 1 when aθ₀² ≥ 1.6444 | 8.1 (e) | π·1.6444 ≥ 1 | c |
| N20 | ∫_ℝ e^(−aθ²)cos(2πθy)dθ = √(π/a)e^(−π²y²/a); ∫_ℝ θ⁴e^(−aθ²)dθ = (3/4)√π·a^(−5/2) | A5 | `fourierIntegral_gaussian` (t = 2πy, real part); `integral_rpow_mul_exp_neg_mul_rpow` (p = 2, q = 4) on `Ioi 0`, doubled by evenness, `Real.Gamma_nat_add_half 2` | **E** |
| N21 | ε_U*(N) ≤ 0.21/N for N ≥ 64 | 8.1 end | e^(0.4111N) ≥ (0.4111N)⁸/8! (`Real.pow_div_factorial_le_exp`), √N ≤ N, 2^N ≥ N³; no logarithmic derivative [bc §8] | m |
| N22 | ∫_{1/b}^{1/2}(2bθ)^(−N)dθ ≤ 2^(−N)/(b(N − 1)) | 8.1 (d) | primitive −(2bθ)^(1−N)/(2b(N − 1)), `intervalIntegral.integral_eq_sub_of_hasDerivAt` (or `integral_zpow`) | m |
| N23 | ∫_{θ₀}^∞ e^(−aθ²)dθ ≤ e^(−aθ₀²)/(2aθ₀) | 8.1 (e) | compare with (θ/θ₀)e^(−aθ²), primitive −e^(−aθ²)/(2a), `MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`, `integrable_mul_exp_neg_mul_sq` | **E** |
| N24 | D ≥ 60; λ ≤ 10⁻³ ⟹ w ≥ 10⁶D² ≥ 3.6·10⁹, w/N ≤ 1.0000000334 | §9.3 | ℕ and ℚ arithmetic | c |
| N25 | b²/(b² − 1) ≤ 1 + 10⁻⁸ (written 10⁻¹³¹; 6·1.0000000334·(1 + 10⁻⁸) ≤ 6.0000003 still) | §9.3, §9.4 | N2 | c |
| N26 | e^u ≤ w^0.6534001 from u ≤ 0.6534001·ln w; 6.0000003·0.1089 ≤ 0.6534001 | §9.3 | `Real.rpow_def_of_pos`, `Real.exp_le_exp` | c |
| N27 | e^0.0121 ≤ 1.0123; e^x − 1 ≤ xe^x; 1 − e^(−x) ≤ x | §9.3 | `Real.one_sub_le_exp_neg` (e^x ≤ 1/(1 − x)); `Real.add_one_le_exp` | c |
| N28 | w^(−0.3465999) ≤ w^(−1/3) ≤ 1/1500 for w ≥ 3.6·10⁹ (written: 0.2100001·w^(−0.3465999) ≤ 1.03·10⁻⁴; the cruder 1.41·10⁻⁴ gives denominator ≥ 0.98776 and still 25 and 0.43) | §9.3 | `Real.rpow_le_rpow_of_exponent_le`; 1500³ ≤ 3.6·10⁹, `Real.rpow_natCast` | m |
| N29 | 12.0000006·1.0123 + 12.0062 ≤ 24.155; 24.155/0.98776 ≤ 25; 0.4200002/0.98776 ≤ 0.43 [bc §8] | §9.3 | `norm_num` | c |
| N30 | 0.21/w ≤ 0.01·w^(−0.6534001) (from w^(1/3) ≥ 1500 ≥ 21); 0.999·0.99/0.7237 ≥ 1.36; 2/1.36 ≤ 1.48; w^(−1.1534001) ≥ w^(−1.1535) | §9.4 | N28, `norm_num` | c |
| N31 | (b − 1)/M ≤ 10⁻³ under (ii) | §9.4 | in ℕ: M^d ≥ b^(w−κ₀−a′)/2 ≥ b^(2d) ⟹ M ≥ b² (no real exponent 6·10⁶) | c |
| N32 | (b − 1)/M < 2·b^(1−(w−κ₀−a′)/d) | (iii) | d-th root in `Real.rpow`: `Real.rpow_natCast`, `Real.rpow_le_rpow`, 2^(1/d) ≤ 2 | m |
| N33 | §10.2 chain: 1/ln 2 ≤ 1.4427; m₀ ≤ 1.8A + a′/g + 5.05; D₁ ≤ (1.9g + 6.7)x ≤ 2.57gx; K₁ + 2 ≤ 1.14gx; D ≤ 1.663gx² ≤ 0.111x³; c_ρ ≤ 33.48x; ⌈c_ρL⌉ ≤ 48.4x²; W_low ≤ 4x⁴ ≤ e^x; (0.33√x + 1)·0.111x³ ≤ 10⁻³·e^(x/2) for x = ln w ≥ 151 | §10.2 | `Real.log_two_gt_d9`; ceilings by `Nat.ceil_lt_add_one`; each line `nlinarith`; e^x ≥ x⁶/6!, e^(x/2) ≥ (x/2)¹²/12! (`Real.pow_div_factorial_le_exp`) instead of the monotonicity of Λ [bc §8] | **E** (long, not deep) |
| N34 | thresholds: for d = 2, …, 6, x̄ − 0.01 < x₀(g_d) ≤ x̄ with x̄ = 151.38, 946.23, 5650.73, 32060.29, 173188.48; B₀(d) ≤ e^x̄ | §11 | ⟺ e^(x̄/(3g)) ≥ x̄ + 4 and e^((x̄−0.01)/(3g)) < x̄ + 3.99 (`phi_g_strictMono`); e^(n+r) = (e¹)^n·e^r with `Real.exp_one_gt_d9`/`Real.exp_one_lt_d9`, e^r by `Real.sum_le_exp_of_nonneg` / `Real.exp_bound'` with 14 terms. Relative margins 1.2·10⁻⁴ … 1.5·10⁻⁷ [bc §8] | **E** (ten large `norm_num`) |
| N35 | "≈ 2^218.40" etc. | §0.4, §11 | not part of the theorems (approximations of rounded values); optional: `Real.log_two_gt_d9`, `Real.log_two_lt_d9` | c, optional |
| N36 | tables at A = 1, a′ = 0, κ₀ = 1, prime-power b: m₀ = 6, K₁, K₂, D(1) = 60, 228, 1068, c_ρ(1), 10⁶D(1)² (d = 2, 3, 4) | §11 | `WeylTop.expo_table`, `lam_prime_pow`, `Nat.ceil_eq_iff`, `norm_num` | c |
| N37 | b = 10^j: λ_b = log₂ 10, D(1) = 370; λ_b = L when v₂(b) = 1 | §11 | `Nat.primeFactors`, `Finset.sup'_le`, `Finset.le_sup'`; 2^202 < 10^61 < 2^203 | m |
| N38 | W_low(1) = 7,639,836 at b = 2^1366 and 7,636,277 at b = 10^411; these are the least powers ≥ e^946.23 | §11 | c_ρ = 884/10 + 17/46 exactly; 13301/4004 < log₂ 10 < 2136/643 from 2^13301 < 10^4004, 10^643 < 2^2136 [bc §8]; 1365·ln 2 < 946.23 ≤ 1366·ln 2 by the d9 bounds; 10^410 < e^946.23 ≤ 10^411 by exp bounds as N34 | m |
| N39 | d = 3, every A ≥ 1: D(A) ≤ 67.6A + 190.1 and the two displayed forms of the error | §11 | ceilings, `linarith` | c |

Honest summary of cost: N20/N22/N23 with `U_eq_integral` are the only genuinely delicate analysis (the `LLT`
modules, ≈ 850 lines); N33 and N34 are long and tedious but mechanical; everything else is cheap once the
`Real.rpow` bridge lemmas of §2.10 are collected in one small file (`Exact/Rpow.lean`, ≈ 80 lines, inside
`Defs`).

## 7. Milestones

**Crude package (`digitsum-crude`).**

| id | content | depends on | risk |
|---|---|---|---|
| C0 | the package; `DigitSumCore` and `DigitSumCrude` with every definition of §2 and every statement of §3.1–3.15 with `sorry`; `lake build` passes; `Check.lean` | `Scratch/Defs.lean`, `Scratch/Try1.lean` | low |
| C1 | `Core/Compare` and `Core/Generic` proved **from the still unproved statements** of the modules they import | C0 | **highest**: validates `CoreHyp` and every interface |
| C2 | `Core/Arc`, `Core/Fourier`, `Core/Dist` | C0 | high (Arc) |
| C3 | `Core/Uniform`, `Core/Model` | C0 | high (Model) |
| C4 | `Core/Phi`, `Core/Envelope` | C0 | medium |
| C5 | `Core/Smooth`, `Core/Transfer`, `Core/Residue`, `Core/PolySize`, rest of `Core/Basic` | C0 | medium (Smooth) |
| U1 | `Crude/Unimodal`, `Moments`, `MaxLip`, `Flat` | C0 (statements of `Core/Uniform`, `Core/Phi`) | medium |
| C6 | `Crude/Params` | C0 | medium |
| C7 | `Crude/Main`: `crude_C`; no `sorry` in the package; axioms; README; mirror | all above, package A's `invTop` | low |
| C8 | `crude_C_tendsto` | C7 | low |
| C9 | independent rebuild and audit of the statements against §2 and §5.1 | C7 | |

**Exact package (`digitsum-exact`).**

| id | content | depends on | risk |
|---|---|---|---|
| X0 | the package; `Defs`; every statement of §3.16 with `sorry` | C0 | low |
| X1 | `LLT.Kernel`, `LLT.Integrals`, `LLT.Main` (Lemma 8.1) | C0 (statement `U_char`) | **highest in this package** |
| X2 | `Threshold`, `Lambda`, `Params`, `Eadd` | X0, C0 | medium |
| X3 | `Edge`, `TheoremB` | X1, X2, C1–C5 | medium |
| X4 | `Range`, `TheoremC` (with `theoremC_large`, `theoremC_tendsto`) | X2, X3 | medium (long) |
| X5 | `Numbers` | X2, package A's `expo_table` | low (tedious) |
| X6 | no `sorry`; axioms; README; mirror; independent audit | all | |

**Order with two formalisers** (F1 logic, F2 analysis), riskiest first:
1. F1: C0 (alone; nobody else starts before C0 builds).
2. F1: C1, then C2, C3, C4, C5. F2: X0 (only `Defs` and the `LLT` statements), then **X1** (it is independent of
   the core's proofs), with U1 inserted before X1 if the crude package is wanted first.
3. F1: C6, C7 (crude Theorem C complete), C8. F2: finishes X1, then X2.
4. F1: X3. F2: X4 (`Range` first: it needs only X2). Then X5 (either), C9 and X6 (fresh agents).

Estimated effort in relay legs (one leg ≈ 500–700 proved lines): core ≈ 6–7, crude ≈ 2–3, exact ≈ 6–7.

## 8. Risks and open choices

### 8.1 Risks, most serious first

1. **`Core/Compare` (C1).** The argument is long and mixes ℕ, ℤ, ℚ, ℝ, ℂ: natural subtractions (`w - 2*D`,
   `w - 1 - i`, `K₁ + 2`), products over `range D ∪ Ico (w-D) w` and `Ico D (w-D)`, casts of rationals. Nothing
   in it was compiled for this blueprint beyond the statements. Mitigation: it is the first milestone after the
   skeleton, done against `sorry`'d inputs, so that a wrong interface costs one leg, not five. If a structural
   hypothesis is missing in `CoreHyp`, add a field: both instances (§5.3, §6.1) have room.
2. **The local limit theorem with integrals (X1).** `U_eq_integral`, N20, N22, N23 need interval integrals,
   improper integrals, integrability side goals and the complex Gaussian Fourier transform. Mathlib has every
   ingredient (verified names in §6.2), but this is where a runner can lose a whole leg. Mitigation: start it
   in parallel at once; the crude package does not depend on it; D8 removes the double series.
3. **Statement drift and silent weakening.** Twenty-odd definitions feed the final statements; a changed cast
   or a truncated subtraction can make a hypothesis vacuous (for instance `w - 2*D` when `2D > w`, `(b:ℝ) - 1`
   against `((b - 1 : ℕ) : ℝ)`, `Nat.clog b w` at w ≤ 1, `toNat` of a negative value). Mitigation: §2 is the
   reference; `PolyData.range` and `hw : 2*D ≤ w` are hypotheses everywhere; the audit (C9, X6) compares with
   §2, §5.1 and PROOF §0.3–0.4 line by line; `lam`, `x0`, `height` have their characterising lemmas.
4. **`Core/Model` (`chiJ_expansion`, `chiMod_coeff`)**: the split of a product over positions into edge and
   middle, and e(J·P(n)/(b − 1)) with rational x_J cast to ℝ. Medium.
5. **`Core/Smooth`**: Mathlib's API for `Rat.den` is thin (`Rat.sub_den_dvd`, `Rat.den_dvd`, `Rat.reduced`); all
   statements were phrased with "∃ z : ℤ, … = z" and divisibility of naturals to avoid `Rat.den` of products.
6. **Volume of numerics in the exact package** (N33, N34): no mathematical risk; `norm_num` on 100-digit
   rationals was not timed.
7. **Package A's interface** (`InvTop`, `weyl`, `ee`, `distInt`, `invTop`, `expo_props`, `expE_succ`,
   `expo_table`: names as in its skeleton of 2026-12-11 16:20 UTC). If A renames, only `Core/Transfer`,
   `Crude/Main`, `Exact/TheoremB`, `Exact/Numbers` change.
8. **Build time.** `import Mathlib` costs 8–35 s per file on eventeo; a clean build of ≈ 35 modules is of the
   order of 15–25 minutes with two jobs. Build single modules while proving.

### 8.2 Open choices (the director's)

- **O1. The crude window.** As designed: |s − w(b−1)/2| ≤ b√w/10 (0.35 σ_w), elementary, no integral. The
  alternative is to let the crude package wait for X1 and use Lemma 8.1; then the crude theorem has the written
  window 0 ≤ C ≤ 0.33√(ln w) and D6 (≈ 780 lines) is not written, but the crude package is no longer
  independent of the riskiest module. Recommendation: keep the design, and after X1 add the wide-window crude
  statement as a corollary (`core_rel` + `edge_pair`, ≈ 150 lines) if it is wanted.
- **O2.** Theorem A as a hypothesis of the core (chosen) or imported as a theorem (then the core is `sorry`-free
  only when A is).
- **O3.** `x0` by `sInf` with `x0_spec` (chosen) or by `Classical.choose` of existence and uniqueness.
- **O4.** Whether `Numbers` proves the thresholds for d = 5, 6 (in the table of §11; two of the ten expensive
  evaluations each) and the "≈ 2^…" approximations (N35; I would leave them out).
- **O5.** The form of the limit statement (F8) is mine; the written sentence is informal.
- **O6.** Constant 2 instead of 4 in the arc lemma (chosen: it is what the Lean proof gives).

### 8.3 What would change the architecture

(i) `compare` not provable from `CoreHyp` as stated: add fields (cheap). (ii) The narrow crude window rejected:
move `LLT.*` into a library `DigitSumLLT` of `digitsum-crude`, delete `Crude/Unimodal … Flat`, change §5.4
step 3 and the statement of §5.1; the core is untouched. (iii) Lemma 8.1 unformalisable in reasonable time:
the exact Theorem B (i) cannot then be stated-and-proved as written (ε_U* is in its statement); Theorem C
exact would still follow from any LLT with error ≤ 0.21/N in the window, but there is no cheaper source of one.
(iv) If package A ends with different exponents or a different shape of `InvTop`: only `Transfer` and the two
`Params` modules are touched, because the core is generic in (a, e, c, f).

### 8.4 Not settled by this blueprint

- No proof of `Core/Compare`, `Core/Arc`, `Core/Model`, `Core/Smooth` or of any `LLT` lemma was compiled; the
  line counts are estimates from the paper proofs and from LEAN7 (1,518 lines for a smaller theorem).
- Whether `norm_num` closes N34 and the 4004-digit comparisons of N38 in acceptable time.
- The exact Lean form of `U_eq_integral` (interval integral of a real integrand, as stated, or of a complex
  one) is left to the X1 runner.
- `theoremC_large` and `theoremC_tendsto` are stated here in words only (F8, §3.16).

## Appendix. Mathlib names that do **not** exist in v4.36.0 (tried), and pitfalls

`Nat.digits_lt_base_pow_iff`, `Nat.lt_base_pow_iff_digits_le`, `Nat.digits_len` (use `Nat.digits_length_le_iff`,
`Nat.lt_digits_length_iff`, `Nat.length_digits`); `Equiv.piFinSucc` (use `Fin.consEquiv`); `Finset.prod_sub_prod_le`,
`norm_prod_sub_prod_le` (prove Lemma 3.5); `geom_sum_le` (use `geom_sum_lt`); `round_neg`, `abs_sub_round_le`
(use `abs_sub_round`, `round_le`); `div_le_div_iff`; `Rat.den_mul_den_dvd`, `Rat.den_div_natCast_dvd`;
`EulerSine.tendsto_euler_sin_prod` (it is `Real.tendsto_euler_sin_prod` / `Complex.tendsto_euler_sin_prod`);
`integral_cexp_neg_mul_sq_add_real_mul_I` is in namespace `GaussianFourier`; `Real.log_one_sub_le`,
`one_sub_div_pow_le_exp_neg`; `Nat.coprime_self_sub_one`; `Finset.card_le_two_iff`; `Finset.sum_range_mul`;
`intervalIntegral.integral_finset_sum`; `MeasureTheory.integral_re`; `Finset.inner_mul_le_norm_mul_norm`
(use `Finset.sum_mul_sq_le_sq_mul_sq`). `Finset.prod_le_prod` is the ordered-monoid version: for real factors
use `Finset.prod_le_prod₀`, `Finset.prod_le_one₀`, `Finset.prod_nonneg`. `pow_le_pow_left`, `pow_le_pow_right`
are `pow_le_pow_left₀`, `pow_le_pow_right₀`; `lt_of_pow_lt_pow_left₀`. From LEAN7/NOTES: `push_neg` is
deprecated (`push Not`); `dif_pos`/`if_pos` are deprecated.

## Appendix B. The final statements in Lean, verbatim from the compiled `Scratch/Defs.lean`

(Inside `namespace DigitSum`, `open Finset WeylTop Polynomial`; the definitions are those of §2. The file on
eventeo, `~/research/leanc/scratch/Scratch/Defs.lean`, compiles with 12 `sorry` warnings and no error.)

```lean
def Dcr (d b a' A : ℕ) : ℕ := 2 * gE d * (Nat.log 2 b + 2) * (a' + A + 5)

theorem crude_C (d : ℕ) (hd : 2 ≤ d) (b : ℕ)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (H : ℕ) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (m : ℕ) (hm : (d * H) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (D : ℕ) (hD : D = Dcr d b a' (max 1 (Nat.clog b w))) (hwD : 10 ^ 12 * D ^ 2 ≤ w)
    (s : ℤ) (hs : 25 * (2 * s - w * ((b : ℤ) - 1)) ^ 2 ≤ (b : ℤ) ^ 2 * w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ, |ϑ| ≤ 4 * 10 ^ 5 * D / Real.sqrt w ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ))

structure HypB (d b a' κ₀ w M : ℕ) (A : ℝ) (P : ℤ[X]) (m₁ : ℤ) : Prop where
  hd : 2 ≤ d
  hb : B0 d ≤ b
  PD : PolyData b w d a' κ₀ P m₁ M
  hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d
  hA : 1 ≤ A
  hw : (params d b a' κ₀ A).Wlow ≤ w ∧ (w : ℝ) ≤ (b : ℝ) ^ A

theorem theoremB_i {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (hpos : epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s)) :
    |prob M (fun t => (sP b w P m₁ t : ℤ) = s) - ((b : ℝ) - 1) * nu b P m₁ M s * U b w s|
      ≤ epsB b w (params d b a' κ₀ A).D s * (((b : ℝ) - 1) * nu b P m₁ M s * U b w s)
        + 2 * (b : ℝ) ^ (-1.2 * A - 3 / 2)

theorem theoremB_ii {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    epsU (w - 2 * (params d b a' κ₀ A).D) * Real.exp (uB b w (params d b a' κ₀ A).D s)
      < Real.exp (-nuM b w (params d b a' κ₀ A).D s) ∧
    epsB b w (params d b a' κ₀ A).D s
      ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w) + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))

theorem theoremB_iii {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ} (h : HypB d b a' κ₀ w M A P m₁)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (params d b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    (RP b P s = 0 → prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 ∧ nu b P m₁ M s = 0) ∧
    (RP b P s ≠ 0 →
      1.36 * (b : ℝ)⁻¹ * (w : ℝ) ^ (-1.1535 : ℝ) ≤ ((b : ℝ) - 1) * nu b P m₁ M s * U b w s ∧
      ∃ ϑ : ℝ, |ϑ| ≤ 25 * ((C + 1) * (params d b a' κ₀ A).D / Real.sqrt w)
            + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ) ∧
        prob M (fun t => (sP b w P m₁ t : ℤ) = s)
          = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)) ∧
    1.48 * (b : ℝ) ^ (-1.2 * A - 1 / 2) * (w : ℝ) ^ (1.1535 : ℝ) ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ))

theorem theoremC (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a') (ha2 : (a' : ℝ) ≤ Real.logb 2 b)
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℝ) (hA : A = max 1 (Real.logb b w))
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hcase : b ≤ w ∨ ((params d b a' 1 1).Wlow ≤ w ∧ w < b ∧
      (C + 1) * (params d b a' 1 1).D / Real.sqrt w ≤ 1 / 1000)) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * (params d b a' 1 A).D / Real.sqrt w + 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ))
            + 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ))

theorem U_gaussian (b N : ℕ) (hb : 64 ≤ b) (hN : 4 ≤ N) (x : ℤ) :
    |Real.sqrt (sig2 b N) * Real.sqrt (2 * Real.pi) * U b N x
        - Real.exp (-((x : ℝ) - cen b N) ^ 2 / (2 * sig2 b N))| ≤ epsU N
```

Notes for the audit: in `crude_C` and `theoremC`, `nu b P m₁ m s` is ν over I = {m₁, …, m₁ + m − 1} with
m₁ ∈ {0, 1}; `count` uses Mathlib's `Nat.digits`; `w` is the digit length of P(m); `hpos` is "P(n) ≥ 0 for every
integer n ≥ 0"; the window of `crude_C` is 25(2s − w(b − 1))² ≤ b²w ⟺ |s − w(b − 1)/2| ≤ b√w/10; `theoremB_iii`
states the zero case and the relative form, the bracket for (b − 1)ν_I(s) is `theoremB_bracket` (§3.16).
