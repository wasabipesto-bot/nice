import DigitSumCore.Phi

/-!
# The one-digit envelope (BLUEPRINT §3.5; PROOF Lemmas 2.2, 3.1, D9)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `γ(m)`: `1` for `m ≤ 1`, `1/(2(m − 1))` otherwise -/
noncomputable def gam (m : ℕ) : ℝ := if m ≤ 1 then 1 else 1 / (2 * ((m : ℝ) - 1))

/-- the one-digit envelope `g_c(a) = γ(min(j, b − j))`, `j = (a − a_c) mod b` -/
noncomputable def env (b : ℕ) (c : ℝ) (a : ℕ) : ℝ :=
  let j := (a + b - ⌊(b : ℝ) * Int.fract c⌋₊ % b) % b
  gam (min j (b - j))

private theorem gam_nonneg (m : ℕ) : 0 ≤ gam m := by
  unfold gam
  split_ifs with h
  · norm_num
  · have : (2 : ℝ) ≤ m := by exact_mod_cast (by omega : 2 ≤ m)
    have : 0 < 2 * ((m : ℝ) - 1) := by linarith
    positivity

private theorem gam_le_one (m : ℕ) : gam m ≤ 1 := by
  unfold gam
  split_ifs with h
  · exact le_refl _
  · have : (2 : ℝ) ≤ m := by exact_mod_cast (by omega : 2 ≤ m)
    rw [div_le_one (by linarith)]; linarith

private theorem gam_two (m : ℕ) : gam (m + 1 + 1) = 1 / (2 * ((m : ℝ) + 1)) := by
  unfold gam
  simp only [show ¬ (m + 1 + 1 ≤ 1) by omega, ↓reduceIte]
  push_cast; ring_nf

theorem env_nonneg (b : ℕ) (c : ℝ) (a : ℕ) : 0 ≤ env b c a := gam_nonneg _

theorem env_le_one (b : ℕ) (c : ℝ) (a : ℕ) : env b c a ≤ 1 := gam_le_one _

