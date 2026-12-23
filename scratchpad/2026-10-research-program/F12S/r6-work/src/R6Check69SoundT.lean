import R6Check69SoundC
import R6Split

/-!
# Round 6: the tail conjunct of N5 (`R6Check69SoundT`), builder B

`tail_core`: for an encoded row `r` with its two coefficient tables, ANY `Z₀ > 0` whose root certificates
`A1 ≥ D·Z₀^(−1/4)`, `V3 ≥ D·(32³/(4Z₀²))^(1/6)` hold, and the checker's `qle (tailU tx ty r) (tailUb, D)`:
`∀ Z R, Z₀ ≤ Z → IsCoprime R Z → outEx (decP r) Z₀ I₀ Z R ≤ tailUb/D`. Z₀ enters only through `0 < Z₀` and the two
certificates (so the scale M does not matter: round 7 uses it with `Z0M Mc r`). `tail_sound` (builder D's goals
section) is the corollary with `Z₀ = (decode pp r).Z₀`.
Ingredients: F2 `out_le` (`R6Split`), T2 `coef_abs_le`, `int_tail`, `tele_sum` (`R6Trap`), the table facts
`TailTab` (builder D's extension of `TabFacts`, stated as he wrote it; a hypothesis here), `sqOK`.
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false

namespace F12S.R6.C69

open Real Finset F12S F12S.R6 F12S.R6.Enc

/-- the table facts the tail needs (builder D's new fields of `TabFacts`, goals section of `NOTES-D.md`;
list access with `!` so that no index proof is needed) -/
structure TailTab (sq : List ℕ) (t : Tab69) : Prop where
  len : t.xs.length = 4096
  col : ∀ i (hi : i < t.xs.length),
    |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((1 + i : ℕ) : ℤ)| ≤ (t.xs[i] : ℝ) / (D : ℕ)
  sxq : t.sxq = (List.zipWith (· * ·) t.xs sq).sum
  sx33 : t.sx33 = (t.xs.drop 32).sum
  sx : t.sx = t.xs.sum
  bmlen : t.bm.length = 127
  bmslen : t.bms.length = 127
  bm : ∀ b j, b < 127 → j < 32 → t.xs[32 + 32 * b + j]! ≤ t.bm[b]!
  bms : ∀ b j, b < 127 → j < 32 → t.xs[32 + 32 * b + j]! * sq[32 + 32 * b + j]! ≤ t.bms[b]!
  sbm : t.sbm = t.bm.sum
  sbms : t.sbms = t.bms.sum

/-! ## Elementary steps -/

theorem tl_Dpos : (0 : ℝ) < ((D : ℕ) : ℝ) := D_pos

theorem tl_step2 {x y : ℝ} (hx : 0 < x) (hxy : x < y) : 1 / y ^ 2 ≤ 1 / (y - x) * (1 / x - 1 / y) := by
  have hy : 0 < y := by linarith
  have e : 1 / (y - x) * (1 / x - 1 / y) = 1 / (x * y) := by
    field_simp [(by linarith : y - x ≠ 0)]; try ring
  rw [e]
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith

theorem tl_step32 {x y : ℝ} (hx : 0 < x) (hxy : x < y) :
    1 / (y * Real.sqrt y) ≤ 2 / (y - x) * (1 / Real.sqrt x - 1 / Real.sqrt y) := by
  have hy : 0 < y := by linarith
  set a := Real.sqrt x with ha
  set b := Real.sqrt y with hb
  have ha0 : 0 < a := Real.sqrt_pos.mpr hx
  have hb0 : 0 < b := Real.sqrt_pos.mpr hy
  have ha2 : a ^ 2 = x := Real.sq_sqrt hx.le
  have hb2 : b ^ 2 = y := Real.sq_sqrt hy.le
  have hab : a < b := Real.sqrt_lt_sqrt hx.le hxy
  have e1 : y - x = (b - a) * (b + a) := by rw [← ha2, ← hb2]; ring
  have e2 : 2 / (y - x) * (1 / a - 1 / b) = 2 / (a * b * (a + b)) := by
    rw [e1]; field_simp [(by linarith : b - a ≠ 0)]; try ring
  rw [e2, ← hb2]
  have : 2 / (a * b * (a + b)) ≥ 2 / (b * b * (2 * b)) := by
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    have h1 : a * b ≤ b * b := by nlinarith
    have h2 : a + b ≤ 2 * b := by linarith
    calc a * b * (a + b) ≤ b * b * (a + b) := by nlinarith
      _ ≤ b * b * (2 * b) := by nlinarith
  calc 1 / (b ^ 2 * b) = 2 / (b * b * (2 * b)) := by field_simp; try ring
    _ ≤ _ := this

/-- the envelope of the coefficients -/
theorem tl_env {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) :
    |coef w h n| ≤ 1 / (π ^ 2 * h) * (1 / ((n.natAbs : ℕ) : ℝ) ^ 2) := by
  have := coef_abs_le (w := w) hh hn
  have e : ((n.natAbs : ℕ) : ℝ) ^ 2 = (n : ℝ) ^ 2 := by rw [Nat.cast_natAbs, Int.cast_abs, sq_abs]
  rw [e]; calc _ ≤ _ := this
    _ = _ := by field_simp

theorem tl_coef_natAbs (w h : ℝ) (n : ℤ) : |coef w h n| = |coef w h ((n.natAbs : ℕ) : ℤ)| := by
  rcases Int.natAbs_eq n with h1 | h1
  · rw [← h1]
  · conv_lhs => rw [h1]
    rw [coef_neg]

/-! ## The five bounds for one table (w = wn/wd, h = hn/hd) -/

section Bounds

variable {sq : List ℕ} {t : Tab69}

/-- `Σ_{j=1}^{4096} |coef j| ≤ sx/D` -/
theorem tl_sum1 (f : TailTab sq t) :
    ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤ (t.sx : ℝ) / (D : ℕ) := by
  have := sum_le_list (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|) _ tl_Dpos t.xs 1
    (fun i hi => by have := f.col i hi; simpa [add_comm] using this)
  rw [f.len] at this
  rw [f.sx, show Icc (1 : ℕ) 4096 = Ico 1 (1 + 4096) from rfl]
  exact this

/-- `Σ_{j=1}^{4096} √j |coef j| ≤ sxq/D²` -/
theorem tl_sumq (f : TailTab sq t) (hsq : sqOK sq = true) :
    ∑ j ∈ Icc (1 : ℕ) 4096, Real.sqrt (j : ℝ) * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤
      (t.sxq : ℝ) / ((D : ℕ) * (D : ℕ)) := by
  unfold sqOK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hl, hs⟩ := hsq
  rw [lenN_eq] at hl
  have hlen : (List.zipWith (· * ·) t.xs sq).length = 4096 := by simp [f.len, hl]
  have := sum_le_list (fun j => Real.sqrt (j : ℝ) * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|)
    (((D : ℕ) : ℝ) * (D : ℕ)) (by have := tl_Dpos; positivity) (List.zipWith (· * ·) t.xs sq) 1 (fun i hi => by
      have hi' : i < 4096 := by rw [hlen] at hi; exact hi
      have hx := f.col i (by rw [f.len]; exact hi')
      have hs' := sqOKAux_sound sq 1 hs i (by rw [hl]; exact hi')
      have hix : i < t.xs.length := by rw [f.len]; exact hi'
      have hiq : i < sq.length := by rw [hl]; exact hi'
      rw [List.getElem_zipWith]
      rw [show ((t.xs[i] * sq[i] : ℕ) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) =
        ((sq[i] : ℝ) / (D : ℕ)) * ((t.xs[i] : ℝ) / (D : ℕ)) by push_cast; field_simp]
      exact mul_le_mul hs' hx (abs_nonneg _) (by positivity))
  rw [hlen] at this
  rw [f.sxq, show Icc (1 : ℕ) 4096 = Ico 1 (1 + 4096) from rfl]
  exact this

/-- `Σ_{j=33}^{4096} |coef j| ≤ sx33/D` -/
theorem tl_sum33 (f : TailTab sq t) :
    ∑ j ∈ Ico (33 : ℕ) (33 + 4064), |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤
      (t.sx33 : ℝ) / (D : ℕ) := by
  have hlen : (t.xs.drop 32).length = 4064 := by simp [f.len]
  have := sum_le_list (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|) _ tl_Dpos
    (t.xs.drop 32) 33 (fun i hi => by
      have hi' : i < 4064 := by rw [hlen] at hi; exact hi
      have hx := f.col (32 + i) (by rw [f.len]; omega)
      rw [List.getElem_drop]
      simpa [show 1 + (32 + i) = 33 + i by ring] using hx)
  rw [hlen] at this
  rw [f.sx33]; exact this

end Bounds

/-! ## Generic tail bounds for an even non-negative sequence under the envelope `K/n²` -/

section Generic

variable {c : ℤ → ℝ} {K : ℝ}

theorem tl_tele2 (hK : 0 ≤ K) (N : ℕ) (hN : 1 ≤ N) (s : Finset ℕ) :
    ∑ k ∈ s, (if N < k then K / (k : ℝ) ^ 2 else 0) ≤ K / (N : ℝ) := by
  have := tele_sum (F := fun k => K / (k : ℝ) ^ 2) (G := fun k => K / (k : ℝ)) N
    (fun k hk => by positivity)
    (fun k hk => by
      have hk1 : (1 : ℝ) ≤ ((k - 1 : ℕ) : ℝ) := by
        have : 1 ≤ k - 1 := by omega
        exact_mod_cast this
      have hc : ((k - 1 : ℕ) : ℝ) = (k : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
      have st := tl_step2 (x := (k : ℝ) - 1) (y := k) (by linarith) (by linarith)
      show K / (k : ℝ) ^ 2 + K / (k : ℝ) ≤ K / ((k - 1 : ℕ) : ℝ)
      rw [hc]
      have e : 1 / ((k : ℝ) - ((k : ℝ) - 1)) = 1 := by ring_nf
      rw [e, one_mul] at st
      have := mul_le_mul_of_nonneg_left st hK
      have hk0 : (0 : ℝ) < (k : ℝ) - 1 := by linarith
      have e2 : K * (1 / (k : ℝ) ^ 2) = K / (k : ℝ) ^ 2 := by ring
      have e3 : K * (1 / ((k : ℝ) - 1) - 1 / (k : ℝ)) = K / ((k : ℝ) - 1) - K / (k : ℝ) := by ring
      linarith)
    (fun k => by positivity) s
  simpa using this

theorem tl_tele32 (hK : 0 ≤ K) (N : ℕ) (hN : 1 ≤ N) (s : Finset ℕ) :
    ∑ k ∈ s, (if N < k then K / ((k : ℝ) * Real.sqrt k) else 0) ≤ 2 * K / Real.sqrt (N : ℝ) := by
  have := tele_sum (F := fun k => K / ((k : ℝ) * Real.sqrt k)) (G := fun k => 2 * K / Real.sqrt (k : ℝ)) N
    (fun k hk => by positivity)
    (fun k hk => by
      have hk1 : (1 : ℝ) ≤ ((k - 1 : ℕ) : ℝ) := by
        have : 1 ≤ k - 1 := by omega
        exact_mod_cast this
      have hc : ((k - 1 : ℕ) : ℝ) = (k : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
      have st := tl_step32 (x := (k : ℝ) - 1) (y := k) (by linarith) (by linarith)
      show K / ((k : ℝ) * Real.sqrt k) + 2 * K / Real.sqrt (k : ℝ) ≤ 2 * K / Real.sqrt ((k - 1 : ℕ) : ℝ)
      rw [hc]
      have e : 2 / ((k : ℝ) - ((k : ℝ) - 1)) = 2 := by ring_nf
      rw [e] at st
      have := mul_le_mul_of_nonneg_left st hK
      have e2 : K * (1 / ((k : ℝ) * Real.sqrt k)) = K / ((k : ℝ) * Real.sqrt k) := by ring
      have e3 : K * (2 * (1 / Real.sqrt ((k : ℝ) - 1) - 1 / Real.sqrt k)) =
          2 * K / Real.sqrt ((k : ℝ) - 1) - 2 * K / Real.sqrt k := by ring
      linarith)
    (fun k => by positivity) s
  simpa using this

/-- (i): the mass over ℤ -/
theorem tl_mass (hK : 0 ≤ K) (hc0 : ∀ n, 0 ≤ c n) (hev : ∀ n, c n = c (n.natAbs : ℤ))
    (henv : ∀ n : ℤ, n ≠ 0 → c n ≤ K / ((n.natAbs : ℕ) : ℝ) ^ 2) {S1 : ℝ}
    (hS : ∑ j ∈ Icc (1 : ℕ) 4096, c (j : ℤ) ≤ S1) :
    ∑' n : ℤ, (if n = 0 then 0 else c n) ≤ 2 * S1 + 2 * (K / 4096) := by
  set φ : ℕ → ℝ := fun k => (if 1 ≤ k ∧ k ≤ 4096 then c (k : ℤ) else 0) + (if 4096 < k then K / (k : ℝ) ^ 2 else 0)
  have hφ : ∀ k, 0 ≤ φ k := fun k => by
    simp only [φ]; split_ifs <;> first | positivity | (have := hc0 (k : ℤ); linarith) | linarith [hc0 (k : ℤ)]
  have hS0 : 0 ≤ S1 := le_trans (Finset.sum_nonneg (fun j _ => hc0 _)) hS
  have := int_tail (φ := φ) hφ (C := S1 + K / 4096) (by positivity) (fun T => by
      simp only [φ, Finset.sum_add_distrib]
      have h1 : ∑ k ∈ T, (if 1 ≤ k ∧ k ≤ 4096 then c (k : ℤ) else 0) ≤ S1 := by
        rw [← Finset.sum_filter]
        refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun k _ _ => hc0 _)) hS
        intro k hk; rw [Finset.mem_filter] at hk; rw [Finset.mem_Icc]; exact hk.2
      have h2 := tl_tele2 hK 4096 (by norm_num) T
      push_cast at h2
      linarith)
    (fun n => if n = 0 then 0 else c n) (fun n => by
      simp only [φ]
      by_cases h0 : n = 0
      · subst h0; simp
      · rw [if_neg h0]
        have hn1 : 1 ≤ n.natAbs := Int.natAbs_pos.mpr h0
        by_cases hb : n.natAbs ≤ 4096
        · rw [if_pos ⟨hn1, hb⟩, if_neg (by omega), add_zero, hev n]
        · rw [if_neg (by omega), if_pos (by omega), zero_add]
          exact henv n h0)
  linarith

/-- (ii): the √-weighted mass over ℤ -/
theorem tl_mom (hK : 0 ≤ K) (hc0 : ∀ n, 0 ≤ c n) (hev : ∀ n, c n = c (n.natAbs : ℤ))
    (henv : ∀ n : ℤ, n ≠ 0 → c n ≤ K / ((n.natAbs : ℕ) : ℝ) ^ 2) {S2 : ℝ}
    (hS : ∑ j ∈ Icc (1 : ℕ) 4096, Real.sqrt (j : ℝ) * c (j : ℤ) ≤ S2) :
    ∑' n : ℤ, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * c n) ≤ 2 * S2 + 4 * K / 64 := by
  set φ : ℕ → ℝ := fun k => (if 1 ≤ k ∧ k ≤ 4096 then Real.sqrt (k : ℝ) * c (k : ℤ) else 0) +
    (if 4096 < k then K / ((k : ℝ) * Real.sqrt k) else 0)
  have hφ : ∀ k, 0 ≤ φ k := fun k => by
    simp only [φ]
    have := hc0 (k : ℤ)
    split_ifs <;> positivity
  have hS0 : 0 ≤ S2 := le_trans (Finset.sum_nonneg (fun j _ => by have := hc0 (j : ℤ); positivity)) hS
  have := int_tail (φ := φ) hφ (C := S2 + 2 * K / 64) (by positivity) (fun T => by
      simp only [φ, Finset.sum_add_distrib]
      have h1 : ∑ k ∈ T, (if 1 ≤ k ∧ k ≤ 4096 then Real.sqrt (k : ℝ) * c (k : ℤ) else 0) ≤ S2 := by
        rw [← Finset.sum_filter]
        refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun k _ _ => by
          have := hc0 (k : ℤ); positivity)) hS
        intro k hk; rw [Finset.mem_filter] at hk; rw [Finset.mem_Icc]; exact hk.2
      have h2 := tl_tele32 hK 4096 (by norm_num) T
      have e : Real.sqrt ((4096 : ℕ) : ℝ) = 64 := by
        rw [show ((4096 : ℕ) : ℝ) = 64 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      rw [e] at h2
      linarith)
    (fun n => if n = 0 then 0 else Real.sqrt |(n : ℝ)| * c n) (fun n => by
      simp only [φ]
      by_cases h0 : n = 0
      · subst h0; simp
      · rw [if_neg h0]
        have hn1 : 1 ≤ n.natAbs := Int.natAbs_pos.mpr h0
        have habs : |(n : ℝ)| = ((n.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
        rw [habs]
        by_cases hb : n.natAbs ≤ 4096
        · rw [if_pos ⟨hn1, hb⟩, if_neg (by omega), add_zero, hev n]
        · rw [if_neg (by omega), if_pos (by omega), zero_add]
          have hk : (0 : ℝ) < ((n.natAbs : ℕ) : ℝ) := by exact_mod_cast hn1
          have hs : 0 < Real.sqrt ((n.natAbs : ℕ) : ℝ) := Real.sqrt_pos.mpr hk
          have hss : Real.sqrt ((n.natAbs : ℕ) : ℝ) * Real.sqrt ((n.natAbs : ℕ) : ℝ) = ((n.natAbs : ℕ) : ℝ) :=
            Real.mul_self_sqrt hk.le
          calc Real.sqrt ((n.natAbs : ℕ) : ℝ) * c n
              ≤ Real.sqrt ((n.natAbs : ℕ) : ℝ) * (K / ((n.natAbs : ℕ) : ℝ) ^ 2) :=
                mul_le_mul_of_nonneg_left (henv n h0) hs.le
            _ = K / (((n.natAbs : ℕ) : ℝ) * Real.sqrt ((n.natAbs : ℕ) : ℝ)) := by
                have hk2 : ((n.natAbs : ℕ) : ℝ) ^ 2 = ((n.natAbs : ℕ) : ℝ) * Real.sqrt ((n.natAbs : ℕ) : ℝ) *
                    Real.sqrt ((n.natAbs : ℕ) : ℝ) := by rw [mul_assoc, hss]; ring
                rw [hk2]; field_simp)
  linarith

/-- (iii): the one-sided mass beyond 32 -/
theorem tl_up (hK : 0 ≤ K) (hc0 : ∀ n, 0 ≤ c n)
    (henv : ∀ n : ℤ, n ≠ 0 → c n ≤ K / ((n.natAbs : ℕ) : ℝ) ^ 2) {S3 : ℝ}
    (hS : ∑ j ∈ Ico (33 : ℕ) (33 + 4064), c (j : ℤ) ≤ S3) :
    ∑' j : ℕ, c ((32 : ℤ) + 1 + (j : ℤ)) ≤ S3 + K / 4096 := by
  have hS0 : 0 ≤ S3 := le_trans (Finset.sum_nonneg (fun j _ => hc0 _)) hS
  apply Real.tsum_le_of_sum_range_le (fun j => hc0 _)
  intro n
  have e : ∑ j ∈ range n, c ((32 : ℤ) + 1 + (j : ℤ)) = ∑ k ∈ Ico (33 : ℕ) (33 + n), c (k : ℤ) := by
    rw [Finset.sum_Ico_eq_sum_range]
    apply Finset.sum_congr (by simp) (fun j _ => by push_cast; ring_nf)
  rw [e]
  have hsplit : ∀ k : ℕ, c (k : ℤ) ≤ (if k ≤ 4096 then c (k : ℤ) else 0) + (if 4096 < k then K / (k : ℝ) ^ 2 else 0) := by
    intro k
    by_cases hk : k ≤ 4096
    · rw [if_pos hk, if_neg (by omega), add_zero]
    · rw [if_neg hk, if_pos (by omega), zero_add]
      have := henv (k : ℤ) (by exact_mod_cast (by omega : k ≠ 0))
      simpa using this
  calc ∑ k ∈ Ico (33 : ℕ) (33 + n), c (k : ℤ)
      ≤ ∑ k ∈ Ico (33 : ℕ) (33 + n), ((if k ≤ 4096 then c (k : ℤ) else 0) + (if 4096 < k then K / (k : ℝ) ^ 2 else 0)) :=
        Finset.sum_le_sum (fun k _ => hsplit k)
    _ = ∑ k ∈ Ico (33 : ℕ) (33 + n), (if k ≤ 4096 then c (k : ℤ) else 0) +
          ∑ k ∈ Ico (33 : ℕ) (33 + n), (if 4096 < k then K / (k : ℝ) ^ 2 else 0) := Finset.sum_add_distrib
    _ ≤ S3 + K / 4096 := by
        apply add_le_add
        · rw [← Finset.sum_filter]
          refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun k _ _ => hc0 _)) hS
          intro k hk; simp only [Finset.mem_filter, Finset.mem_Ico] at hk ⊢; omega
        · have := tl_tele2 hK 4096 (by norm_num) (Ico (33 : ℕ) (33 + n)); push_cast at this; exact this

end Generic

/-! ## Block maxima beyond the box -/

section Blocks

theorem tl_blockMax (f : ℤ → ℝ) (hf0 : ∀ j, 0 ≤ f j) (β : ℕ → ℝ)
    (hβ : ∀ b : ℕ, b < 127 → ∀ j : ℤ, 33 + 32 * (b : ℤ) ≤ j → j ≤ 64 + 32 * (b : ℤ) → f j ≤ β b)
    (Ft : ℕ → ℝ) (hFt0 : ∀ b, 0 ≤ Ft b)
    (hFt : ∀ b : ℕ, 127 ≤ b → ∀ j : ℤ, 33 + 32 * (b : ℤ) ≤ j → j ≤ 64 + 32 * (b : ℤ) → f j ≤ Ft b)
    {E : ℝ} (hE : ∀ s : Finset ℕ, ∑ b ∈ s, (if 126 < b then Ft b else 0) ≤ E) :
    blockMaxSum f I₀ ≤ ∑ b ∈ range 127, β b + E := by
  have hβ0 : ∀ b : ℕ, b < 127 → 0 ≤ β b := fun b hb =>
    le_trans (hf0 _) (hβ b hb (33 + 32 * (b : ℤ)) le_rfl (by omega))
  unfold blockMaxSum
  have hI : ((I₀ : ℕ) : ℤ) = 32 := rfl
  have hmem : ∀ (b : ℕ) (j : ↥(Icc ((I₀ : ℤ) + 1 + (b : ℤ) * (I₀ : ℤ)) ((I₀ : ℤ) + ((b : ℤ) + 1) * (I₀ : ℤ)))),
      33 + 32 * (b : ℤ) ≤ (j : ℤ) ∧ (j : ℤ) ≤ 64 + 32 * (b : ℤ) := by
    intro b j
    have hj := Finset.mem_Icc.mp j.2
    generalize (j : ℤ) = x at hj ⊢
    rw [hI] at hj
    constructor <;> linarith [hj.1, hj.2]
  set M : ℕ → ℝ := fun b => ⨆ j : ↥(Icc ((I₀ : ℤ) + 1 + (b : ℤ) * (I₀ : ℤ)) ((I₀ : ℤ) + ((b : ℤ) + 1) * (I₀ : ℤ))),
    f (j : ℤ) with hM
  have hM0 : ∀ b, 0 ≤ M b := fun b => Real.iSup_nonneg (fun j => hf0 _)
  have hMβ : ∀ b, b < 127 → M b ≤ β b := fun b hb =>
    Real.iSup_le (fun j => hβ b hb _ (hmem b j).1 (hmem b j).2) (hβ0 b hb)
  have hMt : ∀ b, 127 ≤ b → M b ≤ Ft b := fun b hb =>
    Real.iSup_le (fun j => hFt b hb _ (hmem b j).1 (hmem b j).2) (hFt0 b)
  show ∑' b : ℕ, M b ≤ _
  apply Real.tsum_le_of_sum_range_le hM0
  intro n
  calc ∑ b ∈ range n, M b
      ≤ ∑ b ∈ range n, ((if b < 127 then β b else 0) + (if 126 < b then Ft b else 0)) := by
        apply Finset.sum_le_sum; intro b _
        by_cases hb : b < 127
        · rw [if_pos hb, if_neg (by omega), add_zero]; exact hMβ b hb
        · rw [if_neg hb, if_pos (by omega), zero_add]; exact hMt b (by omega)
    _ = ∑ b ∈ range n, (if b < 127 then β b else 0) + ∑ b ∈ range n, (if 126 < b then Ft b else 0) :=
        Finset.sum_add_distrib
    _ ≤ ∑ b ∈ range 127, β b + E := by
        apply add_le_add _ (hE _)
        rw [← Finset.sum_filter]
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro b hb; simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢; omega
        · intro b hb _; exact hβ0 b (Finset.mem_range.mp hb)

theorem tl_tele_blk2 {K : ℝ} (hK : 0 ≤ K) (s : Finset ℕ) :
    ∑ b ∈ s, (if 126 < b then K / ((33 : ℝ) + 32 * b) ^ 2 else 0) ≤ K / (32 * 4065) := by
  have := tele_sum (F := fun b => K / ((33 : ℝ) + 32 * b) ^ 2) (G := fun b => K / (32 * ((33 : ℝ) + 32 * b))) 126
    (fun b hb => by positivity)
    (fun b hb => by
      have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
      show K / ((33 : ℝ) + 32 * b) ^ 2 + K / (32 * ((33 : ℝ) + 32 * b)) ≤ K / (32 * ((33 : ℝ) + 32 * ((b - 1 : ℕ) : ℝ)))
      rw [hc]
      have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
      have st := tl_step2 (x := (32 : ℝ) * b + 1) (y := 33 + 32 * b) (by positivity) (by linarith)
      have e : 1 / ((33 : ℝ) + 32 * b - (32 * b + 1)) * (1 / (32 * b + 1) - 1 / (33 + 32 * b)) =
          1 / (32 * (32 * (b : ℝ) + 1)) - 1 / (32 * (33 + 32 * b)) := by
        field_simp; ring
      rw [e] at st
      have := mul_le_mul_of_nonneg_left st hK
      have e2 : (33 : ℝ) + 32 * ((b : ℝ) - 1) = 32 * b + 1 := by ring
      rw [e2]
      have e3 : K * (1 / ((33 : ℝ) + 32 * b) ^ 2) = K / ((33 : ℝ) + 32 * b) ^ 2 := by ring
      have e4 : K * (1 / (32 * (32 * (b : ℝ) + 1)) - 1 / (32 * (33 + 32 * b))) =
          K / (32 * (32 * (b : ℝ) + 1)) - K / (32 * (33 + 32 * b)) := by ring
      linarith)
    (fun b => by positivity) s
  convert this using 2
  norm_num

theorem tl_tele_blk32 {K : ℝ} (hK : 0 ≤ K) (s : Finset ℕ) :
    ∑ b ∈ s, (if 126 < b then K / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b)) else 0) ≤
      K / 16 / Real.sqrt 4065 := by
  have := tele_sum (F := fun b => K / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b)))
    (G := fun b => K / 16 / Real.sqrt ((33 : ℝ) + 32 * b)) 126
    (fun b hb => by positivity)
    (fun b hb => by
      have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
      show K / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b)) + K / 16 / Real.sqrt ((33 : ℝ) + 32 * b) ≤
        K / 16 / Real.sqrt ((33 : ℝ) + 32 * ((b - 1 : ℕ) : ℝ))
      rw [hc]
      have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
      have st := tl_step32 (x := (32 : ℝ) * b + 1) (y := 33 + 32 * b) (by positivity) (by linarith)
      have e : 2 / ((33 : ℝ) + 32 * b - (32 * b + 1)) = 1 / 16 := by ring_nf
      rw [e] at st
      have := mul_le_mul_of_nonneg_left st hK
      have e2 : (33 : ℝ) + 32 * ((b : ℝ) - 1) = 32 * b + 1 := by ring
      rw [e2]
      have e3 : K * (1 / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b))) =
          K / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b)) := by ring
      have e4 : K * (1 / 16 * (1 / Real.sqrt (32 * (b : ℝ) + 1) - 1 / Real.sqrt (33 + 32 * b))) =
          K / 16 / Real.sqrt (32 * (b : ℝ) + 1) - K / 16 / Real.sqrt (33 + 32 * b) := by ring
      linarith)
    (fun b => by positivity) s
  have e : (33 : ℝ) + 32 * ((126 : ℕ) : ℝ) = 4065 := by norm_num
  simp only [e] at this
  simpa using this

