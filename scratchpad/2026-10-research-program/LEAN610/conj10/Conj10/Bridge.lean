import Conj10.Basic
import NicenessConjectures.Statements
import NicenessConjectures.Lemmas

/-!
# `Conj10.Bridge`: from his definitions to the data of T₁₀ (BLUEPRINT-10 §1, §6.2; D1)

Milestone T2. Proved: `countP_digits`, `structure_arith`, `lens_arith` (S0, from the scratch package).
His names are always written in full (`Niceness.len`, …); `Niceness` is never opened.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-! ## The six bridge lemmas of §1.3 -/

/-- the bridge's digit lemma -/
theorem countP_digits {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    (Nat.digits b N).countP (fun d => decide (d < b / 2)) = lowc b (Niceness.len b N) N := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [Niceness.len, lowc]
    · have hd := Nat.digits_def' (by omega : 1 < b) hN
      have ih' := ih (N / b) (Nat.div_lt_self hN (by omega))
      unfold Niceness.len at ih' ⊢
      rw [hd, List.countP_cons, List.length_cons, lowc_succ, ih']
      simp [add_comm]

theorem lowHalfCount_eq {b n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : Niceness.len b (n ^ 2) = w₂)
    (h3 : Niceness.len b (n ^ 3) = w₃) :
    Niceness.lowHalfCount b n = lowc b w₂ (n ^ 2) + lowc b w₃ (n ^ 3) := by
  unfold Niceness.lowHalfCount Niceness.word
  rw [List.countP_append, countP_digits hb, countP_digits hb, h2, h3]

theorem two_pow_mod_five {k : ℕ} (hk : ¬ 4 ∣ k) : 2 ^ k % 5 ≠ 1 := by
  have key : ∀ q r : ℕ, 2 ^ (4 * q + r) % 5 = 2 ^ r % 5 := by
    intro q r
    induction q with
    | zero => simp
    | succ q ih =>
      rw [show 4 * (q + 1) + r = (4 * q + r) + 4 by ring, pow_add]
      generalize 2 ^ (4 * q + r) = x at ih ⊢
      norm_num
      omega
  have h := key (k / 4) (k % 4)
  rw [Nat.div_add_mod k 4] at h
  have hr : k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases hr with hr | hr | hr <;> rw [hr] at h <;> norm_num at h <;> omega

theorem digitSumOK_iff {b n : ℕ} (hb : 2 ≤ b) (he : 2 ∣ b) :
    Niceness.DigitSumOK b 2 3 n ↔ (b - 1) ∣ n ^ 2 + n ^ 3 := by
  unfold Niceness.DigitSumOK
  obtain ⟨c, rfl⟩ := he
  rw [mul_assoc, Nat.mul_div_cancel_left _ (by norm_num : 0 < 2)]
  have h0 : c * (2 * c - 1) ≡ 0 [MOD 2 * c - 1] := Nat.modEq_zero_iff_dvd.2 (dvd_mul_left _ _)
  exact ⟨fun h => Nat.modEq_zero_iff_dvd.1 (h.trans h0),
    fun h => (Nat.modEq_zero_iff_dvd.2 h).trans h0.symm⟩

theorem card_filter_shift (N₁ M : ℕ) (p : ℕ → Prop) [DecidablePred p] :
    ((Ico N₁ (N₁ + M)).filter p).card = ((range M).filter (fun t => p (N₁ + t))).card := by
  refine Finset.card_nbij' (fun n => n - N₁) (fun t => N₁ + t) ?_ ?_ ?_ ?_
  · intro n hn
    simp only [coe_filter, Set.mem_ofPred_eq, mem_Ico, mem_range] at hn ⊢
    refine ⟨by omega, ?_⟩
    rw [Nat.add_sub_cancel' hn.1.1]
    exact hn.2
  · intro t ht
    simp only [coe_filter, Set.mem_ofPred_eq, mem_Ico, mem_range] at ht ⊢
    exact ⟨⟨by omega, by omega⟩, ht.2⟩
  · intro n hn
    simp only [coe_filter, Set.mem_ofPred_eq, mem_Ico] at hn
    simp only
    omega
  · intro t ht
    simp only
    omega

/-! ## Helpers for `I_structure` (D1) -/

theorem len_eq_iff {b : ℕ} (hb : 2 ≤ b) (x w : ℕ) (hw : 1 ≤ w) :
    Niceness.len b x = w ↔ b ^ (w - 1) ≤ x ∧ x < b ^ w := by
  unfold Niceness.len
  rw [← Nat.digits_length_le_iff (by omega : 1 < b), ← Nat.lt_digits_length_iff (by omega : 1 < b)]
  omega

theorem sq_lt_iff_six (n b w : ℕ) : n ^ 2 < b ^ w ↔ n ^ 6 < b ^ (3 * w) := by
  rw [show n ^ 6 = (n ^ 2) ^ 3 by ring, mul_comm, pow_mul]
  exact (Nat.pow_lt_pow_iff_left (by norm_num)).symm

theorem le_sq_iff_six (n b w : ℕ) : b ^ w ≤ n ^ 2 ↔ b ^ (3 * w) ≤ n ^ 6 := by
  rw [show n ^ 6 = (n ^ 2) ^ 3 by ring, mul_comm, pow_mul]
  exact (Nat.pow_le_pow_iff_left (by norm_num)).symm

theorem cube_lt_iff_six (n b w : ℕ) : n ^ 3 < b ^ w ↔ n ^ 6 < b ^ (2 * w) := by
  rw [show n ^ 6 = (n ^ 3) ^ 2 by ring, mul_comm, pow_mul]
  exact (Nat.pow_lt_pow_iff_left (by norm_num)).symm

theorem le_cube_iff_six (n b w : ℕ) : b ^ w ≤ n ^ 3 ↔ b ^ (2 * w) ≤ n ^ 6 := by
  rw [show n ^ 6 = (n ^ 3) ^ 2 by ring, mul_comm, pow_mul]
  exact (Nat.pow_le_pow_iff_left (by norm_num)).symm

/-- helper: two lower bounds by powers of `b` are one, at the larger exponent -/
theorem bpow_max_le_iff {b : ℕ} (hb : 1 ≤ b) (x y z : ℕ) :
    b ^ max x y ≤ z ↔ b ^ x ≤ z ∧ b ^ y ≤ z := by
  rcases le_total x y with h | h
  · rw [max_eq_right h]
    exact ⟨fun H => ⟨(Nat.pow_le_pow_right hb h).trans H, H⟩, fun H => H.2⟩
  · rw [max_eq_left h]
    exact ⟨fun H => ⟨H, (Nat.pow_le_pow_right hb h).trans H⟩, fun H => H.1⟩

/-- helper: two upper bounds by powers of `b` are one, at the smaller exponent -/
theorem lt_bpow_min_iff {b : ℕ} (hb : 1 ≤ b) (x y z : ℕ) :
    z < b ^ min x y ↔ z < b ^ x ∧ z < b ^ y := by
  rcases le_total x y with h | h
  · rw [min_eq_left h]
    exact ⟨fun H => ⟨H, H.trans_le (Nat.pow_le_pow_right hb h)⟩, fun H => H.1⟩
  · rw [min_eq_right h]
    exact ⟨fun H => ⟨H.trans_le (Nat.pow_le_pow_right hb h), H⟩, fun H => H.2⟩

/-- D1 (b) -/
theorem lens_iff_six {b : ℕ} (hb : 2 ≤ b) (n w₂ w₃ : ℕ) (h2 : 1 ≤ w₂) (h3 : 1 ≤ w₃) :
    (Niceness.len b (n ^ 2) = w₂ ∧ Niceness.len b (n ^ 3) = w₃) ↔
      b ^ max (3 * w₂ - 3) (2 * w₃ - 2) ≤ n ^ 6 ∧ n ^ 6 < b ^ min (3 * w₂) (2 * w₃) := by
  rw [len_eq_iff hb _ _ h2, len_eq_iff hb _ _ h3, le_sq_iff_six, sq_lt_iff_six, le_cube_iff_six,
    cube_lt_iff_six, bpow_max_le_iff (by omega), lt_bpow_min_iff (by omega),
    show 3 * (w₂ - 1) = 3 * w₂ - 3 by omega, show 2 * (w₃ - 1) = 2 * w₃ - 2 by omega]
  tauto

/-- the last step of D1 (c) (the scratch package's `example`, named here) -/
theorem lens_arith (b l : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) (hl : l ≤ b)
    (h1 : 3 * l < 2 * (b - l) + 3) (h2 : 2 * (b - l) < 3 * l + 2) : l = (2 * b + 3) / 5 := by
  have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  rcases h with h | h | h | h <;> omega

/-- D1 (c) -/
theorem lens_of_sum {b n : ℕ} (hb : 64 ≤ b) (h5 : b % 5 ≠ 1)
    (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    Niceness.len b (n ^ 2) = (2 * b + 3) / 5 ∧
      Niceness.len b (n ^ 3) = b - (2 * b + 3) / 5 := by
  have hb1 : 1 < b := by omega
  have hn : n ≠ 0 := by
    rintro rfl
    simp [Niceness.len] at h
    omega
  have hl2 : 1 ≤ Niceness.len b (n ^ 2) := by
    rw [Niceness.len_eq_log hb1 (pow_ne_zero _ hn)]; omega
  have hl3 : 1 ≤ Niceness.len b (n ^ 3) := by
    rw [Niceness.len_eq_log hb1 (pow_ne_zero _ hn)]; omega
  generalize hL2 : Niceness.len b (n ^ 2) = l₂ at h hl2 ⊢
  generalize hL3 : Niceness.len b (n ^ 3) = l₃ at h hl3 ⊢
  obtain ⟨a2, b2⟩ := (len_eq_iff (by omega) _ _ hl2).1 hL2
  obtain ⟨a3, b3⟩ := (len_eq_iff (by omega) _ _ hl3).1 hL3
  rw [le_sq_iff_six] at a2
  rw [sq_lt_iff_six] at b2
  rw [le_cube_iff_six] at a3
  rw [cube_lt_iff_six] at b3
  have c1 : 3 * (l₂ - 1) < 2 * l₃ := (Nat.pow_lt_pow_iff_right hb1).1 (a2.trans_lt b3)
  have c2 : 2 * (l₃ - 1) < 3 * l₂ := (Nat.pow_lt_pow_iff_right hb1).1 (a3.trans_lt b2)
  have hl : l₂ = (2 * b + 3) / 5 :=
    lens_arith b l₂ hb h5 (by omega) (by omega) (by omega)
  exact ⟨hl, by omega⟩

/-- the least `n` with `x ≤ n⁶` -/
theorem sixth_root_interval (x : ℕ) : ∃ N : ℕ, ∀ n, N ≤ n ↔ x ≤ n ^ 6 := by
  classical
  have hex : ∃ n, x ≤ n ^ 6 := ⟨x, Nat.le_self_pow (by norm_num) x⟩
  exact ⟨Nat.find hex, fun n =>
    ⟨fun h => (Nat.find_spec hex).trans (Nat.pow_le_pow_left h 6), fun h => Nat.find_min' hex h⟩⟩

/-- D1 (a): `omega` after a case split on `b % 5` (plain `omega` fails) -/
theorem structure_arith (b : ℕ) (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    max (3 * ((2 * b + 3) / 5) - 3) (2 * (b - (2 * b + 3) / 5) - 2) + 1
        ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) ∧
      3 * ((2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 2 ∧
      2 * (b - (2 * b + 3) / 5) ≤ min (3 * ((2 * b + 3) / 5)) (2 * (b - (2 * b + 3) / 5)) + 1 ∧
      b ≤ 3 * ((2 * b + 3) / 5) ∧ b ≤ 3 * (b - (2 * b + 3) / 5) ∧
      (2 * b + 3) / 5 + (b - (2 * b + 3) / 5) = b := by
  have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega
  rcases h with h | h | h | h <;> omega

/-- D1 (d) for abstract lengths `w₂`, `w₃` (helper of `I_structure`) -/
theorem I_structure_aux {b w₂ w₃ : ℕ} (hb : 64 ≤ b)
    (hlen : ∀ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b ↔
      (Niceness.len b (n ^ 2) = w₂ ∧ Niceness.len b (n ^ 3) = w₃))
    (hA : max (3 * w₂ - 3) (2 * w₃ - 2) + 1 ≤ min (3 * w₂) (2 * w₃))
    (hB : 3 * w₂ ≤ min (3 * w₂) (2 * w₃) + 2) (hC : 2 * w₃ ≤ min (3 * w₂) (2 * w₃) + 1)
    (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) (hw : w₂ + w₃ = b) :
    ∃ N₁ M : ℕ, Setup b w₂ w₃ N₁ M ∧
      (∀ n, n ∈ Niceness.I b ↔ N₁ ≤ n ∧ n < N₁ + M) ∧
      (∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = w₂ ∧ Niceness.len b ((N₁ + t) ^ 3) = w₃) := by
  have hb1 : 1 < b := by omega
  have h2 : 1 ≤ w₂ := by omega
  have h3 : 1 ≤ w₃ := by omega
  have hsix := fun n => lens_iff_six (by omega : 2 ≤ b) n w₂ w₃ h2 h3
  obtain ⟨u, hu⟩ : ∃ u, u = max (3 * w₂ - 3) (2 * w₃ - 2) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = min (3 * w₂) (2 * w₃) := ⟨_, rfl⟩
  simp only [← hu, ← hv] at hsix
  rw [← hu, ← hv] at hA
  rw [← hv] at hB hC
  have hv2 : v ≤ 3 * w₂ := by omega
  have hv3 : v ≤ 2 * w₃ := by omega
  have hu1 : 1 ≤ u := by omega
  obtain ⟨N₁, hN₁⟩ := sixth_root_interval (b ^ u)
  obtain ⟨N₂, hN₂⟩ := sixth_root_interval (b ^ v)
  have hbuv : b ^ u ≤ b ^ v := Nat.pow_le_pow_right (by omega) (by omega)
  have h12 : N₁ ≤ N₂ := (hN₁ N₂).2 (hbuv.trans ((hN₂ N₂).1 le_rfl))
  -- `N₁ ≥ 2`
  have hbu1 : 1 < b ^ u := Nat.one_lt_pow (by omega) hb1
  have hN1two : 2 ≤ N₁ := by
    by_contra hc
    have := (hN₁ 1).1 (by omega)
    simp at this
    omega
  -- `N₂ ≥ 2 N₁ - 1`
  have hgrow : 2 * N₁ - 1 ≤ N₂ := by
    by_contra hc
    have e1 : b ^ v ≤ N₂ ^ 6 := (hN₂ N₂).1 le_rfl
    have e2 : N₂ ^ 6 ≤ 64 * (N₁ - 1) ^ 6 := by
      calc N₂ ^ 6 ≤ (2 * (N₁ - 1)) ^ 6 := Nat.pow_le_pow_left (by omega) 6
        _ = 64 * (N₁ - 1) ^ 6 := by rw [mul_pow]; norm_num
    have e3 : (N₁ - 1) ^ 6 < b ^ u := by
      by_contra hc'
      have := (hN₁ (N₁ - 1)).2 (by omega)
      omega
    have e4 : 64 * b ^ u ≤ b ^ v :=
      calc 64 * b ^ u ≤ b * b ^ u := Nat.mul_le_mul_right _ hb
        _ = b ^ (u + 1) := by rw [pow_succ, mul_comm]
        _ ≤ b ^ v := Nat.pow_le_pow_right (by omega) hA
    omega
  refine ⟨N₁, N₂ - N₁, ?_, ?_, ?_⟩
  rotate_left
  · intro n
    rw [show N₁ + (N₂ - N₁) = N₂ by omega]
    change n ∈ Niceness.lengthRoots b 2 3 ↔ _
    rw [Niceness.mem_lengthRoots hb1 (by norm_num), hlen, hsix, ← hN₁, ← not_le, ← hN₂]
    exact and_congr_right fun _ => not_le
  · intro t ht
    refine (hsix _).2 ⟨(hN₁ _).1 (by omega), ?_⟩
    rw [← not_le, ← hN₂]
    omega
  · generalize hM : N₂ - N₁ = M
    have hM1 : 1 ≤ M := by omega
    have hlt : ∀ t < M, (N₁ + t) ^ 6 < b ^ v := by
      intro t ht
      rw [← not_le, ← hN₂]
      omega
    have key : b ^ v ≤ b ^ 2 * M ^ 6 := by
      have hb2 : 729 ≤ b ^ 2 := by
        calc 729 ≤ 64 * 64 := by norm_num
          _ ≤ b * b := Nat.mul_le_mul hb hb
          _ = b ^ 2 := (sq b).symm
      calc b ^ v ≤ N₂ ^ 6 := (hN₂ N₂).1 le_rfl
        _ ≤ (3 * M) ^ 6 := Nat.pow_le_pow_left (by omega) 6
        _ = 729 * M ^ 6 := by rw [mul_pow]; norm_num
        _ ≤ b ^ 2 * M ^ 6 := Nat.mul_le_mul_right _ hb2
    refine ⟨hw, hw2, hw3, hM1, by omega, ?_, ?_, ?_, ?_⟩
    · intro t ht
      exact (sq_lt_iff_six _ _ _).2 ((hlt t ht).trans_le (Nat.pow_le_pow_right (by omega) hv2))
    · intro t ht
      exact (cube_lt_iff_six _ _ _).2 ((hlt t ht).trans_le (Nat.pow_le_pow_right (by omega) hv3))
    · have : (b ^ w₂) ^ 3 ≤ (b ^ 2 * M ^ 2) ^ 3 :=
        calc (b ^ w₂) ^ 3 = b ^ (3 * w₂) := by rw [← pow_mul, mul_comm]
          _ ≤ b ^ (v + 2) := Nat.pow_le_pow_right (by omega) hB
          _ = b ^ v * b ^ 2 := pow_add _ _ _
          _ ≤ (b ^ 2 * M ^ 6) * b ^ 2 := Nat.mul_le_mul_right _ key
          _ = b ^ 4 * M ^ 6 := by ring
          _ ≤ b ^ 6 * M ^ 6 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by omega) (by norm_num))
          _ = (b ^ 2 * M ^ 2) ^ 3 := by ring
      exact (Nat.pow_le_pow_iff_left (by norm_num)).1 this
    · have : (b ^ w₃) ^ 2 ≤ (b ^ 2 * M ^ 3) ^ 2 :=
        calc (b ^ w₃) ^ 2 = b ^ (2 * w₃) := by rw [← pow_mul, mul_comm]
          _ ≤ b ^ (v + 1) := Nat.pow_le_pow_right (by omega) hC
          _ = b ^ v * b := pow_succ _ _
          _ ≤ (b ^ 2 * M ^ 6) * b := Nat.mul_le_mul_right _ key
          _ = b ^ 3 * M ^ 6 := by ring
          _ ≤ b ^ 4 * M ^ 6 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by omega) (by norm_num))
          _ = (b ^ 2 * M ^ 3) ^ 2 := by ring
      exact (Nat.pow_le_pow_iff_left (by norm_num)).1 this

/-- Lemma 1.1 in natural numbers (D1) -/
theorem I_structure {b : ℕ} (hb : 64 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ N₁ M : ℕ, Setup b ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ M ∧
      (∀ n, n ∈ Niceness.I b ↔ N₁ ≤ n ∧ n < N₁ + M) ∧
      (∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = (2 * b + 3) / 5 ∧
        Niceness.len b ((N₁ + t) ^ 3) = b - (2 * b + 3) / 5) := by
  obtain ⟨hA, hB, hC, hw2, hw3, hw⟩ := structure_arith b hb h5
  refine I_structure_aux hb (fun n => ⟨lens_of_sum hb h5, fun h => ?_⟩) hA hB hC hw2 hw3 hw
  rw [h.1, h.2, hw]

end Conj10
