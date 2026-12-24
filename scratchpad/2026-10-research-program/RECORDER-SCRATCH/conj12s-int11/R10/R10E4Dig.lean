import R10Defs

/-!
# Round 10, leg L11, part 1 (`R10E4Dig`): the digits in the last even class (F §2.3)

Exact integer formulas, for `m = 4P`, `x = 2h`:
* the square digits `y_a = 4·[c + a·s'']_P + ρ + [σ ≤ [c + a·s'']_P]`, `s'' = h² mod P` (`e4_sq`);
* the cube digits `D(k) = ((4P+1)·(G(k) mod 8P³)) / 8P³`, `G(k) = 16P²Y·C(k) + 4PYk + Y`, `Y = h³` (`e4_cubeG`);
* the rounding step: if `G = 8P²·Q + 2P²(ρ+1) − 2Pσ + δ` and `z = Q mod P` lies in the arc, the cube digit is
  `4z + ρ + [σ ≤ z]` (`e4_round`).
Helpers carry the prefix `e4_`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

lemma e4_divmod {a b q r : ℤ} (hb : 0 < b) (h : r + b * q = a) (h0 : 0 ≤ r) (h1 : r < b) : a / b = q :=
  ((Int.ediv_emod_unique hb).mpr ⟨h, h0, h1⟩).1

lemma e4_div {m N s : ℤ} (hm : 0 < m) (hN0 : 0 ≤ N) (hNm : N < m) (hs0 : 0 ≤ s) (hsm : s < m) :
    ((m + 1) * (s + m * N)) / m ^ 2 = N + if m ≤ N + s then 1 else 0 := by
  have hm2 : 0 < m ^ 2 := by positivity
  split_ifs with h
  · have h1 : 0 ≤ m * (N + s - m) := mul_nonneg hm.le (by linarith)
    have h2 : m * (N + s - m) ≤ m * (m - 2) := mul_le_mul_of_nonneg_left (by linarith) hm.le
    exact e4_divmod hm2 (r := m * (N + s - m) + s) (by ring) (by linarith) (by nlinarith)
  · have h1 : 0 ≤ m * (N + s) := mul_nonneg hm.le (by linarith)
    have h2 : m * (N + s) ≤ m * (m - 1) := mul_le_mul_of_nonneg_left (by linarith) hm.le
    exact e4_divmod hm2 (r := m * (N + s) + s) (by ring) (by linarith) (by nlinarith)

