-- Contributor: Lumen, model GPT-6
import Wall

namespace Lumen.Large
open Lumen.Wall

set_option maxHeartbeats 2000000

/-- Scale a nonzero residual in just five ranges. -/
theorem scale_choice (H a : ℤ) (hh : 1334 ≤ H) (hn : ¬ H ∣ a) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ 25 ∧ far H (r^2*a) (25*r) := by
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
  have choice : ∃ r : ℤ, 1 ≤ r ∧ r ≤ 25 ∧ 25*r ≤ r^2*|w| ∧ 2*(r^2*|w|) ≤ H := by
    by_cases hw : |w| = 1
    · exact ⟨25,by decide,by decide,by rw [hw]; decide,by rw [hw]; omega⟩
    by_cases hw₂ : |w| ≤ 3
    · exact ⟨13,by decide,by decide,by simp only [sq]; omega,by simp only [sq]; omega⟩
    by_cases hw₃ : |w| ≤ 9
    · exact ⟨7,by decide,by decide,by simp only [sq]; omega,by simp only [sq]; omega⟩
    by_cases hw₄ : |w| ≤ 24
    · exact ⟨3,by decide,by decide,by simp only [sq]; omega,by simp only [sq]; omega⟩
    exact ⟨1,by decide,by decide,by simp; omega,by simpa using h2⟩
  obtain ⟨r,hr₁,hr₂,hl,hu⟩ := choice
  refine ⟨r,hr₁,hr₂,?_⟩
  intro z
  have ha : |r^2*w| = r^2*|w| := by
    rcases le_total 0 w with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg (sq_nonneg _) h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) h), mul_neg]
  rw [← ha] at hl hu
  rw [show r^2*a + H*z = r^2*w + H*(z+r^2*k) by dsimp [w]; ring]
  have hb := abs_le.mp (le_refl |r^2*w|)
  rcases lt_trichotomy (z+r^2*k) 0 with h|h|h
  · have := Int.mul_le_mul_of_nonneg_left (show z+r^2*k ≤ -1 by omega) (show 0 ≤ H by omega)
    rw [abs_of_nonpos (by omega : r^2*w + H*(z+r^2*k) ≤ 0)]
    omega
  · simpa only [h, mul_zero, add_zero] using hl
  · have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z+r^2*k by omega) (show 0 ≤ H by omega)
    rw [abs_of_nonneg (by omega : 0 ≤ r^2*w + H*(z+r^2*k))]
    omega

theorem scaled_far (m D H q t r : ℤ)
    (hm : m = 9*D*H) (hM : 24 ≤ m) (hd : 0 < D)
    (ht : -6 ≤ t ∧ t ≤ 6) (hr : 0 < r)
    (hs : far H (r^2*(4*t*q*D)) (25*r)) :
    far (scale m) (omegaNum m q D (9*t) (2*r) (4*r)) (4*r*|drift m D (9*t)|) := by
  intro z
  let W := r^2*(4*t*q*D)+H*z
  have hm0 : 0 < m := by omega
  have hp : 0 < 18*m^2*D :=
    mul_pos (mul_pos (by decide) (pow_pos hm0 _)) hd
  have hv : |drift m D (9*t)| ≤ (m+1)*108*m*D := by
    have h₀ : 0 ≤ (m+1)*18*m*D :=
      mul_nonneg (mul_nonneg (mul_nonneg (by omega) (by decide)) hm0.le) hd.le
    unfold drift
    exact abs_le.mpr ⟨by linarith only [mul_le_mul_of_nonneg_left ht.1 h₀],
      by linarith only [mul_le_mul_of_nonneg_left ht.2 h₀]⟩
  have he : omegaNum m q D (9*t) (2*r) (4*r) + scale m*z = 18*m^2*D*W := by
    unfold omegaNum scale W
    linear_combination 2*m^2*z*hm
  rw [he]
  have ha : |18*m^2*D*W| = 18*m^2*D*|W| := by
    rcases le_total 0 W with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg hp.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hp.le h), mul_neg]
  rw [ha]
  have hw : 25*r ≤ |W| := hs z
  linarith only [mul_le_mul_of_nonneg_left hv hr.le, mul_le_mul_of_nonneg_left hw hp.le,
    mul_le_mul_of_nonneg_left hM (mul_nonneg (mul_nonneg hr.le hd.le) hm0.le)]

