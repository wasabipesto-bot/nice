import SixPairs

/- Contributor: Lumen, model GPT-6. Arithmetic of the repeat gaps. -/
namespace Lumen.Mixed

theorem solveOdd {U a l g N : ℤ} (hl : l = 1 ∨ l = -1) (h : IsCoprime (2*U) N) :
    ∃ z : ℤ, N ∣ U*(l*(2*z+g)-1)+a := by
  obtain ⟨p,q,h⟩ := h
  let w := U*(l*g-1)+a
  refine ⟨-l*p*w, q*w, ?_⟩
  have h2 : l*l = 1 := by rcases hl with rfl|rfl <;> decide
  unfold w
  linear_combination -(U*(l*g-1)+a)*h - 2*U*p*(U*(l*g-1)+a)*h2

theorem solveEven {U a l g N : ℤ} (hl : l = 1 ∨ l = -1) (h : IsCoprime U N)
    (he : 2 ∣ U*(l*g-1)+a) :
    ∃ z : ℤ, 2*N ∣ U*(l*(2*z+g)-1)+a := by
  obtain ⟨p,q,h⟩ := h
  obtain ⟨w,hw⟩ := he
  refine ⟨-l*p*w, q*w, ?_⟩
  have h2 : l*l = 1 := by rcases hl with rfl|rfl <;> decide
  linear_combination hw - 2*w*h - 2*U*p*w*h2

theorem evenGap {m X A v c l : ℤ} (hl : l = 1 ∨ l = -1) (hm : 216 ∣ m)
    (hn : 162 ∣ m) (hx : 2*X = m*A+2*v) (hB : ∃ B, 6*(A-c) = m*B)
    (hc : 4 ∣ c) (hv : v = 8 ∨ v = -8 ∨ v = 64 ∨ v = -64) :
    Gap m X A v l := by
  obtain ⟨t,ht⟩ := hm
  obtain ⟨B,hB⟩ := hB
  have hd : A-c = 36*(t*B) := by rw [ht] at hB; linarith
  have hX : X = 108*(t*A)+v := by rw [ht] at hx; linarith
  have h4 : 4 ∣ X := by omega
  have ha : 4 ∣ A := by omega
  have h3 : IsCoprime (2*X) 3 := by
    obtain ⟨q,hq⟩ : ∃ q : ℤ, 2*X = 3*q+1 ∨ 2*X = 3*q-1 := by
      refine ⟨(2*X+1)/3,?_⟩
      omega
    rcases hq with h|h
    · exact ⟨1,-q,by linarith⟩
    · exact ⟨-1,q,by linarith⟩
  obtain ⟨g,hg⟩ := hn
  obtain ⟨z,hz⟩ := solveOdd (a := A) (g := g) hl (show IsCoprime (2*X) (3^4) from h3.pow_right)
  refine ⟨162,g,z,by decide,by linarith,by decide,by omega,by omega,?_⟩
  have h : 4 ∣ X*(l*(2*z+g)-1)+A := dvd_add (dvd_mul_of_dvd_left h4 _) ha
  exact (show IsCoprime (4 : ℤ) (3^4) from ⟨-20,1,by decide⟩).mul_dvd h hz

theorem atPower {m X A v l U a g : ℤ} (hl : l = 1 ∨ l = -1)
    (k : ℕ) (hk : 2 ≤ k) (h' : k ≤ 10) (hm : m = g*(9*2^k))
    (hx : X = 9*U) (ha : A = 9*a) (ho : U%2 = 1) (hp : (g+a)%2 = 1)
    (hv : v = 27 ∨ v = -27) : Gap m X A v l := by
  have h2 : IsCoprime U 2 := ⟨1,-(U/2),by omega⟩
  have he : 2 ∣ U*(l*g-1)+a := by
    rw [Int.dvd_iff_emod_eq_zero,Int.add_emod,Int.mul_emod,ho]
    rcases hl with rfl|rfl <;> simp only [one_mul,neg_one_mul] <;> omega
  obtain ⟨z,hz⟩ := solveEven hl (show IsCoprime U (2^k) from h2.pow_right) he
  have h0 : (4:ℤ) ≤ 2^k := pow_le_pow_right₀ (show (1:ℤ) ≤ 2 by decide) hk
  refine ⟨9*2^k,g,z,by omega,hm,?_,by omega,by omega,?_⟩
  · exact (mul_dvd_mul (dvd_refl (9:ℤ)) (pow_dvd_pow 2 h')).trans (by decide)
  · obtain ⟨w,hw⟩ := hz
    exact ⟨w,by rw [hx,ha]; linear_combination 9*hw⟩

end Lumen.Mixed
