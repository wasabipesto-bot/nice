import R8NMaster
import R8NTent

/-!
# Round 8, track N, leg N3b: `nm_expansion : NMExpansion` (`R8NExpand`, builder K)

`NMExpansion` (defined in `R8NMaster`, builder A) is the expansion of SL (6) along the centred Fejér window of a long
digit as a vanishing triple series over `((i, j), s)` (cell `i`, address `j`, alias `s`). Route (SL §2, NOTES-A
"Track N"):
* `nx_inner`: the sum over `i` is Lemma F (i) (`S.lemmaF_i`) at `a₀ = a`, `λ = ξ`: `P(z)·e(ξ·(B − round B))`;
* `nx_middle`: the sum over `s` is Lemma F (i) at `a₀ = a/g`, `λ = −gβ` (the twisted periodisation of spacing `g`);
* `nx_outer`: the sum over `j` is round 6's trapezoid series (`trap_hasSum`), the shift `σ` into the address arc
  entering only through the phase of `cU j = coef w h j · e(−jσ)`;
* `nx_expand`: the three together, with absolute summability (`nx_summable_norm`), give
  `Σ nxTerm = cutL(a, B) · cutL(a/g, C/g) · trap(w, h, Rg·round(C/g)/m − σ)`, `C = A + B − round B`;
* `nx_vanish`: that product is zero at every position of the window of `Long` (round 6's `vanish`, B3, with a
  trapezoid of plateau `1 − |t| − 2/(m+1)` placed under the two tents);
* `nm_expansion`: the window from `Lumen.Address.long`, `k₀ = lo + T − 1`, `c₁ = εx²/m`, `c₂ = εx²/m − 1/2`.
Exported names (in no sketch) carry the prefix `nx_` (and `nxTerm`, `nxEquiv`).
-/

set_option linter.unusedVariables false

namespace F12S.R8

open Real Finset F12S F12S.R6

/-! ## The general term -/