theorem tl_c129 {K : ℝ} (hK : 0 ≤ K) : K / (32 * 4065) ≤ K * (129 / 4096 ^ 2) := by
  rw [div_eq_mul_one_div]; apply mul_le_mul_of_nonneg_left _ hK; norm_num

theorem tl_c257 {K : ℝ} (hK : 0 ≤ K) : K / 16 / Real.sqrt 4065 ≤ K * (257 / (64 * 4096)) := by
  have hs : (63.751 : ℝ) ≤ Real.sqrt 4065 := Real.le_sqrt_of_sq_le (by norm_num)
  have hs0 : (0 : ℝ) < Real.sqrt 4065 := by positivity
  rw [div_div, div_eq_mul_one_div]
  apply mul_le_mul_of_nonneg_left _ hK
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  nlinarith

end Blocks

/-! ## One table: the five bounds against the checker's rationals -/

section Table

/-- `π⁻²·(hd/hn) ≤ Kt`, the envelope constant of a table in the checker's rational form -/
noncomputable def Kt (t : Tab69) : ℝ :=
  ((piDen * piDen : ℕ) : ℝ) / ((piLoN * piLoN : ℕ) : ℝ) * ((t.hd : ℝ) / t.hn)

theorem tl_inv_pi_sq : 1 / π ^ 2 ≤ ((piDen * piDen : ℕ) : ℝ) / ((piLoN * piLoN : ℕ) : ℝ) := by
  have hp := pi_lo
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have hpl : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  have e : ((piDen * piDen : ℕ) : ℝ) / ((piLoN * piLoN : ℕ) : ℝ) = 1 / (((piLoN : ℕ) : ℝ) / (piDen : ℕ)) ^ 2 := by
    push_cast; field_simp
  rw [e]
  apply one_div_le_one_div_of_le (by positivity)
  have h0 : 0 ≤ ((piLoN : ℕ) : ℝ) / (piDen : ℕ) := by positivity
  nlinarith

