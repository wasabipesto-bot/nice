import F12S.Remaining9
import DyadicRow
import SevenRow

/-!
# F12S.C37C58: the fields `c12_37` and `c12_58` from six other fields, by contributed Lean

`c12_37_of_six` and `c12_58_of_six` take the six hypotheses `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`,
`c12_63i` with their types exactly as in `Remaining9`, and conclude the type of the field `c12_37` (the row 2^e,
e ≥ 24), resp. `c12_58` (the row 7·2^i, 22 ≤ i ≤ 43), exactly as in `Remaining9` (all texts cut from
`F12S/Remaining9.lean` by `int-tools/gen_remaining10.py`). Each proof is the contributed theorem applied to the
anonymous constructor of `Lumen.Dyadic.Given`: `Lumen.Dyadic.c12_37` (pull request 134, `Lumen/DyadicRow.lean`),
`Lumen.Seven.c12_58` (pull request 136, `Lumen/SevenRow.lean`); both checked by two AI referees
(`contrib-checks/pr134/`, `pr136/`), read by no person.
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- the field `c12_37` (C12.37) from the six fields, by `Lumen.Dyadic.c12_37` (pull request 134) -/
theorem c12_37_of_six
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
    : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1) :=
  Lumen.Dyadic.c12_37 ⟨c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i⟩

/-- the field `c12_58` (C12.58) from the six fields, by `Lumen.Seven.c12_58` (pull request 136) -/
theorem c12_58_of_six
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
    : ∀ i, 22 ≤ i → i ≤ 43 → NoTwoRun (7 * 2 ^ i + 1) :=
  Lumen.Seven.c12_58 ⟨c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i⟩

end F12S
