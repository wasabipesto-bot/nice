-- Contributor: Lumen, model GPT-6
import Wall

namespace Lumen.SixClasses
open Lumen.Wall
set_option maxHeartbeats 1800000

/-- An odd multiplier works for both kinds of centre. -/
theorem choose_odd (u c H : ℤ) (hp : 1 ≤ u) (hu : 2*u ≤ H)
    (hc : 5 ≤ c) (ho : c%2 = 1) (hb : 2*(c+2)^2 ≤ H) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧ r%2 = 1 ∧ c*r ≤ r^2*u ∧ 2*(r^2*u) ≤ H := by
  by_cases h : c ≤ u
  · exact ⟨1, by decide, by omega, by decide, by simpa using h, by simpa using hu⟩
  let n := (c-1)/u
  let r := n + 1 + n%2
  have h₀ : n*u < c ∧ c ≤ (n+1)*u := by
    have := Int.ediv_mul_add_emod (c-1) u
    have := Int.emod_lt_of_pos (c-1) (show 0 < u by omega)
    have := Int.emod_nonneg (c-1) (show u ≠ 0 by omega)
    unfold n
    rw [add_mul, one_mul]
    omega
  have hn : 0 ≤ n := Int.ediv_nonneg (by omega) (by omega)
  have hn' : n < c := by
    have := Int.mul_le_mul_of_nonneg_left hp hn
    omega
  have hr : 1 ≤ r ∧ r ≤ c ∧ r%2 = 1 ∧ n+1 ≤ r ∧ r ≤ n+2 := by
    unfold r
    omega
  have h₁ : c ≤ r*u := h₀.2.trans (mul_le_mul_of_nonneg_right hr.2.2.2.1 (by omega))
  have h₂ : r*u ≤ c+2*u := by
    linarith only [h₀.1,mul_le_mul_of_nonneg_right hr.2.2.2.2 (show 0 ≤ u by omega)]
  have h₃ : 0 ≤ c^2 - 4*u := by
    linarith only [h, hc, Int.mul_le_mul_of_nonneg_left hc (show 0 ≤ c by omega)]
  have h₄ : (r*u)^2 ≤ (c+2*u)^2 := by
    simpa only [sq] using mul_le_mul h₂ h₂ (by omega) (by omega)
  refine ⟨r,hr.1,hr.2.1,hr.2.2.1,?_,?_⟩
  · linarith only [mul_le_mul_of_nonneg_left h₁ (show 0 ≤ r by omega)]
  · apply Int.le_of_mul_le_mul_right _ (show 0 < u by omega)
    linarith only [h₄, mul_nonneg (show 0 ≤ u-1 by omega) h₃,
      mul_le_mul_of_nonneg_right hb (show 0 ≤ u by omega)]

theorem scale_choice (H a c : ℤ) (hc : 5 ≤ c) (ho : c%2 = 1)
    (hb : 2*(c+2)^2 ≤ H) (hn : ¬ H ∣ a) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧ r%2 = 1 ∧ far H (r^2*a) (c*r) := by
  have hh : 0 < H := by linarith only [hb, hc, sq_nonneg c]
  let k := (a+H/2)/H
  let w := a-H*k
  have hr : -H ≤ 2*w ∧ 2*w ≤ H := by
    have := Int.emod_nonneg (a+H/2) (show H ≠ 0 by omega)
    have := Int.emod_lt_of_pos (a+H/2) (show 0 < H by omega)
    have hv : w = (a+H/2)%H - H/2 := by
      dsimp [w,k]
      linarith only [Int.ediv_mul_add_emod (a+H/2) H]
    omega
  have h0 : w ≠ 0 := by
    intro hz
    exact hn ⟨k, sub_eq_zero.mp hz⟩
  have h1 := abs_pos.mpr h0
  have h2 : 2*|w| ≤ H := by
    rcases le_total 0 w with h|h
    · rw [abs_of_nonneg h]; omega
    · rw [abs_of_nonpos h]; omega
  obtain ⟨r,hr₁,hr₂,hodd,hl,hu⟩ := choose_odd |w| c H h1 h2 hc ho hb
  refine ⟨r,hr₁,hr₂,hodd,?_⟩
  intro z
  have ha : |r^2*w| = r^2*|w| := by
    rcases le_total 0 w with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg (sq_nonneg _) h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) h), mul_neg]
  rw [← ha] at hl hu
  rw [show r^2*a + H*z = r^2*w + H*(z+r^2*k) by dsimp [w]; ring]
  have hb' := abs_le.mp (le_refl |r^2*w|)
  rcases lt_trichotomy (z+r^2*k) 0 with h|h|h
  · have := Int.mul_le_mul_of_nonneg_left (show z+r^2*k ≤ -1 by omega) (show 0 ≤ H by omega)
    rw [abs_of_nonpos (by omega : r^2*w + H*(z+r^2*k) ≤ 0)]
    omega
  · simpa only [h, mul_zero, add_zero] using hl
  · have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z+r^2*k by omega) (show 0 ≤ H by omega)
    rw [abs_of_nonneg (by omega : 0 ≤ r^2*w + H*(z+r^2*k))]
    omega

