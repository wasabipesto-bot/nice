import Rectangle

/- Contributor: Lumen, model GPT-6. Uniform constants at the original lower endpoint. -/
namespace Lumen.UnitPairs
open Lumen.Wall

def Range (H u : ℤ) : Prop := 65 ≤ H ∧ ((u = 1 ∧ H ≤ 231) ∨ (u = 8 ∧ H ≤ 159))

theorem place {m u H : ℤ} (hm : 16000000 ≤ m) (hr : Range H u) :
    ∃ J : ℤ, 0 ≤ J ∧ 100*(J*H) ≤ m ∧
      493*scale m ≤ 1000*(2*m^2*u*J*H^2) ∧ 1000*(2*m^2*u*J*H^2) ≤ 507*scale m := by
  obtain ⟨hH,h⟩ := hr
  let W := u*H^2
  have hw : 65*H ≤ W ∧ W ≤ 202248 := by
    unfold W
    rcases h with ⟨rfl,hh⟩|⟨rfl,hh⟩ <;> constructor <;> nlinarith
  have hw' : 0 < 2*W := by omega
  let J := (m+W)/(2*W)
  have hJ : 0 ≤ J := Int.ediv_nonneg (by omega) hw'.le
  have h1 : J*(2*W) ≤ m+W := Int.ediv_mul_le _ hw'.ne'
  have h2 : m+W < J*(2*W)+2*W := by
    unfold J
    linarith only [Int.emod_lt_of_pos (m+W) hw',Int.ediv_mul_add_emod (m+W) (2*W)]
  have h3 : 493*m ≤ 1000*(W*J) ∧ 1000*(W*J) ≤ 507*m := by
    constructor <;> linarith only [hm,hw,h1,h2]
  refine ⟨J,hJ,?_,?_⟩
  · linarith only [hm,h3.2,mul_le_mul_of_nonneg_left hw.1 hJ]
  · unfold scale
    unfold W at h3
    constructor
    · linarith only [mul_le_mul_of_nonneg_left h3.1 (sq_nonneg m)]
    · linarith only [mul_le_mul_of_nonneg_left h3.2 (sq_nonneg m)]

theorem driftBound {m v u D H l : ℤ} (hm : 16000000 ≤ m)
    (he : m = D*H) (hD : 0 < D) (hr : Range H u) (hv : v = u ∨ v = -u)
    (hl : l = 1 ∨ l = -1) :
    -154*scale m ≤ 625*drift m v D l ∧ 625*drift m v D l ≤ 154*scale m := by
  have h1 : 65*D ≤ m := by
    linarith only [he,mul_le_mul_of_nonneg_left hr.1 hD.le]
  have h2 : -8*D ≤ l*D*v ∧ l*D*v ≤ 8*D := by
    have h : -8 ≤ l*v ∧ l*v ≤ 8 := by
      rcases hl with rfl|rfl <;> simp only [one_mul,neg_one_mul] <;> unfold Range at hr <;> omega
    constructor <;> linarith only [mul_le_mul_of_nonneg_left h.1 hD.le,
      mul_le_mul_of_nonneg_left h.2 hD.le]
  have h0 : 0 ≤ m := by omega
  have h3 : 0 ≤ (m+1)*m := by positivity
  have h4 : 1000*m^2 ≤ m^3 := by
    linarith only [mul_le_mul_of_nonneg_left (show 1000 ≤ m by omega) (sq_nonneg m)]
  unfold scale drift
  constructor <;> linarith only [h4,sq_nonneg m,mul_le_mul_of_nonneg_left h1 h3,
    mul_le_mul_of_nonneg_left h2.1 h3,mul_le_mul_of_nonneg_left h2.2 h3]

theorem centre {m X D H l : ℤ} (hl : l = 1 ∨ l = -1)
    (he : m = D*H) (hH : 65 ≤ H) (hc : IsCoprime X m) (ho : H%2 = 1) (A : ℤ) :
    ∃ k : ℤ, 2 ≤ k ∧ k ≤ H+1 ∧ ∀ n : ℤ, H ∣ X*(l*(2*(k+n*H)+2*D)-1)+2*A := by
  have h2 : IsCoprime 2 H := ⟨-(H/2),1,by omega⟩
  have hX := hc.of_isCoprime_of_dvd_right (show H ∣ m from ⟨D,by linarith⟩)
  obtain ⟨p,q,hq⟩ := h2.mul_left hX
  let w := X*(l*(2*2+2*D)-1)+2*A
  let z := -l*p*w
  have hp : 0 < H := by omega
  refine ⟨2+z%H,by have := Int.emod_nonneg z hp.ne'; omega,
    by have := Int.emod_lt_of_pos z hp; omega,?_⟩
  intro n
  have hw : 2*X*l*z+w = H*(q*w) := by
    have hll : l*l = 1 := by rcases hl with rfl|rfl <;> decide
    unfold z
    linear_combination -w*hq - 2*X*p*w*hll
  unfold w at hw
  refine ⟨q*w+2*X*l*(n-z/H),?_⟩
  unfold w
  linear_combination hw + 2*X*l*Int.ediv_mul_add_emod z H

end Lumen.UnitPairs
