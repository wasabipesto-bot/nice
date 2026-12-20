import F12S.C55.Smooth

/-!
# F12S.C55.Table: the G·P leaf and the table lemmas (DESIGN-C55.md §3), leg 2 (role C55-B)

The table `TabL` (XII16 Theorem L with Proposition L′'s constants) is read row by row. The only arithmetic fact
used about m₆ is `m6_dvd_cof`: m₆(2^a·3^b·K) divides K. Each row is its own lemma (`big_r…`, `small_r…`,
`gp_…`), so a failing row would be reported with its numerals.
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-! ## m₆ of a 2·3-smooth multiple -/

/-- m₆(2^a·3^b·K) divides K -/
theorem m6_dvd_cof (a b K : ℕ) : m6 (2 ^ a * 3 ^ b * K) ∣ K := by
  have h22 : (2 ^ a) / 2 ^ (2 ^ a).factorization 2 = 1 := by
    simp [Nat.Prime.factorization_self Nat.prime_two]
  have h23 : (3 ^ b) / 2 ^ (3 ^ b).factorization 2 = 3 ^ b := by
    have : (Nat.factorization 3) 2 = 0 := Nat.factorization_eq_zero_of_not_dvd (by norm_num)
    simp [this]
  have h33 : (3 ^ b) / 3 ^ (3 ^ b).factorization 3 = 1 := by
    simp [Nat.Prime.factorization_self Nat.prime_three]
  have e1 : (2 ^ a * 3 ^ b * K) / 2 ^ (2 ^ a * 3 ^ b * K).factorization 2 =
      3 ^ b * (K / 2 ^ K.factorization 2) := by
    rw [Nat.ordCompl_mul, Nat.ordCompl_mul, h22, h23, one_mul]
  unfold m6
  rw [e1, Nat.ordCompl_mul, h33, one_mul]
  exact (Nat.ordCompl_dvd _ 3).trans (Nat.ordCompl_dvd _ 2)

theorem m6_le_of {m : ℕ} (a b K : ℕ) (hK : 0 < K) (h : m = 2 ^ a * 3 ^ b * K) : m6 m ≤ K := by
  subst h; exact Nat.le_of_dvd hK (m6_dvd_cof a b K)

/-! ### m₆ of each non-G·P shape of `TabL` -/

/-- 3·2^e: m₆ = 1 -/
theorem m6_3pow2 {m : ℕ} (h : IsGPow2 3 m) : m6 m ≤ 1 := by
  obtain ⟨i, rfl⟩ := h; exact m6_le_of i 1 1 one_pos (by ring)

/-- 7·2^e: m₆ = 7 -/
theorem m6_7pow2 {m : ℕ} (h : IsGPow2 7 m) : m6 m ≤ 7 := by
  obtain ⟨i, rfl⟩ := h; exact m6_le_of i 0 7 (by norm_num) (by ring)

/-- 9·2^e: m₆ = 1 -/
theorem m6_9pow2 {m : ℕ} (h : IsGPow2 9 m) : m6 m ≤ 1 := by
  obtain ⟨i, rfl⟩ := h; exact m6_le_of i 2 1 one_pos (by ring)

/-- 2^e: m₆ = 1 -/
theorem m6_pow2 {m : ℕ} (h : IsPow2 m) : m6 m ≤ 1 := by
  obtain ⟨i, rfl⟩ := h; exact m6_le_of i 0 1 one_pos (by ring)

/-- (4; 2; 16), 2^e·H, H odd ≤ 2,177: m₆ ≤ 2,177 -/
theorem m6_2eH {m : ℕ} (h : ∃ e H, 4 ≤ e ∧ H % 2 = 1 ∧ H ≤ 2177 ∧ m = 2 ^ e * H) : m6 m ≤ 2177 := by
  obtain ⟨e, H, -, hH, hle, rfl⟩ := h
  exact (m6_le_of e 0 H (by omega) (by ring)).trans hle

/-- 3^f·W, 3 ∤ W, W ≤ B: m₆ ≤ B -/
theorem m6_pow3W {m B : ℕ} {c : ℕ → ℕ → Prop} (h : Pow3W m B c) : m6 m ≤ B := by
  obtain ⟨f, W, h3, hle, -, rfl⟩ := h
  have hW : 0 < W := Nat.pos_of_ne_zero (by rintro rfl; exact h3 (dvd_zero 3))
  exact (m6_le_of 0 f W hW (by ring)).trans hle

/-- (9; 2; 27), 2^e·3^f·H, gcd(H, 6) = 1, H ≤ 2,688: m₆ ≤ 2,688 -/
theorem m6_23H {m : ℕ}
    (h : ∃ e f H, 2 ≤ f ∧ (e, f) ≠ (0, 2) ∧ Nat.Coprime H 6 ∧ H ≤ 2688 ∧ m = 2 ^ e * 3 ^ f * H) :
    m6 m ≤ 2688 := by
  obtain ⟨e, f, H, -, -, hc, hle, rfl⟩ := h
  have hH : 0 < H := Nat.pos_of_ne_zero (by rintro rfl; simp at hc)
  exact (m6_le_of e f H hH rfl).trans hle

/-- G·P with G = 2^a·3^b ≤ 9 has m₆ = P; so 2 ≤ m₆ ≤ 10,560 is impossible at m ≥ 9·10¹² -/
theorem gp_m6 {G m : ℕ} (a b : ℕ) (hG : G = 2 ^ a * 3 ^ b) (hG9 : G ≤ 9) (hm : 9 * 10 ^ 12 ≤ m)
    (h : IsGP G m) (h2 : 2 ≤ m6 m) (h6 : m6 m ≤ 10560) : False := by
  obtain ⟨P, hP, rfl⟩ := h
  have hd : m6 (G * P) ∣ P := by rw [hG]; exact m6_dvd_cof a b P
  rcases hP.eq_one_or_self_of_dvd _ hd with h1 | h1
  · omega
  · rw [h1] at h6
    have : G * P ≤ 9 * 10560 := Nat.mul_le_mul hG9 h6
    norm_num at hm; omega

/-! ### `tab_big`, row by row -/

theorem big_r391 {m : ℕ} (h : IsGP 3 m ∨ IsGPow2 3 m) (h6 : 10560 < m6 m) : IsGP 3 m := by
  rcases h with h | h
  · exact h
  · have := m6_3pow2 h; omega

theorem big_r418 {m : ℕ} (h : IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m) (h6 : 10560 < m6 m) :
    IsGP 4 m ∨ IsGP 8 m := by
  rcases h with h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · have := m6_pow2 h; omega

theorem big_r4216 {m : ℕ} (h : IsGP 4 m ∨ IsGP 8 m ∨
      ∃ e H, 4 ≤ e ∧ H % 2 = 1 ∧ H ≤ 2177 ∧ m = 2 ^ e * H) (h6 : 10560 < m6 m) :
    IsGP 4 m ∨ IsGP 8 m := by
  rcases h with h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · have := m6_2eH h; omega

theorem big_r7149 {m : ℕ} (h : IsGPow2 7 m) (h6 : 10560 < m6 m) : False := by
  have := m6_7pow2 h; omega

theorem big_r927 {m : ℕ} (h : IsGPow2 9 m ∨ Pow3W m 2688 (fun f _ => 3 ≤ f)) (h6 : 10560 < m6 m) :
    False := by
  rcases h with h | h
  · have := m6_9pow2 h; omega
  · have := m6_pow3W h; omega

theorem big_r9154 {m : ℕ} (h : Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)))
    (h6 : 10560 < m6 m) : False := by
  have := m6_pow3W h; omega

