-- Contributor: Lumen, model GPT-6
-- Adapts SixClasses.scaled to arbitrary step at an integral centre.
import Scaled

namespace Lumen.ThreeResiduals
open Lumen.Wall
set_option maxHeartbeats 2000000

/-- The two gaps are 2rqD and 6rqD. The scaling residue includes q. -/
theorem nonzero (m X q D g H B t s v c : ℤ)
    (hm : m = g*D*H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hx : q*X = m*B+g*t) (hw : g*t*(s-1)+2*B = g*H*v) (hs : 2 ∣ s)
    (hc : 5 ≤ c) (ho : c%2 = 1) (hb : 2*(c+2)^2 ≤ H)
    (ht : 4*|t| *(m+1) ≤ c*m) (hn : ¬ H ∣ 4*t*q*D) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧
      (digit m X (left s q D (2*r)) = digit m X (right s q D (2*r)) ∨
       digit m X (left s q D (6*r)) = digit m X (right s q D (6*r))) := by
  obtain ⟨r,hr,hu,_,hsep⟩ := SixClasses.scale_choice _ _ _ hc ho hb hn
  have hp : parity s q D v := Or.inl hs
  have he := even_halfTerm m q D B (g*t) s v (2*r) (4*r) hp
    (Or.inl (dvd_mul_right _ _))
  refine ⟨r,hr,hu,criterion m X q D (g*H) B (g*t) s v (2*r) (6*r) (2*r) (4*r)
    hM (by linarith only [hm]) hx hw hp (by omega) (by omega)
    (by omega) (by omega) (by omega) (by omega) (even_far _ _ _ _ he ?_)⟩
  intro z
  let W := r^2*(4*t*q*D)+H*z
  have hpos : 0 < 2*m^2*g*D :=
    mul_pos (mul_pos (mul_pos (by decide) (pow_pos hM _)) hg) hd
  have hv : |drift m D (g*t)| = (m+1)*2*m*D*g*|t| := by
    have h₀ : 0 < (m+1)*2*m*D*g :=
      mul_pos (mul_pos (mul_pos (mul_pos (by omega) (by decide)) hM) hd) hg
    rw [show drift m D (g*t) = (m+1)*2*m*D*g*t by unfold drift; ring]
    rcases le_total 0 t with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg h₀.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos h₀.le h),mul_neg]
  have heq : omegaNum m q D (g*t) (2*r) (4*r) + scale m*z = 2*m^2*g*D*W := by
    unfold omegaNum scale W
    linear_combination 2*m^2*z*hm
  rw [heq,hv]
  have ha : |2*m^2*g*D*W| = 2*m^2*g*D*|W| := by
    rcases le_total 0 W with h|h
    · rw [abs_of_nonneg h, abs_of_nonneg (mul_nonneg hpos.le h)]
    · rw [abs_of_nonpos h, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hpos.le h),mul_neg]
  rw [ha]

  have hw' : c*r ≤ |W| := hsep z
  have hpos' : 0 < 2*m*g*D*r :=
    mul_pos (mul_pos (mul_pos (mul_pos (by decide) hM) hg) hd) hr
  linarith only [mul_le_mul_of_nonneg_left ht hpos'.le, mul_le_mul_of_nonneg_left hw' hpos.le]

theorem adjacent (a b c T B v : ℤ) (ht : 0 < T) (hv : 2*|v| < T)
    (hab : ∃ u, b = a+v+T*(B*u)) (hbc : ∃ u, c = b+v+T*(B*u)) :
    (a/T)%B = (b/T)%B ∨ (b/T)%B = (c/T)%B := by
  by_contra! h
  obtain ⟨x,y⟩ := miss a b B T v ht hab h.1
  obtain ⟨z,w⟩ := miss b c B T v ht hbc h.2
  obtain ⟨u,hu⟩ := hab
  have hb : b%T = (a%T+v)%T := by
    rw [hu,Int.add_mul_emod_self_left,Int.emod_add_emod]
  have h0 := Int.emod_nonneg a ht.ne'
  have h1 := Int.emod_lt_of_pos a ht
  have hv1 := le_abs_self v
  have hv2 := neg_le_abs v
  rcases le_total 0 v with hp|hn
  · have he : b%T = a%T+v-T := by
      rw [hb,← Int.sub_emod_right,Int.emod_eq_of_lt (by omega) (by omega)]
    omega
  · have he : b%T = a%T+v+T := by
      rw [hb,← Int.add_emod_right,Int.emod_eq_of_lt (by omega) (by omega)]
    omega

