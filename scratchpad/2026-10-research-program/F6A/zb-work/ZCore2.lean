import Mathlib

namespace ZB

theorem lam_core (p m q s V v0 v2 e0 e1 e2 a c X E : ℤ)
    (hq : m = 4 * q) (hm : 10240 ≤ m) (hm3 : m ^ 3 ≤ 16 * (p + 1))
    (hX : m * X = 45 * (p + 1)) (hX0 : 0 ≤ X) (hFE : 5 * (E + V) + X = p)
    (hE : E = s * m) (hs : 0 ≤ s) (hV : 0 ≤ V) (hVm : V < m)
    (hv2 : v2 = v0 - V) (he0 : e0 = 12 * v0 - p) (he2 : e2 = e0 - 12 * V) (he1 : e1 = e0 - 6 * V)
    (hl1 : s + 6 * V - 30 ≤ e0) (hl2 : s + 12 * V - 66 ≤ e0) (hu : e0 ≤ s + 12 * V + 5)
    (ha1 : 16 * p ≤ 360 * a + 180) (ha2 : 360 * a ≤ 16 * p + 900)
    (hc1 : 28 * p ≤ 360 * c + 180) (hc2 : 360 * c ≤ 28 * p + 900) :
    3 * ((E - 2 * v2 + 1) - (p - 3 * a - 3 * c + V ^ 2 - 9 * s - 3 - 3 * (v0 + v2)
        - 2 * q * (e1 + 6 * m))) ≤ 15 * m ^ 2 + 28 * s + 12 * m + 63
    ∧ 4 * ((3 * c + 3 * v2 + 3 * s + q * (e2 + 6 * m) + 1) - (p - 3 * a - 3 * c + V ^ 2 - 9 * s - 3
        - 2 * q * (e1 + 6 * m))) ≤ 26 * m ^ 2 + 49 * s + 15 * m + 112
    ∧ p - 3 * a - 3 * c + V ^ 2 - 6 * s - 6 - (3 * a + 6 * v0 - 6 * s - 4) ≤ m ^ 2 := by
  have hm0 : 0 ≤ m := by linarith
  have hq0 : 0 ≤ q := by linarith
  have d0 : 10240 * (m * m) ≤ m * (m * m) := mul_le_mul_of_nonneg_right hm (by positivity)
  have d1 : 640 * (m * m) ≤ p + 1 := by nlinarith
  have d1' : 10240 * m ≤ m * m := by nlinarith
  have d2 : 6553600 * m ≤ p + 1 := by nlinarith
  have dX : 10240 * X ≤ 45 * (p + 1) := by nlinarith
  have dE : 10240 * s ≤ E := by rw [hE]; nlinarith
  have d4 : 66 ≤ s := by
    by_contra hcon
    have : E ≤ 65 * m := by rw [hE]; nlinarith
    linarith
  have dVV : V * V ≤ m * m := by nlinarith
  have dV2 : 0 ≤ V ^ 2 := sq_nonneg V
  have dqe1 : q * e1 ≤ q * (s + 6 * V + 5) := mul_le_mul_of_nonneg_left (by linarith) hq0
  have dqe2 : q * e2 ≤ q * (s + 5) := mul_le_mul_of_nonneg_left (by linarith) hq0
  have dmix : 0 ≤ (m - V) * (2 * m - V) := mul_nonneg (by linarith) (by linarith)
  subst hq
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith

theorem final_core (p m s V X E Λ : ℤ) (hm : 10240 ≤ m)
    (hcl : (m ^ 3 ≤ 16 * (p + 1) ∧ 15360 ≤ m) ∨ (m ^ 3 ≤ 8 * (p + 1) ∧ 10240 ≤ m))
    (hX : m * X = 45 * (p + 1)) (hX0 : 0 ≤ X) (hFE : 5 * (E + V) + X = p)
    (hE : E = s * m) (hs : 0 ≤ s) (hV : 0 ≤ V) (hVm : V < m)
    (hL : 2 * Λ ≤ 25 * m ^ 2 + 44 * s + 16 * m + 140) :
    3 * (p + 1) + 12 * Λ + 564 * s ≤ 16 * E := by
  have hm0 : 0 < m := by linarith
  have dsX : 225 * s < X := by
    have : (225 * s) * m < X * m := by nlinarith
    exact lt_of_mul_lt_mul_right this hm0.le
  have d1' : 10240 * m ≤ m * m := by nlinarith
  rcases hcl with ⟨h3, h15⟩ | ⟨h3, h10⟩
  · have dmX : 45 * (m * m) ≤ 16 * X := by
      have : m * (45 * (m * m)) ≤ m * (16 * X) := by nlinarith
      exact le_of_mul_le_mul_left this hm0
    have dX : 15360 * X ≤ 45 * (p + 1) := by nlinarith
    nlinarith
  · have dmX : 45 * (m * m) ≤ 8 * X := by
      have : m * (45 * (m * m)) ≤ m * (8 * X) := by nlinarith
      exact le_of_mul_le_mul_left this hm0
    have dX : 10240 * X ≤ 45 * (p + 1) := by nlinarith
    nlinarith

end ZB