theorem tl_Kt_env (t : Tab69) (hhn : 0 < t.hn) (hhd : 0 < t.hd) {n : ℤ} (hn : n ≠ 0) :
    |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n| ≤ Kt t / ((n.natAbs : ℕ) : ℝ) ^ 2 := by
  have hh : (0 : ℝ) < (t.hn : ℝ) / t.hd := by
    have : (0 : ℝ) < t.hn := by exact_mod_cast hhn
    have : (0 : ℝ) < t.hd := by exact_mod_cast hhd
    positivity
  have h1 := tl_env (w := (t.wn : ℝ) / t.wd) hh hn
  have hk : (0 : ℝ) < ((n.natAbs : ℕ) : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ ((n.natAbs : ℕ) : ℝ) := by exact_mod_cast Int.natAbs_pos.mpr hn
    positivity
  have h2 : 1 / (π ^ 2 * ((t.hn : ℝ) / t.hd)) ≤ Kt t := by
    unfold Kt
    have e : 1 / (π ^ 2 * ((t.hn : ℝ) / t.hd)) = 1 / π ^ 2 * ((t.hd : ℝ) / t.hn) := by
      have : (0 : ℝ) < t.hn := by exact_mod_cast hhn
      have : (0 : ℝ) < t.hd := by exact_mod_cast hhd
      field_simp
    rw [e]
    apply mul_le_mul_of_nonneg_right tl_inv_pi_sq (by positivity)
  calc _ ≤ _ := h1
    _ ≤ Kt t * (1 / ((n.natAbs : ℕ) : ℝ) ^ 2) := mul_le_mul_of_nonneg_right h2 (by positivity)
    _ = _ := by ring

theorem tl_Kt_nonneg (t : Tab69) : 0 ≤ Kt t := by unfold Kt; positivity

/-- list sums as `range` sums of `l[i]!` -/
theorem tl_sum_getElem! (l : List ℕ) : (l.sum : ℝ) = ∑ i ∈ range l.length, (l[i]! : ℝ) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.sum_cons, List.length_cons, Finset.sum_range_succ', Nat.cast_add, ih]
    simp [add_comm]

theorem tl_qv_cast (a : NQ) : ((qv a : ℚ) : ℝ) = (a.1 : ℝ) / (a.2 : ℝ) := by
  unfold qv; push_cast; ring

variable {sq : List ℕ} {t : Tab69}

theorem tab_mass (f : TailTab sq t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    ∑' n : ℤ, (if n = 0 then 0 else |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n|) ≤
      ((qv (massU t) : ℚ) : ℝ) := by
  have h := tl_mass (c := fun n => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n|) (tl_Kt_nonneg t)
    (fun n => abs_nonneg _) (fun n => tl_coef_natAbs _ _ n) (fun n hn => tl_Kt_env t hhn hhd hn) (tl_sum1 f)
  refine h.trans (le_of_eq ?_)
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  rw [tl_qv_cast]
  simp only [massU, ipi2, qadd, qmul, Kt, eM, eA]
  push_cast
  field_simp
  try ring

theorem tab_mom (f : TailTab sq t) (hsq : sqOK sq = true) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    ∑' n : ℤ, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n|) ≤
      ((qv (momU t) : ℚ) : ℝ) := by
  have h := tl_mom (c := fun n => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n|) (tl_Kt_nonneg t)
    (fun n => abs_nonneg _) (fun n => tl_coef_natAbs _ _ n) (fun n hn => tl_Kt_env t hhn hhd hn) (tl_sumq f hsq)
  refine h.trans (le_of_eq ?_)
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  rw [tl_qv_cast]
  simp only [momU, ipi2, qadd, qmul, Kt, eM, eA]
  push_cast
  field_simp
  try ring

theorem tab_up (f : TailTab sq t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    2 * ∑' j : ℕ, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((32 : ℤ) + 1 + (j : ℤ))| ≤
      ((qv (upU t) : ℚ) : ℝ) := by
  have h := tl_up (c := fun n => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n|) (tl_Kt_nonneg t)
    (fun n => abs_nonneg _) (fun n hn => tl_Kt_env t hhn hhd hn) (tl_sum33 f)
  refine (mul_le_mul_of_nonneg_left h (by norm_num)).trans (le_of_eq ?_)
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  rw [tl_qv_cast]
  simp only [upU, ipi2, qadd, qmul, Kt, eM, eA]
  push_cast
  field_simp
  try ring

/-- the table point of block `b`, offset `i` -/
theorem tl_block_pt (f : TailTab sq t) (b : ℕ) (hb : b < 127) (j : ℤ) (h1 : 33 + 32 * (b : ℤ) ≤ j)
    (h2 : j ≤ 64 + 32 * (b : ℤ)) :
    ∃ i : ℕ, i < 32 ∧ j = ((1 + (32 + 32 * b + i) : ℕ) : ℤ) ∧ 32 + 32 * b + i < t.xs.length := by
  refine ⟨(j - 33 - 32 * b).toNat, by omega, by push_cast; omega, by rw [f.len]; omega⟩

theorem tab_bm (f : TailTab sq t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    blockMaxSum (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) I₀ ≤ ((qv (bmU t) : ℚ) : ℝ) := by
  have hK := tl_Kt_nonneg t
  have h := tl_blockMax (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) (fun j => abs_nonneg _)
    (fun b => ((t.bm[b]! : ℕ) : ℝ) / (D : ℕ))
    (fun b hb j h1 h2 => by
      obtain ⟨i, hi, rfl, hidx⟩ := tl_block_pt f b hb j h1 h2
      have hc := f.col (32 + 32 * b + i) hidx
      have hbm := f.bm b i hb hi
      rw [getElem!_pos t.xs _ hidx] at hbm
      refine hc.trans (div_le_div_of_nonneg_right (by exact_mod_cast hbm) tl_Dpos.le))
    (fun b => Kt t / ((33 : ℝ) + 32 * b) ^ 2) (fun b => by positivity)
    (fun b hb j h1 h2 => by
      have hj0 : j ≠ 0 := by omega
      have he := tl_Kt_env t hhn hhd hj0
      refine he.trans ?_
      apply div_le_div_of_nonneg_left hK (by positivity)
      have : (33 : ℝ) + 32 * b ≤ ((j.natAbs : ℕ) : ℝ) := by
        rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast (by omega : (0 : ℤ) < j))]
        exact_mod_cast h1
      have h0 : (0 : ℝ) ≤ (33 : ℝ) + 32 * b := by positivity
      nlinarith)
    (fun s => (tl_tele_blk2 hK s))
  refine h.trans ?_
  have hs : ∑ b ∈ range 127, ((t.bm[b]! : ℕ) : ℝ) / (D : ℕ) = (t.sbm : ℝ) / (D : ℕ) := by
    rw [← Finset.sum_div, f.sbm, tl_sum_getElem!, f.bmlen]
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  have hv : ((qv (bmU t) : ℚ) : ℝ) = (t.sbm : ℝ) / (D : ℕ) + Kt t * (129 / 4096 ^ 2) := by
    rw [tl_qv_cast]
    simp only [bmU, ipi2, qadd, qmul, Kt, eM, eA]
    push_cast
    field_simp
    try ring
  rw [hv]
  linarith [tl_c129 hK]

theorem tab_bms (f : TailTab sq t) (hsq : sqOK sq = true) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) I₀ ≤
      ((qv (bmsU t) : ℚ) : ℝ) := by
  unfold sqOK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hl, hsqa⟩ := hsq
  rw [lenN_eq] at hl
  have hK := tl_Kt_nonneg t
  have hDp := tl_Dpos
  have h := tl_blockMax (fun j => Real.sqrt |(j : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|)
    (fun j => by positivity)
    (fun b => ((t.bms[b]! : ℕ) : ℝ) / ((D : ℕ) * (D : ℕ)))
    (fun b hb j h1 h2 => by
      obtain ⟨i, hi, rfl, hidx⟩ := tl_block_pt f b hb j h1 h2
      have hc := f.col (32 + 32 * b + i) hidx
      have hidq : 32 + 32 * b + i < sq.length := by rw [hl]; rw [f.len] at hidx; exact hidx
      have hsj := sqOKAux_sound sq 1 hsqa (32 + 32 * b + i) hidq
      have hbms := f.bms b i hb hi
      rw [getElem!_pos t.xs _ hidx, getElem!_pos sq _ hidq] at hbms
      have habs : |(((1 + (32 + 32 * b + i) : ℕ) : ℤ) : ℝ)| = ((1 + (32 + 32 * b + i) : ℕ) : ℝ) := by
        rw [Int.cast_natCast, abs_of_nonneg (Nat.cast_nonneg _)]
      rw [habs]
      calc Real.sqrt ((1 + (32 + 32 * b + i) : ℕ) : ℝ) *
            |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (((1 + (32 + 32 * b + i) : ℕ) : ℤ))|
          ≤ ((sq[32 + 32 * b + i] : ℕ) : ℝ) / (D : ℕ) * (((t.xs[32 + 32 * b + i]) : ℕ) / (D : ℕ)) :=
            mul_le_mul hsj hc (abs_nonneg _) (by positivity)
        _ = ((t.xs[32 + 32 * b + i] * sq[32 + 32 * b + i] : ℕ) : ℝ) / ((D : ℕ) * (D : ℕ)) := by
            push_cast; field_simp
        _ ≤ _ := div_le_div_of_nonneg_right (by exact_mod_cast hbms) (by positivity))
    (fun b => Kt t / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b))) (fun b => by positivity)
    (fun b hb j h1 h2 => by
      have hj0 : j ≠ 0 := by omega
      have he := tl_Kt_env t hhn hhd hj0
      have hjpos : (0 : ℤ) < j := by omega
      have habs : |(j : ℝ)| = ((j.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
      rw [habs]
      set y : ℝ := ((j.natAbs : ℕ) : ℝ) with hy
      have hy33 : (33 : ℝ) + 32 * b ≤ y := by
        rw [hy, Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast hjpos)]
        exact_mod_cast h1
      have hb0 : (0 : ℝ) < (33 : ℝ) + 32 * b := by positivity
      have hy0 : 0 < y := by linarith
      have hsy : 0 < Real.sqrt y := Real.sqrt_pos.mpr hy0
      have hss : Real.sqrt y * Real.sqrt y = y := Real.mul_self_sqrt hy0.le
      calc Real.sqrt y * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|
          ≤ Real.sqrt y * (Kt t / y ^ 2) := mul_le_mul_of_nonneg_left he hsy.le
        _ = Kt t / (y * Real.sqrt y) := by
            have hy2 : y ^ 2 = y * Real.sqrt y * Real.sqrt y := by rw [mul_assoc, hss]; ring
            rw [hy2]; field_simp
        _ ≤ Kt t / (((33 : ℝ) + 32 * b) * Real.sqrt ((33 : ℝ) + 32 * b)) := by
            apply div_le_div_of_nonneg_left hK (by positivity)
            exact mul_le_mul hy33 (Real.sqrt_le_sqrt hy33) (Real.sqrt_nonneg _) hy0.le)
    (fun s => (tl_tele_blk32 hK s))
  refine h.trans ?_
  have hs : ∑ b ∈ range 127, ((t.bms[b]! : ℕ) : ℝ) / ((D : ℕ) * (D : ℕ)) = (t.sbms : ℝ) / ((D : ℕ) * (D : ℕ)) := by
    rw [← Finset.sum_div, f.sbms, tl_sum_getElem!, f.bmslen]
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  have hv : ((qv (bmsU t) : ℚ) : ℝ) = (t.sbms : ℝ) / ((D : ℕ) * (D : ℕ)) + Kt t * (257 / (64 * 4096)) := by
    rw [tl_qv_cast]
    simp only [bmsU, ipi2, qadd, qmul, Kt, eM, eA]
    push_cast
    field_simp
    try ring
  rw [hv, hs]
  linarith [tl_c257 hK]

end Table

/-! ## Assembly -/

section Assembly

theorem tl_final {a1 A1 v3 V3 bx BX sbx SBX ux UX by' BY sby SBY uy UY mx MX nx NX my MY ny NY T : ℝ}
    (ha0 : 0 ≤ a1) (ha : a1 ≤ A1) (hv0 : 0 ≤ v3) (hv : v3 ≤ V3)
    (hbx0 : 0 ≤ bx) (hbx : bx ≤ BX) (hsbx0 : 0 ≤ sbx) (hsbx : sbx ≤ SBX) (hux0 : 0 ≤ ux) (hux : ux ≤ UX)
    (hby0 : 0 ≤ by') (hby : by' ≤ BY) (hsby0 : 0 ≤ sby) (hsby : sby ≤ SBY) (huy0 : 0 ≤ uy) (huy : uy ≤ UY)
    (hmx0 : 0 ≤ mx) (hmx : mx ≤ MX) (hnx0 : 0 ≤ nx) (hnx : nx ≤ NX)
    (hmy0 : 0 ≤ my) (hmy : my ≤ MY) (hny0 : 0 ≤ ny) (hny : ny ≤ NY)
    (hT : 2 * A1 * (2 * BX * MY + 2 * SBX * NY) + V3 * UX * NY + (2 * A1 * (2 * BY * MX + 2 * SBY * NX) + V3 * UY * NX) ≤ T) :
    (2 * a1 * (2 * bx * my + 2 * sbx * ny) + v3 * ux * ny) + (2 * a1 * (2 * by' * mx + 2 * sby * nx) + v3 * uy * nx) ≤ T := by
  have p1 : bx * my ≤ BX * MY := mul_le_mul hbx hmy hmy0 (hbx0.trans hbx)
  have p2 : sbx * ny ≤ SBX * NY := mul_le_mul hsbx hny hny0 (hsbx0.trans hsbx)
  have p3 : by' * mx ≤ BY * MX := mul_le_mul hby hmx hmx0 (hby0.trans hby)
  have p4 : sby * nx ≤ SBY * NX := mul_le_mul hsby hnx hnx0 (hsby0.trans hsby)
  have q1 : 2 * a1 * (2 * bx * my + 2 * sbx * ny) ≤ 2 * A1 * (2 * BX * MY + 2 * SBX * NY) :=
    mul_le_mul (by linarith) (by linarith) (by positivity) (by linarith)
  have q2 : 2 * a1 * (2 * by' * mx + 2 * sby * nx) ≤ 2 * A1 * (2 * BY * MX + 2 * SBY * NX) :=
    mul_le_mul (by linarith) (by linarith) (by positivity) (by linarith)
  have q3 : v3 * ux * ny ≤ V3 * UX * NY :=
    mul_le_mul (mul_le_mul hv hux hux0 (hv0.trans hv)) hny hny0 (mul_nonneg (hv0.trans hv) (hux0.trans hux))
  have q4 : v3 * uy * nx ≤ V3 * UY * NX :=
    mul_le_mul (mul_le_mul hv huy huy0 (hv0.trans hv)) hnx hnx0 (mul_nonneg (hv0.trans hv) (huy0.trans huy))
  linarith

theorem tl_snd (t : Tab69) (hhn : 0 < t.hn) :
    0 < (massU t).2 ∧ 0 < (momU t).2 ∧ 0 < (bmU t).2 ∧ 0 < (bmsU t).2 ∧ 0 < (upU t).2 := by
  have hD : 0 < D := by norm_num [D]
  have hp : 0 < piLoN := by norm_num [piLoN]
  simp only [massU, momU, bmU, bmsU, upU, qadd, qmul, ipi2, eM, eA]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> positivity

/-- **The tail conjunct, for any `Z₀`** (the scale enters only through `Z₀`). -/
theorem tail_core (sq : List ℕ) (r : Row69) (tx ty : Tab69) (fx : TailTab sq tx) (fy : TailTab sq ty)
    (hsq : sqOK sq = true) (hm : tabsMatch tx ty r = true)
    (hwd : 0 < r.wd) (hhd : 0 < r.hd) (hhn : 0 < r.hn) (hpd : 0 < r.pd) (hcd : 0 < r.cd) (hcn : 0 < r.cn)
    (Z₀ : ℕ) (hZ0 : 0 < Z₀)
    (hA1 : (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) ≤ (r.A1 : ℝ) / (D : ℕ))
    (hV3 : ((32 : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ (r.V3 : ℝ) / (D : ℕ))
    (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
    ∀ {Z : ℕ} {R : ℤ}, Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outEx (decP r) (Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ) := by
  intro Z R hZ hR
  unfold tabsMatch at hm
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm
  obtain ⟨⟨⟨h1, h2⟩, h3, h4⟩, ⟨h5, h6⟩, h7, h8⟩ := hm
  have hD := tl_Dpos
  have hhR : (0 : ℝ) < (((decP r).h : ℚ) : ℝ) := by
    simp only [decP]; push_cast
    have : (0 : ℝ) < r.hn := by exact_mod_cast hhn
    have : (0 : ℝ) < r.hd := by exact_mod_cast hhd
    positivity
  have hcR : (0 : ℝ) < (((decP r).c : ℚ) : ℝ) := by
    simp only [decP]; push_cast
    have : (0 : ℝ) < r.cn := by exact_mod_cast hcn
    have : (0 : ℝ) < r.cd := by exact_mod_cast hcd
    positivity
  have hO := out_le (decP r) I₀ (by norm_num [I₀]) hZ hZ0 hR hhR hcR
  refine le_trans hO ?_
  have ew : (((decP r).w : ℚ) : ℝ) = (tx.wn : ℝ) / tx.wd := by simp only [decP]; push_cast; rw [h1, h2]
  have eh : (((decP r).h : ℚ) : ℝ) = (tx.hn : ℝ) / tx.hd := by simp only [decP]; push_cast; rw [h3, h4]
  have ep : (((decP r).p : ℚ) : ℝ) = (ty.wn : ℝ) / ty.wd := by simp only [decP]; push_cast; rw [h5, h6]
  have ec : (((decP r).c : ℚ) : ℝ) = (ty.hn : ℝ) / ty.hd := by simp only [decP]; push_cast; rw [h7, h8]
  have eIZ : ((I₀ : ℕ) : ℤ) = 32 := rfl
  have eIR : ((I₀ : ℕ) : ℝ) = 32 := by norm_num [I₀]
  dsimp only
  simp only [ew, eh, ep, ec, eIZ, eIR]
  have hxn : 0 < tx.hn := by rw [h3]; exact hhn
  have hxd : 0 < tx.hd := by rw [h4]; exact hhd
  have hyn : 0 < ty.hn := by rw [h7]; exact hcn
  have hyd : 0 < ty.hd := by rw [h8]; exact hcd
  obtain ⟨px1, px2, px3, px4, px5⟩ := tl_snd tx hxn
  obtain ⟨py1, py2, py3, py4, py5⟩ := tl_snd ty hyn
  -- the checker's value of the tail
  have hDn : 0 < D := by norm_num [D]
  have hval : ((qv (tailU tx ty r) : ℚ) : ℝ) =
      2 * ((r.A1 : ℝ) / (D : ℕ)) * (2 * ((qv (bmU tx) : ℚ) : ℝ) * ((qv (momU ty) : ℚ) : ℝ) +
        2 * ((qv (bmsU tx) : ℚ) : ℝ) * ((qv (massU ty) : ℚ) : ℝ)) +
      ((r.V3 : ℝ) / (D : ℕ)) * ((qv (upU tx) : ℚ) : ℝ) * ((qv (massU ty) : ℚ) : ℝ) +
      (2 * ((r.A1 : ℝ) / (D : ℕ)) * (2 * ((qv (bmU ty) : ℚ) : ℝ) * ((qv (momU tx) : ℚ) : ℝ) +
        2 * ((qv (bmsU ty) : ℚ) : ℝ) * ((qv (massU tx) : ℚ) : ℝ)) +
      ((r.V3 : ℝ) / (D : ℕ)) * ((qv (upU ty) : ℚ) : ℝ) * ((qv (massU tx) : ℚ) : ℝ)) := by
    have o : 0 < ((2 : ℕ), (1 : ℕ)).2 := by norm_num
    have dA : 0 < ((r.A1, D) : NQ).2 := hDn
    have dV : 0 < ((r.V3, D) : NQ).2 := hDn
    unfold tailU
    simp only [forceQ_eq]
    rw [qv_add (qadd_pos (qmul_pos (qmul_pos o dA) (qadd_pos (qmul_pos (qmul_pos o px3) py2)
        (qmul_pos (qmul_pos o px4) py1))) (qmul_pos (qmul_pos dV px5) py1))
      (qadd_pos (qmul_pos (qmul_pos o dA) (qadd_pos (qmul_pos (qmul_pos o py3) px2)
        (qmul_pos (qmul_pos o py4) px1))) (qmul_pos (qmul_pos dV py5) px1))]
    rw [qv_add (qmul_pos (qmul_pos o dA) (qadd_pos (qmul_pos (qmul_pos o px3) py2)
        (qmul_pos (qmul_pos o px4) py1))) (qmul_pos (qmul_pos dV px5) py1)]
    rw [qv_add (qmul_pos (qmul_pos o dA) (qadd_pos (qmul_pos (qmul_pos o py3) px2)
        (qmul_pos (qmul_pos o py4) px1))) (qmul_pos (qmul_pos dV py5) px1)]
    simp only [qv_mul]
    rw [qv_add (qmul_pos (qmul_pos o px3) py2) (qmul_pos (qmul_pos o px4) py1)]
    rw [qv_add (qmul_pos (qmul_pos o py3) px2) (qmul_pos (qmul_pos o py4) px1)]
    simp only [qv_mul]
    have q2 : qv ((2 : ℕ), (1 : ℕ)) = 2 := by unfold qv; norm_num
    have qA : ((qv (r.A1, D) : ℚ) : ℝ) = (r.A1 : ℝ) / (D : ℕ) := by rw [tl_qv_cast]
    have qV : ((qv (r.V3, D) : ℚ) : ℝ) = (r.V3 : ℝ) / (D : ℕ) := by rw [tl_qv_cast]
    rw [q2]
    push_cast
    rw [qA, qV]
  have hTle : ((qv (tailU tx ty r) : ℚ) : ℝ) ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ) := by
    have hq := (qle_iff (by
        have := qadd_snd (qadd (qmul (qmul (2, 1) (r.A1, D)) (qadd (qmul (qmul (2, 1) (bmU tx)) (momU ty))
          (qmul (qmul (2, 1) (bmsU tx)) (massU ty)))) (qmul (qmul (r.V3, D) (upU tx)) (massU ty)))
          (qadd (qmul (qmul (2, 1) (r.A1, D)) (qadd (qmul (qmul (2, 1) (bmU ty)) (momU tx))
          (qmul (qmul (2, 1) (bmsU ty)) (massU tx)))) (qmul (qmul (r.V3, D) (upU ty)) (massU tx)))
        unfold tailU; simp only [forceQ_eq]
        exact qadd_pos (qadd_pos (qmul_pos (qmul_pos (by norm_num) hDn) (qadd_pos (qmul_pos (qmul_pos (by norm_num) px3) py2)
          (qmul_pos (qmul_pos (by norm_num) px4) py1))) (qmul_pos (qmul_pos hDn px5) py1))
          (qadd_pos (qmul_pos (qmul_pos (by norm_num) hDn) (qadd_pos (qmul_pos (qmul_pos (by norm_num) py3) px2)
          (qmul_pos (qmul_pos (by norm_num) py4) px1))) (qmul_pos (qmul_pos hDn py5) px1)))
      (show 0 < ((r.tailUb, D) : NQ).2 from hDn)).mp ht
    have := (Rat.cast_le (K := ℝ)).mpr hq
    refine this.trans (le_of_eq ?_)
    unfold qv Dq; push_cast; ring
  rw [hval] at hTle
  refine le_trans ?_ hTle
  have hbm0 : ∀ g : ℤ → ℝ, (∀ j, 0 ≤ g j) → 0 ≤ blockMaxSum g I₀ := fun g hg => by
    unfold blockMaxSum; exact tsum_nonneg (fun b => Real.iSup_nonneg (fun j => hg _))
  refine tl_final (A1 := (r.A1 : ℝ) / (D : ℕ)) (V3 := (r.V3 : ℝ) / (D : ℕ))
    (BX := ((qv (bmU tx) : ℚ) : ℝ)) (SBX := ((qv (bmsU tx) : ℚ) : ℝ)) (UX := ((qv (upU tx) : ℚ) : ℝ))
    (BY := ((qv (bmU ty) : ℚ) : ℝ)) (SBY := ((qv (bmsU ty) : ℚ) : ℝ)) (UY := ((qv (upU ty) : ℚ) : ℝ))
    (MX := ((qv (momU tx) : ℚ) : ℝ)) (NX := ((qv (massU tx) : ℚ) : ℝ))
    (MY := ((qv (momU ty) : ℚ) : ℝ)) (NY := ((qv (massU ty) : ℚ) : ℝ))
    (by positivity) hA1 (by positivity) hV3
    (hbm0 _ (fun j => abs_nonneg _)) (tab_bm fx hxn hxd)
    (hbm0 _ (fun j => by positivity)) (tab_bms fx hsq hxn hxd)
    (mul_nonneg (by norm_num) (tsum_nonneg (fun j => abs_nonneg _))) (tab_up fx hxn hxd)
    (hbm0 _ (fun j => abs_nonneg _)) (tab_bm fy hyn hyd)
    (hbm0 _ (fun j => by positivity)) (tab_bms fy hsq hyn hyd)
    (mul_nonneg (by norm_num) (tsum_nonneg (fun j => abs_nonneg _))) (tab_up fy hyn hyd)
    (tsum_nonneg (fun n => by split_ifs <;> positivity)) (tab_mom fx hsq hxn hxd)
    (tsum_nonneg (fun n => by split_ifs <;> positivity)) (tab_mass fx hxn hxd)
    (tsum_nonneg (fun n => by split_ifs <;> positivity)) (tab_mom fy hsq hyn hyd)
    (tsum_nonneg (fun n => by split_ifs <;> positivity)) (tab_mass fy hyn hyd)
    le_rfl

/-- **The tail conjunct for a decoded row** (builder D's `tail_sound`, with the table facts as `TailTab`, until
`TabFacts` carries the fields `sxq sx33 bm bms sbm sbms`). -/
theorem tail_sound_tab (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (r : Row69) (tx ty : Tab69)
    (fx : TailTab sq tx) (fy : TailTab sq ty) (hsq : sqOK sq = true)
    (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
    (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
    ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ) := by
  intro Z R hZ hR
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := h12.pos
  rw [← Z0N_eq pp r] at hZ ⊢
  exact tail_core sq r tx ty fx fy hsq hm hwd hhd hhn hpd hcd hcn (Z0N r) (by have := h12.Z0big; omega)
    h12.A1 h12.V3 ht hZ hR

end Assembly

end F12S.R6.C69