/-- f = 2 for integral centres and f = 1 for half-integral ones.
The residue test and scaling use the reduced denominator H. -/
theorem scaled (m X D g H B t s v f c : ℤ)
    (hm : m = g*D*H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hx : X = m*B+g*t) (hw : g*t*(s-1)+2*B = g*H*v)
    (hp : parity s 1 D v) (hf : 1 ≤ f) (hpar : f%2 = s%2)
    (hc : 5 ≤ c) (ho : c%2 = 1) (hb : 2*(c+2)^2 ≤ H)
    (ht : 2*f*|t| *(m+1) ≤ c*m) (hn : ¬ H ∣ f^2*t*D) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧ r%2 = 1 ∧
      (digit m X (left s 1 D (f*r)) = digit m X (right s 1 D (f*r)) ∨
       digit m X (left s 1 D (3*(f*r))) = digit m X (right s 1 D (3*(f*r)))) := by
  obtain ⟨r,hr,hu,hodd,hsep⟩ := scale_choice _ _ c hc ho hb hn
  have hfr : 0 < f*r := mul_pos hf hr
  have hi : (f*r)%2 = s%2 := by rw [Int.mul_emod,hodd,mul_one,Int.emod_emod,hpar]
  have he := even_halfTerm m 1 D B (g*t) s v (f*r) (2*(f*r)) hp
    (by by_cases h : 2 ∣ f*r
        · exact Or.inl h
        · exact Or.inr ⟨by omega, dvd_mul_right _ _⟩)
  refine ⟨r,hr,hu,hodd,criterion m X 1 D (g*H) B (g*t) s v (f*r) (3*(f*r)) (f*r) (2*(f*r))
    hM (by linarith only [hm]) (by simpa using hx) hw hp hi (by omega)
    (by omega) (by omega) (by omega) (by omega) (even_far _ _ _ _ he ?_)⟩
  intro z
  let W := r^2*(f^2*t*D)+H*z
  have hpos : 0 < 2*m^2*g*D :=
    mul_pos (mul_pos (mul_pos (by decide) (pow_pos hM _)) hg) hd
  have hv : |drift m D (g*t)| = (m+1)*2*m*D*g*|t| := by
    have h₀ : 0 < (m+1)*2*m*D*g :=
      mul_pos (mul_pos (mul_pos (mul_pos (by omega) (by decide)) hM) hd) hg
    rw [show drift m D (g*t) = (m+1)*2*m*D*g*t by unfold drift; ring]
    rcases le_total 0 t with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg h₀.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos h₀.le h),mul_neg]
  have heq : omegaNum m 1 D (g*t) (f*r) (2*(f*r)) + scale m*z = 2*m^2*g*D*W := by
    unfold omegaNum scale W
    linear_combination 2*m^2*z*hm
  rw [heq,hv]
  have ha : |2*m^2*g*D*W| = 2*m^2*g*D*|W| := by
    rcases le_total 0 W with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg hpos.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hpos.le h),mul_neg]
  rw [ha]
  have hw' : c*r ≤ |W| := hsep z
  have hpos' : 0 < 2*m*g*D*r := mul_pos (mul_pos (mul_pos (mul_pos (by decide) hM) hg) hd) hr
  linarith only [mul_le_mul_of_nonneg_left ht hpos'.le, mul_le_mul_of_nonneg_left hw' hpos.le]

#print axioms scaled
end Lumen.SixClasses
