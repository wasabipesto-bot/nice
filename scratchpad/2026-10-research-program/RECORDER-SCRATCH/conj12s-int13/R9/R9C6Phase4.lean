import R9C6Phase3

/-!
# Round 9, leg L11, part 4: the off-line cost summed (`R9C6Phase4`)

The majorant `l11_b` of `x_j·Y_i/√r(i, j)` off the line: axes `(K w + Y₀ D₁)/√M`, mixed (6)
`D (K u + D₁ v)/√M`, as one separable series over `ℤ × ℤ` (TL §2, the first two terms of `C` and (6)).
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- the off-line majorant at `(i, j)` (exported definition, name in no sketch) -/
noncomputable def l11_b (w : ℝ) (x Y : ℤ → ℝ) (D : ℝ) (ij : ℤ × ℤ) : ℝ :=
  ((if ij.1 = 0 then 0 else √|(ij.1 : ℝ)| * Y ij.1) * (if ij.2 = 0 then w else 0) +
    (if ij.1 = 0 then Y 0 else 0) * (if ij.2 = 0 then 0 else √|(ij.2 : ℝ)| * x ij.2) +
    D * ((if ij.1 = 0 then 0 else √|(ij.1 : ℝ)| * Y ij.1) * (if ij.2 = 0 then 0 else x ij.2) +
      (if ij.1 = 0 then 0 else Y ij.1) * (if ij.2 = 0 then 0 else √|(ij.2 : ℝ)| * x ij.2))) /
    √(1000000000 : ℝ)

theorem l11_hasSum_prod {f g : ℤ → ℝ} {s t : ℝ} (hf : HasSum f s) (hg : HasSum g t) (hf0 : 0 ≤ f)
    (hg0 : 0 ≤ g) : HasSum (fun p : ℤ × ℤ => f p.1 * g p.2) (s * t) :=
  hf.mul hg (Summable.mul_of_nonneg hf.summable hg.summable hf0 hg0)

