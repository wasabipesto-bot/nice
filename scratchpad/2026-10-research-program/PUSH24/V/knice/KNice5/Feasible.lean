import KNice5.Classes
import NicenessConjectures.Statements

/-!
# KNice5.Feasible: Theorem F (BLUEPRINT-V §1.1, §5.2, departure V-D2)

Independent of `ladder`.
-/

set_option linter.unusedVariables false

open Finset

namespace KNice5

/-! ### Leg F (runner VS): lists of digits -/

/-- a sum over a list of letters `< b`, regrouped by letter -/
theorem sum_map_count {b : ℕ} (f : ℕ → ℕ) {l : List ℕ} (h : ∀ x ∈ l, x < b) :
    (l.map f).sum = ∑ d ∈ range b, l.count d * f d := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha : a < b := h a (by simp)
    rw [List.map_cons, List.sum_cons, ih (fun x hx => h x (by simp [hx]))]
    simp only [List.count_cons, add_mul, Finset.sum_add_distrib]
    rw [add_comm]
    congr 1
    simp [Finset.sum_ite_eq', ha]

theorem word_lt_base {b n : ℕ} (hb : 2 ≤ b) : ∀ x ∈ Niceness.word b 2 3 n, x < b := by
  intro x hx
  simp only [Niceness.word, List.mem_append] at hx
  rcases hx with hx | hx <;> exact Nat.digits_lt_base (by omega) hx

/-- the residue `r` of V-D2 with `r² + r³ ≡ k·(b(b−1)/2) (mod b − 1)` -/
theorem residue_exists {b k : ℕ} (hb : 4 ≤ b) (hpar : ¬ (b % 4 = 3 ∧ k % 2 = 1)) :
    ∃ r, r ^ 2 + r ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] := by
  rcases Nat.even_or_odd b with ⟨u, hu⟩ | ⟨u, hu⟩
  · -- `b` even: `b(b−1)/2 = (b/2)(b−1)`
    refine ⟨0, ?_⟩
    have e : b * (b - 1) / 2 = u * (b - 1) := by
      rw [hu, show (u + u) * (u + u - 1) = 2 * (u * (u + u - 1)) by rw [two_mul]; ring]
      exact Nat.mul_div_cancel_left _ (by norm_num)
    rw [e]
    exact (Nat.modEq_zero_iff_dvd.2 ⟨k * u, by ring⟩).symm
  · rcases Nat.even_or_odd k with ⟨v, hv⟩ | ⟨v, hv⟩
    · -- `b` odd, `k` even
      refine ⟨0, ?_⟩
      have e : k * (b * (b - 1) / 2) = v * b * (b - 1) := by
        have hb1 : b - 1 = 2 * u := by omega
        rw [hb1, show b * (2 * u) = 2 * (b * u) by ring, Nat.mul_div_cancel_left _ (by norm_num),
          hv]
        ring
      rw [e]
      exact (Nat.modEq_zero_iff_dvd.2 ⟨v * b, by ring⟩).symm
    · -- `b ≡ 1 (mod 4)`, `k` odd: `r = (b − 1)/2 − 1`
      have hu1 : u % 2 = 0 := by omega
      obtain ⟨c, rfl⟩ : ∃ c, u = 2 * c + 2 := ⟨u / 2 - 1, by omega⟩
      subst hu hv
      refine ⟨2 * c + 1, ?_⟩
      have e1 : 2 * (2 * c + 2) + 1 - 1 = 4 * c + 4 := by omega
      have e2 : (2 * (2 * c + 2) + 1) * (4 * c + 4) / 2 = (4 * c + 5) * (2 * c + 2) := by
        rw [show (2 * (2 * c + 2) + 1) * (4 * c + 4) = 2 * ((4 * c + 5) * (2 * c + 2)) by ring]
        exact Nat.mul_div_cancel_left _ (by norm_num)
      rw [e1, e2]
      have l : (2 * c + 1) ^ 2 + (2 * c + 1) ^ 3 = (2 * c + 2) + (4 * c + 4) * (c * (2 * c + 2)) := by
        ring
      have r : (2 * v + 1) * ((4 * c + 5) * (2 * c + 2)) =
          (2 * c + 2) + (4 * c + 4) * (4 * v * c + 5 * v + 2 * c + 2) := by ring
      rw [l, r]
      unfold Nat.ModEq
      rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left]

