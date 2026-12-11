# digitsum-exact: Theorems B and C as written, in Lean 4 + Mathlib

Library `DigitSumExact`: Theorem B (the local limit theorem on an interval) and Theorem C (all 0 ≤ n < m in a fixed
base) with the constants of the written proof `DAN12/C10U/PROOF.md`, the explicit local limit theorem for sums of
uniform digits (Lemma 8.1), the threshold B₀(d), and two headline corollaries. No `sorry`, no `axiom`, no
`native_decide`. The generic part of Theorem B (the comparison of the characteristic function with the model, the
inversion, the residue law, the size of P on [0, m]) is the library `DigitSumCore` of the sibling package
`digitsum-crude`, and Theorem A is package `weyl-top`; both enter by import. The blueprint `LEANC/BLUEPRINT.md` is the
authority for every definition and statement.

## Build

Lean `v4.36.0`, Mathlib `v4.36.0` (pinned in `lake-manifest.json`, same revisions as `digitsum-crude`). The package
requires, by relative path, **`../weyl-top`** (package A, `WeylTop`) and **`../digitsum-crude`** (`DigitSumCore`),
so the three directories must sit side by side:

```
leanc/
  weyl-top/
  digitsum-crude/
  digitsum-exact/
```

```
cd digitsum-exact
lake exe cache get          # once, only if .lake/packages is empty (or link it to ../digitsum-crude/.lake/packages)
lake build                  # whole package (about 18 300 jobs, almost all Mathlib replays)
lake env lean Check.lean    # axioms of the main statements
```

`Check.lean` prints `[propext, Classical.choice, Quot.sound]` for every statement it lists: the two headline
statements, `theoremB_i`, `theoremB_ii`, `theoremB_iii`, `theoremB_bracket`, `theoremC`, `theoremC_large`,
`theoremC_tendsto`, `theoremC_gaussian`, `U_gaussian`, `epsU_le`; and the statements of `Numbers` (§11), for which
see "Numbers of §11" below.

## The two headline statements

`DigitSumExact/Headline.lean`. Both are corollaries of Theorem C (`theoremC_large`, `theoremC_tendsto`,
`theoremC_gaussian`), stated so that one line says what the whole development proves.

**In ordinary mathematics.** Let d ≥ 2, b an integer with b ≥ B₀(d), P ∈ ℤ[X] of degree d with positive leading
coefficient and P(n) ≥ 0 for every integer n ≥ 0, and C ≥ 0 a real number. Then for every ε > 0 there is m₀ such
that for every m ≥ m₀, with w the number of base-b digits of P(m), and for every integer s with
|s − w(b − 1)/2| ≤ C·b·√w:

1. |#{0 ≤ n < m : s_b(P(n)) = s} − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s);
2. the same with U_w(s) replaced by the Gaussian density exp(−(s − c_w)²/(2σ_w²))/√(2πσ_w²), where
   c_w = w(b − 1)/2 and σ_w² = w(b² − 1)/12.

When R_P(s) = 0 both say that no n < m has s_b(P(n)) = s. Here s_b is the base-b digit sum, R_P(s) the number of
residues x mod b − 1 with P(x) ≡ s (mod b − 1), and U_w(s) the probability that w independent digits, uniform on
{0, …, b − 1}, sum to s.

**In Lean** (compiled statements; `#print axioms`: `[propext, Classical.choice, Quot.sound]` for both):

```lean
theorem digit_sum_local_limit (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s)

theorem digit_sum_local_limit_gaussian (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w)))
```

(all in `namespace DigitSum`). The definitions a reader needs, verbatim:

