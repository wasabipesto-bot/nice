import R12C0Cube
import R12C4Even
import R14A0T
import R14T2

/-!
# Round 14 design: the statement with the smallest margin, A1 `ubound_r14`, proved as a test (`R14T3`)

DESIGNER'S TEST FILE (`F12S/DESIGN-ROUND14.md` Parts 4 and 6.6), not a leg and not part of the round: round 13's
proof of `ubound_r` (`F12S/r13-work/src/R13A1U.lean`) with the constants of TD, on the table lemmas of `R14T2`
and on the stub of A0 (`t41_ge`, itself proved as a test in `R14T1`). It shows that the frozen statement, whose
least relative margin is `7.8·10⁻⁶` at `k = 14`, is provable as frozen with the method of round 13 (both sides
squared, exact rationals, no decimal bound of a square root). The builder of leg A1 may start from it. Part of
a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14.T3

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14 F12S.R14.T2

/-- the bracket of the decrease of `(1 + t²)²/t` on `[0, 1/2]` -/
lemma a1_bracket {a b : ℝ} (hb : 0 ≤ b) (hba : b ≤ a) (ha : a ≤ 1 / 2) :
    0 ≤ 1 - 2 * (a * b) - a * b * (a ^ 2 + a * b + b ^ 2) := by
  have hab0 : 0 ≤ a * b := mul_nonneg (by linarith) hb
  have hab : a * b ≤ 1 / 4 := by nlinarith
  have hq0 : 0 ≤ a ^ 2 + a * b + b ^ 2 := by nlinarith
  have hq : a ^ 2 + a * b + b ^ 2 ≤ 3 / 4 := by nlinarith
  have h3 : a * b * (a ^ 2 + a * b + b ^ 2) ≤ 1 / 4 * (3 / 4) := mul_le_mul hab hq hq0 (by norm_num)
  linarith

/-- `(1 + ρ²/(4T²))²/ρ` decreases on `[s, T]`, written without division by `ρ`, `s` -/
lemma a1_mono {ρ s T : ℝ} (hT : 0 < T) (hs : 0 ≤ s) (hsρ : s ≤ ρ) (hρT : ρ ≤ T) :
    (1 + ρ ^ 2 / (4 * T ^ 2)) ^ 2 * s ≤ (1 + s ^ 2 / (4 * T ^ 2)) ^ 2 * ρ := by
  have h2T : 0 < 2 * T := by linarith
  have ha : ρ / (2 * T) ≤ 1 / 2 := by rw [div_le_iff₀ h2T]; linarith
  have hb0 : 0 ≤ s / (2 * T) := div_nonneg hs h2T.le
  have hba : s / (2 * T) ≤ ρ / (2 * T) := div_le_div_of_nonneg_right hsρ h2T.le
  have hBr := a1_bracket hb0 hba ha
  have e : (1 + s ^ 2 / (4 * T ^ 2)) ^ 2 * ρ - (1 + ρ ^ 2 / (4 * T ^ 2)) ^ 2 * s =
      (ρ - s) * (1 - 2 * ((ρ / (2 * T)) * (s / (2 * T))) -
        (ρ / (2 * T)) * (s / (2 * T)) * ((ρ / (2 * T)) ^ 2 + (ρ / (2 * T)) * (s / (2 * T)) +
          (s / (2 * T)) ^ 2)) := by ring
  have := mul_nonneg (sub_nonneg.mpr hsρ) hBr
  linarith

/-- the table at the worst case `T₀ = .04199·3·2^23`, both sides squared, exact rationals -/
lemma a1_num1 : ∀ k, 8 ≤ k → k ≤ 17 →
    (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (4199 / 100000 * 25165824) ^ 2)) ^ 2 < uk14 k ^ 2 * 2 ^ k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u8, a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]

/-- the second bound at the worst case: `1 < d·u_k²·.04199²·3·2^23` on the row's range of `k` -/
lemma a1_num2 {d k : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) (hk : kfst14 d ≤ k) (hk' : k ≤ klst14 d + 1) :
    1 < (d : ℝ) * uk14 k ^ 2 * (4199 / 100000) ^ 2 * 25165824 := by
  rcases hd with rfl | rfl | rfl
  · rw [show kfst14 1 = 9 by rfl] at hk
    rw [show klst14 1 = 14 by rfl] at hk'
    interval_cases k <;> norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15]
  · rw [show kfst14 8 = 9 by rfl] at hk
    rw [show klst14 8 = 16 by rfl] at hk'
    interval_cases k <;>
      norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]
  · rw [show kfst14 3 = 8 by rfl] at hk
    rw [show klst14 3 = 16 by rfl] at hk'
    interval_cases k <;>
      norm_num [a2_u8, a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]

