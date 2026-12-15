import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace Lumen.EightBridge

private theorem lift_zero {x P : ℤ} (hp : 2000000 ≤ P) (hd : P ∣ x)
    (hb : |x| < 2000000) : x = 0 := by
  have h := hb.trans_le (hp.trans (le_abs_self P))
  rw [Int.abs_eq_natAbs, Int.abs_eq_natAbs] at h
  exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by exact_mod_cast h)

/-- §2.3. Write i = 3α, j = 3γ, u = 3dU and v = 3fV.
The two small congruences force a cubical identity over the integers,
even when clearing the cube directly would exceed P. -/
theorem lift_pair (P d f i j u v : ℤ) (hp : 2000000 ≤ P)
    (hd : 0 < d) (hf : 0 < f) (hd' : d ≤ 7) (hf' : f ≤ 7)
    (hi : |i| ≤ 21) (hj : |j| ≤ 21) (hu : |u| ≤ 345) (hv : |v| ≤ 345)
    (h₁ : P ∣ u*v-9*d*f*i*j) (h₂ : P ∣ u^2*f-3*i*v*d^2) :
    u*v = 9*d*f*i*j ∧ u^2*f = 3*i*v*d^2 ∧ u^3 = 27*d^3*i^2*j := by
  have l₁ : u*v = 9*d*f*i*j := by
    apply sub_eq_zero.mp
    apply lift_zero hp h₁
    calc
      _ ≤ |u*v| + |9*d*f*i*j| := abs_sub _ _
      _ = |u| * |v| + 9*d*f * |i| * |j| := by
        simp only [abs_mul, abs_of_pos hd, abs_of_pos hf, abs_of_pos (by decide : (0:ℤ) < 9)]
      _ ≤ 345*345 + 9*7*7*21*21 := by gcongr
      _ < 2000000 := by decide
  have l₂ : u^2*f = 3*i*v*d^2 := by
    apply sub_eq_zero.mp
    apply lift_zero hp h₂
    calc
      _ ≤ |u^2*f| + |3*i*v*d^2| := abs_sub _ _
      _ = |u|^2*f + 3 * |i| * |v| * d^2 := by
        simp only [abs_mul, abs_pow, abs_of_pos hd, abs_of_pos hf, abs_of_pos (by decide : (0:ℤ) < 3)]
      _ ≤ 345^2*7 + 3*21*345*7^2 := by gcongr
      _ < 2000000 := by decide
  refine ⟨l₁,l₂, mul_left_cancel₀ hf.ne' ?_⟩
  linear_combination u*l₂ + 3*i*d^2*l₁

/-- The eighth-power majorant in §3. -/
theorem envelope (x : ℝ) (hx : x ≤ 1) :
    |4*x-1/2| ≤ 4*x-1/2 + (1-x)^8 := by
  have h := one_add_mul_sub_le_pow (show -1 ≤ 1-x by linarith) 8
  norm_num at h
  exact abs_le.mpr ⟨by linarith, by linarith [show 0 ≤ (1-x)^8 by positivity]⟩

/-- Clearing the identity for §4, with k = k₀ + qn. -/
theorem phase (P Y q h v n k k₀ C ρ σ : ℤ)
    (hY : q*Y = 4*P*h+v) (hk : k = k₀+q*n) :
    (32*Y*k*(k-1)*P^2 + 8*Y*k*P + Y) =
    32*P^2*(Y*k*(k-1)+h*n+C) + 8*P^2*(ρ+1) - 4*σ*P +
      (8*Y*k₀*P + Y - 8*P^2*(ρ+1) + 4*σ*P - 32*P^2*C + 8*v*n*P) := by
  linear_combination 8*n*P*hY + 8*Y*P*hk

-- Generalised from ../eight-24/Class24.lean, now with an independent
-- square end, an arbitrary step q, and the shifted centre k₀.
def drift (P Y C k₀ v n ρ σ : ℤ) :=
  8*Y*k₀*P + Y - 8*P^2*(ρ+1) + 4*σ*P - 32*P^2*C + 8*v*n*P

