import F6A.Arith
import F6A.Params

/-!
# F6A.Expand: the digits of `n²`, `n³` on the used positions
(BLUEPRINT-F6A §4; PROOF-v1 §3, Lemmas 3.1, 3.2, 4.1, with windows 12 and 8 and no margin analysis).
-/

namespace F6A

open Finset Polynomial

/-- the coefficients `A_ι` as natural numbers -/
def AN (k ι : ℕ) : ℕ :=
  (if ι = 0 then 1 else 0) + pp k * HH k ι + pp k ^ 2 * TT k ι - (if ι = ss k then 1 else 0)

/-- the grid part of `p · n`: `G = Σ_{ι ≤ s} A_ι b^((s - ι) m)` -/
def GG (k : ℕ) : ℕ := ∑ ι ∈ range (ss k + 1), AN k ι * 2 ^ (k * ((ss k - ι) * mm k))

/-- the grid polynomial `A(X) = Σ A_ι X^ι` over `ℤ` -/
noncomputable def Apoly (k : ℕ) : ℤ[X] :=
  polyOf (ss k) (Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)))

theorem AN_cast {k : ℕ} (h : Side k) {ι : ℕ} (hι : ι ≤ ss k) :
    (AN k ι : ℤ) = Ac (pp k) (ss k) (hh k) (zz k) (DD k) (fun ι => (TT k ι : ℤ)) ι
      ∧ AN k ι < pp k ^ 3 := by
  sorry

/-- `p n = c* p³ b^(L-3) + G` (PROOF §2, first display) -/
theorem p_root {k : ℕ} (h : Side k) :
    pp k * root k = cstar k * pp k ^ 3 * 2 ^ (k * (LL k - 3)) + GG k := by
  sorry

/-- `G^e = Σ_ν [A^e]_ν B^(e s - ν)`, with nonnegative coefficients summing to `(Σ A_ι)^e ≤ ((s+1) p³)^e` -/
theorem GG_pow {k : ℕ} (h : Side k) (e : ℕ) :
    ((GG k : ℤ) ^ e = ∑ ν ∈ range (e * ss k + 1),
        (Apoly k ^ e).coeff ν * ((2 : ℤ) ^ (k * mm k)) ^ (e * ss k - ν))
      ∧ (∀ ν, 0 ≤ (Apoly k ^ e).coeff ν)
      ∧ ∑ ν ∈ range (e * ss k + 1), (Apoly k ^ e).coeff ν ≤ (((ss k + 1) * pp k ^ 3 : ℕ) : ℤ) ^ e := by
  sorry

/-- **the split of `(p n)³` at a used position** (PROOF Lemma 3.2, first half): `Y = (3s - t) m - r` is the
position above the digit; the part above is `≡ b^r W_t (mod p³)`, the part below is `< b^(Y-1)` -/
theorem cube_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 3 = Z * 2 ^ (k * ((3 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((3 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 3] := by
  sorry

theorem sq_split {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    ∃ Z R : ℕ, (pp k * root k) ^ 2 = Z * 2 ^ (k * ((2 * ss k - t) * mm k - r)) + R
      ∧ R * 2 ^ k < 2 ^ (k * ((2 * ss k - t) * mm k - r))
      ∧ (Z : ℤ) ≡ 2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t [ZMOD (pp k : ℤ) ^ 2] := by
  sorry

/-- the digit as the floor of the orbit value (PROOF Lemma 3.2) -/
theorem cube_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 3 * ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) ((3 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 3) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 3).toNat
          / pp k ^ 3 := by
  sorry

theorem sq_raw {k : ℕ} (h : Side k) {t r : ℕ} (ht : t < 2 * ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) ((2 * ss k - t) * mm k - 1 - r)
      = 2 ^ k * ((2 ^ (k * r) * pre (Apoly k ^ 2) (2 ^ (k * mm k)) t) % (pp k : ℤ) ^ 2).toNat
          / pp k ^ 2 := by
  sorry

/-! ## The five digit formulas (PROOF Lemmas 4.1, 4.3 in lifted form) -/

theorem dig_T0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 0 i r) = fT0 k (i, r) := by
  sorry

theorem dig_T1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 1 i r) = fT1 k (i, r) := by
  sorry

theorem dig_T2 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsC k) :
    Niceness.dig (2 ^ k) (root k ^ 3) (posC k 2 i r) = fT2 k (i, r) := by
  sorry

theorem dig_S0 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 0 i r) = fS0 k (i, r) := by
  sorry

theorem dig_S1 {k : ℕ} (h : Side k) {i r : ℕ} (hi : i < ss k) (hr : r ∈ rowsS k) :
    Niceness.dig (2 ^ k) (root k ^ 2) (posS k 1 i r) = fS1 k (i, r) := by
  sorry

end F6A
