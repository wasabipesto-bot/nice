import Mathlib

namespace ZB

/-- the size facts in abstract form -/
theorem size_core (p m q s V v0 v2 e0 e1 e2 a c X E : ℤ)
    (hq : m = 4 * q) (hm : 10240 ≤ m) (hm3 : m ^ 3 ≤ 16 * (p + 1))
    (hX : m * X = 45 * (p + 1)) (hX0 : 0 ≤ X) (hFE : 5 * (E + V) + X = p)
    (hE : E = s * m) (hs : 0 ≤ s) (hV : 0 ≤ V) (hVm : V < m)
    (hv2 : v2 = v0 - V) (he0 : e0 = 12 * v0 - p) (he2 : e2 = e0 - 12 * V) (he1 : e1 = e0 - 6 * V)
    (hl1 : s + 6 * V - 30 ≤ e0) (hl2 : s + 12 * V - 66 ≤ e0) (hu : e0 ≤ s + 12 * V + 5)
    (ha1 : 16 * p ≤ 360 * a + 180) (ha2 : 360 * a ≤ 16 * p + 900)
    (hc1 : 28 * p ≤ 360 * c + 180) (hc2 : 360 * c ≤ 28 * p + 900) :
    0 ≤ e2 ∧ s ≤ e0 + 30 ∧ s ≤ e1 + 30 ∧ s ≤ e2 + 66
    ∧ m * (e0 + 12 * m) + 24 * s < p ∧ E + 3 * m < p
    ∧ p - 3 * a - 3 * c + V ^ 2 - 6 * s - 3 - 3 * (v0 + v2) < 2 * v0
    ∧ 2 * v0 + E + 2 * m < 3 * a + 3 * v0 - 6 * s
    ∧ 3 * a + 3 * v0 + q * (e0 + 6 * m) < 3 * c + 3 * v2
    ∧ E - 2 * v2 + 1 ≤ p - 3 * a - 3 * c + V ^ 2 - 6 * s - 3 - 3 * (v0 + v2)
    ∧ 3 * c + 3 * v2 + 3 * s + q * (e2 + 6 * m) + 1 ≤ 3 * a + 6 * v0 - 6 * s - 4 + 3
    ∧ 3 * a + 6 * v0 + q * (e0 + 6 * m) < 3 * c + 6 * v2
    ∧ 3 * c + 6 * v2 + 3 * s + q * (e2 + 6 * m) < -2 * v2 - 2 * m + p
    ∧ 3 * a + 6 * v0 + q * (e0 + 6 * m) + 3 * v0 + 3 * m + 3 ≤ p := by
  have hm0 : 0 ≤ m := by linarith
  have hq0 : 0 ≤ q := by linarith
  have d0 : 10240 * (m * m) ≤ m * (m * m) := mul_le_mul_of_nonneg_right hm (by positivity)
  have d1 : 640 * (m * m) ≤ p + 1 := by nlinarith
  have d1' : 10240 * m ≤ m * m := by nlinarith
  have d2 : 6553600 * m ≤ p + 1 := by nlinarith
  have dX : 10240 * X ≤ 45 * (p + 1) := by nlinarith
  have dE : 10240 * s ≤ E := by rw [hE]; nlinarith
  have d3 : 51200 * s ≤ p := by linarith
  have d4 : 66 ≤ s := by
    by_contra hcon
    have : E ≤ 65 * m := by rw [hE]; nlinarith
    linarith
  have dVV : V * V ≤ m * m := by nlinarith
  have dV2 : 0 ≤ V ^ 2 := sq_nonneg V
  have dqe0 : q * e0 ≤ q * (s + 12 * V + 5) := mul_le_mul_of_nonneg_left hu hq0
  have dqe2 : q * e2 ≤ q * (s + 5) := mul_le_mul_of_nonneg_left (by linarith) hq0
  have dqV : q * V ≤ q * m := mul_le_mul_of_nonneg_left hVm.le hq0
  have dme0 : m * e0 ≤ m * (s + 12 * V + 5) := mul_le_mul_of_nonneg_left hu hm0
  have dmV : m * V ≤ m * m := mul_le_mul_of_nonneg_left hVm.le hm0
  subst hq
  refine ⟨by linarith, by linarith, by linarith, by linarith, ?_, by linarith, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith

end ZB
