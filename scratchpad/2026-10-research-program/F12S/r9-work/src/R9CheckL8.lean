import R9B4Line
import R9E1Final

/-! Check file of leg L8 (builder N): the frozen types of B3 and B4 (copied verbatim from
`sketch/round9/R9Layer.lean`), the frozen type of B2 against `l8_SplitTL`, E1's `l12_ShortLine`, and axioms. -/

namespace F12S.R9

open Real Finset F12S F12S.R8

/-- B3, frozen type -/
example (rd : Round62) (hOK : rd.OK) {L N r : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (hcop : Nat.Coprime L N)
    (hr : 1 ≤ r)
    (hμ : (rd.mu : ℝ) ≤ (2 / √(r : ℝ)) * ∑' k : ℕ,
      √(Nat.gcd (k + 1) r : ℝ) * |F12S.R6.coef w2 h2 ((k + 1) * N : ℕ)| * Ycoef aTL ((k + 1) * L : ℕ)) :
    r ≤ capOf rd L N := round_caps rd hOK hL hN hcop hr hμ

/-- B4, frozen type, with B2 (frozen type) as the one hypothesis -/
example (hB2 : l8_SplitTL) {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK) (hne : rounds ≠ [])
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs :=
  short_line_H hB2 hok hne hfirst hlink hm hx1 hxm hco hL

/-- `l8_SplitTL` gives B2's frozen statement (binders and conclusion copied verbatim) -/
example (hB2 : l8_SplitTL) {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {T : ℕ}
    (hT : (m : ℝ) / 20 - 3 ≤ T) {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1)
    (hsm : SmallOn m R L n) (D2 : ℕ) (hD : D2 = 0 ∨ F12S.R6.rN m R L n * max L n.natAbs ≤ D2) :
    let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    let u : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
    let D1 : ℝ := ∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j
    let K : ℝ := ∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i
    let b0 : ℝ := (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j)
    let b1 : ℝ := (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j)
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (F12S.R6.rN m R ij.1 ij.2)) ≤
      C2 u D1 K + (if D2 = 0 then W5 u K b0 b1 else min (W5 u K b0 b1) (W6 D2 u D1 K)) +
      (2 / √(F12S.R6.rN m R L n : ℝ)) * ∑' k : ℕ,
        √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * x ((k + 1) * n) * Ycoef aTL ((k + 1) * L) :=
  hB2 hm hR hT hL hn hcop hsm D2 hD

/-- B4, frozen type, no hypothesis -/
example {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK) (hne : rounds ≠ [])
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs :=
  short_line hok hne hfirst hlink hm hx1 hxm hco hL

/-- E1's `l12_ShortLine`, discharged by the one-liner of `NOTES-J.md` -/
example : l12_ShortLine := @fun rounds hok hne hf hl => @short_line rounds hok hne hf hl

/-- E1's hypothesis `l12_ShortLine` from `short_line_H` -/
example (hB2 : l8_SplitTL) : l12_ShortLine :=
  @fun rounds hok hne hf hl => @short_line_H hB2 rounds hok hne hf hl

end F12S.R9

#print axioms F12S.R9.round_caps
#print axioms F12S.R9.short_line_H
#print axioms F12S.R9.short_line
