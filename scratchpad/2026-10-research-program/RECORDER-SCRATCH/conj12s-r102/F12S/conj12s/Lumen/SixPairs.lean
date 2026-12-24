import Rotation

/- Contributor: Lumen, model GPT-6. Place six congruent pairs in the actual window. -/
namespace Lumen.Mixed
open Lumen.Wall

def Gap (m X A v l : ℤ) : Prop :=
  ∃ H g z : ℤ, 18 ≤ H ∧ m = g*H ∧ H ∣ 82944 ∧ -3*H ≤ 4*v ∧ 4*v ≤ 3*H ∧
    2*H ∣ X*(l*(2*z+g)-1)+A

theorem locate {m v : ℤ} (hm : 10^16 ≤ m) (hv : 1 ≤ v ∧ v ≤ 64) (z : ℤ) :
    ∃ k, 82944 ∣ k-z ∧ ∀ n : ℕ, n ≤ 5 →
      let t := k + 82944*n
      2 ≤ t ∧ 100*t ≤ m ∧ 199*m ≤ 1000*v*82944*t ∧ 1000*v*82944*t ≤ 201*m := by
  let p := 5*v*82944
  have hp : 414720 ≤ p ∧ p ≤ 26542080 := by unfold p; omega
  let a := m/p
  have h1 : a*p ≤ m := Int.ediv_mul_le _ (by omega)
  have h2 : m < a*p+p := by
    unfold a
    have := Int.emod_lt_of_pos m (show 0 < p by omega)
    linarith only [this, Int.ediv_mul_add_emod m p]
  have h3 : 2 ≤ a := by
    by_contra! h
    have := mul_le_mul_of_nonneg_right (show a ≤ 1 by omega) (show 0 ≤ p by omega)
    omega
  have h4 := mul_le_mul_of_nonneg_left hp.1 (show 0 ≤ a by omega)
  refine ⟨a+(z-a)%82944,⟨-((z-a)/82944),by rw [Int.emod_def]; ring⟩,?_⟩
  intro n hn t
  have ht : a ≤ t ∧ t ≤ a+497664 := by unfold t; omega
  have h5 := mul_le_mul_of_nonneg_right ht.1 (show 0 ≤ p by omega)
  have h6 := mul_le_mul_of_nonneg_right ht.2 (show 0 ≤ p by omega)
  have h7 : 199*m ≤ 200*(t*p) ∧ 200*(t*p) ≤ 201*m := by
    constructor <;> linarith only [h1,h2,h5,h6,hm,hp]
  refine ⟨by omega,by omega,?_⟩
  rw [show 1000*v*82944*t = 200*(t*p) by unfold p; ring]
  exact h7

theorem jumpBound {m v H g l : ℤ} (hm : 10^16 ≤ m)
    (hl : l = 1 ∨ l = -1) (he : m = g*H) (hg : 0 ≤ g)
    (hv : -3*H ≤ 4*v ∧ 4*v ≤ 3*H) :
    -76*scale m ≤ 100*jump m g v l ∧ 100*jump m g v l ≤ 76*scale m := by
  have h1 : -3*m ≤ 4*g*v ∧ 4*g*v ≤ 3*m := by
    constructor <;> linarith only [he,mul_le_mul_of_nonneg_left hv.1 hg,
      mul_le_mul_of_nonneg_left hv.2 hg]
  have h0 : 0 ≤ (m+1)*m := by
    have : 0 < m := by omega
    positivity
  have h2 : 75*m^2 ≤ m^3 := by
    linarith only [mul_le_mul_of_nonneg_left (show 75 ≤ m by omega) (sq_nonneg m)]
  unfold jump scale
  rcases hl with rfl|rfl <;> constructor <;>
    linarith only [h2,mul_le_mul_of_nonneg_left h1.1 h0,mul_le_mul_of_nonneg_left h1.2 h0]

theorem collide {m X A v c l s : ℤ} (hm : 10^16 ≤ m) (hl : l = 1 ∨ l = -1)
    (hs : s = 1 ∨ s = -1) (hv : 1 ≤ s*v ∧ s*v ≤ 64) (hc : 0 ≤ c ∧ c ≤ 96)
    (hx : 2*X = m*A+2*v) (hB : ∃ B, 6*(A-c) = m*B)
    (h : Gap m X A v l) :
    ∃ p q, 2 ≤ p ∧ p < q ∧ 10*(q+5) ≤ m ∧ digit m X (l*p) = digit m X (l*q) := by
  obtain ⟨H,g,z,hH,he,hd,hv1,hv2,hz⟩ := h
  have hg : 0 < g := by
    by_contra! hn
    have := mul_nonpos_of_nonpos_of_nonneg hn (show 0 ≤ H by omega)
    omega
  have hg' := mul_le_mul_of_nonneg_left hH hg.le
  obtain ⟨k,hk,ht⟩ := locate hm hv z
  let t := fun n : ℕ => k+82944*(n:ℤ)
  let a := fun n => raw m X (l*t n)
  let b := fun n => raw m X (l*(t n+g))
  have gap (n : ℕ) (_ : n ≤ 5) : ∃ w, b n = a n+jump m g v l+scale m*((m+1)*w) := by
    apply pairGap hl he hx
    obtain ⟨u,hu⟩ := hz
    obtain ⟨w,hw⟩ : H ∣ t n-z := by
      apply hd.trans
      unfold t
      exact ⟨(k-z)/82944+n,by have := Int.ediv_mul_cancel hk; linarith⟩
    refine ⟨u+X*l*w,?_⟩
    linear_combination hu + 2*X*l*hw
  have step (n : ℕ) (hn : n < 5) :
      ∃ S w, a (n+1)-a n = S+scale m*w ∧ 19*scale m ≤ 100*s*S ∧ 100*s*S ≤ 21*scale m := by
    obtain ⟨w,hw⟩ := pairStep hl hx hB (t n)
    refine ⟨_,w,?_,smallStep hm hl hs hv hc (ht n hn.le).2.2⟩
    unfold a
    rw [show t (n+1) = t n+82944 by unfold t; push_cast; ring]
    exact hw
  have h0 : 0 < m := by omega
  obtain ⟨n,hn,hh⟩ := rotation a b (scale m) (m+1) _ s (by unfold scale; positivity) hs
    (jumpBound hm hl he hg.le ⟨hv1,hv2⟩) gap step
  obtain ⟨h1,h2,_⟩ := ht n hn
  exact ⟨t n,t n+g,h1,by omega,by unfold t; omega,hh⟩

#print axioms collide
end Lumen.Mixed