```lean
-- DigitSumCore/Exponents.lean (expA … expF are package A's exponents a_d, …, f_d of Theorem A)
def gE (d : ℕ) : ℕ := 2 * expE d + expF d

-- DigitSumExact/Defs.lean
/-- `x₀(g)`: the zero of `x − 3g·ln(x + 4)` on `(3g − 4, ∞)` (characterised by `x0_spec`) -/
noncomputable def x0 (g : ℝ) : ℝ := sInf {x : ℝ | 3 * g - 4 < x ∧ 0 ≤ x - 3 * g * Real.log (x + 4)}

/-- `B₀(d) = max(e^{x₀(g)}, 2^{2a+c+4}, e^{40})` (PROOF §0.3) -/
noncomputable def B0 (d : ℕ) : ℝ :=
  max (Real.exp (x0 (gE d))) (max ((2 : ℝ) ^ (2 * expA d + expC d + 4)) (Real.exp 40))

/-- `c_N = N(b − 1)/2` -/
noncomputable def cen (b N : ℕ) : ℝ := N * ((b : ℝ) - 1) / 2
/-- `σ_N² = N(b² − 1)/12` -/
noncomputable def sig2 (b N : ℕ) : ℝ := N * ((b : ℝ) ^ 2 - 1) / 12

-- DigitSumCore/Basic.lean
/-- `R_P(s)` -/
noncomputable def RP (b : ℕ) (P : ℤ[X]) (s : ℤ) : ℕ :=
  ((range (b - 1)).filter fun x : ℕ => P.eval (x : ℤ) ≡ s [ZMOD ((b : ℤ) - 1)]).card

-- DigitSumCore/Uniform.lean
/-- `U_N(x)`: the probability that `N` independent uniform digits sum to `x` -/
noncomputable def U (b N : ℕ) (x : ℤ) : ℝ :=
  ((univ.filter fun f : Fin N → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card : ℝ) / (b : ℝ) ^ N
```

`x0_spec` (`Threshold.lean`) proves that `x0 g` is the unique zero of x − 3g·ln(x + 4) on (3g − 4, ∞) for g ≥ 10,
and `B0_le_iff` that `B0 d ≤ b` iff ln b > 3g − 4, 3g·ln(ln b + 4) ≤ ln b, 2^(2a+c+4) ≤ b and ln b ≥ 40.

**Conventions a reader should know.**

- `B0 d` is a **real** number and `hb : B0 d ≤ b` compares it with the cast of the natural b. B₀(d) ≥ e^40, so
  b ≥ 2^151 follows (`b_ge_of_B0`); for d = 2, 3, 4, B₀(d) ≤ e^151.38, e^946.23, e^5650.73 (§11, `Numbers`).
- w is `(Nat.digits b k).length` for k = P(m) as a natural (`Int.toNat`; P(m) ≥ 0 by `hpos`, so `toNat` loses
  nothing). `Nat.digits b 0 = []`, so w = 0 at P(m) = 0; that cannot happen for m ≥ m₀ (P(m) → ∞).
  s_b(P(n)) is `(Nat.digits b (P.eval n).toNat).sum`, the digit sum with Mathlib's convention (little-endian list,
  no leading zeros; the sum does not depend on that).
- `U b w s` is defined for every integer s and is **0 outside {0, …, w(b − 1)}** (positive inside, for b ≥ 1). For m ≥ m₀ the
  window lies inside that range (the proof gives U_w(s) = G·(1 + r) with |r| < 1, G the Gaussian density), so
  U_w(s) > 0 there; where R_P(s) = 0, (1) and (2) say exactly that the count is 0. `RP b P s` is a natural number,
  cast to ℝ in the statements; it depends only on s mod b − 1.
- The constant C is **fixed before m₀**: m₀ depends on d, b, P, C, ε. (Theorem C itself and `theoremC_tendsto` give
  the uniform version, 0 ≤ C ≤ 0.33√(ln w).) The count is over `Finset.range m` = {0, …, m − 1}; `theoremC`
  also covers {1, …, m}.
- The window is `|(s : ℝ) − cen b w| ≤ C * b * √w`, i.e. |s − w(b − 1)/2| ≤ C·b·√w with the real cast of s; with
  C = 0 it allows only s = c_w (when c_w is an integer).