/-- `nmTerm` with the two phases `A = F(k) − c₁`, `B = F(k)/m + c₂` abstract -/
noncomputable def nxTerm (m g : ℕ) (R : ℤ) (a A B : ℝ) (cU : ℤ → ℂ) (ι : (ℤ × ℤ) × ℤ) : ℂ :=
  cU ι.1.2 * ((Hs a ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
      Hs a ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g)) : ℝ) : ℂ) *
    WeylTop.ee (((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) * A + (ι.1.1 : ℝ) * B)

theorem nx_nmTerm_eq (m g : ℕ) (X : ℝ) (R : ℤ) (a c₁ c₂ : ℝ) (cU : ℤ → ℂ) (k : ℤ) :
    nmTerm m g X R a c₁ c₂ cU k = nxTerm m g R a
      (X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + X * k / m + X / (m : ℝ) ^ 2 - c₁)
      ((X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + X * k / m + X / (m : ℝ) ^ 2) / m + c₂) cU := rfl

/-- the order of summation `(j, (s, i))` -/
def nxEquiv : ℤ × (ℤ × ℤ) ≃ (ℤ × ℤ) × ℤ where
  toFun p := ((p.2.2, p.1), p.2.1)
  invFun q := (q.1.2, (q.2, q.1.1))
  left_inv p := rfl
  right_inv q := rfl

/-! ## Tents -/

theorem nx_Hs_eq (a t : ℝ) : Hs a t = a * S.sinc2 (a * t) := by
  unfold Hs; rw [sincR_sq]

theorem nx_ee_mul_zero (y : ℝ) : WeylTop.ee (y * 0) = 1 := by
  rw [mul_zero]; simpa using WeylTop.ee_intCast 0

/-- the coefficients of the tent sum to one -/
theorem nx_tent_one {a₀ : ℝ} (ha : 0 < a₀) (ha2 : a₀ < 1 / 2) (lam : ℝ) :
    HasSum (fun j : ℤ => Hs a₀ ((j : ℝ) - lam)) 1 := by
  have h0 := S.lemmaF_i ha ha2 lam 0
  have e2 : (S.cutL a₀ 0 : ℂ) * WeylTop.ee (lam * (0 - round (0 : ℝ))) = ((1 : ℝ) : ℂ) := by
    simp [S.cutL, WeylTop.distInt, WeylTop.ee]
  simp only [nx_ee_mul_zero, mul_one] at h0
  rw [e2] at h0
  have := Complex.hasSum_ofReal.mp h0
  simpa only [nx_Hs_eq] using this

/-- the aliases of spacing `g` of the tent sum to one -/
theorem nx_tent_g {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) {g : ℕ} (hg : 1 ≤ g) (β : ℝ) :
    HasSum (fun s : ℤ => Hs a (β + (s : ℝ) / g) / g) 1 := by
  have hgR : (0 : ℝ) < g := by exact_mod_cast (by omega : 0 < g)
  have hg0 : (g : ℝ) ≠ 0 := hgR.ne'
  have ha0 : 0 < a / g := div_pos ha hgR
  have ha1 : a / g < 1 / 2 := lt_of_le_of_lt (div_le_self ha.le (by exact_mod_cast hg)) ha2
  have H := nx_tent_one ha0 ha1 (-(g * β))
  have e : (fun s : ℤ => Hs a (β + (s : ℝ) / g) / g) = fun s : ℤ => Hs (a / g) ((s : ℝ) - -(g * β)) := by
    funext s
    rw [nx_Hs_eq, nx_Hs_eq]
    have e1 : a * (β + (s : ℝ) / g) = a / g * ((s : ℝ) - -(g * β)) := by
      field_simp; ring
    rw [e1]; ring
  rw [e]; exact H

/-- the sum over the cell index `i` (Lemma F (i) at `a₀ = a`, `λ = ξ`) -/
theorem nx_inner {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (ξ B : ℝ) :
    HasSum (fun i : ℤ => ((Hs a ((i : ℝ) - ξ) : ℝ) : ℂ) * WeylTop.ee ((i : ℝ) * B))
      ((S.cutL a B : ℂ) * WeylTop.ee (ξ * (B - round B))) := by
  simp only [nx_Hs_eq]
  exact S.lemmaF_i ha ha2 ξ B

/-- the sum over the alias index `s` (Lemma F (i) at `a₀ = a/g`, `λ = −gβ`): the twisted periodisation -/
theorem nx_middle {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) {g : ℕ} (hg : 1 ≤ g) (β C : ℝ) :
    HasSum (fun s : ℤ => ((Hs a (β + (s : ℝ) / g) / g : ℝ) : ℂ) * WeylTop.ee ((β + (s : ℝ) / g) * C))
      ((S.cutL (a / g) (C / g) : ℂ) * WeylTop.ee (β * g * round (C / g))) := by
  have hgR : (0 : ℝ) < g := by exact_mod_cast (by omega : 0 < g)
  have hg0 : (g : ℝ) ≠ 0 := hgR.ne'
  have ha0 : 0 < a / g := div_pos ha hgR
  have ha1 : a / g < 1 / 2 := lt_of_le_of_lt (div_le_self ha.le (by exact_mod_cast hg)) ha2
  have H := (S.lemmaF_i ha0 ha1 (-(g * β)) (C / g)).mul_left (WeylTop.ee (β * C))
  have e : (fun s : ℤ => ((Hs a (β + (s : ℝ) / g) / g : ℝ) : ℂ) * WeylTop.ee ((β + (s : ℝ) / g) * C)) =
      (fun s : ℤ => WeylTop.ee (β * C) * (((a / g * S.sinc2 (a / g * ((s : ℝ) - -(g * β))) : ℝ) : ℂ) *
        WeylTop.ee ((s : ℝ) * (C / g)))) := by
    funext s
    rw [nx_Hs_eq]
    have e1 : a * (β + (s : ℝ) / g) = a / g * ((s : ℝ) - -(g * β)) := by
      field_simp; ring
    have e2 : (β + (s : ℝ) / g) * C = β * C + (s : ℝ) * (C / g) := by ring
    rw [e1, e2, WeylTop.ee_add]
    push_cast
    ring
  have hC : (g : ℝ) * (C / g) = C := by
    field_simp
  have ev : WeylTop.ee (β * C) * ((S.cutL (a / g) (C / g) : ℂ) *
      WeylTop.ee (-(g * β) * (C / g - round (C / g)))) =
      (S.cutL (a / g) (C / g) : ℂ) * WeylTop.ee (β * g * round (C / g)) := by
    have e3 : β * g * round (C / g) = β * C + -(g * β) * (C / g - round (C / g)) := by
      linear_combination β * hC
    rw [e3, WeylTop.ee_add]; ring
  rw [e, ← ev]
  exact H

/-- the sum over the address index `j` (round 6's trapezoid series, shifted by `σ`) -/
theorem nx_outer {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1) (σ θ : ℝ) :
    HasSum (fun j : ℤ => ((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ)) * WeylTop.ee ((j : ℝ) * θ))
      ((trap w h (θ - σ) : ℝ) : ℂ) := by
  have e : (fun j : ℤ => ((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ)) * WeylTop.ee ((j : ℝ) * θ)) =
      (fun j : ℤ => ((coef w h j : ℝ) : ℂ) * WeylTop.ee ((j : ℝ) * (θ - σ))) := by
    funext j
    rw [mul_assoc, ← WeylTop.ee_add]
    congr 2; ring
  rw [e]; exact trap_hasSum hh hhw hw1 (θ - σ)

/-! ## The three fibres -/

theorem nx_fiber_i {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (m g : ℕ) (R : ℤ) (A B : ℝ) (cU : ℤ → ℂ)
    (j s : ℤ) :
    HasSum (fun i : ℤ => nxTerm m g R a A B cU ((i, j), s))
      (cU j * ((Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g : ℝ) : ℂ) *
        WeylTop.ee (((j : ℝ) * R / m + (s : ℝ) / g) * (A + B - round B)) * (S.cutL a B : ℂ)) := by
  have H := (nx_inner ha ha2 ((j : ℝ) * R / m + (s : ℝ) / g) B).mul_left
    (cU j * ((Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g : ℝ) : ℂ) *
      WeylTop.ee (((j : ℝ) * R / m + (s : ℝ) / g) * A))
  have e : (fun i : ℤ => nxTerm m g R a A B cU ((i, j), s)) = fun i : ℤ =>
      cU j * ((Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g : ℝ) : ℂ) *
        WeylTop.ee (((j : ℝ) * R / m + (s : ℝ) / g) * A) *
        (((Hs a ((i : ℝ) - ((j : ℝ) * R / m + (s : ℝ) / g)) : ℝ) : ℂ) * WeylTop.ee ((i : ℝ) * B)) := by
    funext i
    simp only [nxTerm]
    rw [WeylTop.ee_add]
    push_cast
    ring
  rw [e]
  convert H using 1
  rw [show ((j : ℝ) * R / m + (s : ℝ) / g) * (A + B - round B) =
    ((j : ℝ) * R / m + (s : ℝ) / g) * A + ((j : ℝ) * R / m + (s : ℝ) / g) * (B - round B) by ring,
    WeylTop.ee_add]
  ring

theorem nx_fiber_s {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) {g : ℕ} (hg : 1 ≤ g) (m : ℕ) (R : ℤ)
    (C cL : ℝ) (c : ℂ) (j : ℤ) :
    HasSum (fun s : ℤ => c * ((Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g : ℝ) : ℂ) *
        WeylTop.ee (((j : ℝ) * R / m + (s : ℝ) / g) * C) * (cL : ℂ))
      (c * (cL : ℂ) * (S.cutL (a / g) (C / g) : ℂ) *
        WeylTop.ee ((j : ℝ) * ((R : ℝ) * g * round (C / g) / m))) := by
  have H := (nx_middle ha ha2 hg ((j : ℝ) * R / m) C).mul_left (c * (cL : ℂ))
  have e : (fun s : ℤ => c * ((Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g : ℝ) : ℂ) *
        WeylTop.ee (((j : ℝ) * R / m + (s : ℝ) / g) * C) * (cL : ℂ)) = fun s : ℤ => c * (cL : ℂ) *
        (((Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g : ℝ) : ℂ) *
          WeylTop.ee (((j : ℝ) * R / m + (s : ℝ) / g) * C)) := by
    funext s; ring
  rw [e]
  convert H using 1
  rw [show (j : ℝ) * ((R : ℝ) * g * round (C / g) / m) = (j : ℝ) * R / m * g * round (C / g) by ring]
  ring

theorem nx_fiber_j {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1) (σ θ : ℝ) (c₁ c₂ : ℂ) :
    HasSum (fun j : ℤ => ((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ)) * c₁ * c₂ *
        WeylTop.ee ((j : ℝ) * θ))
      (c₁ * c₂ * ((trap w h (θ - σ) : ℝ) : ℂ)) := by
  have H := (nx_outer hh hhw hw1 σ θ).mul_left (c₁ * c₂)
  have e : (fun j : ℤ => ((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ)) * c₁ * c₂ *
        WeylTop.ee ((j : ℝ) * θ)) =
      (fun j : ℤ => c₁ * c₂ * (((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ)) *
        WeylTop.ee ((j : ℝ) * θ))) := by
    funext j; ring
  rw [e]; exact H

/-! ## Absolute summability -/

theorem nx_norm (m g : ℕ) (R : ℤ) {a : ℝ} (ha : 0 ≤ a) (hg : 1 ≤ g) (A B : ℝ) (cU : ℤ → ℂ)
    (ι : (ℤ × ℤ) × ℤ) :
    ‖nxTerm m g R a A B cU ι‖ = ‖cU ι.1.2‖ * (Hs a ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g) / g *
      Hs a ((ι.1.1 : ℝ) - ((ι.1.2 : ℝ) * R / m + (ι.2 : ℝ) / g))) := by
  have hgR : (0 : ℝ) ≤ g := by positivity
  unfold nxTerm
  rw [norm_mul, norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (mul_nonneg (div_nonneg (nm_Hs_nonneg ha _) hgR) (nm_Hs_nonneg ha _))]

set_option maxHeartbeats 1000000 in
theorem nx_summable_norm {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) {g : ℕ} (hg : 1 ≤ g) (m : ℕ) (R : ℤ)
    (c : ℤ → ℝ) (hc0 : ∀ j, 0 ≤ c j) (hc : Summable c) :
    Summable (fun p : ℤ × (ℤ × ℤ) => c p.1 * (Hs a ((p.1 : ℝ) * R / m + (p.2.1 : ℝ) / g) / g *
      Hs a ((p.2.2 : ℝ) - ((p.1 : ℝ) * R / m + (p.2.1 : ℝ) / g)))) := by
  have hgR : (0 : ℝ) < g := by exact_mod_cast (by omega : 0 < g)
  have hN0 : ∀ (j s i : ℤ), 0 ≤ c j * (Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g *
      Hs a ((i : ℝ) - ((j : ℝ) * R / m + (s : ℝ) / g))) := fun j s i =>
    mul_nonneg (hc0 j) (mul_nonneg (div_nonneg (nm_Hs_nonneg ha.le _) hgR.le) (nm_Hs_nonneg ha.le _))
  have hfib : ∀ j : ℤ, HasSum (fun q : ℤ × ℤ => c j * (Hs a ((j : ℝ) * R / m + (q.1 : ℝ) / g) / g *
      Hs a ((q.2 : ℝ) - ((j : ℝ) * R / m + (q.1 : ℝ) / g)))) (c j) := by
    intro j
    have hin : ∀ s : ℤ, HasSum (fun i : ℤ => c j * (Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g *
        Hs a ((i : ℝ) - ((j : ℝ) * R / m + (s : ℝ) / g))))
        (c j * (Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g)) := by
      intro s
      have H := (nx_tent_one ha ha2 ((j : ℝ) * R / m + (s : ℝ) / g)).mul_left
        (c j * (Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g))
      rw [mul_one] at H
      convert H using 1
      funext i; ring
    have hout : HasSum (fun s : ℤ => c j * (Hs a ((j : ℝ) * R / m + (s : ℝ) / g) / g)) (c j) := by
      have H := (nx_tent_g ha ha2 hg ((j : ℝ) * R / m)).mul_left (c j)
      rw [mul_one] at H
      exact H
    have hs : Summable (fun q : ℤ × ℤ => c j * (Hs a ((j : ℝ) * R / m + (q.1 : ℝ) / g) / g *
        Hs a ((q.2 : ℝ) - ((j : ℝ) * R / m + (q.1 : ℝ) / g)))) := by
      have hp0 : (0 : ℤ × ℤ → ℝ) ≤ fun q : ℤ × ℤ => c j * (Hs a ((j : ℝ) * R / m + (q.1 : ℝ) / g) / g *
          Hs a ((q.2 : ℝ) - ((j : ℝ) * R / m + (q.1 : ℝ) / g))) := fun q => hN0 j q.1 q.2
      refine (summable_prod_of_nonneg hp0).mpr ⟨fun s => (hin s).summable, ?_⟩
      refine hout.summable.congr (fun s => ?_)
      exact ((hin s).tsum_eq).symm
    have h2 := hs.hasSum.prod_fiberwise hin
    have key := hs.hasSum
    rwa [← hout.unique h2] at key
  have hp0 : (0 : ℤ × (ℤ × ℤ) → ℝ) ≤ fun p : ℤ × (ℤ × ℤ) => c p.1 *
      (Hs a ((p.1 : ℝ) * R / m + (p.2.1 : ℝ) / g) / g *
        Hs a ((p.2.2 : ℝ) - ((p.1 : ℝ) * R / m + (p.2.1 : ℝ) / g))) := fun p => hN0 p.1 p.2.1 p.2.2
  refine (summable_prod_of_nonneg hp0).mpr ⟨fun j => (hfib j).summable, ?_⟩
  refine hc.congr (fun j => ?_)
  exact ((hfib j).tsum_eq).symm

/-! ## The expansion -/

set_option maxHeartbeats 1000000 in
/-- the triple series of SL (6) with `cU j = coef w h j · e(−jσ)` sums to
`cutL(a, B) · cutL(a/g, C/g) · trap(w, h, Rg·round(C/g)/m − σ)`, `C = A + B − round B` -/
theorem nx_expand {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) {g : ℕ} (hg : 1 ≤ g) (m : ℕ) (R : ℤ)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1) (σ A B : ℝ) :
    HasSum (nxTerm m g R a A B (fun j => ((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ))))
      ((S.cutL a B * S.cutL (a / g) ((A + B - round B) / g) *
        trap w h ((R : ℝ) * g * round ((A + B - round B) / g) / m - σ) : ℝ) : ℂ) := by
  apply nxEquiv.hasSum_iff.mp
  set cU : ℤ → ℂ := fun j => ((coef w h j : ℝ) : ℂ) * WeylTop.ee (-((j : ℝ) * σ)) with hcU
  have hcn : ∀ j : ℤ, ‖cU j‖ = |coef w h j| := by
    intro j; simp only [hcU]
    rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs]
  have hfs : Summable (nxTerm m g R a A B cU ∘ nxEquiv) := by
    apply Summable.of_norm
    refine (nx_summable_norm ha ha2 hg m R (fun j => |coef w h j|) (fun j => abs_nonneg _)
      (coef_summable hh)).congr ?_
    intro p
    show _ = ‖nxTerm m g R a A B cU ((p.2.2, p.1), p.2.1)‖
    simp only [nx_norm m g R ha.le hg A B, hcn]
  have hfibj : ∀ j : ℤ, HasSum (fun q : ℤ × ℤ => (nxTerm m g R a A B cU ∘ nxEquiv) (j, q))
      (cU j * (S.cutL a B : ℂ) * (S.cutL (a / g) ((A + B - round B) / g) : ℂ) *
        WeylTop.ee ((j : ℝ) * ((R : ℝ) * g * round ((A + B - round B) / g) / m))) := by
    intro j
    have hsj := hfs.prod_factor j
    have h2 := hsj.hasSum.prod_fiberwise (fun s => nx_fiber_i ha ha2 m g R A B cU j s)
    have h3 := nx_fiber_s ha ha2 hg m R (A + B - round B) (S.cutL a B) (cU j) j
    have key := hsj.hasSum
    rwa [← h3.unique h2] at key
  have h4 := hfs.hasSum.prod_fiberwise hfibj
  have h5 := nx_fiber_j hh hhw hw1 σ ((R : ℝ) * g * round ((A + B - round B) / g) / m)
    (S.cutL a B : ℂ) (S.cutL (a / g) ((A + B - round B) / g) : ℂ)
  have key := hfs.hasSum
  rw [← h5.unique h4] at key
  rw [Complex.ofReal_mul, Complex.ofReal_mul]
  exact key

/-! ## The vanishing on the window -/

theorem nx_cutL_lt {a y : ℝ} (ha : 0 < a) (hy : S.cutL a y ≠ 0) : |y - round y| < a := by
  by_contra hc
  push Not at hc
  apply hy
  unfold S.cutL WeylTop.distInt
  apply max_eq_left
  have : 1 ≤ |y - round y| / a := by rw [le_div_iff₀ ha]; linarith
  linarith

theorem nx_mid {u t a : ℝ} (h1 : |u| < a) (h2 : |u + t| < a) : |u + t / 2| + |t| / 2 < a := by
  obtain ⟨h1a, h1b⟩ := abs_lt.mp h1
  obtain ⟨h2a, h2b⟩ := abs_lt.mp h2
  rcases abs_cases (u + t / 2) with ⟨e1, _⟩ | ⟨e1, _⟩ <;>
  rcases abs_cases t with ⟨e2, _⟩ | ⟨e2, _⟩ <;> linarith

theorem nx_trap_pos {p c y : ℝ} (hc : 0 < c) (hy : |y - round y| < (p + c) / 2) : 0 < trap p c y := by
  unfold trap
  have h1 : 0 < ((p + c) / 2 - |y - round y|) / c := div_pos (by linarith) hc
  exact lt_of_lt_of_le (lt_min one_pos h1) (le_max_right _ _)

set_option maxHeartbeats 1000000 in
/-- (6) at a position of the window of a long end: the two tents and the address trapezoid cannot all be positive
(round 6's `vanish` with a trapezoid of plateau `1 − |t| − 2/(m+1)` under both tents) -/
theorem nx_vanish {m x E : ℕ} {ε Aw lo hi : ℤ} (W : Lumen.Address.Window m x E ε Aw lo hi) (hm : 0 < m)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) {a : ℝ} (ha : 0 < a)
    (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (harc : w + h < ((E : ℝ) - 5) / Lumen.Address.M m x)
    {k : ℤ} (hk : lo ≤ k) (hk' : k ≤ hi) (A B : ℝ)
    (hA : A = Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m)
    (hB : B = Lumen.Address.phase m x k / m + (ε * (x : ℝ) ^ 2 / m - 1 / 2)) :
    S.cutL a B * S.cutL (a / gN m x) ((A + B - round B) / gN m x) *
      trap w h ((R : ℝ) * gN m x * round ((A + B - round B) / gN m x) / m -
        ((Aw : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x) = 0 := by
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm
  have hg0 : 0 < gN m x := Nat.gcd_pos_of_pos_left _ hm
  have hgR : (0 : ℝ) < gN m x := by exact_mod_cast hg0
  have hg0' : (gN m x : ℝ) ≠ 0 := hgR.ne'
  have hp1 : 0 < 1 / ((m : ℝ) + 1) := by positivity
  have e2 : 2 / ((m : ℝ) + 1) = 2 * (1 / ((m : ℝ) + 1)) := by ring
  by_cases h1 : S.cutL a B = 0
  · rw [h1]; ring
  by_cases h2 : S.cutL (a / gN m x) ((A + B - round B) / gN m x) = 0
  · rw [h2]; ring
  have hu := nx_cutL_lt ha h1
  have hv := nx_cutL_lt (div_pos ha hgR) h2
  obtain ⟨b, hb⟩ : ∃ b : ℤ, b = round ((A + B - round B) / gN m x) := ⟨_, rfl⟩
  rw [← hb] at hv ⊢
  obtain ⟨u, hu_def⟩ : ∃ u : ℝ, u = B - round B := ⟨_, rfl⟩
  rw [← hu_def] at hu
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t = A - gN m x * (b : ℝ) := ⟨_, rfl⟩
  have hC : (gN m x : ℝ) * ((A + B - round B) / gN m x) = A + B - round B := by
    field_simp
  have htu : |u + t| < a := by
    have e : u + t = (gN m x : ℝ) * ((A + B - round B) / gN m x - b) := by
      rw [hu_def, ht, mul_sub, hC]; ring
    rw [e, abs_mul, abs_of_pos hgR]
    have hga : (gN m x : ℝ) * (a / gN m x) = a := by
      field_simp
    calc (gN m x : ℝ) * |(A + B - round B) / gN m x - b| < (gN m x : ℝ) * (a / gN m x) :=
          mul_lt_mul_of_pos_left hv hgR
      _ = a := hga
  obtain ⟨hu1, hu2⟩ := abs_lt.mp hu
  obtain ⟨htu1, htu2⟩ := abs_lt.mp htu
  have htlt : |t| < 2 * a := abs_lt.mpr ⟨by linarith, by linarith⟩
  obtain ⟨cc, hcc⟩ : ∃ cc : ℝ, cc = (1 - |t| - 2 / ((m : ℝ) + 1)) / 2 := ⟨_, rfl⟩
  have hc : 0 < cc := by rw [hcc]; linarith
  have he : Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m = t + gN m x * (b : ℝ) := by
    rw [ht, ← hA]; ring
  have hl : |t| + 2 / ((m : ℝ) + 1) ≤ 1 - cc - cc := by rw [hcc]; linarith
  have hV := F12S.R6.vanish (p := cc) W hm hR hh hc harc hk hk' he hl
  obtain ⟨n, hn⟩ : ∃ n : ℤ, Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) =
      Lumen.Address.phase m x k / m + ε * (x : ℝ) ^ 2 / m - n := by
    refine ⟨⌊Lumen.Address.phase m x k / m⌋ +
      ⌊Int.fract (Lumen.Address.phase m x k / m) + ε * (x : ℝ) ^ 2 / m⌋, ?_⟩
    unfold Lumen.Address.shifted Int.fract
    push_cast; ring
  have hy : |(Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + t / 2 - 1 / 2) -
      round (Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + t / 2 - 1 / 2)| < (cc + cc) / 2 := by
    have h1 := round_le (Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + t / 2 - 1 / 2)
      (round B - n)
    have e : Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + t / 2 - 1 / 2 -
        ((round B - n : ℤ) : ℝ) = u + t / 2 := by
      rw [hn, hu_def, hB]; push_cast; ring
    rw [e] at h1
    have h2 := nx_mid hu htu
    rw [hcc]; linarith
  have hpos := nx_trap_pos hc hy
  have hW0 : trap w h (((R * b : ℤ) : ℝ) / Lumen.Address.M m x -
      ((Aw : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x) = 0 := by
    rcases mul_eq_zero.mp hV with h0 | h0
    · exact h0
    · exact absurd h0 hpos.ne'
  have hM : (gN m x : ℝ) * (Lumen.Address.M m x : ℝ) = m := by
    exact_mod_cast Lumen.Address.gM (m := m) x
  have hMp : (0 : ℝ) < Lumen.Address.M m x := by exact_mod_cast Lumen.Address.M_pos hm x
  have hM0 : (Lumen.Address.M m x : ℝ) ≠ 0 := hMp.ne'
  have earg : (R : ℝ) * gN m x * b / m = ((R * b : ℤ) : ℝ) / Lumen.Address.M m x := by
    rw [← hM]; push_cast
    field_simp
  rw [earg, hW0, mul_zero]

/-- the expansion vanishes at a position of the window -/
theorem nx_point {m x E : ℕ} {ε Aw lo hi : ℤ} (W : Lumen.Address.Window m x E ε Aw lo hi) (hm : 0 < m)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) {a : ℝ} (ha : 0 < a)
    (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hw1 : w + h < 1)
    (harc : w + h < ((E : ℝ) - 5) / Lumen.Address.M m x)
    {k : ℤ} (hk : lo ≤ k) (hk' : k ≤ hi) (A B : ℝ)
    (hA : A = Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m)
    (hB : B = Lumen.Address.phase m x k / m + (ε * (x : ℝ) ^ 2 / m - 1 / 2)) :
    HasSum (nxTerm m (gN m x) R a A B (fun j => ((coef w h j : ℝ) : ℂ) *
      WeylTop.ee (-((j : ℝ) * (((Aw : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x))))) 0 := by
  have hg : 1 ≤ gN m x := Nat.gcd_pos_of_pos_left _ hm
  have ha2' : a < 1 / 2 := by
    have : 0 < 1 / ((m : ℝ) + 1) := by positivity
    linarith
  have H := nx_expand ha ha2' hg m R hh hhw hw1 (((Aw : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x) A B
  rw [nx_vanish W hm hR ha ha2 hh harc hk hk' A B hA hB, Complex.ofReal_zero] at H
  exact H

/-! ## `NMExpansion` -/

set_option maxHeartbeats 1000000 in
/-- the remaining goal of leg N3 (`NOTES-A.md`, Track N): proved as written -/
theorem nm_expansion : NMExpansion := by
  intro m x hm hx1 hxm hg hL a ha ha2 w h hh hhw hw1 harc
  have hm0 : 0 < m := by omega
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  obtain ⟨R, hR⟩ := Lumen.Address.inverse m x
  obtain ⟨_, ε, Aw, lo, hi, _, hlen, W⟩ := Lumen.Address.long (by omega : 440 < m) hx1 hxm hL
  have hbar8 : 8 ≤ bar m := by unfold bar cdiv; omega
  obtain ⟨_, _, hWl⟩ := Lumen.Address.Window.length W hm0 hbar8 le_rfl
  have h5m : (5 : ℝ) / m ≤ 5 / 16000000 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hmR
  have hgR1 : (1 : ℝ) ≤ gN m x := by exact_mod_cast hg
  have harc' : w + h < ((bar m : ℝ) - 5) / Lumen.Address.M m x := by
    have : (gN m x : ℝ) * (1 / 10 - 5 / 16000000) ≤ (gN m x : ℝ) * (1 / 10 - 5 / (m : ℝ)) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    linarith
  have hbarT : 2 * (((m + 9) / 10 - 5) / 2) + 5 ≤ bar m := by unfold bar cdiv; omega
  have hTz : (((2 * (((m + 9) / 10 - 5) / 2) + 5 : ℕ)) : ℤ) ≤ ((bar m : ℕ) : ℤ) := by exact_mod_cast hbarT
  have e0 : WeylTop.ee 0 = 1 := by simpa using WeylTop.ee_intCast 0
  refine ⟨R, hR, lo + (((((m + 9) / 10 - 5) / 2 : ℕ) : ℤ) - 1), ε * (x : ℝ) ^ 2 / m,
    ε * (x : ℝ) ^ 2 / m - 1 / 2,
    fun j => ((coef w h j : ℝ) : ℂ) *
      WeylTop.ee (-((j : ℝ) * (((Aw : ℝ) + ((bar m : ℝ) - 5) / 2) / Lumen.Address.M m x))),
    ?_, ?_, ?_⟩
  · intro j
    rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs]
  · simp [coef, e0]
  · intro v hv
    obtain ⟨hv1, hv2⟩ := abs_lt.mp hv
    have hk : lo ≤ lo + (((((m + 9) / 10 - 5) / 2 : ℕ) : ℤ) - 1) + v := by omega
    have hk' : lo + (((((m + 9) / 10 - 5) / 2 : ℕ) : ℤ) - 1) + v ≤ hi := by omega
    rw [nx_nmTerm_eq]
    exact nx_point W hm0 hR ha ha2 hh hhw hw1 harc' hk hk' _ _
      (by unfold Lumen.Address.phase; push_cast; ring) (by unfold Lumen.Address.phase; push_cast; ring)

end F12S.R8