theorem big_r9227 {m : ℕ} (h : IsGP 9 m ∨
      ∃ e f H, 2 ≤ f ∧ (e, f) ≠ (0, 2) ∧ Nat.Coprime H 6 ∧ H ≤ 2688 ∧ m = 2 ^ e * 3 ^ f * H)
    (h6 : 10560 < m6 m) : IsGP 9 m := by
  rcases h with h | h
  · exact h
  · have := m6_23H h; omega

theorem big_r9254 {m : ℕ} (h : IsGP 9 m ∨ Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)))
    (h6 : 10560 < m6 m) : IsGP 9 m := by
  rcases h with h | h
  · exact h
  · have := m6_pow3W h; omega

/-- every non-G·P cell of the table has m₆ ≤ 10,560 -/
theorem tab_big {g Q T m : ℕ} (h : TabL g Q T m) (h6 : 10560 < m6 m) :
    IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m := by
  unfold TabL at h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩
  · exact Or.inl (big_r391 h h6)
  · rcases big_r418 h h6 with h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inl h)
  · rcases big_r4216 h h6 with h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
  · exact (big_r7149 h h6).elim
  · exact (big_r927 h h6).elim
  · exact (big_r9154 h h6).elim
  · exact Or.inr (Or.inr (Or.inr (big_r9227 h h6)))
  · exact Or.inr (Or.inr (Or.inr (big_r9254 h h6)))