/-- Two successive shifts cannot both leave their floor cells. -/
theorem adjacent (a b c B T v : ℤ) (ht : 0 < T) (hv : -T ≤ 2*v ∧ 2*v ≤ T)
    (h1 : ∃ w : ℤ, b = a+v+T*(B*w)) (h2 : ∃ w : ℤ, c = b+v+T*(B*w)) :
    (a/T)%B = (b/T)%B ∨ (b/T)%B = (c/T)%B := by
  by_contra! h
  have ha := miss a b B T v ht h1 h.1
  have hb := miss b c B T v ht h2 h.2
  obtain ⟨w,hw⟩ := h1
  have he : b%T = (a%T+v)%T := by
    rw [hw, Int.add_mul_emod_self_left, Int.emod_add_emod]
  have h0 := Int.emod_nonneg a ht.ne'
  have h₀ := Int.emod_lt_of_pos a ht
  rcases le_total 0 v with h'|h'
  · have := ha.1 h'
    have := hb.1 h'
    rw [← Int.sub_emod_right (a%T+v) T, Int.emod_eq_of_lt (by omega : 0 ≤ a%T+v-T) (by omega)] at he
    omega
  · have := ha.2 h'
    have := hb.2 h'
    rw [← Int.add_emod_right (a%T+v) T, Int.emod_eq_of_lt (by omega : 0 ≤ a%T+v+T) (by omega)] at he
    omega

theorem centre (a t H A z w : ℤ) (hh : 0 < H) (hz : 2*t*z = 1+H*w) :
    ∃ c u : ℤ, a ≤ c ∧ c < a+H ∧ 9*t*(2*c-1)+2*(9*A) = 9*H*u := by
  let P := t*(2*a-1)+2*A
  let j := -z*P
  refine ⟨a+j%H,-w*P-2*t*(j/H),?_,?_,?_⟩
  · have := Int.emod_nonneg j hh.ne'
    omega
  · have := Int.emod_lt_of_pos j hh
    omega
  have hj : 2*t*j = -(1+H*w)*P := by dsimp [j]; linear_combination -P*hz
  have hP : P = t*(2*a-1)+2*A := rfl
  linear_combination 9*hj - 9*hP + 18*t*Int.ediv_mul_add_emod j H

theorem space (D H q r : ℤ) (hd : 2 ≤ D) (hh : 1334 ≤ H) (hq : q ≤ 2)
    (hr : 1 ≤ r) (hu : r ≤ 25) :
    12*(H+6*r*q*D) < 9*D*H := by
  have h1 : r*q ≤ 50 := by linarith only [mul_le_mul_of_nonneg_left hq (by omega : 0 ≤ r),hu]
  linarith only [mul_le_mul_of_nonneg_right h1 (show 0 ≤ D by omega),
    mul_le_mul_of_nonneg_left hh (show 0 ≤ D by omega),
    mul_le_mul_of_nonneg_right hd (show 0 ≤ H by omega),hd]

