import LemmaC

/- Contributor: Lumen, model GPT-6. XII15 §4, denominator arithmetic. -/
namespace Lumen.Projection

def red (m : ℕ) (z : ℤ) : ℕ := m / z.gcd m

theorem reduce {m : ℕ} (hm : 0 < m) (z : ℤ) :
    0 < red m z ∧ red m z ≤ m ∧
    ∃ a : ℤ, IsCoprime a (red m z : ℤ) ∧ z = (z.gcd m : ℤ) * a ∧
      (m : ℤ) = (z.gcd m : ℤ) * red m z := by
  let g := z.gcd m
  have hg : 0 < g := Int.gcd_pos_of_ne_zero_right _ (by positivity)
  have hg' : (g : ℤ) ≠ 0 := by positivity
  have hgm : g ∣ m := Int.ofNat_dvd.mp (Int.gcd_dvd_right _ _)
  have he : (m : ℤ) = (g : ℤ) * red m z := by
    exact_mod_cast (Nat.mul_div_cancel' hgm).symm
  obtain ⟨a, ha⟩ := Int.gcd_dvd_left z m
  refine ⟨Nat.div_pos (Nat.le_of_dvd hm hgm) hg, Nat.div_le_self _ _, a, ?_, ha, he⟩
  refine ⟨z.gcdA m, z.gcdB m, ?_⟩
  apply mul_left_cancel₀ hg'
  have hb : (g : ℤ) = z * z.gcdA m + m * z.gcdB m := Int.gcd_eq_gcd_ab z m
  change z = (g : ℤ) * a at ha
  linear_combination -hb + (z.gcdA m) * (-ha) + (z.gcdB m) * (-he)

theorem red_dvd {m : ℕ} (hm : 0 < m) (z u : ℤ) :
    (m : ℤ) ∣ u * z ↔ (red m z : ℤ) ∣ u := by
  obtain ⟨_, _, a, ha, hz, he⟩ := reduce hm z
  have hg : (z.gcd m : ℤ) ≠ 0 := by
    have h := Int.gcd_pos_of_ne_zero_right z (by positivity : (m : ℤ) ≠ 0)
    positivity
  constructor
  · rintro ⟨t, ht⟩
    apply ha.symm.dvd_of_dvd_mul_left
    refine ⟨t, mul_left_cancel₀ hg ?_⟩
    linear_combination ht - u * hz + t * he
  · rintro ⟨t, rfl⟩
    refine ⟨t*a, ?_⟩
    linear_combination ((red m z : ℤ) * t) * hz - (t*a) * he

theorem reduced_phase {m : ℕ} (hm : 0 < m) (z : ℤ) :
    ∃ a : ℤ, IsCoprime a (red m z : ℤ) ∧
      (z : ℝ) / m = (a : ℝ) / red m z := by
  obtain ⟨hr, _, a, ha, hz, he⟩ := reduce hm z
  refine ⟨a, ha, ?_⟩
  rw [div_eq_div_iff (by positivity) (by positivity)]
  have h : z * (red m z : ℤ) = a * m := by
    linear_combination (red m z : ℤ) * hz - a * he
  exact_mod_cast h

abbrev Vec := ℤ × ℤ

def numer (x R : ℤ) (Q : ℕ) (v : Vec) : ℤ :=
  (Q : ℤ)^2 * (v.1 + v.2 * R) * x^3

def den (m : ℕ) (x R : ℤ) (Q : ℕ) (v : Vec) : ℕ := red m (numer x R Q v)

def det (v w : Vec) : ℤ := v.1 * w.2 - w.1 * v.2

theorem clears {m : ℕ} (hm : 0 < m) (x R : ℤ) (Q : ℕ) (v : Vec) :
    (m : ℤ) ∣ den m x R Q v * numer x R Q v :=
  (red_dvd hm _ _).mpr dvd_rfl

theorem det_dvd {m : ℕ} (hm : 0 < m) (x R : ℤ) (Q : ℕ) (v w : Vec) :
    (red m (x^3) : ℤ) ∣ (den m x R Q v : ℤ) * den m x R Q w * (Q : ℤ)^2 * det v w := by
  apply (red_dvd hm _ _).mp
  have h := dvd_sub
    (dvd_mul_of_dvd_left (clears hm x R Q v) ((den m x R Q w : ℤ) * w.2))
    (dvd_mul_of_dvd_left (clears hm x R Q w) ((den m x R Q v : ℤ) * v.2))
  convert h using 1
  unfold det numer
  ring

/-- A nonzero multiplier clearing z/m pays m/gcd(z,m). -/
theorem pay {m : ℕ} (hm : 0 < m) (z u : ℤ) (hu : u ≠ 0) (h : (m : ℤ) ∣ u * z) :
    (m : ℝ) ≤ (z.gcd m : ℝ) * |(u : ℝ)| := by
  have hd := (red_dvd hm z u).mp h
  have hab : (red m z : ℤ) ∣ |u| := by
    rcases le_total 0 u with hl | hl
    · rwa [abs_of_nonneg hl]
    · rwa [abs_of_nonpos hl, dvd_neg]
  have hle := Int.le_of_dvd (abs_pos.mpr hu) hab
  have hle' : (red m z : ℝ) ≤ |(u : ℝ)| := by exact_mod_cast hle
  obtain ⟨_, _, _, _, _, he⟩ := reduce hm z
  have he' : (m : ℝ) = (z.gcd m : ℝ) * red m z := by exact_mod_cast he
  exact he'.trans_le (mul_le_mul_of_nonneg_left hle' (by positivity))

