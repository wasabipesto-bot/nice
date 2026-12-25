import R15Defs
import Windows

/-!
# Round 15, leg W2 (`R15W2MThree`): TD §7.2: the digit m − 3

Leg W2 of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). NEW (no model
module): the explicit labels of TD §7.2, second and third paragraphs (`F12S/DESIGN-ROUND15.md` Part 5.2 gives the
route in the package's addresses). The route here, in integers through the package's `cube_eq`, `lab_eq_rho` and
`square_eq`: with `x = m − 3`, `C = k(k − 1)/2`, `P(k) = −9 + 27k − 27C` and `W = hm + P(k)`, the cube label at `k`
is `W` when `m/4 ≤ W ≤ m/2` and `|k| ≤ m/1000` (`w2_cube`), the square label at the address `a` with
`W = 9a − 6ε` is `W` when `10 ≤ W ≤ m/2` (`w2_sq`). The index is `j = ⌊√n⌋`, `n = ⌊(8h − 3)m/108⌋`, in place of
the design's least index (the inner identities are not frozen): then `27j² ≤ (h − 3/8)·2m`, so `W` is near `3m/8`.
`h ∈ {1, 2}` with `hm ≡ 3` (high, `k = j`) or `6` (low, `k = −j`) modulo 9. The added import `Windows` gives
`Lumen.Address.high` and `low`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- the cube label of `x = m − 3` at `k` is `W = hm + P(k)` when `m/4 ≤ W ≤ m/2` and `|k| ≤ m/1000` -/
lemma w2_cube {m : ℕ} (hm : 1000000 ≤ m) (k W h : ℤ)
    (hW : W = h * (m : ℤ) + (-9 + 27 * k - 27 * (k * (k - 1) / 2)))
    (hk1 : -(m : ℤ) ≤ 1000 * k) (hk2 : 1000 * k ≤ (m : ℤ)) (hWl : (m : ℤ) ≤ 4 * W) (hWu : 2 * W ≤ (m : ℤ)) :
    Lumen.Address.digit m (Lumen.Address.phase m (m - 3) k / m) = W := by
  have hm0 : 0 < m := by omega
  rw [Lumen.Address.cube_eq hm0, F12S.C70.lab_eq_rho (m : ℤ) _ k (by exact_mod_cast hm0)]
  unfold F12S.C70.rho
  have hx : ((m - 3 : ℕ) : ℤ) = (m : ℤ) - 3 := by omega
  rw [hx]
  generalize hC : k * (k - 1) / 2 = C at hW ⊢
  generalize hmm : (m : ℤ) = M at hW hk1 hk2 hWl hWu ⊢
  have hM : (1000000 : ℤ) ≤ M := by rw [← hmm]; exact_mod_cast hm
  have hM0 : (0 : ℤ) ≤ M := by linarith
  have key : (M - 3) ^ 3 * (M ^ 2 * C + M * k + 1) =
      (M ^ 2 * W + (M * (27 - 27 * k) - 27)) + M ^ 3 * (M ^ 2 * C + M * k + 1 - 9 * M * C - 9 * k + 27 * C - h) := by
    rw [hW]; ring
  -- the bounds
  have hD1 : 30 * (27 - 27 * k) ≤ M := by linarith
  have hD2 : -M ≤ 30 * (27 - 27 * k) := by linarith
  have p1 : M * (30 * (27 - 27 * k)) ≤ M * M := mul_le_mul_of_nonneg_left hD1 hM0
  have p2 : M * (-M) ≤ M * (30 * (27 - 27 * k)) := mul_le_mul_of_nonneg_left hD2 hM0
  have hM2 : (0 : ℤ) ≤ M ^ 2 := sq_nonneg M
  have p3 : M ^ 2 * M ≤ M ^ 2 * (4 * W) := mul_le_mul_of_nonneg_left hWl hM2
  have p4 : M ^ 2 * (2 * W) ≤ M ^ 2 * M := mul_le_mul_of_nonneg_left hWu hM2
  have p5 : M ^ 2 * (30 * (27 - 27 * k)) ≤ M ^ 2 * M := mul_le_mul_of_nonneg_left hD1 hM2
  have p6 : M ^ 2 * (-M) ≤ M ^ 2 * (30 * (27 - 27 * k)) := mul_le_mul_of_nonneg_left hD2 hM2
  have p7 : M * M * 1000000 ≤ M * M * M := mul_le_mul_of_nonneg_left hM (mul_nonneg hM0 hM0)
  have p8 : M * 1000000 ≤ M * M := mul_le_mul_of_nonneg_left hM hM0
  have h1 : 0 ≤ M ^ 2 * W + (M * (27 - 27 * k) - 27) := by linarith
  have h2 : M ^ 2 * W + (M * (27 - 27 * k) - 27) < M ^ 3 := by linarith
  have h3 : 0 ≤ M ^ 2 * W + (M + 1) * (M * (27 - 27 * k) - 27) := by linarith
  have h4 : M ^ 2 * W + (M + 1) * (M * (27 - 27 * k) - 27) < M ^ 3 := by linarith
  rw [key, Int.add_mul_emod_self_left, Int.emod_eq_of_lt h1 h2]
  exact ((Int.ediv_emod_unique (pow_pos (show (0 : ℤ) < M by linarith) _)).2 ⟨by ring, h3, h4⟩).1

/-- the square label of `x = m − 3` at the address `a` is `W = 9a − 6ε` when `10 ≤ W ≤ m/2` -/
lemma w2_sq {m : ℕ} (hm : 1000000 ≤ m) (ε a W : ℤ) (hε : ε = 1 ∨ ε = -1) (hW : W = 9 * a - 6 * ε)
    (hWl : 10 ≤ W) (hWu : 2 * W ≤ (m : ℤ)) : Lumen.Address.square m (m - 3) ε a = W := by
  have hm0 : 0 < m := by omega
  rw [Lumen.Address.square_eq hm0]
  have hx : ((m - 3 : ℕ) : ℤ) = (m : ℤ) - 3 := by omega
  rw [hx]
  generalize hmm : (m : ℤ) = M at hWu ⊢
  have hM : (1000000 : ℤ) ≤ M := by rw [← hmm]; exact_mod_cast hm
  have hM0 : (0 : ℤ) ≤ M := by linarith
  have key : (M - 3) ^ 2 * (ε + M * a) = (M * W + 9 * ε) + M ^ 2 * (ε + M * a - 6 * a) := by
    rw [hW]; ring
  have p1 : M * 10 ≤ M * W := mul_le_mul_of_nonneg_left hWl hM0
  have p2 : M * (2 * W) ≤ M * M := mul_le_mul_of_nonneg_left hWu hM0
  have p3 : M * 1000000 ≤ M * M := mul_le_mul_of_nonneg_left hM hM0
  have h1 : 0 ≤ M * W + 9 * ε := by rcases hε with rfl | rfl <;> linarith
  have h2 : M * W + 9 * ε < M ^ 2 := by rcases hε with rfl | rfl <;> linarith
  have h3 : 0 ≤ M * W + (M + 1) * (9 * ε) := by rcases hε with rfl | rfl <;> linarith
  have h4 : M * W + (M + 1) * (9 * ε) < M ^ 2 := by rcases hε with rfl | rfl <;> linarith
  rw [key, Int.add_mul_emod_self_left, Int.emod_eq_of_lt h1 h2]
  exact ((Int.ediv_emod_unique (pow_pos (show (0 : ℤ) < M by linarith) _)).2 ⟨by ring, h3, h4⟩).1

/-- `m = 3·2^i` is `3` or `6` modulo 9 -/
lemma w2_mod9 (i : ℕ) : (3 * 2 ^ i) % 9 = 3 ∨ (3 * 2 ^ i) % 9 = 6 := by
  have hc : Nat.Coprime 3 (2 ^ i) := Nat.Coprime.pow_right i (by decide)
  have h3 : ¬ 3 ∣ 2 ^ i := fun h => by have := Nat.Coprime.eq_one_of_dvd hc h; omega
  omega

/-- the index `j = ⌊√n⌋`, `n = ⌊(8h − 3)m/108⌋`: `j² ≤ n < (j + 1)²`, `2 ≤ j`, `1000j ≤ m` -/
lemma w2_index {M h : ℕ} (hM : 864691128455135232 ≤ M) (hh : h = 1 ∨ h = 2) :
    ∃ j n : ℕ, n = (8 * h - 3) * M / 108 ∧ j * j ≤ n ∧ n < j * j + 2 * j + 1 ∧ 2 ≤ j ∧ 1000 * j ≤ M := by
  refine ⟨Nat.sqrt ((8 * h - 3) * M / 108), (8 * h - 3) * M / 108, rfl, Nat.sqrt_le _, ?_, ?_, ?_⟩
  · have := Nat.lt_succ_sqrt ((8 * h - 3) * M / 108)
    rw [Nat.succ_eq_add_one] at this
    nlinarith
  · by_contra hc
    push Not at hc
    have h1 := Nat.lt_succ_sqrt ((8 * h - 3) * M / 108)
    rw [Nat.succ_eq_add_one] at h1
    have h2 : Nat.sqrt ((8 * h - 3) * M / 108) + 1 ≤ 2 := by omega
    have h3 := Nat.mul_le_mul h2 h2
    rcases hh with rfl | rfl <;> omega
  · have hj := Nat.sqrt_le ((8 * h - 3) * M / 108)
    set j := Nat.sqrt ((8 * h - 3) * M / 108)
    by_cases hj1 : j < 1000
    · omega
    · push Not at hj1
      have := Nat.mul_le_mul_right j hj1
      rcases hh with rfl | rfl <;> omega

/-- the high side: no end of length `E` -/
lemma w2_high {i h : ℕ} (hi58 : 58 ≤ i) (hh : h = 1 ∨ h = 2) (hmod : (h * (3 * 2 ^ i)) % 9 = 3) :
    ¬ KGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) := by
  intro hK
  obtain ⟨M, hM⟩ : ∃ M, M = 3 * 2 ^ i := ⟨_, rfl⟩
  rw [← hM] at hK hmod
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hMbig : 864691128455135232 ≤ M := by rw [hM]; norm_num at h2i; omega
  have hEm : 84 * M ≤ 1000 * E41 M := by unfold E41 cdiv; omega
  have w := Lumen.Address.high (m := M) (x := M - 3) (E := E41 M) (by omega) (by omega) (by omega)
    (by omega) hK
  obtain ⟨j, n, hn, hj1, hj2, hj3, hj4⟩ := w2_index hMbig hh
  have hj1Z : ((j : ℤ) * (j : ℤ)) ≤ (n : ℤ) := by exact_mod_cast hj1
  have hj2Z : (n : ℤ) < (j : ℤ) * (j : ℤ) + 2 * j + 1 := by exact_mod_cast hj2
  have hC : 2 * ((j : ℤ) * ((j : ℤ) - 1) / 2) = (j : ℤ) * (j : ℤ) - j := by
    obtain ⟨r, hr⟩ := Int.even_mul_pred_self (j : ℤ)
    have e1 : (j : ℤ) * ((j : ℤ) - 1) = (j : ℤ) * (j : ℤ) - j := by ring
    rw [e1] at hr ⊢
    omega
  set W : ℤ := (h : ℤ) * (M : ℤ) + (-9 + 27 * (j : ℤ) - 27 * ((j : ℤ) * ((j : ℤ) - 1) / 2)) with hW
  have hWl : (M : ℤ) ≤ 4 * W := by rcases hh with rfl | rfl <;> omega
  have hWu : 2 * W ≤ (M : ℤ) := by rcases hh with rfl | rfl <;> omega
  have h9 : (W + 6) % 9 = 0 := by rcases hh with rfl | rfl <;> omega
  apply w.disjoint ((W + 6) / 9) (j : ℤ) (by omega) (by omega) (by omega) (by omega)
  rw [w2_cube (by omega) (j : ℤ) W (h : ℤ) hW (by omega) (by omega) hWl hWu,
    w2_sq (by omega) 1 ((W + 6) / 9) W (Or.inl rfl) (by omega) (by omega) hWu]

