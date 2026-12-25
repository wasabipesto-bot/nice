import R12Defs
import R12Half
import Labels

/-!
# Round 12, leg L7: R2 `refl_half` (ND §2, the half-integer test for the end with `d = 8`)

The text (`contrib/lumen/nine-dyadic/PROOF.md` §2) through the contributed `half` (`R12Half`, byte-identical to
`Half.lean`) with `ζ = 8H`, `τ = 8t`, `D = 9`, `L = (tc + H)/M`: `X = 8Z`, `qZ = mH + t` with `q`, `t` odd,
`m = 72·2^j`, and a centre `c` with `tc + H ≡ 0 (mod 2^j)` (`r2_centre`). The bridge `r2_label` identifies the
contributed integer label `label (m + 1) (2m³) (raw m X k)` with the cube digit of the end phase; the size
condition of `half` is `r2_size` (|t| ≤ 700, q ≤ 143, m ≥ 2·10⁸); the positions `c − 3s − 1 … c + 3s + 2`,
`9q = 2s + 1`, fit in the `E − 6` positions because `2^j + 6s + 9 ≤ E`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- the contributed integer label is the cube digit of the end phase `Fq m X 0 1 (X/m²)` -/
theorem r2_label {m : ℕ} (hm : 0 < m) (X k : ℤ) :
    digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) =
      Lumen.NineDyadic.label ((m : ℤ) + 1) (2 * (m : ℤ) ^ 3) (Lumen.NineDyadic.raw m X k) := by
  have h := rat_digit m (2 * m ^ 3) (X * ((m : ℤ) ^ 2 * k * (k - 1) + 2 * m * k + 2))
    (Nat.mul_pos (by norm_num) (pow_pos hm 3))
  have hm' : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  have he : Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m =
      ((X * ((m : ℤ) ^ 2 * k * (k - 1) + 2 * m * k + 2) : ℤ) : ℝ) / ((2 * m ^ 3 : ℕ) : ℝ) := by
    unfold Fq
    push_cast
    field_simp
    ring
  rw [he, h]
  unfold Lumen.NineDyadic.label Lumen.NineDyadic.raw
  have hmZ : (0 : ℤ) < m := by exact_mod_cast hm
  rw [show ((m : ℤ) + 1) * X * ((m : ℤ) ^ 2 * k * (k - 1) + 2 * m * k + 2) =
      ((m : ℤ) + 1) * (X * ((m : ℤ) ^ 2 * k * (k - 1) + 2 * m * k + 2)) by ring,
    F12S.C70.mul_div_mod _ _ _ (by positivity) (mul_pos (by norm_num) (pow_pos hmZ 3))]
  push_cast
  rfl

/-- a centre: `t` odd is a unit modulo `2^j` -/
theorem r2_centre (j : ℕ) {t : ℤ} (ht : t % 2 = 1) (H L : ℤ) :
    ∃ c : ℤ, L ≤ c ∧ c ≤ L + 2 ^ j - 1 ∧ (2 ^ j : ℤ) ∣ t * c + H := by
  have hc2 : IsCoprime t 2 := ⟨1, -(t / 2), by omega⟩
  have hck : IsCoprime t ((2 : ℤ) ^ j) := hc2.pow_right
  obtain ⟨A, B, hAB⟩ := hck
  have hP : (0 : ℤ) < 2 ^ j := by positivity
  have hr := Int.emod_def (-H * A - L) (2 ^ j)
  have hr0 := Int.emod_nonneg (-H * A - L) hP.ne'
  have hr1 := Int.emod_lt_of_pos (-H * A - L) hP
  refine ⟨L + (-H * A - L) % 2 ^ j, by linarith, by linarith,
    ⟨H * B - t * ((-H * A - L) / 2 ^ j), ?_⟩⟩
  linear_combination t * hr - H * hAB

