import F12.Defs

/-!
# Digits: the approximation lemma, powers of `b` modulo `m²`, `m³`, two-run numbers, niceness
(BLUEPRINT-F12 §2.1–2.3)
-/

namespace F12

open Finset

/-! ## The digit of a number close to a rational multiple of a power of `b` (D-1) -/

/-- **Digit by approximation.** If `|Q N - Z b^(i+1)| < b^i` and `Q ∤ b Z`, the digit of `N` at
position `i` is `⌊b (Z mod Q) / Q⌋`. -/
theorem dig_of_approx {b Q N i Z : ℕ} (hb : 2 ≤ b) (hQ : 0 < Q) (hZ : ¬ Q ∣ b * Z)
    (h1 : Q * N < Z * b ^ (i + 1) + b ^ i) (h2 : Z * b ^ (i + 1) < Q * N + b ^ i) :
    Niceness.dig b N i = b * (Z % Q) / Q := by
  unfold Niceness.dig
  have hbi : 0 < b ^ i := by positivity
  set g := b * Z / Q with hg
  set r := b * Z % Q with hr
  have hgr : b * Z = Q * g + r := (Nat.div_add_mod _ _).symm
  have hr1 : 1 ≤ r := by
    rcases Nat.eq_zero_or_pos r with h | h
    · exact absurd (Nat.dvd_of_mod_eq_zero h) hZ
    · exact h
  have hrQ : r < Q := Nat.mod_lt _ hQ
  have hZb : Z * b ^ (i + 1) = Q * (g * b ^ i) + r * b ^ i := by
    rw [pow_succ]
    calc Z * (b ^ i * b) = (b * Z) * b ^ i := by ring
      _ = _ := by rw [hgr]; ring
  have hrb : b ^ i ≤ r * b ^ i := Nat.le_mul_of_pos_left _ hr1
  have hrb' : (r + 1) * b ^ i ≤ Q * b ^ i := Nat.mul_le_mul_right _ hrQ
  have hN : N / b ^ i = g := by
    apply Nat.div_eq_of_lt_le
    · have : Q * (g * b ^ i) < Q * N := by rw [hZb] at h2; linarith
      exact (Nat.lt_of_mul_lt_mul_left this).le
    · have : Q * N < Q * ((g + 1) * b ^ i) := by
        rw [hZb] at h1
        calc Q * N < Q * (g * b ^ i) + r * b ^ i + b ^ i := h1
          _ = Q * (g * b ^ i) + (r + 1) * b ^ i := by ring
          _ ≤ Q * (g * b ^ i) + Q * b ^ i := by linarith
          _ = Q * ((g + 1) * b ^ i) := by ring
      exact Nat.lt_of_mul_lt_mul_left this
  rw [hN]
  have hZ' : b * Z = b * (Z % Q) + Q * (b * (Z / Q)) := by
    conv_lhs => rw [← Nat.mod_add_div Z Q]
    ring
  have hlt : b * (Z % Q) / Q < b := by
    rw [Nat.div_lt_iff_lt_mul hQ]
    exact Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ hQ) (by omega)
  rw [hg, hZ', Nat.add_mul_div_left _ _ hQ, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt]

/-! ## Powers of `b = m + 1` modulo `m²` and `m³` -/

/-- `2 C(k, 2) = k (k - 1)` in `ℤ` (leg DIGITS; `Bridge` has its own copy `two_mul_choose_two`). -/
theorem choose_two_mul_two (k : ℕ) : (2 : ℤ) * (k.choose 2 : ℕ) = k * ((k : ℤ) - 1) := by
  induction k with
  | zero => simp
  | succ j ih =>
    rw [Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast
    linear_combination ih

theorem pow_b_mod_sq (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m [MOD m ^ 2] := by
  rw [Nat.modEq_iff_dvd]
  induction k with
  | zero => simp
  | succ k ih =>
    push_cast at ih ⊢
    have : (1 + ((k : ℤ) + 1) * m) - ((m : ℤ) + 1) ^ (k + 1)
        = ((m : ℤ) + 1) * ((1 + (k : ℤ) * m) - ((m : ℤ) + 1) ^ k) - (k : ℤ) * m ^ 2 := by ring
    rw [this]
    exact dvd_sub (dvd_mul_of_dvd_right ih _) (dvd_mul_left _ _)

theorem pow_b_mod_cube (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m + k.choose 2 * m ^ 2 [MOD m ^ 3] := by
  rw [Nat.modEq_iff_dvd]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast at ih ⊢
    have : (1 + ((k : ℤ) + 1) * m + ((k : ℤ) + (k.choose 2 : ℕ)) * m ^ 2) - ((m : ℤ) + 1) ^ (k + 1)
        = ((m : ℤ) + 1) * ((1 + (k : ℤ) * m + (k.choose 2 : ℕ) * m ^ 2) - ((m : ℤ) + 1) ^ k)
          - ((k.choose 2 : ℕ) : ℤ) * m ^ 3 := by ring
    rw [this]
    exact dvd_sub (dvd_mul_of_dvd_right ih _) (dvd_mul_left _ _)

/-- `((k+1) m - 1) b^(k+1) ≡ -1 (mod m²)` -/
theorem inv_pow_sq (m k : ℕ) (hm : 1 ≤ m) :
    (k * m + (m - 1)) * (m + 1) ^ (k + 1) + 1 ≡ 0 [MOD m ^ 2] := by
  have h := pow_b_mod_sq m (k + 1)
  rw [Nat.modEq_iff_dvd] at h ⊢
  obtain ⟨w, hw⟩ := h
  have hm1 : ((m - 1 : ℕ) : ℤ) = m - 1 := by omega
  refine ⟨(((k : ℤ) + 1) * m - 1) * w - ((k : ℤ) + 1) ^ 2, ?_⟩
  push_cast [hm1] at hw ⊢
  linear_combination (((k : ℤ) + 1) * m - 1) * hw

/-- `(m² C(-k-1, 2) + m (-k-1) + 1) b^(k+1) ≡ 1 (mod m³)` -/
theorem inv_pow_cube (m k : ℕ) :
    ((m : ℤ) ^ 2 * ((-(k : ℤ) - 1) * (-(k : ℤ) - 1 - 1) / 2) + m * (-(k : ℤ) - 1) + 1)
      * ((m : ℤ) + 1) ^ (k + 1) ≡ 1 [ZMOD (m : ℤ) ^ 3] := by
  have h := pow_b_mod_cube m (k + 1)
  rw [Nat.modEq_iff_dvd] at h
  rw [Int.modEq_iff_dvd]
  obtain ⟨w, hw⟩ := h
  set c1 := (-(k : ℤ) - 1) * (-(k : ℤ) - 1 - 1) / 2 with hc1
  have h1 : 2 * c1 = (-(k : ℤ) - 1) * (-(k : ℤ) - 1 - 1) := two_mul_choose_int' _
  have h2 := choose_two_mul_two (k + 1)
  set C2 : ℤ := (((k + 1).choose 2 : ℕ) : ℤ) with hC2
  have hsum : c1 + C2 = ((k : ℤ) + 1) ^ 2 := by push_cast at h2; nlinarith
  set A := (m : ℤ) ^ 2 * c1 + m * (-(k : ℤ) - 1) + 1 with hA
  push_cast at hw
  refine ⟨A * w - (((k : ℤ) + 1) * c1 - ((k : ℤ) + 1) * C2 + C2 * m * c1), ?_⟩
  linear_combination A * hw - (m : ℤ) ^ 2 * hsum
where
  two_mul_choose_int' (k : ℤ) : 2 * (k * (k - 1) / 2) = k * (k - 1) :=
    Int.mul_ediv_cancel' (even_iff_two_dvd.mp (Int.even_mul_pred_self k))

/-- `k (k - 1) / 2` is exact in `ℤ`. -/
theorem two_mul_choose_int (k : ℤ) : 2 * (k * (k - 1) / 2) = k * (k - 1) :=
  Int.mul_ediv_cancel' (even_iff_two_dvd.mp (Int.even_mul_pred_self k))

/-! ## Two-run numbers -/

/-- `(b - 1) · ofDigits b [c, …, c] = c (b^v - 1)` (leg DIGITS) -/
theorem ofDigits_replicate_mul (b v c : ℕ) :
    ((b : ℤ) - 1) * ((Nat.ofDigits b (List.replicate v c) : ℕ) : ℤ) = c * ((b : ℤ) ^ v - 1) := by
  induction v with
  | zero => simp
  | succ v ih =>
    rw [List.replicate_succ, Nat.ofDigits_cons]
    push_cast at ih ⊢
    linear_combination (b : ℤ) * ih

/-- the value of a two-run number through `ofDigits` (leg DIGITS) -/
theorem tworun_ofDigits {b n u v a c : ℕ}
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    n = Nat.ofDigits b (List.replicate v c) + b ^ v * Nat.ofDigits b (List.replicate u a) := by
  conv_lhs => rw [← Nat.ofDigits_digits b n, hd]
  rw [Nat.ofDigits_append, List.length_replicate]

/-- `m n = a b^L - (a - c) b^v - c`, `L = u + v` -/
theorem tworun_val {b n u v a c : ℕ} (hb : 2 ≤ b)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - ((a : ℤ) - c) * (b : ℤ) ^ v - c := by
  have hn := tworun_ofDigits hd
  have h1 := ofDigits_replicate_mul b v c
  have h2 := ofDigits_replicate_mul b u a
  rw [hn]
  generalize Nat.ofDigits b (List.replicate v c) = X at h1
  generalize Nat.ofDigits b (List.replicate u a) = Y at h2
  push_cast
  rw [pow_add]
  linear_combination h1 + (b : ℤ) ^ v * h2

theorem tworun_bounds {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    b ^ (u + v - 1) ≤ n ∧ n < b ^ (u + v) := by
  have hlen : (Nat.digits b n).length = u + v := by
    rw [hd, List.length_append, List.length_replicate, List.length_replicate]; ring
  constructor
  · rw [← Nat.lt_digits_length_iff (by omega), hlen]; omega
  · rw [← Nat.digits_length_le_iff (by omega), hlen]

/-- the lowest digit of a two-run number -/
theorem tworun_mod {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c < b) (hv : 1 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : n % b = c := by
  obtain ⟨v, rfl⟩ : ∃ w, v = w + 1 := ⟨v - 1, by omega⟩
  rw [← Nat.ofDigits_digits b n, hd, List.replicate_succ, List.cons_append, Nat.ofDigits_cons,
    Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hc]

/-- the two lowest digits of a two-run number -/
theorem tworun_mod_sq {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c < b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : n % b ^ 2 = c * (b + 1) := by
  obtain ⟨v, rfl⟩ : ∃ w, v = w + 2 := ⟨v - 2, by omega⟩
  rw [← Nat.ofDigits_digits b n, hd, List.replicate_succ, List.replicate_succ, List.cons_append,
    List.cons_append, Nat.ofDigits_cons, Nat.ofDigits_cons]
  have hlt : c * (b + 1) < b ^ 2 := by
    have : c + 1 ≤ b := hc
    nlinarith
  rw [show c + b * (c + b * Nat.ofDigits b (List.replicate v c ++ List.replicate u a))
      = c * (b + 1) + b ^ 2 * Nat.ofDigits b (List.replicate v c ++ List.replicate u a) by ring,
    Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt]

/-! ## Lengths of the square and the cube -/

theorem len_sq_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    2 * L - 1 ≤ Niceness.len b (n ^ 2) := by
  unfold Niceness.len
  have : 2 * L - 2 < (Nat.digits b (n ^ 2)).length := by
    rw [Nat.lt_digits_length_iff (by omega)]
    rw [show 2 * L - 2 = (L - 1) * 2 by omega, pow_mul]
    exact Nat.pow_le_pow_left h1 2
  omega

theorem len_sq_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 2) ≤ 2 * L := by
  unfold Niceness.len
  rw [Nat.digits_length_le_iff (by omega), show 2 * L = L * 2 by ring, pow_mul]
  exact Nat.pow_lt_pow_left h2 (by norm_num)

theorem len_cu_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    3 * L - 2 ≤ Niceness.len b (n ^ 3) := by
  unfold Niceness.len
  have : 3 * L - 3 < (Nat.digits b (n ^ 3)).length := by
    rw [Nat.lt_digits_length_iff (by omega)]
    rw [show 3 * L - 3 = (L - 1) * 3 by omega, pow_mul]
    exact Nat.pow_le_pow_left h1 3
  omega

theorem len_cu_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 3) ≤ 3 * L := by
  unfold Niceness.len
  rw [Nat.digits_length_le_iff (by omega), show 3 * L = L * 3 by ring, pow_mul]
  exact Nat.pow_lt_pow_left h2 (by norm_num)

/-- a nonzero digit sits below the length -/
theorem lt_len_of_dig_ne_zero {b N i : ℕ} (hb : 2 ≤ b) (h : Niceness.dig b N i ≠ 0) :
    i < Niceness.len b N := by
  unfold Niceness.len
  rw [Nat.lt_digits_length_iff (by omega)]
  by_contra hlt
  apply h
  unfold Niceness.dig
  rw [Nat.div_eq_of_lt (by omega), Nat.zero_mod]

/-! ## What niceness gives -/

/-- a digit inside the length is the corresponding entry of `Nat.digits` (leg DIGITS) -/
theorem dig_eq_getElem {b N i : ℕ} (hb : 2 ≤ b) (hi : i < Niceness.len b N) :
    Niceness.dig b N i = (Nat.digits b N)[i]'hi := by
  unfold Niceness.dig
  rw [← Nat.getD_digits N i hb]
  exact List.getD_eq_getElem _ _ hi

/-- the word of a nice number has no repeated letter (leg DIGITS) -/
theorem nice_nodup {b n : ℕ} (h : Niceness.Nice b n) :
    (Nat.digits b (n ^ 2)).Nodup ∧ (Nat.digits b (n ^ 3)).Nodup ∧
      ∀ x ∈ Nat.digits b (n ^ 2), ∀ y ∈ Nat.digits b (n ^ 3), x ≠ y := by
  have h' : (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Nodup :=
    (List.Perm.nodup_iff h).mpr List.nodup_range
  exact List.nodup_append.mp h'

theorem nice_len {b n : ℕ} (h : Niceness.Nice b n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b := by
  have := List.Perm.length_eq h
  unfold Niceness.word at this
  rw [List.length_append, List.length_range] at this
  exact this

/-- a digit of the square is not a digit of the cube -/
theorem nice_cross {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 2)) (hj : j < Niceness.len b (n ^ 3)) :
    Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 3) j := by
  rw [dig_eq_getElem hb hi, dig_eq_getElem hb hj]
  exact (nice_nodup h).2.2 _ (List.getElem_mem _) _ (List.getElem_mem _)

theorem nice_sq_inj {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 2)) (hj : j < Niceness.len b (n ^ 2)) (hij : i ≠ j) :
    Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 2) j := by
  rw [dig_eq_getElem hb hi, dig_eq_getElem hb hj]
  intro he
  exact hij ((List.Nodup.getElem_inj_iff (nice_nodup h).1).mp he)

theorem nice_cu_inj {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 3)) (hj : j < Niceness.len b (n ^ 3)) (hij : i ≠ j) :
    Niceness.dig b (n ^ 3) i ≠ Niceness.dig b (n ^ 3) j := by
  rw [dig_eq_getElem hb hi, dig_eq_getElem hb hj]
  intro he
  exact hij ((List.Nodup.getElem_inj_iff (nice_nodup h).2.1).mp he)

/-- a nice number with `L` digits has `b ≤ 5 L` -/
theorem nice_five {b n L : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n) (h2 : n < b ^ L) : b ≤ 5 * L := by
  have := nice_len h
  have h2' := len_sq_le hb h2
  have h3' := len_cu_le hb h2
  omega

end F12
