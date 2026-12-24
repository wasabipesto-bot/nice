import R9E1Final
import R9D3Progs

/-!
# Round 9, the field `c12_62` against its missing suppliers (`R9M3H`, builder B)

`c12_62_M3_of`: the field `Field62` (= the package's `c12_62`) from
* D3 `two_shift`, B4 `short_line`, C6 `phase_main` in their frozen types (`l12_TwoShift`, `l12_ShortLine`,
  `l12_PhaseMain` of `R9E1Final`; legs L10, L8, L11);
* the round and case fields of `Ledger62` in their frozen types (legs L9: `rounds_ok`, `first`, `link`,
  `nonempty`, `final_dirs` on the generated rounds; L6: `cases_ok`, `cover` on the generated cases);
with the progression fields closed by leg L10's compiled `P62.progs_ok`, `P62.progs_all` (`R9D3Progs`).
`R9M3` closes it once the suppliers' `.olean` files exist.
-/

namespace F12S.R9

/-- `c12_62` from the missing suppliers as explicit hypotheses (frozen types) -/
theorem c12_62_M3_of (hD3 : l12_TwoShift) (hB4 : l12_ShortLine) (hC6 : l12_PhaseMain)
    {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)}
    (hrok : ∀ rd ∈ rounds, rd.OK) (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    (hne : rounds ≠ [])
    (hcok : ∀ c ∈ cases, LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1)
    (hcover : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, ∀ r, 1 ≤ r → r ≤ e.cap → ∀ u, u < r →
      Nat.Coprime u r → (e.L, e.N, r, u) ∈ cases)
    (hfin : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, 1 ≤ e.cap → (e.L = 1 ∧ e.N ≤ 9) ∨ (e.L = 2 ∧ e.N = 1)) :
    Field62 :=
  l12_c12_62_of_ledger hD3 hB4 hC6 (progs := P62.progs62)
    ⟨hrok, hfirst, hlink, hne, hcok, hcover, hfin, P62.progs_ok, P62.progs_all⟩

end F12S.R9
