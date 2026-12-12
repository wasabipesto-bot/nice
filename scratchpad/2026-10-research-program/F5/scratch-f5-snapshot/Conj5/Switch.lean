import Conj5.Expansion

/-!
# The switches (BLUEPRINT-F5 §4.11, module `Switch`; PROOF Lemma 6.6, via F5-D2)

A switch moves the upper copies of `s_ν`; every moved site has an integer coefficient whose sign is the inherited
sign below it (`count_move_zero`), and the merged site of the designed pair changes its coefficient from
`K^sep` to `K^al` (`count_recoef`, Lemma 2.9).
-/

namespace Conj5

open Finset

variable {b m jmax ns : ℕ}

/-- the local criterion of F5-D2 for the sites moved by switch `ν₀` -/
theorem moved_site_ok {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) (k : {s // s ∈ siteSet b m M H j})
    (ν₀ : Fin ns) (hk : 1 ≤ k.1 (.hi ν₀)) (hnd : ∀ ν, k.1 ≠ topM b m 3 + triS ν) :
    (dd b : ℤ) ^ j ∣ (siteList m M jmax H η V x j).num k ∧
      (siteList m M jmax H η V x j).negLt b k = (siteList m M jmax H η V x j).negLe b k := by
  sorry

/-- **Lemma 6.6**: flipping one switch from separated (`true`) to aligned (`false`) adds `d_c` to the count
vector and keeps both lengths -/
theorem switch_one {M : Macro b} {H : High ns} {η η' : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (ν₀ : Fin ns) (h0 : η ν₀ = true) (h1 : η' ν₀ = false)
    (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) :
    Niceness.len b (nR m M jmax H η' V x ^ 2) = Niceness.len b (nR m M jmax H η V x ^ 2) ∧
      Niceness.len b (nR m M jmax H η' V x ^ 3) = Niceness.len b (nR m M jmax H η V x ^ 3) ∧
      ∀ c, (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
        = KNice5.cnt b (nR m M jmax H η V x) c + dvec b (H.ctype ν₀) c := by
  sorry

/-- Lemma 6.6, last sentence: any two settings -/
theorem switch_many {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (η η' : Fin ns → Bool) (c : ℕ) :
    (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
      = KNice5.cnt b (nR m M jmax H η V x) c
        + ∑ ν ∈ univ.filter (fun ν => η ν = true ∧ η' ν = false), dvec b (H.ctype ν) c
        - ∑ ν ∈ univ.filter (fun ν => η ν = false ∧ η' ν = true), dvec b (H.ctype ν) c := by
  sorry

end Conj5
