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
  sorry

/-! ## Powers of `b = m + 1` modulo `m²` and `m³` -/

theorem pow_b_mod_sq (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m [MOD m ^ 2] := by
  sorry

theorem pow_b_mod_cube (m k : ℕ) : (m + 1) ^ k ≡ 1 + k * m + k.choose 2 * m ^ 2 [MOD m ^ 3] := by
  sorry

/-- `((k+1) m - 1) b^(k+1) ≡ -1 (mod m²)` -/
theorem inv_pow_sq (m k : ℕ) (hm : 1 ≤ m) :
    (k * m + (m - 1)) * (m + 1) ^ (k + 1) + 1 ≡ 0 [MOD m ^ 2] := by
  sorry

/-- `(m² C(-k-1, 2) + m (-k-1) + 1) b^(k+1) ≡ 1 (mod m³)` -/
theorem inv_pow_cube (m k : ℕ) :
    ((m : ℤ) ^ 2 * ((-(k : ℤ) - 1) * (-(k : ℤ) - 1 - 1) / 2) + m * (-(k : ℤ) - 1) + 1)
      * ((m : ℤ) + 1) ^ (k + 1) ≡ 1 [ZMOD (m : ℤ) ^ 3] := by
  sorry

/-- `k (k - 1) / 2` is exact in `ℤ`. -/
theorem two_mul_choose_int (k : ℤ) : 2 * (k * (k - 1) / 2) = k * (k - 1) := by
  sorry

/-! ## Two-run numbers -/

/-- `m n = a b^L - (a - c) b^v - c`, `L = u + v` -/
theorem tworun_val {b n u v a c : ℕ} (hb : 2 ≤ b)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - ((a : ℤ) - c) * (b : ℤ) ^ v - c := by
  sorry

theorem tworun_bounds {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    b ^ (u + v - 1) ≤ n ∧ n < b ^ (u + v) := by
  sorry

/-- the lowest digit of a two-run number -/
theorem tworun_mod {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c < b) (hv : 1 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : n % b = c := by
  sorry

/-- the two lowest digits of a two-run number -/
theorem tworun_mod_sq {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c < b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : n % b ^ 2 = c * (b + 1) := by
  sorry

/-! ## Lengths of the square and the cube -/

theorem len_sq_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    2 * L - 1 ≤ Niceness.len b (n ^ 2) := by
  sorry

theorem len_sq_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 2) ≤ 2 * L := by
  sorry

theorem len_cu_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    3 * L - 2 ≤ Niceness.len b (n ^ 3) := by
  sorry

theorem len_cu_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 3) ≤ 3 * L := by
  sorry

/-- a nonzero digit sits below the length -/
theorem lt_len_of_dig_ne_zero {b N i : ℕ} (hb : 2 ≤ b) (h : Niceness.dig b N i ≠ 0) :
    i < Niceness.len b N := by
  sorry

/-! ## What niceness gives -/

theorem nice_len {b n : ℕ} (h : Niceness.Nice b n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b := by
  sorry

/-- a digit of the square is not a digit of the cube -/
theorem nice_cross {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 2)) (hj : j < Niceness.len b (n ^ 3)) :
    Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 3) j := by
  sorry

theorem nice_sq_inj {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 2)) (hj : j < Niceness.len b (n ^ 2)) (hij : i ≠ j) :
    Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 2) j := by
  sorry

theorem nice_cu_inj {b n i j : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n)
    (hi : i < Niceness.len b (n ^ 3)) (hj : j < Niceness.len b (n ^ 3)) (hij : i ≠ j) :
    Niceness.dig b (n ^ 3) i ≠ Niceness.dig b (n ^ 3) j := by
  sorry

/-- a nice number with `L` digits has `b ≤ 5 L` -/
theorem nice_five {b n L : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n) (h2 : n < b ^ L) : b ≤ 5 * L := by
  have := nice_len h
  have h2' := len_sq_le hb h2
  have h3' := len_cu_le hb h2
  omega

end F12
