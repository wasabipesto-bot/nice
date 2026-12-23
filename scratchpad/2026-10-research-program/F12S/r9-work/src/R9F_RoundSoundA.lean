import R9Defs
import R8SCheckSoundC
import R9F_Round

/-!
# Round 9, leg L9: soundness of the round checker, part A (`R9F_RoundSoundA`), builder M

The decoding `l9_toRound : l9_Rd → Round62`, the list lemmas of `R9F_Round` (`l9_get`, `l9_find`, the columns,
`l9_rng`, the loops), the bound `line7 L N (√gcd(·, r)) ≤ l9_S L N (l9_T sq r 1 col)` and the soundness of one
direction (`l9_dirOK_sound`).
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R6.Enc F12S.R8.S.C55

/-! ## Decoding -/

def l9_toDir (e : ℕ × ℕ × ℕ × ℕ) : Dir62 := ⟨e.1, e.2.1, e.2.2.1, e.2.2.2⟩

/-- the round a checked encoding stands for -/
def l9_toRound (d : l9_Rd) : Round62 := ⟨d.D2, (d.mn : ℚ) / d.md, d.dirs.map l9_toDir⟩

theorem l9_find_spec (L N : ℕ) : ∀ dirs : List (ℕ × ℕ × ℕ × ℕ),
    (((dirs.map l9_toDir).find? (fun e : Dir62 => e.L = L ∧ e.N = N)).getD ⟨L, N, 0, 0⟩).cap = (l9_find L N dirs).1 ∧
    (((dirs.map l9_toDir).find? (fun e : Dir62 => e.L = L ∧ e.N = N)).getD ⟨L, N, 0, 0⟩).rmax = (l9_find L N dirs).2
  | [] => by simp [l9_find]
  | e :: l => by
    obtain ⟨a, b, c, d⟩ := e
    have ih := l9_find_spec L N l
    by_cases h : a = L ∧ b = N
    · obtain ⟨rfl, rfl⟩ := h
      simp [l9_toDir, l9_find]
    · have hb : (Nat.beq a L && Nat.beq b N) = false := by
        cases h1 : Nat.beq a L <;> cases h2 : Nat.beq b N <;> simp_all [Nat.beq_eq]
      have hd : decide (a = L ∧ b = N) = false := decide_eq_false h
      simp only [List.map_cons, List.find?_cons, l9_toDir, l9_find, hb, Bool.cond_false, hd]
      exact ih

/-! ## Lists -/

theorem l9_get_eq : ∀ (l : List ℕ) (n : ℕ) (h : n < l.length), l9_get l n = l[n]
  | [], n, h => by simp at h
  | a :: l, 0, h => rfl
  | a :: l, n + 1, h => by
    simp only [l9_get, List.getElem_cons_succ]
    exact l9_get_eq l n (by simp at h; omega)

theorem l9_w2_eq : w2 = ((7 : ℕ) : ℝ) / ((100 : ℕ) : ℝ) := by unfold w2; norm_num
theorem l9_h2_eq : h2 = ((29999 : ℕ) : ℝ) / ((1000000 : ℕ) : ℝ) := by unfold h2; norm_num

theorem l9_aTL_eq : aTL = 999999998 / 2000000000 := by unfold aTL; norm_num

theorem l9_YTL_le : YTL ≤ vR l9_YU := by
  unfold YTL l9_YU
  rw [vR_qm]
  have hp : π ^ 2 ≠ 0 := by positivity
  have e : 1 / (2 * π ^ 2 * aTL ^ 2) = 1 / π ^ 2 * vR (2000000000000000000, Nat.mul 999999998 999999998) := by
    unfold vR; simp only [eM]; rw [l9_aTL_eq]; push_cast; field_simp; ring
  rw [e]; exact mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)