/-- the size condition of the contributed `half` at `D = 9`, `τ = 8t` -/
theorem r2_size {m q t : ℤ} (hm : 200000000 ≤ m) (hq1 : 1 ≤ q) (hq : q ≤ 143) (ht0 : t ≠ 0)
    (ht : |t| ≤ 700) :
    (0 ≤ 2 * (m + 1) * m * 1 * 9 * (8 * t) ∧ 2 * (m + 1) * m * 1 * 9 * (8 * t) ≤ 2 * (m + 1) * m * 3 * 9 * (8 * t) ∧
      2 * (m + 1) * m * 3 * 9 * (8 * t) < 2 * 9 * (8 * t) * m * (q * 9 * m - (m + 1)) ∧
      2 * (2 * 9 * (8 * t) * m * (q * 9 * m - (m + 1))) ≤ 2 * m ^ 3) ∨
    (2 * (m + 1) * m * 1 * 9 * (8 * t) ≤ 0 ∧ 2 * (m + 1) * m * 3 * 9 * (8 * t) ≤ 2 * (m + 1) * m * 1 * 9 * (8 * t) ∧
      2 * 9 * (8 * t) * m * (q * 9 * m - (m + 1)) < 2 * (m + 1) * m * 3 * 9 * (8 * t) ∧
      -2 * (2 * 9 * (8 * t) * m * (q * 9 * m - (m + 1))) ≤ 2 * m ^ 3) := by
  have hm0 : 0 < m := by linarith
  have hmm : 0 ≤ (m + 1) * m := by positivity
  have hq9 : 0 < 9 * q * m - 4 * m - 4 := by nlinarith
  have hpos : 0 ≤ (m + 1) * m * (9 * q * m) := by positivity
  rcases lt_or_gt_of_ne ht0 with hn | hp
  · right
    have ha : |t| = -t := abs_of_neg hn
    have h1 := mul_nonpos_of_nonpos_of_nonneg hn.le hmm
    have h2 := mul_pos (mul_pos (neg_pos.2 hn) hm0) hq9
    -- `-t·q ≤ 700·143`
    have htq : -t * q ≤ 700 * 143 := by
      have := mul_le_mul (show -t ≤ 700 by linarith) hq (by linarith) (by norm_num)
      linarith
    have h3 := mul_le_mul_of_nonneg_right htq (sq_nonneg m)
    have h4 : (-t) * ((m + 1) * m) ≥ 0 := by nlinarith
    refine ⟨by linarith, by linarith, by nlinarith, ?_⟩
    have h5 : 1296 * 100100 * m ^ 2 ≤ m * m ^ 2 :=
      mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg m)
    nlinarith
  · left
    have h1 := mul_nonneg hp.le hmm
    have h2 := mul_pos (mul_pos hp hm0) hq9
    have htq : t * q ≤ 700 * 143 := by
      have := mul_le_mul (show t ≤ 700 by have := le_abs_self t; linarith) hq (by linarith) (by norm_num)
      linarith
    have h3 := mul_le_mul_of_nonneg_right htq (sq_nonneg m)
    refine ⟨by linarith, by linarith, by nlinarith, ?_⟩
    have h5 : 1296 * 100100 * m ^ 2 ≤ m * m ^ 2 :=
      mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg m)
    nlinarith

/-- R2 `refl_half` (ND §2, half-integer test for the end with `d = 8`, through `R12Half`'s `half`): odd `q ≤ 143`
and odd `|t| ≤ 700` make a cube digit repeat. End phase only (`c₁ = 0`, `η = 1`, constant `X/m²`) -/
theorem refl_half {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq143 : q ≤ 143) (ht : Odd t) (ht700 : |t| ≤ 700) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 3 := ⟨i - 3, by omega⟩
  have hmj : (m : ℤ) = 72 * 2 ^ j := by rw [hm]; push_cast; ring
  have hj55 : (2 : ℤ) ^ 55 ≤ 2 ^ j := pow_le_pow_right₀ (by norm_num) (by omega)
  have hmbig : (200000000 : ℤ) ≤ m := by rw [hmj]; norm_num at hj55 ⊢; linarith
  have hm0 : 0 < m := by rw [hm]; positivity
  have hEm : 111 * m ≤ 1250 * E39 m := by unfold E39 cdiv; omega
  have hEmZ : 111 * (m : ℤ) ≤ 1250 * (E39 m : ℤ) := by exact_mod_cast hEm
  -- `9q = 2s + 1`
  obtain ⟨q', hq'⟩ := hq
  have hq1 : 1 ≤ q := by omega
  obtain ⟨s, hs⟩ : ∃ s : ℤ, (q : ℤ) * 9 = 2 * s + 1 := ⟨9 * q' + 4, by rw [hq']; push_cast; ring⟩
  have hs643 : s ≤ 643 := by
    have : (q : ℤ) ≤ 143 := by exact_mod_cast hq143
    linarith
  have hs4 : 4 ≤ s := by
    have : (1 : ℤ) ≤ q := by exact_mod_cast hq1
    linarith
  have ht2 : t % 2 = 1 := by obtain ⟨r, hr⟩ := ht; omega
  have ht0 : t ≠ 0 := by intro h; rw [h] at ht2; norm_num at ht2
  obtain ⟨c, hc1, hc2, L, hL⟩ := r2_centre j ht2 H (lo + 3 * s + 1)
  -- the positions
  have hpos1 : lo ≤ c - 3 * s - 1 := by linarith
  have hpos2 : c + 3 * s + 2 ≤ hi := by linarith
  -- the contributed `half`
  have hX' : (q : ℤ) * X = m * (8 * H) + 8 * t := by rw [hX]; linear_combination 8 * hrel
  have hw : 9 * (8 * t * c + 8 * H) = (m : ℤ) * L := by rw [hmj]; linear_combination 72 * hL
  have hh := Lumen.NineDyadic.half m X c q 9 (8 * H) (8 * t) L s (by exact_mod_cast hm0) hX' hw hs
    (r2_size hmbig (by exact_mod_cast hq1) (by exact_mod_cast hq143) ht0 ht700)
  dsimp only at hh
  rw [← r2_label hm0, ← r2_label hm0, ← r2_label hm0, ← r2_label hm0] at hh
  rcases hh with h1 | h1
  · have := hcinj _ _ (by linarith) (by linarith) (by linarith) (by linarith) h1
    linarith
  · have := hcinj _ _ (by linarith) (by linarith) (by linarith) (by linarith) h1
    linarith

end F12S.R12
