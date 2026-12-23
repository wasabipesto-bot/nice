import R6Row
import R6Line
import R6DiagSound

/-!
# Round 6, leg 15: the ledger and the field (J3 of `F12S/DESIGN-ROUND6.md` §2.2)

The frozen `Ledger69` is NOT defined here (it is too weak: nothing links the retests to the rows' survivors, see
`NOTES-A.md`); `Ledger69'` adds the field `lines_cover`, and J3 is `c12_69_of_ledger'`.
-/

set_option linter.constructorNameAsVariable false

namespace F12S.R6

open Real Finset F12S

/-- the ledger: what the evaluator and the generator must deliver (the frozen four fields plus `lines_cover`) -/
structure Ledger69' (rows : List (Row × List (ℕ × ℤ))) (lines : List Line4) (leaves : List Leaf) : Prop where
  rows_ok : ∀ e ∈ rows, e.1.OK e.2
  complete : Complete rows
  lines_ok : ∀ l ∈ lines, l.OK
  cover : Cover leaves
  lines_cover : ∀ e ∈ rows, ∀ D ∈ e.2, 1 ≤ e.1.cap D → ∃ N : ℕ, 1 ≤ N ∧ D = (1, -(N : ℤ)) ∧ ∀ r : ℕ, 1 ≤ r → r ≤ e.1.cap D →
    (∃ l ∈ lines, l.g = e.1.g ∧ l.d = e.1.d ∧ l.Q = e.1.Q ∧ l.t = e.1.t ∧ l.N = N ∧ l.r = r) ∨
    (e.1.g = 4 ∧ (e.1.Q = 3 ∨ e.1.Q = 4) ∧ e.1.t = 2 * e.1.Q ∧ N = 1 ∧ r ≤ 2) ∨
    (e.1.g = 4 ∧ e.1.d = 4 ∧ e.1.Q = 4 ∧ e.1.t = 8)

/-! ## §4: a checked retest contradicts H1 -/

lemma sum_Icc_shift_nat (f : ℕ → ℝ) (N : ℕ) : ∑ k ∈ Icc (1 : ℕ) N, f k = ∑ k ∈ range N, f (k + 1) := by
  induction N with
  | zero => simp
  | succ N ih => rw [sum_Icc_succ_top (by omega), ih, sum_range_succ]

/-- Σ_{k ≥ 0} 1/(k + 65)⁴ ≤ 1/(3·64³) -/
lemma inv_pow4_tail : ∑' k : ℕ, 1 / ((k : ℝ) + 65) ^ 4 ≤ 1 / (3 * 64 ^ 3) := by
  have hstep : ∀ n : ℕ, ∑ k ∈ range n, 1 / ((k : ℝ) + 65) ^ 4 ≤ 1 / (3 * 64 ^ 3) - 1 / (3 * ((n : ℝ) + 64) ^ 3) := by
    intro n
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [sum_range_succ]
      have hK : (65 : ℝ) ≤ (n : ℝ) + 65 := by have := Nat.cast_nonneg (α := ℝ) n; linarith
      set K : ℝ := (n : ℝ) + 65 with hKdef
      have e1 : ((n + 1 : ℕ) : ℝ) + 64 = K := by push_cast; ring
      have e2 : (n : ℝ) + 64 = K - 1 := by ring
      rw [e1]
      rw [e2] at ih
      have key : 1 / K ^ 4 ≤ 1 / (3 * (K - 1) ^ 3) - 1 / (3 * K ^ 3) := by
        have hK1 : 0 < K - 1 := by linarith
        rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_pos hK1 hK1, sq_nonneg (K - 1), pow_pos hK1 3, pow_pos hK1 4, pow_pos hK1 5,
          pow_pos hK1 6, pow_pos hK1 7]
      linarith
  refine Real.tsum_le_of_sum_range_le (fun k => by positivity) (fun n => ?_)
  have := hstep n
  have : 0 ≤ 1 / (3 * ((n : ℝ) + 64) ^ 3) := by positivity
  linarith

lemma line_term_le {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) {N r : ℕ} (hN : 1 ≤ N) (hr : 0 < r) (k : ℕ) (hk : 1 ≤ k) :
    |coef w h ((k : ℤ) * N)| * |coef p c (k : ℤ)| * Real.sqrt (Nat.gcd k r / (r : ℝ)) ≤
      1 / (π ^ 4 * h * c * (N : ℝ) ^ 2) * (1 / (k : ℝ) ^ 4) := by
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hkN : (k : ℤ) * N ≠ 0 := mul_ne_zero hk' (by exact_mod_cast (by omega : N ≠ 0))
  have h1 := coef_abs_le (w := w) hh hkN
  have h2 := coef_abs_le (w := p) hc hk'
  have h3 : Real.sqrt (Nat.gcd k r / (r : ℝ)) ≤ 1 := by
    rw [Real.sqrt_le_one, div_le_one (by exact_mod_cast hr)]
    exact_mod_cast Nat.gcd_le_right _ hr
  have hkR : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  calc |coef w h ((k : ℤ) * N)| * |coef p c (k : ℤ)| * Real.sqrt (Nat.gcd k r / (r : ℝ))
      ≤ (1 / (π ^ 2 * h * (((k : ℤ) * N : ℤ) : ℝ) ^ 2)) * (1 / (π ^ 2 * c * ((k : ℤ) : ℝ) ^ 2)) * 1 :=
        mul_le_mul (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) h3 (Real.sqrt_nonneg _) (by positivity)
    _ = 1 / (π ^ 4 * h * c * (N : ℝ) ^ 2) * (1 / (k : ℝ) ^ 4) := by
        push_cast
        field_simp

/-- the series of lower bound 1 is at most its first 64 terms plus `2/(3π⁴hcN²·64³)` -/
lemma line_series_le {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) {N r : ℕ} (hN : 1 ≤ N) (hr : 0 < r) :
    ∑' k : ℕ, |coef w h (((k : ℤ) + 1) * N)| * |coef p c ((k : ℤ) + 1)| *
        Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) ≤
      ∑ k ∈ Icc (1 : ℕ) 64, |coef w h ((k : ℤ) * N)| * |coef p c k| * Real.sqrt (Nat.gcd k r / (r : ℝ)) +
        2 / (3 * π ^ 4 * h * c * (N : ℝ) ^ 2 * 64 ^ 3) := by
  set f : ℕ → ℝ := fun k => |coef w h ((k : ℤ) * N)| * |coef p c (k : ℤ)| * Real.sqrt (Nat.gcd k r / (r : ℝ))
    with hf
  have hf0 : ∀ k, 0 ≤ f k := fun k => by positivity
  have hshift : ∀ k : ℕ, |coef w h (((k : ℤ) + 1) * N)| * |coef p c ((k : ℤ) + 1)| *
      Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) = f (k + 1) := by
    intro k; simp only [hf]; push_cast; ring_nf
  simp only [hshift]
  set C := 1 / (π ^ 4 * h * c * (N : ℝ) ^ 2) with hC
  have hC0 : 0 < C := by
    have : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    positivity
  have hle : ∀ k : ℕ, f (k + 1) ≤ C * (1 / ((k : ℝ) + 1) ^ 4) := by
    intro k; have := line_term_le (w := w) (p := p) hh hc hN hr (k + 1) (by omega); push_cast at this; exact this
  have hs4 : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 4) := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 4))
    simpa using this
  have hs : Summable (fun k : ℕ => f (k + 1)) :=
    Summable.of_nonneg_of_le (fun k => hf0 _) hle (hs4.mul_left C)
  rw [← hs.sum_add_tsum_nat_add 64, sum_Icc_shift_nat]
  have htail : ∑' k : ℕ, f (k + 64 + 1) ≤ C * (1 / (3 * 64 ^ 3)) := by
    have hs65 : Summable (fun k : ℕ => C * (1 / ((k : ℝ) + 65) ^ 4)) := by
      have := (summable_nat_add_iff 65).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 4))
      exact (by simpa using this : Summable (fun k : ℕ => 1 / ((k : ℝ) + 65) ^ 4)).mul_left C
    calc ∑' k : ℕ, f (k + 64 + 1) ≤ ∑' k : ℕ, C * (1 / ((k : ℝ) + 65) ^ 4) := by
          refine (Summable.of_nonneg_of_le (fun k => hf0 _) (fun k => ?_) hs65).tsum_le_tsum (fun k => ?_) hs65
          · have := hle (k + 64); push_cast at this; rw [show (k : ℝ) + 64 + 1 = k + 65 by ring] at this
            exact this
          · have := hle (k + 64); push_cast at this; rw [show (k : ℝ) + 64 + 1 = k + 65 by ring] at this
            exact this
      _ = C * ∑' k : ℕ, 1 / ((k : ℝ) + 65) ^ 4 := tsum_mul_left
      _ ≤ C * (1 / (3 * 64 ^ 3)) := mul_le_mul_of_nonneg_left inv_pow4_tail hC0.le
  have : C * (1 / (3 * 64 ^ 3)) ≤ 2 / (3 * π ^ 4 * h * c * (N : ℝ) ^ 2 * 64 ^ 3) := by
    rw [hC]
    have : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [show (0 : ℝ) < π ^ 4 * h * c * (N : ℝ) ^ 2 * (3 * 64 ^ 3) by positivity]
  linarith

