-- Contributor: Lumen, model GPT-6
import Translate
import Large

namespace Lumen.NineTranslates
open Lumen.HeavyNine

theorem label (m X k : ℤ) : Wall.digit m X k = Z m X k := by
  simp only [Wall.digit, Wall.raw, Wall.phase, Wall.scale, Z, raw, mul_assoc]

/-- Each relation gives a collision in every window, with a factorization
    certificate. The last hypothesis is automatic for the smooth split,
    and vacuous for the large complementary divisor of an odd composite. -/
theorem nine_translates (m X y A e H D z w a : ℤ) (hc : classes m X A e)
    (hs : e = 1 ∨ e = -1) (hx : X = 27*y^3) (hm : m = 9*D*H)
    (hd : 2 ≤ D) (hh : 7 ≤ H) (hz : 6*z = 1+H*w)
    (hp : 2 ∣ D → ¬2 ∣ X) (hbase : 16000000 < m)
    (hfac : H ≤ 1333 → (2 ∣ D ∨ 3 ∣ D) ∧ ∃ u v : ℤ, H*u = 1+D*v) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 12*(j-a) < m ∧ Z m X i = Z m X j := by
  by_cases h : H ≤ 1333
  · obtain ⟨hr,u,v,hcop⟩ := hfac h
    obtain ⟨l,h₁,h₂,h₃,h₄⟩ := Translates.small_cofactor m X y A e H D z w u v a
      hc hs hx hm hh hz hcop hr hp h hbase
    exact ⟨l,l+2*D,h₁,h₂,h₃,h₄⟩
  clear hp hfac
  have he : e^2 = 1 := by rcases hs with rfl|rfl <;> decide
  have hz₁ : 2*(3*e)*(e*z) = 1+H*w := by linear_combination 6*z*he + hz
  have hz₂ : 2*(6*e)*(3*e*z^2) = 1+H*(w*(2+H*w)) := by
    linear_combination 36*z^2*he + (6*z+1+H*w)*hz
  have hq : ∃ q t s b : ℤ, (1 ≤ q ∧ q ≤ 2) ∧ (-6 ≤ t ∧ t ≤ 6) ∧
      q*X = m*(9*A)+9*t ∧ 2*t*s = 1+H*b := by
    have h81 : 81 ∣ 9*m*A := ⟨D*H*A, by rw [hm]; ring⟩
    rcases hc with h₁|h₂|h₃|h₄|h₅
    · exact ⟨1,3*e,_,_,by decide,by omega,by linear_combination h₁,hz₁⟩
    · exact ⟨1,6*e,_,_,by decide,by omega,by linear_combination h₂,hz₂⟩
    · exact ⟨2,3*e,_,_,by decide,by omega,by linear_combination h₃,hz₁⟩
    · exact ⟨2,6*e,_,_,by decide,by omega,by linear_combination h₄,hz₂⟩
    · omega
  obtain ⟨q,t,s,b,hq',ht,heq,hz'⟩ := hq
  obtain ⟨i,j,hi,hij,hj,hit⟩ :=
    Large.large m X D H q t A s b a hm hd (by omega) hq' ht heq hz'
  rw [label,label] at hit
  exact ⟨i,j,hi,hij,hj,hit⟩

#print axioms nine_translates

end Lumen.NineTranslates