/-- If the separation vanishes, consecutive gaps have identical drift. -/
theorem zero (m X q D g H B t s v : ℤ)
    (hM : 0 < m) (hm : m = g*D*H) (hx : q*X = m*B+g*t)
    (hw : g*t*(s-1)+2*B = g*H*v) (hs : 2 ∣ s)
    (hn : H ∣ 4*t*q*D) (hsmall : 2*|2*drift m D (g*t)| < scale m) :
    digit m X (left s q D 2) = digit m X (right s q D 2) ∨
    digit m X (right s q D 2) = digit m X (right s q D 6) := by
  obtain ⟨u,hu⟩ := hn
  have hw' : g*t*(s+4*q*D-1)+2*B = g*H*(v+u) := by
    linear_combination hw+g*hu
  have hs' : 2 ∣ s+4*q*D := by
    obtain ⟨a,ha⟩ := hs
    exact ⟨a+2*q*D,by linear_combination ha⟩
  have hn' : m = D*(g*H) := by linarith only [hm]
  have hab := pair_raw m X q D (g*H) B (g*t) s v 2 hn' hx hw (Or.inl hs) (by omega)
  have hbc := pair_raw m X q D (g*H) B (g*t) (s+4*q*D) (v+u) 2
    hn' hx hw' (Or.inl hs') (by omega)
  have hl : left (s+4*q*D) q D 2 = right s q D 2 := by
    unfold left right
    rw [show s+4*q*D-2*q*D = s+2*q*D by ring]
  have hr : right (s+4*q*D) q D 2 = right s q D 6 := by
    unfold right
    rw [show s+4*q*D+2*q*D = s+6*q*D by ring]
  rw [hl, hr] at hbc
  exact adjacent _ _ _ _ _ _ (mul_pos (by decide) (pow_pos hM 3)) hsmall hab hbc

#print axioms nonzero
#print axioms zero

theorem center (a t z w H C : ℤ) (hh : 0 < H) (hz : 2*t*z = 1+H*w) :
    ∃ k v : ℤ, a ≤ k ∧ k < a+H ∧ t*(2*k-1)+C = H*v := by
  let P := t*(2*a-1)+C
  let y := -z*P
  refine ⟨a+y%H,-w*P-2*t*(y/H),?_,?_,?_⟩
  · have := Int.emod_nonneg y hh.ne'
    omega
  · have := Int.emod_lt_of_pos y hh
    omega
  have hy := Int.emod_add_mul_ediv y H
  have hy' : 2*t*y = -(1+H*w)*P := by unfold y; linear_combination -P*hz
  have hp : P = t*(2*a-1)+C := rfl
  linear_combination 2*t*hy + hy' - hp

/-- Bézout witnesses for 2t and H. Both positions in the prescribed window. -/
theorem placed (m X q D g H B t z w c a : ℤ)
    (hm : m = g*D*H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m) (hq : 0 < q)
    (hx : q*X = m*B+g*t) (hdv : g ∣ 2*B) (hz : 2*t*z = 1+H*w)
    (hc : 5 ≤ c) (ho : c%2 = 1) (hb : 2*(c+2)^2 ≤ H)
    (ht : 4*|t| *(m+1) ≤ c*m) (hwidth : 500*(H+6*c*q*D) < 49*m) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500*(j-a) < 49*m ∧ digit m X i = digit m X j := by
  have hh : c < H := by nlinarith
  obtain ⟨C,hC⟩ := hdv
  obtain ⟨k,v,hk,hk',he⟩ := center (a+3*c*q*D) t z w H C (by omega) hz
  have hw : g*t*(2*k-1)+2*B = g*H*v := by linear_combination g*he + hC
  have hpos := mul_pos hq hd
  have hp : 2 ∣ 2*k := dvd_mul_right _ _
  have pair_bound (u : ℤ) (hu : 1 ≤ u) (hu' : u ≤ 3*c) :
      a ≤ left (2*k) q D (2*u) ∧ left (2*k) q D (2*u) < right (2*k) q D (2*u) ∧
        500*(right (2*k) q D (2*u)-a) < 49*m := by
    have hlo : 0 < 2*u*q*D := by linarith only [hpos, mul_le_mul_of_nonneg_right hu hpos.le]
    have hup : 2*u*q*D ≤ 6*c*q*D := by linarith only [mul_le_mul_of_nonneg_right hu' hpos.le]
    have h6 : 6*c*q*D = 2*(3*c*q*D) := by ring
    unfold left right
    omega
  by_cases hn : H ∣ 4*t*q*D
  · have hsmall : 2*|2*drift m D (g*t)| < scale m := by
      have hP : 0 < 2*m*D*g := mul_pos (mul_pos (mul_pos (by decide) hM) hd) hg
      have hu := mul_lt_mul_of_pos_right (ht.trans_lt (mul_lt_mul_of_pos_right hh hM)) hP
      have hmt := congrArg (fun x : ℤ => 2*m^2*x) hm
      unfold scale drift
      rcases le_total 0 (2*((m+1)*(2*m*D*(g*t)))) with hs|hs
      · rw [abs_of_nonneg hs]
        linarith only [hu, hmt, mul_le_mul_of_nonneg_right (le_abs_self t)
          (mul_nonneg (by omega : 0 ≤ m+1) hP.le)]
      · rw [abs_of_nonpos hs]
        linarith only [hu, hmt, mul_le_mul_of_nonneg_right (neg_le_abs t)
          (mul_nonneg (by omega : 0 ≤ m+1) hP.le)]
    have h1 := pair_bound 1 (by decide) (by omega)
    have h3 := pair_bound 3 (by decide) (by omega)
    rcases zero m X q D g H B t (2*k) v hM hm hx hw hp hn hsmall with h|h
    · exact ⟨_,_,h1.1,h1.2.1,h1.2.2,h⟩
    · refine ⟨_,_,h1.1.trans h1.2.1.le,?_,h3.2.2,h⟩
      unfold right
      have heq : 6*q*D = 3*(2*q*D) := by ring
      have : 0 < 2*q*D := by linarith only [hpos]
      rw [show (2:ℤ)*1 = 2 by decide, show (2:ℤ)*3 = 6 by decide]
      omega
  · obtain ⟨r,hr,hr',h⟩ := nonzero m X q D g H B t (2*k) v c hm hd hg hM hx hw hp hc ho hb ht hn
    rcases h with h|h
    · obtain ⟨h1,h2,h3⟩ := pair_bound r hr (by omega)
      exact ⟨_,_,h1,h2,h3,h⟩
    · rw [show 6*r = 2*(3*r) by ring] at h
      obtain ⟨h1,h2,h3⟩ := pair_bound (3*r) (by omega) (by omega)
      exact ⟨_,_,h1,h2,h3,h⟩

#print axioms placed
end Lumen.ThreeResiduals
