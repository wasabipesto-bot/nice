import KNice5.Arcs

/-!
# KNice5.TheoremR: the conditional reduction of `conj5` to a minor-arc bound
(BLUEPRINT-V §1.3, §5.12; PROOF §0.4, §8)

**This is a reduction, not a proof of conjecture 5**: `MinorArcBound` is the open estimate (MIN).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- **(MIN) on a grid**: for some modulus `m` with `(b − 1) | m` and `m > 2kb`, the grid average of
`|χ|` over the minor set is below `(b − 1)·|A|·(kb)^(−(b−1))/4` -/
def MinorArcBound (b k : ℕ) : Prop :=
  ∃ m : ℕ, (b - 1) ∣ m ∧ 2 * (k * b) < m ∧
    1 / (m : ℝ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), ‖chiA b k m a‖
      < ((b : ℝ) - 1) * (Ak b k).card / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1))

/-- `A` is not empty for a feasible `k ≥ 1` (Theorem F's class contains every residue) -/
theorem Ak_nonempty {b k : ℕ} (hb : 64 ≤ b) (hk : 1 ≤ k) (hF : Niceness.KFeasible b k) :
    (Ak b k).Nonempty := by
  obtain ⟨n, hlen, hmod⟩ := hF
  exact ⟨n, mem_filter.2 ⟨mem_range.2 (n_lt_of_len (by omega) hlen), hlen, hmod⟩⟩

/-- **Theorem R**: under the minor-arc bound, a `k`-nice number exists -/
theorem reductionR {b k : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) (hmin : MinorArcBound b k) : ∃ n, Niceness.KNice b k n := by
  obtain ⟨m, hdiv, hm, hlt⟩ := hmin
  obtain ⟨-, -, -, -, hb2⟩ := sizeV hG (by omega)
  have hb18 : 18 ≤ b := le_trans (by norm_num : 18 ≤ 2 ^ 5)
    ((Nat.pow_le_pow_right (by norm_num) (by norm_num : 5 ≤ 5364)).trans hb2)
  have hkb : 0 < k * b := Nat.mul_pos (lt_of_lt_of_le (Nat.one_le_pow _ _ (by omega)) hk)
    (by omega)
  have hinv := inversionR (k := k) (by omega) (by omega : k * b < m)
  have hdec := grid_decomp (k := k) hb18 hdiv (by omega)
  have hmaj := major0_lower hG hk hF hdiv hm
  by_contra hno
  push_neg at hno
  have h0 : (Ak b k).filter (fun n => Niceness.KNice b k n) = ∅ :=
    Finset.filter_eq_empty_iff.2 fun n _ => hno n
  rw [h0, Finset.card_empty, Nat.cast_zero, hdec, mul_add] at hinv
  -- the real part of `0 = (b−1)·major + minor`
  have hre := congrArg Complex.re hinv
  set X := 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a with hX
  set Y := 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), FR b k m a with hY
  have e1 : 1 / (m : ℂ) ^ (b - 1) * (((b : ℂ) - 1) *
      ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a) = ((b : ℂ) - 1) * X := by
    rw [hX]; ring
  rw [e1] at hre
  have hb1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
  rw [Complex.zero_re, Complex.add_re, hb1, Complex.re_ofReal_mul] at hre
  have hYle : -Y.re ≤ 1 / (m : ℝ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), ‖chiA b k m a‖ := by
    have hmpos : (0 : ℝ) < (m : ℝ) ^ (b - 1) := pow_pos (by exact_mod_cast (by omega : 0 < m)) _
    calc -Y.re ≤ ‖Y‖ := by
          have := Complex.abs_re_le_norm Y
          have := neg_abs_le Y.re
          linarith [abs_nonneg Y.re, neg_le_abs Y.re]
      _ ≤ 1 / (m : ℝ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), ‖FR b k m a‖ := by
          rw [hY, norm_mul]
          have e : ‖1 / (m : ℂ) ^ (b - 1)‖ = 1 / (m : ℝ) ^ (b - 1) := by
            rw [norm_div, norm_one, norm_pow, Complex.norm_natCast]
          rw [e]
          exact mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)
      _ = 1 / (m : ℝ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), ‖chiA b k m a‖ := by
          congr 1
          refine Finset.sum_congr rfl fun a _ => ?_
          rw [FR, norm_mul, norm_ee, one_mul]
  have hbR : (17 : ℝ) ≤ (b : ℝ) - 1 := by
    have : (18 : ℝ) ≤ b := by exact_mod_cast hb18
    linarith
  have hpos : 0 ≤ ((Ak b k).card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) := by positivity
  have key : ((b : ℝ) - 1) * (((Ak b k).card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)))
      ≤ ((b : ℝ) - 1) * X.re := mul_le_mul_of_nonneg_left hmaj (by linarith)
  have e2 : ((b : ℝ) - 1) * (((Ak b k).card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)))
      = ((b : ℝ) - 1) * (Ak b k).card / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) := by ring
  rw [e2] at key
  linarith