/-- Theorem F (a), the length half: a `k`-nice word has `kb` letters -/
theorem knice_len {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b := by
  have e := sum_map_count (fun _ => 1) (word_lt_base (n := n) hb)
  simp only [List.map_const', List.sum_replicate, smul_eq_mul, mul_one] at e
  rw [Finset.sum_congr rfl (fun d hd => h d (Finset.mem_range.1 hd))] at e
  simp only [Finset.sum_const, Finset.card_range, smul_eq_mul] at e
  simp only [Niceness.word, List.length_append] at e
  unfold Niceness.len
  rw [e, mul_comm]

/-- Theorem F (a), the residue half -/
theorem knice_residue {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] := by
  rcases Nat.lt_or_ge b 3 with hb3 | hb3
  · obtain rfl : b = 2 := by omega
    exact Nat.modEq_one
  have hmod : b % (b - 1) = 1 := by
    rw [Nat.mod_eq_sub_mod (by omega), show b - (b - 1) = 1 by omega, Nat.mod_eq_of_lt (by omega)]
  have h2 := Nat.modEq_digits_sum (b - 1) b hmod (n ^ 2)
  have h3 := Nat.modEq_digits_sum (b - 1) b hmod (n ^ 3)
  have key : (Nat.digits b (n ^ 2)).sum + (Nat.digits b (n ^ 3)).sum = k * (b * (b - 1) / 2) := by
    have e := sum_map_count id (word_lt_base (n := n) hb)
    simp only [List.map_id] at e
    rw [Finset.sum_congr rfl (fun d hd => by rw [h d (Finset.mem_range.1 hd)])] at e
    simp only [Niceness.word, List.sum_append, id] at e
    rw [e, ← Finset.mul_sum, Finset.sum_range_id]
  exact (h2.add h3).trans (by rw [key])

/-- **Theorem F (a)**: a `k`-nice root witnesses feasibility -/
theorem knice_feasible {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.KFeasible b k :=
  ⟨n, knice_len hb h, knice_residue hb h⟩

/-- the parity obstruction: `b ≡ 3 (mod 4)` and `k` odd exclude every root -/
theorem not_feasible_parity {b k : ℕ} (hb : 2 ≤ b) (h4 : b % 4 = 3) (hk : k % 2 = 1) (n : ℕ) :
    ¬ n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] := by
  intro h
  have h2 : 2 ∣ b - 1 := by omega
  have h' := Nat.ModEq.of_dvd h2 h
  have hev : (n ^ 2 + n ^ 3) % 2 = 0 := by
    have e : n ^ 2 + n ^ 3 = n ^ 2 * (n + 1) := by ring
    rw [e, Nat.mul_mod, Nat.pow_mod]
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · simp [h0]
    · simp [h1, Nat.add_mod]
  have hodd : (k * (b * (b - 1) / 2)) % 2 = 1 := by
    obtain ⟨u, rfl⟩ : ∃ u, b = 4 * u + 3 := ⟨b / 4, by omega⟩
    have e : (4 * u + 3) * (4 * u + 3 - 1) / 2 = (4 * u + 3) * (2 * u + 1) := by
      rw [show 4 * u + 3 - 1 = 2 * (2 * u + 1) by omega,
        show (4 * u + 3) * (2 * (2 * u + 1)) = 2 * ((4 * u + 3) * (2 * u + 1)) by ring]
      exact Nat.mul_div_cancel_left _ (by norm_num)
    have o1 : (4 * u + 3) % 2 = 1 := by omega
    have o2 : (2 * u + 1) % 2 = 1 := by omega
    rw [e, Nat.mul_mod, Nat.mul_mod (4 * u + 3), o1, o2, hk]
  unfold Nat.ModEq at h'
  omega

/-- **Theorem F (c)**: the closed form of `KFeasible`, for every `b ≥ 64` and every `k` -/
theorem feasible_iff {b k : ℕ} (hb : 64 ≤ b) :
    Niceness.KFeasible b k ↔ k * b % 5 ≠ 1 ∧ ¬ (b % 4 = 3 ∧ k % 2 = 1) := by
  constructor
  · rintro ⟨n, hlen, hmod⟩
    refine ⟨?_, fun ⟨h4, hk⟩ => not_feasible_parity (by omega) h4 hk n hmod⟩
    have := len_sum_mod5 (n := n) (by omega : 2 ≤ b)
    rwa [hlen] at this
  · rintro ⟨h5, hpar⟩
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact ⟨0, by simp [Niceness.len], by simp [Nat.ModEq]⟩
    · obtain ⟨r, hr⟩ := residue_exists (by omega) hpar
      obtain ⟨N₁, M, w₂, w₃, C⟩ := class_exists hb h5 (by nlinarith)
      -- a root of the class in the residue class of `r` modulo `b − 1`
      have hb1 : 0 < b - 1 := by omega
      set t := (r + (b - 1) * N₁ - N₁) % (b - 1) with ht
      have htM : t < M := lt_of_lt_of_le (Nat.mod_lt _ hb1) (by have := C.hbM; omega)
      have hcong : N₁ + t ≡ r [MOD b - 1] := by
        unfold Nat.ModEq
        rw [ht, Nat.add_mod_mod]
        have h1 : N₁ ≤ (b - 1) * N₁ := Nat.le_mul_of_pos_left N₁ hb1
        rw [show N₁ + (r + (b - 1) * N₁ - N₁) = r + (b - 1) * N₁ by omega,
          Nat.add_mul_mod_self_left]
      refine ⟨N₁ + t, (C.mem _).2 ⟨by omega, by omega⟩, ?_⟩
      exact ((hcong.pow 2).add (hcong.pow 3)).trans hr

/-! ### Leg F (runner VS): the extension to `b ≥ 6` (not in the blueprint; `feasible_iff` unchanged) -/

/-- a feasibility witness from the two lengths and the residue, checked numerically -/
theorem feasible_of_witness {b k n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : 1 ≤ w₂) (h3 : 1 ≤ w₃)
    (a2 : b ^ (w₂ - 1) ≤ n ^ 2) (b2 : n ^ 2 < b ^ w₂) (a3 : b ^ (w₃ - 1) ≤ n ^ 3)
    (b3 : n ^ 3 < b ^ w₃) (hw : w₂ + w₃ = k * b)
    (hr : (n ^ 2 + n ^ 3) % (b - 1) = (k * (b * (b - 1) / 2)) % (b - 1)) :
    Niceness.KFeasible b k :=
  ⟨n, by rw [(len_eq_iff hb h2).2 ⟨a2, b2⟩, (len_eq_iff hb h3).2 ⟨a3, b3⟩, hw], hr⟩

/-- **Theorem F (c) for every `b ≥ 6`** (CHECK: false at five pairs with `b ≤ 5`). Beyond
`feasible_iff` it needs only the gaps for `B ≥ b²` (`class_exists6`) and three witnesses
(`k = 1`, `b = 8, 9, 10`: `n = 20, 27, 69`). -/
theorem feasible_iff_six {b k : ℕ} (hb : 6 ≤ b) :
    Niceness.KFeasible b k ↔ k * b % 5 ≠ 1 ∧ ¬ (b % 4 = 3 ∧ k % 2 = 1) := by
  constructor
  · rintro ⟨n, hlen, hmod⟩
    refine ⟨?_, fun ⟨h4, hk⟩ => not_feasible_parity (by omega) h4 hk n hmod⟩
    have := len_sum_mod5 (n := n) (by omega : 2 ≤ b)
    rwa [hlen] at this
  · rintro ⟨h5, hpar⟩
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact ⟨0, by simp [Niceness.len], by simp [Nat.ModEq]⟩
    rcases Nat.lt_or_ge (k * b) 12 with hs | hs
    · have h6 : 6 * k ≤ k * b := by nlinarith
      obtain rfl : k = 1 := by omega
      have hb12 : b < 12 := by omega
      interval_cases b
      · simp at h5
      · simp at hpar
      · exact feasible_of_witness (n := 20) (w₂ := 3) (w₃ := 5) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          (by norm_num)
      · exact feasible_of_witness (n := 27) (w₂ := 4) (w₃ := 5) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          (by norm_num)
      · exact feasible_of_witness (n := 69) (w₂ := 4) (w₃ := 6) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          (by norm_num)
      · simp at h5
    · obtain ⟨r, hr⟩ := residue_exists (by omega) hpar
      obtain ⟨N₁, M, w₂, w₃, C⟩ := class_exists6 hb h5 hs
      have hb1 : 0 < b - 1 := by omega
      set t := (r + (b - 1) * N₁ - N₁) % (b - 1) with ht
      have htM : t < M := lt_of_lt_of_le (Nat.mod_lt _ hb1) (by have := C.hbM; omega)
      have hcong : N₁ + t ≡ r [MOD b - 1] := by
        unfold Nat.ModEq
        rw [ht, Nat.add_mod_mod]
        have h1 : N₁ ≤ (b - 1) * N₁ := Nat.le_mul_of_pos_left N₁ hb1
        rw [show N₁ + (r + (b - 1) * N₁ - N₁) = r + (b - 1) * N₁ by omega,
          Nat.add_mul_mod_self_left]
      refine ⟨N₁ + t, (C.mem _).2 ⟨by omega, by omega⟩, ?_⟩
      exact ((hcong.pow 2).add (hcong.pow 3)).trans hr

end KNice5