/-- the table is positive on `8 ≤ k ≤ 17` -/
lemma a1_upos : ∀ k, 8 ≤ k → k ≤ 17 → 0 < uk14 k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u8, a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]

/-- the denominator divides `m/d`: `d·r ≤ m` -/
lemma a1_r_le {i m d : ℕ} {Z a : ℤ} {h r : ℕ} (hi : 23 ≤ i) (hm : m = 3 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 3) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) : d * r ≤ m := by
  have hdm : (d : ℤ) ∣ (m : ℤ) := by
    subst hm
    rcases hd with rfl | rfl | rfl
    · exact one_dvd _
    · refine ⟨3 * 2 ^ (i - 3), ?_⟩
      have : (2 : ℤ) ^ i = 2 ^ 3 * 2 ^ (i - 3) := by rw [← pow_add]; congr 1; omega
      push_cast; rw [this]; ring
    · exact ⟨2 ^ i, by push_cast; ring⟩
  obtain ⟨m'', hm''⟩ := hdm
  have hd0 : (0 : ℤ) < d := by rcases hd with rfl | rfl | rfl <;> norm_num
  have hmpos : (0 : ℤ) < m := by subst hm; positivity
  have hm''pos : 0 < m'' := by
    by_contra hneg
    push Not at hneg
    have : (d : ℤ) * m'' ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd0.le hneg
    linarith
  have e : (h : ℤ) * Z * r = a * m'' := by
    apply mul_left_cancel₀ hd0.ne'
    calc (d : ℤ) * ((h : ℤ) * Z * r) = (h : ℤ) * ((d : ℤ) * Z) * r := by ring
      _ = a * m := hrel
      _ = (d : ℤ) * (a * m'') := by rw [hm'']; ring
  have hcop : IsCoprime (r : ℤ) a := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]; exact ha
  have hdiv : (r : ℤ) ∣ m'' * a := ⟨(h : ℤ) * Z, by rw [mul_comm m'', ← e]; ring⟩
  have hdiv' : (r : ℤ) ∣ m'' := hcop.dvd_of_dvd_mul_right hdiv
  have hle : (r : ℤ) ≤ m'' := Int.le_of_dvd hm''pos hdiv'
  have : ((d * r : ℕ) : ℤ) ≤ (m : ℤ) := by
    push_cast
    rw [hm'']
    exact mul_le_mul_of_nonneg_left hle hd0.le
  exact_mod_cast this

