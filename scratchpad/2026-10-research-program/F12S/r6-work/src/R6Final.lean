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
  have h2 := hmax.trans (hf'.trans (h.trans_eq (add_assoc _ _ _).symm))
  clear hf hsplit hJ hI hL1 hprodJ hprodI hbase eJ eI hU hV hf' h hmax
  have h3 := lt_of_le_of_lt h2 (by convert hineq using 3)
  exact absurd h3 (lt_irrefl _)

end F12S.R6
