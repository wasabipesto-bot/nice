import R12C6Five
import R12C0Cube
import R14A0T
import R15C4bGrid
import R15N1aW
import R15Defs

/-!
# Round 15, leg C6 (`R15C6Seven`): TD (7), with the rational table

Leg C6 of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model module: `R12C6Five` (constants `7.59`, `.06`, `r ≤ 3`, `q ≤ 47`, `|t| ≤ 200`).
The model's general kernels (`c6_DT_le_one`, `c6_main`, `c6_sum`, `c6_Cq`, `c6_far`, `c6_theta`) are used as they
are; `c6_weight41` and `c6_index41` are the model's `c6_weight`, `c6_index` with `K = 3, 24`, `w24`, `7.59` and
`T ≥ .04199m`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `K/d`: `3` for `d = 1, 8` and `1` for `d = 3` -/
def c6_Kd41 (d : ℕ) : ℕ := if d = 3 then 1 else 3

lemma c6_cop3_41 {Z : ℤ} (h3 : ¬ (3 : ℤ) ∣ Z) : IsCoprime (3 : ℤ) Z := by
  have : Z % 3 = 1 ∨ Z % 3 = 2 := by omega
  rcases this with h1 | h1
  · exact ⟨-(Z / 3), 1, by omega⟩
  · exact ⟨-(2 * (Z / 3) + 1), 2, by omega⟩

