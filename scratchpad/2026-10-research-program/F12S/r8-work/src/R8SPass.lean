import R8STest
import R8SDefs2

/-!
# Round 8, leg S9: the single-end stages S5 `stage_extract`, S6 `stage_pass2` (`R8SPass`)

heavy-seven §3 with divisor-ranks §5.3 (rows 0–4). Until legs S8 (T2 `test_extract`) and S3 are DONE, the
stages are proved as `…_H` with the explicit hypotheses `T2Stmt` (builder E's `test_extract'`) and, for S6,
`T1Stmt` (the announced `test_sep'`, frozen T1 plus `2 < f·M55`, the form builder E's stages use). Names `T1Stmt`,
`T2Stmt`, `…_H` and the helpers are in no sketch.
-/

set_option linter.unusedVariables false

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address Niceness

/-- the statement of T2 `test_extract` as builder E announces it (`test_extract'`: the frozen type plus
`E85 m − 7 ≤ hi − lo` after the window), without the temporary `hS3` (as `hT1` below), as a proposition -/
def T2Stmt : Prop :=
  ∀ {m x : ℕ} {ε A lo hi : ℤ}, 9000000000000 ≤ m → 1 ≤ x → x < m →
    gN m x = 7 → (ε = 1 ∨ ε = -1) → Window m x (E85 m) ε A lo hi → (E85 m : ℤ) - 7 ≤ hi - lo →
    (∀ q : ℕ, 1 ≤ q → q ≤ 80 →
      400 / (m : ℝ) < |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m))|) →
    ∀ {w h p c : ℝ}, 0 < h → h ≤ w → 0 < c → c ≤ p → w + h < 1 → p + c < 1 →
    w + h ≤ ((E85 m : ℝ) - 5) * 7 / m → 7 * (26 / 1000) + 14 / M55 ≤ p - c →
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      (w - p) * (lam55 : ℝ) ≤ Err 7 1 7 w p c (424 / 10000) u u1 v v1 C b0 b1

/-! ## Common facts -/

lemma pass_m_big {i : ℕ} (hi : 41 ≤ i) : 9000000000000 ≤ 7 * 2 ^ i := by
  have : 2 ^ 41 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  have h41 : (2 : ℕ) ^ 41 = 2199023255552 := by norm_num
  omega

lemma pass_E85_ge {m : ℕ} : 85 * m ≤ 1000 * E85 m := by unfold E85 cdiv; omega
lemma pass_E115_ge {m : ℕ} : 115 * m ≤ 1000 * E115 m := by unfold E115 cdiv; omega
lemma E85_le_E115 (m : ℕ) : E85 m ≤ E115 m := by unfold E85 E115 cdiv; omega

lemma window_of_end {m x E : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E)
    (hend : KGe (m + 1) x E ∨ JGe (m + 1) x E) :
    ∃ ε A lo hi : ℤ, (ε = 1 ∨ ε = -1) ∧ Window m x E ε A lo hi ∧ (E : ℤ) - 7 ≤ hi - lo := by
  rcases hend with hK | hJ
  · exact ⟨1, 1, 2, (E : ℤ) - 5, Or.inl rfl, high hm hx1 hxm hE hK, by omega⟩
  · exact ⟨-1, 3, -(E : ℤ), -1, Or.inr rfl, low hm hx1 hxm hJ, by omega⟩

/-- the row of `Ledger55` with a given tag, with the table's parameters -/
lemma row_of_tag {rows : List Row55} (hL : Ledger55 rows) {e : ℕ × ℕ × ℚ × ℚ × ℚ × ℚ × ℚ} (he : e ∈ table55) :
    ∃ r ∈ rows, r.OK ∧ r.tag = e.1 ∧ r.Qp = e.2.1 ∧ r.f = e.2.2.1 ∧ r.w = e.2.2.2.1 ∧
      r.h = e.2.2.2.2.1 ∧ r.p = e.2.2.2.2.2.1 ∧ r.c = e.2.2.2.2.2.2 ∧
      r.lhs = (if e.1 = 0 then (r.w - r.p) * lam55 else r.w - r.p) := by
  obtain ⟨r, hr, h1⟩ := hL.complete e he
  exact ⟨r, hr, hL.rows_ok r hr, h1⟩