/-- the extra charge of H1 along one axis, against its finite form -/
lemma ex_tail_le {w h : ℝ} (hh : 0 < h) (N : ℕ) (hN : 1 ≤ N) {a b s' : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (hs : 0 ≤ s') :
    ∑' j : ℤ, |coef w h j| * max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') ≤
      2 * ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| * max 0 (Real.sqrt (a * j / b) - s') +
        4 * Real.sqrt (a / b) / (Real.sqrt N * π ^ 2 * h) := by
  set f : ℤ → ℝ := fun j => |coef w h j| * max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') with hf
  have hf0 : ∀ j, 0 ≤ f j := fun j => mul_nonneg (abs_nonneg _) (le_max_left _ _)
  have hfle : ∀ j : ℤ, f j ≤ Real.sqrt (a / b) * (Real.sqrt |(j : ℝ)| * |coef w h j|) := by
    intro j
    simp only [hf]
    have : max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') ≤ Real.sqrt (a / b) * Real.sqrt |(j : ℝ)| := by
      rw [← Real.sqrt_mul (by positivity), show a / b * |(j : ℝ)| = a * |(j : ℝ)| / b by ring]
      exact max_le (Real.sqrt_nonneg _) (by linarith)
    have := mul_le_mul_of_nonneg_left this (abs_nonneg (coef w h j))
    linarith
  have hgs : Summable (fun j : ℤ => Real.sqrt (a / b) * (Real.sqrt |(j : ℝ)| * |coef w h j|)) :=
    (sqrt_coef_summable (w := w) hh).mul_left _
  have hfs : Summable f := Summable.of_nonneg_of_le hf0 hfle hgs
  have hev : ∀ j, f (-j) = f j := fun j => by simp only [hf, coef_even, Int.cast_neg, abs_neg]
  have h00 : f 0 = 0 := by
    simp only [hf, Int.cast_zero, abs_zero, mul_zero, zero_div, Real.sqrt_zero, zero_sub]
    rw [max_eq_left (by linarith), mul_zero]
  have hite : ∑' j, f j = ∑' j : ℤ, (if j = 0 then 0 else f j) := by
    apply tsum_congr; intro j; split_ifs with h0
    · rw [h0, h00]
    · rfl
  show ∑' j, f j ≤ _
  rw [hite, even_split f hev hf0 hfs N]
  have hfin : ∑ j ∈ Icc (1 : ℕ) N, f j = ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| * max 0 (Real.sqrt (a * j / b) - s') := by
    apply sum_congr rfl; intro j _; simp only [hf, Int.cast_natCast, Nat.abs_cast]
  rw [hfin]
  have htail : ∑' n : ℤ, (if (N : ℤ) < |n| then f n else 0) ≤
      Real.sqrt (a / b) * ∑' n : ℤ, (if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) := by
    rw [← tsum_mul_left]
    have hs1 : Summable (fun n : ℤ => if (N : ℤ) < |n| then f n else 0) :=
      Summable.of_nonneg_of_le (fun n => by split_ifs <;> [exact hf0 n; exact le_refl 0])
        (fun n => by split_ifs <;> [exact le_refl _; exact hf0 n]) hfs
    have hs2 : Summable (fun n : ℤ => Real.sqrt (a / b) *
        (if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0)) := by
      refine Summable.of_nonneg_of_le (fun n => ?_) (fun n => ?_) hgs
      · split_ifs <;> positivity
      · split_ifs
        · exact le_refl _
        · rw [mul_zero]; positivity
    refine hs1.tsum_le_tsum (fun n => ?_) hs2
    split_ifs
    · exact hfle n
    · rw [mul_zero]
  have h2 := (coef_tails (w := w) hh N hN).2
  have h3 := mul_le_mul_of_nonneg_left h2 (Real.sqrt_nonneg (a / b))
  have e : Real.sqrt (a / b) * (4 / (π ^ 2 * h * Real.sqrt N)) = 4 * Real.sqrt (a / b) / (Real.sqrt N * π ^ 2 * h) := by
    field_simp
  linarith

lemma tsum_split_y {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) :
    ∑' i : ℤ, |coef p c i| = p + ∑' i : ℤ, (if i = 0 then 0 else |coef p c i|) := by
  rw [tsum_split0 _ (coef_summable hc)]
  simp [coef, abs_of_nonneg hp0]

/-- `Σ' wt·a(j) = (Σ' y)(Σ' x·a)` -/
lemma tsum_wt_right (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (a : ℤ → ℝ) (ha0 : ∀ j, 0 ≤ a j)
    (hs : Summable (fun j : ℤ => |coef P.w P.h j| * a j)) :
    ∑' ij : ℤ × ℤ, wt P ij * a ij.2 = (∑' i : ℤ, |coef P.p P.c i|) * ∑' j : ℤ, |coef P.w P.h j| * a j := by
  have hn1 : Summable (fun n : ℤ => ‖|coef P.p P.c n|‖) := by simpa using coef_summable (w := (P.p : ℝ)) hc
  have hn2 : Summable (fun n : ℤ => ‖|coef P.w P.h n| * a n‖) := by
    refine hs.congr (fun n => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (abs_nonneg _) (ha0 n))]
  rw [tsum_prod_gen (fun n => |coef P.p P.c n|) (fun n => |coef P.w P.h n| * a n) hn1 hn2]
  apply tsum_congr; intro ij; simp only [wt]; ring

lemma tsum_wt_left (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (b : ℤ → ℝ) (hb0 : ∀ i, 0 ≤ b i)
    (hs : Summable (fun i : ℤ => |coef P.p P.c i| * b i)) :
    ∑' ij : ℤ × ℤ, wt P ij * b ij.1 = (∑' i : ℤ, |coef P.p P.c i| * b i) * ∑' j : ℤ, |coef P.w P.h j| := by
  have hn1 : Summable (fun n : ℤ => ‖|coef P.p P.c n| * b n‖) := by
    refine hs.congr (fun n => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (abs_nonneg _) (hb0 n))]
  have hn2 : Summable (fun n : ℤ => ‖|coef P.w P.h n|‖) := by simpa using coef_summable (w := (P.w : ℝ)) hh
  rw [tsum_prod_gen (fun n => |coef P.p P.c n| * b n) (fun n => |coef P.w P.h n|) hn1 hn2]
  apply tsum_congr; intro ij; simp only [wt]; ring

