import F12S.Remaining11

/-!
# Round 6 design sketch, part 1: the target, the trapezoids, the denominators

SKETCH FILE: the theorems below are STATEMENTS for builders to prove; every `sorry` is intended. Nothing here is
part of the package `F12S/conj12s/`. Written for `F12S/DESIGN-ROUND6.md`, Part 2 (groups T and A).

Target: the field `c12_69` of `F12S.Remaining11` (C12.69, `contrib/lumen/progression-grid/PROOF.md`, "PG" below).
Other texts: NB = `nonunit-box/PROOF.md` (C12.66), SL = `spaced-lifts/PROOF.md` (C12.63), XII15 =
`PUSH24/XII15/PROOF.md`.
-/

namespace F12S.R6

open Real Finset F12S

/-! ## The field, verbatim -/

/-- the type of the field `c12_69` of `Remaining11`, copied verbatim -/
def Field69 : Prop :=
  ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU

/-- `Field69` is the field (definitional check against the package) -/
example (R : Remaining11) : Field69 := R.c12_69

/-! ## Group T: the trapezoid on ℝ/ℤ and its Fourier series (XII15 §5; not in Mathlib) -/

/-- the periodic trapezoid `U_{w,h}` of XII15 §5: mean `w`, smoothing `h`, centred at 0; equal to 1 on
`‖y‖ ≤ (w − h)/2`, to 0 on `‖y‖ ≥ (w + h)/2`, linear in between -/
noncomputable def trap (w h y : ℝ) : ℝ :=
  max 0 (min 1 (((w + h) / 2 - |y - round y|) / h))

/-- its Fourier coefficients: `w` at 0, `sin(πwn)·sin(πhn)/(π²hn²)` otherwise -/
noncomputable def coef (w h : ℝ) (n : ℤ) : ℝ :=
  if n = 0 then w else Real.sin (π * w * n) * Real.sin (π * h * n) / (π ^ 2 * h * (n : ℝ) ^ 2)