/-- Lemma 2.2: `b^i α` lies in the cell of the fractional digit `a_{i+1}(h)` -/
theorem cell {b w i : ℕ} (hb : 2 ≤ b) (hi : i < w) (h : ℕ) :
    ∃ z : ℤ, (digit b (w - 1 - i) h : ℝ) / b ≤ (b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - z ∧
      (b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - z < ((digit b (w - 1 - i) h : ℝ) + 1) / b := by
  obtain ⟨m, rfl⟩ : ∃ m, w = i + 1 + m := ⟨w - i - 1, by omega⟩
  rw [show i + 1 + m - 1 - i = m by omega]
  refine ⟨((h / b ^ (m + 1) : ℕ) : ℤ), ?_⟩
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  have hBm : 0 < b ^ m := pow_pos (by omega) m
  have hdiv : h % b ^ (m + 1) / b ^ m = digit b m h := by
    unfold digit; rw [pow_succ]; exact Nat.mod_mul_right_div_self h (b ^ m) b
  have hdm := Nat.div_add_mod (h % b ^ (m + 1)) (b ^ m)
  have hlt := Nat.mod_lt (h % b ^ (m + 1)) hBm
  have hdecomp := Nat.div_add_mod h (b ^ (m + 1))
  have hreal : (b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ (i + 1 + m)) - (((h / b ^ (m + 1) : ℕ) : ℤ) : ℝ)
      = ((h % b ^ (m + 1) : ℕ) : ℝ) / (b : ℝ) ^ (m + 1) := by
    have e : (h : ℝ) = (b : ℝ) ^ (m + 1) * ((h / b ^ (m + 1) : ℕ) : ℝ)
        + ((h % b ^ (m + 1) : ℕ) : ℝ) := by
      exact_mod_cast hdecomp.symm
    rw [Int.cast_natCast]
    generalize ((h / b ^ (m + 1) : ℕ) : ℝ) = Q at e ⊢
    generalize ((h % b ^ (m + 1) : ℕ) : ℝ) = R at e ⊢
    rw [e]
    have : (b : ℝ) ≠ 0 := hbpos.ne'
    field_simp
    ring
  rw [hreal, ← hdiv]
  generalize h % b ^ (m + 1) / b ^ m = d at hdm ⊢
  generalize h % b ^ (m + 1) % b ^ m = q at hdm hlt
  generalize h % b ^ (m + 1) = R at hdm ⊢
  have hR : (R : ℝ) = (b : ℝ) ^ m * d + q := by exact_mod_cast hdm.symm
  have hq : (q : ℝ) < (b : ℝ) ^ m := by exact_mod_cast hlt
  have hq0 : (0 : ℝ) ≤ q := Nat.cast_nonneg _
  have hpm : (0 : ℝ) < (b : ℝ) ^ m := by positivity
  rw [hR, pow_succ]
  constructor
  · rw [div_le_div_iff₀ hbpos (by positivity)]
    nlinarith [mul_nonneg hq0 hbpos.le]
  · rw [div_lt_div_iff₀ (by positivity) hbpos]
    nlinarith [mul_lt_mul_of_pos_right hq hbpos]

/-- if `x − n₀ ∈ (lo, hi)` with `δ ≤ lo` and `hi ≤ 1 − δ`, then `δ ≤ ‖x‖` -/
private theorem distInt_ge_of_mem {x lo hi δ : ℝ} (n0 : ℤ) (h1 : lo < x - n0) (h2 : x - n0 < hi)
    (hlo : δ ≤ lo) (hhi : hi ≤ 1 - δ) : δ ≤ distInt x := by
  unfold distInt
  obtain ⟨n, hn⟩ : ∃ n : ℤ, round x = n0 + n := ⟨round x - n0, by ring⟩
  rw [hn]; push_cast
  rcases le_or_gt n 0 with h | h
  · have : (n : ℝ) ≤ 0 := by exact_mod_cast h
    exact le_trans (by linarith) (le_abs_self _)
  · have : (1 : ℝ) ≤ n := by exact_mod_cast h
    exact le_trans (by linarith) (neg_le_abs _)

/-- Lemma 3.1 (a) -/
theorem norm_phi_le_env {b a : ℕ} {t c : ℝ} {z : ℤ} (hb : 2 ≤ b) (ha : a < b)
    (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi b (t - c)‖ ≤ env b c a := by
  have hb2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  have hf0 : 0 ≤ Int.fract c := Int.fract_nonneg c
  have hf1 : Int.fract c < 1 := Int.fract_lt_one c
  obtain ⟨k, hk⟩ : ∃ k, ⌊(b : ℝ) * Int.fract c⌋₊ = k := ⟨_, rfl⟩
  have hk1 : (k : ℝ) ≤ b * Int.fract c := hk ▸ Nat.floor_le (by positivity)
  have hk2 : (b : ℝ) * Int.fract c < k + 1 := hk ▸ Nat.lt_floor_add_one _
  have hkb : k < b := by
    have : (k : ℝ) < b := by nlinarith
    exact_mod_cast this
  have henv : env b c a = gam (min ((a + b - k) % b) (b - (a + b - k) % b)) := by
    simp only [env, hk, Nat.mod_eq_of_lt hkb]
  obtain ⟨j, hj⟩ : ∃ j, (a + b - k) % b = j := ⟨_, rfl⟩
  have hjb : j < b := hj ▸ Nat.mod_lt _ (by omega)
  rw [hj] at henv
  have hy1 : (a : ℝ) ≤ (t - z) * b := by rwa [div_le_iff₀ hbpos] at h1
  have hy2 : (t - z) * b < a + 1 := by rwa [lt_div_iff₀ hbpos] at h2
  have hfl := Int.floor_add_fract c
  -- `t − c − n₀ ∈ ((j − 1)/b, (j + 1)/b)`
  obtain ⟨n0, hn1, hn2⟩ : ∃ n0 : ℤ, ((j : ℝ) - 1) / b < t - c - n0 ∧
      t - c - n0 < ((j : ℝ) + 1) / b := by
    rcases le_or_gt k a with hka | hka
    · have hjv : j = a - k := by
        rw [← hj, show a + b - k = (a - k) + b by omega, Nat.add_mod_right,
          Nat.mod_eq_of_lt (by omega)]
      have hjr : (j : ℝ) = a - k := by rw [hjv, Nat.cast_sub hka]
      have key : (t - c - ((z - ⌊c⌋ : ℤ) : ℝ)) * b = (t - z) * b - b * Int.fract c := by
        push_cast; linear_combination (b : ℝ) * hfl
      refine ⟨z - ⌊c⌋, ?_, ?_⟩
      · rw [div_lt_iff₀ hbpos, key, hjr]; linarith
      · rw [lt_div_iff₀ hbpos, key, hjr]; linarith
    · have hjv : j = a + b - k := by
        rw [← hj, Nat.mod_eq_of_lt (by omega)]
      have hjr : (j : ℝ) = a + b - k := by
        rw [hjv, Nat.cast_sub (by omega), Nat.cast_add]
      have key : (t - c - ((z - ⌊c⌋ - 1 : ℤ) : ℝ)) * b = (t - z) * b - b * Int.fract c + b := by
        push_cast; linear_combination (b : ℝ) * hfl
      refine ⟨z - ⌊c⌋ - 1, ?_, ?_⟩
      · rw [div_lt_iff₀ hbpos, key, hjr]; linarith
      · rw [lt_div_iff₀ hbpos, key, hjr]; linarith
  obtain ⟨M, hM⟩ : ∃ M, min j (b - j) = M := ⟨_, rfl⟩
  rw [hM] at henv
  rw [henv]
  by_cases hm : M ≤ 1
  · simp only [gam, hm, ↓reduceIte]
    exact norm_phi_le_one (by omega) _
  · simp only [gam, hm, ↓reduceIte]
    have hMj : M ≤ j := hM ▸ min_le_left _ _
    have hMbj : M ≤ b - j := hM ▸ min_le_right _ _
    have hMj' : (M : ℝ) ≤ j := by exact_mod_cast hMj
    have hMbj' : (M : ℝ) + j ≤ b := by exact_mod_cast (by omega : M + j ≤ b)
    have hM2 : (2 : ℝ) ≤ M := by exact_mod_cast (by omega : 2 ≤ M)
    have hlo : ((M : ℝ) - 1) / b ≤ ((j : ℝ) - 1) / b := by gcongr
    have hhi : ((j : ℝ) + 1) / b ≤ 1 - ((M : ℝ) - 1) / b := by
      rw [le_sub_iff_add_le, ← add_div, div_le_one hbpos]; linarith
    have hd := distInt_ge_of_mem n0 hn1 hn2 hlo hhi
    have hd' : (M : ℝ) - 1 ≤ b * distInt (t - c) := by rwa [div_le_iff₀' hbpos] at hd
    have hdpos : 0 < distInt (t - c) := lt_of_lt_of_le (div_pos (by linarith) hbpos) hd
    refine (norm_phi_le_inv (by omega) hdpos).trans ?_
    exact one_div_le_one_div_of_le (by linarith) (by linarith)

/-- `Σ_{j<m} γ(j + 2) = H_m / 2` -/
private theorem sum_gam_two (m : ℕ) : ∑ j ∈ range m, gam (j + 1 + 1) = (harmonic m : ℝ) / 2 := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, ih, harmonic_succ, gam_two]
    push_cast
    have : (0 : ℝ) < m + 1 := by positivity
    field_simp

/-- Lemma 3.1 (b), weak form (D9) -/
theorem sum_env_le {b : ℕ} (hb : 2 ≤ b) (c : ℝ) :
    ∑ a ∈ range b, env b c a ≤ Real.log b + 4 := by
  obtain ⟨k, hk⟩ : ∃ k, ⌊(b : ℝ) * Int.fract c⌋₊ % b = k := ⟨_, rfl⟩
  have hkb : k < b := hk ▸ Nat.mod_lt _ (by omega)
  have henv : ∀ a, env b c a = gam (min ((a + b - k) % b) (b - (a + b - k) % b)) := by
    intro a; simp only [env, hk]
  simp_rw [henv]
  -- `a ↦ (a − k) mod b` permutes `range b`
  have hinj : Set.InjOn (fun a => (a + b - k) % b) (range b) := by
    intro x hx y hy hxy
    simp only [coe_range, Set.mem_Iio] at hx hy
    have h1 : (x + (b - k)) % b = (y + (b - k)) % b := by
      rw [← Nat.add_sub_assoc hkb.le, ← Nat.add_sub_assoc hkb.le]; exact hxy
    have := Nat.ModEq.add_right_cancel' (b - k) h1
    rwa [Nat.ModEq, Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] at this
  have himg : (range b).image (fun a => (a + b - k) % b) = range b := by
    apply Finset.eq_of_subset_of_card_le
    · intro j hj
      simp only [mem_image, mem_range] at hj ⊢
      obtain ⟨a, _, rfl⟩ := hj
      exact Nat.mod_lt _ (by omega)
    · rw [card_image_of_injOn hinj]
  have hre : ∑ a ∈ range b, gam (min ((a + b - k) % b) (b - (a + b - k) % b))
      = ∑ j ∈ range b, gam (min j (b - j)) := by
    conv_rhs => rw [← himg]
    exact (Finset.sum_image (f := fun j => gam (min j (b - j))) hinj).symm
  rw [hre]
  -- `γ(min(j, b − j)) ≤ γ(j) + γ(b − j)`: no parity cases
  have hpt : ∀ j, gam (min j (b - j)) ≤ gam j + gam (b - j) := fun j => by
    rcases min_choice j (b - j) with h | h <;> rw [h] <;>
      linarith [gam_nonneg j, gam_nonneg (b - j)]
  refine (Finset.sum_le_sum fun j _ => hpt j).trans ?_
  rw [Finset.sum_add_distrib]
  have hrefl : ∑ j ∈ range b, gam (b - j) = ∑ j ∈ range b, gam (j + 1) := by
    rw [← Finset.sum_range_reflect (fun j => gam (j + 1)) b]
    refine Finset.sum_congr rfl fun j hj => ?_
    simp only [mem_range] at hj
    congr 1; omega
  rw [hrefl]
  obtain ⟨n, rfl⟩ : ∃ n, b = n + 2 := ⟨b - 2, by omega⟩
  have hA : ∑ j ∈ range (n + 2), gam j = (harmonic n : ℝ) / 2 + 2 := by
    rw [Finset.sum_range_succ', Finset.sum_range_succ', sum_gam_two]
    simp only [gam, zero_add, le_refl, zero_le_one, ↓reduceIte]
    ring
  have hB : ∑ j ∈ range (n + 2), gam (j + 1) = (harmonic (n + 1) : ℝ) / 2 + 1 := by
    rw [Finset.sum_range_succ', sum_gam_two]
    simp only [gam, zero_add, le_refl, ↓reduceIte]
  rw [hA, hB]
  have h1 : (harmonic n : ℝ) ≤ harmonic (n + 1) := by
    rw [harmonic_succ]; push_cast
    have : (0 : ℝ) ≤ ((n : ℝ) + 1)⁻¹ := by positivity
    linarith
  have h2 := harmonic_le_one_add_log (n + 1)
  have h3 : Real.log ((n + 1 : ℕ) : ℝ) ≤ Real.log ((n + 2 : ℕ) : ℝ) :=
    Real.log_le_log (by positivity) (by push_cast; linarith)
  linarith

end DigitSum
