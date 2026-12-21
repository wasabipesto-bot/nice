import Gaps

/- Contributor: Lumen, model GPT-6. Step 36 in place of 82944.
   Adapted from Rotation and SixPairs of #138. -/
namespace Lumen.FourThree
open Lumen.Wall Lumen.Mixed

def moveBy (m v c l k : ℤ) :=
  m^2*(v*36*(2*k+36-l) + l*36*(2*v+c)) + 2*m*l*36*v

theorem pairStep {m X A v c l : ℤ} (hl : l = 1 ∨ l = -1)
    (hx : 2*X = m*A+2*v) (hc : ∃ B, 6*(A-c) = m*B) (k : ℤ) :
    ∃ z, raw m X (l*(k+36))-raw m X (l*k) = moveBy m v c l k + scale m*z := by
  obtain ⟨B,hB⟩ := hc
  refine ⟨(18*X+9*A)*(2*k+36-l)+18*l*A+3*l*B,?_⟩
  unfold raw phase moveBy scale
  rcases hl with rfl|rfl
  · linear_combination (18*m^2*(2*k+36-1)+36*m*(m+1))*hx + 6*m^2*hB
  · linear_combination (18*m^2*(2*k+36+1)-36*m*(m+1))*hx - 6*m^2*hB

theorem smallStep {m v c l k s : ℤ} (hm : 19000000 ≤ m) (hl : l = 1 ∨ l = -1)
    (hs : s = 1 ∨ s = -1) (hv : 1 ≤ s*v ∧ s*v ≤ 27) (hc : 0 ≤ c ∧ c ≤ 96)
    (hk : 193*m ≤ 1000*(s*v)*36*k ∧ 1000*(s*v)*36*k ≤ 207*m) :
    19*scale m ≤ 100*s*moveBy m v c l k ∧ 100*s*moveBy m v c l k ≤ 21*scale m := by
  let Y := s*v*36*(2*k+36-l) + l*36*(2*(s*v)+s*c)
  have hy : 383*m ≤ 1000*Y ∧ 1000*Y ≤ 417*m := by
    have hsc : -96 ≤ s*c ∧ s*c ≤ 96 := by rcases hs with rfl|rfl <;> constructor <;> linarith only [hc]
    unfold Y
    rcases hl with rfl|rfl <;> constructor <;> linarith only [hm,hv,hk,hsc]
  have hr : -(10^10) ≤ 2000*l*36*(s*v) ∧ 2000*l*36*(s*v) ≤ 10^10 := by
    rcases hl with rfl|rfl <;> constructor <;> linarith only [hv]
  have he : 1000*s*moveBy m v c l k = (1000*Y)*m^2 + (2000*l*36*(s*v))*m := by
    unfold moveBy Y
    ring
  have h0 : 0 ≤ m := by omega
  have h1 : (10:ℤ)^10 ≤ m^2 := by nlinarith
  unfold scale
  constructor
  · linarith only [he,show 0 ≤ m^3 by positivity,mul_le_mul_of_nonneg_right hy.1 (sq_nonneg m),
      mul_le_mul_of_nonneg_right hr.1 h0, mul_le_mul_of_nonneg_right h1 h0]
  · linarith only [he,show 0 ≤ m^3 by positivity,mul_le_mul_of_nonneg_right hy.2 (sq_nonneg m),
      mul_le_mul_of_nonneg_right hr.2 h0, mul_le_mul_of_nonneg_right h1 h0]

def Gap (m X A v l : ℤ) : Prop :=
  ∃ H g z : ℤ, 18 ≤ H ∧ m = g*H ∧ H ∣ 36 ∧ -3*H ≤ 4*v ∧ 4*v ≤ 3*H ∧
    2*H ∣ X*(l*(2*z+g)-1)+A