/-- the low side: no end of length `E` -/
lemma w2_low {i h : ℕ} (hi58 : 58 ≤ i) (hh : h = 1 ∨ h = 2) (hmod : (h * (3 * 2 ^ i)) % 9 = 6) :
    ¬ JGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) := by
  intro hJ
  obtain ⟨M, hM⟩ : ∃ M, M = 3 * 2 ^ i := ⟨_, rfl⟩
  rw [← hM] at hJ hmod
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hMbig : 864691128455135232 ≤ M := by rw [hM]; norm_num at h2i; omega
  have hEm : 84 * M ≤ 1000 * E41 M := by unfold E41 cdiv; omega
  have w := Lumen.Address.low (m := M) (x := M - 3) (E := E41 M) (by omega) (by omega) (by omega) hJ
  obtain ⟨j, n, hn, hj1, hj2, hj3, hj4⟩ := w2_index hMbig hh
  have hj1Z : ((j : ℤ) * (j : ℤ)) ≤ (n : ℤ) := by exact_mod_cast hj1
  have hj2Z : (n : ℤ) < (j : ℤ) * (j : ℤ) + 2 * j + 1 := by exact_mod_cast hj2
  have hC : 2 * ((-(j : ℤ)) * (-(j : ℤ) - 1) / 2) = (j : ℤ) * (j : ℤ) + j := by
    obtain ⟨r, hr⟩ := Int.even_mul_pred_self (-(j : ℤ))
    have e1 : (-(j : ℤ)) * (-(j : ℤ) - 1) = (j : ℤ) * (j : ℤ) + j := by ring
    rw [e1] at hr ⊢
    omega
  set W : ℤ := (h : ℤ) * (M : ℤ) + (-9 + 27 * (-(j : ℤ)) - 27 * ((-(j : ℤ)) * (-(j : ℤ) - 1) / 2)) with hW
  have hWl : (M : ℤ) ≤ 4 * W := by rcases hh with rfl | rfl <;> omega
  have hWu : 2 * W ≤ (M : ℤ) := by rcases hh with rfl | rfl <;> omega
  have h9 : (W - 6) % 9 = 0 := by rcases hh with rfl | rfl <;> omega
  apply w.disjoint ((W - 6) / 9) (-(j : ℤ)) (by omega) (by omega) (by omega) (by omega)
  rw [w2_cube (by omega) (-(j : ℤ)) W (h : ℤ) hW (by omega) (by omega) hWl hWu,
    w2_sq (by omega) (-1) ((W - 6) / 9) W (Or.inr rfl) (by omega) (by omega) hWu]

/-- W2 `mthree_end41` (TD §7.2, "At x = m − 3 …"): the digit `m − 3` has no end of length `E`: for
`W = hm + P(±j)` with `m/4 ≤ W ≤ m/2` the cube label at `k = ±j` is `W`, and so is the square label at the
address `(W + 6)/9` (high) or `(W − 6)/9` (low). NEW in round 15 -/
theorem mthree_end41 {i : ℕ} (hi58 : 58 ≤ i) :
    ¬ KGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) ∧
      ¬ JGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) := by
  refine ⟨?_, ?_⟩
  · rcases w2_mod9 i with h | h
    · exact w2_high hi58 (Or.inl rfl) (by omega)
    · exact w2_high hi58 (Or.inr rfl) (by omega)
  · rcases w2_mod9 i with h | h
    · exact w2_low hi58 (Or.inr rfl) (by omega)
    · exact w2_low hi58 (Or.inl rfl) (by omega)

end F12S.R15
