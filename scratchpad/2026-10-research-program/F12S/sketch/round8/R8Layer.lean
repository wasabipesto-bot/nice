import R8Defs

/-!
# Round 8 design sketch, part 2: the tent/alias layer and the generic-weight cost lemmas (`R8Layer`)

SKETCH FILE: every `sorry` is intended; each is the body of a statement for a builder (`F12S/DESIGN-ROUND8.md`
Part 2). No kernel cost (no `decide` on data). Groups:
* T (tents, SL (6)–(7)): `alias_sum`, `Ycoef_bounds`, `Ycoef_hasSum`, `xw_evenW`, `yw_evenW`;
* M (the master inequality of the spaced-lift test, SL (6) averaged with Fejér weights, XII15 Lemma C);
* S (spacing and the origin `loss`, NB §1);
* G (round 6's `split'`, `box_le'`, `out_le`, `line_le` for abstract `EvenW` weights: ports, proofs copied).

Hypotheses and degenerate values (design §2.3), tested before freezing: `a ≤ 0` excluded (`0 < a`); `a = 1/2`
excluded where the Poisson argument needs `2a < 1` (`a < 1/2`); `g = 0` excluded (`1 ≤ g`); `i = 0` in
`alias_sum` gives `Y_0 = 2a/3` (checked on paper: `∫ (1 − |t|/a)₊² = 2a/3`); `h ≤ 0` excluded (`0 < h`) in
`xw_evenW`; empty `boxDirs` (`I = 0`) needs `0 ≤ θ` in `box_le_G` (the round-6 defect of `joint`, `box_le`), so it
is included; `x`, `y` negative or odd excluded by `EvenW`.
-/

namespace F12S.R8

open Real Finset F12S F12S.R6

/-! ## Group T -/

/-- T1 (SL (7)): the aliases of cell frequency `i` along any translate of `ℤ/g` have total weight `Y_i`
(Poisson summation: the transform of `ξ ↦ H(β+ξ)H(i−β−ξ)` is supported in `[−2a, 2a] ⊂ (−1, 1)`) -/
theorem alias_sum (g : ℕ) (hg : 1 ≤ g) {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (β : ℝ) (i : ℤ) :
    HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i) := by
  sorry

/-- T2: `0 ≤ Y_i ≤ Y/i²`, `Y = 1/(2π²a²)` (by `|sin 2πai| ≤ π|i|(1 − 2a)`) -/
theorem Ycoef_bounds {a : ℝ} (ha : 0 < a) (ha2 : a ≤ 1 / 2) {i : ℤ} (hi : i ≠ 0) :
    0 ≤ Ycoef a i ∧ Ycoef a i ≤ 1 / (2 * π ^ 2 * a ^ 2 * (i : ℝ) ^ 2) := by
  sorry

/-- T3: `Σ_i Y_i = 1` (evaluation at the centre) -/
theorem Ycoef_hasSum {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) : HasSum (Ycoef a) 1 := by
  sorry

/-- T4: the address weights are `EvenW` -/
theorem xw_evenW {w h : ℝ} (hh : 0 < h) : EvenW (fun j => |coef w h j|) := by
  sorry

/-- T5: the cell weights are `EvenW` -/
theorem yw_evenW {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) : EvenW (Ycoef a) := by
  sorry

/-! ## Group M: the master inequality of the spaced-lift test -/

/-- M1 (SL (6)–(7) with NB §1's parameters, averaged by Fejér weights of half-width `T = ⌊(⌈m/10⌉ − 5)/2⌋`, every
nonzero mode bounded by XII15 Lemma C): for a long non-unit digit, with `β = x³/(g·m)`, `Z = m/d`,

    w·a²/g ≤ Σ_{s ≠ 0} (w·H(s/g)²/g)·fejK T (s·β) + Σ_{(i,j) ≠ 0} x_j·Y_i·ρ_T(r(i,j)).

The address trapezoid `(w, h)` sits in the square address arc (`w + h < g(1/10 − 5/M)`). -/
theorem master_SL {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000)) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let β : ℝ := (x : ℝ) ^ 3 / ((gN m x : ℝ) * m)
      let Z : ℕ := m / dN m x
      w * aNB ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          wtG (fun j => |coef w h j|) (Ycoef aNB) ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) := by
  sorry

/-! ## Group S: the origin under the spacing assumption (NB §1) -/

/-- S1: if C12.66's branch (i) fails, `‖jβ‖ > 300/m` for `1 ≤ j ≤ 64` (reduce the nearest fraction; `g ∣ x³`;
`m/d > 64`) -/
theorem spacing_of_not_branch1 {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : 1 < gN m x) (hB : ¬ Branch1 m x) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 64) :
    300 / (m : ℝ) < |(j : ℝ) * (x : ℝ) ^ 3 / ((gN m x : ℝ) * m) -
      round ((j : ℝ) * (x : ℝ) ^ 3 / ((gN m x : ℝ) * m))| := by
  sorry

