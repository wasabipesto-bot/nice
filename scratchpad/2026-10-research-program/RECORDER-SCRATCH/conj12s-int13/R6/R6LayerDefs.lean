import R6Base

/-!
# Round 6, shared definitions of the layer (`R6LayerDefs`)

Every declaration of the sketch `F12S/sketch/round6/R6Layer.lean` that is not a theorem, copied verbatim
(`F12S/BRIEF-LEG6.md`, addendum of 16:17 UTC). No theorem, no `sorry`.
-/

namespace F12S.R6

open Real Finset F12S

/-- one parameter row of PG: `w` and `h` are absolute (that is, `g·(w/g)` and `.099999g − w`), `f` the
progression's relative length; `T = ⌊f·m⌋` -/
structure Par where
  w : ℚ
  h : ℚ
  p : ℚ
  c : ℚ
  f : ℚ

/-- the rational side conditions of PG §1 for `(g, Q, t)` at `M = 16·10⁶`, including the window inequality (3) -/
def SideOK (g Q t : ℕ) (P : Par) : Prop :=
  let M : ℚ := 16000000
  let α : ℚ := 1 / 10 - 2 * Q * P.f - 9 / M
  2 < P.f * M ∧ 0 < α ∧ P.w + P.h < g * (1 / 10 - 5 / M) ∧ 0 < P.h ∧ P.h ≤ P.w ∧ 0 < P.c ∧ P.c ≤ P.p ∧
    P.w + P.h < 1 ∧ P.p + P.c < 1 ∧ P.f * Q < 1 / 20 ∧
    g * (max 0 (1 - α * t) / (2 * Q) + t / (2 * M) + t * P.f) + 2 * g / M < 1 - P.p - P.c

/-- the weight of mode `(i, j)`: `y_i · x_j` -/
noncomputable def wt (P : Par) (ij : ℤ × ℤ) : ℝ := |coef P.p P.c ij.1| * |coef P.w P.h ij.2|

/-- `α(i,j) = 1/√r(i,j)` -/
noncomputable def alpha (Z : ℕ) (R : ℤ) (ij : ℤ × ℤ) : ℝ := 1 / Real.sqrt (rN Z R ij.1 ij.2)

/-- the clip `A₁(i² + j²)^{1/4}`, `A₁ = Z₀^{−1/4}` -/
noncomputable def clip (Z₀ : ℝ) (ij : ℤ × ℤ) : ℝ :=
  Z₀ ^ (-(1 / 4 : ℝ)) * (((ij.1 : ℝ) ^ 2 + (ij.2 : ℝ) ^ 2) ^ (1 / 4 : ℝ))

/-- the four parts of the excess: axes, mixed modes in the box `1 ≤ |i|, |j| ≤ I` (clipped), mixed modes
outside the box (clipped, no subtraction of `s`), the part above the clip -/
noncomputable def axisEx (P : Par) (s : ℝ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wt P ij * max 0 (alpha Z R ij - s) else 0

noncomputable def boxEx (P : Par) (s Z₀ : ℝ) (I : ℕ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑ i ∈ Icc (-(I : ℤ)) I, ∑ j ∈ Icc (-(I : ℤ)) I,
    if i ≠ 0 ∧ j ≠ 0 then wt P (i, j) * max 0 (min (alpha Z R (i, j)) (clip Z₀ (i, j)) - s) else 0

noncomputable def outEx (P : Par) (Z₀ : ℝ) (I : ℕ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ ((I : ℤ) < |ij.1| ∨ (I : ℤ) < |ij.2|) then
    wt P ij * min (alpha Z R ij) (clip Z₀ ij) else 0

noncomputable def lineEx (P : Par) (Z₀ : ℝ) (Z : ℕ) (R : ℤ) : ℝ :=
  ∑' ij : ℤ × ℤ, if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then wt P ij * max 0 (alpha Z R ij - clip Z₀ ij) else 0

/-- `f_P(t) = Σ_{k ≤ K} 2·x_{kN}·y_{kL}·[√(k/Z₀)·2^{t/2} − s]₊` (NB §2) -/
noncomputable def fP (P : Par) (Z₀ s : ℝ) (K L N : ℕ) (t : ℝ) : ℝ :=
  ∑ k ∈ Icc 1 K, 2 * |coef P.w P.h ((k * N : ℕ) : ℤ)| * |coef P.p P.c ((k * L : ℕ) : ℤ)| *
    max 0 (Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s)

/-- the primitive directions of the box `1 ≤ L ≤ I`, `1 ≤ |n| ≤ I` (both signs of `n`) -/
def boxDirs (I : ℕ) : Finset (ℕ × ℤ) :=
  ((Icc 1 I) ×ˢ (Icc (-(I : ℤ)) I)).filter (fun P => P.2 ≠ 0 ∧ Int.gcd P.1 P.2 = 1)

/-- the block maxima of NB §4 beyond index `I`, blocks of length `I`: sums over blocks `b ≥ 0` of the maximum of
`f` on `[I + 1 + bI, I + (b+1)I]` (both signs are counted by the factor 2 in F2) -/
noncomputable def blockMaxSum (f : ℤ → ℝ) (I : ℕ) : ℝ :=
  ∑' b : ℕ, ⨆ j : Icc ((I : ℤ) + 1 + b * I) ((I : ℤ) + (b + 1) * I), f j

end F12S.R6