def d (m : ℕ) (x : ℤ) : ℕ := (x^3).gcd m
def g (m : ℕ) (x : ℤ) : ℕ := (x^2).gcd m

theorem haxis {m Q : ℕ} (hm : 0 < m) (hq : 0 < Q) (x R l : ℤ) (hl : l ≠ 0) :
    (m : ℝ) ≤ d m x * Q^2 * |(l : ℝ)| * den m x R Q (l,0) := by
  have hr : 0 < den m x R Q (l,0) := (reduce hm _).1
  let u := (den m x R Q (l,0) : ℤ) * Q^2 * l
  have hu : u ≠ 0 := by unfold u; exact mul_ne_zero (by positivity) hl
  have hc : (m : ℤ) ∣ u * x^3 := by
    convert clears hm x R Q (l,0) using 1
    unfold u numer
    simp only [zero_mul, add_zero]
    ring
  refine (pay hm _ _ hu hc).trans_eq ?_
  unfold u d
  push_cast
  rw [abs_mul, abs_of_nonneg (by positivity)]
  ring

theorem vaxis {m Q : ℕ} (hm : 0 < m) (hq : 0 < Q) (x R n : ℤ)
    (hR : R*x^2 ≡ g m x [ZMOD (m : ℤ)]) (hn : n ≠ 0) :
    (m : ℝ) ≤ (g m x : ℝ)^2 * Q^2 * |(n : ℝ)| * den m x R Q (0,n) := by
  have hr : 0 < den m x R Q (0,n) := (reduce hm _).1
  have hg : 0 < g m x := Int.gcd_pos_of_ne_zero_right _ (by positivity)
  let u := (den m x R Q (0,n) : ℤ) * Q^2 * n
  have hu : u * (g m x : ℤ) ≠ 0 := by
    unfold u
    exact mul_ne_zero (mul_ne_zero (by positivity) hn) (by positivity)
  have hc : (m : ℤ) ∣ u * (g m x : ℤ) * x := by
    have ht := (hR.mul_left u).mul_right x
    apply ht.dvd_iff.mp
    convert clears hm x R Q (0,n) using 1
    unfold u numer
    simp only [zero_add]
    ring
  have hl : (x.gcd m : ℝ) ≤ g m x := by
    exact_mod_cast Nat.le_of_dvd hg (Int.gcd_dvd_gcd_of_dvd_left (m : ℤ)
      (show x ∣ x^2 from dvd_pow_self _ (by decide)))
  refine (pay hm _ _ hu hc).trans ((mul_le_mul_of_nonneg_right hl (abs_nonneg _)).trans_eq ?_)
  unfold u
  push_cast
  rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg (α := ℝ) (g m x)), abs_mul, abs_of_nonneg (by positivity)]
  ring

end Lumen.Projection