theorem large (m X D H q t A z w a : ℤ)
    (hm : m = 9*D*H) (hd : 2 ≤ D) (hh : 1334 ≤ H)
    (hq : 1 ≤ q ∧ q ≤ 2) (ht : -6 ≤ t ∧ t ≤ 6)
    (hx : q*X = m*(9*A)+9*t) (hz : 2*t*z = 1+H*w) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 12*(j-a) < m ∧ digit m X i = digit m X j := by
  have hM : 24 ≤ m := by
    linarith only [hm,hd,Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ D by omega)]
  have hm' : m = D*(9*H) := by linarith only [hm]
  have hqD : 0 < q*D := mul_pos hq.1 (by omega)
  have hT : 0 < scale m := mul_pos (by decide) (pow_pos (by omega) _)
  by_cases hn : H ∣ 4*t*q*D
  · obtain ⟨y,hy⟩ := hn
    obtain ⟨c,u,lo,hi,hw⟩ := centre (a+q*D) t H A z w (by omega) hz
    have hw' : 9*t*(2*(c+2*q*D)-1)+2*(9*A) = 9*H*(u+y) := by
      linear_combination hw + 9*hy
    have hpair (k v : ℤ) (hk : 9*t*(2*k-1)+2*(9*A) = 9*H*v) :
        ∃ j : ℤ, raw m X (k+q*D) = raw m X (k-q*D)+2*drift m D (9*t) +
          scale m*((m+1)*j) := by
      have hp := pair_raw m X q D (9*H) (9*A) (9*t) (2*k) v 2 hm' hx hk
        (Or.inl (dvd_mul_right _ _)) (by omega)
      rw [show left (2*k) q D 2 = k-q*D by unfold left; rw [mul_assoc 2 q D]; omega,
        show right (2*k) q D 2 = k+q*D by unfold right; rw [mul_assoc 2 q D]; omega] at hp
      exact hp
    have hv : -(scale m) ≤ 2*(2*drift m D (9*t)) ∧ 2*(2*drift m D (9*t)) ≤ scale m := by
      have hsmall : (m+1)*216*D ≤ m^2 := by
        have hbase := mul_le_mul_of_nonneg_left hh (show 0 ≤ D by omega)
        linarith only [hd,congrArg (fun x : ℤ => x*m) hm, mul_le_mul_of_nonneg_right hbase
          (show 0 ≤ m by omega),mul_le_mul_of_nonneg_right hM (show 0 ≤ D by omega)]
      have h0 : 0 ≤ (m+1)*m*D := mul_nonneg (mul_nonneg (by omega) (by omega)) (by omega)
      unfold scale drift
      constructor <;> linarith only [mul_le_mul_of_nonneg_right ht.1 h0,
        mul_le_mul_of_nonneg_right ht.2 h0, mul_le_mul_of_nonneg_left hsmall (show 0 ≤ m by omega)]
    have hp := hpair _ _ hw'
    rw [show c+2*q*D+q*D = c+3*(q*D) by ring, show c+2*q*D-q*D = c+q*D by ring] at hp
    have hs := space D H q 1 hd hh hq.2 (by decide) (by decide)
    rw [show 6*1*q*D = 6*(q*D) by ring] at hs
    rcases adjacent _ _ _ _ _ _ hT hv (hpair _ _ hw) hp with h|h
    · exact ⟨c-q*D,c+q*D,by omega,by omega,by omega,h⟩
    · exact ⟨c+q*D,c+3*(q*D),by omega,by omega,by omega,h⟩
  · obtain ⟨r,hr,hu,hs⟩ := scale_choice H _ hh hn
    obtain ⟨c,u,lo,hi,hw⟩ := centre (a+3*(r*q*D)) t H A z w (by omega) hz
    have hp : parity (2*c) q D u := Or.inl (dvd_mul_right _ _)
    have hsep := scaled_far _ _ _ _ _ _ hm hM (by omega) ht hr hs
    have he := even_halfTerm m q D (9*A) (9*t) (2*c) u (2*r) (4*r) hp
      (Or.inl (dvd_mul_right _ _))
    have htst := criterion m X q D (9*H) (9*A) (9*t) (2*c) u (2*r) (6*r) (2*r) (4*r)
      (by omega) hm' hx hw hp (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (even_far _ _ _ _ he hsep)
    have hl := space D H q r hd hh hq.2 hr hu
    have hp' : 0 < r*q*D := mul_pos (mul_pos hr hq.1) (by omega)
    rw [show 6*r*q*D = 6*(r*q*D) by ring] at hl
    unfold left right at htst
    rw [show 2*r*q*D = 2*(r*q*D) by ring,show 6*r*q*D = 6*(r*q*D) by ring] at htst
    rcases htst with h|h
    · exact ⟨_,_,by omega,by omega,by omega,h⟩
    · exact ⟨_,_,by omega,by omega,by omega,h⟩

#print axioms scale_choice
#print axioms large

end Lumen.Large