/-! ### `tab_small`, row by row (only the rows with g ∉ {7, 9} and class ≠ (4; 2; 16) need work) -/

theorem small_gp3 {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 3 m) (h2 : 2 ≤ m6 m) (h6 : m6 m ≤ 10560) :
    False := gp_m6 0 1 (by norm_num) (by norm_num) hm h h2 h6

theorem small_gp4 {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 4 m) (h2 : 2 ≤ m6 m) (h6 : m6 m ≤ 10560) :
    False := gp_m6 2 0 (by norm_num) (by norm_num) hm h h2 h6

theorem small_gp8 {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 8 m) (h2 : 2 ≤ m6 m) (h6 : m6 m ≤ 10560) :
    False := gp_m6 3 0 (by norm_num) (by norm_num) hm h h2 h6

theorem small_r391 {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 3 m ∨ IsGPow2 3 m) (h2 : 2 ≤ m6 m)
    (h6 : m6 m ≤ 10560) : False := by
  rcases h with h | h
  · exact small_gp3 hm h h2 h6
  · have := m6_3pow2 h; omega

theorem small_r418 {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)
    (h2 : 2 ≤ m6 m) (h6 : m6 m ≤ 10560) : False := by
  rcases h with h | h | h
  · exact small_gp4 hm h h2 h6
  · exact small_gp8 hm h h2 h6
  · have := m6_pow2 h; omega

theorem small_r4116 {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 4 m) (h2 : 2 ≤ m6 m)
    (h6 : m6 m ≤ 10560) : False := small_gp4 hm h h2 h6

/-- with 2 ≤ m₆ ≤ 10,560 and m ≥ 9·10¹², only g = 9, (4; 2; 16) and (7; 1; 49) at 7·2^i remain -/
theorem tab_small {g Q T m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : TabL g Q T m) (h2 : 2 ≤ m6 m)
    (h6 : m6 m ≤ 10560) : g = 9 ∨ (g, Q, T) = (4,2,16) ∨ ((g, Q, T) = (7,1,49) ∧ IsGPow2 7 m) := by
  unfold TabL at h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ | ⟨hc, _⟩ | ⟨hc, h⟩ | ⟨hc, _⟩ | ⟨hc, _⟩ | ⟨hc, _⟩ | ⟨hc, _⟩
  · exact (small_r391 hm h h2 h6).elim
  · exact (small_r418 hm h h2 h6).elim
  · exact (small_r4116 hm h h2 h6).elim
  · exact Or.inr (Or.inl hc)
  · exact Or.inr (Or.inr ⟨hc, h⟩)
  · left; rcases hc with hc | hc <;> simp only [Prod.mk.injEq] at hc <;> exact hc.1
  · left; simp only [Prod.mk.injEq] at hc; exact hc.1
  · left; simp only [Prod.mk.injEq] at hc; exact hc.1
  · left; simp only [Prod.mk.injEq] at hc; exact hc.1

/-! ### `gp_closed`, one shape at a time -/

/-- 3P: C12.16 with (H) from C12.15 E; P ≥ 3·10¹² -/
theorem gp_3P (W : Rows) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 3 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  norm_num at hm
  exact W.c12_16 P hP (by omega) (hypH_of_E P (W.c12_15E P hP (by omega)))

/-- 4P: C12.32; P ≥ 2.25·10¹² -/
theorem gp_4P (W : Rows) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 4 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  norm_num at hm
  exact W.c12_32 P hP (by omega)

/-- 8P: C12.34; P ≥ 1.125·10¹² -/
theorem gp_8P (W : Rows) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 8 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  norm_num at hm
  exact W.c12_34 P hP (by omega)

/-- 9P: C12.13; P ≥ 10¹² -/
theorem gp_9P (W : Rows) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : IsGP 9 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  norm_num at hm
  exact W.c12_13 P hP (by omega)

/-- Leaf 3: G·P shapes (P ≥ m/9 ≥ 10¹²) closed by the cofactor rows -/
theorem gp_closed (W : Rows) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m)
    (h : IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m) : NoTwoRun (m + 1) := by
  rcases h with h | h | h | h
  · exact gp_3P W hm h
  · exact gp_4P W hm h
  · exact gp_8P W hm h
  · exact gp_9P W hm h

end F12S.C55
