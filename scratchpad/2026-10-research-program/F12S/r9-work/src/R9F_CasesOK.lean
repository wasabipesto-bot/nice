import R9F_CaseList
import R9F_C62Link
import R9Defs

/-!
# Round 9, leg L6: `cases_ok` and `cover` for the 354 phase cases (`R9F_CasesOK`, builder K)

* `l6_cases_ok`: the field `cases_ok` of `Ledger62` at `cases := l6_cases`, from the 354 kernel checks
  (`R9F_Case_000` … `R9F_Case_353`, collected in `R9F_CaseList`) and the link `R9F_C62Link`.
* `l6_cover`: the field `cover` at `cases := l6_cases`, for any rounds whose last round lists no cap above TL's final
  caps `l6_capT` ((1, N): 24, 16, 12, 8, 6, 4, 3, 2, 1 for N = 1 … 9; (2, 1): 1). The hypothesis is a decidable
  fact about the round data (leg L9).
-/

namespace F12S.R9

/-- `cases_ok` of `Ledger62` for the generated list -/
theorem l6_cases_ok : ∀ c ∈ l6_cases,
    LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1 :=
  l6_cases_ok_of l6_cases_allF

/-- TL's final caps (two-lifts §2, last round; 0 = no case) -/
def l6_capT (L N : Nat) : Nat :=
  if L = 1 ∧ 1 ≤ N ∧ N ≤ 9 then [24, 16, 12, 8, 6, 4, 3, 2, 1].getD (N - 1) 0
  else if L = 2 ∧ N = 1 then 1 else 0

theorem l6_capT_small (L N : Nat) (h : 0 < l6_capT L N) : L < 3 ∧ N < 10 ∧ l6_capT L N ≤ 24 := by
  have hb : ∀ n < 10, [24, 16, 12, 8, 6, 4, 3, 2, 1].getD (n - 1) 0 ≤ 24 := by decide
  unfold l6_capT at h ⊢
  split_ifs at h ⊢ with h1 h2
  · exact ⟨by omega, by omega, hb N (by omega)⟩
  · exact ⟨by omega, by omega, by omega⟩
  · omega

/-- the membership check as one Boolean (a `Decidable` instance for the bounded statement is not synthesised) -/
def l6_memB : Bool :=
  (List.range 3).all fun L => (List.range 10).all fun N => (List.range 25).all fun r => (List.range 25).all fun u =>
    !(decide (1 ≤ r) && decide (r ≤ l6_capT L N) && decide (u < r) && decide (Nat.gcd u r = 1)) ||
      l6_cases.any (fun c => decide (c = (L, N, r, u)))

set_option maxRecDepth 100000 in
theorem l6_memB_ok : l6_memB = true := by decide +kernel

theorem l6_mem : ∀ L < 3, ∀ N < 10, ∀ r < 25, ∀ u < 25, 1 ≤ r → r ≤ l6_capT L N → u < r →
    Nat.Coprime u r → (L, N, r, u) ∈ l6_cases := by
  intro L hL N hN r hr u hu h1 hc hur hcop
  have hcop' : Nat.gcd u r = 1 := hcop
  have h := l6_memB_ok
  unfold l6_memB at h
  have h5 := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h L
    (List.mem_range.mpr hL)) N (List.mem_range.mpr hN)) r (List.mem_range.mpr hr)) u (List.mem_range.mpr hu)
  have hg : (decide (1 ≤ r) && decide (r ≤ l6_capT L N) && decide (u < r) && decide (Nat.gcd u r = 1)) = true := by
    simp [h1, hc, hur, hcop']
  rw [hg, Bool.not_true, Bool.false_or] at h5
  obtain ⟨c, hcm, hceq⟩ := List.any_eq_true.mp h5
  have hce : c = (L, N, r, u) := of_decide_eq_true hceq
  exact hce ▸ hcm

/-- `cover` of `Ledger62` for the generated list, given that the last round's caps are at most TL's -/
theorem l6_cover (rounds : List Round62)
    (h : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N) :
    ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, ∀ r, 1 ≤ r → r ≤ e.cap → ∀ u, u < r → Nat.Coprime u r →
      (e.L, e.N, r, u) ∈ l6_cases := by
  intro rd hrd e he r hr1 hrc u hu hcop
  have hcap : r ≤ l6_capT e.L e.N := le_trans hrc (h rd hrd e he)
  obtain ⟨hL, hN, h24⟩ := l6_capT_small e.L e.N (by omega)
  exact l6_mem e.L hL e.N hN r (by omega) u (by omega) hr1 hcap hu hcop

end F12S.R9

#print axioms F12S.R9.l6_cases_ok
#print axioms F12S.R9.l6_cover