lemma e4_sqgen_hi {m x : ℕ} (hm : 0 < m) {B s : ℤ} (hB : (x : ℤ) ^ 2 = B * m + s) (hs0 : 0 ≤ s)
    (hs : s < m) (a : ℤ) :
    square m x 1 a = (B + a * s) % m + if (m : ℤ) ≤ (B + a * s) % m + s then 1 else 0 := by
  have hm' : (0 : ℤ) < m := by exact_mod_cast hm
  rw [square_eq hm]
  have hN0 : 0 ≤ (B + a * s) % m := Int.emod_nonneg _ hm'.ne'
  have hNm : (B + a * s) % m < m := Int.emod_lt_of_pos _ hm'
  have hq := Int.emod_add_mul_ediv (B + a * s) m
  have e1 : (x : ℤ) ^ 2 * (1 + (m : ℤ) * a) =
      (s + m * ((B + a * s) % m)) + (m : ℤ) ^ 2 * (a * B + (B + a * s) / m) := by
    rw [hB]; linear_combination (-(m : ℤ)) * hq
  have hlt : s + m * ((B + a * s) % m) < (m : ℤ) ^ 2 := by
    nlinarith [mul_le_mul_of_nonneg_left (show (B + a * s) % m ≤ m - 1 by omega) hm'.le]
  rw [e1, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (add_nonneg hs0 (mul_nonneg hm'.le hN0)) hlt]
  exact e4_div hm' hN0 hNm hs0 hs

lemma e4_sqgen_lo {m x : ℕ} (hm : 0 < m) {B s : ℤ} (hB : (x : ℤ) ^ 2 = B * m + s) (hs1 : 1 ≤ s)
    (hs : s < m) (a : ℤ) :
    square m x (-1) a = (a * s - B - 1) % m + if s ≤ (a * s - B - 1) % m then 1 else 0 := by
  have hm' : (0 : ℤ) < m := by exact_mod_cast hm
  rw [square_eq hm]
  have hN0 : 0 ≤ (a * s - B - 1) % m := Int.emod_nonneg _ hm'.ne'
  have hNm : (a * s - B - 1) % m < m := Int.emod_lt_of_pos _ hm'
  have hq := Int.emod_add_mul_ediv (a * s - B - 1) m
  have e1 : (x : ℤ) ^ 2 * (-1 + (m : ℤ) * a) =
      ((m - s) + m * ((a * s - B - 1) % m)) + (m : ℤ) ^ 2 * (a * B + (a * s - B - 1) / m) := by
    rw [hB]; linear_combination (-(m : ℤ)) * hq
  have hlt : (m - s) + m * ((a * s - B - 1) % m) < (m : ℤ) ^ 2 := by
    nlinarith [mul_le_mul_of_nonneg_left (show (a * s - B - 1) % m ≤ m - 1 by omega) hm'.le]
  rw [e1, Int.add_mul_emod_self_left,
    Int.emod_eq_of_lt (add_nonneg (by omega) (mul_nonneg hm'.le hN0)) hlt]
  rw [e4_div hm' hN0 hNm (by omega : (0 : ℤ) ≤ m - s) (by omega)]
  congr 1
  exact if_congr (by omega) rfl rfl

/-- the square digits of the last class, for either sign of the window -/
lemma e4_sq {P h : ℕ} (hPp : P.Prime) (hh : ¬ P ∣ h) {εw : ℤ} (hεw : εw = 1 ∨ εw = -1) :
    ∃ c ρ σ : ℤ, 0 ≤ ρ ∧ ρ < 4 ∧ 1 ≤ σ ∧ σ ≤ (P : ℤ) - 1 ∧
      (σ = (h : ℤ) ^ 2 % P ∨ σ = P - (h : ℤ) ^ 2 % P) ∧ ∀ a : ℤ,
      square (4 * P) (2 * h) εw a = 4 * ((c + a * ((h : ℤ) ^ 2 % P)) % P) + ρ +
        if σ ≤ (c + a * ((h : ℤ) ^ 2 % P)) % P then 1 else 0 := by
  have hP : 0 < P := hPp.pos
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP
  set s : ℤ := (h : ℤ) ^ 2 % P with hs_def
  set B : ℤ := (h : ℤ) ^ 2 / P with hB_def
  have hs1 : 1 ≤ s := by
    have hnd : ¬ (P : ℤ) ∣ (h : ℤ) ^ 2 := by
      intro hd
      have hd' : P ∣ h ^ 2 := by exact_mod_cast hd
      exact hh (hPp.dvd_of_dvd_pow hd')
    have h0 : s ≠ 0 := fun h0 => hnd (Int.dvd_iff_emod_eq_zero.mpr h0)
    have : 0 ≤ s := Int.emod_nonneg _ hP'.ne'
    omega
  have hsP : s < P := Int.emod_lt_of_pos _ hP'
  have hBs : ((2 * h : ℕ) : ℤ) ^ 2 = B * ((4 * P : ℕ) : ℤ) + 4 * s := by
    have := Int.emod_add_mul_ediv ((h : ℤ) ^ 2) P
    push_cast
    linear_combination (-4 : ℤ) * this
  have hm : 0 < 4 * P := by omega
  rcases hεw with rfl | rfl
  · -- high window
    refine ⟨B / 4, B % 4, P - s, Int.emod_nonneg _ (by norm_num), Int.emod_lt_of_pos _ (by norm_num),
      by omega, by omega, Or.inr rfl, fun a => ?_⟩
    rw [e4_sqgen_hi hm hBs (by omega) (by push_cast; omega) a]
    have hB4 := Int.emod_add_mul_ediv B 4
    have hu := Int.emod_add_mul_ediv (B / 4 + a * s) P
    have hu0 : 0 ≤ (B / 4 + a * s) % P := Int.emod_nonneg _ hP'.ne'
    have hu1 : (B / 4 + a * s) % P < P := Int.emod_lt_of_pos _ hP'
    have hρ0 : 0 ≤ B % 4 := Int.emod_nonneg _ (by norm_num)
    have hρ1 : B % 4 < 4 := Int.emod_lt_of_pos _ (by norm_num)
    have e : B + a * (4 * s) = (4 * ((B / 4 + a * s) % P) + B % 4) + ((4 * P : ℕ) : ℤ) * ((B / 4 + a * s) / P) := by
      push_cast; linear_combination (-1 : ℤ) * hB4 - 4 * hu
    have hN : (B + a * (4 * s)) % ((4 * P : ℕ) : ℤ) = 4 * ((B / 4 + a * s) % P) + B % 4 := by
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by push_cast; omega)]
    rw [hN]
    congr 1
    exact if_congr (by push_cast; omega) rfl rfl
  · -- low window
    refine ⟨(-B - 1) / 4, (-B - 1) % 4, s, Int.emod_nonneg _ (by norm_num),
      Int.emod_lt_of_pos _ (by norm_num), hs1, by omega, Or.inl rfl, fun a => ?_⟩
    rw [e4_sqgen_lo hm hBs (by omega) (by push_cast; omega) a]
    have hB4 := Int.emod_add_mul_ediv (-B - 1) 4
    have hu := Int.emod_add_mul_ediv ((-B - 1) / 4 + a * s) P
    have hu0 : 0 ≤ ((-B - 1) / 4 + a * s) % P := Int.emod_nonneg _ hP'.ne'
    have hu1 : ((-B - 1) / 4 + a * s) % P < P := Int.emod_lt_of_pos _ hP'
    have hρ0 : 0 ≤ (-B - 1) % 4 := Int.emod_nonneg _ (by norm_num)
    have hρ1 : (-B - 1) % 4 < 4 := Int.emod_lt_of_pos _ (by norm_num)
    have e : a * (4 * s) - B - 1 = (4 * (((-B - 1) / 4 + a * s) % P) + (-B - 1) % 4) +
        ((4 * P : ℕ) : ℤ) * (((-B - 1) / 4 + a * s) / P) := by
      push_cast; linear_combination (-1 : ℤ) * hB4 - 4 * hu
    have hN : (a * (4 * s) - B - 1) % ((4 * P : ℕ) : ℤ) =
        4 * (((-B - 1) / 4 + a * s) % P) + (-B - 1) % 4 := by
      rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by push_cast; omega)]
    rw [hN]
    congr 1
    exact if_congr (by omega) rfl rfl

lemma e4_cube_eq {m : ℕ} (hm : 0 < m) (x : ℕ) (k : ℤ) :
    digit m (phase m x k / m) =
      ((m : ℤ) + 1) * (((x : ℤ) ^ 3 * F12S.C70.poly m k) % (m : ℤ) ^ 3) / (m : ℤ) ^ 3 := by
  have h := rat_digit m (m ^ 3) ((x : ℤ) ^ 3 * F12S.C70.poly m k) (by positivity)
  push_cast at h
  suffices he : phase m x k / m = (x : ℝ) ^ 3 * (F12S.C70.poly m k : ℝ) / (m : ℝ) ^ 3 by
    rw [he]; exact h
  obtain ⟨u, hu⟩ := Int.even_mul_pred_self k
  have hu' : (k : ℝ) * ((k : ℝ) - 1) = (u : ℝ) + u := by exact_mod_cast hu
  have hd : k * (k - 1) / 2 = u := by rw [hu]; omega
  unfold phase F12S.C70.poly
  rw [hd, hu']
  push_cast
  field_simp
  ring

/-- the cube digit for `m = 4P`, `x = 2h`, `Y = h³` -/
lemma e4_cubeG {P h : ℕ} (hP : 0 < P) (k : ℤ) :
    digit (4 * P) (phase (4 * P) (2 * h) k / ((4 * P : ℕ) : ℝ)) =
      (4 * (P : ℤ) + 1) * ((16 * (P : ℤ) ^ 2 * (h : ℤ) ^ 3 * (k * (k - 1) / 2) + 4 * P * (h : ℤ) ^ 3 * k +
        (h : ℤ) ^ 3) % (8 * (P : ℤ) ^ 3)) / (8 * (P : ℤ) ^ 3) := by
  rw [e4_cube_eq (by omega)]
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP
  set G := 16 * (P : ℤ) ^ 2 * (h : ℤ) ^ 3 * (k * (k - 1) / 2) + 4 * P * (h : ℤ) ^ 3 * k + (h : ℤ) ^ 3
  have e1 : ((2 * h : ℕ) : ℤ) ^ 3 * F12S.C70.poly (4 * P : ℕ) k = 8 * G := by
    unfold F12S.C70.poly; push_cast; ring
  have e2 : ((4 * P : ℕ) : ℤ) ^ 3 = 8 * (8 * (P : ℤ) ^ 3) := by push_cast; ring
  rw [e1, e2, Int.mul_emod_mul_of_pos _ _ (by norm_num : (0 : ℤ) < 8)]
  rw [show (((4 * P : ℕ) : ℤ) + 1) * (8 * (G % (8 * (P : ℤ) ^ 3))) =
      8 * ((4 * (P : ℤ) + 1) * (G % (8 * (P : ℤ) ^ 3))) by push_cast; ring]
  rw [Int.mul_ediv_mul_of_pos _ _ (by norm_num : (0 : ℤ) < 8)]

/-- the rounding step of F §2.3 in integers -/
lemma e4_round {P Qv ρ σ δ G zt : ℤ} (hP : 0 < P)
    (hG : G = 8 * P ^ 2 * Qv + 2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ)
    (hρ0 : 0 ≤ ρ) (hρ4 : ρ < 4) (hσ1 : 1 ≤ σ) (hσP : σ ≤ P - 1)
    (hz2 : 2 ≤ Qv % P) (hzP : Qv % P ≤ P - 3) (hδ : |δ| ≤ 2 * P ^ 2)
    (hzt : zt = Qv % P + if σ ≤ Qv % P then 0 else P)
    (harc1 : 4 * P ^ 2 ≤ 8 * P ^ 2 * (zt - σ) + 4 * P * δ)
    (harc2 : 8 * P ^ 2 * (zt - σ) + 4 * P * δ ≤ 8 * P ^ 3 - 12 * P ^ 2) :
    ((4 * P + 1) * (G % (8 * P ^ 3))) / (8 * P ^ 3) = 4 * (Qv % P) + ρ + if σ ≤ Qv % P then 1 else 0 := by
  set z := Qv % P with hz
  have hj := Int.emod_add_mul_ediv Qv P
  set j := Qv / P
  have hP2 : 0 < P ^ 2 := by positivity
  have hP3 : 0 < P ^ 3 := by positivity
  obtain ⟨hδ1, hδ2⟩ := abs_le.mp hδ
  have hG' : G = (8 * P ^ 2 * z + 2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ) + 8 * P ^ 3 * j := by
    rw [hG, ← hj]; ring
  -- product facts
  have f1 : P ^ 2 * 2 ≤ P ^ 2 * z := mul_le_mul_of_nonneg_left hz2 hP2.le
  have f2 : P ^ 2 * z ≤ P ^ 2 * (P - 3) := mul_le_mul_of_nonneg_left hzP hP2.le
  have f3 : P * σ ≤ P * (P - 1) := mul_le_mul_of_nonneg_left hσP hP.le
  have f4 : P * 1 ≤ P * σ := mul_le_mul_of_nonneg_left hσ1 hP.le
  have f5 : P ^ 2 * ρ ≤ P ^ 2 * 3 := mul_le_mul_of_nonneg_left (by omega) hP2.le
  have f6 : 0 ≤ P ^ 2 * ρ := mul_nonneg hP2.le hρ0
  have e3 : P ^ 3 = P * P ^ 2 := by ring
  have e2 : P ^ 2 = P * P := by ring
  have g0 : 0 ≤ 8 * P ^ 2 * z + 2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ := by nlinarith
  have g1 : 8 * P ^ 2 * z + 2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ < 8 * P ^ 3 := by nlinarith
  rw [hG', Int.add_mul_emod_self_left, Int.emod_eq_of_lt g0 g1]
  have fJ1 : -2 * P ^ 2 ≤ 2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ := by nlinarith
  have fJ2 : 2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ ≤ 10 * P ^ 2 := by nlinarith
  split_ifs with hι
  · rw [if_pos hι] at hzt
    refine e4_divmod (by positivity)
      (r := 8 * P ^ 2 * (zt - σ) + 4 * P * δ + (2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ)) ?_ ?_ ?_
    · rw [hzt]; ring
    · linarith
    · linarith
  · rw [if_neg hι] at hzt
    refine e4_divmod (by positivity)
      (r := 8 * P ^ 2 * (zt - σ) + 4 * P * δ + (2 * P ^ 2 * (ρ + 1) - 2 * P * σ + δ)) ?_ ?_ ?_
    · rw [hzt]; ring
    · linarith
    · linarith

/-- the cube digit at `k₀ + 2n` in terms of `Q(n) = 2Y·C(k₀+2n) + a·n + C₀` -/
lemma e4_cube {P h : ℕ} (hP : 0 < P) {a ε : ℤ} (hY : (h : ℤ) ^ 3 = P * a + ε) (k₀ C₀ ρ σ n : ℤ) :
    16 * (P : ℤ) ^ 2 * (h : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2) + 4 * P * (h : ℤ) ^ 3 * (k₀ + 2 * n) +
        (h : ℤ) ^ 3 =
      8 * (P : ℤ) ^ 2 * (2 * (h : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2) + a * n + C₀) +
        2 * (P : ℤ) ^ 2 * (ρ + 1) - 2 * P * σ +
        (4 * (P : ℤ) ^ 2 * a * k₀ + 4 * P * ε * k₀ + P * a + ε - 2 * (P : ℤ) ^ 2 * (ρ + 1) + 2 * P * σ -
          8 * (P : ℤ) ^ 2 * C₀ + 8 * P * ε * n) := by
  linear_combination (4 * (P : ℤ) * (k₀ + 2 * n) + 1) * hY

end F12S.R10