lemma ex_summable {w h : ℝ} (hh : 0 < h) {a b s' : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (hs : 0 ≤ s') :
    Summable (fun j : ℤ => |coef w h j| * max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s')) := by
  refine Summable.of_nonneg_of_le (fun j => mul_nonneg (abs_nonneg _) (le_max_left _ _)) (fun j => ?_)
    ((sqrt_coef_summable (w := w) hh).mul_left (Real.sqrt (a / b)))
  have : max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') ≤ Real.sqrt (a / b) * Real.sqrt |(j : ℝ)| := by
    rw [← Real.sqrt_mul (by positivity), show a / b * |(j : ℝ)| = a * |(j : ℝ)| / b by ring]
    exact max_le (Real.sqrt_nonneg _) (by linarith)
  have := mul_le_mul_of_nonneg_left this (abs_nonneg (coef w h j))
  linarith

lemma sqrt4096 : Real.sqrt ((4096 : ℕ) : ℝ) = 64 := by
  rw [show ((4096 : ℕ) : ℝ) = 64 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- a checked retest (`Line4.OK`) contradicts H1 at its `r` -/
theorem line_contra (l : Line4) (hl : l.OK) {m x : ℕ} {A u : ℤ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x)
    (hxm : x < m) (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (hu : u ≠ 0) (hN : 1 ≤ l.N) (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r) : False := by
  simp only [Line4.OK] at hl
  obtain ⟨hS, hc1, hc2, hbS, hineq⟩ := hl
  have hbSR : (l.b₀ : ℝ) < l.S := by exact_mod_cast hbS
  have hf := fixed_line' l hm hA hx1 hxm hL hg hd hQ hrel hco ht hS ⟨hc1, hc2⟩ R hR hr hu hN hbSR
  simp only at hf
  have hS2 := hS
  simp only [SideOK] at hS2
  obtain ⟨_, _, _, s4, s5, s6, s7, _, _, _, _⟩ := hS2
  have hh : (0 : ℝ) < l.P.h := by exact_mod_cast s4
  have hc : (0 : ℝ) < l.P.c := by exact_mod_cast s6
  have hhw : (l.P.h : ℝ) ≤ l.P.w := by exact_mod_cast s5
  have hcp : (l.P.c : ℝ) ≤ l.P.p := by exact_mod_cast s7
  have hw0 : (0 : ℝ) ≤ l.P.w := by linarith
  have hp0 : (0 : ℝ) ≤ l.P.p := by linarith
  have hm0 : 0 < m := by omega
  have hrpos : 0 < l.r := by rw [← hr]; exact rN_pos (Z_pos hm0) R 1 _
  have hs0 : (0 : ℝ) ≤ ((l.S : ℝ) - l.b₀) / 2 := by linarith
  have hE0 : (0 : ℝ) ≤ (eHi l.g l.d l.Q l.t : ℝ) := Nat.cast_nonneg _
  set s2 := ((l.S : ℝ) - l.b₀) / 2 with hs2
  -- the two extra sums
  set aJ : ℤ → ℝ := fun j => max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * |(j : ℝ)| / 16000000) - s2)
    with haJ
  set bI : ℤ → ℝ := fun i => max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N * |(i : ℝ)| / 16000000) - s2)
    with hbI
  have haJ0 : ∀ j, 0 ≤ aJ j := fun j => le_max_left _ _
  have hbI0 : ∀ i, 0 ≤ bI i := fun i => le_max_left _ _
  have sJ := ex_summable (w := (l.P.w : ℝ)) hh (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r) (b := 16000000)
    (by positivity) (by norm_num) hs0
  have sI := ex_summable (w := (l.P.p : ℝ)) hc (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N) (b := 16000000)
    (by positivity) (by norm_num) hs0
  have hsplit : ∑' ij : ℤ × ℤ, wt l.P ij * (aJ ij.2 + bI ij.1) =
      ∑' ij : ℤ × ℤ, wt l.P ij * aJ ij.2 + ∑' ij : ℤ × ℤ, wt l.P ij * bI ij.1 := by
    have hwJ : Summable (fun ij : ℤ × ℤ => wt l.P ij * aJ ij.2) := by
      have := tsum_wt_right l.P hh hc aJ haJ0 sJ
      have h1 : Summable (fun ij : ℤ × ℤ => |coef l.P.p l.P.c ij.1| * (|coef l.P.w l.P.h ij.2| * aJ ij.2)) :=
        summable_prod_gen (fun i => |coef l.P.p l.P.c i|) (fun j => |coef l.P.w l.P.h j| * aJ j)
          (coef_summable hc) sJ (abs_fun_nonneg _) (fun j => mul_nonneg (abs_nonneg _) (haJ0 j))
      exact h1.congr (fun ij => by simp only [wt]; ring)
    have hwI : Summable (fun ij : ℤ × ℤ => wt l.P ij * bI ij.1) := by
      have h1 : Summable (fun ij : ℤ × ℤ => (|coef l.P.p l.P.c ij.1| * bI ij.1) * |coef l.P.w l.P.h ij.2|) :=
        summable_prod_gen (fun i => |coef l.P.p l.P.c i| * bI i) (fun j => |coef l.P.w l.P.h j|)
          sI (coef_summable hh) (fun i => mul_nonneg (abs_nonneg _) (hbI0 i)) (abs_fun_nonneg _)
      exact h1.congr (fun ij => by simp only [wt]; ring)
    rw [← hwJ.tsum_add hwI]
    apply tsum_congr; intro ij; ring
  have hJ := tsum_wt_right l.P hh hc aJ haJ0 sJ
  have hI := tsum_wt_left l.P hh hc bI hbI0 sI
  rw [tsum_split_y hc hp0] at hJ
  have hxsum : ∑' j : ℤ, |coef l.P.w l.P.h j| = l.P.w + ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|) :=
    tsum_split_y hh hw0
  rw [hxsum] at hI
  have eJ := ex_tail_le (w := (l.P.w : ℝ)) hh 4096 (by norm_num) (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r)
    (b := 16000000) (by positivity) (by norm_num) hs0
  have eI := ex_tail_le (w := (l.P.p : ℝ)) hc 4096 (by norm_num) (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N)
    (b := 16000000) (by positivity) (by norm_num) hs0
  rw [sqrt4096] at eJ eI
  have hU := U_le (w := (l.P.w : ℝ)) hh 4096 (by norm_num)
  have hV := U_le (w := (l.P.p : ℝ)) hc 4096 (by norm_num)
  have hU0 : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|) :=
    tsum_nonneg (fun j => by split_ifs <;> [exact le_refl 0; exact abs_nonneg _])
  have hV0 : 0 ≤ ∑' i : ℤ, (if i = 0 then 0 else |coef l.P.p l.P.c i|) :=
    tsum_nonneg (fun j => by split_ifs <;> [exact le_refl 0; exact abs_nonneg _])
  have hJ0 : 0 ≤ ∑' j : ℤ, |coef l.P.w l.P.h j| * aJ j := tsum_nonneg (fun j => mul_nonneg (abs_nonneg _) (haJ0 j))
  have hI0 : 0 ≤ ∑' i : ℤ, |coef l.P.p l.P.c i| * bI i := tsum_nonneg (fun j => mul_nonneg (abs_nonneg _) (hbI0 j))
  have hL1 := line_series_le (w := (l.P.w : ℝ)) (p := (l.P.p : ℝ)) hh hc hN hrpos
  have hS0 : (0 : ℝ) < l.S := by
    have : 0 < 1 / (4 * Real.sqrt ((l.P.f : ℝ) * 16000000 - 1)) := by
      have hf1 : (2 : ℝ) < (l.P.f : ℝ) * 16000000 := by
        simp only [SideOK] at hS; exact_mod_cast hS.1
      have : 0 < Real.sqrt ((l.P.f : ℝ) * 16000000 - 1) := Real.sqrt_pos.mpr (by linarith)
      positivity
    linarith
  -- the base
  have hbase : (l.S : ℝ) * (((l.P.w : ℝ) + ∑' j : ℤ, if j = 0 then 0 else |coef l.P.w l.P.h j|) *
           ((l.P.p : ℝ) + ∑' i : ℤ, if i = 0 then 0 else |coef l.P.p l.P.c i|) - l.P.w * l.P.p) ≤
      (l.S : ℝ) * (((l.P.w : ℝ) + (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef l.P.w l.P.h j| +
          2 / (π ^ 2 * l.P.h * ((4096 : ℕ) : ℝ)))) *
        ((l.P.p : ℝ) + (2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef l.P.p l.P.c i| +
          2 / (π ^ 2 * l.P.c * ((4096 : ℕ) : ℝ)))) - l.P.w * l.P.p) := by
    apply mul_le_mul_of_nonneg_left _ hS0.le
    have := mul_le_mul (add_le_add (le_refl (l.P.w : ℝ)) hU) (add_le_add (le_refl (l.P.p : ℝ)) hV)
      (add_nonneg hp0 hV0) (add_nonneg hw0 (hU0.trans hU))
    linarith only [this]
  have hprodJ := mul_le_mul (add_le_add (le_refl (l.P.p : ℝ)) hV) eJ hJ0 (add_nonneg hp0 (hV0.trans hV))
  have hprodI : (∑' i : ℤ, |coef l.P.p l.P.c i| * bI i) *
      ((l.P.w : ℝ) + ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|)) ≤
      ((l.P.w : ℝ) + (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef l.P.w l.P.h j| +
          2 / (π ^ 2 * l.P.h * ((4096 : ℕ) : ℝ)))) *
      (2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef l.P.p l.P.c i| *
          max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N * i / 16000000) - s2) +
        4 * Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N / 16000000) / (64 * π ^ 2 * l.P.c)) := by
    rw [mul_comm]
    exact mul_le_mul (add_le_add (le_refl (l.P.w : ℝ)) hU) eI hI0 (add_nonneg hw0 (hU0.trans hU))
  have hmax := max_le_max (show (l.P.w : ℝ) * l.P.p - 2 * (∑ k ∈ Icc (1 : ℕ) 64,
      |coef l.P.w l.P.h ((k : ℤ) * l.N)| * |coef l.P.p l.P.c k| * Real.sqrt (Nat.gcd k l.r / (l.r : ℝ)) +
      2 / (3 * π ^ 4 * (l.P.h : ℝ) * l.P.c * (l.N : ℝ) ^ 2 * 64 ^ 3)) ≤
      (l.P.w : ℝ) * l.P.p - 2 * ∑' k : ℕ, |coef l.P.w l.P.h (((k : ℤ) + 1) * l.N)| * |coef l.P.p l.P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)) by linarith only [hL1])
    (le_refl ((l.P.w : ℝ) - (1 - l.P.p) * (Nat.ceil ((l.N : ℝ) * (l.P.w + l.P.h)) : ℝ) / l.N))
  have hf' : max ((l.P.w : ℝ) * l.P.p - 2 * ∑' k : ℕ, |coef l.P.w l.P.h (((k : ℤ) + 1) * l.N)| *
        |coef l.P.p l.P.c ((k : ℤ) + 1)| * Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)))
      ((l.P.w : ℝ) - (1 - l.P.p) * (Nat.ceil ((l.N : ℝ) * (l.P.w + l.P.h)) : ℝ) / l.N) ≤
      (l.S : ℝ) * (((l.P.w : ℝ) + ∑' j : ℤ, if j = 0 then 0 else |coef l.P.w l.P.h j|) *
           ((l.P.p : ℝ) + ∑' i : ℤ, if i = 0 then 0 else |coef l.P.p l.P.c i|) - l.P.w * l.P.p) +
      (((l.P.p : ℝ) + ∑' i : ℤ, (if i = 0 then 0 else |coef l.P.p l.P.c i|)) *
          ∑' j : ℤ, |coef l.P.w l.P.h j| * aJ j +
        (∑' i : ℤ, |coef l.P.p l.P.c i| * bI i) *
          ((l.P.w : ℝ) + ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|))) := by
    rw [← hJ, ← hI, ← hsplit]
    exact hf
  have h := add_le_add hbase (add_le_add hprodJ hprodI)
  have hchain := hmax.trans (hf'.trans (add_le_add hbase (add_le_add hprodJ hprodI)))
  rw [← add_assoc] at hchain
  set Ux : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef (l.P.w : ℝ) (l.P.h : ℝ) (j : ℤ)| +
    2 / (π ^ 2 * (l.P.h : ℝ) * ((4096 : ℕ) : ℝ)) with hUx
  set Vy : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef (l.P.p : ℝ) (l.P.c : ℝ) (i : ℤ)| +
    2 / (π ^ 2 * (l.P.c : ℝ) * ((4096 : ℕ) : ℝ)) with hVy
  set L2 : ℝ := (l.P.w : ℝ) - (1 - l.P.p) * (Nat.ceil ((l.N : ℝ) * (l.P.w + l.P.h)) : ℝ) / l.N with hL2
  set L1 : ℝ := (l.P.w : ℝ) * l.P.p - 2 * (∑ k ∈ Icc (1 : ℕ) 64, |coef l.P.w l.P.h ((k : ℤ) * l.N)| *
    |coef l.P.p l.P.c k| * Real.sqrt (Nat.gcd k l.r / (l.r : ℝ)) +
    2 / (3 * π ^ 4 * (l.P.h : ℝ) * l.P.c * (l.N : ℝ) ^ 2 * 64 ^ 3)) with hL1d
  set exJ : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef (l.P.w : ℝ) (l.P.h : ℝ) (j : ℤ)| *
    max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * j / 16000000) - s2) +
    4 * Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r / 16000000) / (64 * π ^ 2 * l.P.h) with hexJ
  set exI : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef (l.P.p : ℝ) (l.P.c : ℝ) (i : ℤ)| *
    max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N * i / 16000000) - s2) +
    4 * Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N / 16000000) / (64 * π ^ 2 * l.P.c) with hexI
  clear_value Ux Vy L1 L2 exJ exI
  exact lt_irrefl _ (hineq.trans_le hchain)

