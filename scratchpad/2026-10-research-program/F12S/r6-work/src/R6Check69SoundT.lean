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

end F12S.R6.C69