- In the Gaussian form, `-((s : ℝ) - cen b w) ^ 2` is −((s − c_w)²) (Lean's `-x ^ 2` is `-(x ^ 2)`), and
  `Real.sqrt (2 * Real.pi * sig2 b w)` is σ_w√(2π).

**Proof** (`headline_core`). Put a′ := ℓ.toNat, so ℓ ≤ b^a′ (`le_pow_toNat`). Given 0 < e ≤ 1, apply
`theoremC_tendsto` with ε″ := min(e, 0.43·X^(−1/3)), X := max(2^a′, e^(C²/0.1089)): for all large m, w ≥ b,
(b − 1)/m ≤ ε″, and the bound on |ϑ| is ≤ ε″ for every C′ in [0, 0.33√(ln w)]; at C′ = 0 the bound is
≥ 0.43·w^(−1/3), which forces w ≥ X, hence w ≥ 2^a′ and C ≤ 0.33√(ln w). Then `theoremC_large` with m₁ = 0 and case
(α) (w ≥ max(b, 2^a′); m ≥ (d·height P)² is part of m₀) gives count = 0 if R_P(s) = 0, else
count = m(b − 1)ν·U(1 + ϑ) and (b − 1)ν = R_P(1 + η), |ϑ|, |η| ≤ e, so count = m·R_P·U·(1 + δ) with
|δ| ≤ 2e + e² ≤ 3e. For the Gaussian form, `theoremC_gaussian` (w ≥ 64 since w ≥ b ≥ 2^151) gives U = G·(1 + r) with
|r| ≤ 0.21·w^(−0.3465999) ≤ 0.43·w^(−1/3) ≤ e. With e := min(1, ε/7): |δ| ≤ 3e ≤ ε and
|(1 + δ)(1 + r) − 1| ≤ 3e + e + 3e² ≤ 7e ≤ ε.

## Theorems B and C as proved, next to the written proof

### Theorem B (PROOF §0.3)

The written statement (§0.3): *Let d ≥ 2, b ≥ B₀(d) an integer, P ∈ ℤ[X] of degree d with leading coefficient ℓ,
1 ≤ ℓ ≤ b^a′ (a′ ≥ 0 an integer), I = {m₁, m₁ + 1, …, m₁ + M − 1} a set of M ≥ 1 consecutive integers, w ≥ 1 an
integer with 0 ≤ P(n) < b^w for every n ∈ I, κ₀ ∈ {1, …, g} with 2ℓM^d ≥ b^{w−κ₀} (S), A ≥ 1 real, and
W_low ≤ w ≤ b^A. For n uniform on I put s_P(n) := Σ_{i<w} digit_i(P(n)). Then:
(i) if e^{−ν₋} > ε_U·e^u, then |Pr_{n∈I}(s_P(n) = s) − (b − 1)ν_I(s)U_w(s)| ≤ ε(b, w, s)·(b − 1)ν_I(s)U_w(s) +
2b^{−1.2A−3/2};
(ii) if |s − c_w| ≤ C·b·√w with 0 ≤ C ≤ 0.33√(ln w), and λ := (C + 1)D/√w ≤ 10^{−3}, then the hypothesis of (i)
holds and ε(b, w, s) ≤ 25λ + 0.43·w^{−1/3};
(iii) (b − 1)ν_I(s) ∈ [R_P(s)(1 − η_I), R_P(s)(1 + η_I)] with η_I := (b − 1)/M < 2b^{1−(w−κ₀−a′)/d}; and under the
hypotheses of (ii): if R_P(s) = 0 then Pr_{n∈I}(s_P(n) = s) = 0 = ν_I(s); otherwise
(b − 1)ν_I(s)U_w(s) ≥ 1.36·b^{−1}w^{−1.1535} and Pr_{n∈I}(s_P(n) = s) = (b − 1)ν_I(s)U_w(s)·(1 + ϑ),
|ϑ| ≤ 25λ + 0.43·w^{−1/3} + 1.48·b^{−1.2A−1/2}w^{1.1535}, and 1.48·b^{−1.2A−1/2}w^{1.1535} ≤ 1.48·b^{−1/2}.*

In Lean (`DigitSumExact/TheoremB.lean`), the hypotheses are bundled in `HypB d b a' κ₀ w M A P m₁` (`Defs.lean`:
`2 ≤ d`, `B0 d ≤ b`, `PolyData b w d a' κ₀ P m₁ M` = degree, 0 < ℓ ≤ b^a′, 0 ≤ P(m₁ + t) < b^w for t < M, and
(S) as `b^w ≤ 2ℓM^d·b^κ₀`; `1 ≤ κ₀ ≤ gE d`; `1 ≤ A`; `Wlow ≤ w ∧ w ≤ b^A`), with `p := params d b a' κ₀ A` the
parameters m₀, K₁, K₂, τ₁, Y, c_ρ, D, W_low of §0.3 and `uB`, `nuP`, `nuM`, `epsB`, `epsU` the quantities
u, ν₊, ν₋, ε(b, w, s), ε_U* of §0.3/§0.1:

```lean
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

theorem theoremB_bracket {d b a' κ₀ w M : ℕ} {A : ℝ} {P : ℤ[X]} {m₁ : ℤ}
    (h : HypB d b a' κ₀ w M A P m₁) (s : ℤ) :
    |((b : ℝ) - 1) * nu b P m₁ M s - RP b P s| ≤ RP b P s * (((b : ℝ) - 1) / M) ∧
    ((b : ℝ) - 1) / M < 2 * (b : ℝ) ^ (1 - ((w : ℝ) - κ₀ - a') / d)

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
```

M ≥ 1 and w ≥ 1 are not stated separately: (S) forces M ≥ 1 and W_low ≤ w forces w ≥ 2. The η-bracket of (iii) is
its own theorem (`theoremB_bracket`), which needs no window, as in the written statement. The clause-by-clause
comparison with §0.3 is in the package's hand-over notes (all clauses equivalent).

### Theorem C (PROOF §0.4)

The written statement (§0.4): *Let d ≥ 2, b ≥ B₀(d) an integer, P ∈ ℤ[X] of degree d with leading coefficient
ℓ ≥ 1 and P(n) ≥ 0 for every integer n ≥ 0, a′ ≥ 0 an integer with ℓ ≤ b^{a′} and a′ ≤ log₂ b,
H := max(1, |γ₀|, …, |γ_{d−1}|), m ≥ (dH)² an integer, w := the number of base-b digits of P(m),
A := max(1, log_b w), and D := D(A), W_low := W_low(A) the parameters of §0.3 with κ₀ = 1 (D(1), W_low(1) those with
A = 1). Let 0 ≤ C ≤ 0.33√(ln w) and s an integer with |s − w(b − 1)/2| ≤ C·b·√w. Assume (α) w ≥ b, or (β)
W_low(1) ≤ w < b and (C + 1)·D(1)/√w ≤ 10^{−3}. Then #{0 ≤ n < m : s_b(P(n)) = s} = 0 if R_P(s) = 0, and otherwise
#{0 ≤ n < m : s_b(P(n)) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ), (b − 1)ν_m(s) = R_P(s)·(1 + η),
|ϑ| ≤ 25(C + 1)D/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465}, |η| ≤ (b − 1)/m. The same holds for {1, …, m}.
For fixed b and P, ϑ → 0 and η → 0 as m → ∞, uniformly in 0 ≤ C ≤ 0.33√(ln w).*