/-- A1 `ubound_r14`, the frozen statement -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst14 d ≤ k) (hk' : k ≤ klst14 d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ < uk14 k := by
  have hi21 := hT.i23
  have hm := hT.hm
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by rcases hT.row with ⟨h1, _⟩ | h1 <;> omega
  have hk9 : 8 ≤ k := le_trans (by unfold kfst14; split_ifs <;> omega) hk
  have hk18 : k ≤ 17 := le_trans hk' (by unfold klst14; split_ifs <;> omega)
  have hmbig : 3 * 2 ^ 23 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 3 (Nat.pow_le_pow_right (by norm_num) hi21)
  have hmbig' : 25165824 ≤ m := by norm_num at hmbig; exact hmbig
  have hmR : (25165824 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hTc := t41_ge (m := m) (by omega)
  have hTlow : (4199 / 100000 * 25165824 : ℝ) ≤ (T41 m : ℝ) := by linarith
  have hT1 : 1 ≤ T41 m := by
    have : (1 : ℝ) ≤ (T41 m : ℝ) := by linarith
    exact_mod_cast this
  have hcb := cube_bounds (m := m) (X := X) (c₁ := 0) (η := 1) (by omega) c₀ (Or.inl rfl) hT1 k₀ hr ha
    hrel (by simp)
  dsimp only at hcb
  obtain ⟨hb1, hb2, -, -⟩ := hcb
  have hu0 := a1_upos k hk9 hk18
  have hnum1 := a1_num1 k hk9 hk18
  have hs : ((2 : ℝ) ^ k) ≤ (r : ℝ) := by exact_mod_cast hrk
  have hs0 : (0 : ℝ) < (2 : ℝ) ^ k := by positivity
  have hTT0 : (0 : ℝ) < (T41 m : ℝ) := by linarith
  have hρ0 : (0 : ℝ) < (r : ℝ) := by linarith
  rcases le_total r (T41 m) with hrT | hTr
  · -- the first bound
    have hρT : (r : ℝ) ≤ (T41 m : ℝ) := by exact_mod_cast hrT
    have hmono := a1_mono hTT0 hs0.le hs hρT
    have hTT : ((2 : ℝ) ^ k) ^ 2 / (4 * (T41 m : ℝ) ^ 2) ≤
        ((2 : ℝ) ^ k) ^ 2 / (4 * (4199 / 100000 * 25165824) ^ 2) := by
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      have := pow_le_pow_left₀ (by norm_num) hTlow 2
      linarith
    have hsq : (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (T41 m : ℝ) ^ 2)) ^ 2 ≤
        (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (4199 / 100000 * 25165824) ^ 2)) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 2
    have hkey : (1 + (r : ℝ) ^ 2 / (4 * (T41 m : ℝ) ^ 2)) ^ 2 < uk14 k ^ 2 * (r : ℝ) := by
      have h1 : (1 + (r : ℝ) ^ 2 / (4 * (T41 m : ℝ) ^ 2)) ^ 2 * (2 : ℝ) ^ k <
          uk14 k ^ 2 * (r : ℝ) * (2 : ℝ) ^ k := by
        calc (1 + (r : ℝ) ^ 2 / (4 * (T41 m : ℝ) ^ 2)) ^ 2 * (2 : ℝ) ^ k
            ≤ (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (T41 m : ℝ) ^ 2)) ^ 2 * (r : ℝ) := hmono
          _ ≤ (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (4199 / 100000 * 25165824) ^ 2)) ^ 2 * (r : ℝ) :=
            mul_le_mul_of_nonneg_right hsq hρ0.le
          _ < uk14 k ^ 2 * (2 : ℝ) ^ k * (r : ℝ) := mul_lt_mul_of_pos_right hnum1 hρ0
          _ = uk14 k ^ 2 * (r : ℝ) * (2 : ℝ) ^ k := by ring
      exact lt_of_mul_lt_mul_right h1 hs0.le
    have hsqrt0 : 0 < √(r : ℝ) := Real.sqrt_pos.mpr hρ0
    have hfin : (1 + (r : ℝ) ^ 2 / (4 * (T41 m : ℝ) ^ 2)) / √(r : ℝ) < uk14 k := by
      rw [div_lt_iff₀ hsqrt0]
      by_contra hcon
      push Not at hcon
      have := pow_le_pow_left₀ (mul_nonneg hu0.le (Real.sqrt_nonneg _)) hcon 2
      rw [mul_pow, Real.sq_sqrt hρ0.le] at this
      linarith
    exact lt_of_le_of_lt hb1 hfin
  · -- the second bound
    have hb := hb2 hTr
    have hdr : ((d * r : ℕ) : ℝ) ≤ (m : ℝ) := by
      exact_mod_cast a1_r_le hi21 hm hd ha (by rw [← hT.hX]; exact hrel)
    push_cast at hdr
    have hn2 := a1_num2 hd hk hk'
    have hd0 : (0 : ℝ) < d := by rcases hd with rfl | rfl | rfl <;> norm_num
    have hmpos : (0 : ℝ) < m := by linarith
    -- w := d·u²·c²; w·m ≥ w·m₀ > 1, so d·r ≤ m < w·m², i.e. r < (u·c·m)² ≤ (u·T)²
    have hw0 : 0 ≤ (d : ℝ) * uk14 k ^ 2 * (4199 / 100000) ^ 2 := by positivity
    have hwm : 1 < (d : ℝ) * uk14 k ^ 2 * (4199 / 100000) ^ 2 * m := by
      have := mul_le_mul_of_nonneg_left hmR hw0
      linarith
    have hwm2 : (m : ℝ) < (d : ℝ) * uk14 k ^ 2 * (4199 / 100000) ^ 2 * m * m := by
      have := mul_lt_mul_of_pos_right hwm hmpos
      linarith
    have hr2 : (r : ℝ) < (uk14 k * (4199 / 100000 * m)) ^ 2 := by
      have e : (d : ℝ) * uk14 k ^ 2 * (4199 / 100000) ^ 2 * m * m = (d : ℝ) * (uk14 k * (4199 / 100000 * m)) ^ 2 := by
        ring
      rw [e] at hwm2
      have : (d : ℝ) * (r : ℝ) < (d : ℝ) * (uk14 k * (4199 / 100000 * m)) ^ 2 := by linarith
      exact lt_of_mul_lt_mul_left this hd0.le
    have hr3 : (uk14 k * (4199 / 100000 * m)) ^ 2 ≤ (uk14 k * (T41 m : ℝ)) ^ 2 := by
      apply pow_le_pow_left₀ (by positivity)
      exact mul_le_mul_of_nonneg_left hTc hu0.le
    have hfin : √(r : ℝ) / (T41 m : ℝ) < uk14 k := by
      rw [div_lt_iff₀ hTT0, Real.sqrt_lt' (by positivity)]
      linarith
    exact lt_of_le_of_lt hb hfin

end F12S.R14.T3
