import F6A.Expand

/-!
# F6A.Length: `root k ∈ I (2^k)` and the used positions are digits
(BLUEPRINT-F6A §1.2; PROOF-v1 Lemma 1.2). `len_eq`, `mem_I` are copied from `LEAN610/conj6/Conj6/Bridge.lean`.
-/

namespace F6A

open Finset

/-- digit length from two inequalities (conj6 `Bridge.len_eq`) -/
theorem len_eq {b x ℓ : ℕ} (hb : 2 ≤ b) (h1 : b ^ ℓ ≤ b * x) (h2 : x < b ^ ℓ) :
    Niceness.len b x = ℓ := by
  have hx : x ≠ 0 := by
    rintro rfl
    have : 0 < b ^ ℓ := pow_pos (by omega) ℓ
    omega
  have hℓ : ℓ ≠ 0 := by
    rintro rfl
    simp at h2
    exact hx h2
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hℓ
  unfold Niceness.len
  rw [Nat.length_digits b x (by omega) hx]
  have hlog : Nat.log b x = k := by
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · rw [pow_succ, mul_comm] at h1
      exact Nat.le_of_mul_le_mul_left h1 (by omega)
    · exact h2
  rw [hlog]

/-- the range in `I b` loses nothing (conj6 `Bridge.mem_I`) -/
theorem mem_I {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    n ∈ Niceness.I b := by
  unfold Niceness.I Niceness.lengthRoots
  rw [Finset.mem_filter, Finset.mem_range]
  refine ⟨?_, h⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact pow_pos (by omega) _
  · have key : ∀ e : ℕ, e * (Niceness.len b n - 1) + 1 ≤ Niceness.len b (n ^ e) := by
      intro e
      unfold Niceness.len
      rw [Nat.length_digits b n (by omega) hn.ne',
        Nat.length_digits b (n ^ e) (by omega) (pow_ne_zero e hn.ne'), Nat.add_sub_cancel]
      have hpow : b ^ (e * Nat.log b n) ≤ n ^ e := by
        rw [mul_comm, pow_mul]; exact Nat.pow_le_pow_left (Nat.pow_log_le_self b hn.ne') e
      have := Nat.le_log_of_pow_le (by omega : 1 < b) hpow
      omega
    have h1 := key 2
    have h2 := key 3
    have hpos : 0 < Niceness.len b n := by
      unfold Niceness.len
      rw [Nat.length_digits b n (by omega) hn.ne']; omega
    have hlt : n < b ^ Niceness.len b n := Nat.lt_base_pow_length_digits (by omega)
    calc n < b ^ Niceness.len b n := hlt
      _ ≤ b ^ Niceness.rootBound b 2 3 :=
          Nat.pow_le_pow_right (by omega) (by unfold Niceness.rootBound; omega)

/-- `Σ_{j ≤ n} B^j + 1 ≤ 2 B^n` for `B ≥ 2` (auxiliary, leg L) -/
theorem ln_geom {B : ℕ} (hB : 2 ≤ B) (n : ℕ) : (∑ j ∈ range (n + 1), B ^ j) + 1 ≤ 2 * B ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    have : 2 * B ^ n ≤ B ^ (n + 1) :=
      calc 2 * B ^ n ≤ B * B ^ n := Nat.mul_le_mul_right _ hB
        _ = B ^ (n + 1) := by ring
    omega

/-- `G < 2 p³ b^E` (auxiliary, leg L) -/
theorem ln_GG_lt {k : ℕ} (h : Side k) : GG k < 2 * pp k ^ 3 * 2 ^ (k * EE k) := by
  have hp := ex_pp_ge h
  have hm := mm_pos k
  have hk := h.k12
  have hB2 : 2 ≤ 2 ^ (k * mm k) :=
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (k * mm k) := Nat.pow_le_pow_right (by norm_num) (Nat.mul_pos (by omega) hm)
  have hterm : ∀ ι ∈ range (ss k + 1),
      AN k ι * 2 ^ (k * ((ss k - ι) * mm k)) ≤ pp k ^ 3 * (2 ^ (k * mm k)) ^ (ss k - ι) := by
    intro ι hι
    have hι' : ι ≤ ss k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hι)
    have := (AN_cast h hι').2
    rw [← pow_mul, show k * mm k * (ss k - ι) = k * ((ss k - ι) * mm k) by ring]
    exact Nat.mul_le_mul_right _ this.le
  have hsum : GG k ≤ pp k ^ 3 * ∑ ι ∈ range (ss k + 1), (2 ^ (k * mm k)) ^ (ss k - ι) := by
    unfold GG; rw [Finset.mul_sum]; exact Finset.sum_le_sum hterm
  have hrefl : ∑ ι ∈ range (ss k + 1), (2 ^ (k * mm k)) ^ (ss k - ι)
      = ∑ j ∈ range (ss k + 1), (2 ^ (k * mm k)) ^ j := by
    have := Finset.sum_range_reflect (fun j => (2 ^ (k * mm k)) ^ j) (ss k + 1)
    simpa using this
  have hgeom := ln_geom hB2 (ss k)
  have hE : (2 ^ (k * mm k)) ^ ss k = 2 ^ (k * EE k) := by
    rw [← pow_mul]; unfold EE; ring_nf
  rw [hrefl] at hsum
  rw [hE] at hgeom
  generalize ∑ j ∈ range (ss k + 1), (2 ^ (k * mm k)) ^ j = S at hsum hgeom
  have hp3 : 0 < pp k ^ 3 := by positivity
  calc GG k ≤ pp k ^ 3 * S := hsum
    _ < pp k ^ 3 * (S + 1) := Nat.mul_lt_mul_of_pos_left (by omega) hp3
    _ ≤ pp k ^ 3 * (2 * 2 ^ (k * EE k)) := Nat.mul_le_mul_left _ hgeom
    _ = 2 * pp k ^ 3 * 2 ^ (k * EE k) := by ring

/-- the size of the root: `c* p² b^(L-3) ≤ n < (c* + 2) p² b^(L-3)` (PROOF Lemma 1.2, first lines) -/
theorem root_bounds {k : ℕ} (h : Side k) :
    cstar k * pp k ^ 2 * 2 ^ (k * (LL k - 3)) ≤ root k
      ∧ root k < (cstar k + 2) * pp k ^ 2 * 2 ^ (k * (LL k - 3)) := by
  have hp : 0 < pp k := by have := ex_pp_ge h; omega
  have hroot := p_root h
  have hG := ln_GG_lt h
  have hEX : 2 ^ (k * EE k) ≤ 2 ^ (k * (LL k - 3)) :=
    Nat.pow_le_pow_right (by norm_num) (Nat.mul_le_mul_left _ (by have := h.oE; omega))
  generalize 2 ^ (k * (LL k - 3)) = X at hroot hEX ⊢
  constructor
  · have e : pp k * (cstar k * pp k ^ 2 * X) = cstar k * pp k ^ 3 * X := by ring
    have : pp k * (cstar k * pp k ^ 2 * X) ≤ pp k * root k := by rw [e, hroot]; omega
    exact Nat.le_of_mul_le_mul_left this hp
  · have h2 : 2 * pp k ^ 3 * 2 ^ (k * EE k) ≤ 2 * pp k ^ 3 * X := Nat.mul_le_mul_left _ hEX
    have e2 : pp k * ((cstar k + 2) * pp k ^ 2 * X) = cstar k * pp k ^ 3 * X + 2 * pp k ^ 3 * X := by
      ring
    have : pp k * root k < pp k * ((cstar k + 2) * pp k ^ 2 * X) := by rw [e2, hroot]; omega
    exact Nat.lt_of_mul_lt_mul_left this

/-- the length of `n^e` from the bounds on `n` (auxiliary, leg L) -/
theorem ln_len_pow {b p c n M e ℓ : ℕ} (hb : 2 ≤ b) (he : e ≠ 0)
    (hlo : c * p ^ 2 * b ^ M ≤ n) (hhi : n < (c + 2) * p ^ 2 * b ^ M)
    (h1 : b ^ ℓ ≤ b * (c * p ^ 2) ^ e) (h2 : ((c + 2) * p ^ 2) ^ e ≤ b ^ ℓ) :
    Niceness.len b (n ^ e) = e * M + ℓ := by
  apply len_eq hb
  · calc b ^ (e * M + ℓ) = b ^ ℓ * (b ^ M) ^ e := by ring
      _ ≤ b * (c * p ^ 2) ^ e * (b ^ M) ^ e := Nat.mul_le_mul_right _ h1
      _ = b * (c * p ^ 2 * b ^ M) ^ e := by ring
      _ ≤ b * n ^ e := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hlo e)
  · calc n ^ e < ((c + 2) * p ^ 2 * b ^ M) ^ e := Nat.pow_lt_pow_left hhi he
      _ = ((c + 2) * p ^ 2) ^ e * (b ^ M) ^ e := by rw [mul_pow]
      _ ≤ b ^ ℓ * (b ^ M) ^ e := Nat.mul_le_mul_right _ h2
      _ = b ^ (e * M + ℓ) := by ring

/-- upper head bound (auxiliary, leg L) -/
theorem ln_upper {b p c' e u : ℕ} (hp : p ≤ b) (hc : c' ^ e ≤ b ^ u) :
    (c' * p ^ 2) ^ e ≤ b ^ (u + 2 * e) :=
  calc (c' * p ^ 2) ^ e = c' ^ e * (p ^ e) ^ 2 := by ring
    _ ≤ b ^ u * (b ^ e) ^ 2 := Nat.mul_le_mul hc (Nat.pow_le_pow_left (Nat.pow_le_pow_left hp e) 2)
    _ = b ^ (u + 2 * e) := by ring

/-- lower head bound (auxiliary, leg L) -/
theorem ln_lower {b x u : ℕ} (h : b ^ u ≤ x) : b ^ (u + 1) ≤ b * x :=
  calc b ^ (u + 1) = b * b ^ u := by ring
    _ ≤ b * x := Nat.mul_le_mul_left _ h

/-- the two lengths, by residue of `k` modulo 4 -/
theorem root_lens {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Niceness.len (2 ^ k) (root k ^ 2) = (if k % 4 = 2 then 2 * LL k else 2 * LL k - 1)
      ∧ Niceness.len (2 ^ k) (root k ^ 3) = (if k % 4 = 1 then 3 * LL k - 2 else 3 * LL k - 1) := by
  have hbp := pp_succ k
  have hp := ex_pp_ge h
  obtain ⟨hlo, hhi⟩ := root_bounds h
  have hL := h.oE
  have hk4 := h.h4
  rw [pow_mul] at hlo hhi
  have e7 : 2 ^ (7 * k) = (2 ^ k) ^ 7 := by rw [mul_comm, pow_mul]
  have e5 : 2 ^ (5 * k) = (2 ^ k) ^ 5 := by rw [mul_comm, pow_mul]
  have e2 : 2 ^ (2 * k) = (2 ^ k) ^ 2 := by rw [mul_comm, pow_mul]
  unfold HeadOK at hh
  rw [e7, e5, e2] at hh
  generalize 2 ^ k = b at hbp hlo hhi hh ⊢
  generalize pp k = p at hbp hp hlo hhi hh ⊢
  generalize cstar k = c at hlo hhi hh ⊢
  generalize hM : LL k - 3 = M at hlo hhi
  have hb2 : 2 ≤ b := by omega
  have hpb : p ≤ b := by omega
  have hsq : b ^ 2 ≤ 2 * p ^ 2 := by
    have : b = p + 1 := by omega
    subst this; nlinarith
  have hcp_of : 2 ≤ c → b ^ 2 ≤ c * p ^ 2 := fun hc =>
    le_trans hsq (Nat.mul_le_mul_right _ hc)
  -- `c ≥ 2` from `b⁷ ≤ c³ p⁶`
  have hc_of : b ^ 7 ≤ c ^ 3 * p ^ 6 → 2 ≤ c := by
    intro h7
    by_contra hc
    have hc1 : c ^ 3 ≤ 1 := by
      have : c ≤ 1 := by omega
      calc c ^ 3 ≤ 1 ^ 3 := Nat.pow_le_pow_left this 3
        _ = 1 := by norm_num
    have hp6 : p ^ 6 ≤ b ^ 6 := Nat.pow_le_pow_left hpb 6
    have hb6 : b ^ 6 < b ^ 7 := Nat.pow_lt_pow_right (by omega) (by norm_num)
    have : c ^ 3 * p ^ 6 ≤ p ^ 6 := by
      calc c ^ 3 * p ^ 6 ≤ 1 * p ^ 6 := Nat.mul_le_mul_right _ hc1
        _ = p ^ 6 := by ring
    omega
  -- the square with offset 5 / 6 and the cube with offset 7 / 8
  have sq5 : 2 ≤ c → (c + 2) ^ 2 ≤ b ^ 1 → Niceness.len b (root k ^ 2) = 2 * M + 5 := by
    intro hc hu
    apply ln_len_pow hb2 (by norm_num) hlo hhi
    · have h4 : b ^ 4 ≤ (c * p ^ 2) ^ 2 := by
        calc b ^ 4 = (b ^ 2) ^ 2 := by ring
          _ ≤ (c * p ^ 2) ^ 2 := Nat.pow_le_pow_left (hcp_of hc) 2
      exact ln_lower h4
    · exact (ln_upper hpb hu).trans (le_of_eq (by norm_num))
  have sq6 : b ^ 5 ≤ c ^ 2 * p ^ 4 → (c + 2) ^ 2 ≤ b ^ 2 →
      Niceness.len b (root k ^ 2) = 2 * M + 6 := by
    intro hl hu
    apply ln_len_pow hb2 (by norm_num) hlo hhi
    · exact ln_lower (hl.trans (le_of_eq (by ring)))
    · exact (ln_upper hpb hu).trans (le_of_eq (by norm_num))
  have cu7 : 2 ≤ c → (c + 2) ^ 3 ≤ b ^ 1 → Niceness.len b (root k ^ 3) = 3 * M + 7 := by
    intro hc hu
    apply ln_len_pow hb2 (by norm_num) hlo hhi
    · have h6 : b ^ 6 ≤ (c * p ^ 2) ^ 3 := by
        calc b ^ 6 = (b ^ 2) ^ 3 := by ring
          _ ≤ (c * p ^ 2) ^ 3 := Nat.pow_le_pow_left (hcp_of hc) 3
      exact ln_lower h6
    · exact (ln_upper hpb hu).trans (le_of_eq (by norm_num))
  have cu8 : b ^ 7 ≤ c ^ 3 * p ^ 6 → (c + 2) ^ 3 ≤ b ^ 2 →
      Niceness.len b (root k ^ 3) = 3 * M + 8 := by
    intro hl hu
    apply ln_len_pow hb2 (by norm_num) hlo hhi
    · exact ln_lower (hl.trans (le_of_eq (by ring)))
    · exact (ln_upper hpb hu).trans (le_of_eq (by norm_num))
  have hr : k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases hr with h1 | h2 | h3
  · rw [if_pos h1] at hh
    obtain ⟨hc, hu⟩ := hh
    have hu2 : (c + 2) ^ 2 ≤ b ^ 1 := by
      rw [pow_one]; exact (Nat.pow_le_pow_right (by omega) (by norm_num)).trans hu
    rw [if_neg (by omega), if_pos h1, sq5 hc hu2, cu7 hc (by rw [pow_one]; exact hu)]
    omega
  · rw [if_neg (by omega), if_neg (by omega)] at hh
    obtain ⟨hl5, hu1, hl7, hu3⟩ := hh
    rw [if_pos h2, if_neg (by omega), sq6 hl5 (Nat.pow_le_pow_left hu1 2), cu8 hl7 hu3]
    omega
  · rw [if_neg (by omega), if_pos h3] at hh
    obtain ⟨hu2, hl7, hu3⟩ := hh
    rw [if_neg (by omega), if_neg (by omega), sq5 (hc_of hl7) (by rw [pow_one]; exact hu2), cu8 hl7 hu3]
    omega

theorem root_len {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k := by
  obtain ⟨l2, l3⟩ := root_lens h hh
  rw [l2, l3]
  have hm5 := pow2_mod5 k
  have hL := h.oE
  have hk4 := h.h4
  unfold LL at hL ⊢
  have hr : k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases hr with hr | hr | hr
  · rw [hr] at hm5; norm_num at hm5
    rw [if_neg (by omega), if_pos hr]; omega
  · rw [hr] at hm5; norm_num at hm5
    rw [if_pos hr, if_neg (by omega)]; omega
  · rw [hr] at hm5; norm_num at hm5
    rw [if_neg (by omega), if_neg (by omega)]; omega

/-- every used position is below the length -/
theorem pos_lt {k : ℕ} (h : Side k) (hh : HeadOK k) {i r : ℕ} (hi : i < ss k) (hr : r < mm k) :
    (∀ a, a < 3 → posC k a i r < Niceness.len (2 ^ k) (root k ^ 3))
      ∧ ∀ a, a < 2 → posS k a i r < Niceness.len (2 ^ k) (root k ^ 2) := by
  obtain ⟨l2, l3⟩ := root_lens h hh
  have hL := h.oE
  have h2 : 2 * LL k - 1 ≤ Niceness.len (2 ^ k) (root k ^ 2) := by
    rw [l2]; split_ifs <;> omega
  have h3 : 3 * LL k - 2 ≤ Niceness.len (2 ^ k) (root k ^ 3) := by
    rw [l3]; split_ifs <;> omega
  constructor
  · intro a _
    have hY : (3 * ss k - (a * ss k + i)) * mm k ≤ 3 * EE k :=
      calc (3 * ss k - (a * ss k + i)) * mm k ≤ 3 * ss k * mm k :=
            Nat.mul_le_mul_right _ (Nat.sub_le _ _)
        _ = 3 * EE k := by unfold EE; ring
    unfold posC
    omega
  · intro a _
    have hY : (2 * ss k - (a * ss k + i)) * mm k ≤ 2 * EE k :=
      calc (2 * ss k - (a * ss k + i)) * mm k ≤ 2 * ss k * mm k :=
            Nat.mul_le_mul_right _ (Nat.sub_le _ _)
        _ = 2 * EE k := by unfold EE; ring
    unfold posS
    omega

end F6A
