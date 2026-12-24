import F12S.Remaining10
import UpperRow
import FourThree
import Shifts

/-!
# F12S.C38C45C46: the fields `c12_38`, `c12_46r`, `c12_45r` from six other fields, and `c12_65b` from `Ordinary`

`c12_65b_of_ordinary` concludes the type of the field `c12_65b` exactly as in `Remaining10` from the narrower
hypothesis `Lumen.UnitPairs.Ordinary` (C12.65 (b) without its two enlarged ranges), by `Lumen.UnitPairs.c12_65b`
(pull request 142, `Lumen/Shifts.lean`).
`c12_38_of_six`, `c12_46r_of_six` and `c12_45r_of_six` take the six hypotheses `c12_64`, `c12_65b`, `c12_67`,
`c12_68`, `c12_69`, `c12_63i` with their types exactly as in `Remaining10`, and conclude the type of the field `c12_38`
(the row 4·3^j, j ≥ 14), resp. `c12_46r`, `c12_45r` (the mixed powers 2^i·3^j), exactly as in `Remaining10` (all
texts cut from `F12S/Remaining10.lean` by `int-tools/gen_remaining11.py`). Each proof is the contributed theorem
applied to the anonymous constructor of `Lumen.Dyadic.Given`: `Lumen.FourThree.c12_38` (pull request 140,
`Lumen/FourThree.lean`, with the generated `Generated/OddCert.lean`), `Lumen.Mixed.c12_46r`, `Lumen.Mixed.c12_45r`
(pull request 138, `Lumen/UpperRow.lean`, with the generated `Generated/MixedLedger.lean`). The contributed files
were checked by two AI referees each (`contrib-checks/pr138/`, `pr140/`, `pr142/`) and read by no person; the two
generated files are ours (referees' own generators, beside them in `Generated/`).
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- the field `c12_65b` (C12.65 (b)) from its ordinary cases, by `Lumen.UnitPairs.c12_65b` (pull request 142) -/
theorem c12_65b_of_ordinary (h : Lumen.UnitPairs.Ordinary)
    : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
      Z ∈ ([1, -1, 2, -2] : List ℤ) →
      ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
       (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
      ¬ Long (m + 1) x :=
  Lumen.UnitPairs.c12_65b h

/-- the field `c12_38` (C12.38) from the six fields, by `Lumen.FourThree.c12_38` (pull request 140) -/
theorem c12_38_of_six
    (c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
      (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
          (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
      (21 ≤ t0 m x →
        (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
        (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64)))
    (c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
      Z ∈ ([1, -1, 2, -2] : List ℤ) →
      ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
       (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
      ¬ Long (m + 1) x)
    (c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
        (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ))
    (c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
      Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
      InTable (gN m x) (dN m x) Q u.natAbs)
    (c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
      1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
      (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU)
    (c12_63i : ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT)
    : ∀ j, 14 ≤ j → NoTwoRun (4 * 3 ^ j + 1) :=
  Lumen.FourThree.c12_38 ⟨c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i⟩

/-- the field `c12_46r` (C12.46, restricted) from the six fields, by `Lumen.Mixed.c12_46r` (pull request 138) -/
theorem c12_46r_of_six
    (c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
      (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
          (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
      (21 ≤ t0 m x →
        (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
        (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64)))
    (c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
      Z ∈ ([1, -1, 2, -2] : List ℤ) →
      ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
       (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
      ¬ Long (m + 1) x)
    (c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
        (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ))
    (c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
      Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
      InTable (gN m x) (dN m x) Q u.natAbs)
    (c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
      1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
      (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU)
    (c12_63i : ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT)
    : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 →
      (i ≤ 10 ∨ 2 ^ i * 3 ^ j < 10 ^ 9) → NoTwoRun (2 ^ i * 3 ^ j + 1) :=
  Lumen.Mixed.c12_46r ⟨c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i⟩

/-- the field `c12_45r` (C12.45, restricted) from the six fields, by `Lumen.Mixed.c12_45r` (pull request 138) -/
theorem c12_45r_of_six
    (c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
      (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
          (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
      (21 ≤ t0 m x →
        (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
        (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64)))
    (c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
      Z ∈ ([1, -1, 2, -2] : List ℤ) →
      ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
       (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
       (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
      ¬ Long (m + 1) x)
    (c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
        (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ))
    (c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
      Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
      InTable (gN m x) (dN m x) Q u.natAbs)
    (c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
      1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
      Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
      (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU)
    (c12_63i : ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT)
    : ∀ i j, 3 ≤ i → i ≤ 10 → 3 ≤ j →
      10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1) :=
  Lumen.Mixed.c12_45r ⟨c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i⟩

end F12S