/-! ## §5: the digit falls into a case of `cases69` -/

lemma gcd_cong_one {A' Y' h a b : ℤ} (hA : h ∣ A' - a) (hY : h ∣ Y' - b) (hab : IsCoprime a b) :
    Int.gcd (Int.gcd A' Y' : ℤ) h = 1 := by
  set d : ℤ := ((Int.gcd (Int.gcd A' Y' : ℤ) h : ℕ) : ℤ) with hd
  have hd1 : d ∣ (Int.gcd A' Y' : ℤ) := Int.gcd_dvd_left _ _
  have hdh : d ∣ h := Int.gcd_dvd_right _ _
  have hdA : d ∣ A' := hd1.trans (Int.gcd_dvd_left _ _)
  have hdY : d ∣ Y' := hd1.trans (Int.gcd_dvd_right _ _)
  have hda : d ∣ a := by have := dvd_sub hdA (hdh.trans hA); simpa using this
  have hdb : d ∣ b := by have := dvd_sub hdY (hdh.trans hY); simpa using this
  have hu : IsUnit d := hab.isUnit_of_dvd' hda hdb
  have h1 : d.natAbs = 1 := Int.isUnit_iff_natAbs_eq.mp hu
  rw [hd, Int.natAbs_natCast] at h1
  exact h1

