import F12S.Defs

/-!
# Round 6, shared definitions (`R6Base`)

Every declaration of the sketch `F12S/sketch/round6/R6Defs.lean` that is not a theorem, copied verbatim
(`F12S/BRIEF-LEG6.md` rule 4). No theorem, no `sorry`. Import reduced to `F12S.Defs` (which imports Mathlib).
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

/-! ## Group T: the trapezoid on ℝ/ℤ and its Fourier series (XII15 §5; not in Mathlib) -/

/-- the periodic trapezoid `U_{w,h}` of XII15 §5: mean `w`, smoothing `h`, centred at 0; equal to 1 on
`‖y‖ ≤ (w − h)/2`, to 0 on `‖y‖ ≥ (w + h)/2`, linear in between -/
noncomputable def trap (w h y : ℝ) : ℝ :=
  max 0 (min 1 (((w + h) / 2 - |y - round y|) / h))

/-- its Fourier coefficients: `w` at 0, `sin(πwn)·sin(πhn)/(π²hn²)` otherwise -/
noncomputable def coef (w h : ℝ) (n : ℤ) : ℝ :=
  if n = 0 then w else Real.sin (π * w * n) * Real.sin (π * h * n) / (π ^ 2 * h * (n : ℝ) ^ 2)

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

end F12S.R6
