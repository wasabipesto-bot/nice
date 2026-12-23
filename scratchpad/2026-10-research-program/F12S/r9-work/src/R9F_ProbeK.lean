import R9F_Case_000
import R9F_Case_353
import R9F_C62Link
import R9Defs
/-! Probe (builder K, leg L6): the collection pattern of `R9F_CaseList` / `R9F_CasesOK` on two built cases. -/
namespace F12S.R9.ProbeK
open F12S.R9

def cs2 : List (Nat × Nat × Nat × Nat) := l6_chunk_000 ++ l6_chunk_353

theorem cs2_allF : l6_allF cs2 = true := by
  simp only [cs2, l6_allF_append, l6_chunk_000_ok, l6_chunk_353_ok, Bool.and_self, Bool.and_true, Bool.true_and]

theorem cs2_ok : ∀ c ∈ cs2, LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1 :=
  l6_cases_ok_of cs2_allF

def capT (L N : Nat) : Nat :=
  if L = 1 ∧ 1 ≤ N ∧ N ≤ 9 then [24, 16, 12, 8, 6, 4, 3, 2, 1].getD (N - 1) 0
  else if L = 2 ∧ N = 1 then 1 else 0

theorem capT_small (L N : Nat) (h : 0 < capT L N) : L < 3 ∧ N < 10 ∧ capT L N ≤ 24 := by
  have hb : ∀ n < 10, [24, 16, 12, 8, 6, 4, 3, 2, 1].getD (n - 1) 0 ≤ 24 := by decide
  unfold capT at h ⊢
  split_ifs at h ⊢ with h1 h2
  · exact ⟨by omega, by omega, hb N (by omega)⟩
  · exact ⟨by omega, by omega, by omega⟩
  · omega

/-- the decide pattern of `l6_mem`, on a two-case list and a cap table with only (1, 9) and (2, 1) -/
def capT2 (L N : Nat) : Nat := if L = 1 ∧ N = 9 then 1 else if L = 2 ∧ N = 1 then 1 else 0
theorem mem2 : ∀ L < 3, ∀ N < 10, ∀ r < 25, ∀ u < 25, 1 ≤ r → r ≤ capT2 L N → u < r →
    Nat.Coprime u r → (L, N, r, u) ∈ (l6_chunk_000 ++ [(1, 9, 1, 0)] ++ l6_chunk_353) := by decide +kernel

end F12S.R9.ProbeK

#print axioms F12S.R9.ProbeK.cs2_ok
