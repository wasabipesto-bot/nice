import F6A.Defs

/-!
# F6A.Arith: generic lemmas (no parameter of the root)
(BLUEPRINT-F6A §4.1, §4.3, §6.1–6.3). `dig_of_approx`, `pow_b_mod_sq`, `pow_b_mod_cube` are copied with their
proofs from `F12/conj12p/F12/Digits.lean` (reuse decided in BLUEPRINT-F6A §8.2).
-/

namespace F6A

open Finset

/-! ## Reused from F12 (proved) -/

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

/-! ## The digit of an orbit value -/

/-- **Cube floor.** If `x < p³` and `x ≡ l + p² y (mod p³)` with `l < p²`, then
`⌊b x / p³⌋ = (y mod p) + [p³ ≤ p² (y mod p) + (p + 1) l]`, `b = p + 1`. -/
theorem cube_floor {p x l : ℕ} {y : ℤ} (hp : 2 ≤ p) (hx : x < p ^ 3) (hl : l < p ^ 2)
    (h : (x : ℤ) ≡ l + (p : ℤ) ^ 2 * y [ZMOD (p : ℤ) ^ 3]) :
    (p + 1) * x / p ^ 3 = cdig p y l := by
  sorry

/-- **Square floor.** -/
theorem sq_floor {p x l : ℕ} {y : ℤ} (hp : 2 ≤ p) (hx : x < p ^ 2) (hl : l < p)
    (h : (x : ℤ) ≡ l + (p : ℤ) * y [ZMOD (p : ℤ) ^ 2]) :
    (p + 1) * x / p ^ 2 = sdig p y l := by
  sorry

/-- with the same `l`, equal cube digits have equal `y mod p` (the carry is monotone) -/
theorem cdig_inj {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l : ℕ} (h : cdig p y l = cdig p y' l) :
    y ≡ y' [ZMOD p] := by
  sorry

theorem sdig_inj {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l : ℕ} (h : sdig p y l = sdig p y' l) :
    y ≡ y' [ZMOD p] := by
  sorry

/-- equal cube digits: the `y` differ by `-1`, `0` or `1` modulo `p`; when they differ, the larger
`y mod p` is the one without carry -/
theorem cdig_near {p : ℕ} (hp : 1 ≤ p) {y y' : ℤ} {l l' : ℕ} (h : cdig p y l = cdig p y' l') :
    y ≡ y' [ZMOD p] ∨ ((y % p).toNat = (y' % p).toNat + 1 ∧ cdig p y l = (y % p).toNat)
      ∨ ((y' % p).toNat = (y % p).toNat + 1 ∧ cdig p y' l' = (y' % p).toNat) := by
  sorry

theorem cdig_nocarry {p : ℕ} {y : ℤ} {l : ℕ} (h : p ^ 2 * (y % p).toNat + (p + 1) * l < p ^ 3) :
    cdig p y l = (y % p).toNat := by
  sorry

theorem cdig_lt {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) : cdig p y l ≤ p := by
  sorry

theorem cdig_phase {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) :
    ∃ c : ℤ, 0 ≤ c ∧ c ≤ 1 ∧ 3 * (cdig p y l : ℤ) ≡ 3 * y + 3 * c [ZMOD p] := by
  sorry

theorem sdig_phase {p : ℕ} (hp : 1 ≤ p) (y : ℤ) (l : ℕ) :
    ∃ c : ℤ, 0 ≤ c ∧ c ≤ 1 ∧ 3 * (sdig p y l : ℤ) ≡ 3 * y + 3 * c [ZMOD p] := by
  sorry

/-- for `l = p - 1` the carry is `1` unless `y ≡ 0`: `3 · sdig ≡ 3 y + 3` or the digit is `0` -/
theorem sdig_top {p : ℕ} (hp : 2 ≤ p) (y : ℤ) :
    sdig p y (p - 1) = (if (y % p).toNat = 0 then 0 else (y % p).toNat + 1) := by
  sorry

/-! ## Separation by phase, and counting by phase -/

/-- two digits whose tripled values are congruent to different integers less than `p` apart differ -/
theorem phase_sep {p : ℕ} {d d' : ℕ} {Φ Φ' : ℤ} (h : 3 * (d : ℤ) ≡ Φ [ZMOD p])
    (h' : 3 * (d' : ℤ) ≡ Φ' [ZMOD p]) (hlt : Φ < Φ') (hp : Φ' < Φ + p) : d ≠ d' := by
  sorry

/-- at most `3 L` indices have their phase in an interval of `L` integers, when `y` is injective mod `p`
and `Φ ≡ 3 y` -/
theorem card_phase_le {α : Type*} [DecidableEq α] {p : ℕ} (hp : 1 ≤ p) (S : Finset α) (y Φ : α → ℤ)
    (hinj : ∀ x ∈ S, ∀ x' ∈ S, y x ≡ y x' [ZMOD p] → x = x')
    (hΦ : ∀ x ∈ S, 3 * y x ≡ Φ x [ZMOD p]) (u : ℤ) (L : ℕ) :
    (S.filter (fun x => u ≤ Φ x ∧ Φ x < u + L)).card ≤ 3 * L := by
  sorry

/-! ## Splitting a sum of terms `c ν · b ^ π ν` at a position -/

/-- the terms at positions `≥ Y` are a multiple of `b ^ Y`; the others, all at least `w + 1` below `Y`,
add up to at most `b ^ (Y - w - 1)` times the sum of the coefficients -/
theorem split_sum {b : ℕ} (hb : 2 ≤ b) (n : ℕ) (c π : ℕ → ℕ) (Y w : ℕ)
    (hπ : ∀ ν < n, Y ≤ π ν ∨ π ν + w < Y) :
    ∃ R : ℕ, ∑ ν ∈ range n, c ν * b ^ π ν
        = b ^ Y * (∑ ν ∈ (range n).filter (fun ν => Y ≤ π ν), c ν * b ^ (π ν - Y)) + R
      ∧ R * b ^ (w + 1) ≤ b ^ Y * ∑ ν ∈ range n, c ν := by
  sorry

/-- the window rule: positions `π0 + j m` (all `j`) are `≥ Y` or more than `w` below `Y = M m - r` -/
theorem window {m r w : ℕ} (M π0 : ℕ) (hg : (r + π0) % m + w < m) (hM : r ≤ M * m) (j : ℕ) :
    M * m - r ≤ π0 + j * m ∨ π0 + j * m + w < M * m - r := by
  sorry

end F6A
