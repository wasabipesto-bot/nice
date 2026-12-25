import R15Defs

/-!
# Round 15, builder 2, first action (design 6.4): `k5a41_scalars`

Helper module of leg K5a (`R15K5aSetup`); the model is round 12's `R12K5aScal`. The six scalar inequalities of
the count's set-up (TD §6.1) for every `i ≥ 58`, every `d ∈ {1, 8, 3}` and every pair `(q, t) ∈ NonCube41 d`, in
exact rationals, with `m = 3·2^i`, `g = 1, 4, 3` for `d = 1, 8, 3`, `l = lstr41 d`, `λ = lamc41 d`,
`P = 2^(kcnt d i)`, `N₀ = m/g`, `H₀ = H0c P`, `S = Scn P`, `R = Rcn41 P`, `E₀ = E0c d m`, and the constants of
TD §6.1 per row: the cube room `c = .115` (`d = 3`) or `.08`, the bound `A = .983` (`d = 3`) or `.5` of
`|δ(0)|`, the drift `v = .00031` (`d = 3`) or `.003`:

- (a) `max(0, (s₀ − c·d·t/q)/2) + d·t/m < A`, `s₀ = g·gcd(q, d/g)/q` (`|δ(0)| < A`);
- (b) `d·t·λ·H₀/m ≤ v` (the drift over `|j| < H₀`);
- (b′) `A + 2v ≤ .9837` (`δ⁺ − δ⁻ ≤ .9837`);
- (c) `N₀·.0163 − 8 > 4·l·R` (the arc (9) is longer than `4lR`);
- (d) `E₀ − 7 − 2·q·λ·H₀ ≥ c·m` (room for `k₀`);
- (e) `l·(2S + 2) ≤ E₀ − 3` (the square addresses fit in the window).

The third row (`d = 3`) has the thinnest margins of the round: `.0005` in (a), `10⁻⁵` in (b).
Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R15

open F12S F12S.R12 F12S.R14

/-- the cube room `c` of TD §6.1 -/
def k5a41_cc (d : ℕ) : ℚ := if d = 3 then 115 / 1000 else 8 / 100
/-- the bound `A` of `|δ(0)|` -/
def k5a41_cA (d : ℕ) : ℚ := if d = 3 then 983 / 1000 else 1 / 2
/-- the drift bound `v` -/
def k5a41_cB (d : ℕ) : ℚ := if d = 3 then 31 / 100000 else 3 / 1000

lemma k5a41_c3 : k5a41_cc 3 = 115 / 1000 ∧ k5a41_cA 3 = 983 / 1000 ∧ k5a41_cB 3 = 31 / 100000 := by
  simp [k5a41_cc, k5a41_cA, k5a41_cB]

lemma k5a41_c1 : k5a41_cc 1 = 8 / 100 ∧ k5a41_cA 1 = 1 / 2 ∧ k5a41_cB 1 = 3 / 1000 := by
  simp [k5a41_cc, k5a41_cA, k5a41_cB]

lemma k5a41_c8 : k5a41_cc 8 = 8 / 100 ∧ k5a41_cA 8 = 1 / 2 ∧ k5a41_cB 8 = 3 / 1000 := by
  simp [k5a41_cc, k5a41_cA, k5a41_cB]

/-- `E41' m ≥ .116 m` in integers -/
theorem k5a41_Ep_ge (m : ℕ) : 116 * m ≤ E41' m * 1000 := by
  show 116 * m ≤ (116 * m + 1000 - 1) / 1000 * 1000
  omega

/-- `E41 m ≥ .084 m` in integers -/
theorem k5a41_E_ge (m : ℕ) : 84 * m ≤ E41 m * 1000 := by
  show 84 * m ≤ (84 * m + 1000 - 1) / 1000 * 1000
  omega