theorem l9_colAux_sound (N : ℕ) (hN : 1 ≤ N) : ∀ (l : List ℕ) (k0 : ℕ), 1 ≤ k0 → l9_colAux N k0 l = true →
    ∀ i (hi : i < l.length), F12S.R8.S.xc w2 h2 ((k0 + i) * N) ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro k0 _ _ i hi; simp at hi
  | cons a l ih =>
    intro k0 hk0 h i hi
    simp only [l9_colAux, Bool.and_eq_true, Nat.ble_eq, eM, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      rw [xc_eq, l9_w2_eq, l9_h2_eq]
      have hj : 0 < k0 * N := Nat.mul_pos (by omega) (by omega)
      refine (coefU_le 7 100 29999 1000000 (k0 * N) (by norm_num) (by norm_num) (by norm_num) hj).trans ?_
      have Dp := Dr_pos
      have k : ((coefU 7 100 29999 1000000 (k0 * N) : ℕ) : ℝ) ≤ (a : ℝ) * (D : ℕ) := by exact_mod_cast h.1
      rw [div_le_div_iff₀ (by positivity) Dp]
      nlinarith
    | succ i =>
      have := ih (k0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show k0 + 1 + i = k0 + (i + 1) by ring] using this

theorem l9_rng_sound (f : ℕ → Bool) (lo : ℕ) : ∀ n, l9_rng f lo n = true → ∀ i, 1 ≤ i → i ≤ n → f (lo + i) = true
  | 0, _, i, h1, h2 => by omega
  | n + 1, h, i, h1, h2 => by
    simp only [l9_rng, Bool.and_eq_true, eA] at h
    rcases Nat.lt_or_ge i (n + 1) with hi | hi
    · exact l9_rng_sound f lo n h.2 i h1 (by omega)
    · have : i = n + 1 := by omega
      subst this; exact h.1

theorem l9_rng_sound' (f : ℕ → Bool) (lo n : ℕ) (h : l9_rng f lo n = true) (r : ℕ) (h1 : lo < r)
    (h2 : r ≤ lo + n) : f r = true := by
  have := l9_rng_sound f lo n h (r - lo) (by omega) (by omega)
  rwa [show lo + (r - lo) = r by omega] at this

theorem l9_Lloop_sound (sq col : List ℕ) (mu : NQ) (dirs : List (ℕ × ℕ × ℕ × ℕ)) (N : ℕ) :
    ∀ n, l9_Lloop sq col mu dirs N n = true → ∀ L, 1 ≤ L → L ≤ n → Nat.gcd L N = 1 →
      l9_dirOK sq col mu L N (l9_find L N dirs).1 (l9_find L N dirs).2 = true
  | 0, _, L, h1, h2, _ => by omega
  | n + 1, h, L, h1, h2, hg => by
    simp only [l9_Lloop, Bool.and_eq_true] at h
    rcases Nat.lt_or_ge L (n + 1) with hi | hi
    · exact l9_Lloop_sound sq col mu dirs N n h.2 L h1 (by omega) hg
    · have : L = n + 1 := by omega
      subst this
      have hb : Nat.beq (Nat.gcd (n + 1) N) 1 = true := by rw [Nat.beq_eq]; exact hg
      have := h.1
      rw [hb, Bool.cond_true] at this
      exact this

theorem l9_Nloop_sound (sq : List ℕ) (mu : NQ) (dirs : List (ℕ × ℕ × ℕ × ℕ)) :
    ∀ (cols : List (List ℕ)) (N0 : ℕ), l9_colsAux N0 cols = true → l9_Nloop sq mu dirs N0 cols = true →
      ∀ i (hi : i < cols.length), (cols[i].length = 128 ∧ l9_colAux (N0 + i) 1 cols[i] = true) ∧
        l9_Lloop sq cols[i] mu dirs (N0 + i) 32 = true
  | [], N0, _, _, i, hi => by simp at hi
  | c :: cs, N0, hc, hn, i, hi => by
    simp only [l9_colsAux, l9_Nloop, Bool.and_eq_true, Nat.beq_eq, lenL_eq, eA] at hc hn
    cases i with
    | zero => exact ⟨⟨hc.1.1, by simpa using hc.1.2⟩, by simpa using hn.1⟩
    | succ i =>
      have := l9_Nloop_sound sq mu dirs cs (N0 + 1) hc.2 hn.2 i (by simp at hi; omega)
      simpa [show N0 + 1 + i = N0 + (i + 1) by ring] using this

/-! ## The line bound -/

theorem l9_coef_eq (n : ℕ) (hn : 1 ≤ n) : |F12S.R6.coef w2 h2 ((n : ℕ) : ℤ)| = F12S.R8.S.xc w2 h2 n := by
  unfold F12S.R6.coef F12S.R8.S.xc
  have hn0 : ((n : ℕ) : ℤ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  rw [if_neg hn0]
  simp only [Int.cast_natCast]
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hh : (0 : ℝ) < h2 := by unfold h2; norm_num
  have hp : 0 < π ^ 2 * h2 * (n : ℝ) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hp]

/-- the summand of the line sum (without `Y/L²`) -/
noncomputable def l9_G (N r k : ℕ) : ℝ := √((Nat.gcd k r : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (k * N) / ((k : ℕ) : ℝ) ^ 2

theorem l9_G_le (sq : List ℕ) (fs : SqF sq) (N r k c : ℕ) (hk : 1 ≤ k) (hk4 : k ≤ 4096)
    (hx : F12S.R8.S.xc w2 h2 (k * N) ≤ (c : ℝ) / (D : ℕ)) :
    l9_G N r k ≤ ((F12S.R6.Enc.cdiv (l9_get sq (Nat.sub (Nat.gcd k r) 1) * c) (k * k) : ℕ) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
  have Dp := Dr_pos
  set g := Nat.gcd k r with hg
  have hg1 : 1 ≤ g := Nat.gcd_pos_of_pos_left _ (by omega)
  have hgk : g ≤ k := Nat.gcd_le_left _ (by omega)
  have hgi : g - 1 < sq.length := by rw [fs.len]; omega
  have hsq := fs.bd (g - 1) hgi
  rw [show g - 1 + 1 = g by omega] at hsq
  rw [eS, l9_get_eq sq (g - 1) hgi]
  have hx0 : 0 ≤ F12S.R8.S.xc w2 h2 (k * N) := xc_nonneg _ _ (by unfold h2; norm_num) _
  have hkR : (0 : ℝ) < (k : ℝ) := by exact_mod_cast (show 0 < k by omega)
  have hcd := div_le_cdiv (sq[g - 1] * c) (k * k) (Nat.mul_pos (by omega) (by omega))
  unfold l9_G
  rw [← hg]
  calc √((g : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (k * N) / ((k : ℕ) : ℝ) ^ 2
      ≤ ((sq[g - 1] : ℝ) / (D : ℕ)) * ((c : ℝ) / (D : ℕ)) / (k : ℝ) ^ 2 := by
        gcongr
    _ = (((sq[g - 1] * c : ℕ) : ℝ) / ((k * k : ℕ) : ℝ)) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
        push_cast; field_simp
    _ ≤ _ := by
        gcongr

theorem l9_T_sound (sq : List ℕ) (fs : SqF sq) (N r : ℕ) (hN : 1 ≤ N) : ∀ (l : List ℕ) (k0 : ℕ), 1 ≤ k0 →
    k0 + l.length ≤ 4097 →
    (∀ i (hi : i < l.length), F12S.R8.S.xc w2 h2 ((k0 + i) * N) ≤ (l[i] : ℝ) / (D : ℕ)) →
    ∑ i ∈ range l.length, l9_G N r (k0 + i) ≤ (l9_T sq r k0 l : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
  intro l
  induction l with
  | nil => intro k0 _ _ _; simp [l9_T]
  | cons c l ih =>
    intro k0 hk0 hlen hc
    rw [List.length_cons, Finset.sum_range_succ']
    have h1 := ih (k0 + 1) (by omega) (by simp at hlen; omega) (fun i hi => by
      have := hc (i + 1) (by simp; omega)
      simpa [show k0 + (i + 1) = k0 + 1 + i by ring] using this)
    have e : ∑ i ∈ range l.length, l9_G N r (k0 + (i + 1)) = ∑ i ∈ range l.length, l9_G N r (k0 + 1 + i) :=
      Finset.sum_congr rfl (fun i _ => by congr 1; ring)
    have hx := hc 0 (by simp)
    simp only [add_zero, List.getElem_cons_zero] at hx
    have t0 := l9_G_le sq fs N r k0 c hk0 (by simp at hlen; omega) hx
    simp only [l9_T, eA, eM, Nat.cast_add, add_div, add_zero]
    rw [e]
    linarith [t0, h1]

/-- `line7 L N (√gcd(·, r)) ≤ l9_S L N (l9_T sq r 1 col)` -/
theorem l9_line7_le (sq : List ℕ) (fs : SqF sq) {L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (col : List ℕ)
    (hlen : col.length = 128)
    (hc : ∀ i (hi : i < col.length), F12S.R8.S.xc w2 h2 ((1 + i) * N) ≤ (col[i] : ℝ) / (D : ℕ)) (r : ℕ) :
    line7 L N (fun k => √(Nat.gcd k r : ℝ)) ≤ vR (l9_S L N (l9_T sq r 1 col)) := by
  have Dp := Dr_pos
  have hT := l9_T_sound sq fs N r hN col 1 le_rfl (by omega) hc
  rw [hlen] at hT
  have hY := l9_YTL_le
  have hY0 : 0 ≤ YTL := by unfold YTL; positivity
  have hLR : (0 : ℝ) < L := by exact_mod_cast hL
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have hsum : ∑ k ∈ Icc (1 : ℕ) 128, √(Nat.gcd k r : ℝ) * |F12S.R6.coef w2 h2 ((k * N : ℕ) : ℤ)| *
      (YTL / ((k : ℝ) * L) ^ 2) = YTL / (L : ℝ) ^ 2 * ∑ i ∈ range 128,
        l9_G N r (1 + i) := by
    have hI : Finset.Icc (1 : ℕ) 128 = Finset.Ico 1 129 := by ext; simp; omega
    rw [Finset.mul_sum, hI, Finset.sum_Ico_eq_sum_range]
    apply Finset.sum_congr rfl
    intro i _
    unfold l9_G
    rw [l9_coef_eq _ (Nat.mul_pos (by omega) hN)]
    have hk : (0 : ℝ) < ((1 + i : ℕ) : ℝ) := by positivity
    field_simp
  unfold line7 l9_S
  have hD0 : 0 < D := by norm_num [D]
  have hpl0 : 0 < piLoN := by norm_num [piLoN]
  rw [hsum, vR_qm, vR_qa (show 0 < Nat.mul (Nat.mul D D) (Nat.mul L L) from
      Nat.mul_pos (Nat.mul_pos hD0 hD0) (Nat.mul_pos hL hL))
    (show 0 < Nat.mul (Nat.mul (Nat.mul 3 piLoN) (Nat.mul N 1408)) (Nat.mul L L) from
      Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (by norm_num) hpl0) (Nat.mul_pos hN (by norm_num))) (Nat.mul_pos hL hL))]
  have hS0 : 0 ≤ ∑ i ∈ range 128, l9_G N r (1 + i) := by
    apply Finset.sum_nonneg; intro i _
    have := xc_nonneg w2 h2 (by unfold h2; norm_num) ((1 + i) * N)
    unfold l9_G; positivity
  have hpi := inv_pi_le
  have e1 : vR (l9_T sq r 1 col, Nat.mul (Nat.mul D D) (Nat.mul L L)) =
      (l9_T sq r 1 col : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) / (L : ℝ) ^ 2 := by
    unfold vR; simp only [eM]; push_cast; field_simp
  have e2 : vR (Nat.mul 4 piDen, Nat.mul (Nat.mul (Nat.mul 3 piLoN) (Nat.mul N 1408)) (Nat.mul L L)) =
      4 * (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) / (3 * (L : ℝ) ^ 2 * N * 1408) := by
    unfold vR; simp only [eM]; push_cast; field_simp
    try ring
  rw [e1, e2]
  have hYU0 : 0 ≤ vR l9_YU := vR_nonneg _
  have hpl : (0 : ℝ) < ((piDen : ℕ) : ℝ) / (piLoN : ℕ) := by norm_num [piDen, piLoN]
  have t1 : YTL / (L : ℝ) ^ 2 * ∑ i ∈ range 128, l9_G N r (1 + i) ≤
      vR l9_YU * ((l9_T sq r 1 col : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) / (L : ℝ) ^ 2) := by
    rw [show vR l9_YU * ((l9_T sq r 1 col : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) / (L : ℝ) ^ 2) =
      vR l9_YU / (L : ℝ) ^ 2 * ((l9_T sq r 1 col : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ))) by ring]
    apply mul_le_mul (by gcongr) hT hS0 (by positivity)
  have t2 : 4 * YTL / (3 * π * (L : ℝ) ^ 2 * N * 128 * 11) ≤
      vR l9_YU * (4 * (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) / (3 * (L : ℝ) ^ 2 * N * 1408)) := by
    rw [show 4 * YTL / (3 * π * (L : ℝ) ^ 2 * N * 128 * 11) = YTL * (4 * (1 / π) / (3 * (L : ℝ) ^ 2 * N * 1408)) by
      field_simp; ring]
    apply mul_le_mul hY (by gcongr) (by positivity) hYU0
  rw [mul_add]
  linarith [t1, t2]

/-! ## One direction -/

theorem l9_line7_nonneg (L N : ℕ) (r : ℕ) : 0 ≤ line7 L N (fun k => √(Nat.gcd k r : ℝ)) := by
  unfold line7
  have hY0 : 0 ≤ YTL := by unfold YTL; positivity
  apply add_nonneg
  · apply Finset.sum_nonneg; intro k _; positivity
  · positivity

theorem l9_excl_sound {mu S : NQ} {r : ℕ} (hmu : 0 < mu.2) (hS : 0 < S.2) (hr : 1 ≤ r)
    (h : l9_excl mu S r = true) {X : ℝ} (hX0 : 0 ≤ X) (hX : X ≤ vR S) (hmu0 : 0 < vR mu) :
    (2 / √(r : ℝ)) * X < vR mu := by
  unfold l9_excl at h
  have h' := qlt_sound (qm_pos (by norm_num) (qm_pos hS hS)) (qm_pos (qm_pos hmu hmu) (by norm_num)) h
  rw [vR_qm, vR_qm, vR_qm, vR_qm, vR_one, vR_one] at h'
  have hrR : (1 : ℝ) ≤ r := by exact_mod_cast hr
  have hsr : 0 < √(r : ℝ) := Real.sqrt_pos.mpr (by linarith)
  have hsq : √(r : ℝ) ^ 2 = r := Real.sq_sqrt (by linarith)
  have hS0 : 0 ≤ vR S := le_trans hX0 hX
  have hXX : X * X ≤ vR S * vR S := mul_self_le_mul_self hX0 hX
  rw [div_mul_eq_mul_div, div_lt_iff₀ hsr]
  by_contra hc
  push_neg at hc
  have hc2 : (vR mu * √(r : ℝ)) * (vR mu * √(r : ℝ)) ≤ (2 * X) * (2 * X) :=
    mul_self_le_mul_self (by positivity) hc
  have : (vR mu * √(r : ℝ)) * (vR mu * √(r : ℝ)) = vR mu * vR mu * r := by
    rw [show (vR mu * √(r : ℝ)) * (vR mu * √(r : ℝ)) = vR mu * vR mu * (√(r : ℝ) * √(r : ℝ)) by ring,
      Real.mul_self_sqrt (by linarith)]
  push_cast at h'
  nlinarith [h', hc2, this, hXX]

theorem l9_S_pos {L N T : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) : 0 < (l9_S L N T).2 := by
  unfold l9_S l9_YU ipi2; simp only [qm, qa, eM, eA]
  have : 0 < D := by norm_num [D]
  have : 0 < piLoN := by norm_num [piLoN]
  positivity

set_option maxRecDepth 20000 in
theorem l9_dirOK_sound (sq : List ℕ) (fs : SqF sq) {L N : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (col : List ℕ)
    (hlen : col.length = 128)
    (hc : ∀ i (hi : i < col.length), F12S.R8.S.xc w2 h2 ((1 + i) * N) ≤ (col[i] : ℝ) / (D : ℕ))
    {mu : NQ} (hmu : 0 < mu.2) (hmu0 : 0 < vR mu) {cap rmax : ℕ}
    (h : l9_dirOK sq col mu L N cap rmax = true) :
    (∀ r : ℕ, cap < r → r ≤ rmax → (2 / √(r : ℝ)) * line7 L N (fun k => √(Nat.gcd k r : ℝ)) < vR mu) ∧
    (2 / √((max cap rmax : ℕ) + 1 : ℝ)) * line7 L N (fun k => √(k : ℝ)) < vR mu := by
  unfold l9_dirOK at h
  simp only [Bool.and_eq_true] at h
  refine ⟨fun r h1 h2 => ?_, ?_⟩
  · have := l9_rng_sound' _ cap (Nat.sub rmax cap) h.1 r h1 (by rw [eS]; omega)
    exact l9_excl_sound hmu (l9_S_pos hL hN) (by omega) this (l9_line7_nonneg L N r)
      (l9_line7_le sq fs hL hN col hlen hc r) hmu0
  · have e : (fun k : ℕ => √(k : ℝ)) = (fun k : ℕ => √(Nat.gcd k 0 : ℝ)) := by
      funext k; rw [Nat.gcd_zero_right]
    rw [e]
    have := l9_excl_sound hmu (l9_S_pos hL hN) (Nat.le_add_left 1 _) h.2 (l9_line7_nonneg L N 0)
      (l9_line7_le sq fs hL hN col hlen hc 0) hmu0
    have em : ((Nat.add (Nat.max cap rmax) 1 : ℕ) : ℝ) = ((max cap rmax : ℕ) : ℝ) + 1 := by
      rw [eA, Nat.cast_add, Nat.cast_one]
    rwa [em] at this

end F12S.R9
