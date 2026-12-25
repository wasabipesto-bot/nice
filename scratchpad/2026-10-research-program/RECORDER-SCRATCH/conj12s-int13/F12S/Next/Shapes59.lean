import F12S.Next.Fields

/-!
# F12S.Next.Shapes59: leg B (`smooth23`, `exc57_closed`, `exc56_closed`), DESIGN-NEXT.md §1.3

Every exception shape of C12.57 and of C12.56 in 16·10⁶ < m < 9·10¹² is closed by the whole-base row that
DESIGN-NEXT.md §1.0 names for it. Each shape is its own lemma (`shape_*`), with its forced range proved from the
numerals of §1.0 (`exp_gt`, `exp_le`).
-/

namespace F12S.Next
open F12S F12S.C70 Niceness

/-! ## Exponent ranges from numeral bounds -/

/-- a lower bound on the exponent: `c·b^N ≤ B < c·b^i` ⇒ `N < i` -/
theorem exp_gt {c b i N B : ℕ} (hb : 1 ≤ b) (h : B < c * b ^ i) (hN : c * b ^ N ≤ B) : N < i := by
  by_contra hi
  have : b ^ i ≤ b ^ N := Nat.pow_le_pow_right hb (by omega)
  have : c * b ^ i ≤ c * b ^ N := Nat.mul_le_mul_left c this
  omega

/-- an upper bound on the exponent: `c·b^i < B ≤ c·b^(N+1)` ⇒ `i ≤ N` -/
theorem exp_le {c b i N B : ℕ} (hb : 1 ≤ b) (h : c * b ^ i < B) (hN : B ≤ c * b ^ (N + 1)) : i ≤ N := by
  by_contra hi
  have : b ^ (N + 1) ≤ b ^ i := Nat.pow_le_pow_right hb (by omega)
  have : c * b ^ (N + 1) ≤ c * b ^ i := Nat.mul_le_mul_left c this
  omega

/-! ## `smooth23` -/

/-- n has no prime factor other than 2 and 3 → n = 2^i·3^j -/
theorem smooth23 {n : ℕ} (hn : 0 < n) (h : ∀ p, p.Prime → p ∣ n → p = 2 ∨ p = 3) :
    ∃ i j, n = 2 ^ i * 3 ^ j := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.lt_or_ge n 2 with hn2 | hn2
    · exact ⟨0, 0, by omega⟩
    have hp : n.minFac.Prime := Nat.minFac_prime (by omega)
    have hp2 := hp.two_le
    obtain ⟨k, hk⟩ := Nat.minFac_dvd n
    have hk0 : 0 < k := by
      rcases Nat.eq_zero_or_pos k with rfl | h0
      · omega
      · exact h0
    have hlt : k < n := by
      rw [hk]; nlinarith
    have hsub : ∀ p, p.Prime → p ∣ k → p = 2 ∨ p = 3 := fun p pp pk =>
      h p pp (hk ▸ Dvd.dvd.mul_left pk _)
    obtain ⟨i, j, hij⟩ := ih k hlt hk0 hsub
    rcases h _ hp (Nat.minFac_dvd n) with h2 | h3
    · rw [h2] at hk
      exact ⟨i + 1, j, by rw [hk, hij]; ring⟩
    · rw [h3] at hk
      exact ⟨i, j + 1, by rw [hk, hij]; ring⟩

/-! ## The shapes of C12.57 (each its own lemma) -/

