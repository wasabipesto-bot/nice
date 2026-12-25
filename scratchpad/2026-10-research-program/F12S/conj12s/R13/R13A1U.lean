import R12C4Even
import R13A2Cost

/-!
# Round 13, leg A1: `ubound_r` (NB §2, "`|U| < u_k` whenever `r ≥ 2^k`") (`R13A1U`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statement is the frozen one of `sketch/round13/R13Layer.lean`, verbatim.

Proof, from round 12's `cube_bounds` (with `c₁ = 0`, `η = 1`) and `c4_T` (`T ≥ .04439·m`):
- `r ≤ T`: the first bound `(1 + r²/(4T²))/√r`. Squared, `(1 + r²/(4T²))²/r` decreases for `r ≤ T`
  (`a1_mono`: `(1+b²)²a − (1+a²)²b = (a − b)(1 − 2ab − ab(a² + ab + b²))` with `a, b ≤ 1/2`), so it is at most its
  value at `s = 2^k`; with `T ≥ T₀ = .04439·9·2^21` the exact rational check `(1 + 4^k/(4T₀²))² < u_k²·2^k`
  (`a1_num1`, both sides squared; least relative margin 3.5·10⁻⁵ at `k = 13`) closes it. No square root is
  bounded by a decimal.
- `T ≤ r`: the second bound `√r/T`, with `d·r ≤ m` (`a1_r_le`: `r | m/d`), and `1 < d·u_k²·.04439²·9·2^21`
  (`a1_num2`, least 1.136 at `d = 1`).
Helpers carry the prefix `a1_`.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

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

/-- the table at the worst case `T₀ = .04439·9·2^21`, both sides squared, exact rationals -/
lemma a1_num1 : ∀ k, 9 ≤ k → k ≤ 18 →
    (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (4439 / 100000 * 18874368) ^ 2)) ^ 2 < uk k ^ 2 * 2 ^ k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]

/-- the second bound at the worst case: `1 < d·u_k²·.04439²·9·2^21` on the row's range of `k` -/
lemma a1_num2 {d k : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) (hk : kfst d ≤ k) (hk' : k ≤ klst d + 1) :
    1 < (d : ℝ) * uk k ^ 2 * (4439 / 100000) ^ 2 * 18874368 := by
  rcases hd with rfl | rfl | rfl
  · rw [show kfst 1 = 9 by rfl] at hk
    rw [show klst 1 = 14 by rfl] at hk'
    interval_cases k <;> norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15]
  · rw [show kfst 8 = 9 by rfl] at hk
    rw [show klst 8 = 17 by rfl] at hk'
    interval_cases k <;>
      norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]
  · rw [show kfst 9 = 11 by rfl] at hk
    rw [show klst 9 = 17 by rfl] at hk'
    interval_cases k <;>
      norm_num [a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]

/-- the table is positive on `9 ≤ k ≤ 18` -/
lemma a1_upos : ∀ k, 9 ≤ k → k ≤ 18 → 0 < uk k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]

/-- the denominator divides `m/d`: `d·r ≤ m` -/
lemma a1_r_le {i m d : ℕ} {Z a : ℤ} {h r : ℕ} (hi : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) : d * r ≤ m := by
  have hdm : (d : ℤ) ∣ (m : ℤ) := by
    subst hm
    rcases hd with rfl | rfl | rfl
    · exact one_dvd _
    · refine ⟨9 * 2 ^ (i - 3), ?_⟩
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

