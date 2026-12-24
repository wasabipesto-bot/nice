import R10Layer

/-!
# Round 10 design sketch, part 3: base 4P + 1, the field `c12_32` (`R10Four`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND10.md` Part 2, groups E, O, F). The text is F §§1–3
(`cofactor-four`) with FB's constants (`four-bridge`, P ≥ 4,000,000). Hand-over chain (design §2.4):
an even digit with an end `≥ Eeven P` → E1 (relation (3)) → E2 (q odd: False) or E3 (q even: `Y = Pa ± 1`) → E4
(False); an odd digit with an end `≥ Eodd P` → O1 (case I or II) → O2 / O3 (False); so `EvenEnds P`, `OddEnds P`
(F1, F2); with C12.0's lengths, `endpoints` and Z1, `Field32` (F3, F4). Every relation handed over is a statement
about `x` and `P` only (no window objects cross a leg boundary).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

/-! ## Group E: even digits (F §2 with FB §1) -/

/-- E1 `even_class` (F §2 to (3)): an even digit with an end `≥ Eeven P` has `qY = 2Pa + t`, `Y = (x/2)³`,
`1 ≤ q ≤ 7`, `0 < |t| ≤ 12`, `gcd(a, q) = 1` -/
theorem even_class {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hev : Even x)
    (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P)) :
    ∃ (q : ℕ) (a t : ℤ), 1 ≤ q ∧ q ≤ 7 ∧ t ≠ 0 ∧ |t| ≤ 12 ∧ Int.gcd a q = 1 ∧
      (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t := by
  sorry

/-- E2 `even_oddq` (F §2.1): odd `q` gives a collision -/
theorem even_oddq {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqo : ¬ Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) : False := by
  sorry

/-- E3 `even_evenq` (F §2.2 with FB §1): even `q` leaves `q = 2`, `t = ±2`: `Y = Pa + ε`, `a` odd, `x/2` even -/
theorem even_evenq {P x q : ℕ} {a t : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (hqe : Even q) (ht0 : t ≠ 0) (ht : |t| ≤ 12) (hco : Int.gcd a q = 1)
    (hrel : (q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 2 * P * a + t) :
    ∃ (ε a' : ℤ), (ε = 1 ∨ ε = -1) ∧ Odd a' ∧ ((x / 2 : ℕ) : ℤ) ^ 3 = P * a' + ε ∧ Even (x / 2) := by
  sorry

/-- E4 `even_last` (F §§2.3–2.4 with FB §1; XII7 Lemma R): the last class collides -/
theorem even_last {P x : ℕ} {ε a : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hε : ε = 1 ∨ ε = -1) (ha : Odd a) (hY : ((x / 2 : ℕ) : ℤ) ^ 3 = P * a + ε) (hh : Even (x / 2)) : False := by
  sorry

/-! ## Group O: odd digits (FB §§2–5, F §3) -/

/-- O1 `odd_class` (FB §2): an odd digit with an end `≥ Eodd P` is in case I (`qX = 2PA + τ`, `q ∈ {1,3,5,7}`,
`A` odd, `gcd(q, A) = 1`) or case II (`X = 4PA + τ`), `τ` odd, `0 < |τ| ≤ 121` -/
theorem odd_class {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P) (hod : ¬ Even x)
    (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P)) :
    (∃ (q : ℕ) (A τ : ℤ), (q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 121 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 121 ∧ (x : ℤ) ^ 3 = 4 * P * A + τ) := by
  sorry

/-- O2 `odd_caseI` (FB §§3, 4): case I is impossible -/
theorem odd_caseI {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hod : ¬ Even x) (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P))
    (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 121)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) : False := by
  sorry

/-- O3 `odd_caseII` (FB §§3, 5, F §3.3 for the digits 1 and m − 1): case II is impossible -/
theorem odd_caseII {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hod : ¬ Even x) (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P))
    (hτ : Odd τ) (hτ1 : |τ| ≤ 121) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  sorry

/-! ## Group F: assembly -/

/-- F1 `even_ends` (E1–E4) -/
theorem even_ends {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : EvenEnds P := by
  sorry

/-- F2 `odd_ends` (O1–O3) -/
theorem odd_ends {P : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) : OddEnds P := by
  sorry

/-- F3 `field32_of_ends` (F's introduction: XII14 Corollary 4 via Z1, [C12] via `Next.c12_0_holds`, the endpoints
via `F12S.endpoints`; the length count `(P/2 + 140) + (3P/10 − 150) < ⌈(4P + 1)/5⌉`) -/
theorem field32_of_ends (h : ∀ P, P.Prime → 4000000 ≤ P → EvenEnds P ∧ OddEnds P) : Field32 := by
  sorry

/-- F4: the field (proved here from F1–F3, no `sorry` of its own) -/
theorem c12_32_R10 : Field32 :=
  field32_of_ends (fun _ hP hP4 => ⟨even_ends hP hP4, odd_ends hP hP4⟩)

end F12S.R10
