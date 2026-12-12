import Ladder.Loc
import DigitSumCore.Envelope
import DigitSumCrude.Params

/-!
# Ladder.Blocks: the local factor of a block-constant function through base `b/m` (J1)

Skeleton S0 (BLUEPRINT-L §2.2, §6); milestone M2: every statement proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- the block of a digit -/
def blk (b m d : ℕ) : ℕ := d / (b / m)

/-- the digit function of a block-constant character -/
noncomputable def bfun (b m : ℕ) (v : ℕ → ℂ) (a : ℕ) : ℂ := v (blk b m a)

/-- the envelope: the core's envelope in base `b/m` at the digit `⌊a/m⌋` -/
noncomputable def gJ (b m a : ℕ) : ℝ := env (b / m) 0 (a / m)

noncomputable def rhoJ (m : ℕ) : ℝ := 1 - 1 / (7 * (m : ℝ) ^ 2)

/-- `G = m(⌊log₂ b⌋ + 5)` as a natural number -/
def GJ (b m : ℕ) : ℕ := m * (Nat.log 2 b + 5)

private theorem ee_zero₁ : ee 0 = 1 := by simpa using ee_intCast 0

theorem sum_range_mul_div {R : Type*} [CommSemiring R] (f : ℕ → R) (m n : ℕ) :
    ∑ a ∈ range (m * n), f (a / m) = m * ∑ a ∈ range n, f a := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hblk : ∑ x ∈ range m, f ((m * n + x) / m) = ∑ _x ∈ range m, f n := by
      refine Finset.sum_congr rfl fun x hx => ?_
      have hx' := Finset.mem_range.1 hx
      rw [Nat.mul_add_div (by omega), Nat.div_eq_of_lt hx', add_zero]
    rw [Nat.mul_succ, Finset.sum_range_add, ih, hblk, Finset.sum_const, Finset.card_range,
      nsmul_eq_mul, Finset.sum_range_succ, mul_add]

/-- a normalised sum of `m` terms of modulus at most one -/
theorem norm_avg_le_one {m : ℕ} (hm : 0 < m) {u : ℕ → ℂ} (hu : ∀ c ∈ range m, ‖u c‖ ≤ 1) :
    ‖(m : ℂ)⁻¹ * ∑ c ∈ range m, u c‖ ≤ 1 := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hm', mul_one]
  refine (norm_sum_le _ _).trans ?_
  calc ∑ c ∈ range m, ‖u c‖ ≤ ∑ _c ∈ range m, (1 : ℝ) := Finset.sum_le_sum hu
    _ = m := by simp

theorem lf_bfun_eq {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℂ) (t : ℝ) :
    lf b (bfun b m v) t = phi (b / m) t *
      ((m : ℂ)⁻¹ * ∑ c ∈ range m, v c * ee (-((c * (b / m) : ℕ) : ℝ) * t)) := by
  obtain ⟨B, rfl⟩ := hmb
  have hB : 0 < B := by
    rcases Nat.eq_zero_or_pos B with h | h
    · subst h; simp at hb
    · exact h
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B hm
  unfold lf phi bfun blk
  rw [hdiv]
  have key : ∀ k : ℕ, ∑ a ∈ range (k * B), v (a / B) * ee (-(a : ℝ) * t)
      = (∑ c ∈ range k, v c * ee (-((c * B : ℕ) : ℝ) * t)) * ∑ u ∈ range B, ee (-(u : ℝ) * t) := by
    intro k
    induction k with
    | zero => rw [Nat.zero_mul, Finset.range_zero, Finset.sum_empty, Finset.sum_empty, zero_mul]
    | succ k ih =>
      have h2 : ∑ u ∈ range B, v ((k * B + u) / B) * ee (-((k * B + u : ℕ) : ℝ) * t)
          = v k * ee (-((k * B : ℕ) : ℝ) * t) * ∑ u ∈ range B, ee (-(u : ℝ) * t) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun u hu => ?_
        have hu' := Finset.mem_range.1 hu
        have hd : (k * B + u) / B = k := by
          rw [Nat.add_comm, Nat.add_mul_div_right _ _ hB, Nat.div_eq_of_lt hu', zero_add]
        have harg : -((k * B + u : ℕ) : ℝ) * t = -((k * B : ℕ) : ℝ) * t + -(u : ℝ) * t := by
          push_cast; ring
        rw [hd, mul_assoc, ← ee_add, harg]
      rw [Nat.succ_mul, Finset.sum_range_add, ih, Finset.sum_range_succ, add_mul, h2]
  rw [key m]
  have e : ((m * B : ℕ) : ℂ)⁻¹ = (m : ℂ)⁻¹ * (B : ℂ)⁻¹ := by push_cast; rw [mul_inv]
  rw [e]
  ring

theorem phi_eq_blk {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (t : ℝ) :
    phi b t = phi (b / m) t *
      ((m : ℂ)⁻¹ * ∑ c ∈ range m, ee (-((c * (b / m) : ℕ) : ℝ) * t)) := by
  have h1 : lf b (bfun b m fun _ => 1) t = phi b t := by
    unfold lf phi bfun
    simp only [one_mul]
  rw [← h1, lf_bfun_eq hm hmb hb]
  simp only [one_mul]

theorem lmean_bfun {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℂ) :
    lmean b (bfun b m v) = (m : ℂ)⁻¹ * ∑ c ∈ range m, v c := by
  have hB : 0 < b / m := Nat.div_pos (Nat.le_of_dvd hb hmb) hm
  have key : ∀ c ∈ range m, v c * ee (-((c * (b / m) : ℕ) : ℝ) * 0) = v c := by
    intro c _; rw [mul_zero, ee_zero₁, mul_one]
  rw [← lf_zero, lf_bfun_eq hm hmb hb, phi_zero hB, one_mul, Finset.sum_congr rfl key]

theorem norm_lf_bfun_le {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) {v : ℕ → ℂ}
    (hv : ∀ c, ‖v c‖ ≤ 1) (t : ℝ) : ‖lf b (bfun b m v) t‖ ≤ ‖phi (b / m) t‖ := by
  rw [lf_bfun_eq hm hmb hb, norm_mul]
  refine mul_le_of_le_one_right (norm_nonneg _) (norm_avg_le_one hm fun c _ => ?_)
  rw [norm_mul, norm_ee, mul_one]
  exact hv c

theorem norm_lmean_phi_bfun_le {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) {v : ℕ → ℂ}
    (hv : ∀ c, ‖v c‖ ≤ 1) (t : ℝ) :
    ‖lmean b (bfun b m v) * phi b t‖ ≤ ‖phi (b / m) t‖ := by
  have h1 : ‖lmean b (bfun b m v)‖ ≤ 1 := norm_lmean_le_one hb fun a => hv _
  have h2 : ‖(m : ℂ)⁻¹ * ∑ c ∈ range m, ee (-((c * (b / m) : ℕ) : ℝ) * t)‖ ≤ 1 :=
    norm_avg_le_one hm fun c _ => le_of_eq (norm_ee _)
  rw [phi_eq_blk hm hmb hb, norm_mul, norm_mul]
  calc ‖lmean b (bfun b m v)‖ * (‖phi (b / m) t‖ *
        ‖(m : ℂ)⁻¹ * ∑ c ∈ range m, ee (-((c * (b / m) : ℕ) : ℝ) * t)‖)
      ≤ 1 * (‖phi (b / m) t‖ * 1) :=
        mul_le_mul h1 (mul_le_mul_of_nonneg_left h2 (norm_nonneg _))
          (by positivity) zero_le_one
    _ = ‖phi (b / m) t‖ := by ring

theorem norm_phiB_le_g {b m a : ℕ} {t : ℝ} {z : ℤ} (hm : 0 < m) (hmb : m ∣ b) (hB : 2 * m ≤ b)
    (ha : a < b) (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi (b / m) t‖ ≤ gJ b m a := by
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B hm
  unfold gJ
  rw [hdiv]
  have hB2 : 2 ≤ B := by
    have h : m * 2 ≤ m * B := by rw [mul_comm m 2]; exact hB
    exact Nat.le_of_mul_le_mul_left h hm
  have ha2 : a / m < B := (Nat.div_lt_iff_lt_mul hm).2 (by rw [mul_comm]; exact ha)
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm
  have hBR : (0 : ℝ) < B := by exact_mod_cast (by omega : 0 < B)
  have hA1 : (m : ℝ) * ((a / m : ℕ) : ℝ) ≤ a := by exact_mod_cast Nat.mul_div_le a m
  have hA2 : (a : ℝ) + 1 ≤ m * ((a / m : ℕ) : ℝ) + m := by
    have := Nat.lt_mul_div_succ a hm
    exact_mod_cast (by rw [Nat.mul_succ] at this; omega : a + 1 ≤ m * (a / m) + m)
  have hcast : ((m * B : ℕ) : ℝ) = (m : ℝ) * B := by push_cast; ring
  rw [hcast] at h1 h2
  have key := norm_phi_le_env (b := B) (a := a / m) (t := t) (c := 0) (z := z) hB2 ha2 ?_ ?_
  · simpa using key
  · refine le_trans (le_of_eq ?_) (le_trans (div_le_div_of_nonneg_right hA1 (by positivity)) h1)
    field_simp
  · refine lt_of_lt_of_le h2 (le_trans (div_le_div_of_nonneg_right hA2 (by positivity))
      (le_of_eq ?_))
    field_simp

theorem sum_gJ_le {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hB : 2 * m ≤ b) :
    ∑ a ∈ range b, gJ b m a ≤ ((GJ b m : ℕ) : ℝ) := by
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B hm
  have hB2 : 2 ≤ B := by
    have h : m * 2 ≤ m * B := by rw [mul_comm m 2]; exact hB
    exact Nat.le_of_mul_le_mul_left h hm
  unfold gJ GJ
  rw [hdiv, sum_range_mul_div (env B 0) m B]
  have h := sum_env_le (b := B) hB2 0
  have hB0 : (0 : ℝ) < B := by exact_mod_cast (by omega : 0 < B)
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hl : Real.log B ≤ Real.log ((m * B : ℕ) : ℝ) :=
    Real.log_le_log hB0 (by push_cast; nlinarith)
  have hG := log_le_G (b := m * B) (by nlinarith)
  have hm0 : (0 : ℝ) ≤ m := by linarith
  push_cast
  calc (m : ℝ) * ∑ a ∈ range B, env B 0 a ≤ m * (Real.log B + 4) :=
        mul_le_mul_of_nonneg_left h hm0
    _ ≤ m * ((Nat.log 2 (m * B) : ℝ) + 5) := by
        refine mul_le_mul_of_nonneg_left ?_ hm0
        push_cast at hl hG
        linarith

theorem tau_two_thirds {b : ℕ} (hb : 4 ≤ b) :
    2 / (3 * (b : ℝ)) ≤ 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 := by
  have hb' : (4 : ℝ) ≤ b := by exact_mod_cast hb
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 4 + k := ⟨b - 4, by linarith, by ring⟩
  rw [hk, le_sub_iff_add_le, div_add_div _ _ (by positivity) (by positivity),
    div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [pow_nonneg hk0 2, pow_nonneg hk0 3, pow_nonneg hk0 4]

theorem rho_scalar {B X : ℝ} (hB : 8 ≤ B) (hX : 0 ≤ X) (h : 4 ≤ 9 * X * B ^ 2) :
    2 * B ≤ 7 * (B - 1) ^ 3 * X := by
  have hpoly : 9 * B ^ 3 ≤ 14 * (B - 1) ^ 3 := by
    obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ B = 8 + k := ⟨B - 8, by linarith, by ring⟩
    rw [hk]; nlinarith [pow_nonneg hk0 2, pow_nonneg hk0 3]
  have hB0 : 0 < B := by linarith
  have h3 : 0 ≤ (B - 1) ^ 3 := pow_nonneg (by linarith) 3
  have h1 : 9 * B ^ 3 * 4 ≤ 14 * (B - 1) ^ 3 * (9 * X * B ^ 2) :=
    mul_le_mul hpoly h (by norm_num) (by positivity)
  have h2 : 2 * B * (18 * B ^ 2) ≤ 7 * (B - 1) ^ 3 * X * (18 * B ^ 2) := by nlinarith
  exact le_of_mul_le_mul_right h2 (by positivity)

theorem norm_phiB_le_rho {b m : ℕ} {t : ℝ} (hm : 2 ≤ m) (hmb : m ∣ b) (hB : 8 * m ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi (b / m) t‖ ≤ rhoJ m := by
  obtain ⟨B, rfl⟩ := hmb
  have hm0 : 0 < m := by omega
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B hm0
  rw [hdiv]
  have hB8 : 8 ≤ B := by
    have h : m * 8 ≤ m * B := by rw [mul_comm m 8]; exact hB
    exact Nat.le_of_mul_le_mul_left h hm0
  have hmR : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hBR : (8 : ℝ) ≤ B := by exact_mod_cast hB8
  have hb4 : 4 ≤ m * B := by nlinarith
  have hd := (tau_two_thirds hb4).trans ht
  push_cast at hd
  have hd0 : 0 < distInt t := lt_of_lt_of_le (by positivity) hd
  have hm2 : (4 : ℝ) ≤ (m : ℝ) ^ 2 := by nlinarith
  have hρ : (1 : ℝ) / 2 ≤ rhoJ m := by
    unfold rhoJ
    have : 1 / (7 * (m : ℝ) ^ 2) ≤ 1 / 2 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
    linarith
  rcases le_or_gt (1 / (B : ℝ)) (distInt t) with h | h
  · refine (norm_phi_le_inv (by omega) hd0).trans (le_trans ?_ hρ)
    have h1 : 1 ≤ (B : ℝ) * distInt t := by rwa [div_le_iff₀' (by positivity)] at h
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  · refine (norm_phi_le_near (by omega) h.le).trans ?_
    unfold rhoJ
    have hd2 : (2 / (3 * ((m : ℝ) * B))) ^ 2 ≤ distInt t ^ 2 :=
      pow_le_pow_left₀ (by positivity) hd 2
    have e : (2 / (3 * ((m : ℝ) * B))) ^ 2 = 4 / (9 * ((m : ℝ) ^ 2 * (B : ℝ) ^ 2)) := by
      field_simp; ring
    rw [e, div_le_iff₀ (by positivity)] at hd2
    have hX : 0 ≤ distInt t ^ 2 * (m : ℝ) ^ 2 := by positivity
    have hs := rho_scalar hBR hX (by nlinarith)
    have key : 1 / (7 * (m : ℝ) ^ 2) ≤ ((B : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * B) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    linarith

theorem one_sub_pow_le {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) (n : ℕ) :
    (1 - y) ^ n * (1 + n * y) ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hy : 0 ≤ 1 - y := by linarith
    have hp : 0 ≤ (1 - y) ^ n := pow_nonneg hy n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have step : (1 - y) * (1 + ((n : ℝ) + 1) * y) ≤ 1 + n * y := by nlinarith [mul_nonneg hn (sq_nonneg y), sq_nonneg y]
    calc (1 - y) ^ (n + 1) * (1 + ((n + 1 : ℕ) : ℝ) * y)
        = (1 - y) ^ n * ((1 - y) * (1 + ((n : ℝ) + 1) * y)) := by push_cast; ring
      _ ≤ (1 - y) ^ n * (1 + n * y) := mul_le_mul_of_nonneg_left step hp
      _ ≤ 1 := ih

theorem rhoJ_pow {m : ℕ} (hm : 1 ≤ m) : rhoJ m ^ (7 * m ^ 2) ≤ 1 / 2 := by
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hpos : (0 : ℝ) < 7 * (m : ℝ) ^ 2 := by positivity
  have h := one_sub_pow_le (y := 1 / (7 * (m : ℝ) ^ 2)) (by positivity)
    (by rw [div_le_one hpos]; nlinarith) (7 * m ^ 2)
  have e : (1 : ℝ) + ((7 * m ^ 2 : ℕ) : ℝ) * (1 / (7 * (m : ℝ) ^ 2)) = 2 := by
    push_cast; field_simp; norm_num
  rw [e] at h
  unfold rhoJ
  linarith

theorem loc_blk {b m : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hB : 8 * m ≤ b) (v : ℕ → ℂ)
    (hv : ∀ c, ‖v c‖ ≤ 1) :
    Loc b (bfun b m v) (gJ b m) ((GJ b m : ℕ) : ℝ) (rhoJ m) := by
  have hm0 : 0 < m := by omega
  have hb : 0 < b := by omega
  have hB2 : 2 * m ≤ b := by omega
  refine ⟨fun a => hv _, fun a => env_nonneg _ _ _, fun a => env_le_one _ _ _,
    sum_gJ_le hm0 hmb hB2, ?_, ?_, ?_, ?_⟩
  · have : 1 ≤ GJ b m := Nat.mul_pos hm0 (by omega)
    exact_mod_cast this
  · intro a t z ha h1 h2
    have hg := norm_phiB_le_g hm0 hmb hB2 ha h1 h2
    exact ⟨(norm_lf_bfun_le hm0 hmb hb hv t).trans hg,
      (norm_lmean_phi_bfun_le hm0 hmb hb hv t).trans hg⟩
  · unfold rhoJ
    have hmR : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have : 1 / (7 * (m : ℝ) ^ 2) ≤ 1 := by
      rw [div_le_one (by positivity)]; nlinarith
    linarith
  · intro t ht
    have hr := norm_phiB_le_rho hm hmb hB ht
    exact ⟨(norm_lf_bfun_le hm0 hmb hb hv t).trans hr,
      (norm_lmean_phi_bfun_le hm0 hmb hb hv t).trans hr⟩

end Ladder