/-- A1 `ubound_r` (NB §2, "the bound `|U| < u_k` holds whenever `r ≥ 2^k`"): from round 12's `cube_bounds`
(first bound for `r ≤ T`, decreasing in `r` there; second bound and `r ≤ m/d` for `r ≥ T`) -/
theorem ubound_r {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst d ≤ k) (hk' : k ≤ klst d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ < uk k := by
  have hi21 := hT.i21
  have hm := hT.hm
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by rcases hT.row with ⟨h1, _⟩ | ⟨h1, _⟩ <;> omega
  have hk9 : 9 ≤ k := le_trans (by unfold kfst; split_ifs <;> omega) hk
  have hk18 : k ≤ 18 := le_trans hk' (by unfold klst; split_ifs <;> omega)
  have hmbig : 9 * 2 ^ 21 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 9 (Nat.pow_le_pow_right (by norm_num) hi21)
  have hmbig' : 18874368 ≤ m := by norm_num at hmbig; exact hmbig
  have hmR : (18874368 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hTc := c4_T (m := m) (by omega)
  have hTlow : (4439 / 100000 * 18874368 : ℝ) ≤ (T39 m : ℝ) := by linarith
  have hT1 : 1 ≤ T39 m := by
    have : (1 : ℝ) ≤ (T39 m : ℝ) := by linarith
    exact_mod_cast this
  have hcb := cube_bounds (m := m) (X := X) (c₁ := 0) (η := 1) (by omega) c₀ (Or.inl rfl) hT1 k₀ hr ha
    hrel (by simp)
  dsimp only at hcb
  obtain ⟨hb1, hb2, -, -⟩ := hcb
  have hu0 := a1_upos k hk9 hk18
  have hnum1 := a1_num1 k hk9 hk18
  have hs : ((2 : ℝ) ^ k) ≤ (r : ℝ) := by exact_mod_cast hrk
  have hs0 : (0 : ℝ) < (2 : ℝ) ^ k := by positivity
  have hTT0 : (0 : ℝ) < (T39 m : ℝ) := by linarith
  have hρ0 : (0 : ℝ) < (r : ℝ) := by linarith
  rcases le_total r (T39 m) with hrT | hTr
  · -- the first bound
    have hρT : (r : ℝ) ≤ (T39 m : ℝ) := by exact_mod_cast hrT
    have hmono := a1_mono hTT0 hs0.le hs hρT
    have hTT : ((2 : ℝ) ^ k) ^ 2 / (4 * (T39 m : ℝ) ^ 2) ≤
        ((2 : ℝ) ^ k) ^ 2 / (4 * (4439 / 100000 * 18874368) ^ 2) := by
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      have := pow_le_pow_left₀ (by norm_num) hTlow 2
      linarith
    have hsq : (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (T39 m : ℝ) ^ 2)) ^ 2 ≤
        (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (4439 / 100000 * 18874368) ^ 2)) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 2
    have hkey : (1 + (r : ℝ) ^ 2 / (4 * (T39 m : ℝ) ^ 2)) ^ 2 < uk k ^ 2 * (r : ℝ) := by
      have h1 : (1 + (r : ℝ) ^ 2 / (4 * (T39 m : ℝ) ^ 2)) ^ 2 * (2 : ℝ) ^ k <
          uk k ^ 2 * (r : ℝ) * (2 : ℝ) ^ k := by
        calc (1 + (r : ℝ) ^ 2 / (4 * (T39 m : ℝ) ^ 2)) ^ 2 * (2 : ℝ) ^ k
            ≤ (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (T39 m : ℝ) ^ 2)) ^ 2 * (r : ℝ) := hmono
          _ ≤ (1 + ((2 : ℝ) ^ k) ^ 2 / (4 * (4439 / 100000 * 18874368) ^ 2)) ^ 2 * (r : ℝ) :=
            mul_le_mul_of_nonneg_right hsq hρ0.le
          _ < uk k ^ 2 * (2 : ℝ) ^ k * (r : ℝ) := mul_lt_mul_of_pos_right hnum1 hρ0
          _ = uk k ^ 2 * (r : ℝ) * (2 : ℝ) ^ k := by ring
      exact lt_of_mul_lt_mul_right h1 hs0.le
    have hsqrt0 : 0 < √(r : ℝ) := Real.sqrt_pos.mpr hρ0
    have hfin : (1 + (r : ℝ) ^ 2 / (4 * (T39 m : ℝ) ^ 2)) / √(r : ℝ) < uk k := by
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
    have hw0 : 0 ≤ (d : ℝ) * uk k ^ 2 * (4439 / 100000) ^ 2 := by positivity
    have hwm : 1 < (d : ℝ) * uk k ^ 2 * (4439 / 100000) ^ 2 * m := by
      have := mul_le_mul_of_nonneg_left hmR hw0
      linarith
    have hwm2 : (m : ℝ) < (d : ℝ) * uk k ^ 2 * (4439 / 100000) ^ 2 * m * m := by
      have := mul_lt_mul_of_pos_right hwm hmpos
      linarith
    have hr2 : (r : ℝ) < (uk k * (4439 / 100000 * m)) ^ 2 := by
      have e : (d : ℝ) * uk k ^ 2 * (4439 / 100000) ^ 2 * m * m = (d : ℝ) * (uk k * (4439 / 100000 * m)) ^ 2 := by
        ring
      rw [e] at hwm2
      have : (d : ℝ) * (r : ℝ) < (d : ℝ) * (uk k * (4439 / 100000 * m)) ^ 2 := by linarith
      exact lt_of_mul_lt_mul_left this hd0.le
    have hr3 : (uk k * (4439 / 100000 * m)) ^ 2 ≤ (uk k * (T39 m : ℝ)) ^ 2 := by
      apply pow_le_pow_left₀ (by positivity)
      exact mul_le_mul_of_nonneg_left hTc hu0.le
    have hfin : √(r : ℝ) / (T39 m : ℝ) < uk k := by
      rw [div_lt_iff₀ hTT0, Real.sqrt_lt' (by positivity)]
      linarith
    exact lt_of_le_of_lt hb hfin

end F12S.R13
