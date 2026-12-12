import Conj5.HighPart
import KNice5.Word

/-!
# `n²` and `n³` as site lists; the exact affine count formula
(BLUEPRINT-F5 §4.10, module `Expansion`; PROOF Lemma 6.5, Lemma 7.2, Lemma 8.2)

The sites of `n^j` are the monomials of `npoly ^ j` together with all macro monomials of `n^j` (zero
coefficients allowed, F5-D1), minus the upper member `Y^{3(m+1)} hi_ν³` of each designed pair, whose coefficient
`X b^{h+3η}` is merged into the lower member `Y^{3(m+1)} U_ν Vv_ν Ww_ν`.
-/

namespace Conj5

open Finset MvPolynomial

variable {b m jmax ns : ℕ}

/-- the dropped upper members of the designed pairs (only for `j = 3`) -/
noncomputable def dropSet (b m ns j : ℕ) : Finset (Var b ns →₀ ℕ) :=
  if j = 3 then univ.image (fun ν : Fin ns => topM b m 3 + triS ν) else ∅

/-- the sites of `n^j` -/
noncomputable def siteSet (b m : ℕ) (M : Macro b) (H : High ns) (j : ℕ) : Finset (Var b ns →₀ ℕ) :=
  ((npoly b m M H ^ j).support ∪ macroSet b ns m j) \ dropSet b m ns j

/-- the merge correction at the lower member of a designed pair (numerator, i.e. times `d³`) -/
noncomputable def mergeNum (b m : ℕ) (η : Fin ns → Bool) (j : ℕ) (s : Var b ns →₀ ℕ) : ℤ :=
  if j = 3 ∧ ∃ ν, s = topM b m 3 + triU ν then
    (dd b : ℤ) ^ 3 * XX b * (b : ℤ) ^ (hh b + 3 * (if (∃ ν, s = topM b m 3 + triU ν ∧ η ν = true) then PP b else 0))
  else 0

/-- **the site list of `n^j`** at the offsets `(V, x)` and the setting `η` -/
noncomputable def siteList (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (η : Fin ns → Bool) (V : ℕ)
    (x : ℕ → ℕ) (j : ℕ) : Sites {s // s ∈ siteSet b m M H j} where
  pos := fun s => mpos V x (hexp m M jmax ns η) s.1
  num := fun s => ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s.1⌋ + mergeNum b m η j s.1

/-- the top site `Y^{j(m+1)} T^j` -/
noncomputable def topSite (b m ns j : ℕ) : Var b ns →₀ ℕ := topM b m j + Finsupp.single .T j

/-- the root at a setting -/
noncomputable def nR (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) : ℕ :=
  nRoot b m V x M H (hexp m M jmax ns η)

/-- the standing hypotheses of Lemma 6.5 -/
structure RootOk (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (V : ℕ) (x : ℕ → ℕ) : Prop where
  hm : 8 ≤ m
  hM : MacroBounds b m M
  hH : HighOk b m M jmax ns H
  hsep : Sep b (PP b) (Theta m M jmax ns) V x

theorem topSite_mem {M : Macro b} {H : High ns} {j : ℕ} (hj : j = 2 ∨ j = 3) :
    topSite b m ns j ∈ siteSet b m M H j := by
  sorry

/-- **Lemma 6.5 (a), (b)**: `n^j` is a site expansion with `D = d^j`, the `P`, `w` of Definition 6.1;
its integer is `n^j`; (S4) at the top site with `A = A_top^j` -/
theorem siteList_ok {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) :
    (siteList m M jmax H η V x j).Ok b (dd b ^ j) (PP b) (wW m M jmax) ∧
      (siteList m M jmax H η V x j).TopOk b (dd b ^ j) ⟨topSite b m ns j, topSite_mem hj⟩ (H.Atop ^ j) ∧
      (siteList m M jmax H η V x j).U b (dd b ^ j) = nR m M jmax H η V x ^ j ∧
      1 ≤ nR m M jmax H η V x := by
  sorry

/-- **Lemma 6.5 (d) and Lemma 8.2**: the lengths -/
theorem len_nR {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) :
    Niceness.len b (nR m M jmax H η V x ^ 2) + Niceness.len b (nR m M jmax H η V x ^ 3)
      = 5 * (m + 1) * V + 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3) := by
  sorry

/-- **Lemma 8.2**: the residue of the root modulo `p` -/
theorem nR_mod {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) :
    ((nR m M jmax H η V x : ℤ) - (∑ i ∈ range m, (M.C i + ∑ j : Fin b, M.Dm i j) + M.Hc)) % ((b : ℤ) - 1) = 0 := by
  sorry

/-- the inherited sign at the top of a cluster is the formal sign `sgnTop` (Lemma 6.5 (c)) -/
theorem negLe_clusterTop {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j)
    (k : {s // s ∈ siteSet b m M H j}) (hk : macroPart k.1 = μ)
    (htop : ∀ k' : {s // s ∈ siteSet b m M H j}, macroPart k'.1 = μ →
      (siteList m M jmax H η V x j).pos k' ≤ (siteList m M jmax H η V x j).pos k) :
    (siteList m M jmax H η V x j).negLe b k = sgnTop b m M j μ ∧
      (siteList m M jmax H η V x j).up (dd b ^ j) k = upF b m M j μ := by
  sorry

/-- `F` is independent of the number of switches (renaming of variables) -/
theorem Fcnt_ns (M : Macro b) (t : ℕ → ℚ) (c : ℕ) : Fcnt ns b m M t c = Fcnt 0 b m M t c := by
  sorry

/-- the coordinate sum of `F` -/
theorem Fcnt_sum {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (t : ℕ → ℚ) :
    ∑ c ∈ range b, Fcnt ns b m M t c = 5 * (m + 1) := by
  sorry

/-- **Lemma 7.2 (exact affine formula)**: on the chamber, the count vector is `V · F(x/V) + E`, with `E`
depending on the macro data, the high part and the setting, not on `(V, x)` -/
theorem count_affine {M : Macro b} {H : High ns} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M)
    (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) :
    ∃ E : ℕ → ℚ, (∑ c ∈ range b, E c
        = 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3)) ∧
      ∀ V x, Chamber b (PP b) (Theta m M jmax ns) V x → (∀ j < b, 0 < x j) →
        ∀ c, (KNice5.cnt b (nR m M jmax H η V x) c : ℚ) = V * Fcnt ns b m M (fun j => (x j : ℚ) / V) c + E c := by
  sorry

/-- `F` is affine: `F(t) = α + Σ_j t_j β_j` with `α = F(0)`, `β_j = F(e_j) − F(0)` -/
noncomputable def alphaF (M : Macro b) (c : ℕ) : ℚ := Fcnt 0 b m M (fun _ => 0) c

noncomputable def betaF (M : Macro b) (j c : ℕ) : ℚ :=
  Fcnt 0 b m M (fun i => if i = j then 1 else 0) c - Fcnt 0 b m M (fun _ => 0) c

theorem Fcnt_affine (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt 0 b m M t c = alphaF (m := m) M c + ∑ j ∈ range b, t j * betaF (m := m) M j c := by
  sorry

end Conj5
