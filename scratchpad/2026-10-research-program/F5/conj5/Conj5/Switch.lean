import Conj5.SwitchAux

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
      (siteList m M jmax H η V x j).negLt b k = (siteList m M jmax H η V x j).negLe b k :=
  SwAux.moved_ok h hj k ν₀ hk hnd

/-- **Lemma 6.6**: flipping one switch from separated (`true`) to aligned (`false`) adds `d_c` to the count
vector and keeps both lengths -/
theorem switch_one {M : Macro b} {H : High ns} {η η' : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (ν₀ : Fin ns) (h0 : η ν₀ = true) (h1 : η' ν₀ = false)
    (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) :
    Niceness.len b (nR m M jmax H η' V x ^ 2) = Niceness.len b (nR m M jmax H η V x ^ 2) ∧
      Niceness.len b (nR m M jmax H η' V x ^ 3) = Niceness.len b (nR m M jmax H η V x ^ 3) ∧
      ∀ c, (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
        = KNice5.cnt b (nR m M jmax H η V x) c + dvec b (H.ctype ν₀) c :=
  SwAux.switch_one_aux h ν₀ h0 h1 hother

/-! ### Auxiliary: the invariant of the switches (leg SWITCH), namespace `Conj5.Switch` -/

namespace Switch

/-- `Φ(η)_c = N_c(η) + Σ_{ν : η ν} d_{c_ν}(c)`: a separated switch carries its `d_c` (Lemma 6.6 in invariant
form) -/
noncomputable def phiS (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (V : ℕ) (x : ℕ → ℕ)
    (η : Fin ns → Bool) (c : ℕ) : ℤ :=
  (KNice5.cnt b (nR m M jmax H η V x) c : ℤ) + ∑ ν, (if η ν = true then dvec b (H.ctype ν) c else 0)

theorem phiS_flip {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (η : Fin ns → Bool) (ν₀ : Fin ns) (h0 : η ν₀ = true) (c : ℕ) :
    phiS m M jmax H V x (Function.update η ν₀ false) c = phiS m M jmax H V x η c := by
  classical
  have hs := (switch_one h ν₀ h0 (Function.update_self ν₀ false η)
    (fun ν hν => Function.update_of_ne hν false η)).2.2 c
  unfold phiS
  rw [hs, Fintype.sum_eq_add_sum_compl ν₀, Fintype.sum_eq_add_sum_compl ν₀ (f := fun ν =>
    if η ν = true then dvec b (H.ctype ν) c else 0)]
  have hrest : ∑ ν ∈ ({ν₀}ᶜ : Finset (Fin ns)),
      (if Function.update η ν₀ false ν = true then dvec b (H.ctype ν) c else 0)
      = ∑ ν ∈ ({ν₀}ᶜ : Finset (Fin ns)), (if η ν = true then dvec b (H.ctype ν) c else 0) := by
    refine Finset.sum_congr rfl (fun ν hν => ?_)
    have : ν ≠ ν₀ := by simpa using hν
    rw [Function.update_of_ne this]
  rw [hrest, Function.update_self, h0]
  simp only [Bool.false_eq_true, ↓reduceIte]
  ring

theorem phiS_eq_false {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (c : ℕ) :
    ∀ η : Fin ns → Bool, phiS m M jmax H V x η c = phiS m M jmax H V x (fun _ => false) c := by
  classical
  suffices hn : ∀ n, ∀ η : Fin ns → Bool, (univ.filter (fun ν => η ν = true)).card = n →
      phiS m M jmax H V x η c = phiS m M jmax H V x (fun _ => false) c from
    fun η => hn _ η rfl
  intro n
  induction n with
  | zero =>
    intro η hη
    have : η = fun _ => false := by
      funext ν
      rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff] at hη
      simpa using hη (Finset.mem_univ ν)
    rw [this]
  | succ n ih =>
    intro η hη
    obtain ⟨ν₀, hν₀⟩ : (univ.filter (fun ν => η ν = true)).Nonempty := by
      rw [← Finset.card_pos, hη]; omega
    have h0 : η ν₀ = true := (Finset.mem_filter.mp hν₀).2
    rw [← phiS_flip h η ν₀ h0 c]
    apply ih
    have : univ.filter (fun ν => Function.update η ν₀ false ν = true)
        = (univ.filter (fun ν => η ν = true)).erase ν₀ := by
      ext ν
      by_cases hν : ν = ν₀
      · subst hν; simp
      · simp [Function.update_of_ne hν, hν]
    rw [this, Finset.card_erase_of_mem hν₀, hη]
    rfl

end Switch

/-- Lemma 6.6, last sentence: any two settings -/
theorem switch_many {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (η η' : Fin ns → Bool) (c : ℕ) :
    (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
      = KNice5.cnt b (nR m M jmax H η V x) c
        + ∑ ν ∈ univ.filter (fun ν => η ν = true ∧ η' ν = false), dvec b (H.ctype ν) c
        - ∑ ν ∈ univ.filter (fun ν => η ν = false ∧ η' ν = true), dvec b (H.ctype ν) c := by
  classical
  have hΦ : Switch.phiS m M jmax H V x η' c = Switch.phiS m M jmax H V x η c := by
    rw [Switch.phiS_eq_false h c η', Switch.phiS_eq_false h c η]
  unfold Switch.phiS at hΦ
  rw [Finset.sum_filter, Finset.sum_filter]
  have hpt : ∀ ν, (if η ν = true ∧ η' ν = false then dvec b (H.ctype ν) c else 0)
      - (if η ν = false ∧ η' ν = true then dvec b (H.ctype ν) c else 0)
      = (if η ν = true then dvec b (H.ctype ν) c else 0) - (if η' ν = true then dvec b (H.ctype ν) c else 0) := by
    intro ν
    cases η ν <;> cases η' ν <;> simp
  rw [add_sub_assoc, ← Finset.sum_sub_distrib, Finset.sum_congr rfl (fun ν _ => hpt ν),
    Finset.sum_sub_distrib]
  linarith

end Conj5