/-- S2: the origin's nonconstant terms cost at most NB's `loss` (Fejér kernel through `|s| ≤ 64`, the `s⁻⁴` tail
of `H(s/g)²` beyond) -/
theorem loss_le {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hB : ¬ Branch1 m x) {w : ℝ} (hw : 0 ≤ w) :
    let g : ℝ := gN m x
    let T : ℕ := ((m + 9) / 10 - 5) / 2
    let β : ℝ := (x : ℝ) ^ 3 / ((gN m x : ℝ) * m)
    (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) ≤
      w * ((2 * aNB / 3 - aNB ^ 2 / g) * (16000000 / (600 * (16000000 / 20 - 3))) ^ 2 +
        2 * g ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3)) := by
  sorry

/-! ## Group G: round 6's cost lemmas for abstract weights (ports; the round-6 proofs use only `EvenW`) -/

/-- G1: round 6 `split'` with `|coef P.w P.h ·| ↦ x`, `|coef P.p P.c ·| ↦ y`, `P.w ↦ x 0`, `P.p ↦ y 0` -/
theorem split_G {Z Z₀ T : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (I : ℕ) (hZ : Z₀ ≤ Z)
    (hZ0 : 0 < Z₀) (hT : 0 < T) {S b₀ : ℝ}
    (hS : Real.sqrt Z / T ≤ S) (hb : 1 / (4 * Real.sqrt T) ≤ b₀) (hs : 0 < S - b₀) :
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else wtG x y ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
      S * ((∑' j : ℤ, x j) * (∑' i : ℤ, y i) - x 0 * y 0) +
      axisExG x y (S - b₀) Z R + boxExG x y (S - b₀) Z₀ I Z R + outExG x y Z₀ I Z R + lineExG x y Z₀ Z R := by
  sorry

/-- G2: round 6 `box_le'` (E1–E4, the joint prime-power bill) for abstract weights -/
theorem box_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (I Qmax : ℕ)
    (hQ : 2 * I ^ 2 ≤ Qmax) (hZ : Z₀ ≤ Z)
    (hZ0 : 2 ≤ Z₀) (h5 : ¬ 5 ∣ Z) (hR : IsCoprime R (Z : ℤ)) (s : ℝ)
    (Bd Cd Ulo : ℕ × ℤ → ℝ) (θ : ℝ) (H : ℕ → ℝ) (hθ : 0 ≤ θ)
    (hU : ∀ D ∈ boxDirs I, 0 < Ulo D ∧ Ulo D ≤ (1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)))
    (hB : ∀ D ∈ boxDirs I, fPG x y Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ Bd D)
    (hBU : ∀ D ∈ boxDirs I,
      fPG x y Z₀ s (min (I / D.1) (I / D.2.natAbs)) D.1 D.2.natAbs
        ((1 / 2) * Real.logb 2 ((Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤ Bd D + Cd D * Ulo D)
    (hC : ∀ D ∈ boxDirs I, 0 ≤ Cd D ∧ Cd D ≤ θ)
    (hH : ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ D ∈ (boxDirs I).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), Cd D ≤ H q) :
    boxExG x y s Z₀ I Z R ≤ ∑ D ∈ boxDirs I, Bd D + θ * Real.logb 2 Z₀ +
      ∑ q ∈ (Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q), max 0 (H q - θ) * Real.logb 2 q.minFac := by
  sorry

/-- G3: round 6 `out_le` (F2) for abstract weights -/
theorem out_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (I : ℕ) (hI : 1 ≤ I)
    (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) (hR : IsCoprime R (Z : ℤ)) :
    outExG x y Z₀ I Z R ≤
      let A₁ : ℝ := (Z₀ : ℝ) ^ (-(1 / 4 : ℝ))
      let V₃ : ℝ := ((I : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ)
      let Vy : ℝ := ∑' i : ℤ, if i = 0 then 0 else y i
      let Ky : ℝ := ∑' i : ℤ, if i = 0 then 0 else Real.sqrt |(i : ℝ)| * y i
      let Ux : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
      let Hx : ℝ := ∑' j : ℤ, if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j
      let u' : ℝ := 2 * ∑' j : ℕ, x ((I : ℤ) + 1 + j)
      let v' : ℝ := 2 * ∑' i : ℕ, y ((I : ℤ) + 1 + i)
      (2 * A₁ * (2 * blockMaxSum x I * Ky + 2 * blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) I * Vy) +
         V₃ * u' * Vy) +
      (2 * A₁ * (2 * blockMaxSum y I * Hx + 2 * blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * y i) I * Ux) +
         V₃ * v' * Ux) := by
  sorry

/-- G4: round 6 `line_le` (G1) for abstract weights -/
theorem line_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀) :
    lineExG x y Z₀ Z R = 0 ∨
      ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
        ((rN Z R L n : ℝ) ^ 2 * ((L : ℝ) ^ 2 + (n : ℝ) ^ 2) < Z₀) ∧
        lineExG x y Z₀ Z R ≤ (2 / Real.sqrt (rN Z R L n)) *
          ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * x (((k : ℤ) + 1) * n) * y (((k : ℤ) + 1) * L) := by
  sorry

end F12S.R8
