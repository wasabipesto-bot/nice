import R11M1Seg7

/-!
# Round 11, leg L6: M1b `mid_quad` (XII8 Lemma 3 (b), (c), (d)) (`R11M1Quad`)

For any cut, `Fcut k = X·C(k, 2) + (−X/m + (2X − W))·k + Fcut 0` with `X = Σ_{f>cut} Y_f`, `W = Σ_{f>cut} f·Y_f`
(`l6_gen`, pure algebra). By leg L5's `l5_expand`: above the cut `v` the sum of coefficients is `X₁` and
`2X − W = 8·(6AC² − 4C³ + 3vC²(C − A))` for `a = 2A`, `c = 2C`; above `cut7 u v` it is `X₇` and
`2X − W = 8·(2A³ + 6A²(C − A) − 3LA³ − 3(2L + v)A²(C − A))`. Helpers carry the prefix `l6_`.
-/

set_option linter.unusedVariables false

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the phase of a segment as a quadratic in `k` (pure algebra) -/
theorem l6_gen (fs : Finset ℕ) (Y : ℕ → ℝ) (m : ℝ) (k : ℤ) :
    (∑ f ∈ fs, Y f) / m ^ 2 + ((∑ f ∈ fs, (f : ℝ) * Y f) - ((k : ℝ) + 1) * ∑ f ∈ fs, Y f) / m +
      ∑ f ∈ fs, Y f * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2) =
    (∑ f ∈ fs, Y f) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
      (-(∑ f ∈ fs, Y f) / m + (2 * ∑ f ∈ fs, Y f - ∑ f ∈ fs, (f : ℝ) * Y f)) * k +
      ((∑ f ∈ fs, Y f) / m ^ 2 + ((∑ f ∈ fs, (f : ℝ) * Y f) - (((0 : ℤ) : ℝ) + 1) * ∑ f ∈ fs, Y f) / m +
        ∑ f ∈ fs, Y f * (((f : ℝ) - ((0 : ℤ) : ℝ) - 1) * ((f : ℝ) - ((0 : ℤ) : ℝ) - 2) / 2)) := by
  have hs : ∑ f ∈ fs, Y f * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2) =
      ∑ f ∈ fs, Y f * (((f : ℝ) - ((0 : ℤ) : ℝ) - 1) * ((f : ℝ) - ((0 : ℤ) : ℝ) - 2) / 2) +
      (((k : ℝ) ^ 2 + 3 * k) / 2) * ∑ f ∈ fs, Y f - (k : ℝ) * ∑ f ∈ fs, (f : ℝ) * Y f := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro f _
    push_cast
    ring
  rw [hs]
  push_cast
  ring

/-- `Fcut` as a quadratic in `k`, with the integer sums `X`, `W` -/
theorem l6_quad (m a c u v cut : ℕ) (k : ℤ) :
    Fcut m a c u v cut k =
      (∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f : ℝ)) *
          ((k : ℝ) * ((k : ℝ) - 1) / 2) +
        (-(∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f : ℝ)) / m +
          (2 * ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f : ℝ) -
            ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f),
              (f : ℝ) * (cubeCoef a c u v f : ℝ))) * k +
        Fcut m a c u v cut 0 :=
  l6_gen ((Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f)) (fun f => (cubeCoef a c u v f : ℝ))
    (m : ℝ) k

/-- the integer sums above the cut `v` -/
theorem l6_sums1 (a c u v : ℕ) (hu : 1 ≤ u) (hv : 1 ≤ v) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f = X1 a c ∧
    ∀ A C : ℕ, a = A + A → c = C + C →
      2 * ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f -
        ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f * (f : ℤ) =
      8 * (6 * (A : ℤ) * (C : ℤ) ^ 2 - 4 * (C : ℤ) ^ 3 + 3 * (v : ℤ) * (C : ℤ) ^ 2 * ((C : ℤ) - A)) := by
  have hX := l5_expand a c u v v (fun _ => 1)
  have hW := l5_expand a c u v v (fun f => (f : ℤ))
  simp only [mul_one] at hX
  beta_reduce at hW
  rw [if_pos (show v < 3 * (u + v) by omega), if_pos (show v < 2 * (u + v) + v by omega),
    if_pos (show v < 2 * (u + v) by omega), if_pos (show v < u + v + 2 * v by omega),
    if_pos (show v < u + v + v by omega), if_pos (show v < u + v by omega),
    if_pos (show v < 3 * v by omega), if_pos (show v < 2 * v by omega),
    if_neg (show ¬ v < v by omega), if_neg (show ¬ v < 0 by omega)] at hX
  rw [if_pos (show v < 3 * (u + v) by omega), if_pos (show v < 2 * (u + v) + v by omega),
    if_pos (show v < 2 * (u + v) by omega), if_pos (show v < u + v + 2 * v by omega),
    if_pos (show v < u + v + v by omega), if_pos (show v < u + v by omega),
    if_pos (show v < 3 * v by omega), if_pos (show v < 2 * v by omega),
    if_neg (show ¬ v < v by omega), if_neg (show ¬ v < 0 by omega)] at hW
  refine ⟨?_, ?_⟩
  · rw [hX]; unfold X1; ring
  · intro A C hA hC
    rw [hX, hW]
    subst hA hC
    push_cast
    ring