/-- with `gcd(x², m) = 7`: `7 ∣ m`, `49 ∤ m`, `7 ∣ x`, and `m/7` is prime to `x` -/
lemma g7_facts {m x : ℕ} (hg : gN m x = 7) : 7 ∣ m ∧ ¬ 49 ∣ m ∧ 7 ∣ x ∧ Nat.Coprime (m / 7) x := by
  have h7x2 : 7 ∣ x ^ 2 := hg ▸ Nat.gcd_dvd_right m (x ^ 2)
  have h7m : 7 ∣ m := hg ▸ Nat.gcd_dvd_left m (x ^ 2)
  have h7x : 7 ∣ x := Nat.Prime.dvd_of_dvd_pow (by norm_num) h7x2
  have h49 : ¬ 49 ∣ m := by
    intro h49
    have h49x : 49 ∣ x ^ 2 := by obtain ⟨y, hy⟩ := h7x; exact ⟨y ^ 2, by rw [hy]; ring⟩
    have := Nat.dvd_gcd h49 h49x
    rw [show Nat.gcd m (x ^ 2) = gN m x from rfl, hg] at this
    omega
  refine ⟨h7m, h49, h7x, ?_⟩
  apply Nat.coprime_of_dvd
  intro p hp hpM hpx
  obtain ⟨M', hM'⟩ := h7m
  have hM'e : m / 7 = M' := by rw [hM']; omega
  rw [hM'e] at hpM
  have hpm : p ∣ m := by rw [hM']; exact dvd_mul_of_dvd_right hpM 7
  have hpx2 : p ∣ x ^ 2 := dvd_pow hpx (by norm_num)
  have hp7 : p ∣ 7 := by have := Nat.dvd_gcd hpm hpx2; rwa [show Nat.gcd m (x ^ 2) = gN m x from rfl, hg] at this
  have hp7' : p = 7 := (Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp hp7
  subst hp7'
  apply h49
  rw [hM']; exact mul_dvd_mul_left 7 hpM

/-! ## S5 -/

/-- from `|q·x³/(7m) − A'| ≤ 400/m` with `q ≤ 80`: the reduced relation of heavy-seven §3 -/
lemma relation_of_approx {m x q : ℕ} (hm : 9000000000000 ≤ m) (hg : gN m x = 7) (hq1 : 1 ≤ q) (hq80 : q ≤ 80)
    (hap : |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m))| ≤ 400 / (m : ℝ)) :
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x 7 Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧ 1 ≤ Q ∧ Q ≤ 80 ∧
      τ ≠ 0 ∧ |τ| ≤ 2800 ∧ (49 : ℤ) ∣ τ := by
  have hm0 : 0 < m := by omega
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  obtain ⟨h7m, h49, h7x, hcop⟩ := g7_facts hg
  set A' : ℤ := round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m)) with hA'
  set τ' : ℤ := (q : ℤ) * (x : ℤ) ^ 3 - 7 * m * A' with hτ'
  have hτ'R : |(τ' : ℝ)| ≤ 2800 := by
    have e : (τ' : ℝ) = 7 * m * ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - A') := by
      rw [hτ']; push_cast; field_simp
    rw [e, abs_mul, abs_of_pos (by positivity)]
    have := mul_le_mul_of_nonneg_left hap (by positivity : (0 : ℝ) ≤ 7 * m)
    calc 7 * (m : ℝ) * |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - A'| ≤ 7 * m * (400 / m) := this
      _ = 2800 := by field_simp; ring
  have hτ'Z : |τ'| ≤ 2800 := by exact_mod_cast hτ'R
  set d : ℕ := Int.gcd (q : ℤ) A' with hd
  have hd0 : 0 < d := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast (by omega : q ≠ 0))
  obtain ⟨Q', hQ'⟩ : (d : ℤ) ∣ (q : ℤ) := Int.gcd_dvd_left _ _
  obtain ⟨A, hA⟩ : (d : ℤ) ∣ A' := Int.gcd_dvd_right _ _
  have hdτ : (d : ℤ) ∣ τ' := by
    rw [hτ']
    exact dvd_sub (dvd_mul_of_dvd_left ⟨Q', hQ'⟩ _) (dvd_mul_of_dvd_right ⟨A, hA⟩ _)
  obtain ⟨τ, hτ⟩ := hdτ
  have hdZ : (0 : ℤ) < d := by exact_mod_cast hd0
  have hQ'pos : 0 < Q' := by
    have : (0 : ℤ) < q := by exact_mod_cast (by omega : 0 < q)
    rw [hQ'] at this; exact pos_of_mul_pos_right this hdZ.le
  set Q : ℕ := Q'.toNat with hQdef
  have hQR : (Q : ℤ) = Q' := Int.toNat_of_nonneg hQ'pos.le
  have hrel : (Q : ℤ) * (x : ℤ) ^ 3 = 7 * m * A + τ := by
    have h1 : (d : ℤ) * (Q' * (x : ℤ) ^ 3) = (d : ℤ) * (7 * m * A + τ) := by
      have := hτ'; rw [hQ', hA] at this
      linear_combination -this + hτ
    rw [hQR]; exact mul_left_cancel₀ hdZ.ne' h1
  have hgcd : Int.gcd (Q : ℤ) A = 1 := by
    rw [hQR]
    have := Int.gcd_div_gcd_div_gcd (show 0 < Int.gcd (q : ℤ) A' from hd0)
    rw [← hd, hQ', hA, Int.mul_ediv_cancel_left _ hdZ.ne', Int.mul_ediv_cancel_left _ hdZ.ne'] at this
    exact this
  have hQ1 : 1 ≤ Q := by omega
  have hQ80 : Q ≤ 80 := by
    have : (Q : ℤ) ≤ q := by rw [hQR, hQ']; nlinarith
    omega
  have hτle : |τ| ≤ 2800 := by
    have : |τ'| = d * |τ| := by rw [hτ, abs_mul, abs_of_pos hdZ]
    have h1 : |τ| ≤ |τ'| := by rw [this]; nlinarith [abs_nonneg τ]
    linarith
  refine ⟨Q, A, τ, ?_, hgcd, hQ1, hQ80, ?_, hτle, ?_⟩
  · unfold Rel; push_cast; linarith [hrel]
  · -- τ = 0 would force m/7 ∣ Q
    intro h0
    rw [h0, add_zero] at hrel
    obtain ⟨M', hM'⟩ := h7m
    have hM'7 : m / 7 = M' := by rw [hM']; omega
    rw [hM'7] at hcop
    have hdvd : (M' : ℤ) ∣ (Q : ℤ) * (x : ℤ) ^ 3 := ⟨49 * A, by rw [hrel, hM']; push_cast; ring⟩
    have hdvd' : M' ∣ Q * x ^ 3 := by exact_mod_cast hdvd
    have hMQ : M' ∣ Q := (hcop.pow_right 3).dvd_of_dvd_mul_right hdvd'
    have := Nat.le_of_dvd (by omega) hMQ
    omega
  · -- 49 ∣ τ: 7 ∣ x, 7 ∣ m
    obtain ⟨y, hy⟩ := h7x
    obtain ⟨M', hM'⟩ := h7m
    have : τ = (Q : ℤ) * (x : ℤ) ^ 3 - 7 * m * A := by linarith
    rw [this]
    exact ⟨(Q : ℤ) * 7 * (y : ℤ) ^ 3 - M' * A, by rw [hy, hM']; push_cast; ring⟩

/-- S5 `stage_extract` with T2 as an explicit hypothesis (rule 3): an end of a `g = 7` digit reaching `⌈.085m⌉`
gives a small cube relation -/
theorem stage_extract_H (hT2 : T2Stmt) {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ} (hi : 41 ≤ i)
    (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
    (hend : KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) :
    ∃ (Q : ℕ) (A τ : ℤ), Rel (7 * 2 ^ i) x 7 Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧ 1 ≤ Q ∧ Q ≤ 80 ∧
      τ ≠ 0 ∧ |τ| ≤ 2800 ∧ (49 : ℤ) ∣ τ := by
  have hm := pass_m_big hi
  generalize hmdef : 7 * 2 ^ i = m at *
  have hmR : (9000000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hE8 : 8 ≤ E85 m := by have := @pass_E85_ge m; omega
  obtain ⟨ε, A, lo, hi', hε, W, hlohi⟩ := window_of_end (by omega) hx1 hxm hE8 hend
  by_cases hq : ∃ q : ℕ, 1 ≤ q ∧ q ≤ 80 ∧
      |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m))| ≤ 400 / (m : ℝ)
  · obtain ⟨q, hq1, hq80, hap⟩ := hq
    exact relation_of_approx hm hg hq1 hq80 hap
  exfalso
  push_neg at hq
  obtain ⟨r, _, hOK, htag, hQp, hf, hw, hh, hp, hc, hlhs⟩ :=
    row_of_tag hL (e := (0, 1, 424 / 10000, 45 / 100, 14 / 100, 25 / 100, 65 / 1000)) (by simp [table55])
  simp only at htag hQp hf hw hh hp hc hlhs
  rw [if_pos trivial] at hlhs
  obtain ⟨_, _, _, _, _, _, _, _, hRE⟩ := hOK
  have hE85R : (85 : ℝ) * m ≤ 1000 * (E85 m : ℝ) := by exact_mod_cast (@pass_E85_ge m)
  have harc : (45 / 100 : ℝ) + 14 / 100 ≤ ((E85 m : ℝ) - 5) * 7 / m := by
    rw [le_div_iff₀ hmpos]; linarith
  have hplat : 7 * ((26 : ℝ) / 1000) + 14 / M55 ≤ 25 / 100 - 65 / 1000 := by unfold M55; norm_num
  obtain ⟨u, u1, v, v1, C, b0, b1, h0u, h0u1, h0v, h0v1, h0C, h0b0, h0b1, hu, hu1, hv, hv1, hC, hb0, hb1, hineq⟩ :=
    hT2 hm hx1 hxm hg hε W hlohi hq (w := 45 / 100) (h := 14 / 100) (p := 25 / 100) (c := 65 / 1000)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) harc hplat
  have hrow := hRE u u1 v v1 C b0 b1 h0u h0u1 h0v h0v1 h0C h0b0 h0b1
  rw [hQp, hw, hh, hp, hc, hf, hlhs, hw, hp] at hrow
  push_cast at hrow
  have := hrow hu hu1 hv hv1 hC hb0 hb1
  linarith

/-! ## S6 -/

/-- the type of the announced `test_sep'` (the frozen T1 plus `2 < f·M55`, without the temporary `hS3`), the same
form as builder E's `hT1` -/
def T1Stmt : Prop :=
  ∀ {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
    (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
    (hX : Int.gcd X m = 7)
    {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
    (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
    (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
    (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
    {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
    (hf : 0 < f) (hfT : f * m - 1 ≤ T) (hfM : 2 < f * M55),
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧
      b1 ≤ b1U p c ∧ w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1

/-- `gcd(x³, m) = 7` when `gcd(x², m) = 7` -/
lemma gcd_cube7 {m x : ℕ} (hg : gN m x = 7) : Int.gcd ((x : ℤ) ^ 3) (m : ℤ) = 7 := by
  obtain ⟨h7m, h49, h7x, hcop⟩ := g7_facts hg
  obtain ⟨M', hM'⟩ := h7m
  have hM'7 : m / 7 = M' := by rw [hM']; omega
  rw [hM'7] at hcop
  have h7M : Nat.Coprime 7 M' := by
    rw [Nat.Prime.coprime_iff_not_dvd (by norm_num)]
    intro h; apply h49; rw [hM']; exact mul_dvd_mul_left 7 h
  have e1 : Int.gcd ((x : ℤ) ^ 3) (m : ℤ) = Nat.gcd (x ^ 3) m := by
    rw [show ((x : ℤ) ^ 3) = ((x ^ 3 : ℕ) : ℤ) by push_cast; ring]; exact Int.gcd_natCast_natCast _ _
  rw [e1, hM', Nat.Coprime.gcd_mul _ h7M]
  have h1 : Nat.gcd (x ^ 3) 7 = 7 := Nat.gcd_eq_right (dvd_pow h7x (by norm_num))
  have h2 : Nat.gcd (x ^ 3) M' = 1 := (hcop.pow_right 3).symm
  rw [h1, h2]

lemma half_max_le {z B : ℝ} (h0 : 0 ≤ B) (hz : z ≤ 2 * B) : (1 / 2) * max 0 z ≤ B := by
  have : max 0 z ≤ 2 * B := max_le (by linarith) hz
  linarith

set_option maxHeartbeats 1000000 in
/-- the second pass for one row: a reduced relation `QX = 7mA' + τ` and a window of the digit's square against its
own cube labels, with the plateau and arc conditions of the row, contradict T1 and the row -/
theorem pass_core (hT1 : T1Stmt) {rows : List Row55} (hL : Ledger55 rows) {tg Qp : ℕ} {f w h p c : ℚ}
    (he : (tg, Qp, f, w, h, p, c) ∈ table55) (htg : tg ≠ 0)
    {m x E Q T : ℕ} {ε A lo hi A' τ : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE8 : 8 ≤ E) (hEm : E ≤ m) (W : Window m x E ε A lo hi)
    (hrel : Rel m x 7 Q A' τ) (hco : Int.gcd (Q : ℤ) A' = 1) (hQ1 : 1 ≤ Q) (hQQ : Q ≤ Qp) (hQ80 : Qp ≤ 80)
    (hTpos : 1 ≤ T) (hfT : (f : ℝ) * m - 1 ≤ T)
    (hroom : 2 * (Q : ℝ) * T ≤ (hi : ℝ) - lo)
    (harc : (w : ℝ) + h ≤ ((E : ℝ) - 5) * 7 / m)
    (hpl : (1 / 2) * max 0 (7 / (Q : ℝ) - |(τ : ℝ)| * ((hi : ℝ) - lo - 2 * Q * T) / (Q * m)) +
      |(τ : ℝ)| / (2 * m) + |(τ : ℝ)| * ((T : ℝ) - 1) / m + 2 * 7 / M55 ≤ (p : ℝ) - c) : False := by
  unfold T1Stmt at hT1
  have hm0 : 0 < m := by omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  obtain ⟨r, hr, htag, hQp, hf, hw, hh, hp, hc, hlhs⟩ := hL.complete _ he
  simp only at htag hQp hf hw hh hp hc hlhs
  rw [if_neg htg] at hlhs
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, hRow⟩ := hL.rows_ok r hr
  rw [hQp, hf, hw, hh, hp, hc, hlhs, hw, hp] at hRow
  simp only [hf, hw, hh, hp, hc] at o1 o2 o3 o4 o5 o6 o7 o8
  -- lemma H
  have hroomZ : 2 * (Q : ℤ) * T ≤ hi - lo := by
    have : ((2 * (Q : ℤ) * T : ℤ) : ℝ) ≤ ((hi - lo : ℤ) : ℝ) := by push_cast; linarith
    exact_mod_cast this
  have hk : lo + (Q : ℤ) * T ≤ hi - (Q : ℤ) * T := by linarith
  obtain ⟨ks, ts, hks1, hks2, hts, hH⟩ := lemmaH (g := 7) (m := m) (Q := Q) (X := (x : ℤ) ^ 3) (A := A')
    (τ := τ) (by norm_num) hm0 (by omega) hrel (by rw [Int.gcd_comm]; exact hco)
    ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 - ε * (x : ℝ) ^ 2 / m) (lo + (Q : ℤ) * T) (hi - (Q : ℤ) * T) hk
  have ek : (((hi - (Q : ℤ) * T : ℤ)) : ℝ) - ((lo + (Q : ℤ) * T : ℤ) : ℝ) = (hi : ℝ) - lo - 2 * Q * T := by
    push_cast; ring
  rw [ek] at hts
  simp only [Nat.cast_ofNat] at hts
  push_cast at hks1 hks2
  have hgx : (gN m x : ℝ) = 7 := by rw [hg]; norm_num
  obtain ⟨y, hy⟩ := (g7_facts hg).2.2.1
  have hyR : (x : ℝ) = 7 * y := by exact_mod_cast hy
  set d₀ : ℝ := |ts| + |(τ : ℝ)| * ((T : ℝ) - 1) / m with hd₀
  have htd : ∀ j : ℤ, |j| < T → |ts + (τ : ℝ) / m * j| ≤ d₀ := by
    intro j hj
    have hjT : |(j : ℝ)| ≤ (T : ℝ) - 1 := by
      have : |j| ≤ (T : ℤ) - 1 := by omega
      have : ((|j| : ℤ) : ℝ) ≤ (((T : ℤ) - 1 : ℤ) : ℝ) := by exact_mod_cast this
      push_cast at this; exact this
    have h2 : |(τ : ℝ) / m * j| ≤ |(τ : ℝ)| * ((T : ℝ) - 1) / m := by
      rw [abs_mul, abs_div, abs_of_pos hmpos, div_mul_eq_mul_div]
      apply div_le_div_of_nonneg_right _ hmpos.le
      exact mul_le_mul_of_nonneg_left hjT (abs_nonneg _)
    calc |ts + (τ : ℝ) / m * j| ≤ |ts| + |(τ : ℝ) / m * j| := abs_add_le _ _
      _ ≤ d₀ := by rw [hd₀]; linarith
  have hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ,
      phase m x (ks + (Q : ℤ) * j) - ε * (x : ℝ) ^ 2 / m - (ts + (τ : ℝ) / m * j) = (gN m x : ℝ) * J := by
    intro j _
    obtain ⟨n, hn⟩ := hH j
    obtain ⟨u, hu⟩ := Int.even_mul_pred_self (ks + (Q : ℤ) * j)
    refine ⟨49 * (y : ℤ) ^ 3 * u + n, ?_⟩
    have hu' : (((ks + (Q : ℤ) * j) * (ks + (Q : ℤ) * j - 1) : ℤ) : ℝ) = ((u + u : ℤ) : ℝ) := by
      exact_mod_cast hu
    rw [hgx]
    simp only [phase]
    push_cast at hn hu' ⊢
    rw [hyR] at hn ⊢
    linear_combination hn + (343 * (y : ℝ) ^ 3 / 2) * hu'
  have hwin : CrossWin m x E ε A (phase m x) (ks - (Q : ℤ) * ((T : ℤ) - 1)) (ks + (Q : ℤ) * ((T : ℤ) - 1)) := by
    have hp1 := placement (Q := Q) (T := T) (lo := lo) (hi := hi) (ks := ks) (by linarith) (by linarith)
      (v := -((T : ℤ) - 1)) (by rw [abs_neg, abs_of_nonneg (by omega)])
    have hp2 := placement (Q := Q) (T := T) (lo := lo) (hi := hi) (ks := ks) (by linarith) (by linarith)
      (v := (T : ℤ) - 1) (by rw [abs_of_nonneg (by omega)])
    intro a k ha1 ha2 hk1 hk2
    exact W.disjoint a k ha1 ha2 (by linarith [hp1.1]) (by linarith [hp2.2])
  have hF : ∀ k : ℤ, phase m x k = (((x : ℤ) ^ 3 : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
      ((x : ℝ) ^ 3 / m) * k + (x : ℝ) ^ 3 / (m : ℝ) ^ 2 := by
    intro k; simp only [phase]; push_cast; ring
  have harc' : (w : ℝ) + h ≤ ((E : ℝ) - 5) * (gN m x : ℝ) / m := by rw [hgx]; exact harc
  have hplat : d₀ + 2 * (gN m x : ℝ) / M55 ≤ (p : ℝ) - c := by
    rw [hgx, hd₀]; linarith
  obtain ⟨u', u1, v', v1, C, b0, b1, p1, p2, p3, p4, p5, p6, p7, q1, q2, q3, q4, q5, q6, q7, hle⟩ :=
    hT1 (m := m) (x := x) (E := E) (ε := ε) (A := A) hm hx1 hxm (Or.inr (Or.inr hg)) hε hE8 hEm
      (phase m x) ((x : ℤ) ^ 3) _ _ hF (gcd_cube7 hg) (q := Q) (Qp := Qp) (T := T)
      hQ1 hQQ hQ80 ks hTpos (fun j => ts + (τ : ℝ) / m * j) ts ((τ : ℝ) / m) d₀
      (fun j => rfl) htd hcong hwin
      (w := w) (h := h) (p := p) (c := c) (f := f)
      (by exact_mod_cast o1) (by exact_mod_cast o2) (by exact_mod_cast o3) (by exact_mod_cast o4)
      (by exact_mod_cast o5) (by exact_mod_cast o6) harc' hplat (by exact_mod_cast o7) hfT
      (by rw [M55]; exact_mod_cast o8)
  have hlt := hRow u' u1 v' v1 C b0 b1 p1 p2 p3 p4 p5 p6 p7 q1 q2 q3 q4 q5 q6 q7
  push_cast at hlt
  linarith

/-! ### numerics of rows 1–4 -/

lemma pass_tail_le {m T a f amax : ℝ} (hm : 9000000000000 ≤ m) (ha0 : 0 ≤ a) (ha : a ≤ amax) (hf : 0 ≤ f)
    (hT : T ≤ f * m + 1) :
    a / (2 * m) + a * (T - 1) / m + 2 * 7 / M55 ≤ amax / 18000000000000 + amax * f + 14 / 9000000000000 := by
  have hmpos : 0 < m := by linarith
  have h1 : a / (2 * m) ≤ amax / (2 * m) := div_le_div_of_nonneg_right ha (by positivity)
  have h2 : amax / (2 * m) ≤ amax / 18000000000000 :=
    div_le_div_of_nonneg_left (by linarith) (by norm_num) (by linarith)
  have h3 : a * (T - 1) ≤ a * (f * m) := mul_le_mul_of_nonneg_left (by linarith) ha0
  have h4 : a * (T - 1) / m ≤ a * f := by
    rw [div_le_iff₀ hmpos]; linarith
  have h5 : a * f ≤ amax * f := mul_le_mul_of_nonneg_right ha hf
  have hM : (2 : ℝ) * 7 / M55 = 14 / 9000000000000 := by unfold M55; norm_num
  rw [hM]; linarith

/-- row 4 (`|τ| ≥ 98`): the max term vanishes -/
lemma num_row4 {m D T Q a : ℝ} (hm : 9000000000000 ≤ m) (hQ1 : 1 ≤ Q) (hQ80 : Q ≤ 80)
    (ha1 : 98 ≤ a) (ha2 : a ≤ 2800) (hD : 85 * m / 1000 - 7 ≤ D) (hT0 : 0 ≤ T) (hT : T ≤ m / 100000 + 1) :
    2 * Q * T ≤ D ∧ (1 / 2) * max 0 (7 / Q - a * (D - 2 * Q * T) / (Q * m)) + a / (2 * m) + a * (T - 1) / m
      + 2 * 7 / M55 ≤ 38 / 100 := by
  have hmpos : 0 < m := by linarith
  have hQpos : 0 < Q := by linarith
  have hQT : Q * T ≤ 80 * T := mul_le_mul_of_nonneg_right hQ80 hT0
  have hK : 834 * m / 10000 - 167 ≤ D - 2 * Q * T := by linarith
  refine ⟨by linarith, ?_⟩
  have hK0 : 0 ≤ D - 2 * Q * T := by linarith
  have haK : 98 * (D - 2 * Q * T) ≤ a * (D - 2 * Q * T) := mul_le_mul_of_nonneg_right ha1 hK0
  have h7 : 7 * m ≤ a * (D - 2 * Q * T) := by linarith
  have hz : 7 / Q - a * (D - 2 * Q * T) / (Q * m) ≤ 0 := by
    rw [sub_nonpos, div_le_div_iff₀ hQpos (by positivity)]
    have := mul_le_mul_of_nonneg_left h7 hQpos.le
    linarith
  rw [max_eq_left hz, mul_zero, zero_add]
  have hT' : T ≤ 1 / 100000 * m + 1 := by
    have e : (1 : ℝ) / 100000 * m = m / 100000 := by ring
    rw [e]; exact hT
  have := pass_tail_le (f := 1 / 100000) (amax := 2800) hm (by linarith) ha2 (by norm_num) hT'
  linarith

/-- rows 1–3 (`|τ| = 49`) -/
lemma num_49 {m D T Q a f κ c0 Q0 tgt : ℝ} (hm : 9000000000000 ≤ m) (ha : a = 49) (hQ0 : 0 < Q0) (hQ : Q0 ≤ Q)
    (hK : κ * m - c0 ≤ D - 2 * Q * T) (hc0 : 0 ≤ c0) (hκ : 49 * κ ≤ 7) (hroom : c0 ≤ κ * m)
    (hf : 0 ≤ f) (hT : T ≤ f * m + 1)
    (htgt : (7 - 49 * κ + 49 * c0 / 9000000000000) / Q0 / 2 + 49 / 18000000000000 + 49 * f +
      14 / 9000000000000 ≤ tgt) :
    2 * Q * T ≤ D ∧ (1 / 2) * max 0 (7 / Q - a * (D - 2 * Q * T) / (Q * m)) + a / (2 * m) + a * (T - 1) / m
      + 2 * 7 / M55 ≤ tgt := by
  subst ha
  have hmpos : 0 < m := by linarith
  have hQpos : 0 < Q := by linarith
  refine ⟨by linarith, ?_⟩
  set K := D - 2 * Q * T with hKdef
  have h1 : 49 * c0 ≤ 49 * c0 / 9000000000000 * m := by
    rw [div_mul_eq_mul_div, le_div_iff₀ (by norm_num)]; nlinarith
  have hKm : 49 * κ - 49 * c0 / 9000000000000 ≤ 49 * K / m := by
    rw [le_div_iff₀ hmpos]; nlinarith
  set B := 7 - 49 * κ + 49 * c0 / 9000000000000 with hB
  have hB0 : 0 ≤ B := by
    have : 0 ≤ 49 * c0 / 9000000000000 := by positivity
    linarith
  have hz : 7 / Q - 49 * K / (Q * m) ≤ B / Q0 := by
    have e : 7 / Q - 49 * K / (Q * m) = (7 - 49 * K / m) / Q := by
      field_simp
    rw [e]
    calc (7 - 49 * K / m) / Q ≤ B / Q := div_le_div_of_nonneg_right (by linarith) hQpos.le
      _ ≤ B / Q0 := div_le_div_of_nonneg_left hB0 hQ0 hQ
  have hmax := half_max_le (z := 7 / Q - 49 * K / (Q * m)) (B := B / Q0 / 2)
    (div_nonneg (div_nonneg hB0 hQ0.le) (by norm_num)) (by linarith)
  have := pass_tail_le (a := 49) (amax := 49) (T := T) hm (by norm_num) le_rfl hf hT
  linarith

set_option maxHeartbeats 1000000 in
/-- S6 over a general even `m ≥ 9·10¹²`, from the relation of S5 -/
theorem pass2_main (hT1 : T1Stmt) {rows : List Row55} (hL : Ledger55 rows) {m x Q : ℕ} {A' τ : ℤ}
    (hm : 9000000000000 ≤ m) (h2m : 2 ∣ m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : gN m x = 7)
    (hend : KGe (m + 1) x (E85 m) ∨ JGe (m + 1) x (E85 m))
    (hrel : Rel m x 7 Q A' τ) (hco : Int.gcd (Q : ℤ) A' = 1) (hQ1 : 1 ≤ Q) (hQ80 : Q ≤ 80)
    (hτ0 : τ ≠ 0) (hτ2800 : |τ| ≤ 2800) (h49 : (49 : ℤ) ∣ τ) :
    ((7 * (m : ℤ)) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * (m : ℤ)) ∣ (x : ℤ) ^ 3 + 49) ∧
      ¬ KGe (m + 1) x (E115 m) ∧ ¬ JGe (m + 1) x (E115 m) := by
  have hmR : (9000000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hE8 : 8 ≤ E85 m := by have := @pass_E85_ge m; omega
  have hEm : E85 m ≤ m := by unfold E85 cdiv; omega
  have hE85R : (85 : ℝ) * m ≤ 1000 * (E85 m : ℝ) := by exact_mod_cast (@pass_E85_ge m)
  obtain ⟨ε, A, lo, hi, hε, W, hlohi⟩ := window_of_end (by omega) hx1 hxm hE8 hend
  have hDR : 85 * (m : ℝ) / 1000 - 7 ≤ (hi : ℝ) - lo := by
    have : (((E85 m : ℤ) - 7 : ℤ) : ℝ) ≤ ((hi - lo : ℤ) : ℝ) := by exact_mod_cast hlohi
    push_cast at this; linarith
  set T5 : ℕ := ⌈(m : ℝ) / 100000⌉₊ with hT5
  have hT5a : (m : ℝ) / 100000 ≤ T5 := Nat.le_ceil _
  have hT5b : (T5 : ℝ) < (m : ℝ) / 100000 + 1 := Nat.ceil_lt_add_one (by positivity)
  have hT5p : 1 ≤ T5 := by
    have : (1 : ℝ) ≤ T5 := by linarith
    exact_mod_cast this
  set T4 : ℕ := ⌈4 * (m : ℝ) / 100000⌉₊ with hT4
  have hT4a : 4 * (m : ℝ) / 100000 ≤ T4 := Nat.le_ceil _
  have hT4b : (T4 : ℝ) < 4 * (m : ℝ) / 100000 + 1 := Nat.ceil_lt_add_one (by positivity)
  have hT4p : 1 ≤ T4 := by
    have : (1 : ℝ) ≤ T4 := by linarith
    exact_mod_cast this
  have hτR : |(τ : ℝ)| ≤ 2800 := by
    have : ((|τ| : ℤ) : ℝ) ≤ ((2800 : ℤ) : ℝ) := by exact_mod_cast hτ2800
    push_cast at this; exact this
  have harc85 : ((50 / 100 : ℚ) : ℝ) + ((9 / 100 : ℚ) : ℝ) ≤ ((E85 m : ℝ) - 5) * 7 / m := by
    rw [le_div_iff₀ hmpos]; push_cast; linarith
  by_cases h98 : 98 ≤ |τ|
  · -- row 4
    exfalso
    have h98R : (98 : ℝ) ≤ |(τ : ℝ)| := by
      have : ((98 : ℤ) : ℝ) ≤ ((|τ| : ℤ) : ℝ) := by exact_mod_cast h98
      push_cast at this; exact this
    obtain ⟨hr1, hr2⟩ := num_row4 (Q := (Q : ℝ)) hmR (by exact_mod_cast hQ1) (by exact_mod_cast hQ80) h98R hτR hDR
      (Nat.cast_nonneg _) hT5b.le
    exact pass_core hT1 hL (tg := 4) (Qp := 80) (f := 1 / 100000) (w := 50 / 100) (h := 9 / 100)
      (p := 43 / 100) (c := 5 / 100) (by simp [table55]) (by norm_num) hm hx1 hxm hg hε hE8 hEm W hrel hco hQ1
      hQ80 (by norm_num) hT5p (by push_cast; linarith) hr1 harc85 (le_trans hr2 (by push_cast; norm_num))
  have hτ49 : τ = 49 ∨ τ = -49 := by
    obtain ⟨s, hs⟩ := h49
    have := abs_lt.mp (not_le.mp h98)
    omega
  have ha49 : |(τ : ℝ)| = 49 := by rcases hτ49 with h | h <;> rw [h] <;> norm_num
  rcases (show Q = 1 ∨ Q = 2 ∨ Q = 3 ∨ 4 ≤ Q by omega) with hQ | hQ | hQ | hQ
  · -- Q = 1: the conclusion, then row 1 at `⌈.115m⌉`
    subst hQ
    have hdiv : (7 * (m : ℤ)) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * (m : ℤ)) ∣ (x : ℤ) ^ 3 + 49 := by
      unfold Rel at hrel; push_cast at hrel
      rcases hτ49 with h | h
      · left; exact ⟨A', by rw [h] at hrel; linarith⟩
      · right; exact ⟨A', by rw [h] at hrel; linarith⟩
    have no115 : ¬ (KGe (m + 1) x (E115 m) ∨ JGe (m + 1) x (E115 m)) := by
      intro h115
      have hE8' : 8 ≤ E115 m := by have := @pass_E115_ge m; omega
      have hEm' : E115 m ≤ m := by unfold E115 cdiv; omega
      have hE115R : (115 : ℝ) * m ≤ 1000 * (E115 m : ℝ) := by exact_mod_cast (@pass_E115_ge m)
      obtain ⟨ε', A₁, lo', hi', hε', W', hlohi'⟩ := window_of_end (by omega) hx1 hxm hE8' h115
      have hDR' : 115 * (m : ℝ) / 1000 - 7 ≤ (hi' : ℝ) - lo' := by
        have : (((E115 m : ℤ) - 7 : ℤ) : ℝ) ≤ ((hi' - lo' : ℤ) : ℝ) := by exact_mod_cast hlohi'
        push_cast at this; linarith
      obtain ⟨hr1, hr2⟩ := num_49 (D := (hi' : ℝ) - lo') (T := (T4 : ℝ)) (Q := ((1 : ℕ) : ℝ))
        (f := 4 / 100000) (κ := 11492 / 100000) (c0 := 9) (Q0 := 1) (tgt := 712 / 1000) hmR ha49
        (by norm_num) (by norm_num) (by push_cast; linarith) (by norm_num) (by norm_num) (by linarith)
        (by norm_num) (by linarith) (by norm_num)
      have harc : ((78 / 100 : ℚ) : ℝ) + ((24 / 1000 : ℚ) : ℝ) ≤ ((E115 m : ℝ) - 5) * 7 / m := by
        rw [le_div_iff₀ hmpos]; push_cast; linarith
      exact pass_core hT1 hL (tg := 1) (Qp := 1) (f := 4 / 100000) (w := 78 / 100) (h := 24 / 1000)
        (p := 736 / 1000) (c := 24 / 1000) (by simp [table55]) (by norm_num) hm hx1 hxm hg hε' hE8' hEm' W'
        hrel hco le_rfl le_rfl (by norm_num) hT4p (by push_cast; linarith) hr1 harc
        (le_trans hr2 (by push_cast; norm_num))
    exact ⟨hdiv, fun h => no115 (Or.inl h), fun h => no115 (Or.inr h)⟩
  · -- Q = 2: parity
    exfalso
    subst hQ
    unfold Rel at hrel; push_cast at hrel
    obtain ⟨m', hm'⟩ := h2m
    rw [hm'] at hrel; push_cast at hrel
    obtain ⟨t, ht⟩ : ∃ t : ℤ, t = (m' : ℤ) * A' := ⟨_, rfl⟩
    obtain ⟨X, hX⟩ : ∃ X : ℤ, X = (x : ℤ) ^ 3 := ⟨_, rfl⟩
    have : (2 : ℤ) * X = 14 * t + τ := by rw [hX, ht]; linear_combination hrel
    omega
  · -- Q = 3: row 2
    exfalso
    subst hQ
    obtain ⟨hr1, hr2⟩ := num_49 (D := (hi : ℝ) - lo) (T := (T4 : ℝ)) (Q := ((3 : ℕ) : ℝ))
      (f := 4 / 100000) (κ := 8476 / 100000) (c0 := 13) (Q0 := 3) (tgt := 494 / 1000) hmR ha49
      (by norm_num) (by norm_num) (by push_cast; linarith) (by norm_num) (by norm_num) (by linarith)
      (by norm_num) (by linarith) (by norm_num)
    have harc : ((56 / 100 : ℚ) : ℝ) + ((3 / 100 : ℚ) : ℝ) ≤ ((E85 m : ℝ) - 5) * 7 / m := by
      rw [le_div_iff₀ hmpos]; push_cast; linarith
    exact pass_core hT1 hL (tg := 2) (Qp := 3) (f := 4 / 100000) (w := 56 / 100) (h := 3 / 100)
      (p := 52 / 100) (c := 26 / 1000) (by simp [table55]) (by norm_num) hm hx1 hxm hg hε hE8 hEm W
      hrel hco hQ1 le_rfl (by norm_num) hT4p (by push_cast; linarith) hr1 harc
      (le_trans hr2 (by push_cast; norm_num))
  · -- Q ≥ 4: row 3
    exfalso
    have hQT : (Q : ℝ) * T5 ≤ 80 * T5 :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hQ80) (Nat.cast_nonneg _)
    obtain ⟨hr1, hr2⟩ := num_49 (D := (hi : ℝ) - lo) (T := (T5 : ℝ)) (Q := (Q : ℝ))
      (f := 1 / 100000) (κ := 834 / 10000) (c0 := 167) (Q0 := 4) (tgt := 38 / 100) hmR ha49
      (by norm_num) (by exact_mod_cast hQ) (by linarith) (by norm_num) (by norm_num) (by linarith)
      (by norm_num) (by linarith) (by norm_num)
    exact pass_core hT1 hL (tg := 3) (Qp := 80) (f := 1 / 100000) (w := 50 / 100) (h := 9 / 100)
      (p := 43 / 100) (c := 5 / 100) (by simp [table55]) (by norm_num) hm hx1 hxm hg hε hE8 hEm W
      hrel hco hQ1 hQ80 (by norm_num) hT5p (by push_cast; linarith) hr1 harc85
      (le_trans hr2 (by push_cast; norm_num))

set_option maxHeartbeats 1000000 in
/-- S6 `stage_pass2` with T1 (`T1Stmt`, the announced `test_sep'`) and T2 (`T2Stmt`) as explicit hypotheses
(rule 3): the conclusion is the frozen one -/
theorem stage_pass2_H (hT1 : T1Stmt) (hT2 : T2Stmt) {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ}
    (hi : 41 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
    (hend : KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) :
    ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
      ¬ KGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) ∧ ¬ JGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) := by
  obtain ⟨Q, A', τ, hrel, hco, hQ1, hQ80, hτ0, hτ2800, h49⟩ := stage_extract_H hT2 hL hi hx1 hxm hg hend
  have hm := pass_m_big hi
  have h2m : 2 ∣ 7 * 2 ^ i := Dvd.dvd.mul_left (dvd_pow_self 2 (by omega)) 7
  have e77 : (7 * 7 * 2 ^ i : ℤ) = 7 * ((7 * 2 ^ i : ℕ) : ℤ) := by push_cast; ring
  rw [e77]
  generalize 7 * 2 ^ i = m at *
  exact pass2_main hT1 hL hm h2m hx1 hxm hg hend hrel hco hQ1 hQ80 hτ0 hτ2800 h49

end F12S.R8.S