/-- Cube label after scaling F by 8P². -/
def cube (P Y k : ℤ) :=
  (8*P+1) * ((32*Y*k*(k-1)*P^2 + 8*Y*k*P + Y) % (64*P^3)) / (64*P^3)

/-- Arc hit including the edge coordinates. The scaled representative is
    forced into [0,64P³) by the fact that the candidate label is legal. -/
theorem hit (P Y q h v n k k₀ C ρ σ z : ℤ) (hp : 0 < P)
    (hY : q*Y = 4*P*h+v) (hk : k = k₀+q*n)
    (hr : 0 ≤ ρ) (hr' : ρ < 4) (hs : 1 ≤ σ) (hs' : σ < 2*P)
    (hz : 0 ≤ z) (hz' : z < 2*P) (hq : (Y*k*(k-1)+h*n+C) % (2*P) = z)
    (hd : -8*P^2 < drift P Y C k₀ v n ρ σ)
    (hd' : drift P Y C k₀ v n ρ σ < 8*P^2)
    (l : 16*P ≤ 4*(z+(if z ≥ σ then 0 else 2*P)-σ)*P + drift P Y C k₀ v n ρ σ)
    (u : 4*(z+(if z ≥ σ then 0 else 2*P)-σ)*P + drift P Y C k₀ v n ρ σ ≤ 8*P^2-16*P) :
    cube P Y k = 4*z+ρ+(if z ≥ σ then 1 else 0) := by
  let B := 8*P^2*(ρ+1) - 4*σ*P + drift P Y C k₀ v n ρ σ
  let G := 32*P^2*z+B
  let L := 4*z+ρ+(if z ≥ σ then 1 else 0)
  have pp : 0 < P^2 := by positivity
  have b₁ : -8*P^2 < B := by
    dsimp [B]
    nlinarith only [hd, mul_nonneg hr pp.le, mul_lt_mul_of_pos_right hs' hp]
  have b₂ : B < 40*P^2 := by
    dsimp [B]
    nlinarith only [hd', mul_le_mul_of_nonneg_right (show ρ ≤ 3 by omega) pp.le,
      mul_pos (show 0 < σ by omega) hp]
  have l₁ := mul_le_mul_of_nonneg_left l hp.le
  have u₁ := mul_le_mul_of_nonneg_left u hp.le
  have eq : L*(64*P^3) ≤ (8*P+1)*G ∧ (8*P+1)*G < L*(64*P^3)+64*P^3 := by
    dsimp [G, B, L] at b₁ b₂ ⊢
    split_ifs at l₁ u₁ ⊢ <;> constructor <;> nlinarith only [pp, b₁, b₂, l₁, u₁]
  have leg : 0 ≤ L ∧ L ≤ 8*P := by dsimp [L]; split <;> omega
  have pos : 0 < 64*P^3 := by positivity
  have pos' : 0 < 8*P+1 := by positivity
  have low : 0 ≤ G := by
    by_contra! bad
    exact (not_lt_of_ge ((mul_nonneg leg.1 pos.le).trans eq.1)) (mul_neg_of_pos_of_neg pos' bad)
  have high : G < 64*P^3 := by
    by_contra! bad
    nlinarith only [eq.2, mul_le_mul_of_nonneg_left bad pos'.le,
      mul_le_mul_of_nonneg_right leg.2 pos.le]
  have hq' : z + 2*P*((Y*k*(k-1)+h*n+C) / (2*P)) = (Y*k*(k-1)+h*n+C) := by
    rw [← hq]
    exact Int.emod_add_mul_ediv _ _
  have he : 32*Y*k*(k-1)*P^2 + 8*Y*k*P + Y = G + 64*P^3*((Y*k*(k-1)+h*n+C) / (2*P)) := by
    dsimp [G, B, drift]
    linear_combination phase P Y q h v n k k₀ C ρ σ hY hk - 32*P^2*hq'
  unfold cube
  rw [he, Int.add_mul_emod_self_left, Int.emod_eq_of_lt low high]
  exact (Int.ediv_eq_iff_of_pos pos).mpr eq

#print axioms hit
#print axioms lift_pair
#print axioms envelope
#print axioms phase
end Lumen.EightBridge