/-- the integer sums above the cut `cut7 u v` -/
theorem l6_sums7 (a c u v : ℕ) (hu : 1 ≤ u) (hv : 1 ≤ v) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut7 u v < f), cubeCoef a c u v f = X7 a c ∧
    ∀ A C : ℕ, a = A + A → c = C + C →
      2 * ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut7 u v < f), cubeCoef a c u v f -
        ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut7 u v < f), cubeCoef a c u v f * (f : ℤ) =
      8 * (2 * (A : ℤ) ^ 3 + 6 * (A : ℤ) ^ 2 * ((C : ℤ) - A) - 3 * ((u : ℤ) + v) * (A : ℤ) ^ 3 -
        3 * (2 * ((u : ℤ) + v) + v) * (A : ℤ) ^ 2 * ((C : ℤ) - A)) := by
  have hX := l5_expand7 a c u v hu hv (fun _ => 1)
  have hW := l5_expand7 a c u v hu hv (fun f => (f : ℤ))
  simp only [mul_one] at hX
  beta_reduce at hW
  refine ⟨?_, ?_⟩
  · rw [hX]; unfold X7; ring
  · intro A C hA hC
    rw [hX, hW]
    subst hA hC
    push_cast
    ring

/-- from the integer sums to `Fcut`'s quadratic form -/
theorem l6_form (m a c u v cut : ℕ) (X c₁ : ℤ)
    (hX : ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), cubeCoef a c u v f = X)
    (hD : 2 * ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), cubeCoef a c u v f -
        ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), cubeCoef a c u v f * (f : ℤ) =
      8 * c₁) :
    ∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v cut k =
      (X : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ := by
  refine ⟨c₁, Fcut m a c u v cut 0, fun k => ?_⟩
  have eX : ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f : ℝ) =
      (X : ℝ) := by
    rw [← hX, Int.cast_sum]
  have eW : ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (f : ℝ) * (cubeCoef a c u v f : ℝ) =
      ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f : ℝ) * (f : ℝ) :=
    Finset.sum_congr rfl (fun f _ => mul_comm _ _)
  have eD : (2 * ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f : ℝ) -
      ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (f : ℝ) * (cubeCoef a c u v f : ℝ)) =
      8 * (c₁ : ℝ) := by
    have h := congrArg (fun z : ℤ => (z : ℝ)) hD
    push_cast at h
    rw [eW]
    linarith
  rw [l6_quad, eD, eX]

/-- M1b `mid_quad` (XII8 Lemma 3 (b), (c), (d)): for even digits both segment phases are
`X·C(k, 2) + (−X/m + 8c₁)·k + γ` with `X = X₁` (cut `v`) and `X = X₇` (cut `cut7 u v`) -/
theorem mid_quad {m a c u v : ℕ} (hu : 1 ≤ u) (hv : 1 ≤ v) (hae : Even a) (hce : Even c) :
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v v k =
        (X1 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X1 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) ∧
    (∃ (c₁ : ℤ) (γ : ℝ), ∀ k : ℤ, Fcut m a c u v (cut7 u v) k =
        (X7 a c : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + (-(X7 a c : ℝ) / m + 8 * (c₁ : ℝ)) * k + γ) := by
  obtain ⟨A, hA⟩ := hae
  obtain ⟨C, hC⟩ := hce
  obtain ⟨s1, d1⟩ := l6_sums1 a c u v hu hv
  obtain ⟨s7, d7⟩ := l6_sums7 a c u v hu hv
  exact ⟨l6_form m a c u v v _ _ s1 (d1 A C hA hC), l6_form m a c u v (cut7 u v) _ _ s7 (d7 A C hA hC)⟩

end F12S.R11