/-- the weight of a grid index: `2f(h_j/b) ≤ min(1, 2f(j/K) + 2/m₁) ≤ w24(j·24/K)` -/
lemma c6_weight41 {m K j : ℕ} (hm : 3 * 2 ^ 58 ≤ m) (hK : K = 3 ∨ K = 24) (hKm : K ∣ m) (hj1 : 1 ≤ j)
    (hj2 : j ≤ 2 * K - 1) :
    2 * Fmin (((j * (m / K) : ℕ) : ℝ) / ((m : ℝ) + 1)) ≤ ((w24 (j * (24 / K)) : ℚ) : ℝ) := by
  have hK0 : 0 < K := by rcases hK with rfl | rfl <;> norm_num
  have hKR : (0 : ℝ) < K := by exact_mod_cast hK0
  have hmR : (3 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hm
  have hm0 : (0 : ℝ) < m := by linarith [show (0 : ℝ) < 3 * 2 ^ 58 by norm_num]
  set y : ℝ := (j : ℝ) / K with hy
  have hx : ((j * (m / K) : ℕ) : ℝ) / ((m : ℝ) + 1) = y * m / (m + 1) := by
    rw [hy, Nat.cast_mul, Nat.cast_div hKm hKR.ne']
    field_simp
  rw [hx]
  have hjR : (j : ℝ) ≤ 2 * K - 1 := by
    have : ((j : ℕ) : ℝ) ≤ ((2 * K - 1 : ℕ) : ℝ) := by exact_mod_cast hj2
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; exact this
  have hy0 : 0 ≤ y := by positivity
  have hy2 : y ≤ 2 := by rw [hy, div_le_iff₀ hKR]; linarith
  set x : ℝ := y * m / (m + 1) with hxdef
  have hx0 : 0 ≤ x := by positivity
  have hxy : y - x = y / (m + 1) := by rw [hxdef]; field_simp; ring
  have hxy0 : 0 ≤ y - x := by rw [hxy]; positivity
  have hxy2 : y - x ≤ 2 / (3 * 2 ^ 58) := by
    rw [hxy]
    calc y / ((m : ℝ) + 1) ≤ 2 / ((m : ℝ) + 1) := div_le_div_of_nonneg_right hy2 (by positivity)
      _ ≤ 2 / (3 * 2 ^ 58) := div_le_div_of_nonneg_left (by norm_num) (by norm_num) (by linarith)
  have hx2 : x ≤ 2 := by linarith
  have hLip : 2 * Fmin x ≤ 2 * Fmin y + (y - x) := by
    unfold Fmin
    rw [if_pos (by rw [abs_of_nonneg hx0]; exact hx2), if_pos (by rw [abs_of_nonneg hy0]; exact hy2),
      abs_of_nonneg hx0, abs_of_nonneg hy0]
    have h1 : Real.sin (π * x) - Real.sin (π * y) ≤ π * (y - x) := by
      have := Real.abs_sin_sub_sin_le (π * x) (π * y)
      rw [show π * x - π * y = -(π * (y - x)) by ring, abs_neg,
        abs_of_nonneg (mul_nonneg Real.pi_pos.le hxy0)] at this
      exact le_trans (le_abs_self _) this
    have h2 : Real.sin (π * x) / π - Real.sin (π * y) / π ≤ y - x := by
      rw [← sub_div, div_le_iff₀ Real.pi_pos]; linarith
    linarith
  have hw := w24_le (j := j * (24 / K)) (by rcases hK with rfl | rfl <;> omega)
    (by rcases hK with rfl | rfl <;> omega)
  have hj' : ((j * (24 / K) : ℕ) : ℝ) / 24 = y := by
    rw [hy]; rcases hK with rfl | rfl <;> push_cast <;> norm_num <;> ring
  rw [hj'] at hw
  refine le_trans ?_ hw
  apply le_min
  · have := c5_Fmin_le x; linarith
  · linarith

set_option maxHeartbeats 1000000 in
open WeylTop in
/-- one grid index: `2f(h_j/b)·|U(h_j)| ≤ [q | N]·w·C(r)·min(1, (7.59qr/(N|t|))²) + 552123/T²` -/
lemma c6_index41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 47)
    (ht0 : t ≠ 0) (ht : |t| ≤ 200) (hco : Int.gcd H q = 1) (hrelq : (q : ℤ) * Z = (m : ℤ) * H + t)
    {j : ℕ} (hj1 : 1 ≤ j) (hj2 : j ≤ 2 * Kg14 d - 1) :
    2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
        ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖ ≤
      ((if q ∣ Ng14 d j then w24 (j * (24 / Kg14 d)) * Cq (rg41 d j) *
          min 1 ((((759 * q * rg41 d j : ℕ) : ℚ) / ((100 * Ng14 d j * t.natAbs : ℕ) : ℚ)) ^ 2) else 0 : ℚ) : ℝ) +
        552123 / (T41 m : ℝ) ^ 2 := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 3 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 864691128455135232 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E41 m
  have hT1 : 1 ≤ T41 m := by show 1 ≤ (E41 m - 5) / 2; omega
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hTR := t41_ge (m := m) (by omega)
  have hMR : (3 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hMR' : (864691128455135232 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hm0R : (0 : ℝ) < m := by linarith
  have hT1R : (1 : ℝ) ≤ T41 m := by exact_mod_cast hT1
  have hT0R : (0 : ℝ) < T41 m := by linarith
  -- the weight
  have hK : Kg14 d = 3 ∨ Kg14 d = 24 := by
    unfold Kg14; split_ifs
    · exact Or.inr rfl
    · exact Or.inl rfl
  have e3 : (m / Kg14 d) * d * c6_Kd41 d = m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · show 3 * 2 ^ i / 3 * 1 * 3 = 3 * 2 ^ i; omega
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      rw [hk, pow_add, show (2 : ℕ) ^ 3 = 8 from rfl]
      show 3 * (2 ^ k * 8) / 24 * 8 * 3 = 3 * (2 ^ k * 8)
      omega
    · show 3 * 2 ^ i / 3 * 3 * 1 = 3 * 2 ^ i; omega
  have hKm : Kg14 d ∣ m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · exact ⟨2 ^ i, rfl⟩
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      exact ⟨2 ^ k, by rw [hk, pow_add]; show 3 * (2 ^ k * 2 ^ 3) = 24 * 2 ^ k; ring⟩
    · exact ⟨2 ^ i, rfl⟩
  have hw := c6_weight41 hmbig hK hKm hj1 hj2
  have hW0 : 0 ≤ 2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) := by
    have := x2_Fmin_nonneg (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)); linarith
  have hW1 : 2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) ≤ 1 := by
    have := c5_Fmin_le (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)); linarith
  -- the grid data `e`, `r`, `N` (as in C5)
  obtain ⟨e, he⟩ : ∃ e, e = Nat.gcd j (c6_Kd41 d) := ⟨_, rfl⟩
  have he0 : 0 < e := by rw [he]; exact Nat.gcd_pos_of_pos_left _ hj1
  obtain ⟨r, hr⟩ : ∃ r, r = c6_Kd41 d / e := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N, N = j / e := ⟨_, rfl⟩
  have hrg : rg41 d j = r := by
    rw [hr, he]; unfold rg41 c6_Kd41; split_ifs <;> simp
  have hNg : Ng14 d j = N := by
    rw [hN, he]; unfold Ng14 c6_Kd41; split_ifs <;> simp
  rw [hrg, hNg]
  have e1 : N * e = j := by rw [hN, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have e2 : r * e = c6_Kd41 d := by rw [hr, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
  have hcopNr : Nat.Coprime N r := by
    rw [hN, hr, he]; exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left _ hj1)
  have hKd3 : c6_Kd41 d ∣ 3 := by unfold c6_Kd41; split_ifs <;> norm_num
  have hrKd : r ∣ c6_Kd41 d := Dvd.intro e e2
  have hr3 : r ∣ 3 := hrKd.trans hKd3
  have hr9 : r ∣ 9 := hr3.trans ⟨3, rfl⟩
  have hr1 : 1 ≤ r := Nat.pos_of_dvd_of_pos hr3 (by norm_num)
  have hrodd : r % 2 = 1 := Nat.odd_iff.mp ((by decide : Odd 3).of_dvd_nat hr3)
  have hrR : (r : ℝ) ≤ 9 := by
    have : r ≤ 3 := Nat.le_of_dvd (by norm_num) hr3
    exact_mod_cast (show r ≤ 9 by omega)
  have hr9' : r ≤ 9 := by have := Nat.le_of_dvd (by norm_num) hr3; omega
  have hN1 : 1 ≤ N := by
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · rw [h0, zero_mul] at e1; omega
    · exact h0
  have hK24 : Kg14 d ≤ 24 := by rcases hK with h | h <;> omega
  have hN47 : N ≤ 47 := by
    have : N ≤ N * e := Nat.le_mul_of_pos_right N he0
    omega
  have hrelN : j * (m / Kg14 d) * d * r = N * m := by
    have key : j * (m / Kg14 d) * d * r * e = N * m * e := by
      calc j * (m / Kg14 d) * d * r * e = j * ((m / Kg14 d) * d * (r * e)) := by ring
        _ = j * m := by rw [e2, e3]
        _ = N * m * e := by rw [← e1]; ring
    exact Nat.eq_of_mul_eq_mul_right he0 key
  have hrelZ : (j : ℤ) * ((m : ℤ) / (Kg14 d : ℤ)) * d * r = N * m := by exact_mod_cast hrelN
  obtain ⟨Aint, hAint⟩ : ∃ a : ℤ, a = (N : ℤ) * Z := ⟨_, rfl⟩
  have hrel : ((j * (m / Kg14 d) : ℕ) : ℤ) * X * r = Aint * m := by
    rw [hAint, hT.hX]; push_cast; linear_combination Z * hrelZ
  have hlin : (m : ℤ) ∣ ((j * (m / Kg14 d) : ℕ) : ℤ) * c₁ * r := by
    obtain ⟨c', hc'⟩ := hT.lin
    exact ⟨N * c', by rw [hc']; push_cast; linear_combination c' * hrelZ⟩
  have hZr : IsCoprime (r : ℤ) Z := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd3, _⟩
    · exact (c6_cop3_41 h3).of_isCoprime_of_dvd_left (by exact_mod_cast hr3)
    · subst hd3
      have : r ∣ 1 := hrKd
      exact isCoprime_one_left.of_isCoprime_of_dvd_left (by exact_mod_cast this)
  have hA : Int.gcd Aint r = 1 := by
    rw [hAint]
    exact Int.isCoprime_iff_gcd_eq_one.mp ((Nat.isCoprime_iff_coprime.mpr hcopNr).mul_left hZr.symm)
  have hc := cube_bounds (m := m) (by omega) c₀ hT.eta (T := T41 m) hT1 k₀ hr1 hA hrel hlin
  dsimp only at hc
  obtain ⟨-, -, b3, b4⟩ := hc
  have hr2 : ¬ (r % 2 = 0) := by omega
  rw [if_neg hr2, add_zero, x3_rpow] at b3
  rw [if_neg hr2] at b4
  simp only [add_zero] at b4
  have hU0 := norm_nonneg (Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ))
  by_cases hqN : q ∣ N
  · rw [if_pos hqN]
    obtain ⟨N', hN'⟩ := hqN
    have hN'1 : 1 ≤ N' := by
      rcases Nat.eq_zero_or_pos N' with h0 | h0
      · rw [h0, mul_zero] at hN'; omega
      · exact h0
    have hN'47 : N' ≤ 47 := by
      have : N' ≤ q * N' := Nat.le_mul_of_pos_left N' (by omega)
      omega
    have hrelR : (q : ℝ) * Z = m * H + t := by exact_mod_cast hrelq
    set c : ℝ := (η : ℝ) * N' * t / m with hc
    have hηR : (η : ℝ) = 1 ∨ (η : ℝ) = -1 := by
      rcases hT.eta with h | h
      · left; rw [h]; norm_num
      · right; rw [h]; norm_num
    have hηa : |(η : ℝ)| = 1 := by rcases hηR with h | h <;> rw [h] <;> norm_num
    have hN'R1 : (1 : ℝ) ≤ N' := by exact_mod_cast hN'1
    have hN'R : (N' : ℝ) ≤ 47 := by exact_mod_cast hN'47
    have htR : |(t : ℝ)| ≤ 200 := by rw [← Int.cast_abs]; exact_mod_cast ht
    have ht0R : (0 : ℝ) < |(t : ℝ)| := abs_pos.mpr (by exact_mod_cast ht0)
    have hca : |c| = N' * |(t : ℝ)| / m := by
      rw [hc, abs_div, abs_mul, abs_mul, hηa, abs_of_pos hm0R, abs_of_nonneg (Nat.cast_nonneg N')]; ring
    have hNt : (N' : ℝ) * |(t : ℝ)| ≤ 47 * 200 := mul_le_mul hN'R htR (abs_nonneg _) (by norm_num)
    have hca2 : |c| ≤ 1 / 2 := by
      rw [hca, div_le_iff₀ hm0R]; linarith
    have hsum : ∑ j' ∈ range r, DT (T41 m) (((η : ℝ) * Aint / m + j') / r) =
        ∑ j' ∈ range r, DT (T41 m) ((c + j') / r) := by
      rw [← c0_sum_shift (T41 m) r hr1 c (η * N' * H)]
      refine sum_congr rfl (fun j' _ => ?_)
      congr 2
      rw [hc, hAint]
      push_cast
      rw [hN']
      push_cast
      field_simp
      linear_combination (η : ℝ) * N' * hrelR
    rw [hsum] at b4
    have hS := c6_sum (T41 m) r hT1 hr1 hr9' c hca2
    have hrR0 : (0 : ℝ) < r := by exact_mod_cast hr1
    have hz0 : c / r ≠ 0 := by
      apply div_ne_zero _ hrR0.ne'
      rw [hc]
      apply div_ne_zero _ hm0R.ne'
      apply mul_ne_zero (mul_ne_zero _ (by positivity)) (by exact_mod_cast ht0)
      rcases hηR with h | h <;> rw [h] <;> norm_num
    have hza : |c / r| = N' * |(t : ℝ)| / r / m := by
      rw [abs_div, hca, abs_of_pos hrR0]; ring
    have hz : |c / r| ≤ 1 / 1000 := by
      rw [hza, div_le_iff₀ hm0R, div_le_iff₀ hrR0]
      have : (1 : ℝ) ≤ r := by exact_mod_cast hr1
      have h1 : (1 / 1000 : ℝ) * m * 1 ≤ 1 / 1000 * m * r :=
        mul_le_mul_of_nonneg_left this (by positivity)
      linarith
    have hD1 := c6_DT_le_one (T41 m) hT1 (c / r)
    have hD2 := c6_main (T41 m) (c / r) hz0 hz
    have htn : ((t.natAbs : ℕ) : ℝ) = |(t : ℝ)| := by
      rw [← Int.cast_natCast, Int.natCast_natAbs, Int.cast_abs]
    have hqR : (1 : ℝ) ≤ q := by exact_mod_cast hq1
    have hq0' : (q : ℝ) ≠ 0 := by positivity
    have hN'0 : (N' : ℝ) ≠ 0 := by positivity
    have hr0' : (r : ℝ) ≠ 0 := hrR0.ne'
    have ht0' : |(t : ℝ)| ≠ 0 := ht0R.ne'
    have hB : 1 / ((T41 m : ℝ) ^ 2 * (314 / 100 * |c / r|) ^ 2) ≤
        (759 * (q : ℝ) * r / (100 * (N : ℝ) * ((t.natAbs : ℕ) : ℝ))) ^ 2 := by
      have ha0 : (0 : ℝ) < N' * |(t : ℝ)| / r := by positivity
      have hlow : 100 / 759 * (N' * |(t : ℝ)| / r) ≤ (T41 m : ℝ) * (314 / 100 * |c / r|) := by
        rw [hza]
        have h1 : (4199 / 100000 * m) * (314 / 100 * (N' * |(t : ℝ)| / r / m)) ≤
            (T41 m : ℝ) * (314 / 100 * (N' * |(t : ℝ)| / r / m)) :=
          mul_le_mul_of_nonneg_right hTR (by positivity)
        have h2 : (4199 / 100000 * (m : ℝ)) * (314 / 100 * (N' * |(t : ℝ)| / r / m)) =
            4199 / 100000 * (314 / 100) * (N' * |(t : ℝ)| / r) := by field_simp
        rw [h2] at h1
        have h3 := mul_le_mul_of_nonneg_right
          (show (100 / 759 : ℝ) ≤ 4199 / 100000 * (314 / 100) by norm_num) ha0.le
        linarith
      have e : 759 * (q : ℝ) * r / (100 * (N : ℝ) * ((t.natAbs : ℕ) : ℝ)) =
          1 / (100 / 759 * (N' * |(t : ℝ)| / r)) := by
        rw [hN', htn]; push_cast; field_simp
      rw [e, show 1 / ((T41 m : ℝ) ^ 2 * (314 / 100 * |c / r|) ^ 2) =
        (1 / ((T41 m : ℝ) * (314 / 100 * |c / r|))) ^ 2 by ring]
      apply pow_le_pow_left₀ (by positivity)
      exact one_div_le_one_div_of_le (by positivity) hlow
    have hDT0 : 0 ≤ DT (T41 m) (c / r) := by unfold DT; split_ifs <;> positivity
    have hmain : DT (T41 m) (c / r) ≤
        ((min 1 ((((759 * q * r : ℕ) : ℚ) / ((100 * N * t.natAbs : ℕ) : ℚ)) ^ 2) : ℚ) : ℝ) := by
      push_cast
      exact le_min hD1 (hD2.trans hB)
    have hM0 : (0 : ℝ) ≤ ((min 1 ((((759 * q * r : ℕ) : ℚ) / ((100 * N * t.natAbs : ℕ) : ℚ)) ^ 2) : ℚ) : ℝ) := by
      push_cast
      exact le_min zero_le_one (sq_nonneg _)
    obtain ⟨hC1, hC2⟩ := c6_Cq hr9
    rw [Rat.cast_mul, Rat.cast_mul]
    generalize ((min 1 ((((759 * q * r : ℕ) : ℚ) / ((100 * N * t.natAbs : ℕ) : ℚ)) ^ 2) : ℚ) : ℝ) = Mv at hmain hM0 ⊢
    generalize ((Cq r : ℚ) : ℝ) = Cv at hC1 ⊢
    have hsq0 : (0 : ℝ) ≤ 1 / √(r : ℝ) := by positivity
    have h1 : 1 / √(r : ℝ) * ∑ j' ∈ range r, DT (T41 m) ((c + j') / r) ≤
        1 / √(r : ℝ) * (DT (T41 m) (c / r) + 729 / (T41 m : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hS hsq0
    have h2 : 1 / √(r : ℝ) * DT (T41 m) (c / r) ≤ Cv * Mv :=
      mul_le_mul hC1 hmain hDT0 (le_trans hsq0 hC1)
    have h3 : 1 / √(r : ℝ) * (729 / (T41 m : ℝ) ^ 2) ≤ 729 / (T41 m : ℝ) ^ 2 :=
      mul_le_of_le_one_left (by positivity) hC2
    have hUb : ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖ ≤
        Cv * Mv + 729 / (T41 m : ℝ) ^ 2 := by
      refine b4.trans ?_
      rw [mul_add] at h1
      linarith
    have hwC : 0 ≤ Cv * Mv := mul_nonneg (le_trans hsq0 hC1) hM0
    have g4 : (729 : ℝ) / (T41 m : ℝ) ^ 2 ≤ 552123 / (T41 m : ℝ) ^ 2 :=
      div_le_div_of_nonneg_right (by norm_num) (by positivity)
    have hE10 : (0 : ℝ) ≤ 729 / (T41 m : ℝ) ^ 2 := by positivity
    generalize 729 / (T41 m : ℝ) ^ 2 = E1 at hUb g4 hE10
    generalize 552123 / (T41 m : ℝ) ^ 2 = E2 at g4 ⊢
    generalize ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖ = u at hUb ⊢
    generalize 2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) = W at hw hW0 hW1 ⊢
    generalize ((w24 (j * (24 / Kg14 d)) : ℚ) : ℝ) = wv at hw ⊢
    have g1 := mul_le_mul_of_nonneg_left hUb hW0
    have g2 := mul_le_mul_of_nonneg_right hw hwC
    have g3 : W * E1 ≤ E1 := mul_le_of_le_one_left hE10 hW1
    rw [mul_add] at g1
    linarith
  · rw [if_neg hqN, Rat.cast_zero, zero_add]
    have hnd : ¬ (q : ℤ) ∣ (N : ℤ) * H := by
      intro hdv
      have hcop : IsCoprime (q : ℤ) H := by
        have := Int.isCoprime_iff_gcd_eq_one.mpr hco
        exact this.symm
      exact hqN (by exact_mod_cast hcop.dvd_of_dvd_mul_right hdv)
    generalize hy : (Aint : ℝ) / m = y at b3
    have hθq : 1 / (2 * (q : ℝ)) ≤ |y - round y| := by
      rw [← hy, hAint]; push_cast
      exact c6_theta (by omega) hq1 (by omega) (by linarith) hrelq hnd _
    have hq47R : (q : ℝ) ≤ 47 := by exact_mod_cast hq
    have hq143R : (q : ℝ) ≤ 143 := by linarith
    have hq1R : (1 : ℝ) ≤ q := by exact_mod_cast hq1
    have hUf := c6_far b3 hθq (abs_sub_round y) hq1R hq143R (Nat.cast_nonneg r) hrR hT0R
    calc 2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖
        ≤ ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖ := mul_le_of_le_one_left hU0 hW1
      _ ≤ _ := hUf

/-- C6 `seven41` (TD (7), with the rational table): a relation `qZ = mH + t`, `gcd(q, H) = 1`, `q ≤ 47`,
`0 < |t| ≤ 200` of a tested phase gives `.44 ≤ S7q d q |t|` (from C4b, round 12's `cube_bounds`, N1a). Round
12's `five` with the constants of TD -/
theorem seven41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 47) (ht0 : t ≠ 0)
    (ht : |t| ≤ 200) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S7q d q t.natAbs := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 3 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 864691128455135232 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E41 m
  have hT1 : 1 ≤ T41 m := by show 1 ≤ (E41 m - 5) / 2; omega
  have hTR := t41_ge (m := m) (by omega)
  have hMR' : (864691128455135232 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hT0 : (0 : ℝ) < T41 m := by linarith
  have hK24 : Kg14 d ≤ 24 := by unfold Kg14; split_ifs <;> norm_num
  obtain ⟨k₀, hk₀⟩ := grid_cert41 hT
  have hsum := Finset.sum_le_sum (fun j hj => c6_index41 hT k₀ hq1 hq ht0 ht hco hrel (j := j)
    (Finset.mem_Icc.mp hj).1 (Finset.mem_Icc.mp hj).2)
  rw [Finset.sum_add_distrib, sum_const, Nat.card_Icc, nsmul_eq_mul, ← Rat.cast_sum] at hsum
  have hS : (S7q d q t.natAbs : ℝ) = ((∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
      (if q ∣ Ng14 d j then w24 (j * (24 / Kg14 d)) * Cq (rg41 d j) *
          min 1 ((((759 * q * rg41 d j : ℕ) : ℚ) / ((100 * Ng14 d j * t.natAbs : ℕ) : ℚ)) ^ 2) else 0) : ℚ) : ℝ) := rfl
  rw [← hS] at hsum
  have hcard : ((2 * Kg14 d - 1 + 1 - 1 : ℕ) : ℝ) ≤ 47 := by
    exact_mod_cast (by omega : 2 * Kg14 d - 1 + 1 - 1 ≤ 47)
  have hbT : 2 * ((m : ℝ) + 1) / (T41 m : ℝ) ≤ 477 / 10 := by
    rw [div_le_iff₀ hT0]; linarith
  have hb3 : 8 / ((m : ℝ) + 1) ^ 3 ≤ 1 / 1000000 := by
    have h20 : (200 : ℝ) ≤ m + 1 := by linarith
    have h8 : (8000000 : ℝ) ≤ ((m : ℝ) + 1) ^ 3 := by
      calc (8000000 : ℝ) = 200 ^ 3 := by norm_num
        _ ≤ ((m : ℝ) + 1) ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
    rw [div_le_iff₀ (by positivity)]; linarith
  have hTT : (552123 : ℝ) / (T41 m : ℝ) ^ 2 ≤ 1 / 1000000000 := by
    have h1 : (100000000000 : ℝ) ≤ T41 m := by nlinarith
    have h2 : (100000000000 : ℝ) ^ 2 ≤ (T41 m : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) h1 2
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hE47 : ((2 * Kg14 d - 1 + 1 - 1 : ℕ) : ℝ) * (552123 / (T41 m : ℝ) ^ 2) ≤ 47 / 1000000000 :=
    le_trans (mul_le_mul hcard hTT (by positivity) (by norm_num)) (by norm_num)
  have hfin : (44 / 100 : ℝ) ≤ (S7q d q t.natAbs : ℝ) := by
    nlinarith [hk₀, hsum, hbT, hb3, hE47]
  have hfin' : ((44 / 100 : ℚ) : ℝ) ≤ (S7q d q t.natAbs : ℝ) := by
    rw [show ((44 / 100 : ℚ) : ℝ) = 44 / 100 by norm_num]; exact hfin
  exact Rat.cast_le.mp hfin'

end F12S.R15