theorem l11_ite_hasSum {f : ℤ → ℝ} (hf : Summable f) (hf0 : ∀ i, 0 ≤ f i) :
    HasSum (fun i : ℤ => if i = 0 then 0 else f i) (∑' i : ℤ, if i = 0 then 0 else f i) := by
  apply Summable.hasSum
  refine Summable.of_nonneg_of_le (fun i => ?_) (fun i => ?_) hf
  · split_ifs; exact le_rfl; exact hf0 i
  · split_ifs; exact hf0 i; exact le_rfl

set_option maxHeartbeats 1000000 in
/-- the sum of the majorant -/
theorem l11_b_hasSum {w : ℝ} {x Y : ℤ → ℝ} (D : ℝ) (hw : 0 ≤ w) (hx : EvenW x) (hY : EvenW Y) :
    HasSum (l11_b w x Y D)
      (((∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Y i) * w +
        Y 0 * (∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j) +
        D * ((∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Y i) * (∑' j : ℤ, if j = 0 then 0 else x j) +
          (∑' i : ℤ, if i = 0 then 0 else Y i) * (∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j))) /
        √(1000000000 : ℝ)) := by
  have hK := l11_ite_hasSum hY.2.2.2 (fun i => mul_nonneg (Real.sqrt_nonneg _) (hY.1 i))
  have hD1 := l11_ite_hasSum hx.2.2.2 (fun j => mul_nonneg (Real.sqrt_nonneg _) (hx.1 j))
  have hu := l11_ite_hasSum hx.2.2.1 hx.1
  have hv := l11_ite_hasSum hY.2.2.1 hY.1
  have hwI : HasSum (fun j : ℤ => if j = 0 then w else 0) w := hasSum_ite_eq 0 w
  have hY0 : HasSum (fun i : ℤ => if i = 0 then Y 0 else 0) (Y 0) := hasSum_ite_eq 0 (Y 0)
  have n1 : 0 ≤ (fun i : ℤ => if i = 0 then 0 else √|(i : ℝ)| * Y i) := fun i => by
    simp only; split_ifs; exact le_rfl; exact mul_nonneg (Real.sqrt_nonneg _) (hY.1 i)
  have n2 : 0 ≤ (fun j : ℤ => if j = 0 then 0 else √|(j : ℝ)| * x j) := fun j => by
    simp only; split_ifs; exact le_rfl; exact mul_nonneg (Real.sqrt_nonneg _) (hx.1 j)
  have n3 : 0 ≤ (fun j : ℤ => if j = 0 then 0 else x j) := fun j => by
    simp only; split_ifs; exact le_rfl; exact hx.1 j
  have n4 : 0 ≤ (fun i : ℤ => if i = 0 then 0 else Y i) := fun i => by
    simp only; split_ifs; exact le_rfl; exact hY.1 i
  have nw : 0 ≤ (fun j : ℤ => if j = 0 then w else 0) := fun j => by
    simp only; split_ifs; exact hw; exact le_rfl
  have nY0 : 0 ≤ (fun i : ℤ => if i = 0 then Y 0 else 0) := fun i => by
    simp only; split_ifs; exact hY.1 0; exact le_rfl
  have p1 := l11_hasSum_prod hK hwI n1 nw
  have p2 := l11_hasSum_prod hY0 hD1 nY0 n2
  have p3 := l11_hasSum_prod hK hu n1 n3
  have p4 := l11_hasSum_prod hv hD1 n4 n2
  exact (((p1.add p2).add ((p3.add p4).mul_left D)).div_const √(1000000000 : ℝ))

theorem l11_b_nonneg {w : ℝ} {x Y : ℤ → ℝ} {D : ℝ} (hw : 0 ≤ w) (hD : 0 ≤ D) (hx : EvenW x) (hY : EvenW Y)
    (ij : ℤ × ℤ) : 0 ≤ l11_b w x Y D ij := by
  unfold l11_b
  apply div_nonneg _ (Real.sqrt_nonneg _)
  have a1 : 0 ≤ (if ij.1 = 0 then 0 else √|(ij.1 : ℝ)| * Y ij.1) := by
    split_ifs; exact le_rfl; exact mul_nonneg (Real.sqrt_nonneg _) (hY.1 _)
  have a2 : 0 ≤ (if ij.2 = 0 then w else 0) := by split_ifs; exact hw; exact le_rfl
  have a3 : 0 ≤ (if ij.1 = 0 then Y 0 else 0) := by split_ifs; exact hY.1 0; exact le_rfl
  have a4 : 0 ≤ (if ij.2 = 0 then 0 else √|(ij.2 : ℝ)| * x ij.2) := by
    split_ifs; exact le_rfl; exact mul_nonneg (Real.sqrt_nonneg _) (hx.1 _)
  have a5 : 0 ≤ (if ij.2 = 0 then 0 else x ij.2) := by split_ifs; exact le_rfl; exact hx.1 _
  have a6 : 0 ≤ (if ij.1 = 0 then 0 else Y ij.1) := by split_ifs; exact le_rfl; exact hY.1 _
  positivity

/-- off the line, `x_j Y_i /√r(i, j) ≤ l11_b` (`x₀ = w`) -/
theorem l11_off_le {m x : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) {w h a : ℝ} (hh : 0 < h) (hhw : h ≤ w) (ha : 0 < a) (ha2 : a < 1 / 2)
    {i j : ℤ} (hij : (i, j) ≠ 0) (hoff : (L : ℤ) * j - n * i ≠ 0) :
    |coef w h j| * Ycoef a i * (1 / √(rN m R i j : ℝ)) ≤
      l11_b w (fun j => |coef w h j|) (Ycoef a) √((rN m R L n * max L n.natAbs : ℕ) : ℝ) (i, j) := by
  have hpt := l11_offline_pt hm hR hL1 hij hoff
  have hY0 := Ycoef_nonneg ha ha2.le
  have hw : 0 ≤ w := by linarith
  have hc0 : coef w h 0 = w := by simp [coef]
  have hP : 0 ≤ |coef w h j| * Ycoef a i := mul_nonneg (abs_nonneg _) (hY0 i)
  refine (mul_le_mul_of_nonneg_left hpt hP).trans (le_of_eq ?_)
  unfold l11_b
  by_cases hj : j = 0
  · have hi : i ≠ 0 := by rintro rfl; exact hij (by simp [hj])
    subst hj
    simp only [hi, hc0, abs_of_nonneg hw, ↓reduceIte, eq_self_iff_true]
    ring
  · by_cases hi : i = 0
    · subst hi
      simp only [hj, ↓reduceIte, eq_self_iff_true]
      ring
    · simp only [hi, hj, ↓reduceIte]
      ring

end F12S.R9
