import F12S.C70.Bridge

/- Contributor: Lumen, model GPT-6. Four failures in a short arc
   cannot have mixed second difference near a half-turn. -/
namespace Lumen.UnitPairs
open Lumen.Wall

theorem failRange (T b a a' D : ℤ) (ht : 0 < T)
    (h : ∃ z, a' = a+D+T*(b*z)) (hne : (a/T)%b ≠ (a'/T)%b) :
    (0 ≤ D → T-D ≤ a%T) ∧ (D ≤ 0 → a%T < -D) := by
  obtain ⟨z,rfl⟩ := h
  have h0 := Int.emod_nonneg a ht.ne'
  have h1 := Int.emod_lt_of_pos a ht
  have hh : ¬ (0 ≤ a%T+D ∧ a%T+D < T) := by
    rintro ⟨hl,hu⟩
    apply hne
    have he : a+D+T*(b*z) = a%T+D+T*(a/T+b*z) := by
      linarith only [Int.ediv_mul_add_emod a T]
    rw [he, Int.add_mul_ediv_left _ _ ht.ne', Int.ediv_eq_zero_of_lt hl hu,
      zero_add, Int.add_mul_emod_self_left]
  omega

theorem halfTurn (T P w : ℤ) (ht : 0 < T)
    (hp : 493*T ≤ 1000*P ∧ 1000*P ≤ 507*T)
    (hw : ∃ z, w = P+T*z) : 2465*T ≤ 5000*w ∨ 5000*w ≤ -2465*T := by
  obtain ⟨z,hz⟩ := hw
  by_cases h : 0 ≤ z
  · have := mul_nonneg ht.le h
    omega
  · have := mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) ht.le
    omega

theorem rectangle (T D a b c d P : ℤ) (ht : 0 < T) (hd : -154*T ≤ 625*D ∧ 625*D ≤ 154*T)
    (hp : 493*T ≤ 1000*P ∧ 1000*P ≤ 507*T)
    (hc : ∃ z, d-c-b+a = P+T*z ∨ d-c-b+a = -P+T*z)
    (h : ∀ r ∈ [a,b,c,d], (0 ≤ D → T-D ≤ r%T) ∧ (D ≤ 0 → r%T < -D)) : False := by
  have dist (x y : ℤ) (hx : x ∈ [a,b,c,d]) (hy : y ∈ [a,b,c,d]) :
      -154*T ≤ 625*(x%T-y%T) ∧ 625*(x%T-y%T) ≤ 154*T := by
    have h1 := h x hx
    have h2 := h y hy
    have h3 := Int.emod_nonneg x ht.ne'
    have h4 := Int.emod_lt_of_pos x ht
    have h5 := Int.emod_nonneg y ht.ne'
    have h6 := Int.emod_lt_of_pos y ht
    omega
  have h1 := dist d c (by simp) (by simp)
  have h2 := dist b a (by simp) (by simp)
  let w := d%T-c%T-b%T+a%T
  have hw : -2464*T ≤ 5000*w ∧ 5000*w ≤ 2464*T := by unfold w; omega
  obtain ⟨z,hz⟩ := hc
  have he := show w = d-c-b+a - T*(d/T-c/T-b/T+a/T) by
    unfold w
    linarith only [Int.ediv_mul_add_emod a T, Int.ediv_mul_add_emod b T,
      Int.ediv_mul_add_emod c T, Int.ediv_mul_add_emod d T]
  rcases hz with hz|hz
  · have := halfTurn T P w ht hp ⟨z-(d/T-c/T-b/T+a/T),by rw [he,hz]; ring⟩
    omega
  · have := halfTurn T P (-w) ht hp ⟨-z+(d/T-c/T-b/T+a/T),by rw [he,hz]; ring⟩
    omega

def drift (m v D l : ℤ) := 4*(m+1)*m*l*D*v

theorem pair {m X A v D H l k : ℤ} (hl : l = 1 ∨ l = -1) (hm : m = D*H)
    (hx : X = m*A+v) (hk : H ∣ X*(l*(2*k+2*D)-1)+2*A) :
    ∃ z, raw m X (l*(k+2*D)) = raw m X (l*k)+drift m v D l+scale m*((m+1)*z) := by
  obtain ⟨z,hz⟩ := hk
  refine ⟨l*z,?_⟩
  unfold raw phase scale drift
  rcases hl with rfl|rfl
  · linear_combination 4*(m+1)*m*D*hx + 2*(m+1)*m^2*D*hz - 2*(m+1)*m^2*z*hm
  · linear_combination -4*(m+1)*m*D*hx - 2*(m+1)*m^2*D*hz + 2*(m+1)*m^2*z*hm

theorem phaseStep {m X A v l : ℤ} (hl : l = 1 ∨ l = -1) (hx : X = m*A+v)
    (k H J : ℤ) :
    raw m X (l*(k+(J+1)*H)) - raw m X (l*(k+J*H)) - raw m X (l*(k+1*H)) +
        raw m X (l*(k+0*H)) =
      2*m^2*v*J*H^2 + scale m*((X+A)*J*H^2) := by
  unfold raw phase scale
  rcases hl with rfl|rfl <;> linear_combination 2*m^2*J*H^2*hx

end Lumen.UnitPairs