In Lean (`DigitSumExact/TheoremC.lean`; `height P` is H, `nu b P m₁ m s` is ν over {m₁, …, m₁ + m − 1}, m₁ ∈ {0, 1}):

```lean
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
```

Companions in the same module:

- `theoremC_large`, the **Remark** of §0.4 (*"Theorem C holds for every integer a′ ≥ 0 with ℓ ≤ b^{a′} when (α) is
  replaced by w ≥ max(b, 2^{a′}), and (β) needs no condition on a′"*): `theoremC` without `ha2` and with
  `hcase : max b (2 ^ a') ≤ w ∨ (β)`.
- `theoremC_tendsto`, the last sentence of §0.4 (§10.3): for d ≥ 2, **any b ≥ 2**, P of degree d with ℓ > 0 and
  any a′, for every ε > 0 there is m₀ with, for m ≥ m₀: b ≤ w, (b − 1)/m ≤ ε, and the bound on |ϑ| is ≤ ε for every
  0 ≤ C ≤ 0.33√(ln w). (ϑ is existential in `theoremC`, so "ϑ → 0" is stated as "the bound → 0".)
- `theoremC_gaussian`, the paragraph after Theorem C: for b ≥ B₀(d), w ≥ 64 and s in the window,
  U_w(s) = e^{−(s−c_w)²/(2σ_w²)}/(σ_w√(2π))·(1 + r′) with |r′| ≤ 0.21·w^{−0.3465999}.
- `U_gaussian` and `epsU_le` (`LLT/Main.lean`), Lemma 8.1: for b ≥ 64, N ≥ 4,
  |σ_N√(2π)·U_N(x) − e^{−(x−c_N)²/(2σ_N²)}| ≤ ε_U*(N), and ε_U*(N) ≤ 0.21/N for N ≥ 64.
- `theoremC'` (F5 of the blueprint): `theoremC` with any H ≥ 1 bounding |γ_i|, i < d, in place of `height P`.

## Module outline against the written proof

| written proof (PROOF.md) | blueprint | Lean |
|---|---|---|
| Theorem A (§0.2, §1) | package A | `WeylTop` (`../weyl-top`), entering the core as `InvTop` |
| §2–§7.3, Lemma 9.1, Lemma 10.1 (generic Theorem B) | §3.1–§3.14, D1–D4, D7, D9 | `DigitSumCore` (`../digitsum-crude`; see its README) |
| §0.1, §0.3, §0.4 definitions | §2.10 | `Defs` (`lam x0 B0 params epsU cen sig2 uB nuP nuM epsB height HypB`, `height_spec`) |
| Lemma 7.4 (a), (b): x₀, B₀, (K) | §3.16 | `Threshold` (`x0_spec`, `B0_le_iff`, `K_of_B0`) |
| §0.1 λ_b, Lemma 6.1 (b) | §3.16 | `Lambda` (`stabIndex_lam`, `params_D_primePow`) |
| Lemma 7.4 (c) items 1–8; §6.1 instance | §3.16, §6.1 | `Params` (`item1` … `item8`, `exact_coreHyp`) |
| end of Prop. 7.5 (E_small + E_big ≤ 2b^{−1.2A−3/2}) | §3.16, D4 | `Eadd` (`Es_le`, `Ebig_le`, `Eadd_le`) |
| Lemma 8.1 (a), (b): integral form, 𝒟 bounds | §3.16, D8 | `LLT/Kernel` (`U_eq_integral`, `Dker_le`, `Dker_ge`) |
| Lemma 8.1 (c)–(e), A5 Gaussian integrals | §3.16 | `LLT/Integrals` (`gauss_cos`, `gauss_fourth`, `T1_le`, `T2_le`, `T3_le`) |
| Lemma 8.1 | §3.16 | `LLT/Main` (`U_gaussian`, `epsU_le`) |
| Lemma 8.2, §9.3 | §3.16 | `Edge` (`edge_pair`, `epsB_le`) |
| §9.1–§9.4, Theorem B | §3.16 | `TheoremB` (`theoremB_i`, `_ii`, `_iii`, `theoremB_bracket`, `main_lower`) |
| §10.1 last term, §10.2 | §3.16 | `Range` (`last_term_le`, `range_alpha`) |
| §10.1, §10.3, §0.4 Remark and Gaussian paragraph | §3.16, F5–F8 | `TheoremC` (`theoremC_core`, `theoremC'`, `theoremC`, `theoremC_large`, `theoremC_tendsto`, `theoremC_gaussian`) |
| §0.4 "Numbers", §11 | §6.2, N34–N39 | `Numbers` |
| (headline corollaries; no written counterpart) | director's decision 7 | `Headline` (`digit_sum_local_limit`, `digit_sum_local_limit_gaussian`) |

## Where the Lean route differs from the written proof

No statement of Theorem B or C differs in meaning from §0.3/§0.4. The routes differ as follows.

**Departures of the blueprint (BLUEPRINT §4) used here** (through `DigitSumCore`, except D8):

- **D1** Lemma 7.3 by a finite Fourier transform over w(b − 1) + 1 points: no law ω_s, no integral; the comparison
  (7.1) is used only at those points.
- **D2** One elementary bound |φ₁(t)| ≤ 1 − (b − 1)³‖t‖²/(2b) replaces Lemmas 3.2 and 6.2 (ρ = 24/25, τ = 1/(b + 1)).
- **D3** The arc lemma with absolute distance |α − r| and constant 2.
- **D4** Small frequencies by finitely many shells with natural-number levels; the exact package sums with k = 3
  and gets E_small = 6.82·b·G^{c₀}·b^{−2m₀/3}, half the written 13.62.
- **D7** Lemma 10.1 without a derivative (two-sided bounds on m^i − n^i).
- **D8** The bounds on log 𝒟 in Lemma 8.1 (b) through finite Euler products (`Real.tendsto_euler_sin_prod`, ζ(2),
  ζ(4)) instead of the double series of log(sin πz/πz); the lower bound uses e^{−u−(2/3)u²} ≤ 1 − u directly.
- **D9** The envelope sum Σ_a g_c(a) ≤ ln b + 4 without the parity cases (written: exact value, ≤ ln b + 3.33).

D5 (a stabilisation index without λ_b) and D6 (sums of uniform digits without integrals) belong to the crude
package only: here the stabilisation index is ⌈λ_bK₁⌉ as written (`stabIndex_lam`) and the local limit theorem is
Lemma 8.1 as written.

**Cruder intermediate constants** (allowed by BLUEPRINT §6.1: only the final constants are fixed):

- §9.3, §9.4 (`Edge`, `TheoremB`): only D ≥ 1 is used (written D ≥ 60); w/N ≤ 1/0.99999; b² − 1 ≥ 0.99999b²;
  one exponent 0.6535 for both u and u_w (written 0.6534001 in §9.4); ν₊ ≤ 12.001λ, ν₋ ≤ 12.008λ;
  ε_U·e^u ≤ 0.2101·w^{−1/3}; denominator ≥ 0.98589. The final 25, 0.43, 1.36, 1.48 and b^{−1/2} are as written.
- §10.2 (`Range`): g ≤ x/3 (from (K) with ln(ln b + 4) ≥ 1; written g ≤ x/15), A ≤ x/151, m₀ ≤ 0.2x,
  K₁ ≤ 0.035x², D ≤ 0.06x³, W_low ≤ 0.2x⁴ ≤ x⁵/5! ≤ e^x; 1000(C + 1)D ≤ 60x⁴ ≤ (x/2)^{10}/10! ≤ e^{x/2}, so no
  monotonicity of Λ(x) is needed.
- §10.3 (`theoremC_tendsto`): proved for every b ≥ 2 with D ≤ K₀(1 + ln w) and the bound
  ≤ (3025K₀ + 1.91)·w^{−0.0465}, rather than with D ≤ 0.111(ln w)³.
- §0.4 Gaussian paragraph (`theoremC_gaussian`): e^{−(s−c_w)²/(2σ_w²)} ≥ w^{−0.6534001} from b² ≥ 6534001.
- Lemma 7.4 (c) and the end of Prop. 7.5 hold as written (item 2's p₀ = 2K₁ − 1 with equality; `Es_le` is tight
  at g = 10).

**Forms.** Hypotheses of Theorem B bundled (`HypB`); (S) multiplied out; M ≥ 1, w ≥ 1 implied; the bracket of (iii)
a separate theorem; Theorem C covers both index sets with `m₁ ≤ 1`, and its η clause holds for every s.
`range_alpha` takes a′ ≤ log₂ w instead of a′ ≤ log₂ b (a stronger lemma, serving the Remark). Internal LLT lemmas
carry the hypotheses (b > 0, b ≥ 2, a > 0) that their written versions state in words.

## Numbers of §11

Every number of §11 that is stated in `DigitSumExact/Numbers.lean` is proved there (no `sorry`, standard
axioms; the module compiles in about ten seconds, with rational certificates and `norm_num`, never
`native_decide`):

| statement | what it says |
|---|---|
| `exponent_table` | (a_d, e_d, c_d, f_d) for d ≤ 6, from package A |
| `threshold_d2` … `threshold_d6` | the zero x₀(g_d) to two decimals: 151.37 < x₀ ≤ 151.38 (d = 2), 946.22…946.23 (d = 3), 5650.72…5650.73 (d = 4), 32060.28…32060.29 (d = 5), 173188.47…173188.48 (d = 6), with what each statement bundles about B₀(d) |
| `params_table_d2`, `_d3`, `_d4` | the parameters m₀, K₁, K₂, c_ρ, D of §0.3 for prime-power bases (D = 228 for cubes) |
| `D_d3`, `D_d3_le`, `D_d3_pow_ten` | D = 167 + ⌈61·λ_b⌉ for cubes in a general base; its bound for prime powers and A ≥ 1; D = 370 for powers of ten |
| `lam_pow_ten`, `lam_two_mod_four` | λ_b = log₂ 10 for b = 10ʲ; λ_b = log₂ b for b ≡ 2 (mod 4) |
| `Wlow_d3_two`, `Wlow_d3_ten` | W_low = 7,639,836 at b = 2^1366 and 7,636,277 at b = 10^411 |
| `least_powers` | the least power of 2 and of 10 above the cube threshold |
| `beta_cond_iff` | the reading of condition (β) |
| `theoremC_d3` | Theorem C specialised to cubes in prime-power bases |

Not stated in Lean, hence not machine-checked: the approximations of §11 written with "≈" (for instance
B₀(2) ≈ 2^218.40 and the decimal forms 10^…); they are consequences of the thresholds above and carry no
weight in any theorem.

## What is NOT in Lean

- **Theorem A** is not in this package: it is package `weyl-top`, imported (its own README and audit).
- **§11 and the "Numbers" paragraph of §0.4:** see the section above; the approximations "≈ 2^{218.40}" etc. are
  not theorems (as §11 says) and are not stated.
- **Side facts not stated:** the converse "λ_b = 1 ⟹ b is a prime power" (§0.1; used nowhere); the instance
  a′ := ⌈log_b ℓ⌉ of the Remark (it is `theoremC_large` with a′ = `Nat.clog b ℓ.toNat`); the side inequalities of
  Lemma 7.4 (b) (12 ≤ b^{1/2}, 13.62 ≤ b^{1/15}, b² − 1 ≥ 10^{131}), replaced by b ≥ 2^151; Lemma 10.1 (a) for real
  x via the derivative (D7 proves the integer statement used).
- **Exact values replaced by bounds:** Lemma 3.1's exact envelope sum and its ≤ ln b + 3.33 (D9 proves ≤ ln b + 4);
  Lemmas 3.2 and 6.2 in their written generality (D2 proves the instances used); the law ω_s of Lemma 7.3 (D1).
- **The written intermediate constants** listed above (§9.3, §9.4, §10.2) are not proved at their written values;
  only the final constants are.
- **§0.5, §0.6, Appendix A, Appendix B** (outline, attribution, classical facts, provenance) are prose; the
  classical facts are Mathlib's or proved in the packages.
- **The computer checks** quoted in brackets in the written proof ([bc §…], grids, random polynomials) are
  replaced by proofs; none is formalised as a computation.
