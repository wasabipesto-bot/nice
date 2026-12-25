import R8NYwDefs
import R8NTent
import R8NPorts
import R6Check69SoundT

/-!
# Round 8, track N, leg N5b: the analytic side of the NB rows (builder B)

Soundness of `R8NYwDefs`: the tent weights `Y_i = Ycoef aNB i` in closed form (envelope `YE/i²`, exact total),
the y-quantities of `out_le_G` at `I = 64`, the x-side block bounds at `I = 64` from a round-6 table, `out_NB`
(the out conjunct of `RowNB.budget`), `axis_le_G` (round 6's `axis_le'` for `EvenW` weights) and `axisY_NB`.
Statements: `NOTES-B.md`, "Track N, N5b, FOR BUILDER H".
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxRecDepth 100000

namespace F12S.R8.NY

open Real Finset F12S F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 F12S.R8.NYw

/-! ## Constants -/

theorem aNB_eq : aNB = (7999999 : ℝ) / 16000000 := by unfold aNB; norm_num

theorem aNB_pos : 0 < aNB := by rw [aNB_eq]; norm_num

theorem aNB_lt : aNB < 1 / 2 := by rw [aNB_eq]; norm_num

theorem yw_zero : Ycoef aNB 0 = 2 * aNB / 3 := by unfold Ycoef; simp

/-- `qYE = qv YE` as a real -/
noncomputable abbrev qYE : ℝ := ((qv YE : ℚ) : ℝ)

theorem YE_eq : YE = (piDen * piDen * (16000000 * 16000000), piLoN * piLoN * (2 * (7999999 * 7999999))) := rfl

theorem YE2_pos : 0 < YE.2 := by decide +kernel

theorem qYE_eq : qYE = ((piDen : ℝ) * piDen * (16000000 * 16000000)) /
    ((piLoN : ℝ) * piLoN * (2 * (7999999 * 7999999))) := by
  unfold qYE
  rw [tl_qv_cast, YE_eq]
  push_cast
  ring

theorem qYE_pos : 0 < qYE := by
  rw [qYE_eq]
  have : (0 : ℝ) < piDen := by norm_num [piDen]
  have : (0 : ℝ) < piLoN := by norm_num [piLoN]
  positivity

theorem YE_ge : 1 / (2 * π ^ 2 * aNB ^ 2) ≤ qYE := by
  have hp := tl_inv_pi_sq
  push_cast at hp
  rw [qYE_eq, aNB_eq]
  have hpl : (piLoN : ℝ) ≠ 0 := by norm_num [piLoN]
  have hπ : π ≠ 0 := pi_ne_zero
  calc 1 / (2 * π ^ 2 * ((7999999 : ℝ) / 16000000) ^ 2)
      = 1 / π ^ 2 * ((16000000 * 16000000) / (2 * (7999999 * 7999999))) := by field_simp; try ring
    _ ≤ ((piDen : ℝ) * piDen) / ((piLoN : ℝ) * piLoN) * ((16000000 * 16000000) / (2 * (7999999 * 7999999))) :=
        mul_le_mul_of_nonneg_right hp (by norm_num)
    _ = _ := by field_simp

theorem natAbs_sq (i : ℤ) : ((i.natAbs : ℕ) : ℝ) ^ 2 = (i : ℝ) ^ 2 := by
  rw [Nat.cast_natAbs, Int.cast_abs, sq_abs]

/-- the envelope `Y_i ≤ YE/|i|²` -/
theorem yw_env {i : ℤ} (hi : i ≠ 0) : Ycoef aNB i ≤ qYE / ((i.natAbs : ℕ) : ℝ) ^ 2 := by
  have hb := (Ycoef_bounds aNB_pos aNB_lt.le hi).2
  have hi2 : 0 < (i : ℝ) ^ 2 := by
    have : (i : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hi
    positivity
  rw [natAbs_sq]
  refine hb.trans ?_
  have hpa : 0 < 2 * π ^ 2 * aNB ^ 2 := by have := aNB_pos; positivity
  calc 1 / (2 * π ^ 2 * aNB ^ 2 * (i : ℝ) ^ 2) = 1 / (2 * π ^ 2 * aNB ^ 2) / (i : ℝ) ^ 2 := by
        rw [div_div]
    _ ≤ qYE / (i : ℝ) ^ 2 := div_le_div_of_nonneg_right YE_ge hi2.le

theorem yw_le {i : ℤ} (hi : i ≠ 0) : Ycoef aNB i ≤ ((qv (yUb i.natAbs) : ℚ) : ℝ) := by
  refine (yw_env hi).trans (le_of_eq ?_)
  rw [tl_qv_cast]
  unfold qYE
  rw [tl_qv_cast]
  simp only [yUb, Nat.mul_eq]
  push_cast
  have hn : ((i.natAbs : ℕ) : ℝ) ≠ 0 := by exact_mod_cast Int.natAbs_ne_zero.mpr hi
  have h2 : ((YE.2 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast YE2_pos.ne'
  field_simp
  try ring

theorem yw_nonneg (i : ℤ) : 0 ≤ Ycoef aNB i := Ycoef_nonneg aNB_pos aNB_lt.le i

theorem yw_even (i : ℤ) : Ycoef aNB i = Ycoef aNB (i.natAbs : ℤ) := by
  rcases Int.natAbs_eq i with h | h
  · rw [← h]
  · conv_lhs => rw [h]
    rw [Ycoef_neg]

theorem yw_tsum : ∑' i : ℤ, Ycoef aNB i = 1 := (Ycoef_hasSum aNB_pos aNB_lt).tsum_eq

theorem yw_tsum_ne0 : ∑' i : ℤ, (if i = 0 then 0 else Ycoef aNB i) = 1 - 2 * aNB / 3 := by
  have h := (Ycoef_hasSum aNB_pos aNB_lt).update 0 0
  have e : (fun i : ℤ => if i = 0 then (0 : ℝ) else Ycoef aNB i) = Function.update (Ycoef aNB) 0 0 := by
    funext i; rw [Function.update_apply]
  rw [e, h.tsum_eq, yw_zero]
  ring

theorem VY_eq : ((qv VY : ℚ) : ℝ) = 1 - 2 * aNB / 3 := by
  rw [tl_qv_cast, aNB_eq]; simp only [VY]; norm_num

theorem base_eq (r : RowNB) :
    r.base = r.S * ((r.w + ∑' j : ℤ, if j = 0 then 0 else r.xw j) - r.w * (2 * aNB / 3)) := by
  unfold RowNB.base RowNB.yw
  rw [yw_tsum, yw_zero, mul_one]

/-! ## Telescoping -/

/-- `Σ_{k > N} k^{-3/2} ≤ G N`, `G 0 = 3`, `G k = 2/√k` -/
theorem tele32 (N : ℕ) (s : Finset ℕ) :
    ∑ k ∈ s, (if N < k then 1 / ((k : ℝ) * Real.sqrt k) else 0) ≤
      (if N = 0 then 3 else 2 / Real.sqrt N) := by
  have := tele_sum (F := fun k => 1 / ((k : ℝ) * Real.sqrt k))
    (G := fun k => if k = 0 then 3 else 2 / Real.sqrt k) N
    (fun k hk => by positivity)
    (fun k hk => by
      show 1 / ((k : ℝ) * Real.sqrt k) + (if k = 0 then 3 else 2 / Real.sqrt k) ≤
        (if k - 1 = 0 then 3 else 2 / Real.sqrt ((k - 1 : ℕ) : ℝ))
      rw [if_neg (by omega)]
      by_cases hk1 : k = 1
      · subst hk1; norm_num
      · rw [if_neg (by omega)]
        have hc : ((k - 1 : ℕ) : ℝ) = (k : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
        rw [hc]
        have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast (by omega : 2 ≤ k)
        have st := tl_step32 (x := (k : ℝ) - 1) (y := k) (by linarith) (by linarith)
        have e : 2 / ((k : ℝ) - ((k : ℝ) - 1)) = 2 := by ring_nf
        rw [e] at st
        have e2 : 2 * (1 / Real.sqrt ((k : ℝ) - 1) - 1 / Real.sqrt k) =
            2 / Real.sqrt ((k : ℝ) - 1) - 2 / Real.sqrt k := by ring
        linarith)
    (fun k => by split_ifs <;> positivity) s
  exact this

theorem tele32_le (N : ℕ) : (if N = 0 then (3 : ℝ) else 2 / Real.sqrt N) ≤ 3 / Real.sqrt ((N : ℝ) + 1) := by
  by_cases h : N = 0
  · subst h; simp
  · rw [if_neg h]
    have hN : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr h
    have h1 : 0 < Real.sqrt (N : ℝ) := Real.sqrt_pos.mpr (by linarith)
    have h2 : 0 < Real.sqrt ((N : ℝ) + 1) := Real.sqrt_pos.mpr (by linarith)
    rw [div_le_div_iff₀ h1 h2]
    have e1 := Real.sq_sqrt (by linarith : (0 : ℝ) ≤ N)
    have e2 := Real.sq_sqrt (by linarith : (0 : ℝ) ≤ (N : ℝ) + 1)
    nlinarith [sq_nonneg (2 * Real.sqrt ((N : ℝ) + 1) - 3 * Real.sqrt N)]

/-- sums over `range n` of a function bounded by a telescoping difference from `B` on -/
theorem tele_range {F G : ℕ → ℝ} (B : ℕ) (hF : ∀ b, B ≤ b → F b ≤ G b - G (b + 1)) (hG : ∀ b, 0 ≤ G b)
    (n : ℕ) : ∑ b ∈ range n, (if B ≤ b then F b else 0) ≤ G B := by
  have key : ∀ n, ∑ b ∈ range n, (if B ≤ b then F b else 0) ≤ G B - G (max B n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ]
      by_cases hb : B ≤ n
      · rw [if_pos hb, max_eq_right (by omega)]
        rw [max_eq_right hb] at ih
        linarith [hF n hb]
      · rw [if_neg hb, add_zero, max_eq_left (by omega)]
        rw [max_eq_left (by omega)] at ih
        exact ih
  linarith [key n, hG (max B n)]

/-- `√y·Y ≤ K/(y√y)` style rewriting: `√m · (K/m²) = K/(m√m)` -/
theorem sqrt_div_sq {m K : ℝ} (hm : 0 < m) : Real.sqrt m * (K / m ^ 2) = K / (m * Real.sqrt m) := by
  have hs : 0 < Real.sqrt m := Real.sqrt_pos.mpr hm
  have hss : Real.sqrt m * Real.sqrt m = m := Real.mul_self_sqrt hm.le
  have hy2 : m ^ 2 = m * Real.sqrt m * Real.sqrt m := by rw [mul_assoc, hss]; ring
  rw [hy2]; field_simp

/-! ## The y-quantities -/

theorem KY_bound : ∑' n : ℤ, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * Ycoef aNB n) ≤ ((qv KY : ℚ) : ℝ) := by
  have hK := qYE_pos
  have h := int_tail (φ := fun k => if 0 < k then qYE * (1 / ((k : ℝ) * Real.sqrt k)) else 0)
    (fun k => by split_ifs <;> positivity) (C := qYE * 3) (by positivity)
    (fun T => by
      have := tele32 0 T
      simp only [if_true] at this
      rw [← Finset.sum_filter]
      calc ∑ k ∈ T.filter (fun k => 0 < k), qYE * (1 / ((k : ℝ) * Real.sqrt k))
          = qYE * ∑ k ∈ T, (if 0 < k then 1 / ((k : ℝ) * Real.sqrt k) else 0) := by
            rw [Finset.mul_sum, Finset.sum_filter]
            apply Finset.sum_congr rfl; intro k _; split_ifs <;> simp
        _ ≤ qYE * 3 := mul_le_mul_of_nonneg_left this hK.le)
    (fun n => if n = 0 then 0 else Real.sqrt |(n : ℝ)| * Ycoef aNB n)
    (fun n => by
      by_cases h0 : n = 0
      · subst h0; simp
      · simp only [if_neg h0]
        have hm : 0 < n.natAbs := Int.natAbs_pos.mpr h0
        rw [if_pos hm]
        have hm' : (0 : ℝ) < (n.natAbs : ℝ) := by exact_mod_cast hm
        have habs : |(n : ℝ)| = ((n.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
        rw [habs]
        calc Real.sqrt ((n.natAbs : ℕ) : ℝ) * Ycoef aNB n
            ≤ Real.sqrt ((n.natAbs : ℕ) : ℝ) * (qYE / ((n.natAbs : ℕ) : ℝ) ^ 2) :=
              mul_le_mul_of_nonneg_left (yw_env h0) (Real.sqrt_nonneg _)
          _ = qYE * (1 / (((n.natAbs : ℕ) : ℝ) * Real.sqrt ((n.natAbs : ℕ) : ℝ))) := by
              rw [sqrt_div_sq hm']; ring)
  refine h.trans (le_of_eq ?_)
  unfold qYE
  rw [tl_qv_cast, tl_qv_cast]
  simp only [KY, Nat.mul_eq]
  push_cast
  ring

theorem VP_bound : 2 * ∑' j : ℕ, Ycoef aNB ((64 : ℤ) + 1 + j) ≤ ((qv VP : ℚ) : ℝ) := by
  have hK := qYE_pos
  have hs : ∑' j : ℕ, Ycoef aNB ((64 : ℤ) + 1 + j) ≤ qYE * (2 / 129) := by
    apply Real.tsum_le_of_sum_range_le (fun j => yw_nonneg _)
    intro n
    set g : ℕ → ℝ := fun j => 1 / ((129 : ℝ) / 2 + j) with hg
    have hterm : ∀ j : ℕ, Ycoef aNB ((64 : ℤ) + 1 + j) ≤ qYE * (g j - g (j + 1)) := by
      intro j
      have hne : (64 : ℤ) + 1 + j ≠ 0 := by omega
      refine (yw_env hne).trans ?_
      have e : (((64 + 1 + (j : ℤ)).natAbs : ℕ) : ℝ) = 65 + j := by
        rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by positivity)]; push_cast; ring
      rw [e]
      have hj : (0 : ℝ) ≤ j := Nat.cast_nonneg j
      simp only [hg]
      push_cast
      have e2 : 1 / ((129 : ℝ) / 2 + j) - 1 / (129 / 2 + (j + 1)) = 1 / ((129 / 2 + j) * (131 / 2 + j)) := by
        field_simp; ring
      rw [e2, div_eq_mul_one_div qYE]
      apply mul_le_mul_of_nonneg_left _ hK.le
      apply one_div_le_one_div_of_le (by positivity)
      nlinarith
    calc ∑ j ∈ range n, Ycoef aNB ((64 : ℤ) + 1 + j) ≤ ∑ j ∈ range n, qYE * (g j - g (j + 1)) :=
          Finset.sum_le_sum (fun j _ => hterm j)
      _ = qYE * (g 0 - g n) := by rw [← Finset.mul_sum, Finset.sum_range_sub']
      _ ≤ qYE * (2 / 129) := by
          apply mul_le_mul_of_nonneg_left _ hK.le
          have : 0 ≤ g n := by simp only [hg]; positivity
          simp only [hg] at this ⊢; norm_num at this ⊢; linarith
  calc 2 * ∑' j : ℕ, Ycoef aNB ((64 : ℤ) + 1 + j) ≤ 2 * (qYE * (2 / 129)) := by linarith
    _ = _ := by
        unfold qYE
        rw [tl_qv_cast, tl_qv_cast]
        simp only [VP, Nat.mul_eq]
        push_cast
        ring

/-! ## Block maxima with blocks of 64 -/

theorem block64_mem (b : ℕ) (j : ↥(Icc (((64 : ℕ) : ℤ) + 1 + (b : ℤ) * ((64 : ℕ) : ℤ))
    (((64 : ℕ) : ℤ) + ((b : ℤ) + 1) * ((64 : ℕ) : ℤ)))) :
    65 + 64 * (b : ℤ) ≤ (j : ℤ) ∧ (j : ℤ) ≤ 128 + 64 * (b : ℤ) := by
  have hj := Finset.mem_Icc.mp j.2
  generalize (j : ℤ) = x at hj ⊢
  push_cast at hj
  constructor <;> linarith [hj.1, hj.2]

/-- `blockMaxSum f 64 ≤ Σ_{b<B} β b + E` (round 6's `tl_blockMax` with blocks of 64 and `B` explicit blocks) -/
theorem bm64 (f : ℤ → ℝ) (hf0 : ∀ j, 0 ≤ f j) (B : ℕ) (β : ℕ → ℝ)
    (hβ : ∀ b : ℕ, b < B → ∀ j : ℤ, 65 + 64 * (b : ℤ) ≤ j → j ≤ 128 + 64 * (b : ℤ) → f j ≤ β b)
    (Ft : ℕ → ℝ) (hFt0 : ∀ b, 0 ≤ Ft b)
    (hFt : ∀ b : ℕ, B ≤ b → ∀ j : ℤ, 65 + 64 * (b : ℤ) ≤ j → j ≤ 128 + 64 * (b : ℤ) → f j ≤ Ft b)
    {E : ℝ} (hE : ∀ n, ∑ b ∈ range n, (if B ≤ b then Ft b else 0) ≤ E) :
    blockMaxSum f 64 ≤ ∑ b ∈ range B, β b + E := by
  have hβ0 : ∀ b : ℕ, b < B → 0 ≤ β b := fun b hb =>
    le_trans (hf0 _) (hβ b hb (65 + 64 * (b : ℤ)) le_rfl (by omega))
  unfold blockMaxSum
  set M : ℕ → ℝ := fun b => ⨆ j : ↥(Icc (((64 : ℕ) : ℤ) + 1 + (b : ℤ) * ((64 : ℕ) : ℤ))
    (((64 : ℕ) : ℤ) + ((b : ℤ) + 1) * ((64 : ℕ) : ℤ))), f (j : ℤ) with hM
  have hM0 : ∀ b, 0 ≤ M b := fun b => Real.iSup_nonneg (fun j => hf0 _)
  have hMβ : ∀ b, b < B → M b ≤ β b := fun b hb =>
    Real.iSup_le (fun j => hβ b hb _ (block64_mem b j).1 (block64_mem b j).2) (hβ0 b hb)
  have hMt : ∀ b, B ≤ b → M b ≤ Ft b := fun b hb =>
    Real.iSup_le (fun j => hFt b hb _ (block64_mem b j).1 (block64_mem b j).2) (hFt0 b)
  show ∑' b : ℕ, M b ≤ _
  apply Real.tsum_le_of_sum_range_le hM0
  intro n
  calc ∑ b ∈ range n, M b
      ≤ ∑ b ∈ range n, ((if b < B then β b else 0) + (if B ≤ b then Ft b else 0)) := by
        apply Finset.sum_le_sum; intro b _
        by_cases hb : b < B
        · rw [if_pos hb, if_neg (by omega), add_zero]; exact hMβ b hb
        · rw [if_neg hb, if_pos (by omega), zero_add]; exact hMt b (by omega)
    _ = ∑ b ∈ range n, (if b < B then β b else 0) + ∑ b ∈ range n, (if B ≤ b then Ft b else 0) :=
        Finset.sum_add_distrib
    _ ≤ ∑ b ∈ range B, β b + E := by
        apply add_le_add _ (hE _)
        rw [← Finset.sum_filter]
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro b hb; simp only [Finset.mem_filter, Finset.mem_range] at hb ⊢; omega
        · intro b hb _; exact hβ0 b (Finset.mem_range.mp hb)

/-- the square tail: `Σ_{b ≥ B} K/(65+64b)² ≤ K/(64(33+64B))` -/
theorem tail_sq64 {K : ℝ} (hK : 0 ≤ K) (B n : ℕ) :
    ∑ b ∈ range n, (if B ≤ b then K / ((65 : ℝ) + 64 * b) ^ 2 else 0) ≤ K / (64 * (33 + 64 * (B : ℝ))) := by
  apply tele_range (G := fun b => K / (64 * (33 + 64 * (b : ℝ)))) B _ (fun b => by positivity)
  intro b _
  have hb : (0 : ℝ) ≤ b := Nat.cast_nonneg b
  push_cast
  have e : K / (64 * (33 + 64 * (b : ℝ))) - K / (64 * (33 + 64 * ((b : ℝ) + 1))) =
      K * (1 / ((33 + 64 * (b : ℝ)) * (97 + 64 * b))) := by field_simp; ring
  rw [e, div_eq_mul_one_div K]
  apply mul_le_mul_of_nonneg_left _ hK
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith

/-- the `3/2` tail: `Σ_{b ≥ B} K/((65+64b)√(65+64b)) ≤ (K/32)/√(1+64B)` -/
theorem tail_32_64 {K : ℝ} (hK : 0 ≤ K) (B n : ℕ) :
    ∑ b ∈ range n, (if B ≤ b then K / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b)) else 0) ≤
      K / 32 / Real.sqrt (1 + 64 * (B : ℝ)) := by
  apply tele_range (G := fun b => K / 32 / Real.sqrt (1 + 64 * (b : ℝ))) B _ (fun b => by positivity)
  intro b _
  have hb : (0 : ℝ) ≤ b := Nat.cast_nonneg b
  have st := tl_step32 (x := 1 + 64 * (b : ℝ)) (y := 65 + 64 * b) (by positivity) (by linarith)
  have e : 2 / ((65 : ℝ) + 64 * b - (1 + 64 * b)) = 1 / 32 := by ring_nf
  rw [e] at st
  have := mul_le_mul_of_nonneg_left st hK
  push_cast
  have e2 : (1 : ℝ) + 64 * ((b : ℝ) + 1) = 65 + 64 * b := by ring
  rw [e2]
  have e3 : K * (1 / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b))) =
      K / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b)) := by ring
  have e4 : K * (1 / 32 * (1 / Real.sqrt (1 + 64 * (b : ℝ)) - 1 / Real.sqrt (65 + 64 * b))) =
      K / 32 / Real.sqrt (1 + 64 * (b : ℝ)) - K / 32 / Real.sqrt (65 + 64 * b) := by ring
  linarith

theorem BY_bound : blockMaxSum (Ycoef aNB) 64 ≤ ((qv BY : ℚ) : ℝ) := by
  have hK := qYE_pos
  have h := bm64 (Ycoef aNB) yw_nonneg 0 (fun _ => 0) (fun b hb => absurd hb (Nat.not_lt_zero b))
    (fun b => qYE / ((65 : ℝ) + 64 * b) ^ 2) (fun b => by positivity)
    (fun b _ j h1 h2 => by
      have hj0 : j ≠ 0 := by omega
      refine (yw_env hj0).trans ?_
      apply div_le_div_of_nonneg_left hK.le (by positivity)
      have : (65 : ℝ) + 64 * b ≤ ((j.natAbs : ℕ) : ℝ) := by
        rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast (by omega : (0 : ℤ) < j))]
        exact_mod_cast h1
      have h0 : (0 : ℝ) ≤ (65 : ℝ) + 64 * b := by positivity
      nlinarith)
    (fun n => tail_sq64 hK.le 0 n)
  refine h.trans (le_of_eq ?_)
  unfold qYE
  rw [tl_qv_cast, tl_qv_cast]
  simp only [BY, Nat.mul_eq, Finset.range_zero, Finset.sum_empty, zero_add]
  push_cast
  ring

theorem list_range_sum (f : ℕ → ℕ) (n : ℕ) :
    (((List.range n).map f).sum : ℝ) = ∑ b ∈ range n, (f b : ℝ) := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.map_append, List.sum_append, Nat.cast_add, ih, sum_range_succ]; simp

theorem nat_div_succ (a m : ℕ) (hm : 0 < m) : (a : ℝ) / m ≤ ((a / m + 1 : ℕ) : ℝ) := by
  have h := Nat.lt_div_mul_add (a := a) hm
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  rw [div_le_iff₀ hm']
  have : (a : ℝ) < ((a / m : ℕ) : ℝ) * m + m := by exact_mod_cast h
  push_cast
  linarith

theorem BYS_bound :
    blockMaxSum (fun i => Real.sqrt |(i : ℝ)| * Ycoef aNB i) 64 ≤ ((qv BYS : ℚ) : ℝ) := by
  have hK := qYE_pos
  have hDp := tl_Dpos
  have hr : ∀ b, b < 16 → (rs16.getD b 1) ^ 2 ≤ 65 + 64 * b ∧ 1 ≤ rs16.getD b 1 := by decide +kernel
  have hpt : ∀ j : ℤ, 0 < j → Real.sqrt |(j : ℝ)| * Ycoef aNB j ≤ qYE / ((j : ℝ) * Real.sqrt j) := by
    intro j hj
    have hj0 : j ≠ 0 := by omega
    have hjr : (0 : ℝ) < j := by exact_mod_cast hj
    have e : ((j.natAbs : ℕ) : ℝ) = j := by
      rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos hjr]
    rw [abs_of_pos hjr]
    calc Real.sqrt (j : ℝ) * Ycoef aNB j ≤ Real.sqrt (j : ℝ) * (qYE / (j : ℝ) ^ 2) := by
          have := yw_env hj0; rw [e] at this
          exact mul_le_mul_of_nonneg_left this (Real.sqrt_nonneg _)
      _ = _ := sqrt_div_sq hjr
  have hmono : ∀ (b : ℕ) (j : ℤ), 65 + 64 * (b : ℤ) ≤ j →
      qYE / ((j : ℝ) * Real.sqrt j) ≤ qYE / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b)) := by
    intro b j h1
    have hy : (65 : ℝ) + 64 * b ≤ j := by exact_mod_cast h1
    have hb0 : (0 : ℝ) < (65 : ℝ) + 64 * b := by positivity
    apply div_le_div_of_nonneg_left hK.le (by positivity)
    exact mul_le_mul hy (Real.sqrt_le_sqrt hy) (Real.sqrt_nonneg _) (by linarith)
  have h := bm64 (fun i => Real.sqrt |(i : ℝ)| * Ycoef aNB i) (fun j => mul_nonneg (Real.sqrt_nonneg _)
      (yw_nonneg _)) 16
    (fun b => qYE * ((bysTerm b : ℕ) : ℝ) / (D : ℕ))
    (fun b hb j h1 h2 => by
      refine (hpt j (by omega)).trans ((hmono b j h1).trans ?_)
      obtain ⟨hr2, hr1⟩ := hr b hb
      set r := rs16.getD b 1 with hrdef
      set m : ℕ := 65 + 64 * b with hm
      have hmR : ((m : ℕ) : ℝ) = (65 : ℝ) + 64 * b := by rw [hm]; push_cast; ring
      have hr0 : (0 : ℝ) < r := by exact_mod_cast hr1
      have hrs : (r : ℝ) ≤ Real.sqrt ((65 : ℝ) + 64 * b) := by
        rw [← hmR]; apply Real.le_sqrt_of_sq_le; exact_mod_cast hr2
      have hm0 : (0 : ℝ) < (65 : ℝ) + 64 * b := by positivity
      have hmr : 0 < m * r := Nat.mul_pos (by omega) hr1
      have hdiv := nat_div_succ D (m * r) hmr
      have ebt : bysTerm b = D / (m * r) + 1 := by simp only [bysTerm, hm, hrdef]; rfl
      rw [ebt]
      calc qYE / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b))
          ≤ qYE / (((65 : ℝ) + 64 * b) * r) := by
            apply div_le_div_of_nonneg_left hK.le (by positivity)
            exact mul_le_mul_of_nonneg_left hrs hm0.le
        _ = qYE * (((D : ℕ) : ℝ) / ((m * r : ℕ) : ℝ)) / (D : ℕ) := by
            push_cast; rw [hmR]; field_simp
        _ ≤ qYE * (((D / (m * r) + 1 : ℕ) : ℕ) : ℝ) / (D : ℕ) := by
            apply div_le_div_of_nonneg_right _ hDp.le
            exact mul_le_mul_of_nonneg_left hdiv hK.le)
    (fun b => qYE / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b))) (fun b => by positivity)
    (fun b _ j h1 h2 => (hpt j (by omega)).trans (hmono b j h1))
    (fun n => tail_32_64 hK.le 16 n)
  refine h.trans ?_
  have ht : qYE / 32 / Real.sqrt (1 + 64 * ((16 : ℕ) : ℝ)) ≤ qYE * ((D / 1024 + 1 : ℕ) : ℝ) / (D : ℕ) := by
    have hs : (32 : ℝ) ≤ Real.sqrt (1 + 64 * ((16 : ℕ) : ℝ)) := by
      apply Real.le_sqrt_of_sq_le; norm_num
    have hd := nat_div_succ D 1024 (by norm_num)
    calc qYE / 32 / Real.sqrt (1 + 64 * ((16 : ℕ) : ℝ)) ≤ qYE / 32 / 32 := by
          apply div_le_div_of_nonneg_left (by positivity) (by norm_num) hs
      _ = qYE * (((D : ℕ) : ℝ) / ((1024 : ℕ) : ℝ)) / (D : ℕ) := by push_cast; field_simp; ring
      _ ≤ _ := by
          apply div_le_div_of_nonneg_right _ hDp.le
          exact mul_le_mul_of_nonneg_left hd hK.le
  have hv : ((qv BYS : ℚ) : ℝ) = qYE * (BYSn : ℝ) / (D : ℕ) := by
    unfold qYE
    rw [tl_qv_cast, tl_qv_cast]
    simp only [BYS, Nat.mul_eq]
    push_cast
    have : ((YE.2 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast YE2_pos.ne'
    field_simp
    try ring
  rw [hv]
  have hsum : (BYSn : ℝ) = ∑ b ∈ range 16, ((bysTerm b : ℕ) : ℝ) + ((D / 1024 + 1 : ℕ) : ℝ) := by
    simp only [BYSn, Nat.add_eq]
    rw [Nat.cast_add, list_range_sum]
    rfl
  rw [hsum, mul_add, add_div, Finset.mul_sum, Finset.sum_div]
  linarith

/-! ## The x side at `I = 64` from a round-6 table -/

section Table

variable {sq : List ℕ} {t : Tab69}

/-- `Σ_{j=65}^{4096} |coef j| ≤ (Σ xs.drop 64)/D` -/
theorem tl_sum65 (f : TailTab sq t) :
    ∑ j ∈ Ico (65 : ℕ) (65 + 4032), |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)| ≤
      ((t.xs.drop 64).sum : ℝ) / (D : ℕ) := by
  have hlen : (t.xs.drop 64).length = 4032 := by simp [f.len]
  have := sum_le_list (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (j : ℤ)|) _ tl_Dpos
    (t.xs.drop 64) 65 (fun i hi => by
      have hi' : i < 4032 := by rw [hlen] at hi; exact hi
      have hx := f.col (64 + i) (by rw [f.len]; omega)
      rw [List.getElem_drop]
      simpa [show 1 + (64 + i) = 65 + i by ring] using hx)
  rw [hlen] at this
  exact this

theorem tab_up64 (f : TailTab sq t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    2 * ∑' j : ℕ, |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((64 : ℤ) + 1 + (j : ℤ))| ≤
      ((qv (up64U t) : ℚ) : ℝ) := by
  set c : ℤ → ℝ := fun n => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) n| with hc
  have hK := tl_Kt_nonneg t
  have hc0 : ∀ n, 0 ≤ c n := fun n => abs_nonneg _
  have henv : ∀ n : ℤ, n ≠ 0 → c n ≤ Kt t / ((n.natAbs : ℕ) : ℝ) ^ 2 := fun n hn => tl_Kt_env t hhn hhd hn
  have hS := tl_sum65 f
  have hup : ∑' j : ℕ, c ((64 : ℤ) + 1 + (j : ℤ)) ≤ ((t.xs.drop 64).sum : ℝ) / (D : ℕ) + Kt t / 4096 := by
    apply Real.tsum_le_of_sum_range_le (fun j => hc0 _)
    intro n
    have e : ∑ j ∈ range n, c ((64 : ℤ) + 1 + (j : ℤ)) = ∑ k ∈ Ico (65 : ℕ) (65 + n), c (k : ℤ) := by
      rw [Finset.sum_Ico_eq_sum_range]
      apply Finset.sum_congr (by simp) (fun j _ => by push_cast; ring_nf)
    rw [e]
    have hsplit : ∀ k : ℕ, c (k : ℤ) ≤ (if k ≤ 4096 then c (k : ℤ) else 0) +
        (if 4096 < k then Kt t / (k : ℝ) ^ 2 else 0) := by
      intro k
      by_cases hk : k ≤ 4096
      · rw [if_pos hk, if_neg (by omega), add_zero]
      · rw [if_neg hk, if_pos (by omega), zero_add]
        have := henv (k : ℤ) (by exact_mod_cast (by omega : k ≠ 0))
        simpa using this
    calc ∑ k ∈ Ico (65 : ℕ) (65 + n), c (k : ℤ)
        ≤ ∑ k ∈ Ico (65 : ℕ) (65 + n), ((if k ≤ 4096 then c (k : ℤ) else 0) +
            (if 4096 < k then Kt t / (k : ℝ) ^ 2 else 0)) := Finset.sum_le_sum (fun k _ => hsplit k)
      _ = ∑ k ∈ Ico (65 : ℕ) (65 + n), (if k ≤ 4096 then c (k : ℤ) else 0) +
            ∑ k ∈ Ico (65 : ℕ) (65 + n), (if 4096 < k then Kt t / (k : ℝ) ^ 2 else 0) := Finset.sum_add_distrib
      _ ≤ ((t.xs.drop 64).sum : ℝ) / (D : ℕ) + Kt t / 4096 := by
          apply add_le_add
          · rw [← Finset.sum_filter]
            refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun k _ _ => hc0 _)) hS
            intro k hk; simp only [Finset.mem_filter, Finset.mem_Ico] at hk ⊢; omega
          · have := tl_tele2 hK 4096 (by norm_num) (Ico (65 : ℕ) (65 + n)); push_cast at this; exact this
  refine (mul_le_mul_of_nonneg_left hup (by norm_num)).trans (le_of_eq ?_)
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  rw [tl_qv_cast]
  simp only [up64U, ipi2, qadd, qmul, Kt, eM, eA]
  push_cast
  field_simp
  try ring

/-- a 64-block point lies in one of the two 32-blocks `2b+1`, `2b+2` -/
theorem block_split (b : ℕ) (j : ℤ) (h1 : 65 + 64 * (b : ℤ) ≤ j) (h2 : j ≤ 128 + 64 * (b : ℤ)) :
    (33 + 32 * ((2 * b + 1 : ℕ) : ℤ) ≤ j ∧ j ≤ 64 + 32 * ((2 * b + 1 : ℕ) : ℤ)) ∨
    (33 + 32 * ((2 * b + 2 : ℕ) : ℤ) ≤ j ∧ j ≤ 64 + 32 * ((2 * b + 2 : ℕ) : ℤ)) := by
  push_cast; omega

theorem tab_bm64 (f : TailTab sq t) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    blockMaxSum (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) 64 ≤ ((qv (bm64U t) : ℚ) : ℝ) := by
  have hK := tl_Kt_nonneg t
  have hpt : ∀ b' : ℕ, b' < 127 → ∀ j : ℤ, 33 + 32 * (b' : ℤ) ≤ j → j ≤ 64 + 32 * (b' : ℤ) →
      |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j| ≤ ((t.bm[b']! : ℕ) : ℝ) / (D : ℕ) := by
    intro b' hb j h1 h2
    obtain ⟨i, hi, rfl, hidx⟩ := tl_block_pt f b' hb j h1 h2
    have hc := f.col (32 + 32 * b' + i) hidx
    have hbm := f.bm b' i hb hi
    rw [getElem!_pos t.xs _ hidx] at hbm
    exact hc.trans (div_le_div_of_nonneg_right (by exact_mod_cast hbm) tl_Dpos.le)
  have h := bm64 (fun j => |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) (fun j => abs_nonneg _) 63
    (fun b => ((max (t.bm[2 * b + 1]!) (t.bm[2 * b + 2]!) : ℕ) : ℝ) / (D : ℕ))
    (fun b hb j h1 h2 => by
      rcases block_split b j h1 h2 with ⟨a1, a2⟩ | ⟨a1, a2⟩
      · refine (hpt (2 * b + 1) (by omega) j a1 a2).trans (div_le_div_of_nonneg_right ?_ tl_Dpos.le)
        exact_mod_cast le_max_left _ _
      · refine (hpt (2 * b + 2) (by omega) j a1 a2).trans (div_le_div_of_nonneg_right ?_ tl_Dpos.le)
        exact_mod_cast le_max_right _ _)
    (fun b => Kt t / ((65 : ℝ) + 64 * b) ^ 2) (fun b => by positivity)
    (fun b hb j h1 h2 => by
      have hj0 : j ≠ 0 := by omega
      have he := tl_Kt_env t hhn hhd hj0
      refine he.trans ?_
      apply div_le_div_of_nonneg_left hK (by positivity)
      have : (65 : ℝ) + 64 * b ≤ ((j.natAbs : ℕ) : ℝ) := by
        rw [Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast (by omega : (0 : ℤ) < j))]
        exact_mod_cast h1
      have h0 : (0 : ℝ) ≤ (65 : ℝ) + 64 * b := by positivity
      nlinarith)
    (fun n => tail_sq64 hK 63 n)
  refine h.trans (le_of_eq ?_)
  have hs : ∑ b ∈ range 63, ((max (t.bm[2 * b + 1]!) (t.bm[2 * b + 2]!) : ℕ) : ℝ) / (D : ℕ) =
      (sbm64 t : ℝ) / (D : ℕ) := by
    rw [← Finset.sum_div, sbm64, list_range_sum]
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  rw [hs, tl_qv_cast]
  simp only [bm64U, ipi2, qadd, qmul, Kt, eM, eA]
  push_cast
  field_simp
  ring

theorem tab_bms64 (f : TailTab sq t) (hsq : sqOK sq = true) (hhn : 0 < t.hn) (hhd : 0 < t.hd) :
    blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|) 64 ≤
      ((qv (bms64U t) : ℚ) : ℝ) := by
  unfold sqOK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hl, hsqa⟩ := hsq
  rw [lenN_eq] at hl
  have hK := tl_Kt_nonneg t
  have hDp := tl_Dpos
  have hpt : ∀ b' : ℕ, b' < 127 → ∀ j : ℤ, 33 + 32 * (b' : ℤ) ≤ j → j ≤ 64 + 32 * (b' : ℤ) →
      Real.sqrt |(j : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j| ≤
        ((t.bms[b']! : ℕ) : ℝ) / ((D : ℕ) * (D : ℕ)) := by
    intro b hb j h1 h2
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
      _ ≤ _ := div_le_div_of_nonneg_right (by exact_mod_cast hbms) (by positivity)
  have h := bm64 (fun j => Real.sqrt |(j : ℝ)| * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|)
    (fun j => by positivity) 63
    (fun b => ((max (t.bms[2 * b + 1]!) (t.bms[2 * b + 2]!) : ℕ) : ℝ) / ((D : ℕ) * (D : ℕ)))
    (fun b hb j h1 h2 => by
      rcases block_split b j h1 h2 with ⟨a1, a2⟩ | ⟨a1, a2⟩
      · refine (hpt (2 * b + 1) (by omega) j a1 a2).trans (div_le_div_of_nonneg_right ?_ (by positivity))
        exact_mod_cast le_max_left _ _
      · refine (hpt (2 * b + 2) (by omega) j a1 a2).trans (div_le_div_of_nonneg_right ?_ (by positivity))
        exact_mod_cast le_max_right _ _)
    (fun b => Kt t / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b))) (fun b => by positivity)
    (fun b hb j h1 h2 => by
      have hj0 : j ≠ 0 := by omega
      have he := tl_Kt_env t hhn hhd hj0
      have hjpos : (0 : ℤ) < j := by omega
      have habs : |(j : ℝ)| = ((j.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
      rw [habs]
      set y : ℝ := ((j.natAbs : ℕ) : ℝ) with hy
      have hy33 : (65 : ℝ) + 64 * b ≤ y := by
        rw [hy, Nat.cast_natAbs, Int.cast_abs, abs_of_pos (by exact_mod_cast hjpos)]
        exact_mod_cast h1
      have hb0 : (0 : ℝ) < (65 : ℝ) + 64 * b := by positivity
      have hy0 : 0 < y := by linarith
      calc Real.sqrt y * |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) j|
          ≤ Real.sqrt y * (Kt t / y ^ 2) := mul_le_mul_of_nonneg_left he (Real.sqrt_nonneg _)
        _ = Kt t / (y * Real.sqrt y) := sqrt_div_sq hy0
        _ ≤ Kt t / (((65 : ℝ) + 64 * b) * Real.sqrt ((65 : ℝ) + 64 * b)) := by
            apply div_le_div_of_nonneg_left hK (by positivity)
            exact mul_le_mul hy33 (Real.sqrt_le_sqrt hy33) (Real.sqrt_nonneg _) hy0.le)
    (fun n => tail_32_64 hK 63 n)
  refine h.trans ?_
  have hs : ∑ b ∈ range 63, ((max (t.bms[2 * b + 1]!) (t.bms[2 * b + 2]!) : ℕ) : ℝ) / ((D : ℕ) * (D : ℕ)) =
      (sbms64 t : ℝ) / ((D : ℕ) * (D : ℕ)) := by
    rw [← Finset.sum_div, sbms64, list_range_sum]
  have ht : Kt t / 32 / Real.sqrt (1 + 64 * ((63 : ℕ) : ℝ)) ≤ Kt t / 2016 := by
    have h63 : (63 : ℝ) ≤ Real.sqrt (1 + 64 * ((63 : ℕ) : ℝ)) := by
      apply Real.le_sqrt_of_sq_le; norm_num
    rw [div_div]
    apply div_le_div_of_nonneg_left hK (by norm_num)
    linarith
  have hn' : (t.hn : ℝ) ≠ 0 := by exact_mod_cast hhn.ne'
  have hd' : (t.hd : ℝ) ≠ 0 := by exact_mod_cast hhd.ne'
  have hD : ((D : ℕ) : ℝ) ≠ 0 := tl_Dpos.ne'
  have hpl : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
  have hv : ((qv (bms64U t) : ℚ) : ℝ) = (sbms64 t : ℝ) / ((D : ℕ) * (D : ℕ)) + Kt t / 2016 := by
    rw [tl_qv_cast]
    simp only [bms64U, ipi2, qadd, qmul, Kt, eM, eA]
    push_cast
    generalize ((D : ℕ) : ℝ) = d at hD ⊢
    generalize ((piDen : ℕ) : ℝ) = pd
    generalize ((piLoN : ℕ) : ℝ) = pl at hpl ⊢
    generalize ((sbms64 t : ℕ) : ℝ) = sb
    field_simp
    try ring
  rw [hv, ← hs]
  linarith

end Table

/-! ## The out conjunct -/

theorem bms_nonneg (f : ℤ → ℝ) (hf : ∀ j, 0 ≤ f j) (I : ℕ) : 0 ≤ blockMaxSum f I :=
  tsum_nonneg (fun b => Real.iSup_nonneg (fun j => hf _))

theorem mm {a b c d : ℝ} (h1 : a ≤ b) (h2 : c ≤ d) (ha : 0 ≤ a) (hc : 0 ≤ c) : a * c ≤ b * d :=
  mul_le_mul h1 h2 hc (ha.trans h1)

theorem out_NB {x : ℤ → ℝ} (hx : EvenW x) {Z₀ : ℕ} (hZ0 : 0 < Z₀) {A1 V3 UX HX UP BX BXS : ℝ}
    (hA1 : (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) ≤ A1) (hV3 : ((64 : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ V3)
    (hUX : ∑' j : ℤ, (if j = 0 then 0 else x j) ≤ UX)
    (hHX : ∑' j : ℤ, (if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j) ≤ HX)
    (hUP : 2 * ∑' j : ℕ, x ((64 : ℤ) + 1 + j) ≤ UP) (hBX : blockMaxSum x 64 ≤ BX)
    (hBXS : blockMaxSum (fun j => Real.sqrt |(j : ℝ)| * x j) 64 ≤ BXS) {Z : ℕ} {R : ℤ} (hZ : Z₀ ≤ Z)
    (hR : IsCoprime R (Z : ℤ)) :
    outExG x (Ycoef aNB) Z₀ 64 Z R ≤
      (2 * A1 * (2 * BX * ((qv KY : ℚ) : ℝ) + 2 * BXS * ((qv VY : ℚ) : ℝ)) + V3 * UP * ((qv VY : ℚ) : ℝ)) +
      (2 * A1 * (2 * ((qv BY : ℚ) : ℝ) * HX + 2 * ((qv BYS : ℚ) : ℝ) * UX) + V3 * ((qv VP : ℚ) : ℝ) * UX) := by
  have h := out_le_G x (Ycoef aNB) hx (yw_evenW aNB_pos aNB_lt) 64 (by norm_num) hZ hZ0 hR
  dsimp only at h
  refine h.trans ?_
  obtain ⟨hx0, -, -, -⟩ := hx
  -- non-negativity of every actual quantity
  have hA0 : 0 ≤ (Z₀ : ℝ) ^ (-(1 / 4 : ℝ)) := Real.rpow_nonneg (Nat.cast_nonneg _) _
  have hV0 : 0 ≤ ((64 : ℝ) ^ 3 / (4 * (Z₀ : ℝ) ^ 2)) ^ (1 / 6 : ℝ) := Real.rpow_nonneg (by positivity) _
  have bx0 := bms_nonneg x hx0 64
  have bxs0 := bms_nonneg (fun j => Real.sqrt |(j : ℝ)| * x j) (fun j => mul_nonneg (Real.sqrt_nonneg _) (hx0 j)) 64
  have by0 := bms_nonneg (Ycoef aNB) yw_nonneg 64
  have bys0 := bms_nonneg (fun i => Real.sqrt |(i : ℝ)| * Ycoef aNB i)
    (fun j => mul_nonneg (Real.sqrt_nonneg _) (yw_nonneg j)) 64
  have ux0 : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else x j) :=
    tsum_nonneg (fun j => by split_ifs; exacts [le_refl 0, hx0 j])
  have hx0' : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else Real.sqrt |(j : ℝ)| * x j) :=
    tsum_nonneg (fun j => by split_ifs; exacts [le_refl 0, mul_nonneg (Real.sqrt_nonneg _) (hx0 j)])
  have ky0 : 0 ≤ ∑' i : ℤ, (if i = 0 then 0 else Real.sqrt |(i : ℝ)| * Ycoef aNB i) :=
    tsum_nonneg (fun j => by split_ifs; exacts [le_refl 0, mul_nonneg (Real.sqrt_nonneg _) (yw_nonneg j)])
  have up0 : 0 ≤ 2 * ∑' j : ℕ, x ((64 : ℕ) + 1 + j) :=
    mul_nonneg (by norm_num) (tsum_nonneg (fun j : ℕ => hx0 (((64 : ℕ) : ℤ) + 1 + j)))
  have vp0 : 0 ≤ 2 * ∑' i : ℕ, Ycoef aNB ((64 : ℕ) + 1 + i) :=
    mul_nonneg (by norm_num) (tsum_nonneg (fun j : ℕ => yw_nonneg (((64 : ℕ) : ℤ) + 1 + j)))
  have hVY : ∑' i : ℤ, (if i = 0 then 0 else Ycoef aNB i) = ((qv VY : ℚ) : ℝ) := by
    rw [yw_tsum_ne0, VY_eq]
  have vy0 : 0 ≤ ((qv VY : ℚ) : ℝ) := by rw [VY_eq, aNB_eq]; norm_num
  have hKY := KY_bound
  have hVP := VP_bound
  have hBY := BY_bound
  have hBYS := BYS_bound
  have hUP' : 2 * ∑' j : ℕ, x ((64 : ℕ) + 1 + j) ≤ UP := by exact_mod_cast hUP
  have hVP' : 2 * ∑' i : ℕ, Ycoef aNB ((64 : ℕ) + 1 + i) ≤ ((qv VP : ℚ) : ℝ) := by exact_mod_cast hVP
  rw [hVY]
  apply add_le_add
  · apply add_le_add
    · apply mm (by linarith) (add_le_add (mm (by linarith) hKY (by linarith) ky0)
        (mm (by linarith) le_rfl (by linarith) vy0)) (by linarith) (by positivity)
    · exact mm (mm hV3 hUP' hV0 up0) le_rfl (mul_nonneg hV0 up0) vy0
  · apply add_le_add
    · apply mm (by linarith) (add_le_add (mm (by linarith) hHX (by linarith) hx0')
        (mm (by linarith) hUX (by linarith) ux0)) (by linarith) (by positivity)
    · exact mm (mm hV3 hVP' hV0 vp0) hUX (mul_nonneg hV0 vp0) ux0

/-! ## The axis conjunct -/

theorem axisG_summable {x : ℤ → ℝ} (hx : EvenW x) {Z₀ : ℝ} (hZ0 : 0 < Z₀) (s : ℝ) :
    Summable (fun j : ℤ => if j = 0 then 0 else x j * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) := by
  obtain ⟨hx0, -, hxs, hxq⟩ := hx
  have hs := (hxs.mul_left |s|).add (hxq.mul_left (1 / Real.sqrt Z₀))
  refine Summable.of_nonneg_of_le (fun j => ?_) (fun j => ?_) hs
  · split_ifs
    · exact le_refl 0
    · exact mul_nonneg (hx0 j) (le_max_left _ _)
  · split_ifs
    · exact add_nonneg (mul_nonneg (abs_nonneg _) (hx0 j))
        (mul_nonneg (by positivity) (mul_nonneg (Real.sqrt_nonneg _) (hx0 j)))
    · have h1 : max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) ≤ |s| + Real.sqrt |(j : ℝ)| / Real.sqrt Z₀ := by
        rw [Real.sqrt_div' _ hZ0.le]
        have := neg_abs_le s
        have : 0 ≤ Real.sqrt |(j : ℝ)| / Real.sqrt Z₀ := by positivity
        apply max_le <;> linarith [abs_nonneg s]
      calc x j * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) ≤ x j * (|s| + Real.sqrt |(j : ℝ)| / Real.sqrt Z₀) :=
            mul_le_mul_of_nonneg_left h1 (hx0 j)
        _ = |s| * x j + 1 / Real.sqrt Z₀ * (Real.sqrt |(j : ℝ)| * x j) := by ring

/-- round 6's `axis_le'` for `EvenW` weights (builder H's type) -/
theorem axis_le_G {Z Z₀ : ℕ} {R : ℤ} (x y : ℤ → ℝ) (hx : EvenW x) (hy : EvenW y) (hZ : Z₀ ≤ Z) (hZ0 : 0 < Z₀)
    (hR : IsCoprime R (Z : ℤ)) (s : ℝ) :
    axisExG x y s Z R ≤
      y 0 * ∑' j : ℤ, (if j = 0 then 0 else x j * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) +
      x 0 * ∑' i : ℤ, (if i = 0 then 0 else y i * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s)) := by
  have hZ0' : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hZpos : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have hZZ : (Z₀ : ℝ) ≤ Z := by exact_mod_cast hZ
  have hx0 := hx.1
  have hy0 := hy.1
  set aj : ℤ → ℝ := fun j => if j = 0 then 0 else x j * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) with haj
  set bi : ℤ → ℝ := fun i => if i = 0 then 0 else y i * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s) with hbi
  have haS : Summable aj := axisG_summable hx hZ0' s
  have hbS : Summable bi := axisG_summable hy hZ0' s
  set F : ℤ × ℤ → ℝ := fun ij =>
    if ij ≠ 0 ∧ (ij.1 = 0 ∨ ij.2 = 0) then wtG x y ij * max 0 (alpha Z R ij - s) else 0 with hF
  set G1 : ℤ × ℤ → ℝ := fun ij => if ij.1 = 0 then y 0 * aj ij.2 else 0 with hG1
  set G2 : ℤ × ℤ → ℝ := fun ij => if ij.2 = 0 then x 0 * bi ij.1 else 0 with hG2
  have ginj1 : Function.Injective (fun j : ℤ => ((0 : ℤ), j)) := fun a b h => by simpa using h
  have ginj2 : Function.Injective (fun i : ℤ => (i, (0 : ℤ))) := fun a b h => by simpa using h
  have hsup1 : ∀ ij ∉ Set.range (fun j : ℤ => ((0 : ℤ), j)), G1 ij = 0 := by
    intro ij hij
    have : ij.1 ≠ 0 := fun h0 => hij ⟨ij.2, by ext <;> simp [h0]⟩
    simp [hG1, this]
  have hsup2 : ∀ ij ∉ Set.range (fun i : ℤ => (i, (0 : ℤ))), G2 ij = 0 := by
    intro ij hij
    have : ij.2 ≠ 0 := fun h0 => hij ⟨ij.1, by ext <;> simp [h0]⟩
    simp [hG2, this]
  have hc1 : G1 ∘ (fun j : ℤ => ((0 : ℤ), j)) = fun j => y 0 * aj j := by
    funext j; simp [hG1]
  have hc2 : G2 ∘ (fun i : ℤ => (i, (0 : ℤ))) = fun i => x 0 * bi i := by
    funext i; simp [hG2]
  have hG1S : Summable G1 := by
    rw [← Function.Injective.summable_iff ginj1 hsup1, hc1]; exact haS.mul_left _
  have hG2S : Summable G2 := by
    rw [← Function.Injective.summable_iff ginj2 hsup2, hc2]; exact hbS.mul_left _
  have hG1t : ∑' ij, G1 ij = y 0 * ∑' j, aj j := by
    rw [← Function.Injective.tsum_eq ginj1 (fun ij hij => by_contra fun h => hij (hsup1 ij h))]
    rw [← tsum_mul_left]; rfl
  have hG2t : ∑' ij, G2 ij = x 0 * ∑' i, bi i := by
    rw [← Function.Injective.tsum_eq ginj2 (fun ij hij => by_contra fun h => hij (hsup2 ij h))]
    rw [← tsum_mul_left]; rfl
  have hF0 : ∀ ij, 0 ≤ F ij := fun ij => by
    simp only [hF]; split_ifs
    · unfold wtG; exact mul_nonneg (mul_nonneg (hy0 _) (hx0 _)) (le_max_left _ _)
    · exact le_refl 0
  have hFG : ∀ ij, F ij ≤ G1 ij + G2 ij := by
    rintro ⟨i, j⟩
    simp only [hF, hG1, hG2]
    by_cases hi : i = 0 <;> by_cases hj : j = 0
    · subst hi; subst hj; simp [haj, hbi]
    · subst hi
      have hne : ((0 : ℤ), j) ≠ 0 := fun h => hj (by simpa using congrArg Prod.snd h)
      rw [if_pos ⟨hne, Or.inl rfl⟩, if_pos rfl, if_neg hj, add_zero]
      simp only [haj, if_neg hj]
      unfold wtG alpha
      have hax := (axis_den hZpos hR hj).1
      have hal : 1 / Real.sqrt (rN Z R 0 j) ≤ Real.sqrt (|(j : ℝ)| / Z₀) :=
        alpha_le_of hZ0' (le_trans hZZ hax)
      have := max_le_max (le_refl (0 : ℝ)) (sub_le_sub_right hal s)
      calc y 0 * x j * max 0 (1 / Real.sqrt (rN Z R 0 j) - s)
          ≤ y 0 * x j * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) :=
            mul_le_mul_of_nonneg_left this (mul_nonneg (hy0 _) (hx0 _))
        _ = _ := by ring
    · subst hj
      have hne : (i, (0 : ℤ)) ≠ 0 := fun h => hi (by simpa using congrArg Prod.fst h)
      rw [if_pos ⟨hne, Or.inr rfl⟩, if_neg hi, if_pos rfl, zero_add]
      simp only [hbi, if_neg hi]
      unfold wtG alpha
      have hax := (axis_den hZpos hR hi).2
      have hal : 1 / Real.sqrt (rN Z R i 0) ≤ Real.sqrt (|(i : ℝ)| / Z₀) :=
        alpha_le_of hZ0' (le_trans hZZ hax)
      have := max_le_max (le_refl (0 : ℝ)) (sub_le_sub_right hal s)
      calc y i * x 0 * max 0 (1 / Real.sqrt (rN Z R i 0) - s)
          ≤ y i * x 0 * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s) :=
            mul_le_mul_of_nonneg_left this (mul_nonneg (hy0 _) (hx0 _))
        _ = _ := by ring
    · rw [if_neg (by tauto), if_neg hi, if_neg hj, add_zero]
  have hFS : Summable F := Summable.of_nonneg_of_le hF0 hFG (hG1S.add hG2S)
  calc axisExG x y s Z R = ∑' ij, F ij := rfl
    _ ≤ ∑' ij, (G1 ij + G2 ij) := Summable.tsum_le_tsum hFG hFS (hG1S.add hG2S)
    _ = ∑' ij, G1 ij + ∑' ij, G2 ij := Summable.tsum_add hG1S hG2S
    _ = _ := by rw [hG1t, hG2t]