/-- T1: the Fourier series converges absolutely to the trapezoid at every point -/
theorem trap_hasSum {w h : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (y : ℝ) :
    HasSum (fun n : ℤ => ((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * y)) ((trap w h y : ℝ) : ℂ) := by
  sorry

/-- T2: the inverse-square envelope of the coefficients -/
theorem coef_abs_le {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) :
    |coef w h n| ≤ 1 / (π ^ 2 * h * (n : ℝ) ^ 2) := by
  sorry

/-- T3: absolute summability -/
theorem coef_summable {w h : ℝ} (hh : 0 < h) : Summable (fun n : ℤ => |coef w h n|) := by
  sorry

/-- T4: range and support of the trapezoid -/
theorem trap_range (w h y : ℝ) : 0 ≤ trap w h y ∧ trap w h y ≤ 1 := by
  sorry

theorem trap_support {w h y : ℝ} (hh : 0 < h) (hy : 0 < trap w h y) : |y - round y| < (w + h) / 2 := by
  sorry

/-- T5 (PG §4, projection; SL (9), XII15 Lemma E): the instantaneous line sum equals the integral of the
product along the line, and is at least `w − (1−p)·⌈N(w+h)⌉/N` (shown here as the integral bound only) -/
theorem line_integral_lower {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) (n : ℤ) (hn : n ≠ 0) (V y : ℝ) :
    (w : ℝ) - (1 - p) * (Nat.ceil ((n.natAbs : ℝ) * (w + h)) : ℝ) / n.natAbs ≤
      ∫ v in (0 : ℝ)..1, trap w h (V - v) * trap p c (y + n * v - 1 / 2) := by
  sorry

/-! ## Group A: arithmetic of the relation `Q·x³ = g(mA + u)` (PG §§1–2, §5; XII15 Lemma G) -/

/-- e = gcd(m, Q²x³) -/
def eN (m Q x : ℕ) : ℕ := Nat.gcd m (Q ^ 2 * x ^ 3)
/-- Z = m/e -/
def ZN (m Q x : ℕ) : ℕ := m / eN m Q x
/-- B = gcd(Q, t) -/
def BN (Q t : ℕ) : ℕ := Nat.gcd Q t
/-- e₋ = lcm(d, B) -/
def eLo (d Q t : ℕ) : ℕ := Nat.lcm d (BN Q t)
/-- e₊ = gcd(d·B², g·Q·t) -/
def eHi (g d Q t : ℕ) : ℕ := Nat.gcd (d * BN Q t ^ 2) (g * Q * t)
/-- r(i,j) = Z / gcd(Z, i + jR) -/
def rN (Z : ℕ) (R i j : ℤ) : ℕ := Z / Int.gcd (Z : ℤ) (i + j * R)

/-- A1 (XII15 Lemma G for the table's steps, PG §1): the step of the row `(g, d)` divides `x³/g`, hence
`gcd(g, Q·step)` divides `t`; inputs failing this are impossible -/
theorem step_dvd {m x Q : ℕ} {A u : ℤ} (hm : 0 < m) (hA : Adm m) (hx : 1 ≤ x)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u))
    {s : ℕ} {bs : List ℕ} (hrow : rowTbl (gN m x) (dN m x) = some (s, bs)) :
    (Nat.gcd (gN m x) (Q * s) : ℤ) ∣ u := by
  sorry

/-- A2 (PG §2): B = gcd(Q,t) = gcd(Q,m); e₋ ∣ e ∣ e₊; g ∣ e -/
theorem e_bounds {m x Q : ℕ} {A u : ℤ} (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (hxm : x < m)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u ≠ 0) :
    BN Q u.natAbs = Nat.gcd Q m ∧ eLo (dN m x) Q u.natAbs ∣ eN m Q x ∧
      eN m Q x ∣ eHi (gN m x) (dN m x) Q u.natAbs ∧ gN m x ∣ eN m Q x := by
  sorry

/-- A3 (PG §2): the reduced denominator of `Q²(i + jR)x³/m` is `Z / gcd(Z, i + jR)`, for every `R` -/
theorem den_eq (m x Q : ℕ) (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (R : ℤ) (i j : ℤ) :
    Lumen.Projection.den m (x : ℤ) R Q (i, j) = rN (ZN m Q x) R i j := by
  sorry

/-- A4: `R` is a unit modulo `Z` (since `g ∣ e`), so the axes have denominators `Z / gcd(Z, index)` -/
theorem R_unit {m x Q : ℕ} {R : ℤ} (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (hxm : x < m)
    (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) : IsCoprime R (ZN m Q x : ℤ) := by
  sorry

theorem axis_den {Z : ℕ} {R : ℤ} (hZ : 0 < Z) (hR : IsCoprime R (Z : ℤ)) {j : ℤ} (hj : j ≠ 0) :
    (Z : ℝ) ≤ |(j : ℝ)| * rN Z R 0 j ∧ (Z : ℝ) ≤ |(j : ℝ)| * rN Z R j 0 := by
  sorry

/-- A5 (NB §4, XII15 Lemma D(i)): `Z ∣ r(v)·r(v′)·det(v, v′)` -/
theorem det_dvd' {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (i j i' j' : ℤ) :
    (Z : ℤ) ∣ (rN Z R i j : ℤ) * rN Z R i' j' * (i * j' - i' * j) := by
  sorry

/-- A6: on a line, the k-th multiple has denominator `r / gcd(k, r)` -/
theorem den_multiple {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (L n : ℤ) (k : ℕ) (hk : 1 ≤ k) :
    rN Z R (k * L) (k * n) = rN Z R L n / Nat.gcd k (rN Z R L n) := by
  sorry

/-- A7 (PG (5)): along the exceptional line `(L, n)`, `H₀ = Z/r` divides `L³t² + g·n³·Q²` -/
theorem elim5 {m x Q : ℕ} {A u R : ℤ} (hm : 0 < m) (hQ : 1 ≤ Q) (hx : 1 ≤ x) (hxm : x < m)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u))
    (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (L n : ℤ) :
    ((ZN m Q x / rN (ZN m Q x) R L n : ℕ) : ℤ) ∣ L ^ 3 * u ^ 2 + (gN m x : ℤ) * n ^ 3 * (Q : ℤ) ^ 2 := by
  sorry

/-- A8 (PG §4): at g = d = 4 the input Q = 4, t = 8 is impossible -/
theorem no_4_4_4_8 {m x : ℕ} {A u : ℤ} (hm : 0 < m) (hx : 1 ≤ x) (hg : gN m x = 4) (hd : dN m x = 4)
    (hrel : (4 : ℤ) * (x : ℤ) ^ 3 = 4 * ((m : ℤ) * A + u)) (hco : Int.gcd 4 A = 1) (hu : u.natAbs = 8) :
    False := by
  sorry

/-- A9 (SL §1, XII15 Lemmas B, G): `(g, d)` is one of the seven table rows -/
theorem gd_rows {m x : ℕ} (hm : 440 < m) (hA : Adm m) (hx : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hL : Long (m + 1) x) :
    (gN m x, dN m x) ∈ ([(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)] : List (ℕ × ℕ)) := by
  sorry

end F12S.R6
