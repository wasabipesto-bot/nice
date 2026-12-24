import Placement
import Pairs

/- Contributor: Lumen, model GPT-6. Four failed pairs force a short arc
   for the four left phases. Work within the actual high and low ends. -/
namespace Lumen.UnitPairs
open Lumen.Wall

theorem hit {m X A v u D H l : ℤ} (hm : 16000000 ≤ m)
    (he : m = D*H) (hc : IsCoprime X m) (ho : H%2 = 1)
    (hr : Range H u) (hv : v = u ∨ v = -u)
    (hx : X = m*A+v) (hl : l = 1 ∨ l = -1) :
    ∃ p q, 2 ≤ p ∧ p < q ∧ 10*(q+5) ≤ m ∧ digit m X (l*p) = digit m X (l*q) := by
  have hH := hr.1
  have hD : 0 < D := by
    by_contra! hn
    have := mul_nonpos_of_nonpos_of_nonneg hn (show 0 ≤ H by omega)
    omega
  have hD' : 65*D ≤ m := by linarith only [he,mul_le_mul_of_nonneg_left hH hD.le]
  obtain ⟨k,hk,hk',hw⟩ := centre hl he hH hc ho A
  obtain ⟨J,hJ,hJ',hp⟩ := place hm hr
  have hd := driftBound hm he hD hr hv hl
  let a := fun n : ℤ => raw m X (l*(k+n*H))
  have ht : 0 < scale m := by
    have : 0 < m := by omega
    unfold scale
    positivity
  by_contra! hn
  apply rectangle (scale m) (drift m v D l) (a 0) (a 1) (a J) (a (J+1)) _ ht hd hp
  · refine ⟨(X+A)*J*H^2,?_⟩
    unfold a
    rw [phaseStep hl hx]
    rcases hv with rfl|rfl
    · exact Or.inl rfl
    · right; ring
  intro r hr'
  obtain ⟨n,h1,h2,rfl⟩ : ∃ n : ℤ, 0 ≤ n ∧ n ≤ J+1 ∧ r = a n := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hr'
    rcases hr' with rfl|rfl|rfl|rfl
    · exact ⟨0,by omega,by omega,rfl⟩
    · exact ⟨1,by omega,by omega,rfl⟩
    · exact ⟨J,by omega,by omega,rfl⟩
    · exact ⟨J+1,by omega,by omega,rfl⟩
  have h0 : 0 ≤ H := by omega
  have h3 := mul_nonneg h1 h0
  have h4 := mul_le_mul_of_nonneg_right h2 h0
  rw [add_mul,one_mul] at h4
  have h5 : H ≤ 231 := by unfold Range at hr; omega
  exact failRange _ _ _ _ _ ht (pair hl he hx (hw n))
    (hn (k+n*H) (k+n*H+2*D) (by omega) (by omega) (by omega))

theorem no_long {m x : ℕ} {A v u D H : ℤ} (hm : 16000000 ≤ m)
    (hx1 : 1 ≤ x) (hxm : x < m) (hc : Nat.Coprime x m)
    (he : (m : ℤ) = D*H) (ho : H%2 = 1) (hr : Range H u) (hv : v = u ∨ v = -u)
    (hx : (x : ℤ)^3 = m*A+v) : ¬ F12S.Long (m+1) x := by
  have hu : IsCoprime ((x:ℤ)^3) (m:ℤ) := hc.isCoprime.pow_left
  have hm' : 16000000 ≤ (m:ℤ) := by omega
  obtain ⟨p,q,hp,hq,he',hh⟩ := hit hm' he hu ho hr hv hx (Or.inl rfl)
  obtain ⟨a,b,ha,hb,hf,hl⟩ := hit hm' he hu ho hr hv hx (Or.inr rfl)
  simp only [one_mul] at hh
  simp only [neg_one_mul] at hl
  apply Dyadic.Blocked.short hm hx1 hxm
  exact Or.inr ⟨p,q,-b,-a,⟨hp,hq,he',hh⟩,by omega,by omega,by omega,hl.symm⟩

#print axioms no_long
end Lumen.UnitPairs