theorem locate {m v : ℤ} (hm : 19000000 ≤ m) (hv : 1 ≤ v ∧ v ≤ 27) (z : ℤ) :
    ∃ k, 36 ∣ k-z ∧ ∀ n : ℕ, n ≤ 5 →
      let t := k + 36*n
      2 ≤ t ∧ 100*t ≤ m ∧ 193*m ≤ 1000*v*36*t ∧ 1000*v*36*t ≤ 207*m := by
  let p := 5*v*36
  have hp : 180 ≤ p ∧ p ≤ 4860 := by unfold p; omega
  let a := m/p
  have h1 : a*p ≤ m := Int.ediv_mul_le _ (by omega)
  have h2 : m < a*p+p := by
    unfold a
    have := Int.emod_lt_of_pos m (show 0 < p by omega)
    linarith only [this, Int.ediv_mul_add_emod m p]
  have h3 : 110 ≤ a := by
    by_contra! h
    have := mul_le_mul_of_nonneg_right (show a ≤ 109 by omega) (show 0 ≤ p by omega)
    omega
  have h4 := mul_le_mul_of_nonneg_left hp.1 (show 0 ≤ a by omega)
  refine ⟨a-108+(z-a)%36,⟨-3-((z-a)/36),by rw [Int.emod_def]; ring⟩,?_⟩
  intro n hn t
  have ht : a-108 ≤ t ∧ t ≤ a+108 := by unfold t; omega
  have h5 := mul_le_mul_of_nonneg_right ht.1 (show 0 ≤ p by omega)
  have h6 := mul_le_mul_of_nonneg_right ht.2 (show 0 ≤ p by omega)
  have h7 : 193*m ≤ 200*(t*p) ∧ 200*(t*p) ≤ 207*m := by
    constructor <;> linarith only [h1,h2,h5,h6,hm,hp]
  refine ⟨by omega,by omega,?_⟩
  rw [show 1000*v*36*t = 200*(t*p) by unfold p; ring]
  exact h7

theorem jumpBound {m v H g l : ℤ} (hm : 19000000 ≤ m)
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

theorem collide {m X A v c l s : ℤ} (hm : 19000000 ≤ m) (hl : l = 1 ∨ l = -1)
    (hs : s = 1 ∨ s = -1) (hv : 1 ≤ s*v ∧ s*v ≤ 27) (hc : 0 ≤ c ∧ c ≤ 96)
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
  let t := fun n : ℕ => k+36*(n:ℤ)
  let a := fun n => raw m X (l*t n)
  let b := fun n => raw m X (l*(t n+g))
  have gap (n : ℕ) (_ : n ≤ 5) : ∃ w, b n = a n+jump m g v l+scale m*((m+1)*w) := by
    apply pairGap hl he hx
    obtain ⟨u,hu⟩ := hz
    obtain ⟨w,hw⟩ : H ∣ t n-z := by
      apply hd.trans
      unfold t
      exact ⟨(k-z)/36+n,by have := Int.ediv_mul_cancel hk; linarith⟩
    refine ⟨u+X*l*w,?_⟩
    linear_combination hu + 2*X*l*hw
  have step (n : ℕ) (hn : n < 5) :
      ∃ S w, a (n+1)-a n = S+scale m*w ∧ 19*scale m ≤ 100*s*S ∧ 100*s*S ≤ 21*scale m := by
    obtain ⟨w,hw⟩ := pairStep hl hx hB (t n)
    refine ⟨_,w,?_,smallStep hm hl hs hv hc (ht n hn.le).2.2⟩
    unfold a
    rw [show t (n+1) = t n+36 by unfold t; push_cast; ring]
    exact hw
  have h0 : 0 < m := by omega
  obtain ⟨n,hn,hh⟩ := rotation a b (scale m) (m+1) _ s (by unfold scale; positivity) hs
    (jumpBound hm hl he hg.le ⟨hv1,hv2⟩) gap step
  obtain ⟨h1,h2,_⟩ := ht n hn
  exact ⟨t n,t n+g,h1,by omega,by unfold t; omega,hh⟩

#print axioms collide
end Lumen.FourThree
