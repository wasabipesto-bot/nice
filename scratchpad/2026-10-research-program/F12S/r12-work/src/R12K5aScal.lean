import R12Defs

/-!
# Round 12, builder 3, first action (design Amendment 1, A.2): `k5a_scalars`

The five scalar inequalities (a) to (e) of the count's set-up K5a (ND §4.1), for every `i ≥ 58`, every
`d ∈ {1, 8, 9}` and every pair `(q, t) ∈ NonCube d`, in exact rationals, with `m = 9·2^i`, `g = 1, 4, 9` for
`d = 1, 8, 9`, `l = lstr d`, `λ = lamc d`, `P = 2^(kcnt d i)`, `N₀ = m/g`, `H₀ = H0c P`, `S = Scn P`, `R = Rcn P`,
`E = E39 m`:

- (a) `max(0, (s₀ − (8/100)·d·t/q)/2) + d·t/m < 69/100`, `s₀ = g·gcd(q, d/g)/q` (`|δ(0)| < .69`);
- (b) `d·t·λ·H₀/m ≤ 71/10000` (the drift over `|j| < H₀`);
- (c) `N₀·(29/100) − 8 > 4·l·R` (the arc (7) is longer than `4lR`);
- (d) `E − 7 − 2·q·λ·H₀ ≥ (8/100)·m` (room for `k₀`);
- (e) `l·(2S + 2) ≤ E − 3` (the square addresses fit in the window).

The frozen sketch has no Lean statement for this lemma; the statement below is the Lean form of A.2's five parts,
written by the builder.
-/

namespace F12S.R12

open F12S.R10

/-- `E39 m ≥ .0888 m` in integers -/
theorem k5a_E_ge (m : ℕ) : 111 * m ≤ E39 m * 1250 := by
  show 111 * m ≤ (111 * m + 1250 - 1) / 1250 * 1250
  omega