/-- the six inequalities for one row `d` (the body of `k5a41_scalars`) -/
def k5a41_goal (i d q t : ℕ) : Prop :=
    let m : ℕ := 3 * 2 ^ i
    let g : ℕ := if d = 1 then 1 else if d = 8 then 4 else 3
    let l : ℕ := lstr41 d
    let lam : ℕ := lamc41 d
    let P : ℕ := 2 ^ kcnt d i
    let N₀ : ℕ := m / g
    let H₀ : ℕ := H0c P
    let S : ℕ := Scn P
    let R : ℕ := Rcn41 P
    let E : ℕ := E0c d m
    max 0 ((((g * Nat.gcd q (d / g) : ℕ) : ℚ) / q - k5a41_cc d * d * t / q) / 2) + (d * t : ℚ) / m <
      k5a41_cA d ∧
    (d * t * lam * H₀ : ℚ) / m ≤ k5a41_cB d ∧
    k5a41_cA d + 2 * k5a41_cB d ≤ 9837 / 10000 ∧
    (N₀ : ℚ) * (163 / 10000) - 8 > 4 * l * R ∧
    (E : ℚ) - 7 - 2 * q * lam * H₀ ≥ k5a41_cc d * m ∧
    ((l * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3

theorem k5a41_d3 (i q t : ℕ) (hi : 58 ≤ i) (hqt : (q, t) ∈ NonCube41 3) : k5a41_goal i 3 q t := by
  -- d = 3: g = 3, l = 1, λ = 1, P = 2^i, m = 3P, N₀ = P, E₀ = E′
  unfold k5a41_goal
  intro m g l lam P N₀ H₀ S R E
  have hH : H₀ * 10000 ≤ P := Nat.div_mul_le_self P 10000
  have hS : S * 100 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 100
  have hR : R * 1000 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 1000
  have hE : 116 * m ≤ E * 1000 := by
    have h1 : E = E41' m := by simp [E, E0c]
    rw [h1]; exact k5a41_Ep_ge m
  have hP : 2 ^ 58 ≤ P := Nat.pow_le_pow_right (by norm_num) (by unfold kcnt; split <;> omega)
  have hmP : m = 3 * P := by
    show 3 * 2 ^ i = 3 * 2 ^ kcnt _ i
    unfold kcnt; split <;> first | rfl | omega
  have hg : g = 3 := by simp [g]
  have hN : N₀ = P := by rw [show N₀ = m / g from rfl, hg, hmP]; omega
  have hl : l = 1 := rfl
  have hlam : lam = 1 := rfl
  have hL : NonCube41 3 = [(1, 3), (3, 3)] := by decide
  obtain ⟨hc1, hc2, hc3⟩ := k5a41_c3
  rw [hc1, hc2, hc3]
  clear_value m g l lam P N₀ H₀ S R E
  subst hmP hg hl hlam hN
  have hHq : (H₀ : ℚ) * 10000 ≤ N₀ := by exact_mod_cast hH
  have hSq : (S : ℚ) * 100 ≤ 4 * N₀ := by exact_mod_cast hS
  have hRq : (R : ℚ) * 1000 ≤ 4 * N₀ := by exact_mod_cast hR
  have hEq : 116 * (3 * (N₀ : ℚ)) ≤ E * 1000 := by exact_mod_cast hE
  have hPq : (288230376151711744 : ℚ) ≤ N₀ := by norm_num at hP; exact_mod_cast hP
  have hH0 : (0 : ℚ) ≤ H₀ := by positivity
  have hm0 : (0 : ℚ) < ((3 * N₀ : ℕ) : ℚ) := by push_cast; linarith
  have hmc : ((3 * N₀ : ℕ) : ℚ) = 3 * (N₀ : ℚ) := by push_cast; ring
  have hc : (N₀ : ℚ) * (163 / 10000) - 8 > 4 * ((1 : ℕ) : ℚ) * R := by push_cast; linarith
  have he : (((1 : ℕ) * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by push_cast; linarith
  have hK : (983 / 1000 : ℚ) + 2 * (31 / 100000) ≤ 9837 / 10000 := by norm_num
  -- the term `d·t/m` is below `9/m < 1/2000`
  have hx9 : ∀ u : ℚ, 0 ≤ u → u ≤ 9 → u / ((3 * N₀ : ℕ) : ℚ) < 1 / 2000 := by
    intro u hu0 hu9
    rw [div_lt_iff₀ hm0, hmc]; linarith
  rw [hL] at hqt
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hqt
  rcases hqt with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · -- (q, |t|) = (1, 3): the main term is `(3 − .115·9)/2 = .9825`
    refine ⟨?_, ?_, hK, hc, ?_, he⟩
    · have h1 := hx9 (((3 : ℕ) : ℚ) * ((3 : ℕ) : ℚ)) (by norm_num) (by norm_num)
      have h2 : max 0 ((((3 * Nat.gcd 1 (3 / 3) : ℕ) : ℚ) / ((1 : ℕ) : ℚ) -
          115 / 1000 * ((3 : ℕ) : ℚ) * ((3 : ℕ) : ℚ) / ((1 : ℕ) : ℚ)) / 2) = 393 / 400 := by
        norm_num
      rw [h2]; linarith
    · rw [div_le_iff₀ hm0, hmc]; push_cast; linarith
    · rw [hmc]; push_cast; linarith
  · -- (q, |t|) = (3, 3): the main term is `(1 − .115·3)/2 = .3275`
    refine ⟨?_, ?_, hK, hc, ?_, he⟩
    · have h1 := hx9 (((3 : ℕ) : ℚ) * ((3 : ℕ) : ℚ)) (by norm_num) (by norm_num)
      have h2 : max 0 ((((3 * Nat.gcd 3 (3 / 3) : ℕ) : ℚ) / ((3 : ℕ) : ℚ) -
          115 / 1000 * ((3 : ℕ) : ℚ) * ((3 : ℕ) : ℚ) / ((3 : ℕ) : ℚ)) / 2) = 131 / 400 := by
        norm_num
      rw [h2]; linarith
    · rw [div_le_iff₀ hm0, hmc]; push_cast; linarith
    · rw [hmc]; push_cast; linarith

theorem k5a41_d1 (i q t : ℕ) (hi : 58 ≤ i) (hqt : (q, t) ∈ NonCube41 1) : k5a41_goal i 1 q t := by
  -- d = 1: g = 1, l = 3, λ = 3, P = 2^i, m = 3P, N₀ = 3P, E₀ = E
  unfold k5a41_goal
  intro m g l lam P N₀ H₀ S R E
  have hH : H₀ * 10000 ≤ P := Nat.div_mul_le_self P 10000
  have hS : S * 100 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 100
  have hR : R * 1000 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 1000
  have hE : 84 * m ≤ E * 1000 := by
    have h1 : E = E41 m := by simp [E, E0c]
    rw [h1]; exact k5a41_E_ge m
  have hP : 2 ^ 58 ≤ P := Nat.pow_le_pow_right (by norm_num) (by unfold kcnt; split <;> omega)
  have hmP : m = 3 * P := by
    show 3 * 2 ^ i = 3 * 2 ^ kcnt _ i
    unfold kcnt; split <;> first | rfl | omega
  have hg : g = 1 := by simp [g]
  have hN : N₀ = 3 * P := by rw [show N₀ = m / g from rfl, hg, hmP, Nat.div_one]
  have hl : l = 3 := rfl
  have hlam : lam = 3 := rfl
  have hL : NonCube41 1 = [(1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29)] := by
    decide
  obtain ⟨hc1, hc2, hc3⟩ := k5a41_c1
  rw [hc1, hc2, hc3]
  clear_value m g l lam P N₀ H₀ S R E
  subst hmP hN hg hl hlam
  have hHq : (H₀ : ℚ) * 10000 ≤ P := by exact_mod_cast hH
  have hSq : (S : ℚ) * 100 ≤ 4 * P := by exact_mod_cast hS
  have hRq : (R : ℚ) * 1000 ≤ 4 * P := by exact_mod_cast hR
  have hEq : 84 * (3 * (P : ℚ)) ≤ E * 1000 := by exact_mod_cast hE
  have hPq : (288230376151711744 : ℚ) ≤ P := by norm_num at hP; exact_mod_cast hP
  have hH0 : (0 : ℚ) ≤ H₀ := by positivity
  have hm0 : (0 : ℚ) < ((3 * P : ℕ) : ℚ) := by push_cast; linarith
  have hm17 : (100000000000000000 : ℚ) ≤ ((3 * P : ℕ) : ℚ) := by push_cast; linarith
  have hc : ((3 * P : ℕ) : ℚ) * (163 / 10000) - 8 > 4 * ((3 : ℕ) : ℚ) * R := by push_cast; linarith
  have he : (((3 : ℕ) * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by push_cast; linarith
  have hK : (1 / 2 : ℚ) + 2 * (3 / 1000) ≤ 9837 / 10000 := by norm_num
  generalize hx : ((1 : ℕ) : ℚ) * (t : ℚ) / ((3 * P : ℕ) : ℚ) = x
  have hx1 : x * 100000000000000000 ≤ ((1 : ℕ) : ℚ) * t := by
    rw [← hx, div_mul_eq_mul_div, div_le_iff₀ hm0]
    exact mul_le_mul_of_nonneg_left hm17 (by positivity)
  rw [div_le_iff₀ hm0, ← lt_sub_iff_add_lt, max_lt_iff]
  rw [hL] at hqt
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hqt
  rcases hqt with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ |
    ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  all_goals
    refine ⟨⟨?_, ?_⟩, ?_, hK, hc, ?_, he⟩
  all_goals (norm_num at hx1 ⊢; try linarith)

theorem k5a41_d8 (i q t : ℕ) (hi : 58 ≤ i) (hqt : (q, t) ∈ NonCube41 8) : k5a41_goal i 8 q t := by
  -- d = 8: g = 4, l = 6, λ = 3, P = 2^(i−3), m = 24P, N₀ = 6P, E₀ = E
  unfold k5a41_goal
  intro m g l lam P N₀ H₀ S R E
  have hH : H₀ * 10000 ≤ P := Nat.div_mul_le_self P 10000
  have hS : S * 100 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 100
  have hR : R * 1000 ≤ 4 * P := Nat.div_mul_le_self (4 * P) 1000
  have hE : 84 * m ≤ E * 1000 := by
    have h1 : E = E41 m := by simp [E, E0c]
    rw [h1]; exact k5a41_E_ge m
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 3 := ⟨i - 3, by omega⟩
  have hP : 2 ^ 55 ≤ P := Nat.pow_le_pow_right (by norm_num) (by unfold kcnt; split <;> omega)
  have hmP : m = 24 * P := by
    show 3 * 2 ^ (j + 3) = 24 * 2 ^ kcnt 8 (j + 3)
    unfold kcnt; split
    · rw [Nat.add_sub_cancel, pow_add]; ring
    · omega
  have hg : g = 4 := by simp [g]
  have hN : N₀ = 6 * P := by rw [show N₀ = m / g from rfl, hg, hmP]; omega
  have hl : l = 6 := rfl
  have hlam : lam = 3 := rfl
  have hL : NonCube41 8 = [(4, 20), (4, 28)] := by decide
  obtain ⟨hc1, hc2, hc3⟩ := k5a41_c8
  rw [hc1, hc2, hc3]
  clear_value m g l lam P N₀ H₀ S R E
  subst hmP hN hg hl hlam
  have hHq : (H₀ : ℚ) * 10000 ≤ P := by exact_mod_cast hH
  have hSq : (S : ℚ) * 100 ≤ 4 * P := by exact_mod_cast hS
  have hRq : (R : ℚ) * 1000 ≤ 4 * P := by exact_mod_cast hR
  have hEq : 84 * (24 * (P : ℚ)) ≤ E * 1000 := by exact_mod_cast hE
  have hPq : (36028797018963968 : ℚ) ≤ P := by norm_num at hP; exact_mod_cast hP
  have hH0 : (0 : ℚ) ≤ H₀ := by positivity
  have hm0 : (0 : ℚ) < ((24 * P : ℕ) : ℚ) := by push_cast; linarith
  have hm17 : (100000000000000000 : ℚ) ≤ ((24 * P : ℕ) : ℚ) := by push_cast; linarith
  have hc : ((6 * P : ℕ) : ℚ) * (163 / 10000) - 8 > 4 * ((6 : ℕ) : ℚ) * R := by push_cast; linarith
  have he : (((6 : ℕ) * (2 * S + 2) : ℕ) : ℚ) ≤ (E : ℚ) - 3 := by push_cast; linarith
  have hK : (1 / 2 : ℚ) + 2 * (3 / 1000) ≤ 9837 / 10000 := by norm_num
  generalize hx : ((8 : ℕ) : ℚ) * (t : ℚ) / ((24 * P : ℕ) : ℚ) = x
  have hx1 : x * 100000000000000000 ≤ ((8 : ℕ) : ℚ) * t := by
    rw [← hx, div_mul_eq_mul_div, div_le_iff₀ hm0]
    exact mul_le_mul_of_nonneg_left hm17 (by positivity)
  rw [div_le_iff₀ hm0, ← lt_sub_iff_add_lt, max_lt_iff]
  rw [hL] at hqt
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hqt
  rcases hqt with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  all_goals
    refine ⟨⟨?_, ?_⟩, ?_, hK, hc, ?_, he⟩
  all_goals (norm_num at hx1 ⊢; try linarith)

/-- the six inequalities of TD §6.1 for every `i ≥ 58`, every row and every pair of `NonCube41 d` -/
theorem k5a41_scalars (i d q t : ℕ) (hi : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 3)
    (hqt : (q, t) ∈ NonCube41 d) : k5a41_goal i d q t := by
  rcases hd with rfl | rfl | rfl
  · exact k5a41_d1 i q t hi hqt
  · exact k5a41_d8 i q t hi hqt
  · exact k5a41_d3 i q t hi hqt

end F12S.R15
