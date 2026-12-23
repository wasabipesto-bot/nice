import R8STest
import R8SDefs2

/-!
# Round 8, leg S9: the single-end stages S5 `stage_extract`, S6 `stage_pass2` (`R8SPass`)

heavy-seven §3 with divisor-ranks §5.3 (rows 0–4). Until legs S8 (T2 `test_extract`) and S3 are DONE, the
stages are proved as `…_H` with the explicit hypothesis `T2Stmt` (the frozen type of T2, verbatim) and, for S6,
`S3All` (the estimates of leg S3 that `test_sep'` still takes). Names `T2Stmt`, `S3All`, `…_H` are in no sketch.
-/

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address Niceness

/-- the frozen statement of T2 `test_extract` (sketch `R8S.lean`), as a proposition -/
def T2Stmt : Prop :=
  ∀ {m x : ℕ} {ε A lo hi : ℤ}, 9000000000000 ≤ m → 1 ≤ x → x < m →
    gN m x = 7 → (ε = 1 ∨ ε = -1) → Window m x (E85 m) ε A lo hi →
    (∀ q : ℕ, 1 ≤ q → q ≤ 80 →
      400 / (m : ℝ) < |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m))|) →
    ∀ {w h p c : ℝ}, 0 < h → h ≤ w → 0 < c → c ≤ p → w + h < 1 → p + c < 1 →
    w + h ≤ ((E85 m : ℝ) - 5) * 7 / m → 7 * (26 / 1000) + 14 / M55 ≤ p - c →
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      (w - p) * (lam55 : ℝ) ≤ Err 7 1 7 w p c (424 / 10000) u u1 v v1 C b0 b1

/-! ## Common facts -/

lemma m_big {i : ℕ} (hi : 41 ≤ i) : 9000000000000 ≤ 7 * 2 ^ i := by
  have : 2 ^ 41 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  have h41 : (2 : ℕ) ^ 41 = 2199023255552 := by norm_num
  omega

lemma E85_ge {m : ℕ} : 85 * m ≤ 1000 * E85 m := by unfold E85 cdiv; omega
lemma E115_ge {m : ℕ} : 115 * m ≤ 1000 * E115 m := by unfold E115 cdiv; omega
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
  have hm := m_big hi
  generalize hmdef : 7 * 2 ^ i = m at *
  have hmR : (9000000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hE8 : 8 ≤ E85 m := by have := @E85_ge m; omega
  obtain ⟨ε, A, lo, hi', hε, W, _⟩ := window_of_end (by omega) hx1 hxm hE8 hend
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
  have hE85R : (85 : ℝ) * m ≤ 1000 * (E85 m : ℝ) := by exact_mod_cast (@E85_ge m)
  have harc : (45 / 100 : ℝ) + 14 / 100 ≤ ((E85 m : ℝ) - 5) * 7 / m := by
    rw [le_div_iff₀ hmpos]; linarith
  have hplat : 7 * ((26 : ℝ) / 1000) + 14 / M55 ≤ 25 / 100 - 65 / 1000 := by unfold M55; norm_num
  obtain ⟨u, u1, v, v1, C, b0, b1, h0u, h0u1, h0v, h0v1, h0C, h0b0, h0b1, hu, hu1, hv, hv1, hC, hb0, hb1, hineq⟩ :=
    hT2 hm hx1 hxm hg hε W hq (w := 45 / 100) (h := 14 / 100) (p := 25 / 100) (c := 65 / 1000)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) harc hplat
  have hrow := hRE u u1 v v1 C b0 b1 h0u h0u1 h0v h0v1 h0C h0b0 h0b1
  rw [hQp, hw, hh, hp, hc, hf, hlhs, hw, hp] at hrow
  push_cast at hrow
  have := hrow hu hu1 hv hv1 hC hb0 hb1
  linarith

end F12S.R8.S