/-- the five inequalities of A.2 for one row `d` (the body of `k5a_scalars`) -/
def k5a_goal (i d q t : ℕ) : Prop :=
    let m : ℕ := 9 * 2 ^ i
    let g : ℕ := if d = 1 then 1 else if d = 8 then 4 else 9
    let l : ℕ := lstr d
    let lam : ℕ := lamc d
    let P : ℕ := 2 ^ kcnt d i
    let N₀ : ℕ := m / g
    let H₀ : ℕ := H0c P
    let S : ℕ := Scn P
    let R : ℕ := Rcn P
    let E : ℕ := E39 m
    max 0 ((((g * Nat.gcd q (d / g) : ℕ) : ℚ) / q - 8 / 100 * d * t / q) / 2) + (d * t : ℚ) / m < 69 / 100 ∧
    (d * t * lam * H₀ : ℚ) / m ≤ 71 / 10000 ∧
    (N₀ : ℚ) * (29 / 100) - 8 > 4 * l * R ∧
    (E : ℚ) - 7 - 2 * q * lam * H₀ ≥ 8 / 100 * m ∧
    ((l * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3

set_option maxHeartbeats 1000000 in
theorem k5a_d1 (i q t : ℕ) (hi : 58 ≤ i) (hqt : (q, t) ∈ NonCube 1) : k5a_goal i 1 q t := by
  -- d = 1: g = 1, l = 9, λ = 9, P = 2^i, m = 9P, N₀ = 9P
  unfold k5a_goal
  intro m g l lam P N₀ H₀ S R E
  -- the facts common to the three rows
  have hH : H₀ * 10000 ≤ P := Nat.div_mul_le_self P 10000
  have hS : S * 100 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 100
  have hR : R * 100 ≤ 6 * P := Nat.div_mul_le_self (6 * P) 100
  have hE : 111 * m ≤ E * 1250 := k5a_E_ge m
  have hP : 2 ^ 55 ≤ P := Nat.pow_le_pow_right (by norm_num) (by unfold kcnt; split <;> omega)
  have hmP : m = 9 * P := by
    show 9 * 2 ^ i = 9 * 2 ^ kcnt _ i
    unfold kcnt; split <;> first | rfl | omega
  have hg : g = 1 := by simp [g]
  have hN : N₀ = 9 * P := by rw [show N₀ = m / g from rfl, hg, hmP, Nat.div_one]
  have hl : l = 9 := rfl
  have hlam : lam = 9 := rfl
  have hL : NonCube 1 = [(1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29),
      (1, 31), (1, 35), (1, 37), (1, 41), (1, 43), (1, 47), (1, 49), (1, 53), (1, 55), (1, 59), (1, 61),
      (1, 65), (1, 67), (1, 71), (4, 20), (4, 28), (4, 44)] := by decide
  clear_value m g l lam P N₀ H₀ S R E
  subst hmP hN hg hl hlam
  have hHq : (H₀ : ℚ) * 10000 ≤ P := by exact_mod_cast hH
  have hSq : (S : ℚ) * 100 ≤ 4 * P := by exact_mod_cast hS
  have hRq : (R : ℚ) * 100 ≤ 6 * P := by exact_mod_cast hR
  have hEq : 111 * (9 * (P : ℚ)) ≤ E * 1250 := by exact_mod_cast hE
  have hPq : (36028797018963968 : ℚ) ≤ P := by norm_num at hP; exact_mod_cast hP
  have hH0 : (0 : ℚ) ≤ H₀ := by positivity
  have hm0 : (0 : ℚ) < ((9 * P : ℕ) : ℚ) := by push_cast; linarith
  have hm17 : (100000000000000000 : ℚ) ≤ ((9 * P : ℕ) : ℚ) := by push_cast; linarith
  have hc : ((9 * P : ℕ) : ℚ) * (29 / 100) - 8 > 4 * ((9 : ℕ) : ℚ) * R := by push_cast; linarith
  have he : (((9 : ℕ) * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by push_cast; linarith
  generalize hx : ((1 : ℕ) : ℚ) * (t : ℚ) / ((9 * P : ℕ) : ℚ) = x
  have hx1 : x * 100000000000000000 ≤ ((1 : ℕ) : ℚ) * t := by
    rw [← hx, div_mul_eq_mul_div, div_le_iff₀ hm0]
    exact mul_le_mul_of_nonneg_left hm17 (by positivity)
  rw [div_le_iff₀ hm0, ← lt_sub_iff_add_lt, max_lt_iff]
  rw [hL] at hqt
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hqt
  rcases hqt with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  all_goals
    refine ⟨⟨?_, ?_⟩, ?_, hc, ?_, he⟩
  all_goals (norm_num at hx1 ⊢; try linarith)

set_option maxHeartbeats 1000000 in
theorem k5a_d8 (i q t : ℕ) (hi : 58 ≤ i) (hqt : (q, t) ∈ NonCube 8) : k5a_goal i 8 q t := by
  -- d = 8: g = 4, l = 18, λ = 9, P = 2^(i-3), m = 72P, N₀ = 18P
  unfold k5a_goal
  intro m g l lam P N₀ H₀ S R E
  -- the facts common to the three rows
  have hH : H₀ * 10000 ≤ P := Nat.div_mul_le_self P 10000
  have hS : S * 100 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 100
  have hR : R * 100 ≤ 6 * P := Nat.div_mul_le_self (6 * P) 100
  have hE : 111 * m ≤ E * 1250 := k5a_E_ge m
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 3 := ⟨i - 3, by omega⟩
  have hP : 2 ^ 55 ≤ P := Nat.pow_le_pow_right (by norm_num) (by unfold kcnt; split <;> omega)
  have hmP : m = 72 * P := by
    show 9 * 2 ^ (j + 3) = 72 * 2 ^ kcnt 8 (j + 3)
    unfold kcnt; split
    · rw [Nat.add_sub_cancel, pow_add]; ring
    · omega
  have hg : g = 4 := by simp [g]
  have hN : N₀ = 18 * P := by rw [show N₀ = m / g from rfl, hg, hmP]; omega
  have hl : l = 18 := rfl
  have hlam : lam = 9 := rfl
  have hL : NonCube 8 = [(4, 20), (4, 28), (4, 44), (4, 52), (4, 68), (8, 40), (8, 56), (20, 4), (20, 28),
      (20, 44), (20, 52), (28, 4), (28, 20), (28, 44), (28, 52)] := by decide
  clear_value m g l lam P N₀ H₀ S R E
  subst hmP hN hg hl hlam
  have hHq : (H₀ : ℚ) * 10000 ≤ P := by exact_mod_cast hH
  have hSq : (S : ℚ) * 100 ≤ 4 * P := by exact_mod_cast hS
  have hRq : (R : ℚ) * 100 ≤ 6 * P := by exact_mod_cast hR
  have hEq : 111 * (72 * (P : ℚ)) ≤ E * 1250 := by exact_mod_cast hE
  have hPq : (36028797018963968 : ℚ) ≤ P := by norm_num at hP; exact_mod_cast hP
  have hH0 : (0 : ℚ) ≤ H₀ := by positivity
  have hm0 : (0 : ℚ) < ((72 * P : ℕ) : ℚ) := by push_cast; linarith
  have hm17 : (100000000000000000 : ℚ) ≤ ((72 * P : ℕ) : ℚ) := by push_cast; linarith
  have hc : ((18 * P : ℕ) : ℚ) * (29 / 100) - 8 > 4 * ((18 : ℕ) : ℚ) * R := by push_cast; linarith
  have he : (((18 : ℕ) * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by push_cast; linarith
  generalize hx : ((8 : ℕ) : ℚ) * (t : ℚ) / ((72 * P : ℕ) : ℚ) = x
  have hx1 : x * 100000000000000000 ≤ ((8 : ℕ) : ℚ) * t := by
    rw [← hx, div_mul_eq_mul_div, div_le_iff₀ hm0]
    exact mul_le_mul_of_nonneg_left hm17 (by positivity)
  rw [div_le_iff₀ hm0, ← lt_sub_iff_add_lt, max_lt_iff]
  rw [hL] at hqt
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hqt
  rcases hqt with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  all_goals
    refine ⟨⟨?_, ?_⟩, ?_, hc, ?_, he⟩
  all_goals (norm_num at hx1 ⊢; try linarith)

set_option maxHeartbeats 1000000 in
theorem k5a_d9 (i q t : ℕ) (hi : 58 ≤ i) (hqt : (q, t) ∈ NonCube 9) : k5a_goal i 9 q t := by
  -- d = 9: g = 9, l = 1, λ = 1, P = 2^i, m = 9P, N₀ = P
  unfold k5a_goal
  intro m g l lam P N₀ H₀ S R E
  -- the facts common to the three rows
  have hH : H₀ * 10000 ≤ P := Nat.div_mul_le_self P 10000
  have hS : S * 100 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 100
  have hR : R * 100 ≤ 6 * P := Nat.div_mul_le_self (6 * P) 100
  have hE : 111 * m ≤ E * 1250 := k5a_E_ge m
  have hP : 2 ^ 55 ≤ P := Nat.pow_le_pow_right (by norm_num) (by unfold kcnt; split <;> omega)
  have hmP : m = 9 * P := by
    show 9 * 2 ^ i = 9 * 2 ^ kcnt _ i
    unfold kcnt; split <;> first | rfl | omega
  have hg : g = 9 := by simp [g]
  have hN : N₀ = P := by rw [show N₀ = m / g from rfl, hg, hmP]; omega
  have hl : l = 1 := rfl
  have hlam : lam = 1 := rfl
  have hL : NonCube 9 = [(5, 3), (5, 9)] := by decide
  clear_value m g l lam P N₀ H₀ S R E
  subst hmP hg hl hlam
  have hHq : (H₀ : ℚ) * 10000 ≤ P := by exact_mod_cast hH
  have hSq : (S : ℚ) * 100 ≤ 4 * P := by exact_mod_cast hS
  have hRq : (R : ℚ) * 100 ≤ 6 * P := by exact_mod_cast hR
  have hEq : 111 * (9 * (P : ℚ)) ≤ E * 1250 := by exact_mod_cast hE
  have hPq : (36028797018963968 : ℚ) ≤ P := by norm_num at hP; exact_mod_cast hP
  have hH0 : (0 : ℚ) ≤ H₀ := by positivity
  have hm0 : (0 : ℚ) < ((9 * P : ℕ) : ℚ) := by push_cast; linarith
  have hm17 : (100000000000000000 : ℚ) ≤ ((9 * P : ℕ) : ℚ) := by push_cast; linarith
  have hc : ((N₀ : ℕ) : ℚ) * (29 / 100) - 8 > 4 * ((1 : ℕ) : ℚ) * R := by rw [hN]; push_cast; linarith
  have he : (((1 : ℕ) * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by push_cast; linarith
  generalize hx : ((9 : ℕ) : ℚ) * (t : ℚ) / ((9 * P : ℕ) : ℚ) = x
  have hx1 : x * 100000000000000000 ≤ ((9 : ℕ) : ℚ) * t := by
    rw [← hx, div_mul_eq_mul_div, div_le_iff₀ hm0]
    exact mul_le_mul_of_nonneg_left hm17 (by positivity)
  rw [div_le_iff₀ hm0, ← lt_sub_iff_add_lt, max_lt_iff]
  rw [hL] at hqt
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hqt
  rcases hqt with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  all_goals
    refine ⟨⟨?_, ?_⟩, ?_, hc, ?_, he⟩
  all_goals (norm_num at hx1 ⊢; try linarith)

/-- design Amendment 1, A.2, builder C's first action: (a) to (e) for every `i ≥ 58`, every `d ∈ {1, 8, 9}`
and every pair of `NonCube d` -/
theorem k5a_scalars (i d q t : ℕ) (hi : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hqt : (q, t) ∈ NonCube d) :
    let m : ℕ := 9 * 2 ^ i
    let g : ℕ := if d = 1 then 1 else if d = 8 then 4 else 9
    let l : ℕ := lstr d
    let lam : ℕ := lamc d
    let P : ℕ := 2 ^ kcnt d i
    let N₀ : ℕ := m / g
    let H₀ : ℕ := H0c P
    let S : ℕ := Scn P
    let R : ℕ := Rcn P
    let E : ℕ := E39 m
    max 0 ((((g * Nat.gcd q (d / g) : ℕ) : ℚ) / q - 8 / 100 * d * t / q) / 2) + (d * t : ℚ) / m < 69 / 100 ∧
    (d * t * lam * H₀ : ℚ) / m ≤ 71 / 10000 ∧
    (N₀ : ℚ) * (29 / 100) - 8 > 4 * l * R ∧
    (E : ℚ) - 7 - 2 * q * lam * H₀ ≥ 8 / 100 * m ∧
    ((l * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by
  rcases hd with rfl | rfl | rfl
  · exact k5a_d1 i q t hi hqt
  · exact k5a_d8 i q t hi hqt
  · exact k5a_d9 i q t hi hqt

end F12S.R12

#print axioms F12S.R12.k5a_scalars
