import R9D4Small

/-!
# Round 9, leg L12 (part 2): E1 `c12_62_of_ledger` (the hand-over chain of the design's §2.4)

Suppliers used as compiled: D1 `lemmaT`, C7 `u0_coprime` (L4, `R9C2Alg`), D2 `unit_arcs` (L5), layer I's
`Case62`. Suppliers not yet DONE enter as explicit hypotheses in their frozen types (rule 3):
`l12_TwoShift` (D3, leg L10), `l12_ShortLine` (B4, leg L8), `l12_PhaseMain` (C6, leg L11).
When they are DONE the frozen statement is one line:
`c12_62_of_ledger hL := l12_c12_62_of_ledger (@fun progs hok hall => @two_shift progs hok hall) (@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl)
(@fun m x hm hx1 hxm hco hL hS => @phase_main m x hm hx1 hxm hco hL hS) hL`.
-/

namespace F12S.R9

open F12S

/-- the frozen type of B4 `short_line` (`R9Layer`), as a hypothesis (discharged by leg L8) -/
def l12_ShortLine : Prop :=
  ∀ {rounds : List Round62}, (∀ rd ∈ rounds, rd.OK) → rounds ≠ [] → (∃ rd ∈ rounds.head?, rd.D2 = 0) →
    (∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩)) →
    ∀ {m x : ℕ}, 1000000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs

/-- the frozen type of C6 `phase_main` (`R9Layer`), as a hypothesis (discharged by leg L11) -/
def l12_PhaseMain : Prop :=
  ∀ {m x : ℕ}, 1000000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x → ¬ Small4 m x →
    ∀ {R : ℤ}, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] →
    ∀ {L : ℕ} {n : ℤ}, 1 ≤ L → n ≠ 0 → Int.gcd L n = 1 → SmallOn m R L n →
      ((L = 1 ∧ n.natAbs ≤ 9) ∨ (L = 2 ∧ n.natAbs = 1)) →
      let r := F12S.R6.rN m R L n
      let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
      ∃ uR D1R KR : ℝ, 0 ≤ uR ∧ uR ≤ LayerI.C62.uU ∧ 0 ≤ D1R ∧ D1R ≤ LayerI.C62.D1U ∧ 0 ≤ KR ∧
        KR ≤ LayerI.C62.KU ∧
        LayerI.C62.wR * LayerI.C62.aR ^ 2 ≤ LayerI.C62.lhs62 L n.natAbs r u₀ uR D1R KR

/-- E1 `c12_62_of_ledger` against the explicit hypotheses `hD3`, `hB4`, `hC6` (frozen types of D3, B4, C6) -/
theorem l12_c12_62_of_ledger (hD3 : l12_TwoShift) (hB4 : l12_ShortLine) (hC6 : l12_PhaseMain)
    {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)} {progs : List Prog62}
    (hL : Ledger62 rounds cases progs) : Field62 := by
  intro m x hm hx1 hxm hco hLong
  have hm' : 1000000000 ≤ m := by norm_num at hm; exact hm
  by_cases hS : Small4 m x
  · exact l12_small4_not_long hD3 hL.progs_ok hL.progs_all hm' hx1 hxm hco hS hLong
  obtain ⟨R, hR, L, n, hL1, hn, hcop, hsm, hcap⟩ :=
    hB4 hL.rounds_ok hL.nonempty hL.first hL.link hm' hx1 hxm hco hLong
  obtain ⟨last, hlast⟩ : ∃ rd, rd ∈ rounds.getLast? := by
    cases h : rounds.getLast? with
    | none => exact absurd (List.getLast?_eq_none_iff.mp h) hL.nonempty
    | some rd => exact ⟨rd, rfl⟩
  have hr := hcap last hlast
  have hu := u0_coprime (show 1 ≤ m by omega) R (L := L) (n := n)
  dsimp only at hu
  obtain ⟨hr1, hu0r, hu0c⟩ := hu
  have hcap1 : 1 ≤ capOf last L n.natAbs := le_trans hr1 hr
  obtain ⟨e, he⟩ : ∃ e, last.dirs.find? (fun e => e.L = L ∧ e.N = n.natAbs) = some e := by
    unfold capOf at hcap1
    cases h : last.dirs.find? (fun e => e.L = L ∧ e.N = n.natAbs) with
    | none => rw [h] at hcap1; simp at hcap1
    | some e => exact ⟨e, rfl⟩
  have hemem : e ∈ last.dirs := List.mem_of_find?_eq_some he
  have heLN : e.L = L ∧ e.N = n.natAbs := by simpa using List.find?_some he
  have hecap : capOf last L n.natAbs = e.cap := by unfold capOf; rw [he]; rfl
  rw [hecap] at hcap1 hr
  have hLN := hL.final_dirs last hlast e hemem hcap1
  rw [heLN.1, heLN.2] at hLN
  have hcs := hL.cover last hlast e hemem _ hr1 hr _ hu0r hu0c
  rw [heLN.1, heLN.2] at hcs
  have hC := (hL.cases_ok _ hcs).1
  have h6 := hC6 hm' hx1 hxm hco hLong hS hR hL1 hn hcop hsm hLN
  dsimp only at h6
  obtain ⟨uR, D1R, KR, a1, a2, a3, a4, a5, a6, hge⟩ := h6
  exact absurd (hC uR D1R KR a1 a2 a3 a4 a5 a6) (not_lt.mpr hge)

end F12S.R9