set_option maxRecDepth 20000 in
/-- every base `b ≥ 2^18900` satisfies the hypothesis of Theorem R (through `crude_threshold`) -/
theorem hypR_of_large {b : ℕ} (hb : 2 ^ 18900 ≤ b) : (Nat.log 2 b + 17) ^ 447 ≤ b := by
  have hcl : Nat.clog 2 450 ≤ 9 := (Nat.clog_le_iff_le_pow (by norm_num)).2 (by norm_num)
  have he : 2 * 450 * (2 * Nat.clog 2 450 + 3) ≤ 18900 := by omega
  have hb' : 2 ^ (2 * 450 * (2 * Nat.clog 2 450 + 3)) ≤ b :=
    le_trans (Nat.pow_le_pow_right (by norm_num) he) hb
  have hc := crude_threshold (g := 450) (by norm_num) hb'
  have hL : 18900 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have hcN : (Nat.log 2 b + 5) ^ 900 ≤ b := by
    have : (((Nat.log 2 b + 5) ^ 900 : ℕ) : ℝ) ≤ b := by push_cast; simpa using hc
    exact_mod_cast this
  have h2 : 2 ≤ Nat.log 2 b + 5 := by omega
  calc (Nat.log 2 b + 17) ^ 447 ≤ (2 * (Nat.log 2 b + 5)) ^ 447 := Nat.pow_le_pow_left (by omega) _
    _ = 2 ^ 447 * (Nat.log 2 b + 5) ^ 447 := by rw [mul_pow]
    _ ≤ (Nat.log 2 b + 5) ^ 447 * (Nat.log 2 b + 5) ^ 447 :=
        Nat.mul_le_mul_right _ (Nat.pow_le_pow_left h2 _)
    _ = (Nat.log 2 b + 5) ^ 894 := by rw [← pow_add]
    _ ≤ (Nat.log 2 b + 5) ^ 900 := Nat.pow_le_pow_right (by omega) (by norm_num)
    _ ≤ b := hcN

/-- **the reduction**: `conj5` follows from the minor-arc bound for all large `b` and all large
feasible `k` -/
theorem conj5_of_minor
    (h : ∃ b₀ : ℕ, ∀ b, b₀ ≤ b → ∃ K : ℕ, ∀ k, K ≤ k → Niceness.KFeasible b k → MinorArcBound b k) :
    Niceness.conj5 := by
  obtain ⟨b₀, hb₀⟩ := h
  refine ⟨max b₀ (2 ^ 18900), fun b hb => ?_⟩
  obtain ⟨K, hK⟩ := hb₀ b (le_trans (le_max_left _ _) hb)
  refine ⟨max K (b ^ 4), fun k hk hF => ?_⟩
  exact reductionR (hypR_of_large (le_trans (le_max_right _ _) hb)) (le_trans (le_max_right _ _) hk)
    hF (hK k (le_trans (le_max_left _ _) hk) hF)

end KNice5
