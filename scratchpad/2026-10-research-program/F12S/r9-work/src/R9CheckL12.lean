import R9E1Final

/-! Leg L12 check: axioms, and the one-line discharges from the FROZEN binders of `R9Layer` (copied verbatim as
the hypotheses `two_shift`, `short_line`, `phase_main` of the examples) to the frozen D4 and E1 types. -/

namespace F12S.R9
open Real Finset F12S F12S.R8

example (two_shift : ∀ {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK)
      (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
      {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) {Z : ℤ}
      (hZ : Z = 2 ∨ Z = -2) (hH : HZ m x Z ≤ 8), ¬ Long (m + 1) x)
    (short_line : ∀ {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK) (hne : rounds ≠ [])
      (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
      (hlink : ∀ k, (hk : k + 1 < rounds.length) →
        (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
      {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
      (hL : Long (m + 1) x),
      ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
        SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs)
    (phase_main : ∀ {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
      (hL : Long (m + 1) x) (hS : ¬ Small4 m x) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
      {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hsm : SmallOn m R L n)
      (hLN : (L = 1 ∧ n.natAbs ≤ 9) ∨ (L = 2 ∧ n.natAbs = 1)),
      let r := F12S.R6.rN m R L n
      let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
      ∃ uR D1R KR : ℝ, 0 ≤ uR ∧ uR ≤ LayerI.C62.uU ∧ 0 ≤ D1R ∧ D1R ≤ LayerI.C62.D1U ∧ 0 ≤ KR ∧
        KR ≤ LayerI.C62.KU ∧
        LayerI.C62.wR * LayerI.C62.aR ^ 2 ≤ LayerI.C62.lhs62 L n.natAbs r u₀ uR D1R KR) :
    -- D4 in its frozen type
    (∀ {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK) (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
      {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
      (hS : Small4 m x), ¬ Long (m + 1) x) ∧
    -- E1 in its frozen type
    (∀ {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)} {progs : List Prog62}
      (hL : Ledger62 rounds cases progs), Field62) :=
  ⟨@fun progs hok hall m x hm hx1 hxm hco hS => l12_small4_not_long
      (@fun progs hok hall => @two_shift progs hok hall) hok hall hm hx1 hxm hco hS,
   fun hL => l12_c12_62_of_ledger
      (@fun progs hok hall => @two_shift progs hok hall)
      (@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl)
      (@fun m x hm hx1 hxm hco hL hS => @phase_main m x hm hx1 hxm hco hL hS)
      hL⟩

end F12S.R9

#print axioms F12S.R9.l12_unit_case
#print axioms F12S.R9.l12_small4_not_long
#print axioms F12S.R9.l12_c12_62_of_ledger