/-- 3P: C12.16 with (H) from C12.15 E; forced P ≥ 5,333,334 ≥ 3.7·10⁶ -/
theorem shape_3P (W : Rows) {m : ℕ} (hm : 16000000 < m) (h : IsGP 3 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  exact W.c12_16 P hP (by omega) (hypH_of_E P (W.c12_15E P hP (by omega)))

/-- 4P: C12.32; forced P > 4·10⁶ -/
theorem shape_4P (W : Rows) {m : ℕ} (hm : 16000000 < m) (h : IsGP 4 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  exact W.c12_32 P hP (by omega)

/-- 8P: C12.34; forced P > 2·10⁶ -/
theorem shape_8P (W : Rows) {m : ℕ} (hm : 16000000 < m) (h : IsGP 8 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  exact W.c12_34 P hP (by omega)

/-- 2^i: C12.37; forced i ≥ 24 since 2²³ = 8,388,608 -/
theorem shape_pow2 (W : Rows) {m : ℕ} (hm : 16000000 < m) (h : IsPow2 m) : NoTwoRun (m + 1) := by
  obtain ⟨i, rfl⟩ := h
  exact W.c12_37 i (pow_range hm)

/-- 3·2^i: C12.41; forced i ≥ 23 since 3·2²² = 12,582,912 -/
theorem shape_3pow2 (I : In59) {m : ℕ} (hm : 16000000 < m) (h : IsGPow2 3 m) : NoTwoRun (m + 1) := by
  obtain ⟨i, rfl⟩ := h
  have : 22 < i := exp_gt (c := 3) (b := 2) (by norm_num) hm (by norm_num)
  exact I.c12_41 i (by omega)

/-- 7·2^i: C12.58; forced 22 ≤ i ≤ 40 (7·2²¹ = 14,680,064; 7·2⁴¹ > 9·10¹²) inside 22 ≤ i ≤ 43 -/
theorem shape_7pow2 (I : In59) {m : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12) (h : IsGPow2 7 m) :
    NoTwoRun (m + 1) := by
  obtain ⟨i, rfl⟩ := h
  have h1 : 21 < i := exp_gt (c := 7) (b := 2) (by norm_num) hm (by norm_num)
  have h2 : i ≤ 40 := exp_le (c := 7) (b := 2) (by norm_num) hm' (by norm_num)
  exact I.c12_58 i (by omega) (by omega)

/-- C12.57's exception shapes are closed by the whole-base rows in 16·10⁶ < m < 9·10¹² -/
theorem exc57_closed (W : Rows) (I : In59) {g Q T m : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12)
    (hA : Adm m) (h : Exc57 g Q T m) : NoTwoRun (m + 1) := by
  clear hA
  rcases h with ⟨_, h | h⟩ | ⟨_, h | h | h | h⟩ | ⟨_, h⟩ | ⟨_, h⟩
  · exact shape_3P W hm h
  · exact shape_3pow2 I hm h
  · exact shape_4P W hm h
  · exact shape_8P W hm h
  · exact shape_pow2 W hm h
  · exact shape_3pow2 I hm h
  · exact shape_4P W hm h
  · exact shape_7pow2 I hm hm' h

/-! ## The shapes excluded from C12.56 (each its own lemma) -/

/-- 9P: C12.13; forced P ≥ 1,777,778 -/
theorem shape_9P (W : Rows) {m : ℕ} (hm : 16000000 < m) (h : IsGP 9 m) : NoTwoRun (m + 1) := by
  obtain ⟨P, hP, rfl⟩ := h
  exact W.c12_13 P hP (by omega)

/-- 3^e: C12.35; forced e ≥ 16 since 3¹⁵ = 14,348,907 -/
theorem shape_pow3 (I : In59) {e : ℕ} (hm : 16000000 < 3 ^ e) : NoTwoRun (3 ^ e + 1) := by
  have : 15 < e := exp_gt (c := 1) (b := 3) (by norm_num) (by simpa using hm) (by norm_num)
  exact I.c12_35 e (by omega)

/-- 2·3^k is ≡ 2 (mod 4), so not `Adm` (Proposition V's case, removed by `Adm`) -/
theorem shape_2pow3 {k : ℕ} (hA : Adm (2 * 3 ^ k)) : False := by
  obtain ⟨t, ht⟩ : Odd (3 ^ k) := Odd.pow (by decide)
  exact hA.2 (by omega)

/-- 4·3^k: C12.38; forced k ≥ 14 since 4·3¹³ = 6,377,292 -/
theorem shape_4pow3 (I : In59) {k : ℕ} (hm : 16000000 < 4 * 3 ^ k) : NoTwoRun (4 * 3 ^ k + 1) := by
  have : 13 < k := exp_gt (c := 4) (b := 3) (by norm_num) hm (by norm_num)
  exact I.c12_38 k (by omega)

/-- 9·2^i: C12.40; forced 21 ≤ i ≤ 39 (9·2²⁰ = 9,437,184; 9·2⁴⁰ > 9·10¹²) inside 21 ≤ i ≤ 57 -/
theorem shape_9pow2 (I : In59) {i : ℕ} (hm : 16000000 < 9 * 2 ^ i) (hm' : 9 * 2 ^ i < 9 * 10 ^ 12) :
    NoTwoRun (9 * 2 ^ i + 1) := by
  have h1 : 20 < i := exp_gt (c := 9) (b := 2) (by norm_num) hm (by norm_num)
  have h2 : i ≤ 39 := exp_le (c := 9) (b := 2) (by norm_num) hm' (by norm_num)
  exact I.c12_40 i (by omega) (by omega)

/-- 2^i·3^k with i, k ≥ 3: C12.46 (16·10⁶ < m < 10¹⁶) -/
theorem shape_smooth (I : In59) {i k : ℕ} (hi : 3 ≤ i) (hk : 3 ≤ k) (hm : 16000000 < 2 ^ i * 3 ^ k)
    (hm' : 2 ^ i * 3 ^ k < 9 * 10 ^ 12) : NoTwoRun (2 ^ i * 3 ^ k + 1) :=
  I.c12_46 i k hi hk hm (by omega)

/-- C12.56's excluded shapes (9 ∣ m, m/9 prime or 2^i·3^j) are closed by the whole-base rows -/
theorem exc56_closed (W : Rows) (I : In59) {m : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12)
    (hA : Adm m) (h9 : 9 ∣ m) (h : ¬ Cond56 m) : NoTwoRun (m + 1) := by
  obtain ⟨r, rfl⟩ := h9
  have hr : (9 * r) / 9 = r := by omega
  simp only [Cond56, hr, not_and, not_exists] at h
  by_cases hP : r.Prime
  · exact shape_9P W hm ⟨r, hP, rfl⟩
  have hs : ∀ p, p.Prime → p ∣ r → p = 2 ∨ p = 3 := by
    intro p pp pr
    by_contra hne
    exact h (Dvd.intro r rfl) hP p pp pr (by omega) (by omega)
  obtain ⟨i, j, rfl⟩ := smooth23 (by omega) hs
  -- m = 2^i·3^k with k = j + 2
  have hk : 9 * (2 ^ i * 3 ^ j) = 2 ^ i * 3 ^ (j + 2) := by ring
  rw [hk] at hm hm' hA ⊢
  rcases Nat.lt_or_ge i 3 with hi | hi
  · interval_cases i
    · -- i = 0: 3^e
      simp only [pow_zero, one_mul] at hm ⊢
      exact shape_pow3 I hm
    · -- i = 1: 2·3^k, not `Adm`
      exact (shape_2pow3 (by simpa using hA)).elim
    · -- i = 2: 4·3^k
      have e : (2 : ℕ) ^ 2 = 4 := by norm_num
      rw [e] at hm ⊢
      exact shape_4pow3 I hm
  · rcases Nat.eq_zero_or_pos j with rfl | hj
    · -- k = 2: 9·2^i
      have e : 2 ^ i * 3 ^ (0 + 2) = 9 * 2 ^ i := by ring
      rw [e] at hm hm' ⊢
      exact shape_9pow2 I hm hm'
    · -- i, k ≥ 3
      exact shape_smooth I hi (by omega) hm hm'

end F12S.Next