lemma caseOK_intro {h n a : ℕ} {z : ℤ} {B : ℕ} {A' : ℤ}
    (c1 : h = 3 ∨ h = 4 ∨ h = 9) (c2 : n < 4 * h ^ 3) (c3 : 0 < a) (c4 : a < h) (c5 : Nat.gcd a h = 1)
    (c6 : z = 2 ∨ z = -2) (c7 : B < h) (c8 : (h * n) % 4 = 0) (c9 : cx0 n a z % 2 = 0)
    (c10 : Int.gcd (Int.gcd ((h * n / 4 : ℕ) : ℤ) (cY n a z)) h = 1)
    (c11 : qOf h * cE n a z = 4 * h * A') (c12 : Int.gcd A' (qOf h) = 1)
    (c13 : ((B : ℤ) * cY n a z + cc0 n a z) % h = 0) :
    caseOK h n a z B = true := by
  have hh0 : (0 : ℤ) < 4 * h := by have : 0 < h := by omega
                                   positivity
  have e11 : qOf h * cE n a z % (4 * h) = 0 := by rw [c11]; simp
  have e12 : Int.gcd (qOf h * cE n a z / (4 * h)) (qOf h) = 1 := by
    rw [c11, Int.mul_ediv_cancel_left _ hh0.ne']; exact c12
  unfold caseOK
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq]
  refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨?_, c2⟩, c3⟩, c4⟩, c5⟩, ?_⟩, c7⟩, c8⟩, c9⟩, c10⟩, e11⟩, e12⟩, c13⟩
  · rcases c1 with h3 | h3 | h3 <;> simp [h3]
  · rcases c6 with h' | h' <;> simp [h']

/-- the parity step at `h = 4`: `y` is odd -/
lemma diag_y_odd {m x y m' a N : ℕ} {z : ℤ} (hg : gN m x = 4) (hy : x = 2 * y) (hm' : m = 4 * m')
    (hmN : m = 4 * N) (hcop : Nat.gcd a 4 = 1) (hz : z = 2 ∨ z = -2) (hxa : (x : ℤ) = z + a * N) :
    ¬ 2 ∣ y := by
  rintro ⟨y', hy'⟩
  have hm'odd : ¬ 2 ∣ m' := by
    rintro ⟨m'', hm''⟩
    have h8 : 8 ∣ gN m x := by
      unfold gN
      exact Nat.dvd_gcd ⟨m'', by rw [hm', hm'']; ring⟩ ⟨2 * y' ^ 2, by rw [hy, hy']; ring⟩
    rw [hg] at h8; omega
  have hNm' : N = m' := by omega
  have haodd : ¬ 2 ∣ a := by
    rintro ⟨a'', ha''⟩
    have : Nat.gcd a 4 = 2 * Nat.gcd a'' 2 := by
      rw [ha'', show (4 : ℕ) = 2 * 2 by rfl, Nat.gcd_mul_left]
    have hpos : 0 < Nat.gcd a'' 2 := Nat.gcd_pos_of_pos_right _ (by norm_num)
    omega
  have hdivZ : (2 : ℤ) ∣ ((a * N : ℕ) : ℤ) := by
    push_cast
    have hx2 : (x : ℤ) = 2 * y := by exact_mod_cast hy
    rcases hz with hz | hz
    · exact ⟨(y : ℤ) - 1, by linarith⟩
    · exact ⟨(y : ℤ) + 1, by linarith⟩
  have hdiv : 2 ∣ a * N := by exact_mod_cast hdivZ
  rcases (Nat.Prime.dvd_mul Nat.prime_two).mp hdiv with hd | hd
  · exact haodd hd
  · rw [hNm'] at hd; exact hm'odd hd

/-- `y²` is prime to `h` -/
lemma diag_yh {m x y m' a N h : ℕ} {z : ℤ} (hg : gN m x = 4) (hy : x = 2 * y) (hm' : m = 4 * m')
    (hmy : IsCoprime (m' : ℤ) ((y : ℤ) ^ 2)) (hmhN : m = h * N) (hh : h = 3 ∨ h = 9 ∨ h = 4)
    (hcop : Nat.gcd a h = 1) (hz : z = 2 ∨ z = -2) (hxa : (x : ℤ) = z + a * N) :
    IsCoprime ((y : ℤ) ^ 2) (h : ℤ) := by
  rcases hh with h3 | h3 | h3
  · have hdiv : (h : ℤ) ∣ m' := by
      have e : (4 : ℤ) * m' = h * N := by exact_mod_cast hm'.symm.trans hmhN
      have : (h : ℤ) ∣ 4 * m' := ⟨N, e⟩
      rw [h3] at this ⊢
      exact (Int.isCoprime_iff_gcd_eq_one.mpr (by norm_num)).dvd_of_dvd_mul_left this
    exact (hmy.of_isCoprime_of_dvd_left hdiv).symm
  · have hdiv : (h : ℤ) ∣ m' := by
      have e : (4 : ℤ) * m' = h * N := by exact_mod_cast hm'.symm.trans hmhN
      have : (h : ℤ) ∣ 4 * m' := ⟨N, e⟩
      rw [h3] at this ⊢
      exact (Int.isCoprime_iff_gcd_eq_one.mpr (by norm_num)).dvd_of_dvd_mul_left this
    exact (hmy.of_isCoprime_of_dvd_left hdiv).symm
  · rw [h3] at hmhN hcop ⊢
    have hyodd := diag_y_odd hg hy hm' hmhN hcop hz hxa
    have hy2 : IsCoprime (y : ℤ) 2 := by
      rw [Int.isCoprime_iff_gcd_eq_one]
      have : Nat.gcd y 2 = 1 := by
        rcases Nat.coprime_or_dvd_of_prime Nat.prime_two y with h | h
        · exact Nat.coprime_comm.mp h
        · exact absurd h hyodd
      exact_mod_cast this
    have := hy2.pow (m := 2) (n := 2)
    norm_num at this
    exact this

/-- the position of `x` in its class: `x = z + aN`, `0 < a < h`, `gcd(a, h) = 1`, `m = hN` -/
lemma diag_pos {m x h : ℕ} {z : ℤ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hz : z = 2 ∨ z = -2)
    (hhdef : h = m / Int.gcd (m : ℤ) ((x : ℤ) - z)) (hh1 : 3 ≤ h ∧ h ≤ 9) :
    ∃ a N : ℕ, 0 < a ∧ a < h ∧ Nat.gcd a h = 1 ∧ m = h * N ∧ 0 < N ∧ (x : ℤ) = z + a * N := by
  have hm0 : 0 < m := by omega
  set G : ℕ := Int.gcd (m : ℤ) ((x : ℤ) - z) with hGdef
  have hGm : G ∣ m := by have := Int.gcd_dvd_left (m : ℤ) ((x : ℤ) - z); exact_mod_cast this
  have hG0 : 0 < G := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm0.ne')
  have hmhG : m = h * G := by rw [hhdef]; exact (Nat.div_mul_cancel hGm).symm
  have hG1 : G ≠ 1 := by intro h1; rw [h1] at hmhG; omega
  have hG2 : 2 ≤ G := by omega
  obtain ⟨a', ha'⟩ : (G : ℤ) ∣ (x : ℤ) - z := Int.gcd_dvd_right _ _
  have hmR : (m : ℤ) = h * G := by exact_mod_cast hmhG
  have hxR1 : (1 : ℤ) ≤ x := by exact_mod_cast hx1
  have hxRm : (x : ℤ) < m := by exact_mod_cast hxm
  have hzb : -2 ≤ z ∧ z ≤ 2 := by rcases hz with h | h <;> rw [h] <;> norm_num
  have hGR : (2 : ℤ) ≤ G := by exact_mod_cast hG2
  have hhR : (3 : ℤ) ≤ h := by exact_mod_cast hh1.1
  have ha'0 : 0 < a' := by
    rcases lt_trichotomy a' 0 with hneg | h0 | hpos
    · exfalso
      have : (G : ℤ) * a' ≤ G * (-1) := mul_le_mul_of_nonneg_left (by omega) (by positivity)
      linarith
    · exfalso
      rw [h0, mul_zero] at ha'
      have : G = m := by rw [hGdef, ha', Int.gcd_zero_right, Int.natAbs_natCast]
      rw [this] at hmhG
      have : m * 1 = m * h := by linarith
      have := Nat.eq_of_mul_eq_mul_left hm0 this
      omega
    · exact hpos
  have ha'h : a' < h := by
    by_contra hge; push_neg at hge
    have h1 : (G : ℤ) * h ≤ G * a' := mul_le_mul_of_nonneg_left hge (by positivity)
    have ha'h' : a' = h := by
      by_contra hne
      have h2 : (h : ℤ) + 1 ≤ a' := by omega
      have h3 : (G : ℤ) * (h + 1) ≤ G * a' := mul_le_mul_of_nonneg_left h2 (by positivity)
      linarith
    rw [ha'h'] at ha'
    have : G = m := by
      rw [hGdef, ha', show (G : ℤ) * h = m by rw [hmR]; ring, Int.gcd_self, Int.natAbs_natCast]
    rw [this] at hmhG
    have : m * 1 = m * h := by linarith
    have := Nat.eq_of_mul_eq_mul_left hm0 this
    omega
  refine ⟨a'.toNat, G, by omega, by omega, ?_, hmhG, hG0, ?_⟩
  · have haR : ((a'.toNat : ℕ) : ℤ) = a' := Int.toNat_of_nonneg ha'0.le
    have e : Int.gcd ((h : ℤ) * G) ((a'.toNat : ℤ) * G) = G := by
      rw [← hmR, haR, show a' * (G : ℤ) = (x : ℤ) - z by linarith]
    rw [Int.gcd_mul_right, Int.natAbs_natCast, Int.gcd_natCast_natCast] at e
    have : Nat.gcd h a'.toNat = 1 := Nat.eq_of_mul_eq_mul_right hG0 (e.trans (one_mul G).symm)
    rw [Nat.gcd_comm]; exact this
  · have haR : ((a'.toNat : ℕ) : ℤ) = a' := Int.toNat_of_nonneg ha'0.le
    rw [haR]; linarith

/-- the §5 digit is a case of the certificate: `caseOK` holds for its residue data -/
theorem diag_case {m x Q : ℕ} {A u : ℤ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 4) (hQ : Q = 3 ∨ Q = 4)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = 4 * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u = 2 * Q ∨ u = -(2 * Q)) {h : ℕ} (hhdef : h = m / Int.gcd (m : ℤ) ((x : ℤ) - u / Q))
    (hh : (Q = 3 ∧ (h = 3 ∨ h = 9)) ∨ (Q = 4 ∧ h = 4)) :
    ∃ n a B : ℕ, caseOK h n a (u / Q) B = true ∧ m % (4 * h ^ 3 * h) = h * n ∧
      (x : ℤ) = u / Q + a * (m / h) := by
  have hQpos : 0 < Q := by rcases hQ with rfl | rfl <;> norm_num
  have hQ0 : (Q : ℤ) ≠ 0 := by exact_mod_cast hQpos.ne'
  obtain ⟨z, hzdef⟩ : ∃ z : ℤ, z = u / Q := ⟨_, rfl⟩
  rw [← hzdef] at hhdef ⊢
  have hzu : u = (Q : ℤ) * z := by
    rw [hzdef]; rcases hu with hu | hu <;> rw [hu]
    · rw [show (2 : ℤ) * Q = Q * 2 by ring, Int.mul_ediv_cancel_left _ hQ0]
    · rw [show -((2 : ℤ) * Q) = Q * (-2) by ring, Int.mul_ediv_cancel_left _ hQ0]
  have hz : z = 2 ∨ z = -2 := by
    rcases hu with hu | hu
    · left; rw [hu] at hzu; exact (mul_left_cancel₀ hQ0 (by linarith)).symm
    · right; rw [hu] at hzu; exact (mul_left_cancel₀ hQ0 (by linarith)).symm
  have hz2 : z ^ 2 = 4 := by rcases hz with h | h <;> rw [h] <;> norm_num
  have hh1 : 3 ≤ h ∧ h ≤ 9 := by rcases hh with ⟨_, h3 | h3⟩ | ⟨_, h3⟩ <;> omega
  have hhpos : 0 < h := by omega
  obtain ⟨a, N, ha0, hah, hcop, hmhN, hN0, hxa⟩ := diag_pos hm hx1 hxm hz hhdef hh1
  have hmh : m / h = N := by rw [hmhN, Nat.mul_div_cancel_left _ hhpos]
  obtain ⟨n, hn⟩ : ∃ n, n = N % (4 * h ^ 3) := ⟨_, rfl⟩
  obtain ⟨q, hq⟩ : ∃ q, q = N / (4 * h ^ 3) := ⟨_, rfl⟩
  have hNnq : N = n + 4 * h ^ 3 * q := by rw [hn, hq]; exact (Nat.mod_add_div N (4 * h ^ 3)).symm
  have hNnqR : (N : ℤ) = n + 4 * h ^ 3 * q := by exact_mod_cast hNnq
  -- x even, y, m'
  have h4m : 4 ∣ m := hg ▸ Nat.gcd_dvd_left m (x ^ 2)
  have h4x : 4 ∣ x ^ 2 := hg ▸ Nat.gcd_dvd_right m (x ^ 2)
  have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (dvd_trans ⟨2, rfl⟩ h4x)
  obtain ⟨y, hy⟩ := h2x
  have hxy : (x : ℤ) = 2 * y := by exact_mod_cast hy
  obtain ⟨m', hm'⟩ := h4m
  have hmy : Nat.gcd m' (y ^ 2) = 1 := by
    have : gN m x = 4 * Nat.gcd m' (y ^ 2) := by
      unfold gN; rw [hm', hy, show (2 * y) ^ 2 = 4 * y ^ 2 by ring, Nat.gcd_mul_left]
    omega
  have hmyZ : IsCoprime (m' : ℤ) ((y : ℤ) ^ 2) := by
    rw [Int.isCoprime_iff_gcd_eq_one]; exact_mod_cast hmy
  -- Q·E′(N) = 4hA
  obtain ⟨E', hE'⟩ : ∃ E' : ℤ, E' = 12 * a + N * (3 * z * a * a + a * a * a * N) := ⟨_, rfl⟩
  have hx3 : (x : ℤ) ^ 3 = z ^ 3 + N * E' := by
    rw [hxa, hE']; linear_combination (3 * (a : ℤ) * N) * hz2
  have hmR : (m : ℤ) = h * N := by exact_mod_cast hmhN
  have hQE : (Q : ℤ) * E' = 4 * h * A := by
    have hz3 : z ^ 3 = 4 * z := by rw [show z ^ 3 = z * z ^ 2 by ring, hz2]; ring
    have h1 : (Q : ℤ) * (z ^ 3 + N * E') = 4 * ((h * N : ℤ) * A + Q * z) := by
      rw [← hx3, hrel, hmR, hzu]
    have h2 : (N : ℤ) * ((Q : ℤ) * E' - 4 * h * A) = 0 := by rw [hz3] at h1; linear_combination h1
    rcases mul_eq_zero.mp h2 with h3 | h3
    · exfalso; have : (0 : ℤ) < N := by exact_mod_cast hN0
      omega
    · linarith
  have hk : E' = cE n a z + 4 * h ^ 3 * (q * ((3 * z * a * a + a * a * a * N) + n * a * a * a)) := by
    rw [hE']; unfold cE cpsi; rw [hNnqR]; ring
  have hqOf : qOf h = Q := by
    unfold qOf; rcases hh with ⟨hq', h3 | h3⟩ | ⟨hq', h3⟩ <;> subst hq' <;> rw [h3] <;> norm_num
  set k : ℤ := q * ((3 * z * a * a + a * a * a * N) + n * a * a * a)
  have c11 : qOf h * cE n a z = 4 * h * (A - Q * h ^ 2 * k) := by
    rw [hqOf]; have := hQE; rw [hk] at this; linear_combination this
  have c12 : Int.gcd (A - Q * h ^ 2 * k) (qOf h) = 1 := by
    rw [hqOf, show A - (Q : ℤ) * h ^ 2 * k = A + Q * (-(h ^ 2 * k)) by ring, ← Int.isCoprime_iff_gcd_eq_one]
    exact (Int.isCoprime_iff_gcd_eq_one.mpr hco).symm.add_mul_left_left _
  -- Y
  have hx0 : cx0 n a z = 2 * ((y : ℤ) - 2 * a * h ^ 3 * q) := by
    unfold cx0
    have : (x : ℤ) = z + a * (n + 4 * h ^ 3 * q) := by rw [hxa, hNnqR]
    rw [hxy] at this; linarith
  have hY : cY n a z = ((y : ℤ) - 2 * a * h ^ 3 * q) ^ 2 := by
    unfold cY; rw [hx0, show 2 * ((y : ℤ) - 2 * a * h ^ 3 * q) * (2 * ((y : ℤ) - 2 * a * h ^ 3 * q)) =
      ((y : ℤ) - 2 * a * h ^ 3 * q) ^ 2 * 4 by ring, Int.mul_ediv_cancel _ (by norm_num)]
  have hYcong : (h : ℤ) ∣ cY n a z - (y : ℤ) ^ 2 := by
    rw [hY]
    exact ⟨(2 * a * h ^ 2 * q) * (2 * a * h ^ 3 * q - 2 * y), by ring⟩
  have hyh := diag_yh hg hy hm' hmyZ hmhN (by rcases hh with ⟨_, h3 | h3⟩ | ⟨_, h3⟩ <;> omega) hcop hz hxa
  have hYh : IsCoprime (cY n a z) (h : ℤ) := by
    obtain ⟨t, ht⟩ := hYcong
    have : cY n a z = (y : ℤ) ^ 2 + h * t := by linarith
    rw [this]
    exact hyh.add_mul_left_left t
  obtain ⟨u', v', huv⟩ := hYh
  have hhZ : (0 : ℤ) < h := by exact_mod_cast hhpos
  obtain ⟨B, hBdef⟩ : ∃ B : ℕ, B = ((-cc0 n a z * u') % h).toNat := ⟨_, rfl⟩
  have hBR : (B : ℤ) = (-cc0 n a z * u') % h := by rw [hBdef]; exact Int.toNat_of_nonneg (Int.emod_nonneg _ hhZ.ne')
  have hBlt : B < h := by
    have := Int.emod_lt_of_pos (-cc0 n a z * u') hhZ
    omega
  have c13 : ((B : ℤ) * cY n a z + cc0 n a z) % h = 0 := by
    rw [hBR]
    have e : (((-cc0 n a z * u') % h) * cY n a z + cc0 n a z) =
        h * (cc0 n a z * v' - (-cc0 n a z * u') / h * cY n a z) := by
      have := Int.emod_def (-cc0 n a z * u') h
      rw [this]; linear_combination (-cc0 n a z) * huv
    rw [e, Int.mul_emod_right]
  have hnm' : h * n + 4 * (h * h ^ 3 * q) = 4 * m' := by
    rw [← hm', hmhN, hNnq]; ring
  have c10 : Int.gcd (Int.gcd ((h * n / 4 : ℕ) : ℤ) (cY n a z)) h = 1 := by
    have hle : h * h ^ 3 * q ≤ m' := by omega
    have e1 : h * n = 4 * (m' - h * h ^ 3 * q) := by omega
    have hn4 : ((h * n / 4 : ℕ) : ℤ) = m' - h ^ 4 * q := by
      rw [e1, Nat.mul_div_cancel_left _ (by norm_num)]
      push_cast [hle]; ring
    rw [hn4]
    exact gcd_cong_one (a := (m' : ℤ)) (b := (y : ℤ) ^ 2) ⟨-(h ^ 3 * q), by ring⟩ hYcong hmyZ
  refine ⟨n, a, B, caseOK_intro (A' := A - Q * h ^ 2 * k) ?_ ?_ ha0 hah hcop hz hBlt ?_ ?_ c10 c11 c12 c13, ?_, ?_⟩
  · rcases hh with ⟨_, h3 | h3⟩ | ⟨_, h3⟩ <;> omega
  · rw [hn]; exact Nat.mod_lt _ (by positivity)
  · omega
  · rw [hx0]; simp
  · rw [hmhN, show 4 * h ^ 3 * h = h * (4 * h ^ 3) by ring, Nat.mul_mod_mul_left, hn]
  · rw [hmR, Int.mul_ediv_cancel_left _ (by exact_mod_cast hhpos.ne')]; exact hxa

/-- a §5 diagonal input is impossible (I1 `diag_h`, the digit's case, `Cover`, I2 `leaf_sound`) -/
theorem diag_contra {m x Q : ℕ} {A u R : ℤ} (hm : 16000000 ≤ m) (hm9 : m < 10 ^ 9) (hA : Adm m) (hx1 : 1 ≤ x)
    (hxm : x < m) (hL : Long (m + 1) x) (hg : gN m x = 4) (hQ : Q = 3 ∨ Q = 4)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = 4 * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u = 2 * Q ∨ u = -(2 * Q)) (hR : R * (x : ℤ) ^ 2 ≡ 4 [ZMOD (m : ℤ)])
    (hr : rN (ZN m Q x) R 1 (-1) ≤ 2) {leaves : List Leaf} (hC : Cover leaves) : False := by
  have hdh := diag_h hm hA hx1 hxm hg hQ hrel hco hu hR hr
  simp only at hdh
  obtain ⟨h, hhdef⟩ : ∃ h : ℕ, h = m / Int.gcd (m : ℤ) ((x : ℤ) - u / Q) := ⟨_, rfl⟩
  rw [← hhdef] at hdh
  have hh : (Q = 3 ∧ (h = 3 ∨ h = 9)) ∨ (Q = 4 ∧ h = 4) := by
    rcases hQ with hq | hq
    · exact Or.inl ⟨hq, hdh.1 hq⟩
    · exact Or.inr ⟨hq, hdh.2 hq⟩
  obtain ⟨n, a, B, hcase, hmod, hx⟩ := diag_case hm hx1 hxm hg hQ hrel hco hu hhdef hh
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hm9R : (m : ℝ) < 10 ^ 9 := by exact_mod_cast hm9
  have hmpos : (0 : ℝ) < m := by linarith
  set t : ℝ := 16000000 * 2 ^ 24 / m with htdef
  have ht1 : (lo0 : ℝ) ≤ t := by
    rw [htdef, le_div_iff₀ hmpos]; unfold lo0; push_cast; nlinarith
  have ht2 : t ≤ (sTop : ℝ) := by
    rw [htdef, div_le_iff₀ hmpos]; unfold sTop; push_cast; nlinarith
  have leaf : ∀ ε : ℤ, (ε = 1 ∨ ε = -1) → ∃ L ∈ leaves, L.check = true ∧ L.ε = ε ∧
      m % (4 * L.h ^ 3 * L.h) = L.h * L.Nres ∧ (x : ℤ) = L.z + L.a * (m / L.h) ∧
      (L.lo : ℝ) ≤ t ∧ t ≤ L.hi := by
    intro ε hε
    obtain ⟨L, hLm, hkey, hc, hlo, hhi⟩ := cover_sound hC (mem_cases69 hcase hε) ht1 ht2
    simp only [Leaf.key, Prod.mk.injEq] at hkey
    obtain ⟨k1, k2, k3, k4, k5, k6⟩ := hkey
    refine ⟨L, hLm, hc, k6, ?_, ?_, hlo, hhi⟩
    · rw [k1, k2]; exact hmod
    · rw [k1, k3, k4]; exact hx
  have hlam : ∀ L : Leaf, (L.lo : ℝ) ≤ t → t ≤ L.hi →
      (L.lo : ℝ) / (16000000 * 2 ^ 24) ≤ 1 / (m : ℝ) ∧ 1 / (m : ℝ) ≤ (L.hi : ℝ) / (16000000 * 2 ^ 24) := by
    intro L h1 h2
    rw [htdef] at h1 h2
    constructor
    · rw [div_le_div_iff₀ (by norm_num) hmpos]
      rw [le_div_iff₀ hmpos] at h1; linarith
    · rw [div_le_div_iff₀ hmpos (by norm_num)]
      rw [div_le_iff₀ hmpos] at h2; linarith
  obtain ⟨L1, _, hc1, he1, hm1, hx1', hlo1, hhi1⟩ := leaf 1 (Or.inl rfl)
  obtain ⟨L2, _, hc2, he2, hm2, hx2', hlo2, hhi2⟩ := leaf (-1) (Or.inr rfl)
  have s1 := leaf_sound L1 hc1 hm (by omega) ⟨hm1, hx1'⟩ (hlam L1 hlo1 hhi1)
  have s2 := leaf_sound L2 hc2 hm (by omega) ⟨hm2, hx2'⟩ (hlam L2 hlo2 hhi2)
  unfold Long at hL
  rw [Nat.add_sub_cancel] at hL
  rcases hL with hJ | hK
  · exact s2.2 he2 hJ
  · exact s1.1 he1 hK

/-! ## J3 -/

/-- J3: the field from the ledger (`Ledger69'`, see `NOTES-A.md`) -/
theorem c12_69_of_ledger' {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4} {leaves : List Leaf}
    (hLd : Ledger69' rows lines leaves) : Field69 := by
  intro m x Q A u hm hm9 hA hx1 hxm hg1 hLong hrel hco hu hIn
  by_contra hnot
  have hm0 : 0 < m := by omega
  obtain ⟨s, bs, hrow⟩ : ∃ s bs, rowTbl (gN m x) (dN m x) = some (s, bs) := by
    rcases hIn with ⟨hg4, hd, _, _⟩ | ⟨s, bs, hrow, _⟩
    · rw [hg4]; rcases hd with hd | hd <;> rw [hd] <;> exact ⟨_, _, rfl⟩
    · exact ⟨s, bs, hrow⟩
  have hQ1 : 1 ≤ Q := by
    rcases hIn with ⟨_, _, hq, _⟩ | ⟨_, _, _, hq, _⟩
    · omega
    · exact hq
  have hdiv : Nat.gcd (gN m x) (Q * (rowTbl (gN m x) (dN m x)).elim 1 Prod.fst) ∣ u.natAbs := by
    rw [hrow]
    have := step_dvd (Q := Q) hm0 hA hx1 hrel hrow
    exact Int.natCast_dvd.mp this
  obtain ⟨e, he, heg, hed, heQ, het⟩ := hLd.complete _ _ _ _ hIn hnot hdiv
  have hx1m := hx1
  obtain ⟨R, hR, D, hD, hcap⟩ := row_sound' e.1 e.2 (hLd.rows_ok e he) hm hA hx1 hxm hLong heg.symm hed.symm
    (by rw [heg]; exact hg1) (by rw [heQ]; exact hQ1) (by rw [heQ]; exact hrel) (by rw [heQ]; exact hco)
    het.symm hu
  rw [heQ] at hcap
  have hr1 : 1 ≤ rN (ZN m Q x) R D.1 D.2 := rN_pos (Z_pos hm0) R _ _
  obtain ⟨N, hN, hDeq, hall⟩ := hLd.lines_cover e he D hD (le_trans hr1 hcap)
  have hrD : rN (ZN m Q x) R D.1 D.2 = rN (ZN m Q x) R 1 (-(N : ℤ)) := by rw [hDeq]; simp
  rcases hall _ hr1 hcap with ⟨l, hl, lg, ld, lQ, lt, lN, lr⟩ | ⟨g4, hQ34, ht2, hN1, hr2⟩ | ⟨g4, d4, Q4, t8⟩
  · -- a checked retest
    have hlQ : l.Q = Q := lQ.trans heQ
    apply line_contra l (hLd.lines_ok l hl) hm hA hx1 hxm hLong (lg.trans heg).symm (ld.trans hed).symm
      (by rw [hlQ]; exact hQ1) (by rw [hlQ]; exact hrel) (by rw [hlQ]; exact hco) (by rw [lt, het]) hu
      (by rw [lN]; exact hN) R hR
    rw [hlQ, lN, lr, hrD]
  · -- the §5 diagonal
    rw [heg] at g4
    rw [heQ] at hQ34 ht2
    rw [het] at ht2
    have hu2 : u = 2 * Q ∨ u = -(2 * Q) := by
      rcases Int.natAbs_eq u with h' | h' <;> rw [ht2] at h' <;> push_cast at h'
      · exact Or.inl h'
      · exact Or.inr h'
    rw [hrD, hN1] at hr2
    rw [g4] at hrel hR
    exact diag_contra hm hm9 hA hx1 hxm hLong g4 hQ34 hrel hco hu2 hR (by simpa using hr2) hLd.cover
  · -- (4, 4, 4, 8): impossible by parity (A8)
    rw [heg] at g4
    rw [hed] at d4
    rw [heQ] at Q4
    rw [het] at t8
    subst Q4
    rw [g4] at hrel
    exact no_4_4_4_8 hm0 hx1 g4 d4 (by exact_mod_cast hrel) hco t8

end F12S.R6