/-- the y-side of the axis sum in closed form: terms with `|i| ≤ N0 ≤ s²Z₀` vanish -/
theorem axisY_NB {Z₀ N0 : ℕ} (hZ0 : 0 < Z₀) {s q : ℝ} (hs : 0 ≤ s) (hN : (N0 : ℝ) ≤ s ^ 2 * Z₀) (hq : 0 ≤ q)
    (hq1 : 1 ≤ q ^ 2 * (((N0 : ℝ) + 1) * Z₀)) :
    ∑' i : ℤ, (if i = 0 then 0 else Ycoef aNB i * max 0 (Real.sqrt (|(i : ℝ)| / Z₀) - s)) ≤ 6 * qYE * q := by
  have hK := qYE_pos
  have hZ0' : (0 : ℝ) < Z₀ := by exact_mod_cast hZ0
  have hsZ : 0 < Real.sqrt (Z₀ : ℝ) := Real.sqrt_pos.mpr hZ0'
  set c : ℝ := qYE / Real.sqrt Z₀ with hc
  have hc0 : 0 ≤ c := by positivity
  have h := int_tail (φ := fun k => if N0 < k then c * (1 / ((k : ℝ) * Real.sqrt k)) else 0)
    (fun k => by split_ifs <;> positivity) (C := c * (if N0 = 0 then 3 else 2 / Real.sqrt N0))
    (by have := tele32_le N0; have : (0 : ℝ) ≤ 3 / Real.sqrt ((N0 : ℝ) + 1) := by positivity
        split_ifs <;> positivity)
    (fun T => by
      have := tele32 N0 T
      calc ∑ k ∈ T, (if N0 < k then c * (1 / ((k : ℝ) * Real.sqrt k)) else 0)
          = c * ∑ k ∈ T, (if N0 < k then 1 / ((k : ℝ) * Real.sqrt k) else 0) := by
            rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro k _; split_ifs <;> simp
        _ ≤ _ := mul_le_mul_of_nonneg_left this hc0)
    (fun n => if n = 0 then 0 else Ycoef aNB n * max 0 (Real.sqrt (|(n : ℝ)| / Z₀) - s))
    (fun n => by
      by_cases h0 : n = 0
      · subst h0; simp
      · simp only [if_neg h0]
        have habs : |(n : ℝ)| = ((n.natAbs : ℕ) : ℝ) := by rw [Nat.cast_natAbs, Int.cast_abs]
        rw [habs]
        by_cases hk : N0 < n.natAbs
        · rw [if_pos hk]
          have hm : 0 < n.natAbs := Int.natAbs_pos.mpr h0
          have hm' : (0 : ℝ) < (n.natAbs : ℝ) := by exact_mod_cast hm
          have hmax : max 0 (Real.sqrt (((n.natAbs : ℕ) : ℝ) / Z₀) - s) ≤
              Real.sqrt ((n.natAbs : ℕ) : ℝ) / Real.sqrt Z₀ := by
            rw [Real.sqrt_div' _ hZ0'.le]
            apply max_le (by positivity); linarith
          calc Ycoef aNB n * max 0 (Real.sqrt (((n.natAbs : ℕ) : ℝ) / Z₀) - s)
              ≤ (qYE / ((n.natAbs : ℕ) : ℝ) ^ 2) * (Real.sqrt ((n.natAbs : ℕ) : ℝ) / Real.sqrt Z₀) :=
                mm (yw_env h0) hmax (yw_nonneg n) (le_max_left _ _)
            _ = c * (Real.sqrt ((n.natAbs : ℕ) : ℝ) * (1 / ((n.natAbs : ℕ) : ℝ) ^ 2)) := by
                rw [hc]; ring
            _ = c * (1 / (((n.natAbs : ℕ) : ℝ) * Real.sqrt ((n.natAbs : ℕ) : ℝ))) := by
                rw [sqrt_div_sq hm']
        · rw [if_neg hk]
          have hle : ((n.natAbs : ℕ) : ℝ) ≤ s ^ 2 * Z₀ := le_trans (by exact_mod_cast (not_lt.mp hk)) hN
          have hsq : Real.sqrt (((n.natAbs : ℕ) : ℝ) / Z₀) ≤ s := by
            have h1 : ((n.natAbs : ℕ) : ℝ) / Z₀ ≤ s ^ 2 := by rw [div_le_iff₀ hZ0']; exact hle
            calc Real.sqrt (((n.natAbs : ℕ) : ℝ) / Z₀) ≤ Real.sqrt (s ^ 2) := Real.sqrt_le_sqrt h1
              _ = s := Real.sqrt_sq hs
          rw [max_eq_left (by linarith), mul_zero])
  refine h.trans ?_
  have hG := tele32_le N0
  have hX : 0 < ((N0 : ℝ) + 1) * Z₀ := by positivity
  have hqX : 1 / (Real.sqrt ((N0 : ℝ) + 1) * Real.sqrt Z₀) ≤ q := by
    rw [← Real.sqrt_mul (by positivity), div_le_iff₀ (Real.sqrt_pos.mpr hX)]
    have e := Real.sq_sqrt hX.le
    have h0 : 0 ≤ q * Real.sqrt (((N0 : ℝ) + 1) * Z₀) := mul_nonneg hq (Real.sqrt_nonneg _)
    nlinarith [sq_nonneg (q * Real.sqrt (((N0 : ℝ) + 1) * Z₀) - 1)]
  have hN1 : 0 < Real.sqrt ((N0 : ℝ) + 1) := Real.sqrt_pos.mpr (by positivity)
  calc 2 * (c * (if N0 = 0 then 3 else 2 / Real.sqrt N0)) ≤ 2 * (c * (3 / Real.sqrt ((N0 : ℝ) + 1))) := by
        have := mul_le_mul_of_nonneg_left hG hc0; linarith
    _ = 6 * qYE * (1 / (Real.sqrt ((N0 : ℝ) + 1) * Real.sqrt Z₀)) := by rw [hc]; field_simp; ring
    _ ≤ 6 * qYE * q := mul_le_mul_of_nonneg_left hqX (by positivity)

end F12S.R8.NY
