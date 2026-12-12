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
  /-- erratum E2 (a): `(V, x)` in the chamber (gives PROOF Definition 6.4: *distinct* multisets of at most three
  offsets have sums `Θ` apart; `Sep` alone allows equal sums of distinct multisets) -/
  hch : Chamber b (PP b) (Theta m M jmax ns) V x

/-! ### Auxiliary lemmas (legs EXPAND/AFFINE, runner EAF) -/

namespace Ex

open Fm

section gen

variable {σ : Type*} [DecidableEq σ]

theorem allS_X_ne {v w : σ} (h : w ≠ v) : AllS (fun s => s v = 0) (X w : MvPolynomial σ ℚ) :=
  AllS.of_eq_monomial rfl (by simp [Finsupp.single_apply, h])

theorem AllS.mul0 {v : σ} {p q : MvPolynomial σ ℚ} (hp : AllS (fun s => s v = 0) p)
    (hq : AllS (fun s => s v = 0) q) : AllS (fun s => s v = 0) (p * q) :=
  AllS.mul hp hq fun u w hu hw => by simp [hu, hw]

theorem AllS.pow0 {v : σ} {p : MvPolynomial σ ℚ} (hp : AllS (fun s => s v = 0) p) (k : ℕ) :
    AllS (fun s => s v = 0) (p ^ k) :=
  AllS.pow (Q := fun _ s => s v = 0) hp (by simp) (fun _ u w hu hw => by simp [hu, hw]) k

/-- the coefficient of `e^j` in `(c e + r)^j` when `r` does not contain the variable `v`, `e v = 1` -/
theorem coeff_pow_split {v : σ} {e : σ →₀ ℕ} (he : e v = 1) (c : ℚ)
    {r : MvPolynomial σ ℚ} (hr : AllS (fun s => s v = 0) r) (j : ℕ) :
    ((monomial e c + r) ^ j).coeff (j • e) = c ^ j := by
  have hle : ∀ k, AllS (fun s => s v ≤ k) ((monomial e c + r) ^ k) := by
    intro k
    refine AllS.pow (Q := fun k s => s v ≤ k) ?_ (by simp)
      (fun k u w hu hw => by simp only [Finsupp.add_apply] at *; omega) k
    exact AllS.add (AllS.of_eq_monomial rfl (by simp [he])) (hr.mono fun u hu => by simp [hu])
  induction j with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', coeff_mul, Finset.sum_eq_single (e, k • e)]
    · rw [MvPolynomial.coeff_add, coeff_monomial, if_pos rfl, coeff_eq_zero_of_allS hr (by simp [he]), add_zero, ih,
        pow_succ']
    · rintro ⟨u, w⟩ huw hne
      rw [Finset.HasAntidiagonal.mem_antidiagonal] at huw
      by_cases hw : w ∈ ((monomial e c + r) ^ k).support
      · have h1 := hle k w hw
        have h2 : u v + w v = k + 1 := by
          have := congrArg (fun f => f v) huw; simpa [he] using this
        rw [MvPolynomial.coeff_add, coeff_eq_zero_of_allS hr (by simp only; omega), add_zero, coeff_monomial]
        split_ifs with heu
        · subst heu; exfalso; apply hne
          rw [succ_nsmul'] at huw
          simp only at huw
          rw [add_left_cancel huw]
        · simp
      · rw [notMem_support_iff.1 hw, mul_zero]
    · intro h; exact absurd (by simp [Finset.HasAntidiagonal.mem_antidiagonal, succ_nsmul']) h

end gen

variable {q : ℕ}

theorem le_ldeg_T (s : Var q ns →₀ ℕ) : s .T ≤ ldeg s := by unfold ldeg; omega

theorem le_ldeg_hi (s : Var q ns →₀ ℕ) (ν : Fin ns) : s (.hi ν) ≤ ldeg s := by
  unfold ldeg
  have := Finset.single_le_sum (f := fun ν : Fin ns => s (.lo ν) + s (.hi ν) + s (.U ν) + s (.Vv ν) + s (.Ww ν))
    (fun _ _ => Nat.zero_le _) (Finset.mem_univ ν)
  omega

theorem allS_n0_lab {b m : ℕ} (M : Macro b) {v : Var b ns} (hv : v = .T ∨ ∃ ν, v = .hi ν) :
    AllS (fun s => s v = 0) (n0poly (ns := ns) b m M) := by
  refine (allS_n0 M).mono fun u ⟨_, hu⟩ => ?_
  rcases hv with rfl | ⟨ν, rfl⟩
  · have := le_ldeg_T u; omega
  · have := le_ldeg_hi u ν; omega

/-- `npoly = A_top Y^{m+1} T + (no T)` -/
theorem npoly_split_T {b m : ℕ} (M : Macro b) (H : High ns) :
    ∃ r, AllS (fun s => s (.T : Var b ns) = 0) r ∧
      npoly b m M H = monomial (Finsupp.single .T 1 + Finsupp.single .Y (m + 1)) (H.Atop : ℚ) + r := by
  refine ⟨n0poly b m M + (∑ ν : Fin ns, (C (L0 b : ℚ) * (X (.lo ν) + X (.hi ν) + X (.U ν) + X (.Vv ν))
      + C ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * X (.Ww ν))) * X .Y ^ (m + 1), ?_, ?_⟩
  · refine AllS.add (allS_n0_lab M (Or.inl rfl)) (AllS.mul0 (AllS.sum _ fun ν _ => ?_)
      (AllS.pow0 (allS_X_ne (by simp)) _))
    refine AllS.add (AllS.C_mul _ ?_) (AllS.C_mul _ (allS_X_ne (by simp)))
    exact (((allS_X_ne (by simp)).add (allS_X_ne (by simp))).add (allS_X_ne (by simp))).add
      (allS_X_ne (by simp))
  · rw [npoly_eq, Hplus, show monomial (Finsupp.single (Var.T : Var b ns) 1 + Finsupp.single .Y (m + 1))
      (H.Atop : ℚ) = C (H.Atop : ℚ) * X .T * X .Y ^ (m + 1) by
        rw [X_pow_eq_monomial, X, C_mul_monomial, monomial_mul_monomial, mul_one, mul_one]]
    ring

/-- `npoly = L₀ Y^{m+1} hi_ν + (no hi_ν)` -/
theorem npoly_split_hi {b m : ℕ} (M : Macro b) (H : High ns) (ν₀ : Fin ns) :
    ∃ r, AllS (fun s => s (.hi ν₀ : Var b ns) = 0) r ∧
      npoly b m M H = monomial (Finsupp.single (.hi ν₀) 1 + Finsupp.single .Y (m + 1)) (L0 b : ℚ) + r := by
  set f : Fin ns → MvPolynomial (Var b ns) ℚ := fun ν => C (L0 b : ℚ) * (X (.lo ν) + X (.hi ν) + X (.U ν)
    + X (.Vv ν)) + C ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * X (.Ww ν)
  refine ⟨n0poly b m M + (C (L0 b : ℚ) * (X (.lo ν₀) + X (.U ν₀) + X (.Vv ν₀))
      + C ((L0 b * aC b (H.ctype ν₀) : ℕ) : ℚ) * X (.Ww ν₀) + ∑ ν ∈ Finset.univ.erase ν₀, f ν
      + C (H.Atop : ℚ) * X .T) * X .Y ^ (m + 1), ?_, ?_⟩
  · refine AllS.add (allS_n0_lab M (Or.inr ⟨ν₀, rfl⟩)) (AllS.mul0 ?_ (AllS.pow0 (allS_X_ne (by simp)) _))
    refine AllS.add (AllS.add (AllS.add (AllS.C_mul _ ?_) (AllS.C_mul _ (allS_X_ne (by simp))))
      (AllS.sum _ fun ν hν => ?_)) (AllS.C_mul _ (allS_X_ne (by simp)))
    · exact ((allS_X_ne (by simp)).add (allS_X_ne (by simp))).add (allS_X_ne (by simp))
    · have hne : ν ≠ ν₀ := Finset.ne_of_mem_erase hν
      refine AllS.add (AllS.C_mul _ ?_) (AllS.C_mul _ (allS_X_ne (by simp)))
      exact (((allS_X_ne (by simp)).add (allS_X_ne (by simp [hne]))).add (allS_X_ne (by simp))).add
        (allS_X_ne (by simp))
  · rw [npoly_eq, Hplus, show monomial (Finsupp.single (Var.hi ν₀ : Var b ns) 1 + Finsupp.single .Y (m + 1))
      (L0 b : ℚ) = C (L0 b : ℚ) * X (.hi ν₀) * X .Y ^ (m + 1) by
        rw [X_pow_eq_monomial, X, C_mul_monomial, monomial_mul_monomial, mul_one, mul_one],
      ← Finset.add_sum_erase _ _ (Finset.mem_univ ν₀)]
    ring

theorem topSite_eq (b m ns j : ℕ) :
    topSite b m ns j = j • (Finsupp.single (.T : Var b ns) 1 + Finsupp.single .Y (m + 1)) := by
  rw [topSite, topM, smul_add, Finsupp.smul_single, Finsupp.smul_single, add_comm]; simp

theorem coeff_topSite {b m : ℕ} (M : Macro b) (H : High ns) (j : ℕ) :
    (npoly b m M H ^ j).coeff (topSite b m ns j) = (H.Atop : ℚ) ^ j := by
  obtain ⟨r, hr, he⟩ := npoly_split_T (m := m) M H
  rw [he, topSite_eq]
  exact coeff_pow_split (by simp) _ hr j

theorem triS_eq (b m : ℕ) (ν : Fin ns) :
    topM b m 3 + triS ν = 3 • (Finsupp.single (.hi ν : Var b ns) 1 + Finsupp.single .Y (m + 1)) := by
  rw [triS, topM, smul_add, Finsupp.smul_single, Finsupp.smul_single, add_comm]; simp

theorem coeff_triS {b m : ℕ} (M : Macro b) (H : High ns) (ν : Fin ns) :
    (npoly b m M H ^ 3).coeff (topM b m 3 + triS ν) = (L0 b : ℚ) ^ 3 := by
  obtain ⟨r, hr, he⟩ := npoly_split_hi (m := m) M H ν
  rw [he, triS_eq]
  exact coeff_pow_split (by simp) _ hr 3

theorem topSite_not_drop (b m ns j : ℕ) (hj : 1 ≤ j) : topSite b m ns j ∉ dropSet b m ns j := by
  unfold dropSet
  split_ifs
  · simp only [Finset.mem_image, Finset.mem_univ, true_and, not_exists]
    intro ν h
    have := congrArg (fun f => f .T) h
    simp [topSite, topM, triS, Finsupp.single_apply] at this; omega
  · simp

end Ex

/-- erratum E2 (b): the hypothesis `1 ≤ A_top` is needed (for `A_top = 0` the coefficient of `Y^{j(m+1)} T^j` in
`npoly ^ j` is `0`, so the top site is not a site) -/
theorem topSite_mem {M : Macro b} {H : High ns} {j : ℕ} (hA : 1 ≤ H.Atop) (hj : j = 2 ∨ j = 3) :
    topSite b m ns j ∈ siteSet b m M H j := by
  unfold siteSet
  refine Finset.mem_sdiff.2 ⟨Finset.mem_union_left _ (mem_support_iff.2 ?_), Ex.topSite_not_drop _ _ _ _ (by omega)⟩
  rw [Ex.coeff_topSite]
  have : (0 : ℚ) < H.Atop := by exact_mod_cast hA
  positivity

namespace Ex

open Fm

/-- the label part of the root as a natural number -/
def HpN (b : ℕ) (E : HighExp ns) (H : High ns) : ℕ :=
  ∑ ν : Fin ns, (L0 b * (b ^ E.elo ν + b ^ E.ehi ν + b ^ E.eU ν + b ^ E.eV ν) + L0 b * aC b (H.ctype ν) * b ^ E.eW ν)
    + H.Atop * b ^ E.eT

/-- the root as an integer (Definition 3.0 with `R = ((B − 1)/d)(B^m + 1)`) -/
def nZ (b m V : ℕ) (x : ℕ → ℕ) (M : Macro b) (H : High ns) (E : HighExp ns) : ℤ :=
  (((b ^ V - 1) / dd b : ℕ) : ℤ) * ((b : ℤ) ^ (V * m) + 1)
    + ∑ i ∈ range m, (M.C i * (b : ℤ) ^ (V * i) + ∑ j : Fin b, M.Dm i j * (b : ℤ) ^ (V * i) * (b : ℤ) ^ x j)
    + ((M.Hc : ℤ) + HpN b E H) * (b : ℤ) ^ (V * (m + 1))

theorem evalB_Hplus {b V : ℕ} {x : ℕ → ℕ} (E : HighExp ns) (H : High ns) :
    evalB b V x E (Hplus b H) = (HpN b E H : ℚ) := by
  simp [Hplus, HpN, evalB, vpos]

theorem evalB_Cpoly {b m V : ℕ} {x : ℕ → ℕ} (E : HighExp ns) (M : Macro b) :
    evalB b V x E (Cpoly (ns := ns) b m M) =
      ∑ i ∈ range m, ((M.C i : ℚ) * (b : ℚ) ^ (V * i) + ∑ j : Fin b, (M.Dm i j : ℚ) * (b : ℚ) ^ (V * i) * (b : ℚ) ^ x j) := by
  simp [Cpoly, evalB, vpos, pow_mul]

theorem evalB_Rpoly {b m V : ℕ} {x : ℕ → ℕ} (E : HighExp ns) :
    evalB b V x E (Rpoly (ns := ns) b m) =
      ((dd b : ℚ))⁻¹ * (((b : ℚ) ^ V) ^ (m + 1) + (b : ℚ) ^ V - ((b : ℚ) ^ V) ^ m - 1) := by
  simp [Rpoly, evalB, vpos]

theorem evalB_npoly_eq {b m V : ℕ} {x : ℕ → ℕ} (E : HighExp ns) (M : Macro b) (H : High ns) :
    evalB b V x E (npoly b m M H) = ((dd b : ℚ))⁻¹ * (((b : ℚ) ^ V) ^ (m + 1) + (b : ℚ) ^ V - ((b : ℚ) ^ V) ^ m - 1)
      + ∑ i ∈ range m, ((M.C i : ℚ) * (b : ℚ) ^ (V * i) + ∑ j : Fin b, (M.Dm i j : ℚ) * (b : ℚ) ^ (V * i) * (b : ℚ) ^ x j)
      + ((M.Hc : ℚ) + HpN b E H) * ((b : ℚ) ^ V) ^ (m + 1) := by
  rw [npoly_eq, n0poly, map_add, map_add, map_add, map_mul, map_mul, evalB_Rpoly, evalB_Cpoly, evalB_Hplus]
  simp [evalB, vpos]; ring

/-- `d³ ∣ b^V − 1` when `P ∣ V` -/
theorem dd3_dvd {b V : ℕ} (hb : 3 ≤ b) (hV : PP b ∣ V) : dd b ^ 3 ∣ b ^ V - 1 := by
  obtain ⟨t, rfl⟩ := hV
  have h1 : b ^ PP b ≡ 1 [MOD dd b ^ 3] := pow_PP_mod hb
  have h2 := h1.pow t
  rw [one_pow, ← pow_mul] at h2
  exact (Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ (by omega))).1 h2.symm

theorem nZ_cast {b m V : ℕ} {x : ℕ → ℕ} (hb : 3 ≤ b) (hV : PP b ∣ V) (E : HighExp ns) (M : Macro b) (H : High ns) :
    ((nZ b m V x M H E : ℤ) : ℚ) = evalB b V x E (npoly b m M H) := by
  have hd : dd b ∣ b ^ V - 1 := (Dvd.intro_left _ rfl : dd b ∣ dd b ^ 3).trans (dd3_dvd hb hV)
  have hd0 : (dd b : ℚ) ≠ 0 := by have := dd_pos hb; positivity
  have h1 : 1 ≤ b ^ V := Nat.one_le_pow _ _ (by omega)
  obtain ⟨k, hk⟩ := hd
  have hk' : (b ^ V - 1) / dd b = k := by rw [hk, Nat.mul_div_cancel_left _ (dd_pos hb)]
  have hkq : ((b : ℚ) ^ V) = dd b * k + 1 := by
    have : b ^ V = dd b * k + 1 := by omega
    exact_mod_cast this
  rw [evalB_npoly_eq, nZ, hk']
  push_cast
  simp only [pow_mul]
  rw [hkq]
  field_simp
  ring

/-- the lower bound `n ≥ A_top b^T B^{m+1}` (PROOF Lemma 6.5 (S3), (S4)) -/
theorem evalB_npoly_ge {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) (η : Fin ns → Bool) :
    (H.Atop : ℚ) * (b : ℚ) ^ TT m M jmax ns * ((b : ℚ) ^ V) ^ (m + 1)
      ≤ evalB b V x (hexp m M jmax ns η) (npoly b m M H) := by
  obtain ⟨hm, hMB, hH, hsep, -⟩ := h
  have hb := hH.hb
  rw [evalB_npoly_eq]
  set B : ℚ := (b : ℚ) ^ V with hBdef
  set Xm : ℚ := (b : ℚ) ^ x (b - 1)
  have hb' : (20 : ℚ) ≤ b := by exact_mod_cast hb
  have hdle : (dd b : ℚ) ≤ 2 * ((b : ℚ) - 1) := by
    have : dd b ≤ 2 * (b - 1) := by unfold dd; split_ifs <;> omega
    have h' : ((2 * (b - 1) : ℕ) : ℚ) = 2 * ((b : ℚ) - 1) := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
    rw [← h']; exact_mod_cast this
  have hd0 : (0 : ℚ) < dd b := by have := dd_pos (b := b) (by omega); exact_mod_cast this
  have hXm1 : 1 ≤ Xm := one_le_pow₀ (by linarith)
  -- `V ≥ x_q + 4`
  have hΘ : 4 ≤ Theta m M jmax ns := by
    have hP : 1 ≤ PP b := Arith.PP_pos (by omega)
    have hdd : 2 ≤ dd b := by unfold dd; split_ifs <;> omega
    have : 8 ≤ PP b := by unfold PP; calc 8 = 2 ^ 3 := by norm_num
                                        _ ≤ dd b ^ 3 := Nat.pow_le_pow_left hdd 3
    unfold Theta wW; nlinarith [Nat.zero_le (Nat.log b (2 * dd b ^ 3 * Acal m M jmax)), Nat.zero_le (TT m M jmax ns)]
  have hV : x (b - 1) + 4 ≤ V := by have := hsep.2.2.2.2.2.1; omega
  have hBX : (b : ℚ) ^ 4 * Xm ≤ B := by
    rw [← pow_add, hBdef]; exact pow_le_pow_right₀ (by linarith) (by omega)
  have hxj : ∀ j : Fin b, (b : ℚ) ^ x j ≤ Xm := by
    intro j
    apply pow_le_pow_right₀ (by linarith)
    have hj := j.2
    rcases Nat.lt_or_ge (j : ℕ) (b - 1) with hlt | hge
    · exact (hsep.2.2.2.1 (Set.mem_Iio.2 hj) (Set.mem_Iio.2 (by omega)) hlt).le
    · rw [show (j : ℕ) = b - 1 by omega]
  have hB2 : 2 ≤ B := by nlinarith [pow_le_pow_left₀ (by norm_num : (0:ℚ) ≤ 2) (by linarith : (2:ℚ) ≤ b) 4]
  -- the `C` part
  have hCpart : -(2 * ((b : ℚ) - 1) * b * Xm) * ∑ i ∈ range m, B ^ i ≤
      ∑ i ∈ range m, ((M.C i : ℚ) * (b : ℚ) ^ (V * i) + ∑ j : Fin b, (M.Dm i j : ℚ) * (b : ℚ) ^ (V * i) * (b : ℚ) ^ x j) := by
    rw [neg_mul, ← neg_mul, Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi => ?_
    have hi' := Finset.mem_range.1 hi
    have hCi : (0 : ℚ) ≤ M.C i := by
      have h2 : (0 : ℤ) ≤ M.C i := le_trans (by omega) (hMB.1 i hi').1
      exact_mod_cast h2
    have hBi : (b : ℚ) ^ (V * i) = B ^ i := by rw [pow_mul]
    rw [hBi]
    have hBi0 : 0 ≤ B ^ i := by positivity
    have hsum : -(2 * ((b : ℚ) - 1)) * (b * Xm) * B ^ i ≤ ∑ j : Fin b, (M.Dm i j : ℚ) * B ^ i * (b : ℚ) ^ x j := by
      have : ∑ j : Fin b, -(2 * ((b : ℚ) - 1)) * B ^ i * Xm ≤ ∑ j : Fin b, (M.Dm i j : ℚ) * B ^ i * (b : ℚ) ^ x j := by
        refine Finset.sum_le_sum fun j _ => ?_
        have hD := (hMB.2.1 i hi' j).1
        have hD' : -(2 * ((b : ℚ) - 1)) ≤ M.Dm i j := by
          have : ((-2 * ((b : ℤ) - 1) : ℤ) : ℚ) ≤ (M.Dm i j : ℚ) := by exact_mod_cast hD
          push_cast at this; linarith
        have hxj' := hxj j
        have hD0 : (M.Dm i j : ℚ) ≤ 0 := by
          have := (hMB.2.1 i hi' j).2
          have : (M.Dm i j : ℚ) ≤ ((-((b : ℤ) - 1) - 1 : ℤ) : ℚ) := by exact_mod_cast this
          push_cast at this; linarith
        have e1 := mul_le_mul_of_nonpos_left hxj' hD0
        have e2 := mul_le_mul_of_nonneg_right hD' (by linarith : (0 : ℚ) ≤ Xm)
        have := mul_le_mul_of_nonneg_right (e2.trans e1) hBi0
        linarith
      simpa [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_comm, mul_assoc,
        mul_left_comm] using this
    nlinarith [mul_nonneg hCi hBi0]
  -- the label part
  have hHp : (H.Atop : ℚ) * (b : ℚ) ^ TT m M jmax ns ≤ HpN b (hexp m M jmax ns η) H := by
    have : H.Atop * b ^ TT m M jmax ns ≤ HpN b (hexp m M jmax ns η) H := by
      unfold HpN; simp only [hexp]; omega
    exact_mod_cast this
  have hS : 0 ≤ ∑ i ∈ range m, B ^ i := Finset.sum_nonneg fun i _ => by positivity
  have hgeom : (∑ i ∈ range m, B ^ i) * (B - 1) = B ^ m - 1 := geom_sum_mul B m
  have hR : 2 * ((b : ℚ) - 1) * b * Xm * ∑ i ∈ range m, B ^ i ≤
      ((dd b : ℚ))⁻¹ * (B ^ (m + 1) + B - B ^ m - 1) := by
    rw [show B ^ (m + 1) + B - B ^ m - 1 = (B - 1) * (B ^ m - 1) + 2 * (B - 1) by ring, ← hgeom]
    have key : 2 * ((b : ℚ) - 1) * b * Xm * dd b ≤ (B - 1) * (B - 1) := by
      have hb1 : (0 : ℚ) ≤ (b : ℚ) - 1 := by linarith
      have h1 := mul_le_mul_of_nonneg_left hdle (by positivity : (0:ℚ) ≤ 2 * ((b : ℚ) - 1) * b * Xm)
      have h2 : 4 * ((b : ℚ) - 1) ^ 2 * b ≤ (b : ℚ) ^ 4 / 2 := by
        have : ((b : ℚ) - 1) ^ 2 ≤ (b : ℚ) ^ 2 := by nlinarith
        have h8 : 8 * (b : ℚ) ^ 3 ≤ (b : ℚ) ^ 4 := by
          have : (0 : ℚ) ≤ (b : ℚ) ^ 3 := by positivity
          nlinarith
        nlinarith [mul_le_mul_of_nonneg_right this (by linarith : (0 : ℚ) ≤ 4 * b)]
      have h3 := mul_le_mul_of_nonneg_right h2 (by linarith : (0 : ℚ) ≤ Xm)
      nlinarith
    rw [le_inv_mul_iff₀ hd0]
    nlinarith [mul_le_mul_of_nonneg_right key hS]
  have hHc : (0 : ℚ) ≤ M.Hc := by positivity
  have hBm : 0 ≤ B ^ (m + 1) := by positivity
  nlinarith [mul_le_mul_of_nonneg_right hHp hBm, mul_nonneg hHc hBm]

end Ex

namespace Ex

open Fm

/-- the integer root at a setting: its value, its lower bound -/
theorem nR_spec {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (η : Fin ns → Bool) :
    ((nR m M jmax H η V x : ℕ) : ℚ) = evalB b V x (hexp m M jmax ns η) (npoly b m M H) ∧
      ((nR m M jmax H η V x : ℕ) : ℤ) = nZ b m V x M H (hexp m M jmax ns η) ∧
      (H.Atop : ℚ) * (b : ℚ) ^ TT m M jmax ns * ((b : ℚ) ^ V) ^ (m + 1) ≤ nR m M jmax H η V x ∧
      1 ≤ nR m M jmax H η V x := by
  have hb := h.hH.hb
  have hcast := nZ_cast (m := m) (x := x) (by omega) h.hsep.1 (hexp m M jmax ns η) M H
  have hge := evalB_npoly_ge h η
  have hA1 : (1 : ℚ) ≤ H.Atop := by exact_mod_cast h.hH.hAtop1
  have hb1 : (1 : ℚ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have hpos1 : 1 ≤ (H.Atop : ℚ) * (b : ℚ) ^ TT m M jmax ns * ((b : ℚ) ^ V) ^ (m + 1) := by
    have h1 : (1 : ℚ) ≤ (b : ℚ) ^ TT m M jmax ns := one_le_pow₀ hb1
    have h2 : (1 : ℚ) ≤ ((b : ℚ) ^ V) ^ (m + 1) := one_le_pow₀ (one_le_pow₀ hb1)
    nlinarith [mul_le_mul h1 h2 (by norm_num) (by linarith), mul_le_mul_of_nonneg_right hA1 (by positivity : (0:ℚ) ≤ (b : ℚ) ^ TT m M jmax ns * ((b : ℚ) ^ V) ^ (m + 1))]
  have hev := evalB_npoly (m := m) (V := V) (x := x) M H (hexp m M jmax ns η) ⟨_, hcast.symm⟩ (by linarith)
  have e1 : ((nR m M jmax H η V x : ℕ) : ℚ) = evalB b V x (hexp m M jmax ns η) (npoly b m M H) := hev.symm
  refine ⟨e1, ?_, e1 ▸ hge, ?_⟩
  · have : (((nR m M jmax H η V x : ℕ) : ℤ) : ℚ) = ((nZ b m V x M H (hexp m M jmax ns η) : ℤ) : ℚ) := by
      rw [hcast, ← e1]; norm_cast
    exact_mod_cast this
  · have : (1 : ℚ) ≤ (nR m M jmax H η V x : ℚ) := by rw [e1]; linarith
    exact_mod_cast this

theorem sub_one_dvd_pow {b : ℕ} (k : ℕ) : ((b : ℤ) - 1) ∣ (b : ℤ) ^ k - 1 := by
  simpa using sub_dvd_pow_sub_pow (b : ℤ) 1 k

end Ex

namespace Ex

/-! #### The nominal key `tsum` is `ε₀` times an integer that determines the offsets (all `b`) -/

theorem base4_inj : ∀ (n : ℕ) (z z' : Fin n → ℕ), (∀ j, z j ≤ 3) → (∀ j, z' j ≤ 3) →
    ∑ j, z j * 4 ^ (j : ℕ) = ∑ j, z' j * 4 ^ (j : ℕ) → z = z' := by
  intro n
  induction n with
  | zero => intro z z' _ _ _; funext j; exact j.elim0
  | succ n ih =>
    intro z z' hz hz' h
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ] at h
    simp only [Fin.val_zero, pow_zero, mul_one, Fin.val_succ, pow_succ] at h
    have e1 : ∑ x : Fin n, z x.succ * (4 ^ (x : ℕ) * 4) = 4 * ∑ x : Fin n, z x.succ * 4 ^ (x : ℕ) := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    have e2 : ∑ x : Fin n, z' x.succ * (4 ^ (x : ℕ) * 4) = 4 * ∑ x : Fin n, z' x.succ * 4 ^ (x : ℕ) := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e1, e2] at h
    have h0 := hz 0; have h0' := hz' 0
    have hz0 : z 0 = z' 0 := by omega
    have hrest : ∑ x : Fin n, z x.succ * 4 ^ (x : ℕ) = ∑ x : Fin n, z' x.succ * 4 ^ (x : ℕ) := by omega
    have := ih (fun j => z j.succ) (fun j => z' j.succ) (fun j => hz _) (fun j => hz' _) hrest
    funext j
    refine Fin.cases hz0 (fun i => ?_) j
    exact congrFun this i

/-- the integer weight of offset `j` (`t⁰_j = ε₀ (cw j − 1)`) -/
def cw (b j : ℕ) : ℕ := 4 ^ (b + 2) * (N1 b + j) + 4 ^ (b + 1) + 4 ^ j

theorem t0_eq (b j : ℕ) : t0 b j = eps0 b * ((cw b j : ℚ) - 1) := by
  have hN : (N1 b : ℚ) + 1 / 4 ≠ 0 := by positivity
  unfold t0 eps0 sig cw
  push_cast
  field_simp
  ring

/-- the integer key of an offset vector -/
def keyN (b : ℕ) (z : Fin b → ℕ) : ℕ := ∑ j, z j * cw b j - ∑ j, z j

theorem keyN_le (b : ℕ) (z : Fin b → ℕ) : ∑ j, z j ≤ ∑ j, z j * cw b j :=
  Finset.sum_le_sum fun j _ => Nat.le_mul_of_pos_right _ (by unfold cw; positivity)

theorem sum_t0_eq (b : ℕ) (z : Fin b → ℕ) :
    ∑ j : Fin b, (z j : ℚ) * t0 b j = eps0 b * (keyN b z : ℚ) := by
  rw [keyN, Nat.cast_sub (keyN_le b z)]
  simp only [t0_eq]
  push_cast
  rw [mul_sub, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun j _ => by ring

theorem keyN_inj {b : ℕ} {z z' : Fin b → ℕ} (hz : ∑ j, z j ≤ 3) (hz' : ∑ j, z' j ≤ 3)
    (h : keyN b z = keyN b z') : z = z' := by
  -- `keyN = 4^{b+1} Q + R`, `R = F − K < 4^{b+1}`
  have split : ∀ y : Fin b → ℕ, ∑ j, y j ≤ 3 → keyN b y = 4 ^ (b + 1) * (4 * ((∑ j, y j) * N1 b + ∑ j, y j * (j : ℕ))
      + ∑ j, y j) + (∑ j, y j * 4 ^ (j : ℕ) - ∑ j, y j) ∧ ∑ j, y j ≤ ∑ j, y j * 4 ^ (j : ℕ) ∧
      ∑ j, y j * 4 ^ (j : ℕ) - ∑ j, y j < 4 ^ (b + 1) := by
    intro y hy
    have hF1 : ∑ j, y j ≤ ∑ j, y j * 4 ^ (j : ℕ) :=
      Finset.sum_le_sum fun j _ => Nat.le_mul_of_pos_right _ (by positivity)
    have hF2 : ∑ j, y j * 4 ^ (j : ℕ) ≤ (∑ j, y j) * 4 ^ b := by
      rw [Finset.sum_mul]
      exact Finset.sum_le_sum fun j _ => Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) j.2.le)
    have h4 : 4 ^ (b + 1) = 4 * 4 ^ b := by ring
    have hsum : ∑ j, y j * cw b j = 4 ^ (b + 2) * ((∑ j, y j) * N1 b + ∑ j, y j * (j : ℕ))
        + (∑ j, y j) * 4 ^ (b + 1) + ∑ j, y j * 4 ^ (j : ℕ) := by
      have ht : ∀ j : Fin b, y j * cw b j
          = 4 ^ (b + 2) * (y j * N1 b + y j * (j : ℕ)) + y j * 4 ^ (b + 1) + y j * 4 ^ (j : ℕ) := by
        intro j; unfold cw; ring
      rw [Finset.sum_congr rfl fun j _ => ht j, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
        Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul]
    refine ⟨?_, hF1, ?_⟩
    · unfold keyN; rw [hsum, Nat.add_sub_assoc hF1]; ring
    · have : (∑ j, y j) * 4 ^ b ≤ 3 * 4 ^ b := Nat.mul_le_mul_right _ hy
      have hW : 0 < 4 ^ b := by positivity
      calc _ ≤ ∑ j, y j * 4 ^ (j : ℕ) := Nat.sub_le _ _
        _ ≤ (∑ j, y j) * 4 ^ b := hF2
        _ ≤ 3 * 4 ^ b := this
        _ < 4 ^ (b + 1) := by rw [h4]; omega
  obtain ⟨e, hF, hR⟩ := split z hz
  obtain ⟨e', hF', hR'⟩ := split z' hz'
  rw [e, e'] at h
  have hdiv := congrArg (· / 4 ^ (b + 1)) h
  have hmod := congrArg (· % 4 ^ (b + 1)) h
  simp only [Nat.mul_add_div (by positivity : 0 < 4 ^ (b + 1)), Nat.div_eq_of_lt hR, Nat.div_eq_of_lt hR',
    Nat.mul_add_mod, Nat.mod_eq_of_lt hR, Nat.mod_eq_of_lt hR', add_zero] at hdiv hmod
  have hK : ∑ j, z j = ∑ j, z' j := by omega
  have hFF : ∑ j, z j * 4 ^ (j : ℕ) = ∑ j, z' j * 4 ^ (j : ℕ) := by omega
  exact base4_inj b z z' (fun j => le_trans (Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)) hz)
    (fun j => le_trans (Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)) hz') hFF

theorem eps0_pos (b : ℕ) : 0 < eps0 b := by unfold eps0 sig; positivity

/-- distinct offset vectors of mass `≤ 3` have nominal sums at least `ε₀` apart (all `b`) -/
theorem sum_t0_sep {b : ℕ} {z z' : Fin b → ℕ} (hz : ∑ j, z j ≤ 3) (hz' : ∑ j, z' j ≤ 3) (hne : z ≠ z') :
    eps0 b ≤ |∑ j : Fin b, (z j : ℚ) * t0 b j - ∑ j : Fin b, (z' j : ℚ) * t0 b j| := by
  rw [sum_t0_eq, sum_t0_eq, ← mul_sub, abs_mul, abs_of_pos (eps0_pos b)]
  have hk : keyN b z ≠ keyN b z' := fun h => hne (keyN_inj hz hz' h)
  have : (1 : ℚ) ≤ |(keyN b z : ℚ) - keyN b z'| := by
    have : (1 : ℤ) ≤ |(keyN b z : ℤ) - keyN b z'| := Int.one_le_abs (by omega)
    exact_mod_cast this
  nlinarith [eps0_pos b]

end Ex

namespace Ex

open Fm

/-! #### Macro part, label part, positions (`mono_split`, `mpos_split` of BLUEPRINT §7.1 risk 2) -/

section split

variable {q : ℕ}

theorem macroPart_apply (s : Var q ns →₀ ℕ) (v : Var q ns) :
    macroPart s v = if isMacroVar v = true then s v else 0 := rfl

@[simp] theorem macroPart_Y (s : Var q ns →₀ ℕ) : macroPart s .Y = s .Y := by
  simp [macroPart_apply, isMacroVar]
@[simp] theorem macroPart_Z (s : Var q ns →₀ ℕ) (j : Fin q) : macroPart s (.Z j) = s (.Z j) := by
  simp [macroPart_apply, isMacroVar]
theorem macroPart_lab (s : Var q ns →₀ ℕ) {v : Var q ns} (hv : IsLab v) : macroPart s v = 0 := by
  cases v <;> simp_all [IsLab, macroPart_apply, isMacroVar]

theorem labelPart_apply (s : Var q ns →₀ ℕ) (v : Var q ns) : labelPart s v = s v - macroPart s v := by
  simp [labelPart]

theorem macroPart_le (s : Var q ns →₀ ℕ) (v : Var q ns) : macroPart s v ≤ s v := by
  cases v <;> simp [macroPart_apply, isMacroVar]

theorem mono_split (s : Var q ns →₀ ℕ) : macroPart s + labelPart s = s := by
  ext v; rw [Finsupp.add_apply, labelPart_apply]; have := macroPart_le s v; omega

theorem macroPart_idem (s : Var q ns →₀ ℕ) : macroPart (macroPart s) = macroPart s := by
  ext v; cases v <;> simp [macroPart_apply, isMacroVar]

@[simp] theorem zdeg_macroPart (s : Var q ns →₀ ℕ) : zdeg (macroPart s) = zdeg s := by simp [zdeg]
@[simp] theorem ldeg_macroPart (s : Var q ns →₀ ℕ) : ldeg (macroPart s) = 0 := by
  simp [ldeg, macroPart_lab _ (v := .T) trivial, fun ν => macroPart_lab s (v := .lo ν) trivial,
    fun ν => macroPart_lab s (v := .hi ν) trivial, fun ν => macroPart_lab s (v := .U ν) trivial,
    fun ν => macroPart_lab s (v := .Vv ν) trivial, fun ν => macroPart_lab s (v := .Ww ν) trivial]
@[simp] theorem ldeg_labelPart (s : Var q ns →₀ ℕ) : ldeg (labelPart s) = ldeg s := by
  have := ldeg_add (macroPart s) (labelPart s); rw [mono_split, ldeg_macroPart] at this; omega
@[simp] theorem zdeg_labelPart (s : Var q ns →₀ ℕ) : zdeg (labelPart s) = 0 := by
  have := zdeg_add (macroPart s) (labelPart s); rw [mono_split, zdeg_macroPart] at this; omega
@[simp] theorem labelPart_Y (s : Var q ns →₀ ℕ) : labelPart s .Y = 0 := by simp [labelPart_apply]

theorem isPattern_labelPart {s : Var q ns →₀ ℕ} (hs : ldeg s ≤ 3) : IsPattern (labelPart s) := by
  refine ⟨fun v hv => ?_, by simpa using hs⟩
  rw [Finsupp.mem_support_iff, labelPart_apply] at hv
  cases v <;> simp_all [isLabel]

/-- a macro monomial is determined by its `Y`- and `Z`-entries -/
theorem macro_ext {μ μ' : Var q ns →₀ ℕ} (hμ : macroPart μ = μ) (hμ' : macroPart μ' = μ')
    (hY : μ .Y = μ' .Y) (hZ : ∀ j, μ (.Z j) = μ' (.Z j)) : μ = μ' := by
  ext v
  cases v with
  | Y => exact hY
  | Z j => exact hZ j
  | _ => rw [← hμ, ← hμ', macroPart_lab μ (by trivial), macroPart_lab μ' (by trivial)]

@[simp] theorem mpos_zero (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) : mpos V x E (0 : Var q ns →₀ ℕ) = 0 := by
  simp [mpos]

@[simp] theorem mpos_single (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (v : Var q ns) (k : ℕ) :
    mpos V x E (Finsupp.single v k) = k * vpos V x E v := by
  simp [mpos]

theorem mpos_sum {ι : Type*} (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (t : Finset ι) (f : ι → Var q ns →₀ ℕ) :
    mpos V x E (∑ i ∈ t, f i) = ∑ i ∈ t, mpos V x E (f i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | insert a t ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, mpos_add, ih]

theorem zdeg_sum {ι : Type*} (t : Finset ι) (f : ι → Var q ns →₀ ℕ) :
    zdeg (∑ i ∈ t, f i) = ∑ i ∈ t, zdeg (f i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | insert a t ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, zdeg_add, ih]

theorem ldeg_sum {ι : Type*} (t : Finset ι) (f : ι → Var q ns →₀ ℕ) :
    ldeg (∑ i ∈ t, f i) = ∑ i ∈ t, ldeg (f i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | insert a t ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, ldeg_add, ih]

/-- the macro form of a macro monomial -/
theorem macro_form {μ : Var q ns →₀ ℕ} (hμ : macroPart μ = μ) :
    μ = Finsupp.single .Y (μ .Y) + ∑ j : Fin q, Finsupp.single (.Z j) (μ (.Z j)) := by
  ext v
  rw [Finsupp.add_apply, Finsupp.finsetSum_apply]
  cases v with
  | Y => simp [Finsupp.single_apply]
  | Z j => simp [Finsupp.single_apply]
  | _ => rw [← hμ, macroPart_lab μ (by trivial)]; simp [Finsupp.single_apply]

theorem mpos_macro (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) {μ : Var q ns →₀ ℕ} (hμ : macroPart μ = μ) :
    mpos V x E μ = μ .Y * V + ∑ j : Fin q, μ (.Z j) * x j := by
  conv_lhs => rw [macro_form hμ]
  rw [mpos_add, mpos_sum]
  simp [vpos]

theorem mpos_split (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var q ns →₀ ℕ) :
    mpos V x E s = mpos V x E (macroPart s) + mpos V x E (labelPart s) := by
  conv_lhs => rw [← mono_split s]
  rw [mpos_add]

/-- the summand of `macroMono` -/
noncomputable def gO (o : Option (Fin q)) : Var q ns →₀ ℕ := o.elim 0 (fun l => Finsupp.single (.Z l) 1)

theorem macroMono_eq {j a : ℕ} (f : Fin j → Option (Fin q)) :
    macroMono (ns := ns) a f = Finsupp.single .Y a + ∑ i, gO (f i) := by
  unfold macroMono; congr 1; refine Finset.sum_congr rfl fun i _ => ?_; cases f i <;> rfl

theorem gO_lab (o : Option (Fin q)) {v : Var q ns} (hv : IsLab v) : gO o v = 0 := by
  cases o <;> cases v <;> simp_all [gO, IsLab, Finsupp.single_apply]
theorem gO_Y (o : Option (Fin q)) : gO (ns := ns) o .Y = 0 := by cases o <;> simp [gO, Finsupp.single_apply]
theorem zdeg_gO (o : Option (Fin q)) : zdeg (gO (ns := ns) o) ≤ 1 := by cases o <;> simp [gO]
theorem ldeg_gO (o : Option (Fin q)) : ldeg (gO (ns := ns) o) = 0 := by cases o <;> simp [gO]

/-- the macro monomials of `macroSet` -/
theorem macroMono_props {j a : ℕ} (f : Fin j → Option (Fin q)) :
    macroPart (macroMono (ns := ns) a f) = macroMono a f ∧ (macroMono (ns := ns) a f) .Y = a ∧
      zdeg (macroMono (ns := ns) a f) ≤ j ∧ ldeg (macroMono (ns := ns) a f) = 0 := by
  rw [macroMono_eq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext v
    cases v with
    | Y => simp
    | Z l => simp
    | _ =>
      rw [macroPart_lab _ (by trivial), Finsupp.add_apply, Finsupp.finsetSum_apply]
      simp [Finsupp.single_apply, gO_lab _ (v := Var.lo _) trivial, gO_lab _ (v := Var.hi _) trivial,
        gO_lab _ (v := Var.U _) trivial, gO_lab _ (v := Var.Vv _) trivial, gO_lab _ (v := Var.Ww _) trivial,
        gO_lab _ (v := Var.T) trivial]
  · rw [Finsupp.add_apply, Finsupp.finsetSum_apply]; simp [gO_Y]
  · rw [zdeg_add, zdeg_sum]; simp only [zdeg_single_Y, zero_add]
    calc _ ≤ ∑ _i : Fin j, 1 := Finset.sum_le_sum fun i _ => zdeg_gO _
      _ = j := by simp
  · rw [ldeg_add, ldeg_sum]; simp [ldeg_gO]

end split

end Ex

namespace Ex

open Fm

/-! #### Sites: their shape, macro separation from the chamber, (S1) -/

/-- the shape of a site of `n^j` -/
theorem site_props {M : Macro b} {H : High ns} {j : ℕ} (hj : j = 2 ∨ j = 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) :
    zdeg s + ldeg s ≤ j ∧ s .Y ≤ j * (m + 1) ∧ (s .Y = j * (m + 1) → zdeg s = 0) ∧
      (m + 1) * ldeg s ≤ s .Y ∧ s ∉ dropSet b m ns j := by
  unfold siteSet at hs
  obtain ⟨hs, hnd⟩ := Finset.mem_sdiff.1 hs
  refine ⟨?_, ?_, ?_, ?_, hnd⟩ <;> rcases Finset.mem_union.1 hs with hs | hs
  · exact (allS_npoly_pow M H j s hs).1
  · unfold macroSet at hs
    rcases Finset.mem_union.1 hs with hs | hs
    · obtain ⟨⟨a, f⟩, _, rfl⟩ := Finset.mem_image.1 hs
      have := macroMono_props (ns := ns) (a := a) f; dsimp only at this ⊢; omega
    · rw [Finset.mem_singleton.1 hs]; simp only [zdeg_single_Y, ldeg_single_Y, Finsupp.single_eq_same]
      first | omega | (intro; omega) | simp
  · have := (allS_npoly_pow M H j s hs).2.1; omega
  · unfold macroSet at hs
    rcases Finset.mem_union.1 hs with hs | hs
    · obtain ⟨⟨a, f⟩, ha, rfl⟩ := Finset.mem_image.1 hs
      have := macroMono_props (ns := ns) (a := a) f
      have ha' := (Finset.mem_range.1 (Finset.mem_product.1 ha).1); dsimp only at this ha' ⊢; omega
    · rw [Finset.mem_singleton.1 hs]; simp only [zdeg_single_Y, ldeg_single_Y, Finsupp.single_eq_same]
      first | omega | (intro; omega) | simp
  · intro hY; have := (allS_npoly_pow M H j s hs).2.1; omega
  · unfold macroSet at hs
    rcases Finset.mem_union.1 hs with hs | hs
    · obtain ⟨⟨a, f⟩, ha, rfl⟩ := Finset.mem_image.1 hs
      have := macroMono_props (ns := ns) (a := a) f
      have ha' := (Finset.mem_range.1 (Finset.mem_product.1 ha).1); dsimp only at this ha' ⊢; omega
    · rw [Finset.mem_singleton.1 hs]; simp only [zdeg_single_Y, ldeg_single_Y, Finsupp.single_eq_same]
      first | omega | (intro; omega) | simp
  · exact (allS_npoly_pow M H j s hs).2.2
  · unfold macroSet at hs
    rcases Finset.mem_union.1 hs with hs | hs
    · obtain ⟨⟨a, f⟩, ha, rfl⟩ := Finset.mem_image.1 hs
      have := macroMono_props (ns := ns) (a := a) f; dsimp only at this ⊢; rw [this.2.2.2]; simp
    · rw [Finset.mem_singleton.1 hs]; simp only [zdeg_single_Y, ldeg_single_Y, Finsupp.single_eq_same]
      first | omega | (intro; omega) | simp

theorem sum_z_le {b : ℕ} {x : ℕ → ℕ} (hxm : ∀ j < b, x j ≤ x (b - 1)) (μ : Var b ns →₀ ℕ) :
    ∑ j : Fin b, μ (.Z j) * x j ≤ zdeg μ * x (b - 1) := by
  unfold zdeg; rw [Finset.sum_mul]
  exact Finset.sum_le_sum fun j _ => Nat.mul_le_mul_left _ (hxm j j.2)

/-- distinct macro monomials (at most three offsets) are `Θ` apart in the chamber (PROOF Definition 6.4,
from Lemma 5.1 (b), (c); here from `sum_t0_sep`, valid for every `b`) -/
theorem macro_sep {P Θ V : ℕ} {x : ℕ → ℕ} (hch : Chamber b P Θ V x) (hV : 3 * x (b - 1) + Θ ≤ V)
    (hxm : ∀ j < b, x j ≤ x (b - 1)) (E : HighExp ns) {μ μ' : Var b ns →₀ ℕ} (hμ : macroPart μ = μ)
    (hμ' : macroPart μ' = μ') (hz : zdeg μ ≤ 3) (hz' : zdeg μ' ≤ 3) (hne : μ ≠ μ') :
    mpos V x E μ + Θ ≤ mpos V x E μ' ∨ mpos V x E μ' + Θ ≤ mpos V x E μ := by
  rw [mpos_macro V x E hμ, mpos_macro V x E hμ']
  have h1 := sum_z_le hxm μ
  have h1' := sum_z_le hxm μ'
  have h3 : zdeg μ * x (b - 1) ≤ 3 * x (b - 1) := Nat.mul_le_mul_right _ hz
  have h3' : zdeg μ' * x (b - 1) ≤ 3 * x (b - 1) := Nat.mul_le_mul_right _ hz'
  by_cases hY : μ .Y = μ' .Y
  · have hzne : (fun j : Fin b => μ (.Z j)) ≠ (fun j => μ' (.Z j)) := by
      intro h; exact hne (macro_ext hμ hμ' hY fun j => congrFun h j)
    obtain ⟨hV0, -, -, hbox, hΘ⟩ := hch
    have hVq : (0 : ℚ) < V := by exact_mod_cast hV0
    have hsep := sum_t0_sep (b := b) (z := fun j => μ (.Z j)) (z' := fun j => μ' (.Z j)) hz hz' hzne
    have hrho : rho b = eps0 b / 12 := rfl
    have happ : ∀ ν : Var b ns →₀ ℕ, zdeg ν ≤ 3 →
        |∑ j : Fin b, (ν (.Z j) : ℚ) * ((x j : ℚ) / V) - ∑ j : Fin b, (ν (.Z j) : ℚ) * t0 b j| ≤ 3 * rho b := by
      intro ν hν
      rw [← Finset.sum_sub_distrib]
      calc _ ≤ ∑ j : Fin b, |(ν (.Z j) : ℚ) * ((x j : ℚ) / V) - (ν (.Z j) : ℚ) * t0 b j| :=
            Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ j : Fin b, (ν (.Z j) : ℚ) * rho b := by
          refine Finset.sum_le_sum fun j _ => ?_
          rw [← mul_sub, abs_mul, abs_of_nonneg (by positivity)]
          exact mul_le_mul_of_nonneg_left (hbox j) (by positivity)
        _ = (zdeg ν : ℚ) * rho b := by rw [← Finset.sum_mul]; unfold zdeg; push_cast; rfl
        _ ≤ 3 * rho b := by
          have : (zdeg ν : ℚ) ≤ 3 := by exact_mod_cast hν
          have : 0 ≤ rho b := by rw [hrho]; have := eps0_pos b; positivity
          nlinarith
    have a1 := happ μ hz
    have a2 := happ μ' hz'
    set A := ∑ j : Fin b, (μ (.Z j) : ℚ) * (x j : ℚ)
    set A' := ∑ j : Fin b, (μ' (.Z j) : ℚ) * (x j : ℚ)
    have hA : ∑ j : Fin b, (μ (.Z j) : ℚ) * ((x j : ℚ) / V) = A / V := by
      rw [Finset.sum_div]; exact Finset.sum_congr rfl fun j _ => by ring
    have hA' : ∑ j : Fin b, (μ' (.Z j) : ℚ) * ((x j : ℚ) / V) = A' / V := by
      rw [Finset.sum_div]; exact Finset.sum_congr rfl fun j _ => by ring
    rw [hA] at a1; rw [hA'] at a2
    have hd : eps0 b / 2 ≤ |A / V - A' / V| := by
      have e0 := eps0_pos b
      have := abs_sub_abs_le_abs_sub (∑ j : Fin b, (μ (.Z j) : ℚ) * t0 b j - ∑ j : Fin b, (μ' (.Z j) : ℚ) * t0 b j)
        (A / V - A' / V)
      have t1 := abs_sub_le (∑ j : Fin b, (μ (.Z j) : ℚ) * t0 b j) (A / V) (∑ j : Fin b, (μ' (.Z j) : ℚ) * t0 b j)
      have t2 := abs_sub_le (A / V) (A' / V) (∑ j : Fin b, (μ' (.Z j) : ℚ) * t0 b j)
      rw [abs_sub_comm] at a1
      rw [hrho] at a1 a2
      have t3 := abs_sub_comm (A' / V) (∑ j : Fin b, (μ' (.Z j) : ℚ) * t0 b j)
      linarith
    have hd' : (Θ : ℚ) ≤ |A - A'| := by
      have : |A - A'| = V * |A / V - A' / V| := by
        rw [← abs_of_pos hVq, ← abs_mul, abs_of_pos hVq]; congr 1; field_simp
      rw [this]; nlinarith
    have hAn : A = ((∑ j : Fin b, μ (.Z j) * x j : ℕ) : ℚ) := by push_cast; rfl
    have hAn' : A' = ((∑ j : Fin b, μ' (.Z j) * x j : ℕ) : ℚ) := by push_cast; rfl
    rw [hAn, hAn'] at hd'
    rcases le_abs'.1 hd' with h | h
    · left
      have : (∑ j : Fin b, μ (.Z j) * x j) + Θ ≤ ∑ j : Fin b, μ' (.Z j) * x j := by
        have : ((∑ j : Fin b, μ (.Z j) * x j : ℕ) : ℚ) + Θ ≤ ((∑ j : Fin b, μ' (.Z j) * x j : ℕ) : ℚ) := by linarith
        exact_mod_cast this
      rw [hY]; omega
    · right
      have : (∑ j : Fin b, μ' (.Z j) * x j) + Θ ≤ ∑ j : Fin b, μ (.Z j) * x j := by
        have : ((∑ j : Fin b, μ' (.Z j) * x j : ℕ) : ℚ) + Θ ≤ ((∑ j : Fin b, μ (.Z j) * x j : ℕ) : ℚ) := by linarith
        exact_mod_cast this
      rw [hY]; omega
  · rcases Nat.lt_or_gt_of_ne hY with hlt | hlt
    · left
      have : (μ .Y + 1) * V ≤ μ' .Y * V := Nat.mul_le_mul_right _ hlt
      rw [Nat.succ_mul] at this; omega
    · right
      have : (μ' .Y + 1) * V ≤ μ .Y * V := Nat.mul_le_mul_right _ hlt
      rw [Nat.succ_mul] at this; omega

end Ex

namespace Ex

open Fm

theorem hxm_of_sep {P Θ V : ℕ} {x : ℕ → ℕ} (hs : Sep b P Θ V x) : ∀ j < b, x j ≤ x (b - 1) := by
  intro j hj
  rcases Nat.lt_or_ge j (b - 1) with hlt | hge
  · exact (hs.2.2.2.1 (Set.mem_Iio.2 hj) (Set.mem_Iio.2 (by omega)) hlt).le
  · rw [show j = b - 1 by omega]

theorem zdeg_eq_zero {s : Var b ns →₀ ℕ} (h : zdeg s = 0) (j : Fin b) : s (.Z j) = 0 :=
  (Finset.sum_eq_zero_iff.1 h) j (Finset.mem_univ j)

/-- a site of `n^j` is not the upper member of a designed pair -/
theorem labelPart_ne_triS {M : Macro b} {H : High ns} {j : ℕ} (hj : j = 2 ∨ j = 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) (ν : Fin ns) : labelPart s ≠ triS ν := by
  intro hL
  obtain ⟨h1, h2, h3, h4, h5⟩ := site_props hj hs
  have hl : ldeg s = 3 := by
    rw [← ldeg_labelPart, hL, triS, ldeg_single_lab (v := Var.hi ν) trivial]
  have hj3 : j = 3 := by omega
  subst hj3
  have hY : s .Y = 3 * (m + 1) := by nlinarith
  have hz := h3 hY
  have hμ : macroPart s = topM b m 3 := by
    refine macro_ext (macroPart_idem s) ?_ ?_ fun l => ?_
    · ext v; cases v <;> simp [topM, macroPart_apply, isMacroVar, Finsupp.single_apply]
    · simp [topM, hY]
    · simp [topM, Finsupp.single_apply, zdeg_eq_zero hz l]
  apply h5
  unfold dropSet
  rw [if_pos rfl]
  exact Finset.mem_image.2 ⟨ν, Finset.mem_univ _, by rw [← hμ, ← hL, mono_split]⟩

/-- **(S1)**: distinct sites of `n^j` are at least `w` apart (PROOF Lemma 6.5 (a), (b)) -/
theorem site_sep {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (hch : Chamber b (PP b) (Theta m M jmax ns) V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {s s' : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) (hs' : s' ∈ siteSet b m M H j) (hne : s ≠ s') :
    mpos V x (hexp m M jmax ns η) s + wW m M jmax ≤ mpos V x (hexp m M jmax ns η) s' ∨
      mpos V x (hexp m M jmax ns η) s' + wW m M jmax ≤ mpos V x (hexp m M jmax ns η) s := by
  obtain ⟨a1, -, -, -, -⟩ := site_props hj hs
  obtain ⟨a1', -, -, -, -⟩ := site_props hj hs'
  have hL : IsPattern (labelPart s) := isPattern_labelPart (by omega)
  have hL' : IsPattern (labelPart s') := isPattern_labelPart (by omega)
  have hT := (pattern_le_top h.hH η V x hL).1
  have hT' := (pattern_le_top h.hH η V x hL').1
  have hl3 : ldeg (labelPart s) * TT m M jmax ns ≤ 3 * TT m M jmax ns :=
    Nat.mul_le_mul_right _ (by rw [ldeg_labelPart]; omega)
  have hl3' : ldeg (labelPart s') * TT m M jmax ns ≤ 3 * TT m M jmax ns :=
    Nat.mul_le_mul_right _ (by rw [ldeg_labelPart]; omega)
  rw [mpos_split V x (hexp m M jmax ns η) s, mpos_split V x (hexp m M jmax ns η) s']
  by_cases hμ : macroPart s = macroPart s'
  · have hLne : labelPart s ≠ labelPart s' := by
      intro hl; apply hne; rw [← mono_split s, ← mono_split s', hμ, hl]
    have hnd : ∀ ν, ¬ ((labelPart s = triS ν ∧ labelPart s' = triU ν) ∨
        (labelPart s = triU ν ∧ labelPart s' = triS ν)) := by
      rintro ν (⟨h1, -⟩ | ⟨-, h2⟩)
      · exact labelPart_ne_triS hj hs ν h1
      · exact labelPart_ne_triS hj hs' ν h2
    have := pattern_sep h.hH η V x hL hL' hLne hnd
    rw [hμ]; omega
  · have hsep := macro_sep hch h.hsep.2.2.2.2.2.1 (hxm_of_sep h.hsep) (hexp m M jmax ns η) (macroPart_idem s) (macroPart_idem s')
      (by rw [zdeg_macroPart]; omega) (by rw [zdeg_macroPart]; omega) hμ
    unfold Theta at hsep
    omega

theorem mpos_topSite (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (j : ℕ) :
    mpos V x E (topSite b m ns j) = j * (m + 1) * V + j * E.eT := by
  rw [topSite, topM, mpos_add, mpos_single, mpos_single]; simp only [vpos]

/-- the top site is the highest site -/
theorem le_topSite {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3) {s : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) :
    mpos V x (hexp m M jmax ns η) s ≤ mpos V x (hexp m M jmax ns η) (topSite b m ns j) := by
  obtain ⟨a1, a2, a3, -, -⟩ := site_props hj hs
  have hL : IsPattern (labelPart s) := isPattern_labelPart (by omega)
  have hT := (pattern_le_top h.hH η V x hL).1
  rw [ldeg_labelPart] at hT
  rw [mpos_topSite, mpos_split V x (hexp m M jmax ns η) s, mpos_macro V x (hexp m M jmax ns η) (macroPart_idem s)]
  simp only [macroPart_Y, macroPart_Z]
  have hz := sum_z_le (hxm_of_sep h.hsep) s
  have hV := h.hsep.2.2.2.2.2.1
  have heT : (hexp m M jmax ns η).eT = TT m M jmax ns := rfl
  rw [heT]
  rcases Nat.lt_or_ge (s .Y) (j * (m + 1)) with hlt | hge
  · have h1 : (s .Y + 1) * V ≤ j * (m + 1) * V := Nat.mul_le_mul_right _ hlt
    have h2 : zdeg s * x (b - 1) ≤ 3 * x (b - 1) := Nat.mul_le_mul_right _ (by omega)
    have h3 : ldeg s * TT m M jmax ns ≤ 3 * TT m M jmax ns := Nat.mul_le_mul_right _ (by omega)
    rw [Nat.succ_mul] at h1
    unfold Theta at hV
    omega
  · have hY : s .Y = j * (m + 1) := by omega
    have hz0 := a3 hY
    have h0 : ∑ l : Fin b, s (.Z l) * x l = 0 :=
      Finset.sum_eq_zero fun l _ => by rw [zdeg_eq_zero hz0 l, zero_mul]
    have h3 : ldeg s * TT m M jmax ns ≤ j * TT m M jmax ns := Nat.mul_le_mul_right _ (by omega)
    rw [hY, h0]; omega

/-- (S1): all positions are multiples of `P` -/
theorem PP_dvd_vpos {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (η : Fin ns → Bool) (v : Var b ns) : PP b ∣ vpos V x (hexp m M jmax ns η) v := by
  have hb := h.hH.hb
  have hG : PP b ∣ GG m M jmax ns := Dvd.intro _ rfl
  have hw : PP b ∣ wW m M jmax := Dvd.intro _ rfl
  have hh : PP b ∣ hh b := (hh_props (by omega)).1
  have hZ0 : PP b ∣ Z0 m M jmax := by
    unfold Z0; exact dvd_add (dvd_add hw (dvd_mul_of_dvd_right hh _)) (dvd_mul_left _ _)
  cases v with
  | Y => exact h.hsep.1
  | Z j => exact h.hsep.2.1 j
  | lo ν => exact Nat.dvd_sub (dvd_mul_of_dvd_left hG _) (dvd_mul_of_dvd_left hZ0 _)
  | hi ν =>
    simp only [vpos, hexp]
    exact dvd_add (dvd_mul_of_dvd_left hG _) (by split_ifs <;> simp)
  | U ν => exact dvd_mul_of_dvd_left hG _
  | Vv ν => exact dvd_mul_of_dvd_left hG _
  | Ww ν => exact Nat.dvd_sub (dvd_mul_of_dvd_left hG _) hh
  | T => exact dvd_mul_of_dvd_left hG _

theorem PP_dvd_mpos {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (η : Fin ns → Bool) (s : Var b ns →₀ ℕ) : PP b ∣ mpos V x (hexp m M jmax ns η) s := by
  unfold mpos Finsupp.sum
  exact Finset.dvd_sum fun v _ => dvd_mul_of_dvd_right (PP_dvd_vpos h η v) _

end Ex

namespace Ex

open Fm

/-! #### (S2): coefficient bounds -/

section norm

variable {σ : Type*} [DecidableEq σ]

/-- `ℓ¹` norm of the coefficients -/
def n1 (p : MvPolynomial σ ℚ) : ℚ := ∑ u ∈ p.support, |p.coeff u|

theorem n1_nonneg (p : MvPolynomial σ ℚ) : 0 ≤ n1 p := Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem n1_eq_of_subset {p : MvPolynomial σ ℚ} {t : Finset (σ →₀ ℕ)} (ht : p.support ⊆ t) :
    n1 p = ∑ u ∈ t, |p.coeff u| :=
  Finset.sum_subset ht fun u _ hu => by rw [notMem_support_iff.1 hu, abs_zero]

theorem n1_add (p q : MvPolynomial σ ℚ) : n1 (p + q) ≤ n1 p + n1 q := by
  rw [n1_eq_of_subset (support_add : (p + q).support ⊆ p.support ∪ q.support),
    n1_eq_of_subset (Finset.subset_union_left : p.support ⊆ p.support ∪ q.support),
    n1_eq_of_subset (Finset.subset_union_right : q.support ⊆ p.support ∪ q.support), ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun u _ => by rw [MvPolynomial.coeff_add]; exact abs_add_le _ _

theorem n1_sub (p q : MvPolynomial σ ℚ) : n1 (p - q) ≤ n1 p + n1 q := by
  rw [n1_eq_of_subset (support_sub σ p q : (p - q).support ⊆ p.support ∪ q.support),
    n1_eq_of_subset (Finset.subset_union_left : p.support ⊆ p.support ∪ q.support),
    n1_eq_of_subset (Finset.subset_union_right : q.support ⊆ p.support ∪ q.support), ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun u _ => by rw [coeff_sub]; exact abs_sub _ _

theorem n1_sum {ι : Type*} (t : Finset ι) (f : ι → MvPolynomial σ ℚ) : n1 (∑ i ∈ t, f i) ≤ ∑ i ∈ t, n1 (f i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp [n1]
  | insert a t ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]; exact (n1_add _ _).trans (by linarith)

theorem n1_monomial (u : σ →₀ ℕ) (a : ℚ) : n1 (monomial u a) ≤ |a| := by
  rw [n1_eq_of_subset (support_monomial_subset : (monomial u a).support ⊆ {u})]; simp

theorem coeff_mul_le {p q : MvPolynomial σ ℚ} {s : σ →₀ ℕ} {M : ℚ} (hM0 : 0 ≤ M)
    (hM : ∀ v ≤ s, |q.coeff v| ≤ M) : |(p * q).coeff s| ≤ n1 p * M := by
  rw [coeff_mul]
  have hinj : Set.InjOn Prod.fst (Finset.HasAntidiagonal.antidiagonal s : Set ((σ →₀ ℕ) × (σ →₀ ℕ))) := by
    rintro ⟨u, v⟩ huv ⟨u', v'⟩ huv' (h : u = u')
    rw [Finset.mem_coe, Finset.HasAntidiagonal.mem_antidiagonal] at huv huv'
    subst h; simp only [Prod.mk.injEq, true_and]; rw [← huv'] at huv; exact add_left_cancel huv
  calc _ ≤ ∑ x ∈ Finset.HasAntidiagonal.antidiagonal s, |p.coeff x.1| * |q.coeff x.2| := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans (le_of_eq ?_); simp [abs_mul]
    _ ≤ ∑ x ∈ Finset.HasAntidiagonal.antidiagonal s, |p.coeff x.1| * M := by
        refine Finset.sum_le_sum fun x hx => mul_le_mul_of_nonneg_left (hM _ ?_) (abs_nonneg _)
        rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx; rw [← hx]; exact le_add_self
    _ = (∑ u ∈ (Finset.HasAntidiagonal.antidiagonal s).image Prod.fst, |p.coeff u|) * M := by
        rw [Finset.sum_image hinj, Finset.sum_mul]
    _ ≤ n1 p * M := by
        refine mul_le_mul_of_nonneg_right ?_ hM0
        rw [n1_eq_of_subset (Finset.subset_union_right : p.support ⊆ _ ∪ p.support)]
        exact Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left fun _ _ _ => abs_nonneg _

theorem coeff_pow_mul_le (p : MvPolynomial σ ℚ) {q : MvPolynomial σ ℚ} {s : σ →₀ ℕ} {M : ℚ} (hM0 : 0 ≤ M)
    (hM : ∀ v ≤ s, |q.coeff v| ≤ M) (a : ℕ) : ∀ v ≤ s, |(p ^ a * q).coeff v| ≤ n1 p ^ a * M := by
  induction a with
  | zero => intro v hv; simpa using hM v hv
  | succ k ih =>
    intro v hv
    rw [pow_succ', mul_assoc, pow_succ', mul_assoc]
    exact coeff_mul_le (by have := n1_nonneg p; positivity) fun w hw => ih w (hw.trans hv)

end norm

variable {q : ℕ}

theorem ldeg_mono {w w' : Var q ns →₀ ℕ} (h : w' ≤ w) : ldeg w' ≤ ldeg w := by
  unfold ldeg
  have := fun v => h v
  gcongr with ν <;> exact this _

theorem n1_n0 {b m : ℕ} (hb : 3 ≤ b) (M : Macro b) : n1 (n0poly (ns := ns) b m M) ≤ A0 m M := by
  have hd : (1 : ℚ) ≤ dd b := by exact_mod_cast dd_pos hb
  have hmono : ∀ (u : Var b ns →₀ ℕ) (a : ℚ), n1 (monomial u a) ≤ |a| := fun u a => n1_monomial u a
  have hY : ∀ (a : ℚ) (k : ℕ), n1 (C a * (X .Y : MvPolynomial (Var b ns) ℚ) ^ k) ≤ |a| := by
    intro a k; rw [X_pow_eq_monomial, C_mul_monomial, mul_one]; exact hmono _ _
  have hR : n1 (Rpoly (ns := ns) b m) ≤ 4 := by
    unfold Rpoly
    rw [show C ((dd b : ℚ)⁻¹) * ((X .Y : MvPolynomial (Var b ns) ℚ) ^ (m + 1) + X .Y - X .Y ^ m - 1)
      = C ((dd b : ℚ)⁻¹) * X .Y ^ (m + 1) + C ((dd b : ℚ)⁻¹) * X .Y ^ 1 - C ((dd b : ℚ)⁻¹) * X .Y ^ m
        - C ((dd b : ℚ)⁻¹) * X .Y ^ 0 by ring]
    have h1 : |(dd b : ℚ)⁻¹| ≤ 1 := by
      rw [abs_of_pos (by positivity)]; exact inv_le_one_of_one_le₀ hd
    have := hY ((dd b : ℚ)⁻¹) (m + 1); have := hY ((dd b : ℚ)⁻¹) 1; have := hY ((dd b : ℚ)⁻¹) m
    have := hY ((dd b : ℚ)⁻¹) 0
    have := n1_sub (C ((dd b : ℚ)⁻¹) * X .Y ^ (m + 1) + C ((dd b : ℚ)⁻¹) * X .Y ^ 1 - C ((dd b : ℚ)⁻¹) * X .Y ^ m)
      (C ((dd b : ℚ)⁻¹) * (X .Y : MvPolynomial (Var b ns) ℚ) ^ 0)
    have := n1_sub (C ((dd b : ℚ)⁻¹) * X .Y ^ (m + 1) + C ((dd b : ℚ)⁻¹) * X .Y ^ 1)
      (C ((dd b : ℚ)⁻¹) * (X .Y : MvPolynomial (Var b ns) ℚ) ^ m)
    have := n1_add (C ((dd b : ℚ)⁻¹) * (X .Y : MvPolynomial (Var b ns) ℚ) ^ (m + 1)) (C ((dd b : ℚ)⁻¹) * X .Y ^ 1)
    linarith
  have hC : n1 (Cpoly (ns := ns) b m M) ≤ ∑ i ∈ range m, (((M.C i).natAbs : ℚ) + ∑ j : Fin b, ((M.Dm i j).natAbs : ℚ)) := by
    unfold Cpoly
    refine (n1_sum _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    refine (n1_add _ _).trans (add_le_add ?_ ((n1_sum _ _).trans (Finset.sum_le_sum fun l _ => ?_)))
    · refine (hY _ _).trans (le_of_eq ?_); simp [Nat.cast_natAbs]
    · rw [X_pow_eq_monomial, X, C_mul_monomial, monomial_mul_monomial, mul_one, mul_one]
      refine (hmono _ _).trans (le_of_eq ?_); simp [Nat.cast_natAbs]
  have hH : n1 (C (M.Hc : ℚ) * (X .Y : MvPolynomial (Var b ns) ℚ) ^ (m + 1)) ≤ M.Hc := by
    refine (hY _ _).trans (le_of_eq ?_); simp
  unfold n0poly A0
  have := n1_add (Rpoly (ns := ns) b m + Cpoly b m M) (C (M.Hc : ℚ) * X .Y ^ (m + 1))
  have := n1_add (Rpoly (ns := ns) b m) (Cpoly b m M)
  push_cast
  linarith

/-- the coefficients of `(H⁺)^k`: `|coeff_w| ≤ K^k ldeg(w)^k` -/
theorem coeff_hplus_pow {b : ℕ} (H : High ns) {K : ℚ} (hK0 : 0 ≤ K) (hL : (L0 b : ℚ) ≤ K)
    (hLa : ∀ ν, ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) ≤ K) (hA : (H.Atop : ℚ) ≤ K) :
    ∀ (k : ℕ) (w : Var b ns →₀ ℕ), |(Hplus b H ^ k).coeff w| ≤ K ^ k * (ldeg w : ℚ) ^ k := by
  intro k
  induction k with
  | zero =>
    intro w; rw [pow_zero, coeff_one]; split_ifs <;> simp
  | succ k ih =>
    intro w
    rw [pow_succ']
    generalize Hplus b H ^ k = r at ih ⊢
    set B := K ^ k * (ldeg w : ℚ) ^ k
    have hB0 : 0 ≤ B := by positivity
    have hc : ∀ v : Var b ns, |(X v * r).coeff w| ≤ (w v : ℚ) * B := by
      intro v
      rw [coeff_X_mul']
      split_ifs with hv
      · have h1 : (1 : ℚ) ≤ w v := by have := Finsupp.mem_support_iff.1 hv; exact_mod_cast Nat.one_le_iff_ne_zero.2 this
        refine (ih _).trans ?_
        have : (ldeg (w - Finsupp.single v 1) : ℚ) ≤ ldeg w := by exact_mod_cast ldeg_mono tsub_le_self
        have : K ^ k * (ldeg (w - Finsupp.single v 1) : ℚ) ^ k ≤ B :=
          mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) this k) (by positivity)
        nlinarith
      · simp; positivity
    have e : Hplus b H * r = ∑ ν : Fin ns, (C (L0 b : ℚ) * (X (.lo ν) * r + X (.hi ν) * r + X (.U ν) * r
        + X (.Vv ν) * r) + C ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * (X (.Ww ν) * r)) + C (H.Atop : ℚ) * (X .T * r) := by
      rw [Hplus, add_mul, Finset.sum_mul]
      congr 1
      · exact Finset.sum_congr rfl fun ν _ => by ring
      · ring
    rw [e, MvPolynomial.coeff_add, coeff_sum, coeff_C_mul]
    simp only [coeff_C_mul, MvPolynomial.coeff_add]
    have hsum : |∑ ν : Fin ns, ((L0 b : ℚ) * ((X (Var.lo ν : Var b ns) * r).coeff w + (X (Var.hi ν : Var b ns) * r).coeff w
        + (X (Var.U ν : Var b ns) * r).coeff w + (X (Var.Vv ν : Var b ns) * r).coeff w)
        + ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * (X (Var.Ww ν : Var b ns) * r).coeff w)|
        ≤ K * B * ∑ ν : Fin ns, ((w (.lo ν) + w (.hi ν) + w (.U ν) + w (.Vv ν) + w (.Ww ν) : ℕ) : ℚ) := by
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun ν _ => ?_
      have hL0 : (0 : ℚ) ≤ L0 b := by positivity
      have hLa0 : (0 : ℚ) ≤ ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) := by positivity
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul, abs_of_nonneg hL0, abs_of_nonneg hLa0]
      have a1 := hc (.lo ν); have a2 := hc (.hi ν); have a3 := hc (.U ν); have a4 := hc (.Vv ν)
      have a5 := hc (.Ww ν)
      have s4 : |(X (Var.lo ν : Var b ns) * r).coeff w + (X (Var.hi ν : Var b ns) * r).coeff w
          + (X (Var.U ν : Var b ns) * r).coeff w + (X (Var.Vv ν : Var b ns) * r).coeff w|
          ≤ (w (.lo ν) : ℚ) * B + (w (.hi ν) : ℚ) * B + (w (.U ν) : ℚ) * B + (w (.Vv ν) : ℚ) * B := by
        have := abs_add_le ((X (Var.lo ν : Var b ns) * r).coeff w + (X (Var.hi ν : Var b ns) * r).coeff w
          + (X (Var.U ν : Var b ns) * r).coeff w) ((X (Var.Vv ν : Var b ns) * r).coeff w)
        have := abs_add_le ((X (Var.lo ν : Var b ns) * r).coeff w + (X (Var.hi ν : Var b ns) * r).coeff w)
          ((X (Var.U ν : Var b ns) * r).coeff w)
        have := abs_add_le ((X (Var.lo ν : Var b ns) * r).coeff w) ((X (Var.hi ν : Var b ns) * r).coeff w)
        linarith
      have := hLa ν
      have hw : (0 : ℚ) ≤ (w (.lo ν) : ℚ) * B + (w (.hi ν) : ℚ) * B + (w (.U ν) : ℚ) * B + (w (.Vv ν) : ℚ) * B := by
        positivity
      have h5 : (0 : ℚ) ≤ (w (.Ww ν) : ℚ) * B := by positivity
      have t1 := mul_le_mul_of_nonneg_left s4 hL0
      have t2 := mul_le_mul_of_nonneg_right hL hw
      have t3 := mul_le_mul_of_nonneg_left a5 hLa0
      have t4 := mul_le_mul_of_nonneg_right this h5
      push_cast at t1 t2 t3 t4 ⊢
      nlinarith
    have hT : |(H.Atop : ℚ) * (X (Var.T : Var b ns) * r).coeff w| ≤ K * B * (w .T : ℚ) := by
      rw [abs_mul, abs_of_nonneg (by positivity)]
      have := hc .T
      nlinarith [mul_le_mul hA this (abs_nonneg _) hK0]
    refine (abs_add_le _ _).trans ((add_le_add hsum hT).trans (le_of_eq ?_))
    simp only [B, ldeg]; push_cast; ring

end Ex

namespace Ex

open Fm

/-! #### The designed pairs, the value of the site list -/

theorem triU_inj {ν ν' : Fin ns} (h : topM b m 3 + triU (q := b) ν = topM b m 3 + triU ν') : ν = ν' := by
  have := congrArg (fun f => f (.U ν)) h
  by_contra hne
  simp [topM, triU, Finsupp.single_apply, Ne.symm hne] at this

theorem triS_inj {ν ν' : Fin ns} (h : topM b m 3 + triS (q := b) ν = topM b m 3 + triS ν') : ν = ν' := by
  have := congrArg (fun f => f (.hi ν)) h
  by_contra hne
  simp [topM, triS, Finsupp.single_apply, Ne.symm hne] at this

/-- `npoly = Y^{m+1}(L₀ U_ν + L₀ V_ν + L₀ a_c W_ν) + (no U_ν, V_ν, W_ν)` -/
theorem npoly_split_U {b m : ℕ} (M : Macro b) (H : High ns) (ν₀ : Fin ns) :
    ∃ r, AllS (fun s => s (.U ν₀ : Var b ns) + s (.Vv ν₀) + s (.Ww ν₀) = 0) r ∧
      npoly b m M H = X .Y ^ (m + 1) * (C (L0 b : ℚ) * X (.U ν₀) + C (L0 b : ℚ) * X (.Vv ν₀)
        + C ((L0 b * aC b (H.ctype ν₀) : ℕ) : ℚ) * X (.Ww ν₀)) + r := by
  set f : Fin ns → MvPolynomial (Var b ns) ℚ := fun ν => C (L0 b : ℚ) * (X (.lo ν) + X (.hi ν) + X (.U ν)
    + X (.Vv ν)) + C ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ) * X (.Ww ν)
  have hX : ∀ v : Var b ns, v ≠ .U ν₀ → v ≠ .Vv ν₀ → v ≠ .Ww ν₀ →
      AllS (fun s => s (.U ν₀ : Var b ns) + s (.Vv ν₀) + s (.Ww ν₀) = 0) (X v) := fun v h1 h2 h3 =>
    AllS.of_eq_monomial rfl (by simp [Finsupp.single_eq_of_ne' h1, Finsupp.single_eq_of_ne' h2,
      Finsupp.single_eq_of_ne' h3])
  have hmul : ∀ p q : MvPolynomial (Var b ns) ℚ, AllS (fun s => s (.U ν₀ : Var b ns) + s (.Vv ν₀) + s (.Ww ν₀) = 0) p →
      AllS (fun s => s (.U ν₀ : Var b ns) + s (.Vv ν₀) + s (.Ww ν₀) = 0) q →
      AllS (fun s => s (.U ν₀ : Var b ns) + s (.Vv ν₀) + s (.Ww ν₀) = 0) (p * q) := fun p q hp hq =>
    AllS.mul hp hq fun u w hu hw => by simp only [Finsupp.add_apply]; omega
  refine ⟨n0poly b m M + (C (L0 b : ℚ) * (X (.lo ν₀) + X (.hi ν₀)) + ∑ ν ∈ Finset.univ.erase ν₀, f ν
      + C (H.Atop : ℚ) * X .T) * X .Y ^ (m + 1), ?_, ?_⟩
  · refine AllS.add ((allS_n0 M).mono fun u ⟨_, hu⟩ => ?_) (hmul _ _ ?_ ?_)
    · have := ldeg_labelPart u
      unfold ldeg at hu
      have h1 := Finset.single_le_sum (f := fun ν : Fin ns => u (.lo ν) + u (.hi ν) + u (.U ν) + u (.Vv ν) + u (.Ww ν))
        (fun _ _ => Nat.zero_le _) (Finset.mem_univ ν₀)
      omega
    · refine AllS.add (AllS.add (AllS.C_mul _ ((hX _ (by simp) (by simp) (by simp)).add
        (hX _ (by simp) (by simp) (by simp)))) (AllS.sum _ fun ν hν => ?_)) (AllS.C_mul _ (hX _ (by simp) (by simp) (by simp)))
      have hne : ν ≠ ν₀ := Finset.ne_of_mem_erase hν
      refine AllS.add (AllS.C_mul _ ?_) (AllS.C_mul _ (hX _ (by simp) (by simp) (by simp [hne])))
      exact (((hX _ (by simp) (by simp) (by simp)).add (hX _ (by simp) (by simp) (by simp))).add
        (hX _ (by simp [hne]) (by simp) (by simp))).add (hX _ (by simp) (by simp [hne]) (by simp))
    · exact AllS.pow (Q := fun _ s => s (.U ν₀ : Var b ns) + s (.Vv ν₀) + s (.Ww ν₀) = 0)
        (hX _ (by simp) (by simp) (by simp)) (by simp) (fun _ u w hu hw => by simp only [Finsupp.add_apply]; omega) _
  · rw [npoly_eq, Hplus, ← Finset.add_sum_erase _ _ (Finset.mem_univ ν₀)]
    ring

theorem coeff_triU_ne {b m : ℕ} (hb : 7 ≤ b) (M : Macro b) (H : High ns) (ν : Fin ns) (hc : 1 ≤ H.ctype ν) :
    (npoly b m M H ^ 3).coeff (topM b m 3 + triU ν) ≠ 0 := by
  obtain ⟨r, hr, he⟩ := npoly_split_U (m := m) M H ν
  set g : (Var b ns →₀ ℕ) → ℕ := fun s => s (.U ν : Var b ns) + s (.Vv ν) + s (.Ww ν)
  set aU : ℚ := (L0 b : ℚ)
  set aW : ℚ := ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ)
  set XU := (X (.U ν) : MvPolynomial (Var b ns) ℚ)
  set XV := (X (.Vv ν) : MvPolynomial (Var b ns) ℚ)
  set XW := (X (.Ww ν) : MvPolynomial (Var b ns) ℚ)
  set Y' := (X .Y : MvPolynomial (Var b ns) ℚ) ^ (m + 1)
  set A := Y' * (C aU * XU + C aU * XV + C aW * XW)
  have hf : g (topM b m 3 + triU ν) = 3 := by simp [g, topM, triU, Finsupp.single_apply]
  have hgA : AllS (fun s => g s = 1) A := by
    have hY : AllS (fun s => g s = 0) Y' :=
      AllS.pow (Q := fun _ s => g s = 0) (AllS.of_eq_monomial rfl (by simp [g, Finsupp.single_apply])) (by simp [g])
        (fun _ u w hu hw => by simp only [g, Finsupp.add_apply] at *; omega) _
    refine AllS.mul (Q' := fun s => g s = 1) hY (AllS.add (AllS.add (AllS.C_mul _ ?_) (AllS.C_mul _ ?_)) (AllS.C_mul _ ?_)) ?_
    · exact AllS.of_eq_monomial rfl (by simp [g, Finsupp.single_apply])
    · exact AllS.of_eq_monomial rfl (by simp [g, Finsupp.single_apply])
    · exact AllS.of_eq_monomial rfl (by simp [g, Finsupp.single_apply])
    · intro u w hu hw; simp only [g, Finsupp.add_apply] at *; omega
  have e : npoly b m M H ^ 3 = monomial (topM b m 3 + triU ν) (6 * aU * aU * aW)
      + (XU ^ 2 * (Y' ^ 3 * (C aU ^ 3 * XU + 3 * C aU ^ 3 * XV + 3 * C aU ^ 2 * C aW * XW))
        + XV ^ 2 * (Y' ^ 3 * (3 * C aU ^ 3 * XU + C aU ^ 3 * XV + 3 * C aU ^ 2 * C aW * XW))
        + XW ^ 2 * (Y' ^ 3 * (3 * C aU * C aW ^ 2 * XU + 3 * C aU * C aW ^ 2 * XV + C aW ^ 3 * XW)))
      + r * (3 * A ^ 2 + 3 * A * r + r ^ 2) := by
    have hm : monomial (topM b m 3 + triU ν) (6 * aU * aU * aW) = C (6 * aU * aU * aW) * Y' ^ 3 * XU * XV * XW := by
      have h1 : monomial (topM b m 3 + triU ν) (6 * aU * aU * aW) = C (6 * aU * aU * aW) *
          (monomial (Finsupp.single (Var.Y : Var b ns) (3 * (m + 1))) 1 * monomial (Finsupp.single (Var.U ν) 1) 1
            * monomial (Finsupp.single (Var.Vv ν) 1) 1 * monomial (Finsupp.single (Var.Ww ν) 1) 1) := by
        rw [monomial_mul_monomial, monomial_mul_monomial, monomial_mul_monomial, C_mul_monomial]
        simp [topM, triU, add_assoc]
      rw [h1, ← X_pow_eq_monomial, show 3 * (m + 1) = (m + 1) * 3 by ring, pow_mul]
      simp only [Y', XU, XV, XW, X]; ring
    rw [he, hm]; simp only [A, C_mul, map_ofNat]; ring
  rw [e, MvPolynomial.coeff_add, MvPolynomial.coeff_add, coeff_monomial, if_pos rfl]
  have h2 : ∀ (v : Var b ns) (p : MvPolynomial (Var b ns) ℚ), (topM b m 3 + triU (q := b) ν : Var b ns →₀ ℕ) v = 1 →
      ((X v) ^ 2 * p).coeff (topM b m 3 + triU ν) = 0 := by
    intro v p hv
    refine coeff_eq_zero_of_allS (Q := fun s => 2 ≤ s v) ?_ (by omega)
    refine AllS.mul (Q := fun s => 2 ≤ s v) (Q' := fun _ => True) ?_ (fun _ _ => trivial) ?_
    · exact AllS.of_eq_monomial (by rw [X_pow_eq_monomial]) (by simp)
    · intro u w hu _; simp only [Finsupp.add_apply]; omega
  have hU : (topM b m 3 + triU (q := b) ν : Var b ns →₀ ℕ) (.U ν) = 1 := by simp [topM, triU, Finsupp.single_apply]
  have hV : (topM b m 3 + triU (q := b) ν : Var b ns →₀ ℕ) (.Vv ν) = 1 := by simp [topM, triU, Finsupp.single_apply]
  have hW : (topM b m 3 + triU (q := b) ν : Var b ns →₀ ℕ) (.Ww ν) = 1 := by simp [topM, triU, Finsupp.single_apply]
  rw [MvPolynomial.coeff_add, MvPolynomial.coeff_add, h2 _ _ hU, h2 _ _ hV, h2 _ _ hW]
  have hr2 : (r * (3 * A ^ 2 + 3 * A * r + r ^ 2)).coeff (topM b m 3 + triU ν) = 0 := by
    refine coeff_eq_zero_of_allS (Q := fun s => g s ≤ 2) ?_ (by omega)
    refine AllS.mul (Q' := fun s => g s ≤ 2) hr ?_ (fun u w hu hw => by simp only [g, Finsupp.add_apply] at *; omega)
    have h3 : ∀ k : ℕ, (3 : MvPolynomial (Var b ns) ℚ) = C 3 := fun _ => (map_ofNat C 3).symm
    rw [h3 0, sq, sq]
    refine AllS.add (AllS.add (AllS.C_mul _ (AllS.mul hgA hgA fun u w hu hw => ?_))
      (AllS.mul (AllS.C_mul _ hgA) hr fun u w hu hw => ?_)) (AllS.mul hr hr fun u w hu hw => ?_) <;>
      simp only [g, Finsupp.add_apply] at * <;> omega
  rw [hr2]
  have hL : (0 : ℚ) < aU := by
    have := (L0_props hb).2.2.1; simp only [aU]; exact_mod_cast this
  have haC : 1 ≤ aC b (H.ctype ν) := by
    unfold aC
    have := Arith.XX_pos hb
    rw [Nat.le_div_iff_mul_le (by omega)]
    have : 1 ≤ H.ctype ν * b ^ hh b := Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero (by omega) (by positivity))
    omega
  have hW0 : (0 : ℚ) < aW := by
    simp only [aW]; push_cast; have : (1 : ℚ) ≤ aC b (H.ctype ν) := by exact_mod_cast haC
    positivity
  simp only [add_zero]; positivity

end Ex

namespace Ex

open Fm

theorem triU_mem {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x) (ν : Fin ns) :
    topM b m 3 + triU ν ∈ siteSet b m M H 3 := by
  unfold siteSet
  refine Finset.mem_sdiff.2 ⟨Finset.mem_union_left _ (mem_support_iff.2
    (coeff_triU_ne (by have := h.hH.hb; omega) M H ν (h.hH.hctype ν).1)), ?_⟩
  unfold dropSet; rw [if_pos rfl]
  simp only [Finset.mem_image, Finset.mem_univ, true_and, not_exists]
  intro ν' he
  have := congrArg (fun f => f (Var.U ν)) he
  simp [topM, triS, triU, Finsupp.single_apply] at this

theorem triS_supp {M : Macro b} {H : High ns} (hb : 7 ≤ b) (ν : Fin ns) :
    topM b m 3 + triS ν ∈ (npoly b m M H ^ 3).support := by
  rw [mem_support_iff, coeff_triS]
  have : (0 : ℚ) < L0 b := by exact_mod_cast (L0_props hb).2.2.1
  positivity

theorem evalB_eq_sum {b V : ℕ} {x : ℕ → ℕ} (E : HighExp ns) (p : MvPolynomial (Var b ns) ℚ) :
    evalB b V x E p = ∑ s ∈ p.support, p.coeff s * (b : ℚ) ^ mpos V x E s := by
  conv_lhs => rw [as_sum p]
  rw [map_sum]
  exact Finset.sum_congr rfl fun s _ => evalB_monomial _ _ _ _ _ _

/-- the value of the site list: `val = d^j n^j` -/
theorem val_siteList {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3) :
    (((siteList m M jmax H η V x j).val b : ℤ) : ℚ) = (dd b : ℚ) ^ j * (nR m M jmax H η V x : ℚ) ^ j := by
  have hb := h.hH.hb
  set E := hexp m M jmax ns η
  set f : (Var b ns →₀ ℕ) → ℚ := fun s => (npoly b m M H ^ j).coeff s * (b : ℚ) ^ mpos V x E s
  have hnum : ∀ s, (⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s⌋ : ℚ) = (dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s := by
    intro s
    obtain ⟨z, hz⟩ := (coeff_npoly_pow_int (m := m) (j := j) (by omega) (by omega) M H h.hH.hAtopd s).1
    rw [hz, Int.floor_intCast]
  have hval : (((siteList m M jmax H η V x j).val b : ℤ) : ℚ) = (dd b : ℚ) ^ j * ∑ s ∈ siteSet b m M H j, f s
      + ∑ s ∈ siteSet b m M H j, (mergeNum b m η j s : ℚ) * (b : ℚ) ^ mpos V x E s := by
    unfold Sites.val
    simp only [siteList]
    push_cast
    rw [Finset.sum_coe_sort (siteSet b m M H j) (fun s => ((⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s⌋ : ℚ)
      + (mergeNum b m η j s : ℚ)) * (b : ℚ) ^ mpos V x E s)]
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [hnum]; simp only [f]; ring
  -- the support part
  have hdrop : dropSet b m ns j ⊆ (npoly b m M H ^ j).support := by
    unfold dropSet; split_ifs with h3
    · subst h3; intro s hs
      obtain ⟨ν, -, rfl⟩ := Finset.mem_image.1 hs
      exact triS_supp (by omega) ν
    · exact Finset.empty_subset _
  have hsite : ∑ s ∈ siteSet b m M H j, f s = ∑ s ∈ (npoly b m M H ^ j).support, f s - ∑ s ∈ dropSet b m ns j, f s := by
    unfold siteSet
    have h1 := Finset.sum_sdiff (f := f) (hdrop.trans Finset.subset_union_left :
      dropSet b m ns j ⊆ (npoly b m M H ^ j).support ∪ macroSet b ns m j)
    have h2 : ∑ s ∈ (npoly b m M H ^ j).support ∪ macroSet b ns m j, f s = ∑ s ∈ (npoly b m M H ^ j).support, f s :=
      (Finset.sum_subset Finset.subset_union_left fun s _ hs => by
        simp only [f, notMem_support_iff.1 hs, zero_mul]).symm
    linarith
  have hev : ∑ s ∈ (npoly b m M H ^ j).support, f s = (nR m M jmax H η V x : ℚ) ^ j := by
    rw [← evalB_eq_sum, map_pow, (nR_spec h η).1]
  -- the merge part
  have hmerge : ∑ s ∈ siteSet b m M H j, (mergeNum b m η j s : ℚ) * (b : ℚ) ^ mpos V x E s
      = (dd b : ℚ) ^ j * ∑ s ∈ dropSet b m ns j, f s := by
    rcases hj with rfl | rfl
    · rw [show dropSet b m ns 2 = ∅ from if_neg (by norm_num)]
      simp [mergeNum]
    · have hsub : (Finset.univ.image fun ν : Fin ns => topM b m 3 + triU ν) ⊆ siteSet b m M H 3 := by
        intro s hs; obtain ⟨ν, -, rfl⟩ := Finset.mem_image.1 hs; exact triU_mem h ν
      rw [← Finset.sum_subset hsub (fun s _ hs => by
        rw [mergeNum, if_neg]; · simp
        rintro ⟨-, ν, rfl⟩; exact hs (Finset.mem_image.2 ⟨ν, Finset.mem_univ _, rfl⟩))]
      rw [Finset.sum_image (fun ν _ ν' _ e => triU_inj e)]
      unfold dropSet; rw [if_pos rfl, Finset.sum_image (fun ν _ ν' _ e => triS_inj e), Finset.mul_sum]
      refine Finset.sum_congr rfl fun ν _ => ?_
      simp only [f, coeff_triS]
      have hη : (∃ ν', topM b m 3 + triU ν = topM b m 3 + triU ν' ∧ η ν' = true) ↔ η ν = true :=
        ⟨fun ⟨ν', e, h'⟩ => triU_inj e ▸ h', fun h' => ⟨ν, rfl, h'⟩⟩
      rw [mergeNum, if_pos ⟨rfl, ν, rfl⟩]
      simp only [hη]
      rw [mpos_add, mpos_add, designed_gap h.hH η V x ν]
      push_cast
      simp only [XX]; push_cast
      rw [show mpos V x E (topM b m 3) + (mpos V x E (triU ν) + hh b + 3 * (if η ν = true then PP b else 0))
        = (hh b + 3 * (if η ν = true then PP b else 0)) + (mpos V x E (topM b m 3) + mpos V x E (triU ν)) by ring,
        pow_add]
      ring
  rw [hval, hsite, hmerge, hev]; ring

end Ex

namespace Ex

open Fm

theorem Amax_bounds {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x) :
    L0 b ≤ Amax b jmax ∧ (∀ ν, L0 b * aC b (H.ctype ν) ≤ Amax b jmax) ∧ H.Atop ≤ Amax b jmax ∧
      XX b ≤ Amax b jmax ^ 3 ∧ 1 ≤ Amax b jmax := by
  have hb := h.hH.hb
  obtain ⟨hdv, -, hL1, -⟩ := L0_props (b := b) (by omega)
  obtain ⟨-, -, hh6⟩ := hh_props (b := b) (by omega)
  have hbh : 1 ≤ b ^ hh b := Nat.one_le_pow _ _ (by omega)
  have hL : L0 b ≤ L0 b * b ^ hh b := Nat.le_mul_of_pos_right _ hbh
  have hA : L0 b * b ^ hh b ≤ Amax b jmax := by unfold Amax; omega
  have hd2 : dd b ^ 2 ≤ L0 b := Nat.le_of_dvd (by omega) hdv
  have hdb : b - 1 ≤ dd b := by unfold dd; split_ifs <;> omega
  have hbL : b ≤ L0 b := by
    have : (b - 1) * (b - 1) ≤ dd b ^ 2 := by rw [sq]; exact Nat.mul_le_mul hdb hdb
    have : 19 * (b - 1) ≤ (b - 1) * (b - 1) := Nat.mul_le_mul_right _ (by omega)
    omega
  have hXL : L0 b ≤ XX b := by unfold XX; exact Nat.le_self_pow (by norm_num) _
  refine ⟨hL.trans hA, fun ν => ?_, ?_, ?_, by omega⟩
  · refine le_trans (Nat.mul_le_mul_left _ ?_) hA
    unfold aC
    apply Nat.div_le_of_le_mul
    have hc := (h.hH.hctype ν).2
    have : H.ctype ν * b ^ hh b ≤ (6 * XX b - 1) * b ^ hh b := Nat.mul_le_mul_right _ (by omega)
    have h6 : (6 * XX b - 1) * b ^ hh b + b ^ hh b = 6 * XX b * b ^ hh b := by
      rw [← Nat.succ_mul]; congr 1; omega
    omega
  · have := h.hH.hAtop; unfold Amax; omega
  · unfold XX
    exact Nat.pow_le_pow_left (hL.trans hA) 3

/-- the coefficients of `n^j` at monomials with at most three labels -/
theorem coeff_npoly_pow_le {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    {j : ℕ} (hj : j ≤ 3) {s : Var b ns →₀ ℕ} (hs : ldeg s ≤ 3) :
    |(npoly b m M H ^ j).coeff s| ≤ 27 * ((1 + A0 m M : ℕ) : ℚ) ^ 3 * (Amax b jmax : ℚ) ^ 3 := by
  have hb := h.hH.hb
  obtain ⟨b1, b2, b3, -, b5⟩ := Amax_bounds h
  obtain ⟨K, hKdef⟩ : ∃ K : ℚ, K = (Amax b jmax : ℚ) := ⟨_, rfl⟩
  have hK1 : 1 ≤ K := by rw [hKdef]; exact_mod_cast b5
  have hHp := coeff_hplus_pow (b := b) H (K := K) (by linarith) (by rw [hKdef]; exact_mod_cast b1)
    (fun ν => by rw [hKdef]; exact_mod_cast b2 ν) (by rw [hKdef]; exact_mod_cast b3)
  have hn0 : n1 (n0poly (ns := ns) b m M) ≤ A0 m M := n1_n0 (by omega) M
  have hA0 : (0 : ℚ) ≤ A0 m M := by positivity
  have hB : ∀ i, ∀ v ≤ s, |((Hplus b H * X (Var.Y : Var b ns) ^ (m + 1)) ^ i).coeff v| ≤ (3 * K) ^ i := by
    intro i v hv
    rw [mul_pow, mul_comm]
    refine (coeff_mul_le (M := (3 * K) ^ i) (by positivity) (fun w hw => (hHp i w).trans ?_)).trans ?_
    · have : (ldeg w : ℚ) ≤ 3 := by exact_mod_cast (ldeg_mono (hw.trans hv)).trans hs
      have : (ldeg w : ℚ) ^ i ≤ 3 ^ i := pow_le_pow_left₀ (by positivity) this i
      rw [mul_pow]; nlinarith [pow_pos (by linarith : (0 : ℚ) < K) i]
    · rw [← pow_mul, X_pow_eq_monomial]
      have := n1_monomial (Finsupp.single (Var.Y : Var b ns) ((m + 1) * i)) (1 : ℚ)
      rw [abs_one] at this
      nlinarith [pow_pos (by linarith : (0 : ℚ) < 3 * K) i]
  rw [Fm.npoly_eq, add_pow, coeff_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum
    (g := fun k => (A0 m M : ℚ) ^ k * (3 * K) ^ (j - k) * (j.choose k : ℚ)) fun k _ => ?_).trans ?_)
  · rw [← map_natCast (C : ℚ →+* MvPolynomial (Var b ns) ℚ), mul_comm, coeff_C_mul, abs_mul,
      abs_of_nonneg (by positivity), mul_comm]
    refine mul_le_mul_of_nonneg_right ((coeff_pow_mul_le _ (by positivity) (hB (j - k)) k s le_rfl).trans ?_)
      (by positivity)
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (n1_nonneg _) hn0 k) (by positivity)
  · rw [← add_pow]
    have h1 : (1 : ℚ) ≤ (A0 m M : ℚ) + 3 * K := by linarith
    refine ((pow_le_pow_right₀ h1 hj).trans (pow_le_pow_left₀ (by linarith)
      (show (A0 m M : ℚ) + 3 * K ≤ 3 * (1 + A0 m M : ℚ) * K by nlinarith) 3)).trans (le_of_eq ?_)
    rw [hKdef]; push_cast; ring

/-- (S2) for the site list -/
theorem small_siteList {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3) (k : {s // s ∈ siteSet b m M H j}) :
    2 * |(siteList m M jmax H η V x j).num k| < (b : ℤ) ^ wW m M jmax := by
  have hb := h.hH.hb
  obtain ⟨-, -, -, hX, b5⟩ := Amax_bounds h
  obtain ⟨a1, -, -, -, -⟩ := site_props hj k.2
  have hco := coeff_npoly_pow_le h (j := j) (by omega) (s := k.1) (by omega)
  obtain ⟨z, hz⟩ := (coeff_npoly_pow_int (m := m) (j := j) (by omega) (by omega) M H h.hH.hAtopd k.1).1
  have hnum : (siteList m M jmax H η V x j).num k = z + mergeNum b m η j k.1 := by
    simp only [siteList]; rw [hz, Int.floor_intCast]
  set C0 : ℕ := (1 + A0 m M) ^ 3 * Amax b jmax ^ 3
  set e : ℕ := hh b + 3 * PP b
  have hd1 : 1 ≤ dd b := dd_pos (by omega)
  have hbe : 20 ≤ b ^ e := by
    have : b ≤ b ^ e := Nat.le_self_pow (by have := (hh_props (b := b) (by omega)).2.1; omega) b
    omega
  -- `|z| ≤ d³ · 27 C₀`
  have hz' : (|z| : ℚ) ≤ (dd b : ℚ) ^ 3 * (27 * C0) := by
    have : (|z| : ℚ) = (dd b : ℚ) ^ j * |(npoly b m M H ^ j).coeff k.1| := by
      rw [← hz, abs_mul, abs_of_nonneg (by positivity)]
    rw [this]
    have hdj : (dd b : ℚ) ^ j ≤ (dd b : ℚ) ^ 3 := pow_le_pow_right₀ (by exact_mod_cast hd1) (by omega)
    have : 27 * ((1 + A0 m M : ℕ) : ℚ) ^ 3 * (Amax b jmax : ℚ) ^ 3 = 27 * (C0 : ℚ) := by
      simp only [C0]; push_cast; ring
    rw [this] at hco
    exact mul_le_mul hdj hco (abs_nonneg _) (by positivity)
  have hz'' : |z| ≤ (dd b : ℤ) ^ 3 * (27 * C0) := by exact_mod_cast hz'
  have hm : |mergeNum b m η j k.1| ≤ (dd b : ℤ) ^ 3 * (XX b * b ^ e) := by
    unfold mergeNum
    by_cases hc : (j = 3 ∧ ∃ ν, k.1 = topM b m 3 + triU ν)
    · rw [if_pos hc, abs_of_nonneg (by positivity)]
      have : (b : ℤ) ^ (hh b + 3 * (if ∃ ν, k.1 = topM b m 3 + triU ν ∧ η ν = true then PP b else 0))
          ≤ (b : ℤ) ^ e := pow_le_pow_right₀ (by norm_cast; omega) (by simp only [e]; split_ifs <;> omega)
      have h0 : (0 : ℤ) ≤ (dd b : ℤ) ^ 3 * XX b := by positivity
      have := mul_le_mul_of_nonneg_left this h0
      push_cast; linarith
    · rw [if_neg hc, abs_zero]; positivity
  have hXC : XX b ≤ C0 := by
    simp only [C0]; calc XX b ≤ Amax b jmax ^ 3 := hX
      _ ≤ _ := Nat.le_mul_of_pos_left _ (by positivity)
  have hAcal : 27 * C0 + XX b * b ^ e ≤ Acal m M jmax := by
    unfold Acal
    have : 27 * C0 + C0 * b ^ e ≤ 8 * C0 * b ^ e := by nlinarith
    have : XX b * b ^ e ≤ C0 * b ^ e := Nat.mul_le_mul_right _ hXC
    calc 27 * C0 + XX b * b ^ e ≤ 8 * C0 * b ^ e := by omega
      _ = _ := by simp only [C0, e]; ring
  have hw : 2 * dd b ^ 3 * Acal m M jmax < b ^ wW m M jmax := by
    unfold wW
    calc _ < b ^ (Nat.log b (2 * dd b ^ 3 * Acal m M jmax) + 1) := Nat.lt_pow_succ_log_self (by omega) _
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (Nat.le_mul_of_pos_left _ (Arith.PP_pos (by omega)))
  have hw' : 2 * (dd b : ℤ) ^ 3 * Acal m M jmax < (b : ℤ) ^ wW m M jmax := by exact_mod_cast hw
  have hA' : (27 * C0 + XX b * b ^ e : ℤ) ≤ Acal m M jmax := by exact_mod_cast hAcal
  rw [hnum]
  have := abs_add_le z (mergeNum b m η j k.1)
  have hd0 : (0 : ℤ) ≤ (dd b : ℤ) ^ 3 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hA' hd0]

end Ex

/-- **Lemma 6.5 (a), (b)**: `n^j` is a site expansion with `D = d^j`, the `P`, `w` of Definition 6.1;
its integer is `n^j`; (S4) at the top site with `A = A_top^j` -/
theorem siteList_ok {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) :
    (siteList m M jmax H η V x j).Ok b (dd b ^ j) (PP b) (wW m M jmax) ∧
      (siteList m M jmax H η V x j).TopOk b (dd b ^ j) ⟨topSite b m ns j, topSite_mem h.hH.hAtop1 hj⟩ (H.Atop ^ j) ∧
      (siteList m M jmax H η V x j).U b (dd b ^ j) = nR m M jmax H η V x ^ j ∧
      1 ≤ nR m M jmax H η V x := by
  have hb := h.hH.hb
  set S := siteList m M jmax H η V x j
  have hj3 : j ≤ 3 := by omega
  have hd1 : 1 ≤ dd b := dd_pos (by omega)
  have hw1 : 1 ≤ wW m M jmax := by
    unfold wW; exact Nat.mul_pos (Arith.PP_pos (by omega)) (Nat.succ_pos _)
  -- (S1)
  have hsep : ∀ k l : {s // s ∈ siteSet b m M H j}, k ≠ l → S.pos k + wW m M jmax ≤ S.pos l ∨
      S.pos l + wW m M jmax ≤ S.pos k := fun k l hkl =>
    Ex.site_sep h h.hch η hj k.2 l.2 (fun e => hkl (Subtype.ext e))
  have hinj : Function.Injective S.pos := by
    intro k l e; by_contra hkl; rcases hsep k l hkl with h1 | h1 <;> omega
  -- the value
  have hval := Ex.val_siteList h η hj
  have hvalZ : S.val b = (dd b : ℤ) ^ j * (nR m M jmax H η V x : ℤ) ^ j := by exact_mod_cast hval
  obtain ⟨-, -, hge, hn1⟩ := Ex.nR_spec h η
  -- the zero site
  have h0mem : (0 : Var b ns →₀ ℕ) ∈ siteSet b m M H j := by
    unfold siteSet
    refine Finset.mem_sdiff.2 ⟨Finset.mem_union_right _ ?_, ?_⟩
    · unfold macroSet
      refine Finset.mem_union_left _ (Finset.mem_image.2 ⟨(0, fun _ => none), ?_, ?_⟩)
      · simp only [Finset.mem_product, Finset.mem_range, Finset.mem_univ, and_true]; exact Nat.mul_pos (by omega) (by omega)
      · rw [Ex.macroMono_eq]; simp [Ex.gO]
    · unfold dropSet; split_ifs
      · simp only [Finset.mem_image, Finset.mem_univ, true_and, not_exists]
        intro ν e; have := congrArg (fun f => f (Var.hi ν)) e; simp [topM, triS, Finsupp.single_apply] at this
      · simp
  set t : {s // s ∈ siteSet b m M H j} := ⟨topSite b m ns j, topSite_mem h.hH.hAtop1 hj⟩
  have htop : ∀ l, S.pos l ≤ S.pos t := fun l => Ex.le_topSite h η hj l.2
  have hok : S.Ok b (dd b ^ j) (PP b) (wW m M jmax) :=
    { hb := by omega
      hD := Nat.one_le_pow _ _ hd1
      hcop := Nat.Coprime.pow_left j (dd_coprime (by omega))
      hP := Arith.PP_pos (by omega)
      hper := pow_PP_mod_dvd (by omega) (pow_dvd_pow _ hj3)
      hPw := Dvd.intro _ rfl
      inj := hinj
      mulP := fun k => Ex.PP_dvd_mpos h η k.1
      sep := fun k l hlt => by
        have hkl : k ≠ l := fun e => by rw [e] at hlt; omega
        rcases hsep k l hkl with h1 | h1 <;> omega
      small := fun k => Ex.small_siteList h η hj k
      dvd := by rw [hvalZ]; push_cast; exact Dvd.intro _ rfl
      zero := ⟨⟨0, h0mem⟩, Ex.mpos_zero (q := b) (ns := ns) V x (hexp m M jmax ns η)⟩ }
  have hnumt : S.num t = (dd b : ℤ) ^ j * (H.Atop ^ j : ℕ) := by
    show ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff (topSite b m ns j)⌋ + mergeNum b m η j (topSite b m ns j) = _
    rw [Ex.coeff_topSite, mergeNum, if_neg]
    · push_cast
      rw [show ((dd b : ℚ) ^ j * (H.Atop : ℚ) ^ j) = (((dd b : ℤ) ^ j * (H.Atop : ℤ) ^ j : ℤ) : ℚ) by push_cast; ring,
        Int.floor_intCast, add_zero]
    · rintro ⟨-, ν, e⟩
      have := congrArg (fun f => f Var.T) e
      simp [topSite, topM, triU, Finsupp.single_apply] at this; omega
  have hA1 : 1 ≤ H.Atop ^ j := Nat.one_le_pow _ _ h.hH.hAtop1
  have hbelow : S.negLt b t = false := by
    unfold Sites.negLt
    rw [decide_eq_false_iff_not, not_lt]
    have hfil : Finset.univ.filter (fun l => S.pos l < S.pos t) = Finset.univ.erase t := by
      ext l; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, ne_eq, and_true]
      constructor
      · intro hl e; rw [e] at hl; omega
      · intro hl; exact lt_of_le_of_ne (htop l) (fun e => hl (hinj e))
    rw [hfil]
    have hsum := Finset.add_sum_erase Finset.univ (fun l => S.num l * (b : ℤ) ^ S.pos l) (Finset.mem_univ t)
    have hv : S.val b = ∑ l, S.num l * (b : ℤ) ^ S.pos l := rfl
    have hpt : S.pos t = j * (m + 1) * V + j * TT m M jmax ns := Ex.mpos_topSite V x _ j
    -- `n^j ≥ A_top^j b^{pos t}`
    have hq : ((H.Atop : ℚ) * (b : ℚ) ^ TT m M jmax ns * ((b : ℚ) ^ V) ^ (m + 1)) ^ j
        ≤ (nR m M jmax H η V x : ℚ) ^ j := pow_le_pow_left₀ (by positivity) hge j
    have hq' : ((H.Atop : ℚ) * (b : ℚ) ^ TT m M jmax ns * ((b : ℚ) ^ V) ^ (m + 1)) ^ j
        = (((H.Atop ^ j * b ^ S.pos t : ℕ) : ℤ) : ℚ) := by
      rw [hpt]; push_cast; ring
    rw [hq'] at hq
    have hz : ((H.Atop ^ j * b ^ S.pos t : ℕ) : ℤ) ≤ (nR m M jmax H η V x : ℤ) ^ j := by exact_mod_cast hq
    have hd0 : (0 : ℤ) ≤ (dd b : ℤ) ^ j := by positivity
    have := mul_le_mul_of_nonneg_left hz hd0
    rw [hnumt] at hsum
    push_cast at this hsum
    rw [← hv, hvalZ] at hsum
    nlinarith
  refine ⟨hok, ⟨htop, by rw [hnumt]; push_cast; ring, hA1, hbelow⟩, ?_, hn1⟩
  unfold Sites.U
  rw [hvalZ]; push_cast
  rw [Int.mul_ediv_cancel_left _ (by positivity)]
  norm_cast


/-- **Lemma 6.5 (d) and Lemma 8.2**: the lengths -/
theorem len_nR {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) :
    Niceness.len b (nR m M jmax H η V x ^ 2) + Niceness.len b (nR m M jmax H η V x ^ 3)
      = 5 * (m + 1) * V + 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3) := by
  have hl : ∀ j (hj : j = 2 ∨ j = 3), Niceness.len b (nR m M jmax H η V x ^ j)
      = j * (m + 1) * V + j * TT m M jmax ns + Niceness.len b (H.Atop ^ j) := by
    intro j hj
    obtain ⟨hS, hSt, hSU, -⟩ := siteList_ok (η := η) h hj
    rw [← hSU, len_U hS hSt]
    rw [show (siteList m M jmax H η V x j).pos ⟨topSite b m ns j, topSite_mem h.hH.hAtop1 hj⟩
      = j * (m + 1) * V + j * TT m M jmax ns from Ex.mpos_topSite V x _ j]
  rw [hl 2 (Or.inl rfl), hl 3 (Or.inr rfl)]; ring

/-- **Lemma 8.2**: the residue of the root modulo `p` -/
theorem nR_mod {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) :
    ((nR m M jmax H η V x : ℤ) - (∑ i ∈ range m, (M.C i + ∑ j : Fin b, M.Dm i j) + M.Hc)) % ((b : ℤ) - 1) = 0 := by
  have hb := h.hH.hb
  apply Int.emod_eq_zero_of_dvd
  rw [(Ex.nR_spec h η).2.1, Ex.nZ]
  set E := hexp m M jmax ns η
  have hp : (((b - 1 : ℕ) : ℤ)) = (b : ℤ) - 1 := by push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  -- the `R` part
  have hR : (b - 1) ∣ (b ^ V - 1) / dd b := by
    apply Nat.dvd_div_of_mul_dvd
    refine Dvd.dvd.trans ?_ (Ex.dd3_dvd (by omega) h.hsep.1)
    rw [pow_succ, sq]
    exact mul_dvd_mul_left _ ((p_dvd_dd b).trans (dvd_mul_left _ _)) |>.trans (by rw [mul_comm])
  have hR' : ((b : ℤ) - 1) ∣ (((b ^ V - 1) / dd b : ℕ) : ℤ) := by rw [← hp]; exact_mod_cast hR
  -- the label part
  have hL0 : (b - 1) ∣ L0 b := (p_dvd_dd b).trans ((dvd_pow_self _ (by norm_num)).trans (L0_props (by omega)).1)
  have hAt : (b - 1) ∣ H.Atop := (p_dvd_dd b).trans ((dvd_pow_self _ (by norm_num)).trans h.hH.hAtopd)
  have hHp : (b - 1) ∣ Ex.HpN b E H := by
    unfold Ex.HpN
    refine dvd_add (Finset.dvd_sum fun ν _ => dvd_add (dvd_mul_of_dvd_left hL0 _) ?_) (dvd_mul_of_dvd_left hAt _)
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hL0 _) _
  have hHp' : ((b : ℤ) - 1) ∣ (Ex.HpN b E H : ℤ) := by rw [← hp]; exact_mod_cast hHp
  have hsum : ((b : ℤ) - 1) ∣ ∑ i ∈ range m, (M.C i * (b : ℤ) ^ (V * i) + ∑ j : Fin b, M.Dm i j * (b : ℤ) ^ (V * i) * (b : ℤ) ^ x j)
      - ∑ i ∈ range m, (M.C i + ∑ j : Fin b, M.Dm i j) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.dvd_sum fun i _ => ?_
    rw [show M.C i * (b : ℤ) ^ (V * i) + ∑ j : Fin b, M.Dm i j * (b : ℤ) ^ (V * i) * (b : ℤ) ^ x j
        - (M.C i + ∑ j : Fin b, M.Dm i j) = M.C i * ((b : ℤ) ^ (V * i) - 1)
          + ∑ j : Fin b, M.Dm i j * ((b : ℤ) ^ (V * i + x j) - 1) by
      rw [add_sub_add_comm, ← Finset.sum_sub_distrib]; congr 1; · ring
      refine Finset.sum_congr rfl fun j _ => ?_; rw [pow_add]; ring]
    exact dvd_add (dvd_mul_of_dvd_right (Ex.sub_one_dvd_pow _) _)
      (Finset.dvd_sum fun j _ => dvd_mul_of_dvd_right (Ex.sub_one_dvd_pow _) _)
  have e : (((b ^ V - 1) / dd b : ℕ) : ℤ) * ((b : ℤ) ^ (V * m) + 1)
      + ∑ i ∈ range m, (M.C i * (b : ℤ) ^ (V * i) + ∑ j : Fin b, M.Dm i j * (b : ℤ) ^ (V * i) * (b : ℤ) ^ x j)
      + ((M.Hc : ℤ) + Ex.HpN b E H) * (b : ℤ) ^ (V * (m + 1))
      - (∑ i ∈ range m, (M.C i + ∑ j : Fin b, M.Dm i j) + M.Hc)
      = (((b ^ V - 1) / dd b : ℕ) : ℤ) * ((b : ℤ) ^ (V * m) + 1)
        + (∑ i ∈ range m, (M.C i * (b : ℤ) ^ (V * i) + ∑ j : Fin b, M.Dm i j * (b : ℤ) ^ (V * i) * (b : ℤ) ^ x j)
          - ∑ i ∈ range m, (M.C i + ∑ j : Fin b, M.Dm i j))
        + (M.Hc : ℤ) * ((b : ℤ) ^ (V * (m + 1)) - 1) + (Ex.HpN b E H : ℤ) * (b : ℤ) ^ (V * (m + 1)) := by ring
  rw [e]
  exact dvd_add (dvd_add (dvd_add (dvd_mul_of_dvd_left hR' _) hsum) (dvd_mul_of_dvd_right (Ex.sub_one_dvd_pow _) _))
    (dvd_mul_of_dvd_left hHp' _)

end Conj5

/-! ## Moved here from `Conj5.SwitchAux` (runner EA2, 2026-12-12), unchanged, so that the AFFINE
statements below can use it; `Conj5.SwitchAux` now only imports this module. -/

/-!
# Auxiliary facts for the switches (leg SWITCH, runner SW2)

Two facts about the formal root that no other module states (NOTES.md, section "SS"):

1. **the coefficient factorisation of F5-D3.2** (`coeff_npoly_pow_split`): the coefficient of a monomial `s`
   with `ldeg s = l ≤ j` in `npoly ^ j` is `C(j, l) · coeff_{macroPart s}(n₀^{j−l} Y^{l(m+1)}) ·
   coeff_{labelPart s}(H⁺^l)`, and every label-only monomial `L` has `coeff_L(H⁺^{ldeg L}) > 0`
   (`coeff_Hplus_pow_pos`);
2. **the coefficient of the merged site** (`coeff_npoly_cube_triU`): the coefficient of `Y^{3(m+1)} U_ν V_ν W_ν`
   in `npoly³` is `6 · X · aC(c_ν)` (so the monomial is in the support).

Plus the position bookkeeping the switch lemma needs (macro parts of sites, the sites between two members of
one group).  Everything is in the namespace `Conj5.SwAux` except the two facts.
-/

namespace Conj5

open Finset MvPolynomial

set_option linter.unusedSectionVars false

namespace SwAux

/-! ### Supports of polynomials: closure lemmas -/

section Supp

variable {σ : Type*} [DecidableEq σ]

/-- every monomial of `p` satisfies `P` -/
def SuppP (P : (σ →₀ ℕ) → Prop) (p : MvPolynomial σ ℚ) : Prop := ∀ s, p.coeff s ≠ 0 → P s

variable {P : (σ →₀ ℕ) → Prop}

theorem SuppP.add {p q : MvPolynomial σ ℚ} (hp : SuppP P p) (hq : SuppP P q) : SuppP P (p + q) := by
  intro s hs
  rw [MvPolynomial.coeff_add] at hs
  by_cases h : p.coeff s = 0
  · rw [h, zero_add] at hs; exact hq s hs
  · exact hp s h

theorem SuppP.neg {p : MvPolynomial σ ℚ} (hp : SuppP P p) : SuppP P (-p) := by
  intro s hs; rw [coeff_neg, neg_ne_zero] at hs; exact hp s hs

theorem SuppP.sub {p q : MvPolynomial σ ℚ} (hp : SuppP P p) (hq : SuppP P q) : SuppP P (p - q) := by
  rw [sub_eq_add_neg]; exact hp.add hq.neg

theorem SuppP.sum {ι : Type*} (t : Finset ι) (g : ι → MvPolynomial σ ℚ) (h : ∀ i ∈ t, SuppP P (g i)) :
    SuppP P (∑ i ∈ t, g i) := by
  intro s hs
  rw [coeff_sum] at hs
  obtain ⟨i, hi, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  exact h i hi s hne

theorem SuppP.C_mul {p : MvPolynomial σ ℚ} (hp : SuppP P p) (a : ℚ) : SuppP P (C a * p) := by
  intro s hs; rw [coeff_C_mul] at hs; exact hp s (right_ne_zero_of_mul hs)

theorem SuppP.X (v : σ) : SuppP (fun s => s = Finsupp.single v 1) (X v : MvPolynomial σ ℚ) := by
  intro s hs; rw [coeff_X] at hs; split_ifs at hs with h
  · exact h.symm
  · exact absurd rfl hs

theorem SuppP.mono {Q : (σ →₀ ℕ) → Prop} {p : MvPolynomial σ ℚ} (hp : SuppP P p) (h : ∀ s, P s → Q s) :
    SuppP Q p := fun s hs => h s (hp s hs)

theorem SuppP.coeff_eq_zero {p : MvPolynomial σ ℚ} (hp : SuppP P p) {s : σ →₀ ℕ} (hs : ¬ P s) :
    p.coeff s = 0 := by
  by_contra h; exact hs (hp s h)

/-- graded: every monomial has `f`-value `K` -/
abbrev HomF (f : (σ →₀ ℕ) →+ ℕ) (K : ℕ) (p : MvPolynomial σ ℚ) : Prop := SuppP (fun s => f s = K) p

variable {f : (σ →₀ ℕ) →+ ℕ}

theorem HomF.C (a : ℚ) : HomF f 0 (C a : MvPolynomial σ ℚ) := by
  intro s hs; rw [coeff_C] at hs; split_ifs at hs with h
  · show f s = 0; rw [← h, map_zero]
  · exact absurd rfl hs

theorem HomF.X' (v : σ) : HomF f (f (Finsupp.single v 1)) (X v : MvPolynomial σ ℚ) :=
  (SuppP.X v).mono (fun s hs => by rw [hs])

theorem HomF.congr {K K' : ℕ} {p : MvPolynomial σ ℚ} (hp : HomF f K p) (h : K = K') : HomF f K' p := h ▸ hp

theorem HomF.mul {K K' : ℕ} {p q : MvPolynomial σ ℚ} (hp : HomF f K p) (hq : HomF f K' q) :
    HomF f (K + K') (p * q) := by
  intro s hs
  rw [coeff_mul] at hs
  obtain ⟨x, hx, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  have h1 : p.coeff x.1 ≠ 0 := left_ne_zero_of_mul hne
  have h2 : q.coeff x.2 ≠ 0 := right_ne_zero_of_mul hne
  show f s = K + K'
  rw [← hx, map_add, hp _ h1, hq _ h2]

theorem HomF.pow {K : ℕ} {p : MvPolynomial σ ℚ} (hp : HomF f K p) : ∀ n : ℕ, HomF f (n * K) (p ^ n)
  | 0 => by rw [pow_zero, ← C_1]; exact (HomF.C 1).congr (by simp)
  | n + 1 => by rw [pow_succ]; exact ((HomF.pow hp n).mul hp).congr (by ring)

/-- the binomial grading: if `p` has `f = 0` and `q` has `f = 1`, the coefficients of `(p+q)^n` at
`f = l` are those of `C(n,l) p^{n−l} q^l` -/
theorem coeff_add_pow_grade {p q : MvPolynomial σ ℚ} (hp : HomF f 0 p) (hq : HomF f 1 q)
    (n : ℕ) {s : σ →₀ ℕ} {l : ℕ} (hs : f s = l) (hl : l ≤ n) :
    ((p + q) ^ n).coeff s = (n.choose l : ℚ) * (p ^ (n - l) * q ^ l).coeff s := by
  have hc : ∀ (k : ℕ) (r : MvPolynomial σ ℚ), (r * (k : MvPolynomial σ ℚ)).coeff s = (k : ℚ) * r.coeff s := by
    intro k r
    rw [show ((k : MvPolynomial σ ℚ)) = C (k : ℚ) from (map_natCast C k).symm, mul_comm, coeff_C_mul]
  rw [add_pow, coeff_sum, Finset.sum_eq_single (n - l)]
  · rw [hc, show n - (n - l) = l by omega, Nat.choose_symm hl]
  · intro k hk hne
    rw [hc]
    have hh : HomF f (k * 0 + (n - k) * 1) (p ^ k * q ^ (n - k)) := (hp.pow k).mul (hq.pow (n - k))
    rw [hh.coeff_eq_zero, mul_zero]
    have := Finset.mem_range.mp hk
    show ¬ f s = k * 0 + (n - k) * 1
    omega
  · intro h; exfalso; exact h (Finset.mem_range.mpr (by omega))

/-- coefficients of a polynomial whose monomials are single variables -/
abbrev Singles (p : MvPolynomial σ ℚ) : Prop := SuppP (fun s => ∃ v, s = Finsupp.single v 1) p

theorem Singles.sub_X {p : MvPolynomial σ ℚ} (hp : Singles p) (u : σ) (c : ℚ) :
    Singles (p - C c * X u) :=
  hp.sub (((SuppP.X u).mono (fun s hs => ⟨u, hs⟩)).C_mul c)

/-- removing the `u`-term of a polynomial of single variables leaves no monomial containing `u` -/
theorem Singles.homF_sub {p : MvPolynomial σ ℚ} (hp : Singles p) (u : σ) :
    HomF (Finsupp.applyAddHom u) 0 (p - C (p.coeff (Finsupp.single u 1)) * X u) := by
  intro s hs
  show s u = 0
  rw [coeff_sub, coeff_C_mul, coeff_X] at hs
  by_cases h : Finsupp.single u 1 = s
  · subst h; simp at hs
  · rw [if_neg h, mul_zero, sub_zero] at hs
    obtain ⟨v, rfl⟩ := hp _ hs
    have : v ≠ u := fun e => h (by rw [e])
    simp [Finsupp.single_apply, this]

/-- the coefficient of `X_u X_v X_w` (distinct) in the cube of a linear form -/
theorem Singles.coeff_cube {p : MvPolynomial σ ℚ} (hp : Singles p) {u v w : σ} (huv : u ≠ v) (huw : u ≠ w)
    (hvw : v ≠ w) :
    (p ^ 3).coeff (Finsupp.single u 1 + Finsupp.single v 1 + Finsupp.single w 1)
      = 6 * p.coeff (Finsupp.single u 1) * p.coeff (Finsupp.single v 1) * p.coeff (Finsupp.single w 1) := by
  set cu := p.coeff (Finsupp.single u 1)
  set R1 := p - C cu * X u with hR1
  have e1 : p = R1 + C cu * X u := by rw [hR1]; ring
  have hR1h : HomF (Finsupp.applyAddHom u) 0 R1 := hp.homF_sub u
  have hXu : HomF (Finsupp.applyAddHom u) 1 (C cu * X u : MvPolynomial σ ℚ) :=
    ((HomF.C cu).mul (HomF.X' u)).congr (by simp)
  have hs1 : (Finsupp.applyAddHom u) (Finsupp.single u 1 + Finsupp.single v 1 + Finsupp.single w 1) = 1 := by
    simp [Finsupp.single_apply, huv, huw]
  conv_lhs => rw [e1]
  rw [coeff_add_pow_grade hR1h hXu 3 hs1 (by norm_num)]
  rw [show R1 ^ (3 - 1) * (C cu * X u) ^ 1 = C cu * (R1 ^ 2 * X u) by ring, coeff_C_mul, coeff_mul_X']
  rw [if_pos (by simp [Finsupp.single_apply, huv, huw])]
  rw [show Finsupp.single u 1 + Finsupp.single v 1 + Finsupp.single w 1 - Finsupp.single u 1
      = Finsupp.single v 1 + Finsupp.single w 1 by rw [add_assoc, add_tsub_cancel_left]]
  have hR1s : Singles R1 := hp.sub_X u cu
  set cv := R1.coeff (Finsupp.single v 1) with hcv
  have hcv' : cv = p.coeff (Finsupp.single v 1) := by
    rw [hcv, hR1, coeff_sub, coeff_C_mul, coeff_X]; simp [Finsupp.single_left_inj, huv]
  set R2 := R1 - C cv * X v with hR2
  have e2 : R1 = R2 + C cv * X v := by rw [hR2]; ring
  have hR2h : HomF (Finsupp.applyAddHom v) 0 R2 := hR1s.homF_sub v
  have hXv : HomF (Finsupp.applyAddHom v) 1 (C cv * X v : MvPolynomial σ ℚ) :=
    ((HomF.C cv).mul (HomF.X' v)).congr (by simp)
  have hs2 : (Finsupp.applyAddHom v) (Finsupp.single v 1 + Finsupp.single w 1) = 1 := by
    simp [Finsupp.single_apply, hvw]
  conv_lhs => rw [e2]
  rw [coeff_add_pow_grade hR2h hXv 2 hs2 (by norm_num)]
  rw [show R2 ^ (2 - 1) * (C cv * X v) ^ 1 = C cv * (R2 * X v) by ring, coeff_C_mul, coeff_mul_X']
  rw [if_pos (by simp [Finsupp.single_apply, hvw]), add_tsub_cancel_left]
  have hcw : R2.coeff (Finsupp.single w 1) = p.coeff (Finsupp.single w 1) := by
    rw [hR2, hR1, coeff_sub, coeff_sub, coeff_C_mul, coeff_C_mul, coeff_X, coeff_X]
    simp [Finsupp.single_left_inj, huw, hvw]
  rw [hcw, hcv']
  simp only [Nat.choose_one_right, Nat.cast_ofNat]
  ring

/-- polynomials with nonnegative coefficients -/
def Nonneg (p : MvPolynomial σ ℚ) : Prop := ∀ s, 0 ≤ p.coeff s

theorem Nonneg.add {p q : MvPolynomial σ ℚ} (hp : Nonneg p) (hq : Nonneg q) : Nonneg (p + q) :=
  fun s => by rw [MvPolynomial.coeff_add]; exact add_nonneg (hp s) (hq s)

theorem Nonneg.mul {p q : MvPolynomial σ ℚ} (hp : Nonneg p) (hq : Nonneg q) : Nonneg (p * q) :=
  fun s => by rw [coeff_mul]; exact Finset.sum_nonneg (fun x _ => mul_nonneg (hp _) (hq _))

theorem Nonneg.sum {ι : Type*} (t : Finset ι) (g : ι → MvPolynomial σ ℚ) (h : ∀ i ∈ t, Nonneg (g i)) :
    Nonneg (∑ i ∈ t, g i) :=
  fun s => by rw [coeff_sum]; exact Finset.sum_nonneg (fun i hi => h i hi s)

theorem Nonneg.C {a : ℚ} (ha : 0 ≤ a) : Nonneg (C a : MvPolynomial σ ℚ) :=
  fun s => by rw [coeff_C]; split_ifs <;> simp [ha]

theorem Nonneg.X (v : σ) : Nonneg (X v : MvPolynomial σ ℚ) :=
  fun s => by rw [coeff_X]; split_ifs <;> norm_num

theorem Nonneg.pow {p : MvPolynomial σ ℚ} (hp : Nonneg p) : ∀ n : ℕ, Nonneg (p ^ n)
  | 0 => by rw [pow_zero, ← C_1]; exact Nonneg.C zero_le_one
  | n + 1 => by rw [pow_succ]; exact (Nonneg.pow hp n).mul hp

end Supp

/-! ### The grading of the variables of the formal root -/

section VarFacts

variable {q ns : ℕ}

/-- the label degree as an additive map -/
def ldegHom : (Var q ns →₀ ℕ) →+ ℕ where
  toFun := ldeg
  map_zero' := by simp [ldeg]
  map_add' := ldeg_add

@[simp] theorem ldegHom_apply (s : Var q ns →₀ ℕ) : ldegHom s = ldeg s := rfl

/-- the macro degree `Y`-degree + `Z`-degree -/
def macDeg (s : Var q ns →₀ ℕ) : ℕ := s .Y + zdeg s

def macHom : (Var q ns →₀ ℕ) →+ ℕ where
  toFun := macDeg
  map_zero' := by simp [macDeg, zdeg]
  map_add' := fun s t => by simp only [macDeg, zdeg_add, Finsupp.add_apply]; ring

@[simp] theorem macHom_apply (s : Var q ns →₀ ℕ) : macHom s = macDeg s := rfl

theorem ldeg_single (v : Var q ns) (e : ℕ) :
    ldeg (Finsupp.single v e) = if isLabel v = true then e else 0 := by
  cases v <;> simp [ldeg, Finsupp.single_apply, isLabel]

theorem macDeg_single (v : Var q ns) (e : ℕ) :
    macDeg (Finsupp.single v e) = if isLabel v = true then 0 else e := by
  cases v <;> simp [macDeg, zdeg, Finsupp.single_apply, isLabel]

theorem ldeg_eq_zero {s : Var q ns →₀ ℕ} (h : ldeg s = 0) (v : Var q ns) (hv : isLabel v = true) :
    s v = 0 := by
  have hν : ∀ ν, s (.lo ν) + s (.hi ν) + s (.U ν) + s (.Vv ν) + s (.Ww ν) = 0 := by
    intro ν
    have := Finset.single_le_sum (f := fun ν => s (.lo ν) + s (.hi ν) + s (.U ν) + s (.Vv ν) + s (.Ww ν))
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ ν)
    unfold ldeg at h; omega
  cases v with
  | Y => simp [isLabel] at hv
  | Z j => simp [isLabel] at hv
  | lo ν => have := hν ν; omega
  | hi ν => have := hν ν; omega
  | U ν => have := hν ν; omega
  | Vv ν => have := hν ν; omega
  | Ww ν => have := hν ν; omega
  | T => unfold ldeg at h; omega

theorem macDeg_eq_zero {s : Var q ns →₀ ℕ} (h : macDeg s = 0) (v : Var q ns) (hv : isLabel v = false) :
    s v = 0 := by
  cases v with
  | Y => unfold macDeg at h; omega
  | Z j =>
    have := Finset.single_le_sum (f := fun j => s (.Z j)) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
    unfold macDeg zdeg at h; omega
  | _ => simp [isLabel] at hv

theorem isMacroVar_eq (v : Var q ns) : isMacroVar v = !isLabel v := by cases v <;> rfl

theorem macroPart_apply (s : Var q ns →₀ ℕ) (v : Var q ns) :
    macroPart s v = if isLabel v = true then 0 else s v := by
  unfold macroPart; rw [Finsupp.filter_apply, isMacroVar_eq]; cases isLabel v <;> simp

theorem labelPart_apply (s : Var q ns →₀ ℕ) (v : Var q ns) :
    labelPart s v = if isLabel v = true then s v else 0 := by
  unfold labelPart; rw [Finsupp.tsub_apply, macroPart_apply]; split_ifs <;> simp

theorem macro_add_label (s : Var q ns →₀ ℕ) : macroPart s + labelPart s = s := by
  ext v; rw [Finsupp.add_apply, macroPart_apply, labelPart_apply]; split_ifs <;> simp

theorem decomp_unique {a c s : Var q ns →₀ ℕ} (ha : ldeg a = 0) (hc : macDeg c = 0) (h : a + c = s) :
    a = macroPart s ∧ c = labelPart s := by
  constructor <;> ext v <;> have hv := DFunLike.congr_fun h v <;> rw [Finsupp.add_apply] at hv
  · rw [macroPart_apply]
    cases hl : isLabel v
    · rw [macDeg_eq_zero hc v hl] at hv; simpa using hv
    · simp [ldeg_eq_zero ha v hl]
  · rw [labelPart_apply]
    cases hl : isLabel v
    · simp [macDeg_eq_zero hc v hl]
    · rw [ldeg_eq_zero ha v hl] at hv; simpa using hv

/-- **the product of a macro-only and a label-only polynomial** -/
theorem coeff_mul_split {A B : MvPolynomial (Var q ns) ℚ} (hA : HomF ldegHom 0 A) (hB : HomF macHom 0 B)
    (s : Var q ns →₀ ℕ) : (A * B).coeff s = A.coeff (macroPart s) * B.coeff (labelPart s) := by
  rw [coeff_mul, Finset.sum_eq_single (macroPart s, labelPart s)]
  · intro x hx hne
    rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
    by_contra h0
    have h1 : ldeg x.1 = 0 := hA _ (left_ne_zero_of_mul h0)
    have h2 : macDeg x.2 = 0 := hB _ (right_ne_zero_of_mul h0)
    obtain ⟨e1, e2⟩ := decomp_unique h1 h2 hx
    exact hne (Prod.ext e1 e2)
  · intro h; exfalso; apply h
    rw [Finset.HasAntidiagonal.mem_antidiagonal]; exact macro_add_label s

theorem homL_X (v : Var q ns) :
    HomF ldegHom (if isLabel v = true then 1 else 0) (X v : MvPolynomial (Var q ns) ℚ) :=
  (HomF.X' v).congr (by simp [ldeg_single])

theorem homM_X (v : Var q ns) :
    HomF macHom (if isLabel v = true then 0 else 1) (X v : MvPolynomial (Var q ns) ℚ) :=
  (HomF.X' v).congr (by simp [macDeg_single])

theorem homL_Y : HomF ldegHom 0 (X .Y : MvPolynomial (Var q ns) ℚ) := (homL_X _).congr (by simp [isLabel])

theorem homL_Ypow (n : ℕ) : HomF ldegHom 0 (X .Y ^ n : MvPolynomial (Var q ns) ℚ) :=
  (homL_Y.pow n).congr (by simp)

theorem homL_one : HomF ldegHom 0 (1 : MvPolynomial (Var q ns) ℚ) := by rw [← C_1]; exact HomF.C 1

end VarFacts

section Root

variable {b ns : ℕ}

theorem homL_n0 (m : ℕ) (M : Macro b) : HomF ldegHom 0 (n0poly (ns := ns) b m M) := by
  unfold n0poly Rpoly Cpoly
  refine ((((((homL_Ypow _).add homL_Y).sub (homL_Ypow _)).sub homL_one).C_mul _).add ?_).add
    ((homL_Ypow _).C_mul _)
  refine SuppP.sum _ _ (fun i _ => ((homL_Ypow _).C_mul _).add (SuppP.sum _ _ (fun j _ => ?_)))
  rw [mul_assoc]
  have hZ : HomF ldegHom 0 (X (Var.Z j) : MvPolynomial (Var b ns) ℚ) := (homL_X _).congr (by simp [isLabel])
  exact (((homL_Ypow i).mul hZ).congr (by simp)).C_mul _

theorem homL_Hplus (H : High ns) : HomF ldegHom 1 (Hplus b H) := by
  have hl : ∀ v : Var b ns, isLabel v = true → HomF ldegHom 1 (X v : MvPolynomial (Var b ns) ℚ) :=
    fun v hv => (homL_X v).congr (by simp [hv])
  unfold Hplus
  refine (SuppP.sum _ _ (fun ν _ => ?_)).add ((hl _ rfl).C_mul _)
  exact ((((hl _ rfl).add (hl _ rfl)).add (hl _ rfl)).add (hl _ rfl)).C_mul _ |>.add ((hl _ rfl).C_mul _)

theorem homM_Hplus (H : High ns) : HomF macHom 0 (Hplus b H) := by
  have hl : ∀ v : Var b ns, isLabel v = true → HomF macHom 0 (X v : MvPolynomial (Var b ns) ℚ) :=
    fun v hv => (homM_X v).congr (by simp [hv])
  unfold Hplus
  refine (SuppP.sum _ _ (fun ν _ => ?_)).add ((hl _ rfl).C_mul _)
  exact ((((hl _ rfl).add (hl _ rfl)).add (hl _ rfl)).add (hl _ rfl)).C_mul _ |>.add ((hl _ rfl).C_mul _)

theorem singles_Hplus (H : High ns) : Singles (Hplus b H) := by
  have hl : ∀ v : Var b ns, Singles (X v : MvPolynomial (Var b ns) ℚ) :=
    fun v => (SuppP.X v).mono (fun s hs => ⟨v, hs⟩)
  unfold Hplus
  refine (SuppP.sum _ _ (fun ν _ => ?_)).add ((hl _).C_mul _)
  exact (((((hl _).add (hl _)).add (hl _)).add (hl _)).C_mul _).add ((hl _).C_mul _)

theorem nonneg_Hplus (H : High ns) : Nonneg (Hplus b H) := by
  unfold Hplus
  refine (Nonneg.sum _ _ (fun ν _ => ?_)).add ((Nonneg.C (by positivity)).mul (Nonneg.X _))
  exact ((Nonneg.C (by positivity)).mul ((((Nonneg.X _).add (Nonneg.X _)).add (Nonneg.X _)).add
    (Nonneg.X _))).add ((Nonneg.C (by positivity)).mul (Nonneg.X _))

/-- the coefficients of the linear form `H⁺` -/
noncomputable def hcoef (b : ℕ) (H : High ns) : Var b ns → ℚ
  | .lo _ => (L0 b : ℚ)
  | .hi _ => (L0 b : ℚ)
  | .U _ => (L0 b : ℚ)
  | .Vv _ => (L0 b : ℚ)
  | .Ww ν => ((L0 b * aC b (H.ctype ν) : ℕ) : ℚ)
  | .T => (H.Atop : ℚ)
  | _ => 0

theorem coeff_Hplus_single (H : High ns) (v : Var b ns) :
    (Hplus b H).coeff (Finsupp.single v 1) = hcoef b H v := by
  cases v <;> simp only [Hplus, MvPolynomial.coeff_add, coeff_sum, coeff_C_mul, coeff_X] <;>
    simp [Finsupp.single_left_inj, Finsupp.single_eq_single_iff, hcoef]

theorem aC_pos {b c : ℕ} (hb : 7 ≤ b) (hc : 1 ≤ c) : 1 ≤ aC b c := by
  unfold aC
  have hX : 1 ≤ XX b := by unfold XX; have := (L0_props hb).2.2.1; exact Nat.one_le_pow _ _ this
  have hp : 1 ≤ b ^ hh b := Nat.one_le_pow _ _ (by omega)
  rw [Nat.le_div_iff_mul_le (by omega)]
  have : 1 ≤ c * b ^ hh b := Nat.mul_le_mul hc hp
  omega

theorem hcoef_pos (hb : 7 ≤ b) (H : High ns) (hc : ∀ ν, 1 ≤ H.ctype ν) (hA : 1 ≤ H.Atop)
    (v : Var b ns) (hv : isLabel v = true) : 0 < hcoef b H v := by
  have hL := (L0_props hb).2.2.1
  cases v with
  | Y => simp [isLabel] at hv
  | Z j => simp [isLabel] at hv
  | Ww ν =>
    simp only [hcoef]
    have := aC_pos hb (hc ν)
    exact_mod_cast Nat.mul_pos (by omega) (by omega)
  | T => simp only [hcoef]; exact_mod_cast hA
  | _ => simp only [hcoef]; exact_mod_cast hL

end Root

end SwAux

open SwAux

/-- **Fact 2 (F5-D3.2), the coefficient factorisation**: a monomial with `l = ldeg s ≤ j` has coefficient
`C(j, l) · coeff_{macroPart s}(n₀^{j−l} Y^{l(m+1)}) · coeff_{labelPart s}((H⁺)^l)` in `npoly ^ j` -/
theorem coeff_npoly_pow_split {b m ns : ℕ} (M : Macro b) (H : High ns) (j : ℕ) (s : Var b ns →₀ ℕ)
    (hl : ldeg s ≤ j) :
    (npoly b m M H ^ j).coeff s = (j.choose (ldeg s) : ℚ)
      * (n0poly b m M ^ (j - ldeg s) * (X Var.Y : MvPolynomial (Var b ns) ℚ) ^ (ldeg s * (m + 1))).coeff
          (macroPart s)
      * (Hplus b H ^ ldeg s).coeff (labelPart s) := by
  have hq : HomF ldegHom 1 (Hplus b H * X .Y ^ (m + 1)) :=
    ((homL_Hplus H).mul (homL_Ypow (m + 1))).congr (by norm_num)
  unfold npoly
  rw [coeff_add_pow_grade (homL_n0 m M) hq j (s := s) (l := ldeg s) rfl hl]
  rw [show n0poly b m M ^ (j - ldeg s) * (Hplus b H * X .Y ^ (m + 1)) ^ ldeg s
      = (n0poly b m M ^ (j - ldeg s) * X .Y ^ (ldeg s * (m + 1))) * Hplus b H ^ ldeg s by
    rw [mul_pow, ← pow_mul]; ring]
  rw [coeff_mul_split (((homL_n0 m M).pow _).mul (homL_Ypow _) |>.congr (by simp))
    (((homM_Hplus H).pow _).congr (by simp)), mul_assoc]

/-- **Fact 2, positivity of the label part**: every label-only monomial `L` has a positive coefficient in
`(H⁺)^{ldeg L}` -/
theorem coeff_Hplus_pow_pos {b ns : ℕ} (hb : 7 ≤ b) (H : High ns) (hc : ∀ ν, 1 ≤ H.ctype ν)
    (hA : 1 ≤ H.Atop) : ∀ (l : ℕ) (L : Var b ns →₀ ℕ), (∀ v, isLabel v = false → L v = 0) → ldeg L = l →
      0 < (Hplus b H ^ l).coeff L := by
  intro l
  induction l with
  | zero =>
    intro L hL h0
    have : L = 0 := by
      ext v
      cases hv : isLabel v
      · exact hL v hv
      · exact ldeg_eq_zero h0 v hv
    subst this
    simp
  | succ l ih =>
    intro L hL h0
    obtain ⟨v, hv, hLv⟩ : ∃ v, isLabel v = true ∧ L v ≠ 0 := by
      by_contra hn
      push_neg at hn
      have : L = 0 := by
        ext v
        cases hv : isLabel v
        · exact hL v hv
        · exact hn v hv
      rw [this] at h0; simp [ldeg] at h0
    have hle : Finsupp.single v 1 ≤ L := by
      rw [Finsupp.single_le_iff]; omega
    have hsum : L - Finsupp.single v 1 + Finsupp.single v 1 = L := tsub_add_cancel_of_le hle
    have hdeg : ldeg (L - Finsupp.single v 1) = l := by
      have := ldeg_add (L - Finsupp.single v 1) (Finsupp.single v 1)
      rw [hsum, ldeg_single, if_pos hv] at this; omega
    have hL' : ∀ v', isLabel v' = false → (L - Finsupp.single v 1 : Var b ns →₀ ℕ) v' = 0 := by
      intro v' hv'; rw [Finsupp.tsub_apply, hL v' hv']; exact Nat.zero_sub _
    rw [pow_succ, coeff_mul]
    have hmem : (L - Finsupp.single v 1, Finsupp.single v 1) ∈ Finset.HasAntidiagonal.antidiagonal L := by
      rw [Finset.HasAntidiagonal.mem_antidiagonal]; exact hsum
    refine lt_of_lt_of_le ?_ (Finset.single_le_sum (fun x _ => mul_nonneg ((nonneg_Hplus H).pow l x.1)
      (nonneg_Hplus H x.2)) hmem)
    rw [coeff_Hplus_single]
    exact mul_pos (ih _ hL' hdeg) (hcoef_pos hb H hc hA v hv)

/-- the merged site `Y^{3(m+1)} U_ν V_ν W_ν`: label degree, macro part, label part -/
theorem ldeg_topM_triU {b m ns : ℕ} (ν : Fin ns) : ldeg (topM b m 3 + triU (q := b) ν) = 3 := by
  simp only [topM, triU, ldeg_add, ldeg_single, isLabel]; rfl

theorem macroPart_topM_triU {b m ns : ℕ} (ν : Fin ns) :
    macroPart (topM b m 3 + triU (q := b) ν) = topM b m 3 := by
  ext v; rw [macroPart_apply]; cases v <;> simp [topM, triU, isLabel, Finsupp.single_apply]

theorem labelPart_topM_triU {b m ns : ℕ} (ν : Fin ns) :
    labelPart (topM b m 3 + triU (q := b) ν) = triU ν := by
  ext v; rw [labelPart_apply]; cases v <;> simp [topM, triU, isLabel, Finsupp.single_apply]

/-- **Fact 1: the coefficient of the merged site** `Y^{3(m+1)} U_ν V_ν W_ν` in `npoly³` is `6 X aC(c_ν)` -/
theorem coeff_npoly_cube_triU {b m ns : ℕ} (M : Macro b) (H : High ns) (ν : Fin ns) :
    (npoly b m M H ^ 3).coeff (topM b m 3 + triU ν) = 6 * (XX b : ℚ) * aC b (H.ctype ν) := by
  rw [coeff_npoly_pow_split M H 3 _ (by rw [ldeg_topM_triU]), ldeg_topM_triU, macroPart_topM_triU,
    labelPart_topM_triU]
  have hsU : (Var.U ν : Var b ns) ≠ Var.Vv ν := by simp
  have hsW : (Var.U ν : Var b ns) ≠ Var.Ww ν := by simp
  have hVW : (Var.Vv ν : Var b ns) ≠ Var.Ww ν := by simp
  rw [triU, (singles_Hplus H).coeff_cube hsU hsW hVW, coeff_Hplus_single, coeff_Hplus_single,
    coeff_Hplus_single]
  simp only [Nat.choose_self, Nat.cast_one, one_mul, Nat.sub_self, pow_zero, topM, coeff_X_pow,
    if_true, hcoef, XX]
  push_cast
  ring

/-- the merged site is in the support of `npoly³` -/
theorem mem_support_cube_triU {b m ns : ℕ} (hb : 7 ≤ b) (M : Macro b) (H : High ns) (ν : Fin ns)
    (hc : 1 ≤ H.ctype ν) : topM b m 3 + triU ν ∈ (npoly b m M H ^ 3).support := by
  rw [mem_support_iff, coeff_npoly_cube_triU]
  have hX : 1 ≤ XX b := by unfold XX; have := (L0_props hb).2.2.1; exact Nat.one_le_pow _ _ this
  have := aC_pos hb hc
  have : (0 : ℚ) < 6 * (XX b : ℚ) * aC b (H.ctype ν) := by
    have h1 : (0 : ℚ) < XX b := by exact_mod_cast hX
    have h2 : (0 : ℚ) < aC b (H.ctype ν) := by exact_mod_cast this
    positivity
  exact this.ne'

namespace SwAux

/-! ### Signs of site lists -/

section SitesGen

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {S S' : Sites ι} {b D P w : ℕ}

theorem negLe_of_ne (h : S.Ok b D P w) {k : ι} (hk : S.num k ≠ 0) :
    S.negLe b k = decide (S.num k < 0) := by
  apply Bool.eq_iff_iff.mpr
  rw [negLe_iff h, decide_eq_true_iff]
  constructor
  · rintro ⟨l, hl, hneg, hz⟩
    by_cases hlk : l = k
    · subst hlk; exact hneg
    · have : S.pos l < S.pos k := lt_of_le_of_ne hl (fun e => hlk (h.inj e))
      exact absurd (hz k this le_rfl) hk
  · intro hneg
    exact ⟨k, le_rfl, hneg, fun l' h1 h2 => absurd (lt_of_lt_of_le h1 h2) (lt_irrefl _)⟩

theorem negLt_eq_negLe_of_zero (h : S.Ok b D P w) {k : ι} (hk : S.num k = 0) :
    S.negLt b k = S.negLe b k := by
  apply Bool.eq_iff_iff.mpr
  rw [negLe_iff h, negLt_iff h]
  constructor
  · rintro ⟨l, hl, hneg, hz⟩
    refine ⟨l, hl.le, hneg, fun l' h1 h2 => ?_⟩
    rcases lt_or_eq_of_le h2 with h2 | h2
    · exact hz l' h1 h2
    · rw [h.inj h2, hk]
  · rintro ⟨l, hl, hneg, hz⟩
    have hlk : l ≠ k := by rintro rfl; rw [hk] at hneg; exact lt_irrefl _ hneg
    exact ⟨l, lt_of_le_of_ne hl (fun e => hlk (h.inj e)), hneg, fun l' h1 h2 => hz l' h1 h2.le⟩

/-- `negLt` at `k` when every site in `[pos k₁, pos k)` has a nonzero numerator of sign `neg` -/
theorem negLt_of_block (h : S.Ok b D P w) {k k₁ : ι} (h1 : S.pos k₁ < S.pos k) (neg : Prop) [Decidable neg]
    (hblock : ∀ l, S.pos k₁ ≤ S.pos l → S.pos l < S.pos k → S.num l ≠ 0 ∧ (S.num l < 0 ↔ neg)) :
    S.negLt b k = decide neg := by
  obtain ⟨l₀, hl₀, hmax⟩ := Finset.exists_max_image (univ.filter (fun l => S.pos l < S.pos k)) S.pos
    ⟨k₁, by simp [h1]⟩
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl₀ hmax
  obtain ⟨hne0, hsgn⟩ := hblock l₀ (hmax k₁ h1) hl₀
  apply Bool.eq_iff_iff.mpr
  rw [negLt_iff h, decide_eq_true_iff]
  constructor
  · rintro ⟨l, hl, hneg, hz⟩
    rcases lt_or_eq_of_le (hmax l hl) with hlt | heq
    · exact absurd (hz l₀ hlt hl₀) hne0
    · rw [h.inj heq] at hneg; exact hsgn.mp hneg
  · intro hn
    exact ⟨l₀, hl₀, hsgn.mpr hn, fun l' h1' h2' => absurd (hmax l' h2') (not_le.mpr h1')⟩

theorem negLt_transfer (h : S.Ok b D P w) (h' : S'.Ok b D P w) (hnum : S'.num = S.num)
    (hord : ∀ k l, S.pos k < S.pos l ↔ S'.pos k < S'.pos l) (k : ι) : S'.negLt b k = S.negLt b k := by
  apply Bool.eq_iff_iff.mpr
  rw [negLt_iff h, negLt_iff h', hnum]
  simp only [← hord]

end SitesGen

/-! ### Macro monomials -/

section MacroMono

variable {q ns : ℕ}

/-- `Σ_l c_l · e_{Z l}` -/
noncomputable def zsum (c : Fin q → ℕ) : Var q ns →₀ ℕ := ∑ l, Finsupp.single (.Z l) (c l)

theorem zsum_apply (c : Fin q → ℕ) (v : Var q ns) :
    zsum c v = match v with | .Z j => c j | _ => 0 := by
  unfold zsum; rw [Finset.sum_apply']; cases v <;> simp [Finsupp.single_apply]

/-- the offsets of a function `Fin j → Option (Fin q)` as a monomial -/
noncomputable def optMono {j : ℕ} (f : Fin j → Option (Fin q)) : Var q ns →₀ ℕ :=
  ∑ i, (match f i with
    | none => 0
    | some l => Finsupp.single (.Z l) 1)

theorem macroMono_eq {j : ℕ} (a : ℕ) (f : Fin j → Option (Fin q)) :
    macroMono (ns := ns) a f = Finsupp.single .Y a + optMono f := rfl

theorem exists_optMono : ∀ (j : ℕ) (c : Fin q → ℕ), ∑ l, c l ≤ j →
    ∃ f : Fin j → Option (Fin q), optMono (ns := ns) f = zsum c
  | 0, c, hc => by
    have h0 : ∀ l, c l = 0 := fun l => by
      have := Finset.single_le_sum (f := c) (fun _ _ => Nat.zero_le _) (Finset.mem_univ l); omega
    refine ⟨Fin.elim0, ?_⟩
    ext v; rw [zsum_apply]; simp only [optMono, Finset.univ_eq_empty, Finset.sum_empty]
    cases v <;> simp [h0]
  | j + 1, c, hc => by
    by_cases h0 : ∀ l, c l = 0
    · refine ⟨fun _ => none, ?_⟩
      ext v; rw [zsum_apply]; simp only [optMono, Finset.sum_const_zero]
      cases v <;> simp [h0]
    · push_neg at h0
      obtain ⟨l, hl⟩ := h0
      have hsum := Finset.sum_update_of_mem (Finset.mem_univ l) c (c l - 1)
      have hsum' := Finset.add_sum_erase Finset.univ c (Finset.mem_univ l)
      rw [← Finset.sdiff_singleton_eq_erase] at hsum'
      obtain ⟨f', hf'⟩ := exists_optMono j (Function.update c l (c l - 1)) (by omega)
      refine ⟨Fin.cons (some l) f', ?_⟩
      have e : optMono (ns := ns) (Fin.cons (some l) f' : Fin (j + 1) → Option (Fin q))
          = Finsupp.single (.Z l) 1 + optMono f' := by
        unfold optMono; rw [Fin.sum_univ_succ]; simp only [Fin.cons_zero, Fin.cons_succ]
      rw [e, hf']
      ext v; rw [Finsupp.add_apply, zsum_apply, zsum_apply]
      cases v with
      | Z i =>
        simp only [Finsupp.single_apply, Var.Z.injEq, Function.update_apply]
        by_cases hi : i = l
        · subst hi; simp; omega
        · simp [hi, Ne.symm hi]
      | _ => simp

theorem ldeg_optMono {j : ℕ} (f : Fin j → Option (Fin q)) : ldeg (optMono (ns := ns) f) = 0 := by
  unfold optMono
  rw [← ldegHom_apply, map_sum]
  refine Finset.sum_eq_zero (fun i _ => ?_)
  rcases f i with _ | l <;> simp [ldeg_single, isLabel, ldeg]

theorem zdeg_single (v : Var q ns) (e : ℕ) :
    zdeg (Finsupp.single v e) = match v with | .Z _ => e | _ => 0 := by
  cases v <;> simp [zdeg, Finsupp.single_apply]

def zdegHom : (Var q ns →₀ ℕ) →+ ℕ where
  toFun := zdeg
  map_zero' := by simp [zdeg]
  map_add' := zdeg_add

theorem zdeg_optMono {j : ℕ} (f : Fin j → Option (Fin q)) : zdeg (optMono (ns := ns) f) ≤ j := by
  unfold optMono
  rw [show zdeg (∑ i, (match f i with | none => (0 : Var q ns →₀ ℕ) | some l => Finsupp.single (.Z l) 1))
      = zdegHom (∑ i, (match f i with | none => (0 : Var q ns →₀ ℕ) | some l => Finsupp.single (.Z l) 1))
      from rfl, map_sum]
  calc ∑ i, zdegHom (match f i with | none => (0 : Var q ns →₀ ℕ) | some l => Finsupp.single (.Z l) 1)
      ≤ ∑ _i : Fin j, 1 := Finset.sum_le_sum (fun i _ => by
        rcases f i with _ | l
        · simp [zdegHom, zdeg]
        · show zdeg _ ≤ 1; simp [zdeg_single])
    _ = j := by simp

theorem optMono_Y {j : ℕ} (f : Fin j → Option (Fin q)) : optMono (ns := ns) f .Y = 0 := by
  unfold optMono
  rw [Finset.sum_apply']
  refine Finset.sum_eq_zero (fun i _ => ?_)
  rcases f i with _ | l <;> simp

theorem mem_macroSet_iff {m j : ℕ} {μ : Var q ns →₀ ℕ} (hμ : μ ∈ macroSet q ns m j) :
    ∃ (a : ℕ) (f : Fin j → Option (Fin q)), a ≤ j * (m + 1) ∧ μ = Finsupp.single .Y a + optMono f ∧
      (a = j * (m + 1) → optMono (ns := ns) f = 0) := by
  unfold macroSet at hμ
  rcases Finset.mem_union.mp hμ with h | h
  · obtain ⟨⟨a, f⟩, haf, rfl⟩ := Finset.mem_image.mp h
    rw [Finset.mem_product, Finset.mem_range] at haf
    exact ⟨a, f, haf.1.le, rfl, fun e => by omega⟩
  · rw [Finset.mem_singleton.mp h]
    exact ⟨j * (m + 1), fun _ => none, le_rfl, by simp [optMono], fun _ => by simp [optMono]⟩

theorem ldeg_of_macroSet {m j : ℕ} {μ : Var q ns →₀ ℕ} (hμ : μ ∈ macroSet q ns m j) :
    ldeg μ = 0 ∧ zdeg μ ≤ j ∧ μ .Y ≤ j * (m + 1) := by
  obtain ⟨a, f, ha, rfl, -⟩ := mem_macroSet_iff hμ
  refine ⟨?_, ?_, ?_⟩
  · rw [ldeg_add, ldeg_optMono, ldeg_single]; simp [isLabel]
  · rw [zdeg_add, zdeg_single]; simpa using zdeg_optMono f
  · rw [Finsupp.add_apply, optMono_Y]; simpa using ha

theorem macroPart_of_ldeg_zero {s : Var q ns →₀ ℕ} (h : ldeg s = 0) : macroPart s = s := by
  ext v; rw [macroPart_apply]; split_ifs with hv
  · exact (ldeg_eq_zero h v hv).symm
  · rfl

theorem macroPart_eq (s : Var q ns →₀ ℕ) :
    macroPart s = Finsupp.single .Y (s .Y) + zsum (fun l => s (.Z l)) := by
  ext v; rw [macroPart_apply, Finsupp.add_apply, zsum_apply]
  cases v <;> simp [isLabel, Finsupp.single_apply]

theorem zdeg_zsum (c : Fin q → ℕ) : zdeg (zsum (ns := ns) c) = ∑ l, c l := by
  unfold zdeg; simp only [zsum_apply]

theorem zdeg_macroPart (s : Var q ns →₀ ℕ) : zdeg (macroPart s) = zdeg s := by
  unfold zdeg; simp only [macroPart_apply, isLabel]; rfl

theorem ldeg_labelPart (s : Var q ns →₀ ℕ) : ldeg (labelPart s) = ldeg s := by
  unfold ldeg; simp only [labelPart_apply, isLabel]; rfl

theorem ldeg_macroPart (s : Var q ns →₀ ℕ) : ldeg (macroPart s) = 0 := by
  unfold ldeg; simp [macroPart_apply, isLabel]

theorem isPattern_labelPart {s : Var q ns →₀ ℕ} (h : ldeg s ≤ 3) : IsPattern (labelPart s) := by
  refine ⟨fun v hv => ?_, by rw [ldeg_labelPart]; exact h⟩
  rw [Finsupp.mem_support_iff, labelPart_apply] at hv
  by_contra hn; exact hv (by simp [hn])

end MacroMono

end SwAux

namespace SwAux

/-! ### The weight `3·deg_Y + deg_Z`: no `Z` at the top column -/

section Weight

variable {σ : Type*} [DecidableEq σ] {f : (σ →₀ ℕ) →+ ℕ}

theorem SuppP.le_of_homF {K K' : ℕ} {p : MvPolynomial σ ℚ} (h : HomF f K p) (hK : K ≤ K') :
    SuppP (fun s => f s ≤ K') p := h.mono (fun s hs => by rw [hs]; exact hK)

theorem SuppP.mul_le {K K' : ℕ} {p q : MvPolynomial σ ℚ} (hp : SuppP (fun s => f s ≤ K) p)
    (hq : SuppP (fun s => f s ≤ K') q) : SuppP (fun s => f s ≤ K + K') (p * q) := by
  intro s hs
  rw [coeff_mul] at hs
  obtain ⟨x, hx, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  have h1 := hp _ (left_ne_zero_of_mul hne)
  have h2 := hq _ (right_ne_zero_of_mul hne)
  show f s ≤ K + K'
  rw [← hx, map_add]; omega

theorem SuppP.pow_le {K : ℕ} {p : MvPolynomial σ ℚ} (hp : SuppP (fun s => f s ≤ K) p) :
    ∀ n : ℕ, SuppP (fun s => f s ≤ n * K) (p ^ n)
  | 0 => by rw [pow_zero, ← C_1]; exact SuppP.le_of_homF (HomF.C 1) (by simp)
  | n + 1 => by rw [pow_succ]; exact (SuppP.mul_le (SuppP.pow_le hp n) hp).mono (fun s hs => by
      show f s ≤ (n + 1) * K; rw [add_mul, one_mul]; exact hs)

end Weight

section Root2

variable {b ns : ℕ}

def wtHom : (Var b ns →₀ ℕ) →+ ℕ where
  toFun := fun s => 3 * s .Y + zdeg s
  map_zero' := by simp [zdeg]
  map_add' := fun s t => by simp only [Finsupp.add_apply, zdeg_add]; ring

theorem wt_npoly (m : ℕ) (M : Macro b) (H : High ns) :
    SuppP (fun s => wtHom s ≤ 3 * (m + 1)) (npoly b m M H) := by
  have hY : HomF wtHom 3 (X .Y : MvPolynomial (Var b ns) ℚ) :=
    (HomF.X' _).congr (by simp [wtHom, zdeg, Finsupp.single_apply])
  have hYn : ∀ n, n ≤ m + 1 → SuppP (fun s => wtHom s ≤ 3 * (m + 1)) (X .Y ^ n : MvPolynomial (Var b ns) ℚ) :=
    fun n hn => SuppP.le_of_homF (hY.pow n) (by omega)
  have h1 : SuppP (fun s => wtHom s ≤ 3 * (m + 1)) (1 : MvPolynomial (Var b ns) ℚ) := by
    rw [← C_1]; exact SuppP.le_of_homF (HomF.C 1) (Nat.zero_le _)
  unfold npoly n0poly Rpoly Cpoly
  refine ((((((((hYn _ le_rfl).add (SuppP.le_of_homF hY (by omega))).sub (hYn _ (by omega))).sub h1).C_mul
    _).add ?_).add ((hYn _ le_rfl).C_mul _)).add ?_)
  · refine SuppP.sum _ _ (fun i hi => ((hYn _ ?_).C_mul _).add (SuppP.sum _ _ (fun j _ => ?_)))
    · have := Finset.mem_range.mp hi; omega
    · rw [mul_assoc]
      have hZ : HomF wtHom 1 (X (Var.Z j) : MvPolynomial (Var b ns) ℚ) :=
        (HomF.X' _).congr (by simp [wtHom, zdeg, Finsupp.single_apply])
      have := Finset.mem_range.mp hi
      exact (SuppP.le_of_homF ((hY.pow i).mul hZ) (by omega)).C_mul _
  · have hH : SuppP (fun s => wtHom s ≤ 0) (Hplus b H) := (homM_Hplus H).mono (fun s hs => by
      have h0 : s .Y = 0 := macDeg_eq_zero hs .Y rfl
      have hs' : macDeg s = 0 := hs
      have hz : zdeg s = 0 := by unfold macDeg at hs'; omega
      show 3 * s .Y + zdeg s ≤ 0; omega)
    exact (SuppP.mul_le hH (hYn _ le_rfl)).mono (fun s hs => by simpa using hs)

/-- a monomial of `npoly ^ j` in the top column has no offset -/
theorem zdeg_top_col {m j : ℕ} (M : Macro b) (H : High ns) {s : Var b ns →₀ ℕ}
    (hs : s ∈ (npoly b m M H ^ j).support) (hY : s .Y = j * (m + 1)) : zdeg s = 0 := by
  have := (wt_npoly m M H).pow_le j s (mem_support_iff.mp hs)
  simp only [wtHom, AddMonoidHom.coe_mk, ZeroHom.coe_mk] at this
  rw [hY] at this
  nlinarith

theorem ldeg_drop {m j : ℕ} {s : Var b ns →₀ ℕ} (hs : s ∈ dropSet b m ns j) : ldeg s = 3 := by
  unfold dropSet at hs
  split_ifs at hs
  · obtain ⟨ν, -, rfl⟩ := Finset.mem_image.mp hs
    simp only [topM, triS, ldeg_add, ldeg_single, isLabel]; rfl
  · simp at hs

theorem site_cases {m j : ℕ} {M : Macro b} {H : High ns} {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) :
    (s ∈ (npoly b m M H ^ j).support ∨ s ∈ macroSet b ns m j) ∧ s ∉ dropSet b m ns j := by
  unfold siteSet at hs
  rw [Finset.mem_sdiff, Finset.mem_union] at hs
  exact hs

theorem site_degs {m j : ℕ} {M : Macro b} {H : High ns} {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) : ldeg s ≤ j ∧ zdeg s ≤ j ∧ s .Y ≤ j * (m + 1) := by
  rcases (site_cases hs).1 with h | h
  · obtain ⟨h1, h2, -⟩ := support_npoly_pow M H h
    exact ⟨by omega, by omega, h2⟩
  · obtain ⟨h1, h2, h3⟩ := ldeg_of_macroSet h
    exact ⟨by omega, h2, h3⟩

theorem macroSet_mem_siteSet {m j : ℕ} {M : Macro b} {H : High ns} {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m j) : μ ∈ siteSet b m M H j := by
  unfold siteSet
  rw [Finset.mem_sdiff, Finset.mem_union]
  refine ⟨Or.inr hμ, fun hd => ?_⟩
  have := ldeg_drop hd
  rw [(ldeg_of_macroSet hμ).1] at this
  exact absurd this (by norm_num)

/-- the macro part of a site is a macro site -/
theorem macroPart_mem {m j : ℕ} {M : Macro b} {H : High ns} {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) : macroPart s ∈ macroSet b ns m j := by
  rcases (site_cases hs).1 with h | h
  · obtain ⟨h1, h2, -⟩ := support_npoly_pow M H h
    rw [macroPart_eq]
    rcases lt_or_eq_of_le h2 with hlt | heq
    · obtain ⟨f, hf⟩ := exists_optMono (ns := ns) j (fun l => s (.Z l)) (by
        have := zdeg_zsum (ns := ns) (fun l => s (.Z l))
        rw [← this]; unfold zdeg; simp only [zsum_apply]; unfold zdeg at h1; omega)
      rw [← hf]
      unfold macroSet
      refine Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(s .Y, f), ?_, rfl⟩)
      exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr hlt, Finset.mem_univ _⟩
    · have hz := zdeg_top_col M H h heq
      have : zsum (ns := ns) (fun l => s (.Z l)) = 0 := by
        ext v; rw [zsum_apply]
        cases v with
        | Z l =>
          have := Finset.single_le_sum (f := fun l => s (.Z l)) (fun _ _ => Nat.zero_le _)
            (Finset.mem_univ l)
          unfold zdeg at hz; simp only [Finsupp.coe_zero, Pi.zero_apply] at this ⊢; omega
        | _ => rfl
      rw [this, add_zero, heq]
      unfold macroSet
      exact Finset.mem_union_right _ (Finset.mem_singleton_self _)
  · rw [macroPart_of_ldeg_zero (ldeg_of_macroSet h).1]; exact h

end Root2

/-! ### Positions of macro monomials -/

section MacroPos

variable {b ns : ℕ}

theorem mpos_zsum (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (c : Fin b → ℕ) :
    mpos V x E (zsum (ns := ns) c) = ∑ l, c l * x l := by
  unfold zsum
  rw [show mpos V x E (∑ l, Finsupp.single (Var.Z l : Var b ns) (c l))
      = mposHom V x E (∑ l, Finsupp.single (Var.Z l : Var b ns) (c l)) from rfl, map_sum]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  show mpos V x E _ = _
  rw [mpos_single]; rfl

theorem mpos_optMono (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) {j : ℕ} (f : Fin j → Option (Fin b)) :
    mpos V x E (optMono (ns := ns) f) = ∑ i, (f i).elim 0 (fun l => x l) := by
  unfold optMono
  rw [show mpos V x E (∑ i, (match f i with | none => (0 : Var b ns →₀ ℕ) | some l => Finsupp.single (.Z l) 1))
      = mposHom V x E (∑ i, (match f i with | none => (0 : Var b ns →₀ ℕ) | some l => Finsupp.single (.Z l) 1))
      from rfl, map_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rcases f i with _ | l
  · simp [mposHom, mpos]
  · show mpos V x E _ = _
    rw [mpos_single]; simp [vpos]

theorem mpos_macroPart (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var b ns →₀ ℕ) :
    mpos V x E (macroPart s) = s .Y * V + ∑ l, s (.Z l) * x l := by
  rw [macroPart_eq, mpos_add, mpos_single, mpos_zsum]; rfl

theorem mpos_split (V : ℕ) (x : ℕ → ℕ) (E : HighExp ns) (s : Var b ns →₀ ℕ) :
    mpos V x E s = mpos V x E (macroPart s) + mpos V x E (labelPart s) := by
  rw [← mpos_add, macro_add_label]

/-- offsets of at most three variables: bounded and `Θ`-separated -/
theorem offsets_le {P Θ V : ℕ} {x : ℕ → ℕ} (hsep : Sep b P Θ V x) (c : Fin b → ℕ) (hc : ∑ l, c l ≤ 3) :
    ∑ l, c l * x l + Θ ≤ V := by
  obtain ⟨-, -, -, hmono, -, hV, -⟩ := hsep
  have hb : ∀ l : Fin b, x l ≤ x (b - 1) := by
    intro l
    have hl := l.isLt
    rcases eq_or_lt_of_le (Nat.le_sub_one_of_lt hl) with e | e
    · rw [e]
    · exact (hmono (Set.mem_Iio.mpr hl) (Set.mem_Iio.mpr (by omega)) e).le
  have : ∑ l, c l * x l ≤ 3 * x (b - 1) :=
    calc ∑ l, c l * x l ≤ ∑ l, c l * x (b - 1) := Finset.sum_le_sum (fun l _ => Nat.mul_le_mul_left _ (hb l))
      _ = (∑ l, c l) * x (b - 1) := by rw [Finset.sum_mul]
      _ ≤ 3 * x (b - 1) := Nat.mul_le_mul_right _ hc
  omega

theorem offsets_sep {P Θ V : ℕ} {x : ℕ → ℕ} (hsep : Sep b P Θ V x) (c c' : Fin b → ℕ) (hc : ∑ l, c l ≤ 3)
    (hc' : ∑ l, c' l ≤ 3) (hne : ∑ l, c l * x l ≠ ∑ l, c' l * x l) :
    ∑ l, c l * x l + Θ ≤ ∑ l, c' l * x l ∨ ∑ l, c' l * x l + Θ ≤ ∑ l, c l * x l := by
  obtain ⟨f, hf⟩ := exists_optMono (ns := 0) 3 c hc
  obtain ⟨f', hf'⟩ := exists_optMono (ns := 0) 3 c' hc'
  have e := mpos_optMono (ns := 0) 0 x ⟨0, 0, 0, 0, 0, 0⟩ f
  have e' := mpos_optMono (ns := 0) 0 x ⟨0, 0, 0, 0, 0, 0⟩ f'
  rw [hf, mpos_zsum] at e
  rw [hf', mpos_zsum] at e'
  rw [e, e'] at hne ⊢
  exact hsep.2.2.2.2.2.2 f f' hne

/-- macro monomials with at most three offsets at distinct positions are `Θ` apart -/
theorem macro_sep {P Θ V : ℕ} {x : ℕ → ℕ} (hsep : Sep b P Θ V x) (E : HighExp ns) {μ μ' : Var b ns →₀ ℕ}
    (hz : zdeg μ ≤ 3) (hz' : zdeg μ' ≤ 3) (hne : mpos V x E (macroPart μ) ≠ mpos V x E (macroPart μ')) :
    mpos V x E (macroPart μ) + Θ ≤ mpos V x E (macroPart μ') ∨
      mpos V x E (macroPart μ') + Θ ≤ mpos V x E (macroPart μ) := by
  rw [mpos_macroPart, mpos_macroPart] at hne ⊢
  have o := offsets_le hsep (fun l => μ (.Z l)) hz
  have o' := offsets_le hsep (fun l => μ' (.Z l)) hz'
  rcases lt_trichotomy (μ .Y) (μ' .Y) with hlt | heq | hgt
  · left
    have := Nat.mul_le_mul_right V (show μ .Y + 1 ≤ μ' .Y from hlt)
    rw [add_mul, one_mul] at this
    omega
  · rw [heq] at hne ⊢
    have hne' : ∑ l, μ (.Z l) * x l ≠ ∑ l, μ' (.Z l) * x l := fun e => hne (by rw [e])
    rcases offsets_sep hsep _ _ hz hz' hne' with h | h
    · left; omega
    · right; omega
  · right
    have := Nat.mul_le_mul_right V (show μ' .Y + 1 ≤ μ .Y from hgt)
    rw [add_mul, one_mul] at this
    omega

end MacroPos

end SwAux

namespace SwAux

/-! ### Patterns near a moved site -/

section Patterns

variable {b m jmax ns : ℕ} {M : Macro b} {H : High ns}

/-- one upper copy of `s_ν` moved down to a lower copy -/
noncomputable def lowerOf (ν : Fin ns) (L : Var b ns →₀ ℕ) : Var b ns →₀ ℕ :=
  L - Finsupp.single (.hi ν) 1 + Finsupp.single (.lo ν) 1

theorem lowerOf_apply (ν : Fin ns) (L : Var b ns →₀ ℕ) (v : Var b ns) :
    lowerOf ν L v = L v - (if v = .hi ν then 1 else 0) + (if v = .lo ν then 1 else 0) := by
  unfold lowerOf
  rw [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply, Finsupp.single_apply]
  simp only [eq_comm]

theorem collapse_lowerOf {ν : Fin ns} {L : Var b ns →₀ ℕ} (h : 1 ≤ L (.hi ν)) :
    collapse (lowerOf ν L) = collapse L := by
  simp only [collapse, lowerOf_apply, Prod.mk.injEq]
  refine ⟨funext fun ν' => ?_, funext fun ν' => by simp, funext fun ν' => by simp,
    funext fun ν' => by simp, by simp⟩
  by_cases e : ν' = ν
  · subst e; simp; omega
  · simp [e]

theorem ldeg_of_collapse {L L' : Var b ns →₀ ℕ} (h : collapse L = collapse L') : ldeg L = ldeg L' := by
  simp only [collapse, Prod.mk.injEq, _root_.funext_iff] at h
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  unfold ldeg
  simp only [h1, h2, h3, h4, h5]

theorem isPattern_lowerOf {ν : Fin ns} {L : Var b ns →₀ ℕ} (hL : IsPattern L) (h : 1 ≤ L (.hi ν)) :
    IsPattern (lowerOf ν L) := by
  refine ⟨fun v hv => ?_, ?_⟩
  · rw [Finsupp.mem_support_iff, lowerOf_apply] at hv
    by_cases e : v = .lo ν
    · subst e; rfl
    · rw [if_neg e, add_zero] at hv
      have : L v ≠ 0 := by omega
      exact hL.1 v (Finsupp.mem_support_iff.mpr this)
  · rw [ldeg_of_collapse (collapse_lowerOf h)]; exact hL.2

theorem lowerOf_lt (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {ν : Fin ns}
    {L : Var b ns →₀ ℕ} (hL : IsPattern L) (h : 1 ≤ L (.hi ν)) :
    mpos V x (hexp m M jmax ns η) (lowerOf ν L) + wW m M jmax + 2 * hh b ≤ mpos V x (hexp m M jmax ns η) L := by
  refine pattern_lower hH η V x hL (isPattern_lowerOf hL h) (collapse_lowerOf h).symm (fun ν' => ?_) ?_
  · rw [lowerOf_apply]; simp
  · intro e
    have := DFunLike.congr_fun e (.lo ν)
    rw [lowerOf_apply] at this; simp at this

theorem code_far (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ)
    {L1 L2 L' : Var b ns →₀ ℕ} (h1p : IsPattern L1) (h2p : IsPattern L2) (hp : IsPattern L')
    (hc : code L1 = code L2)
    (h1 : mpos V x (hexp m M jmax ns η) L1 < mpos V x (hexp m M jmax ns η) L')
    (h2 : mpos V x (hexp m M jmax ns η) L' < mpos V x (hexp m M jmax ns η) L2) : code L' = code L2 := by
  have n1 := pattern_near_code hH η V x h1p
  have n2 := pattern_near_code hH η V x h2p
  have n' := pattern_near_code hH η V x hp
  rw [hc] at n1
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := Nat.mul_le_mul_left (2 * GG m M jmax ns) (show code L' + 1 ≤ code L2 from hlt)
    rw [mul_add, mul_one] at this
    omega
  · have := Nat.mul_le_mul_left (2 * GG m M jmax ns) (show code L2 + 1 ≤ code L' from hgt)
    rw [mul_add, mul_one] at this
    omega

/-- the patterns strictly between a pattern with an upper copy of `s_ν` and its lower neighbour have the same
collapsed multiset -/
theorem between_lower (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) {ν : Fin ns}
    {L L' : Var b ns →₀ ℕ} (hL : IsPattern L) (h : 1 ≤ L (.hi ν)) (hS : ∀ ν', L ≠ triS ν') (hp : IsPattern L')
    (h1 : mpos V x (hexp m M jmax ns η) (lowerOf ν L) < mpos V x (hexp m M jmax ns η) L')
    (h2 : mpos V x (hexp m M jmax ns η) L' < mpos V x (hexp m M jmax ns η) L) : collapse L' = collapse L := by
  have hc := code_far hH η V x (isPattern_lowerOf hL h) hL hp (code_eq_of_collapse (collapse_lowerOf h)) h1 h2
  rcases code_decode hp hL hc with e | ⟨ν', ⟨e1, e2⟩ | ⟨e1, e2⟩⟩
  · exact e
  · have := collapse_eq_triU hL e2
    rw [this] at h; simp [triU, Finsupp.single_apply] at h
  · have hU := collapse_eq_triU hp e1
    have := sep_designed (m := m) (M := M) (jmax := jmax) (by have := hH.hb; omega) η V x hL hp e2 hU (hS ν')
      hc.symm
    omega

/-- the pattern `lo_ν hi_ν²` -/
noncomputable def L1of (ν : Fin ns) : Var b ns →₀ ℕ := Finsupp.single (.lo ν) 1 + Finsupp.single (.hi ν) 2

theorem collapse_L1of (ν : Fin ns) : collapse (L1of (b := b) ν) = collapse (triS (q := b) ν) := by
  rw [collapse_triS]
  simp only [collapse, L1of, Finsupp.add_apply, Finsupp.single_apply, Prod.mk.injEq]
  refine ⟨funext fun ν' => ?_, funext fun ν' => by simp, funext fun ν' => by simp,
    funext fun ν' => by simp, by simp⟩
  by_cases e : ν' = ν
  · subst e; simp
  · simp [e, Ne.symm e]

theorem isPattern_L1of (ν : Fin ns) : IsPattern (L1of (b := b) ν) := by
  refine ⟨fun v hv => ?_, ?_⟩
  · simp only [L1of, Finsupp.mem_support_iff, Finsupp.add_apply, Finsupp.single_apply] at hv
    cases v <;> simp_all [isLabel]
  · rw [ldeg_of_collapse (collapse_L1of ν)]; exact (isPattern_triS ν).2

theorem L1of_ne_triS (ν : Fin ns) : L1of (b := b) ν ≠ triS ν := by
  intro e; have := DFunLike.congr_fun e (.lo ν); simp [L1of, triS, Finsupp.single_apply] at this

theorem code_L1of (ν : Fin ns) : code (L1of (b := b) ν) = code (triU (q := b) ν) := by
  rw [code_eq_of_collapse (collapse_L1of ν)]
  unfold code
  simp only [triS, triU, Finsupp.add_apply, Finsupp.single_apply]
  simp [Finset.sum_add_distrib] <;> ring

/-- nothing lies strictly between `lo_ν hi_ν²` and `U_ν V_ν W_ν` -/
theorem between_triU (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) (ν : Fin ns)
    {L' : Var b ns →₀ ℕ} (hp : IsPattern L')
    (h1 : mpos V x (hexp m M jmax ns η) (L1of (b := b) ν) < mpos V x (hexp m M jmax ns η) L')
    (h2 : mpos V x (hexp m M jmax ns η) L' < mpos V x (hexp m M jmax ns η) (triU (q := b) ν)) : False := by
  have hc := code_far hH η V x (isPattern_L1of ν) (isPattern_triU ν) hp (code_L1of ν) h1 h2
  rcases code_decode hp (isPattern_triU ν) hc with e | ⟨ν', ⟨e1, e2⟩ | ⟨e1, e2⟩⟩
  · rw [collapse_eq_triU hp e] at h2; exact lt_irrefl _ h2
  · have hν : ν' = ν := by
      rw [collapse_triU, collapse_triU] at e2
      have := congrFun (congrArg (fun c => c.2.1) e2) ν
      simp only at this
      by_contra hne
      have hne' : ν ≠ ν' := fun e => hne e.symm
      simp [hne'] at this
    subst hν
    by_cases hS : L' = triS ν'
    · have := designed_gap hH η V x ν'
      rw [hS] at h2; omega
    · have hlo : 1 ≤ L' (.lo ν') := by
        by_contra h0
        apply hS
        have c := e1
        rw [collapse_triS] at c
        simp only [collapse, Prod.mk.injEq, _root_.funext_iff] at c
        obtain ⟨c1, c2, c3, c4, c5⟩ := c
        apply pattern_ext hp (isPattern_triS ν')
        · intro ν; by_cases e : ν = ν'
          · subst e; simp [triS, Finsupp.single_apply]; omega
          · have := c1 ν; simp [e] at this; simp [triS, Finsupp.single_apply]; omega
        · intro ν; by_cases e : ν = ν'
          · subst e; have := c1 ν; simp at this; simp [triS, Finsupp.single_apply]; omega
          · have := c1 ν; simp [e] at this; simp [triS, Finsupp.single_apply, e]; omega
        · intro ν; rw [c2 ν]; simp [triS, Finsupp.single_apply]
        · intro ν; rw [c3 ν]; simp [triS, Finsupp.single_apply]
        · intro ν; rw [c4 ν]; simp [triS, Finsupp.single_apply]
        · rw [c5]; simp [triS, Finsupp.single_apply]
      have hne : L1of ν' ≠ L' := by rintro rfl; exact lt_irrefl _ h1
      have := pattern_lower hH η V x (isPattern_L1of ν') hp ((collapse_L1of ν').trans e1.symm) (fun ν => ?_) hne
      · omega
      · by_cases e : ν = ν'
        · subst e; simp [L1of, Finsupp.single_apply]; omega
        · simp [L1of, Finsupp.single_apply, e]
  · rw [collapse_triU, collapse_triS] at e2
    have := congrFun (congrArg (fun c => c.1) e2) ν'
    simp at this

end Patterns

end SwAux

namespace SwAux

/-! ### Sites of the root: positions and numerators -/

section Root3

variable {b m jmax ns : ℕ} {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}

theorem parts_add {μ L : Var b ns →₀ ℕ} (hμ : ldeg μ = 0) (hL : ∀ v, isLabel v = false → L v = 0) :
    macroPart (μ + L) = μ ∧ labelPart (μ + L) = L := by
  constructor <;> ext v
  · rw [macroPart_apply, Finsupp.add_apply]
    cases hv : isLabel v
    · simp [hL v hv]
    · simp [ldeg_eq_zero hμ v hv]
  · rw [labelPart_apply, Finsupp.add_apply]
    cases hv : isLabel v
    · simp [hL v hv]
    · simp [ldeg_eq_zero hμ v hv]

theorem labelOnly_labelPart (s : Var b ns →₀ ℕ) : ∀ v, isLabel v = false → labelPart s v = 0 := by
  intro v hv; rw [labelPart_apply, hv]; rfl

theorem labelOnly_of_pattern {L : Var b ns →₀ ℕ} (hL : IsPattern L) : ∀ v, isLabel v = false → L v = 0 := by
  intro v hv; by_contra hn; have := hL.1 v (Finsupp.mem_support_iff.mpr hn); rw [hv] at this; exact absurd this (by simp)

theorem hi_le_ldeg (s : Var b ns →₀ ℕ) (ν : Fin ns) : s (.hi ν) ≤ ldeg s := by
  have := le_nonT s ν; rw [ldeg_eq_nonT]; omega

theorem lab_le (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j ≤ 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) : mpos V x (hexp m M jmax ns η) (labelPart s) ≤ 3 * TT m M jmax ns := by
  have hd := (site_degs hs).1
  have hp := isPattern_labelPart (show ldeg s ≤ 3 by omega)
  have := (pattern_le_top h.hH η V x hp).1
  rw [ldeg_labelPart] at this
  exact this.trans (Nat.mul_le_mul_right _ (by omega))

/-- a site strictly between two sites with one macro part has that macro part -/
theorem same_macro_between (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {k1 k2 l : Var b ns →₀ ℕ} (hk1 : k1 ∈ siteSet b m M H j) (hk2 : k2 ∈ siteSet b m M H j)
    (hl : l ∈ siteSet b m M H j) (hμ : macroPart k2 = macroPart k1)
    (h1 : mpos V x (hexp m M jmax ns η) k1 < mpos V x (hexp m M jmax ns η) l)
    (h2 : mpos V x (hexp m M jmax ns η) l < mpos V x (hexp m M jmax ns η) k2) :
    macroPart l = macroPart k1 := by
  have hj3 : j ≤ 3 := by omega
  have hT := lab_le h η hj3 hl
  have hT2 := lab_le h η hj3 hk2
  rw [mpos_split V x _ k1, mpos_split V x _ l] at h1
  rw [mpos_split V x _ l, mpos_split V x _ k2, hμ] at h2
  by_cases heq : mpos V x (hexp m M jmax ns η) (macroPart l) = mpos V x (hexp m M jmax ns η) (macroPart k1)
  · have hm1 : macroPart k1 ∈ siteSet b m M H j := macroSet_mem_siteSet (macroPart_mem hk1)
    have hml : macroPart l ∈ siteSet b m M H j := macroSet_mem_siteSet (macroPart_mem hl)
    have hinj := (siteList_ok (η := η) h hj).1.inj
    have := @hinj ⟨macroPart l, hml⟩ ⟨macroPart k1, hm1⟩ heq
    exact congrArg Subtype.val this
  · have hz1 : zdeg k1 ≤ 3 := (site_degs hk1).2.1.trans hj3
    have hzl : zdeg l ≤ 3 := (site_degs hl).2.1.trans hj3
    have hΘ : Theta m M jmax ns = 3 * TT m M jmax ns + 2 * wW m M jmax := rfl
    rcases macro_sep h.hsep (hexp m M jmax ns η) hzl hz1 heq with hh | hh <;> omega

theorem mergeNum_zero {η : Fin ns → Bool} {j : ℕ} {s : Var b ns →₀ ℕ}
    (hs : ∀ ν, s ≠ topM b m 3 + triU ν) : mergeNum b m η j s = 0 := by
  unfold mergeNum; rw [if_neg]; rintro ⟨-, ν, hν⟩; exact hs ν hν

theorem num_int (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j ≤ 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) (hl : 1 ≤ ldeg s) (hnm : ∀ ν, s ≠ topM b m 3 + triU ν) :
    ∃ z : ℤ, (siteList m M jmax H η V x j).num ⟨s, hs⟩ = (dd b : ℤ) ^ j * z ∧
      (z : ℚ) = (npoly b m M H ^ j).coeff s := by
  obtain ⟨z, hz⟩ := (coeff_npoly_pow_int (m := m) (by have := h.hH.hb; omega) hj M H h.hH.hAtopd s).2 hl
  refine ⟨z, ?_, hz.symm⟩
  show ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s⌋ + mergeNum b m η j s = _
  rw [mergeNum_zero hnm, add_zero, hz]
  rw [show (dd b : ℚ) ^ j * (z : ℚ) = (((dd b : ℤ) ^ j * z : ℤ) : ℚ) by push_cast; ring, Int.floor_intCast]

/-- the macro factor of a coefficient -/
noncomputable def gc (m : ℕ) (M : Macro b) (j l : ℕ) (μ : Var b ns →₀ ℕ) : ℚ :=
  (n0poly b m M ^ (j - l) * (X Var.Y : MvPolynomial (Var b ns) ℚ) ^ (l * (m + 1))).coeff μ

theorem coeff_eq_gc (h : RootOk m M jmax H V x) {j : ℕ} {s : Var b ns →₀ ℕ} (hl : ldeg s ≤ j) :
    ∃ a : ℚ, 0 < a ∧ (npoly b m M H ^ j).coeff s = a * gc m M j (ldeg s) (macroPart s) := by
  have hb : 7 ≤ b := by have := h.hH.hb; omega
  have hpos := coeff_Hplus_pow_pos hb H (fun ν => (h.hH.hctype ν).1) h.hH.hAtop1 (ldeg s) (labelPart s)
    (labelOnly_labelPart s) (ldeg_labelPart s)
  refine ⟨(j.choose (ldeg s) : ℚ) * (Hplus b H ^ ldeg s).coeff (labelPart s), ?_, ?_⟩
  · have : (0 : ℚ) < j.choose (ldeg s) := by exact_mod_cast Nat.choose_pos hl
    positivity
  · rw [coeff_npoly_pow_split M H j s hl, gc]; ring

theorem num_sign (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j ≤ 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) (hl : 1 ≤ ldeg s) (hnm : ∀ ν, s ≠ topM b m 3 + triU ν) :
    ((siteList m M jmax H η V x j).num ⟨s, hs⟩ < 0 ↔ gc m M j (ldeg s) (macroPart s) < 0) ∧
      ((siteList m M jmax H η V x j).num ⟨s, hs⟩ = 0 ↔ gc m M j (ldeg s) (macroPart s) = 0) := by
  obtain ⟨z, hz, hzq⟩ := num_int h η hj hs hl hnm
  obtain ⟨a, ha, hc⟩ := coeff_eq_gc h (j := j) (s := s) ((site_degs hs).1)
  have hd : (0 : ℤ) < (dd b : ℤ) ^ j := by
    have := dd_pos (show 3 ≤ b by have := h.hH.hb; omega); positivity
  rw [hc] at hzq
  rw [hz]
  constructor
  · constructor
    · intro hn
      have : z < 0 := by by_contra hz0; push_neg at hz0; nlinarith
      have : (z : ℚ) < 0 := by exact_mod_cast this
      rw [hzq] at this; by_contra hg; push_neg at hg; nlinarith
    · intro hg
      have : (z : ℚ) < 0 := by rw [hzq]; nlinarith
      have : z < 0 := by exact_mod_cast this
      nlinarith
  · constructor
    · intro hn
      have : z = 0 := (mul_eq_zero.mp hn).resolve_left hd.ne'
      rw [this, Int.cast_zero] at hzq
      exact (mul_eq_zero.mp hzq.symm).resolve_left ha.ne'
    · intro hg
      rw [hg, mul_zero] at hzq
      have : z = 0 := by exact_mod_cast hzq
      rw [this, mul_zero]

theorem mem_support_of_site {j : ℕ} {s : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) (hl : 1 ≤ ldeg s) :
    s ∈ (npoly b m M H ^ j).support := by
  rcases (site_cases hs).1 with h | h
  · exact h
  · have := (ldeg_of_macroSet h).1; omega

theorem mem_drop_iff {j : ℕ} {s : Var b ns →₀ ℕ} (hs : s ∈ dropSet b m ns j) :
    ∃ ν, s = topM b m 3 + triS ν := by
  unfold dropSet at hs
  split_ifs at hs
  · obtain ⟨ν, -, rfl⟩ := Finset.mem_image.mp hs; exact ⟨ν, rfl⟩
  · simp at hs

/-- a monomial with a lower copy of `s_ν₀` is neither dropped nor merged -/
theorem lo_not_special {s : Var b ns →₀ ℕ} {ν₀ : Fin ns} (h : 1 ≤ s (.lo ν₀)) :
    (∀ ν, s ≠ topM b m 3 + triS ν) ∧ (∀ ν, s ≠ topM b m 3 + triU ν) := by
  constructor <;> intro ν e <;> rw [e] at h <;> simp [topM, triS, triU, Finsupp.single_apply] at h

theorem mem_siteSet_of {j : ℕ} {s : Var b ns →₀ ℕ} (hs : (npoly b m M H ^ j).coeff s ≠ 0)
    (hd : ∀ ν, s ≠ topM b m 3 + triS ν) : s ∈ siteSet b m M H j := by
  unfold siteSet
  rw [Finset.mem_sdiff, Finset.mem_union]
  refine ⟨Or.inl (mem_support_iff.mpr hs), fun h => ?_⟩
  obtain ⟨ν, e⟩ := mem_drop_iff h
  exact hd ν e

/-- **the local criterion of F5-D2** (`moved_site_ok` of `Switch`) -/
theorem moved_ok (h : RootOk m M jmax H V x) {η : Fin ns → Bool} {j : ℕ} (hj : j = 2 ∨ j = 3)
    (k : {s // s ∈ siteSet b m M H j}) (ν₀ : Fin ns) (hk : 1 ≤ k.1 (.hi ν₀))
    (hnd : ∀ ν, k.1 ≠ topM b m 3 + triS ν) :
    (dd b : ℤ) ^ j ∣ (siteList m M jmax H η V x j).num k ∧
      (siteList m M jmax H η V x j).negLt b k = (siteList m M jmax H η V x j).negLe b k := by
  obtain ⟨s, hs⟩ := k
  simp only at hk hnd
  have hj3 : j ≤ 3 := by omega
  have hok := (siteList_ok (η := η) h hj).1
  have hl : 1 ≤ ldeg s := le_trans hk (hi_le_ldeg s ν₀)
  have hnm : ∀ ν, s ≠ topM b m 3 + triU ν := fun ν e => by
    rw [e] at hk; simp [topM, triU, Finsupp.single_apply] at hk
  obtain ⟨z, hz, -⟩ := num_int h η hj3 hs hl hnm
  refine ⟨⟨z, hz⟩, ?_⟩
  have hsign := num_sign h η hj3 hs hl hnm
  by_cases hg : gc m M j (ldeg s) (macroPart s) = 0
  · exact negLt_eq_negLe_of_zero hok (hsign.2.mpr hg)
  have hne : (siteList m M jmax H η V x j).num ⟨s, hs⟩ ≠ 0 := fun e => hg (hsign.2.mp e)
  rw [negLe_of_ne hok hne]
  -- the pattern and its lower neighbour
  have hdeg := site_degs hs
  have hLp : IsPattern (labelPart s) := isPattern_labelPart (by omega)
  have hLhi : 1 ≤ labelPart s (.hi ν₀) := by rw [labelPart_apply]; simpa [isLabel] using hk
  have hsupp := mem_support_of_site hs hl
  have hLS : ∀ ν, labelPart s ≠ triS ν := by
    intro ν e
    have h3 : ldeg s = 3 := by rw [← ldeg_labelPart, e]; simp only [triS, ldeg_single, isLabel]; rfl
    obtain ⟨-, hY, hY'⟩ := support_npoly_pow M H hsupp
    have hjj : j = 3 := by omega
    subst hjj
    have hYe : s .Y = 3 * (m + 1) := by rw [h3] at hY'; omega
    have hz0 := zdeg_top_col M H hsupp hYe
    apply hnd ν
    rw [← macro_add_label s, e, macroPart_eq, hYe]
    have : zsum (ns := ns) (fun l => s (.Z l)) = 0 := by
      ext v; rw [zsum_apply]
      cases v with
      | Z l =>
        have := Finset.single_le_sum (f := fun l => s (.Z l)) (fun _ _ => Nat.zero_le _) (Finset.mem_univ l)
        unfold zdeg at hz0; simp only [Finsupp.coe_zero, Pi.zero_apply] at this ⊢; omega
      | _ => rfl
    rw [this, add_zero]; rfl
  have hμ0 : ldeg (macroPart s) = 0 := ldeg_macroPart s
  have hLo := labelOnly_of_pattern (isPattern_lowerOf hLp hLhi)
  obtain ⟨hpm, hpl⟩ := parts_add hμ0 hLo
  set s' := (macroPart s) + lowerOf ν₀ (labelPart s) with hs'def
  have hdeg' : ldeg s' = ldeg s := by
    rw [← ldeg_labelPart s', hpl, ldeg_of_collapse (collapse_lowerOf hLhi), ldeg_labelPart]
  have hlo' : 1 ≤ s' (.lo ν₀) := by rw [hs'def, Finsupp.add_apply, lowerOf_apply]; simp <;> omega
  obtain ⟨hd', hm'⟩ := lo_not_special (m := m) hlo'
  have hc' : (npoly b m M H ^ j).coeff s' ≠ 0 := by
    obtain ⟨a, ha, hc⟩ := coeff_eq_gc h (j := j) (s := s') (by omega)
    rw [hc, hdeg', hpm]; exact mul_ne_zero ha.ne' hg
  have hs' : s' ∈ siteSet b m M H j := mem_siteSet_of hc' hd'
  have hpos : mpos V x (hexp m M jmax ns η) s' < mpos V x (hexp m M jmax ns η) s := by
    rw [mpos_split V x _ s', mpos_split V x _ s, hpm, hpl]
    have := lowerOf_lt h.hH η V x hLp hLhi
    have := (hh_props (show 7 ≤ b by have := h.hH.hb; omega)).2.1
    omega
  refine negLt_of_block hok (k := ⟨s, hs⟩) (k₁ := ⟨s', hs'⟩) hpos _ (fun ⟨l, hl'⟩ hle hlt => ?_)
  change mpos V x (hexp m M jmax ns η) s' ≤ mpos V x (hexp m M jmax ns η) l at hle
  change mpos V x (hexp m M jmax ns η) l < mpos V x (hexp m M jmax ns η) s at hlt
  have hgrp : macroPart l = (macroPart s) ∧ collapse (labelPart l) = collapse (labelPart s) := by
    rcases eq_or_lt_of_le hle with heq | hlt'
    · have := @hok.inj ⟨s', hs'⟩ ⟨l, hl'⟩ heq
      have e : s' = l := congrArg Subtype.val this
      rw [← e, hpm, hpl]; exact ⟨rfl, collapse_lowerOf hLhi⟩
    · have hm := same_macro_between h η hj hs' hs hl' (by rw [hpm]) hlt' hlt
      rw [hpm] at hm
      refine ⟨hm, ?_⟩
      have hpl' := isPattern_labelPart (show ldeg l ≤ 3 from (site_degs hl').1.trans hj3)
      refine between_lower h.hH η V x hLp hLhi hLS hpl' ?_ ?_
      · rw [mpos_split V x _ s', mpos_split V x _ l, hpm, hpl, hm] at hlt'; omega
      · rw [mpos_split V x _ s, mpos_split V x _ l, hm] at hlt; omega
  obtain ⟨hgm, hgc⟩ := hgrp
  have hldeg : ldeg l = ldeg s := by
    rw [← ldeg_labelPart l, ldeg_of_collapse hgc, ldeg_labelPart]
  have hnml : ∀ ν, l ≠ topM b m 3 + triU ν := by
    intro ν e
    have := labelPart_topM_triU (b := b) (m := m) ν
    rw [← e] at this
    rw [this, collapse_triU] at hgc
    have h0 := congrFun (congrArg (fun c => c.1) hgc) ν₀
    simp only [collapse] at h0
    rw [labelPart_apply, labelPart_apply] at h0
    simp [isLabel] at h0; omega
  have hsl := num_sign h η hj3 hl' (by omega) hnml
  rw [hldeg, hgm] at hsl
  exact ⟨fun e => hg (hsl.2.mp e), hsl.1.trans hsign.1.symm⟩

end Root3

end SwAux

namespace SwAux

/-! ### Flipping one switch -/

section Flip

variable {b m jmax ns : ℕ} {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}

theorem vpos_switch {η η' : Fin ns → Bool} {ν₀ : Fin ns} (h0 : η ν₀ = true) (h1 : η' ν₀ = false)
    (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) (v : Var b ns) :
    vpos V x (hexp m M jmax ns η) v = vpos V x (hexp m M jmax ns η') v + (if v = .hi ν₀ then PP b else 0) := by
  cases v with
  | hi ν =>
    simp only [vpos, hexp, Var.hi.injEq]
    by_cases e : ν = ν₀
    · subst e; simp [h0, h1]
    · simp [e, hother ν e]
  | _ => simp [vpos, hexp]

theorem mpos_switch {η η' : Fin ns → Bool} {ν₀ : Fin ns} (h0 : η ν₀ = true) (h1 : η' ν₀ = false)
    (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) (s : Var b ns →₀ ℕ) :
    mpos V x (hexp m M jmax ns η) s = mpos V x (hexp m M jmax ns η') s + PP b * s (.hi ν₀) := by
  unfold mpos
  simp only [Finsupp.sum, vpos_switch (V := V) (x := x) (m := m) (M := M) (jmax := jmax) h0 h1 hother,
    mul_add, Finset.sum_add_distrib]
  congr 1
  rw [Finset.sum_eq_single (Var.hi ν₀)]
  · simp; ring
  · intro v _ hv; simp [hv]
  · intro hn; rw [Finsupp.mem_support_iff, not_not] at hn; simp [hn]

theorem x_le_last {P Θ : ℕ} (hsep : Sep b P Θ V x) (l : Fin b) : x l ≤ x (b - 1) := by
  obtain ⟨-, -, -, hmono, -⟩ := hsep
  have hl := l.isLt
  rcases eq_or_lt_of_le (Nat.le_sub_one_of_lt hl) with e | e
  · rw [e]
  · exact (hmono (Set.mem_Iio.mpr hl) (Set.mem_Iio.mpr (by omega)) e).le

theorem mpos_macroSet_le (h : RootOk m M jmax H V x) (E : HighExp ns) {j : ℕ} (hj : j ≤ 3)
    {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j) : mpos V x E μ ≤ j * (m + 1) * V := by
  obtain ⟨a, f, ha, rfl, htop⟩ := mem_macroSet_iff hμ
  rw [mpos_add, mpos_single]
  rcases eq_or_lt_of_le ha with e | e
  · rw [htop e, e]; simp [mpos, vpos]
  · rw [mpos_optMono]
    obtain ⟨-, -, -, -, -, hV, -⟩ := h.hsep
    have : ∑ i, (f i).elim 0 (fun l => x l) ≤ 3 * x (b - 1) :=
      calc ∑ i, (f i).elim 0 (fun l => x l) ≤ ∑ _i : Fin j, x (b - 1) := Finset.sum_le_sum (fun i _ => by
            rcases f i with _ | l
            · exact Nat.zero_le _
            · exact x_le_last h.hsep l)
        _ = j * x (b - 1) := by simp
        _ ≤ 3 * x (b - 1) := Nat.mul_le_mul_right _ hj
    have := Nat.mul_le_mul_right V (show a + 1 ≤ j * (m + 1) from e)
    simp only [vpos]
    rw [add_mul, one_mul] at this
    omega

theorem wW_ge (hb : 7 ≤ b) : 4 * PP b ≤ wW m M jmax := by
  have hP : 1 ≤ PP b := by unfold PP; have := dd_pos (show 3 ≤ b by omega); exact Nat.one_le_pow _ _ this
  have hlog : 3 ≤ Nat.log b (2 * dd b ^ 3 * Acal m M jmax) := by
    apply Nat.le_log_of_pow_le (by omega)
    have h1 : b ^ 3 ≤ b ^ (hh b + 3 * PP b) := Nat.pow_le_pow_right (by omega) (by omega)
    have hAm : 1 ≤ Amax b jmax := le_trans (Nat.one_le_pow _ _ (by omega)) (Nat.le_add_right _ _)
    have h2 : b ^ (hh b + 3 * PP b) ≤ Acal m M jmax := by
      unfold Acal
      have : 1 ≤ 8 * (1 + A0 m M) ^ 3 * Amax b jmax ^ 3 := by
        have := Nat.one_le_pow 3 _ hAm
        have := Nat.one_le_pow 3 (1 + A0 m M) (by omega)
        nlinarith
      exact Nat.le_mul_of_pos_left _ this
    have h3 : 1 ≤ 2 * dd b ^ 3 := by have := dd_pos (show 3 ≤ b by omega); have := Nat.one_le_pow 3 _ this; omega
    calc b ^ 3 ≤ Acal m M jmax := h1.trans h2
      _ ≤ 2 * dd b ^ 3 * Acal m M jmax := Nat.le_mul_of_pos_left _ h3
  unfold wW
  have := Nat.mul_le_mul_left (PP b) (show 4 ≤ Nat.log b (2 * dd b ^ 3 * Acal m M jmax) + 1 by omega)
  linarith

theorem not_triS_site {j : ℕ} (hj : j = 2 ∨ j = 3) {s : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) (ν : Fin ns) :
    s ≠ topM b m 3 + triS ν := by
  intro e
  rcases hj with rfl | rfl
  · have := (site_degs hs).1
    rw [e] at this; simp [topM, triS, ldeg_add, ldeg_single, isLabel] at this
  · apply (site_cases hs).2
    rw [e]; unfold dropSet; rw [if_pos rfl]
    exact Finset.mem_image.mpr ⟨ν, Finset.mem_univ _, rfl⟩

theorem hord_switch (h : RootOk m M jmax H V x) {η η' : Fin ns → Bool} {ν₀ : Fin ns} (h0 : η ν₀ = true)
    (h1 : η' ν₀ = false) (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) {j : ℕ} (hj : j = 2 ∨ j = 3)
    (k l : {s // s ∈ siteSet b m M H j}) :
    (siteList m M jmax H η V x j).pos k < (siteList m M jmax H η V x j).pos l ↔
      (siteList m M jmax H η' V x j).pos k < (siteList m M jmax H η' V x j).pos l := by
  have hb : 7 ≤ b := by have := h.hH.hb; omega
  have hw := wW_ge (m := m) (M := M) (jmax := jmax) hb
  have hP : 1 ≤ PP b := by unfold PP; have := dd_pos (show 3 ≤ b by omega); exact Nat.one_le_pow _ _ this
  have hS := (siteList_ok (η := η) h hj).1
  have hS' := (siteList_ok (η := η') h hj).1
  have ek := mpos_switch (V := V) (x := x) (m := m) (M := M) (jmax := jmax) h0 h1 hother k.1
  have el := mpos_switch (V := V) (x := x) (m := m) (M := M) (jmax := jmax) h0 h1 hother l.1
  have ak : PP b * k.1 (.hi ν₀) ≤ PP b * 3 :=
    Nat.mul_le_mul_left _ ((hi_le_ldeg k.1 ν₀).trans ((site_degs k.2).1.trans (by omega)))
  have al : PP b * l.1 (.hi ν₀) ≤ PP b * 3 :=
    Nat.mul_le_mul_left _ ((hi_le_ldeg l.1 ν₀).trans ((site_degs l.2).1.trans (by omega)))
  have sep := hS.sep k l
  have sep' := hS'.sep k l
  change mpos V x (hexp m M jmax ns η) k.1 < mpos V x (hexp m M jmax ns η) l.1 →
    mpos V x (hexp m M jmax ns η) k.1 + wW m M jmax ≤ mpos V x (hexp m M jmax ns η) l.1 at sep
  change mpos V x (hexp m M jmax ns η') k.1 < mpos V x (hexp m M jmax ns η') l.1 →
    mpos V x (hexp m M jmax ns η') k.1 + wW m M jmax ≤ mpos V x (hexp m M jmax ns η') l.1 at sep'
  show mpos V x (hexp m M jmax ns η) k.1 < mpos V x (hexp m M jmax ns η) l.1 ↔
    mpos V x (hexp m M jmax ns η') k.1 < mpos V x (hexp m M jmax ns η') l.1
  constructor
  · intro hlt; have := sep hlt; omega
  · intro hlt; have := sep' hlt; omega

theorem triU_inj {ν ν' : Fin ns} (e : topM b m 3 + triU (q := b) ν = topM b m 3 + triU ν') : ν = ν' := by
  have := DFunLike.congr_fun e (.U ν)
  simp [topM, triU, Finsupp.single_apply] at this
  by_contra hne; exact absurd this (by simp [Ne.symm hne])

theorem mergeNum_switch {η η' : Fin ns → Bool} {ν₀ : Fin ns} (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) {j : ℕ}
    {s : Var b ns →₀ ℕ} (hs : s ≠ topM b m 3 + triU ν₀) : mergeNum b m η' j s = mergeNum b m η j s := by
  have e : (∃ ν, s = topM b m 3 + triU ν ∧ η' ν = true) ↔ (∃ ν, s = topM b m 3 + triU ν ∧ η ν = true) := by
    constructor
    · rintro ⟨ν, hν, hη⟩
      have : ν ≠ ν₀ := by rintro rfl; exact hs hν
      exact ⟨ν, hν, by rw [← hother ν this]; exact hη⟩
    · rintro ⟨ν, hν, hη⟩
      have : ν ≠ ν₀ := by rintro rfl; exact hs hν
      exact ⟨ν, hν, by rw [hother ν this]; exact hη⟩
  unfold mergeNum
  simp only [e]

theorem mergeNum_k0 {η : Fin ns → Bool} (ν₀ : Fin ns) :
    mergeNum b m η 3 (topM b m 3 + triU ν₀)
      = (dd b : ℤ) ^ 3 * XX b * (b : ℤ) ^ (hh b + 3 * (if η ν₀ = true then PP b else 0)) := by
  unfold mergeNum
  rw [if_pos ⟨rfl, ν₀, rfl⟩]
  congr 3
  by_cases hη : η ν₀ = true
  · rw [if_pos ⟨ν₀, rfl, hη⟩, if_pos hη]
  · rw [if_neg, if_neg hη]
    rintro ⟨ν, hν, hη'⟩
    rw [triU_inj hν] at hη; exact hη hη'

theorem k0_mem (h : RootOk m M jmax H V x) (ν₀ : Fin ns) : topM b m 3 + triU ν₀ ∈ siteSet b m M H 3 := by
  apply mem_siteSet_of
  · exact mem_support_iff.mp (mem_support_cube_triU (by have := h.hH.hb; omega) M H ν₀ (h.hH.hctype ν₀).1)
  · intro ν e
    have := DFunLike.congr_fun e (.U ν₀)
    simp [topM, triU, triS, Finsupp.single_apply] at this

/-- the numerator of the merged site -/
theorem num_k0 (h : RootOk m M jmax H V x) (η : Fin ns → Bool) (ν₀ : Fin ns) :
    (siteList m M jmax H η V x 3).num ⟨_, k0_mem h ν₀⟩
      = ((dd b ^ 3 : ℕ) : ℤ) * (6 * XX b * aC b (H.ctype ν₀) + XX b * b ^ (hh b + 3 * (if η ν₀ = true then PP b else 0)) : ℕ) := by
  show ⌊(dd b : ℚ) ^ 3 * (npoly b m M H ^ 3).coeff (topM b m 3 + triU ν₀)⌋ + mergeNum b m η 3 _ = _
  rw [coeff_npoly_cube_triU, mergeNum_k0]
  rw [show (dd b : ℚ) ^ 3 * (6 * (XX b : ℚ) * aC b (H.ctype ν₀))
      = (((dd b : ℤ) ^ 3 * (6 * XX b * aC b (H.ctype ν₀) : ℕ) : ℤ) : ℚ) by push_cast; ring, Int.floor_intCast]
  push_cast; ring

theorem num_dvd (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j ≤ 3) {s : Var b ns →₀ ℕ}
    (hs : s ∈ siteSet b m M H j) (hl : 1 ≤ ldeg s) :
    (dd b : ℤ) ^ j ∣ (siteList m M jmax H η V x j).num ⟨s, hs⟩ := by
  obtain ⟨z, hz⟩ := (coeff_npoly_pow_int (m := m) (by have := h.hH.hb; omega) hj M H h.hH.hAtopd s).2 hl
  show (dd b : ℤ) ^ j ∣ ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s⌋ + mergeNum b m η j s
  rw [hz, show (dd b : ℚ) ^ j * (z : ℚ) = (((dd b : ℤ) ^ j * z : ℤ) : ℚ) by push_cast; ring, Int.floor_intCast]
  refine dvd_add (dvd_mul_right _ _) ?_
  unfold mergeNum
  split_ifs with hc
  · rw [hc.1]; exact Dvd.dvd.mul_right (Dvd.dvd.mul_right (dvd_refl ((dd b : ℤ) ^ 3)) _) _
  · rw [hc.1]; exact Dvd.dvd.mul_right (Dvd.dvd.mul_right (dvd_refl ((dd b : ℤ) ^ 3)) _) _
  · exact dvd_zero ((dd b : ℤ) ^ j)

end Flip

end SwAux

namespace SwAux

section Flip2

variable {b m jmax ns : ℕ} {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}

/-- the intermediate site list: positions of the aligned setting, numerators of the separated one -/
noncomputable def Smid (m : ℕ) (M : Macro b) (jmax : ℕ) (H : High ns) (η η' : Fin ns → Bool) (V : ℕ)
    (x : ℕ → ℕ) : Sites {s // s ∈ siteSet b m M H 3} :=
  ⟨(siteList m M jmax H η' V x 3).pos, (siteList m M jmax H η V x 3).num⟩

theorem mpos_k0 (hb : 3 ≤ b) (η : Fin ns → Bool) (ν₀ : Fin ns) :
    3 * (m + 1) * V < mpos V x (hexp m M jmax ns η) (topM b m 3 + triU ν₀) := by
  have hG := GG_gt (m := m) (jmax := jmax) (ns := ns) M hb
  have hE : 1 ≤ Ec (ν₀ : ℕ) 1 := Nat.one_le_pow _ _ (by norm_num)
  have h3 := Nat.mul_le_mul (show 1 ≤ GG m M jmax ns by omega) (show 1 ≤ 3 * Ec (ν₀ : ℕ) 1 by omega)
  rw [mpos_add, topM, mpos_single, triU, mpos_add, mpos_add, mpos_single, mpos_single, mpos_single]
  simp only [vpos, hexp, one_mul]
  omega

theorem up_k0 (h : RootOk m M jmax H V x) (η η' : Fin ns → Bool) (ν₀ : Fin ns) :
    (Smid m M jmax H η η' V x).up (dd b ^ 3) ⟨_, k0_mem h ν₀⟩ = 0 := by
  have hb : 7 ≤ b := by have := h.hH.hb; omega
  unfold Sites.up
  rw [Int.emod_eq_zero_of_dvd]
  · rfl
  apply Finset.dvd_sum
  rintro ⟨l, hl⟩ hla
  simp only [Sites.above, Finset.mem_filter, Finset.mem_univ, true_and] at hla
  change mpos V x (hexp m M jmax ns η') (topM b m 3 + triU ν₀) < mpos V x (hexp m M jmax ns η') l at hla
  have h1 : 1 ≤ ldeg l := by
    by_contra h0
    have h0 : ldeg l = 0 := by omega
    have hmem := macroPart_mem hl
    rw [macroPart_of_ldeg_zero h0] at hmem
    have := mpos_macroSet_le h (hexp m M jmax ns η') le_rfl hmem
    have := mpos_k0 (m := m) (M := M) (jmax := jmax) (V := V) (x := x) (by omega) η' ν₀
    omega
  push_cast
  exact num_dvd h η le_rfl hl h1

theorem negLt_k0 (h : RootOk m M jmax H V x) (η η' : Fin ns → Bool) (ν₀ : Fin ns)
    (hok : (Smid m M jmax H η η' V x).Ok b (dd b ^ 3) (PP b) (wW m M jmax)) :
    (Smid m M jmax H η η' V x).negLt b ⟨_, k0_mem h ν₀⟩ = false := by
  have hb : 7 ≤ b := by have := h.hH.hb; omega
  have hL1 := labelOnly_of_pattern (isPattern_L1of (b := b) ν₀)
  have htop0 : ldeg (topM b m 3 : Var b ns →₀ ℕ) = 0 := by simp only [topM, ldeg_single, isLabel]; rfl
  obtain ⟨hpm1, hpl1⟩ := parts_add htop0 hL1
  obtain ⟨hpm0, hpl0⟩ := parts_add htop0 (labelOnly_of_pattern (isPattern_triU (q := b) ν₀))
  have hdeg1 : ldeg (topM b m 3 + L1of (b := b) ν₀) = 3 := by
    rw [ldeg_add, htop0, ldeg_of_collapse (collapse_L1of ν₀)]; simp [triS, ldeg_single, isLabel]
  have hlo : 1 ≤ (topM b m 3 + L1of (b := b) ν₀ : Var b ns →₀ ℕ) (.lo ν₀) := by
    simp [topM, L1of, Finsupp.single_apply]
  obtain ⟨hd1, hm1⟩ := lo_not_special (m := m) hlo
  have hgc : gc m M 3 3 (topM b m 3 : Var b ns →₀ ℕ) = 1 := by simp [gc, topM, coeff_X_pow]
  have hc1 : (npoly b m M H ^ 3).coeff (topM b m 3 + L1of ν₀) ≠ 0 := by
    obtain ⟨a, ha, hc⟩ := coeff_eq_gc h (j := 3) (s := topM b m 3 + L1of ν₀) (by omega)
    rw [hc, hdeg1, hpm1, hgc, mul_one]; exact ha.ne'
  have hs1 : topM b m 3 + L1of ν₀ ∈ siteSet b m M H 3 := mem_siteSet_of hc1 hd1
  have hsg := num_sign h η le_rfl hs1 (by omega) hm1
  rw [hdeg1, hpm1, hgc] at hsg
  have hpos : (Smid m M jmax H η η' V x).pos ⟨_, hs1⟩ < (Smid m M jmax H η η' V x).pos ⟨_, k0_mem h ν₀⟩ := by
    change mpos V x (hexp m M jmax ns η') (topM b m 3 + L1of ν₀)
      < mpos V x (hexp m M jmax ns η') (topM b m 3 + triU ν₀)
    rw [mpos_split V x _ (topM b m 3 + L1of ν₀), mpos_split V x _ (topM b m 3 + triU ν₀), hpm1, hpl1, hpm0, hpl0]
    have := sep_designed (m := m) (M := M) (jmax := jmax) (by omega) η' V x (isPattern_L1of ν₀)
      (isPattern_triU ν₀) (collapse_L1of ν₀) rfl (L1of_ne_triS ν₀) (code_L1of ν₀)
    have := (hh_props hb).2.1
    omega
  have hblk := negLt_of_block hok hpos False (fun ⟨l, hl⟩ hle hlt => ?_)
  · rw [hblk]; rfl
  change mpos V x (hexp m M jmax ns η') (topM b m 3 + L1of ν₀) ≤ mpos V x (hexp m M jmax ns η') l at hle
  change mpos V x (hexp m M jmax ns η') l < mpos V x (hexp m M jmax ns η') (topM b m 3 + triU ν₀) at hlt
  rcases eq_or_lt_of_le hle with heq | hlt'
  · have := @hok.inj ⟨_, hs1⟩ ⟨l, hl⟩ heq
    rw [← this]
    change (siteList m M jmax H η V x 3).num ⟨_, hs1⟩ ≠ 0 ∧ ((siteList m M jmax H η V x 3).num ⟨_, hs1⟩ < 0 ↔ False)
    constructor
    · intro e; exact one_ne_zero (hsg.2.mp e)
    · constructor
      · intro e; have := hsg.1.mp e; norm_num at this
      · intro e; exact e.elim
  · exfalso
    have hm := same_macro_between h η' (Or.inr rfl) hs1 (k0_mem h ν₀) hl (hpm0.trans hpm1.symm) hlt' hlt
    rw [hpm1] at hm
    have hpl := isPattern_labelPart (show ldeg l ≤ 3 from (site_degs hl).1)
    refine between_triU h.hH η' V x ν₀ hpl ?_ ?_
    · rw [mpos_split V x _ (topM b m 3 + L1of ν₀), mpos_split V x _ l, hpm1, hpl1, hm] at hlt'; omega
    · rw [mpos_split V x _ (topM b m 3 + triU ν₀), mpos_split V x _ l, hpm0, hpl0, hm] at hlt; omega

/-- **Lemma 6.6** (`switch_one` of `Switch`) -/
theorem switch_one_aux (h : RootOk m M jmax H V x) {η η' : Fin ns → Bool} (ν₀ : Fin ns) (h0 : η ν₀ = true)
    (h1 : η' ν₀ = false) (hother : ∀ ν, ν ≠ ν₀ → η' ν = η ν) :
    Niceness.len b (nR m M jmax H η' V x ^ 2) = Niceness.len b (nR m M jmax H η V x ^ 2) ∧
      Niceness.len b (nR m M jmax H η' V x ^ 3) = Niceness.len b (nR m M jmax H η V x ^ 3) ∧
      ∀ c, (KNice5.cnt b (nR m M jmax H η' V x) c : ℤ)
        = KNice5.cnt b (nR m M jmax H η V x) c + dvec b (H.ctype ν₀) c := by
  have hb : 7 ≤ b := by have := h.hH.hb; omega
  have hpos : ∀ (j : ℕ) (k : {s // s ∈ siteSet b m M H j}),
      (siteList m M jmax H η V x j).pos k = (siteList m M jmax H η' V x j).pos k + PP b * k.1 (.hi ν₀) :=
    fun j k => mpos_switch h0 h1 hother k.1
  have htop : ∀ j, (topSite b m ns j) (.hi ν₀) = 0 := by
    intro j; simp [topSite, topM, Finsupp.single_apply]
  have hlen : ∀ j (hj : j = 2 ∨ j = 3),
      Niceness.len b (nR m M jmax H η' V x ^ j) = Niceness.len b (nR m M jmax H η V x ^ j) := by
    intro j hj
    obtain ⟨hS, hSt, hSU, -⟩ := siteList_ok (η := η) h hj
    obtain ⟨hS', hSt', hSU', -⟩ := siteList_ok (η := η') h hj
    rw [← hSU, ← hSU', len_U hS hSt, len_U hS' hSt', hpos j]
    simp only [htop, mul_zero, add_zero]
  have hmove : ∀ j (hj : j = 2 ∨ j = 3) (k : {s // s ∈ siteSet b m M H j}),
      (siteList m M jmax H η' V x j).pos k ≠ (siteList m M jmax H η V x j).pos k →
      k ≠ ⟨topSite b m ns j, topSite_mem h.hH.hAtop1 hj⟩ ∧ ((dd b ^ j : ℕ) : ℤ) ∣ (siteList m M jmax H η V x j).num k ∧
        (siteList m M jmax H η V x j).negLt b k = (siteList m M jmax H η V x j).negLe b k := by
    intro j hj k hk
    rw [hpos j k] at hk
    have h1k : 1 ≤ k.1 (.hi ν₀) := by
      by_contra hz
      apply hk
      have : k.1 (.hi ν₀) = 0 := by omega
      rw [this, mul_zero, add_zero]
    refine ⟨fun e => ?_, ?_⟩
    · have := congrArg Subtype.val e
      rw [this, htop] at h1k; omega
    · have := moved_ok (η := η) h hj k ν₀ h1k (not_triS_site hj k.2)
      push_cast; exact this
  -- `n²`
  have hc2 : ∀ c, (Nat.digits b (nR m M jmax H η' V x ^ 2)).count c
      = (Nat.digits b (nR m M jmax H η V x ^ 2)).count c := by
    obtain ⟨hS, hSt, hSU, -⟩ := siteList_ok (η := η) h (Or.inl rfl)
    obtain ⟨hS', hSt', hSU', -⟩ := siteList_ok (η := η') h (Or.inl rfl)
    have hnum : (siteList m M jmax H η' V x 2).num = (siteList m M jmax H η V x 2).num := by
      funext k; simp [siteList, mergeNum]
    intro c
    rw [← hSU, ← hSU']
    exact count_move_zero hS hS' hSt hSt' hnum (hord_switch h h0 h1 hother (Or.inl rfl))
      (hmove 2 (Or.inl rfl)) c
  -- `n³`: the move, then the merged site
  obtain ⟨hS, hSt, hSU, -⟩ := siteList_ok (η := η) h (Or.inr rfl)
  obtain ⟨hS', hSt', hSU', -⟩ := siteList_ok (η := η') h (Or.inr rfl)
  have hord := hord_switch h h0 h1 hother (Or.inr rfl)
  have hSm : (Smid m M jmax H η η' V x).Ok b (dd b ^ 3) (PP b) (wW m M jmax) :=
    { hb := hS.hb, hD := hS.hD, hcop := hS.hcop, hP := hS.hP, hper := hS.hper, hPw := hS.hPw,
      inj := hS'.inj, mulP := hS'.mulP, sep := hS'.sep, small := hS.small, zero := hS'.zero,
      dvd := by
        have hv : (Smid m M jmax H η η' V x).val b = (siteList m M jmax H η V x 3).val b
            + ∑ k, (siteList m M jmax H η V x 3).num k * ((b : ℤ) ^ ((siteList m M jmax H η' V x 3).pos k)
              - (b : ℤ) ^ ((siteList m M jmax H η V x 3).pos k)) := by
          simp only [Sites.val, Smid]; rw [← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl (fun k _ => by ring)
        rw [hv]
        refine dvd_add hS.dvd (Finset.dvd_sum (fun k _ => ?_))
        by_cases hk : (siteList m M jmax H η' V x 3).pos k = (siteList m M jmax H η V x 3).pos k
        · rw [hk, sub_self, mul_zero]; exact dvd_zero _
        · exact dvd_mul_of_dvd_left (hmove 3 (Or.inr rfl) k hk).2.1 _ }
  have hSmt : (Smid m M jmax H η η' V x).TopOk b (dd b ^ 3) ⟨topSite b m ns 3, topSite_mem h.hH.hAtop1 (Or.inr rfl)⟩
      (H.Atop ^ 3) :=
    { isTop := hSt'.isTop, num_top := hSt.num_top, one_le := hSt.one_le,
      below := by rw [negLt_transfer hS hSm rfl hord]; exact hSt.below }
  have hc3a : ∀ c, (Nat.digits b ((Smid m M jmax H η η' V x).U b (dd b ^ 3))).count c
      = (Nat.digits b (nR m M jmax H η V x ^ 3)).count c := by
    intro c; rw [← hSU]; exact count_move_zero hS hSm hSt hSmt rfl hord (hmove 3 (Or.inr rfl)) c
  have hk0t : (⟨_, k0_mem h ν₀⟩ : {s // s ∈ siteSet b m M H 3}) ≠ ⟨topSite b m ns 3, topSite_mem h.hH.hAtop1 (Or.inr rfl)⟩ := by
    intro e
    have := congrArg (fun k : {s // s ∈ siteSet b m M H 3} => k.1 Var.T) e
    simp [topSite, topM, triU, Finsupp.single_apply] at this
  have hoth : ∀ k, k ≠ (⟨_, k0_mem h ν₀⟩ : {s // s ∈ siteSet b m M H 3}) →
      (siteList m M jmax H η' V x 3).num k = (Smid m M jmax H η η' V x).num k := by
    intro k hk
    show ⌊(dd b : ℚ) ^ 3 * (npoly b m M H ^ 3).coeff k.1⌋ + mergeNum b m η' 3 k.1
      = ⌊(dd b : ℚ) ^ 3 * (npoly b m M H ^ 3).coeff k.1⌋ + mergeNum b m η 3 k.1
    rw [mergeNum_switch hother (fun e => hk (Subtype.ext e))]
  have hn0 := num_k0 h η ν₀
  have hn1 := num_k0 h η' ν₀
  rw [if_pos h0] at hn0
  rw [if_neg (by simp [h1])] at hn1
  have hrc := (rC_lt (c := H.ctype ν₀) hb).2
  have eKal : 6 * XX b * aC b (H.ctype ν₀) + XX b * b ^ (hh b + 3 * 0) = Kal b (H.ctype ν₀) := by
    unfold Kal; rw [hrc]; ring
  have eKsep : 6 * XX b * aC b (H.ctype ν₀) + XX b * b ^ (hh b + 3 * PP b) = Ksep b (H.ctype ν₀) := by
    unfold Ksep; rw [hrc]; ring
  rw [eKal] at hn1
  rw [eKsep] at hn0
  have hD1 : 1 ≤ dd b ^ 3 := Nat.one_le_pow _ _ (dd_pos (by omega))
  have hK := Kal_lt_Ksep (c := H.ctype ν₀) hb
  have hmod : ((dd b ^ 3 : ℕ) : ℤ) ∣ (siteList m M jmax H η' V x 3).num ⟨_, k0_mem h ν₀⟩
      - (Smid m M jmax H η η' V x).num ⟨_, k0_mem h ν₀⟩ := by
    show _ ∣ (siteList m M jmax H η' V x 3).num ⟨_, k0_mem h ν₀⟩
      - (siteList m M jmax H η V x 3).num ⟨_, k0_mem h ν₀⟩
    rw [hn0, hn1, ← mul_sub]; exact dvd_mul_right _ _
  have hsg0 : 0 < (Smid m M jmax H η η' V x).num ⟨_, k0_mem h ν₀⟩ := by
    show 0 < (siteList m M jmax H η V x 3).num ⟨_, k0_mem h ν₀⟩
    rw [hn0]; have : (0 : ℤ) < Ksep b (H.ctype ν₀) := by exact_mod_cast (by omega : 0 < Ksep b (H.ctype ν₀))
    have : (0 : ℤ) < ((dd b ^ 3 : ℕ) : ℤ) := by exact_mod_cast (by omega : 0 < dd b ^ 3)
    positivity
  have hsg1 : 0 < (siteList m M jmax H η' V x 3).num ⟨_, k0_mem h ν₀⟩ := by
    rw [hn1]; have : (0 : ℤ) < Kal b (H.ctype ν₀) := by exact_mod_cast hK.2
    have : (0 : ℤ) < ((dd b ^ 3 : ℕ) : ℤ) := by exact_mod_cast (by omega : 0 < dd b ^ 3)
    positivity
  have hw : Ksep b (H.ctype ν₀) < b ^ wW m M jmax := by
    have := hS.small ⟨_, k0_mem h ν₀⟩
    rw [hn0] at this
    have hKs : (Ksep b (H.ctype ν₀) : ℤ) ≤ |((dd b ^ 3 : ℕ) : ℤ) * (Ksep b (H.ctype ν₀) : ℤ)| := by
      rw [abs_of_nonneg (by positivity)]
      exact le_mul_of_one_le_left (by positivity) (by exact_mod_cast hD1)
    have : (Ksep b (H.ctype ν₀) : ℤ) < (b : ℤ) ^ wW m M jmax := by linarith
    exact_mod_cast this
  have hct := h.hH.hctype ν₀
  refine ⟨hlen 2 (Or.inl rfl), hlen 3 (Or.inr rfl), fun c => ?_⟩
  have hrec := count_recoef hSm hS' hSmt hSt' rfl ⟨_, k0_mem h ν₀⟩ hk0t hoth hmod hsg0 hsg1 c
  rw [up_k0 h η η' ν₀, negLt_k0 h η η' ν₀ hSm] at hrec
  change ((Nat.digits b ((siteList m M jmax H η' V x 3).U b (dd b ^ 3))).count c : ℤ)
      - (Nat.digits b ((Smid m M jmax H η η' V x).U b (dd b ^ 3))).count c
    = (winVec b (dd b ^ 3) (wW m M jmax) 0 ((siteList m M jmax H η' V x 3).num ⟨_, k0_mem h ν₀⟩) false c : ℤ)
      - winVec b (dd b ^ 3) (wW m M jmax) 0 ((siteList m M jmax H η V x 3).num ⟨_, k0_mem h ν₀⟩) false c at hrec
  rw [hn0, hn1, hSU', hc3a c] at hrec
  have hcol := collision hb hct.1 hct.2 hD1 hw c
  unfold KNice5.cnt Niceness.word
  rw [List.count_append, List.count_append]
  push_cast
  rw [hc2 c]
  linarith

end Flip2

end SwAux

end Conj5

namespace Conj5

open Finset MvPolynomial

variable {b m jmax ns : ℕ}

/-! ### Auxiliary lemmas (legs AFFINE/FORMAL, runner EA2) -/

namespace Ex

/-! #### `Fcnt_ns`: renaming `Var b 0 → Var b ns` -/

/-- the embedding of the variables without labels of switches -/
def emb (b ns : ℕ) : Var b 0 → Var b ns
  | .Y => .Y
  | .Z l => .Z l
  | .lo i => i.elim0
  | .hi i => i.elim0
  | .U i => i.elim0
  | .Vv i => i.elim0
  | .Ww i => i.elim0
  | .T => .T

theorem emb_inj (b ns : ℕ) : Function.Injective (emb b ns) := by
  intro v w h
  cases v <;> cases w <;> first | rfl | exact (‹Fin 0›).elim0 | simp_all [emb]

/-- the renaming of monomials -/
noncomputable def Rn (b ns : ℕ) (s : Var b 0 →₀ ℕ) : Var b ns →₀ ℕ := Finsupp.mapDomain (emb b ns) s

theorem Rn_inj (b ns : ℕ) : Function.Injective (Rn b ns) := Finsupp.mapDomain_injective (emb_inj b ns)

theorem Rn_apply (s : Var b 0 →₀ ℕ) (v : Var b ns) :
    Rn b ns s v = match v with
      | .Y => s .Y
      | .Z l => s (.Z l)
      | .T => s .T
      | _ => 0 := by
  unfold Rn
  cases v with
  | Y => exact Finsupp.mapDomain_apply_of_injective (emb_inj b ns) s Var.Y
  | Z l => exact Finsupp.mapDomain_apply_of_injective (emb_inj b ns) s (Var.Z l)
  | T => exact Finsupp.mapDomain_apply_of_injective (emb_inj b ns) s Var.T
  | _ =>
    refine Finsupp.mapDomain_of_notMem_range _ _ ?_
    rintro ⟨w, hw⟩
    cases w <;> first | exact (‹Fin 0›).elim0 | cases hw

@[simp] theorem Rn_Y (s : Var b 0 →₀ ℕ) : Rn b ns s .Y = s .Y := by rw [Rn_apply]
@[simp] theorem Rn_Z (s : Var b 0 →₀ ℕ) (l : Fin b) : Rn b ns s (.Z l) = s (.Z l) := by rw [Rn_apply]

theorem Rn_single (v : Var b 0) (k : ℕ) : Rn b ns (Finsupp.single v k) = Finsupp.single (emb b ns v) k :=
  Finsupp.mapDomain_single

theorem Rn_add (s t : Var b 0 →₀ ℕ) : Rn b ns (s + t) = Rn b ns s + Rn b ns t := Finsupp.mapDomain_add

theorem Rn_macroMono {j a : ℕ} (f : Fin j → Option (Fin b)) :
    Rn b ns (macroMono (ns := 0) a f) = macroMono (ns := ns) a f := by
  rw [macroMono_eq, macroMono_eq, Rn_add, Rn_single]
  unfold Rn
  rw [Finsupp.mapDomain_finsetSum]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  cases f i with
  | none => simp [gO]
  | some l => simp [gO, Finsupp.mapDomain_single, emb]

theorem Rn_topM (j : ℕ) : Rn b ns (topM b m j) = topM b m j := by
  unfold topM; rw [Rn_single]; rfl

theorem macroSet_map (j : ℕ) :
    macroSet b ns m j = (macroSet b 0 m j).map ⟨Rn b ns, Rn_inj b ns⟩ := by
  rw [Finset.map_eq_image]
  unfold macroSet
  rw [Finset.image_union, Finset.image_image, Finset.image_singleton]
  congr 1
  · refine Finset.image_congr fun af _ => ?_
    exact (Rn_macroMono af.2).symm
  · rw [Function.Embedding.coeFn_mk, Rn_single]; rfl

theorem tsum_Rn (s : Var b 0 →₀ ℕ) : tsum b (Rn b ns s) = tsum b s := by
  unfold tsum; simp

theorem tsumAt_Rn (t : ℕ → ℚ) (s : Var b 0 →₀ ℕ) : tsumAt b t (Rn b ns s) = tsumAt b t s := by
  unfold tsumAt; simp

theorem flt_Rn (s s' : Var b 0 →₀ ℕ) : flt (Rn b ns s) (Rn b ns s') ↔ flt s s' := by
  unfold flt; rw [tsum_Rn, tsum_Rn]; simp

theorem rename_n0 (M : Macro b) : rename (emb b ns) (n0poly (ns := 0) b m M) = n0poly (ns := ns) b m M := by
  unfold n0poly Rpoly Cpoly
  simp [map_sum, emb]

theorem coeff_n0_Rn (M : Macro b) (k : ℕ) (s : Var b 0 →₀ ℕ) :
    (n0poly (ns := ns) b m M ^ k).coeff (Rn b ns s) = (n0poly (ns := 0) b m M ^ k).coeff s := by
  rw [← rename_n0, ← map_pow]
  exact coeff_rename_mapDomain _ (emb_inj b ns) _ _

theorem upF_Rn (M : Macro b) (j : ℕ) (μ : Var b 0 →₀ ℕ) :
    upF (ns := ns) b m M j (Rn b ns μ) = upF (ns := 0) b m M j μ := by
  unfold upF
  rw [macroSet_map, Finset.filter_map, Finset.sum_map]
  congr 3
  · ext μ'; simp [Function.comp, flt_Rn]
  · funext μ'; simp [coeff_n0_Rn]

theorem Rn_sub_single (s : Var b 0 →₀ ℕ) (k : ℕ) :
    Rn b ns s - Finsupp.single .Y k = Rn b ns (s - Finsupp.single .Y k) := by
  ext v
  rw [Finsupp.tsub_apply, Rn_apply, Rn_apply]
  cases v <;> simp

theorem kappa_Rn (M : Macro b) (j s : ℕ) (μ : Var b 0 →₀ ℕ) :
    kappa (ns := ns) b m M j s (Rn b ns μ) = kappa (ns := 0) b m M j s μ := by
  unfold kappa
  rw [Rn_Y, Rn_sub_single, coeff_n0_Rn]

theorem sgnTop_Rn (M : Macro b) (j : ℕ) (μ : Var b 0 →₀ ℕ) :
    sgnTop (ns := ns) b m M j (Rn b ns μ) = sgnTop (ns := 0) b m M j μ := by
  unfold sgnTop
  congr 1
  apply propext
  simp only [macroSet_map (ns := ns), Finset.mem_map, Function.Embedding.coeFn_mk, forall_exists_index, and_imp,
    exists_exists_and_eq_and, forall_apply_eq_imp_iff₂, flt_Rn, kappa_Rn, (Rn_inj b ns).eq_iff]

theorem piSl_Rn (M : Macro b) (j : ℕ) (μ : Var b 0 →₀ ℕ) (c : ℕ) :
    piSl (ns := ns) b m M j (Rn b ns μ) c = piSl (ns := 0) b m M j μ c := by
  unfold piSl; rw [upF_Rn, sgnTop_Rn]

theorem mem_macroSet_props {q j : ℕ} {μ : Var q ns →₀ ℕ} (hμ : μ ∈ macroSet q ns m j) :
    macroPart μ = μ ∧ zdeg μ ≤ j := by
  unfold macroSet at hμ
  rcases Finset.mem_union.1 hμ with h | h
  · obtain ⟨⟨a, f⟩, _, rfl⟩ := Finset.mem_image.1 h
    have := macroMono_props (ns := ns) (a := a) f
    exact ⟨this.1, this.2.2.1⟩
  · rw [Finset.mem_singleton.1 h]
    have e : macroMono (ns := ns) (j := 0) (j * (m + 1)) (Fin.elim0 : Fin 0 → Option (Fin q))
        = Finsupp.single .Y (j * (m + 1)) := by rw [macroMono_eq]; simp
    have := macroMono_props (ns := ns) (a := j * (m + 1)) (Fin.elim0 : Fin 0 → Option (Fin q))
    rw [e] at this
    exact ⟨this.1, by omega⟩

/-- the formal key is injective on the macro monomials of `n^j`, `j ≤ 3` (every `b`) -/
theorem macro_key_inj {j : ℕ} (hj : j ≤ 3) {μ μ' : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j)
    (hμ' : μ' ∈ macroSet b ns m j) (hY : μ .Y = μ' .Y) (ht : tsum b μ = tsum b μ') : μ = μ' := by
  obtain ⟨h1, h2⟩ := mem_macroSet_props hμ
  obtain ⟨h1', h2'⟩ := mem_macroSet_props hμ'
  refine macro_ext h1 h1' hY fun l => ?_
  unfold tsum at ht
  rw [sum_t0_eq b (fun l => μ (.Z l)), sum_t0_eq b (fun l => μ' (.Z l))] at ht
  have hk := mul_left_cancel₀ (eps0_pos b).ne' ht
  have := keyN_inj (z := fun l => μ (.Z l)) (z' := fun l => μ' (.Z l)) (by unfold zdeg at h2; omega)
    (by unfold zdeg at h2'; omega) (by exact_mod_cast hk)
  exact congrFun this l

theorem choose_min {α β : Type*} [LinearOrder β] {S : Finset α} {f : α → β} (h : S.Nonempty)
    (hinj : ∀ x ∈ S, ∀ y ∈ S, f x = f y → x = y) {y : α} (hy : y ∈ S) (hmin : ∀ x ∈ S, f y ≤ f x) :
    Classical.choose (S.exists_min_image f h) = y := by
  obtain ⟨h1, h2⟩ := Classical.choose_spec (S.exists_min_image f h)
  exact hinj _ h1 _ hy (le_antisymm (h2 y hy) (hmin _ h1))

theorem key_Rn (s : Var b 0 →₀ ℕ) :
    toLex ((Rn b ns s) .Y, tsum b (Rn b ns s)) = toLex (s .Y, tsum b s) := by rw [Rn_Y, tsum_Rn]

theorem succM_Rn {j : ℕ} (hj : j ≤ 3) (μ : Var b 0 →₀ ℕ) :
    succM (ns := ns) b m j (Rn b ns μ) = Rn b ns (succM (ns := 0) b m j μ) := by
  have hS : (macroSet b ns m j).filter (fun μ' => flt (Rn b ns μ) μ')
      = ((macroSet b 0 m j).filter (fun μ' => flt μ μ')).map ⟨Rn b ns, Rn_inj b ns⟩ := by
    rw [macroSet_map, Finset.filter_map]; congr 1; ext μ'; simp [Function.comp, flt_Rn]
  unfold succM
  by_cases h0 : ((macroSet b 0 m j).filter (fun μ' => flt μ μ')).Nonempty
  · have hn : ((macroSet b ns m j).filter (fun μ' => flt (Rn b ns μ) μ')).Nonempty := by
      rw [hS]; exact h0.map
    rw [dif_pos hn, dif_pos h0]
    obtain ⟨hc, hcmin⟩ := Classical.choose_spec
      (((macroSet b 0 m j).filter (fun μ' => flt μ μ')).exists_min_image (fun μ' => toLex (μ' .Y, tsum b μ')) h0)
    refine choose_min hn ?_ ?_ ?_
    · intro x hx y hy hxy
      simp only [toLex_inj, Prod.mk.injEq] at hxy
      exact macro_key_inj hj (Finset.mem_filter.1 hx).1 (Finset.mem_filter.1 hy).1 hxy.1 hxy.2
    · rw [hS]; exact Finset.mem_map_of_mem _ hc
    · intro x hx
      rw [hS] at hx
      obtain ⟨y, hy, rfl⟩ := Finset.mem_map.1 hx
      simp only [Function.Embedding.coeFn_mk, key_Rn]
      exact hcmin y hy
  · have hn : ¬ ((macroSet b ns m j).filter (fun μ' => flt (Rn b ns μ) μ')).Nonempty := by
      rw [hS, Finset.map_nonempty]; exact h0
    rw [dif_neg hn, dif_neg h0]

theorem gapQ_Rn {j : ℕ} (hj : j ≤ 3) (t : ℕ → ℚ) (μ : Var b 0 →₀ ℕ) :
    gapQ (ns := ns) b m j t (Rn b ns μ) = gapQ (ns := 0) b m j t μ := by
  unfold gapQ; rw [succM_Rn hj, Rn_Y, Rn_Y, tsumAt_Rn, tsumAt_Rn]

end Ex

namespace Ex

/-! #### Telescoping along the formal successor -/

section tele

variable {α β : Type*} [DecidableEq α] [LinearOrder β] (S : Finset α) (f : α → β) (r : α → α → Prop) [DecidableRel r]

/-- the successor in `S` for a strict order `r` given by an injective key `f` -/
noncomputable def scc (x : α) : α :=
  if h : (S.filter (r x)).Nonempty then Classical.choose ((S.filter (r x)).exists_min_image f h) else x

variable {S f r}

omit [DecidableEq α] in
theorem scc_spec (hr : ∀ x ∈ S, ∀ y ∈ S, r x y ↔ f x < f y) {x : α} (hx : x ∈ S)
    (hne : ∃ y ∈ S, f x < f y) :
    scc S f r x ∈ S ∧ f x < f (scc S f r x) ∧ ∀ y ∈ S, f x < f y → f (scc S f r x) ≤ f y := by
  have h : (S.filter (r x)).Nonempty := by
    obtain ⟨y, hy, hxy⟩ := hne; exact ⟨y, Finset.mem_filter.2 ⟨hy, (hr x hx y hy).2 hxy⟩⟩
  unfold scc; rw [dif_pos h]
  obtain ⟨h1, h2⟩ := Classical.choose_spec ((S.filter (r x)).exists_min_image f h)
  obtain ⟨h1S, h1r⟩ := Finset.mem_filter.1 h1
  exact ⟨h1S, (hr x hx _ h1S).1 h1r, fun y hy hxy => h2 y (Finset.mem_filter.2 ⟨hy, (hr x hx y hy).2 hxy⟩)⟩

theorem sum_scc (hr : ∀ x ∈ S, ∀ y ∈ S, r x y ↔ f x < f y) (hinj : ∀ x ∈ S, ∀ y ∈ S, f x = f y → x = y)
    {top bot : α} (htop : top ∈ S) (hbot : bot ∈ S) (hT : ∀ y ∈ S, f y ≤ f top) (hB : ∀ y ∈ S, f bot ≤ f y)
    (φ : α → ℚ) :
    ∑ x ∈ S.erase top, (φ (scc S f r x) - φ x) = φ top - φ bot := by
  have hlt : ∀ x ∈ S.erase top, ∃ y ∈ S, f x < f y := by
    intro x hx
    obtain ⟨hne, hxS⟩ := Finset.mem_erase.1 hx
    exact ⟨top, htop, lt_of_le_of_ne (hT x hxS) fun h => hne (hinj _ hxS _ htop h)⟩
  have hbij : ∑ x ∈ S.erase top, φ (scc S f r x) = ∑ y ∈ S.erase bot, φ y := by
    refine Finset.sum_bij (fun x _ => scc S f r x) ?_ ?_ ?_ (fun _ _ => rfl)
    · intro x hx
      have hxS := (Finset.mem_erase.1 hx).2
      obtain ⟨h1, h2, _⟩ := scc_spec hr hxS (hlt x hx)
      refine Finset.mem_erase.2 ⟨fun h => ?_, h1⟩
      have := hB x hxS; rw [h] at h2; exact absurd h2 (not_lt.2 this)
    · intro x hx y hy hxy
      have hxS := (Finset.mem_erase.1 hx).2
      have hyS := (Finset.mem_erase.1 hy).2
      obtain ⟨_, hx2, hx3⟩ := scc_spec hr hxS (hlt x hx)
      obtain ⟨_, hy2, hy3⟩ := scc_spec hr hyS (hlt y hy)
      rcases lt_trichotomy (f x) (f y) with h | h | h
      · have := hx3 y hyS h; rw [hxy] at this; exact absurd hy2 (not_lt.2 this)
      · exact hinj _ hxS _ hyS h
      · have := hy3 x hxS h; rw [← hxy] at this; exact absurd hx2 (not_lt.2 this)
    · intro ν hν
      obtain ⟨hνb, hνS⟩ := Finset.mem_erase.1 hν
      have hbν : f bot < f ν := lt_of_le_of_ne (hB ν hνS) fun h => hνb (hinj _ hνS _ hbot h.symm)
      have hP : (S.filter (fun y => f y < f ν)).Nonempty := ⟨bot, Finset.mem_filter.2 ⟨hbot, hbν⟩⟩
      obtain ⟨x, hxP, hxmax⟩ := (S.filter (fun y => f y < f ν)).exists_max_image f hP
      obtain ⟨hxS, hxν⟩ := Finset.mem_filter.1 hxP
      have hxt : x ∈ S.erase top := Finset.mem_erase.2 ⟨fun h => by
        rw [h] at hxν; exact absurd (hT ν hνS) (not_le.2 hxν), hxS⟩
      refine ⟨x, hxt, ?_⟩
      obtain ⟨h1, h2, h3⟩ := scc_spec hr hxS (hlt x hxt)
      have hle := h3 ν hνS hxν
      refine hinj _ h1 _ hνS (le_antisymm hle (not_lt.1 fun hl => ?_))
      have := hxmax _ (Finset.mem_filter.2 ⟨h1, hl⟩)
      exact absurd h2 (not_lt.2 this)
  rw [Finset.sum_sub_distrib, hbij, Finset.sum_erase_eq_sub hbot, Finset.sum_erase_eq_sub htop]
  ring

end tele

/-- the formal key -/
noncomputable def keyM (b : ℕ) (s : Var b ns →₀ ℕ) : ℕ ×ₗ ℚ := toLex (s .Y, tsum b s)

theorem succM_eq_scc (j : ℕ) (μ : Var b ns →₀ ℕ) :
    succM b m j μ = scc (macroSet b ns m j) (keyM b) (fun s s' => flt s s') μ := rfl

theorem flt_iff_key (s s' : Var b ns →₀ ℕ) : flt s s' ↔ keyM b s < keyM b s' := by
  unfold flt keyM; rw [Prod.Lex.toLex_lt_toLex]

theorem t0_nonneg (b j : ℕ) : 0 ≤ t0 b j := by
  rw [t0_eq]
  have : (1 : ℚ) ≤ cw b j := by
    unfold cw; exact_mod_cast Nat.le_add_left _ _ |>.trans' (Nat.one_le_pow _ _ (by norm_num))
  exact mul_nonneg (eps0_pos b).le (by linarith)

theorem tsum_nonneg (s : Var b ns →₀ ℕ) : 0 ≤ tsum b s :=
  Finset.sum_nonneg fun l _ => mul_nonneg (by positivity) (t0_nonneg b l)

theorem mem_macroSet_top {j : ℕ} {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j) :
    μ = topM b m j ∨ μ .Y < j * (m + 1) := by
  unfold macroSet at hμ
  rcases Finset.mem_union.1 hμ with h | h
  · obtain ⟨⟨a, f⟩, ha, rfl⟩ := Finset.mem_image.1 h
    right; rw [(macroMono_props (ns := ns) (a := a) f).2.1]
    exact Finset.mem_range.1 (Finset.mem_product.1 ha).1
  · left; exact Finset.mem_singleton.1 h

theorem topM_mem (j : ℕ) : topM b m j ∈ macroSet b ns m j := by
  unfold macroSet topM; exact Finset.mem_union_right _ (Finset.mem_singleton_self _)

theorem zero_mem_macroSet {j : ℕ} (hj : 1 ≤ j) : (0 : Var b ns →₀ ℕ) ∈ macroSet b ns m j := by
  unfold macroSet
  refine Finset.mem_union_left _ (Finset.mem_image.2 ⟨(0, fun _ => none), ?_, ?_⟩)
  · simp only [Finset.mem_product, Finset.mem_range, Finset.mem_univ, and_true]; positivity
  · rw [macroMono_eq]; simp [gO]

theorem sum_gapQ {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 3) (t : ℕ → ℚ) :
    ∑ μ ∈ (macroSet b ns m j).erase (topM b m j), gapQ b m j t μ = j * (m + 1) := by
  have hr : ∀ x ∈ macroSet b ns m j, ∀ y ∈ macroSet b ns m j, flt x y ↔ keyM b x < keyM b y :=
    fun x _ y _ => flt_iff_key x y
  have hinj : ∀ x ∈ macroSet b ns m j, ∀ y ∈ macroSet b ns m j, keyM b x = keyM b y → x = y := by
    intro x hx y hy hxy
    simp only [keyM, toLex_inj, Prod.mk.injEq] at hxy
    exact macro_key_inj hj hx hy hxy.1 hxy.2
  have hT : ∀ y ∈ macroSet b ns m j, keyM b y ≤ keyM b (topM (ns := ns) b m j) := by
    intro y hy
    rcases mem_macroSet_top hy with h | h
    · rw [h]
    · apply le_of_lt; unfold keyM; rw [Prod.Lex.toLex_lt_toLex]; left
      simpa [topM] using h
  have hB : ∀ y ∈ macroSet b ns m j, keyM b (0 : Var b ns →₀ ℕ) ≤ keyM b y := by
    intro y _
    unfold keyM; rw [Prod.Lex.toLex_le_toLex]
    rcases Nat.eq_zero_or_pos (y .Y) with h | h
    · right; refine ⟨by simp [h], ?_⟩; simp only [tsum, Finsupp.coe_zero, Pi.zero_apply, Nat.cast_zero, zero_mul,
        Finset.sum_const_zero]; exact tsum_nonneg y
    · left; simpa using h
  have := sum_scc hr hinj (topM_mem j) (zero_mem_macroSet hj1) hT hB
    (fun μ => (μ .Y : ℚ) + tsumAt b t μ)
  refine Eq.trans (Finset.sum_congr rfl fun μ _ => ?_) (this.trans ?_)
  · unfold gapQ; rw [succM_eq_scc]; ring
  · simp [topM, tsumAt]

end Ex

namespace Ex

/-- the `t_l`-coefficient of `F` (formula (7.1) is affine in `t`) -/
noncomputable def DlF (M : Macro b) (l : Fin b) (c : ℕ) : ℚ :=
  ∑ j ∈ ({2, 3} : Finset ℕ), ∑ μ ∈ (macroSet b ns m j).erase (topM b m j),
    (((succM b m j μ) (.Z l) : ℚ) - μ (.Z l)) * (piSl b m M j μ c : ℚ) / PP b

theorem gapQ_lin (j : ℕ) (t : ℕ → ℚ) (μ : Var b ns →₀ ℕ) :
    gapQ b m j t μ = gapQ b m j (fun _ => 0) μ
      + ∑ l : Fin b, t l * (((succM b m j μ) (.Z l) : ℚ) - μ (.Z l)) := by
  unfold gapQ tsumAt
  simp only [mul_zero, Finset.sum_const_zero, add_zero, sub_zero]
  simp only [mul_sub, Finset.sum_sub_distrib]
  have h1 : ∀ s : Var b ns →₀ ℕ, ∑ l : Fin b, (s (.Z l) : ℚ) * t l = ∑ l : Fin b, t l * (s (.Z l) : ℚ) :=
    fun s => Finset.sum_congr rfl fun l _ => mul_comm _ _
  rw [h1, h1]; ring

theorem Fcnt_lin (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt ns b m M t c = Fcnt ns b m M (fun _ => 0) c + ∑ l : Fin b, t l * DlF (ns := ns) (m := m) M l c := by
  unfold Fcnt DlF
  have key : ∀ j (μ : Var b ns →₀ ℕ), gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b
      = gapQ b m j (fun _ => 0) μ * (piSl b m M j μ c : ℚ) / PP b
        + ∑ l : Fin b, t l * ((((succM b m j μ) (.Z l) : ℚ) - μ (.Z l)) * (piSl b m M j μ c : ℚ) / PP b) := by
    intro j μ
    rw [gapQ_lin j t μ, add_mul, add_div, Finset.sum_mul, Finset.sum_div]
    congr 1
    exact Finset.sum_congr rfl fun l _ => by ring
  simp only [key, Finset.sum_add_distrib]
  congr 1
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm]

end Ex

namespace Ex

/-! #### Clusters: positions, signs, the top `T`-site of a cluster -/

section clus

variable {M : Macro b} {H : High ns} {V : ℕ} {x : ℕ → ℕ}

theorem TT_pos (h : RootOk m M jmax H V x) : 1 ≤ TT m M jmax ns := by
  have := GG_gt (m := m) (jmax := jmax) (ns := ns) M (by have := h.hH.hb; omega : 3 ≤ b)
  unfold TT; exact Nat.mul_pos (by omega) (by positivity)

theorem Theta_gt (h : RootOk m M jmax H V x) : 3 * TT m M jmax ns < Theta m M jmax ns := by
  have := SwAux.wW_ge (m := m) (M := M) (jmax := jmax) (by have := h.hH.hb; omega : 7 ≤ b)
  have := Arith.PP_pos (b := b) (by have := h.hH.hb; omega)
  unfold Theta; omega

theorem macro_lt (h : RootOk m M jmax H V x) (E : HighExp ns) {j : ℕ} (hj : j ≤ 3) {μ1 μ2 : Var b ns →₀ ℕ}
    (h1 : μ1 ∈ macroSet b ns m j) (h2 : μ2 ∈ macroSet b ns m j) (hf : flt μ1 μ2) :
    mpos V x E μ1 + Theta m M jmax ns ≤ mpos V x E μ2 := by
  obtain ⟨m1, z1⟩ := mem_macroSet_props h1
  obtain ⟨m2, z2⟩ := mem_macroSet_props h2
  have hlt : mpos V x E μ1 < mpos V x E μ2 :=
    (chamber_order h.hH.hb h.hch (by have := Theta_gt h; omega) E μ1 μ2 (by omega) (by omega) m1 m2).2 hf
  have hne : μ1 ≠ μ2 := by rintro rfl; exact lt_irrefl _ hlt
  rcases Ex.macro_sep h.hch h.hsep.2.2.2.2.2.1 (hxm_of_sep h.hsep) E m1 m2 (by omega) (by omega) hne with h' | h'
  · exact h'
  · omega

theorem site_pos_lab (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {s : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) :
    mpos V x (hexp m M jmax ns η) s
        = mpos V x (hexp m M jmax ns η) (macroPart s) + mpos V x (hexp m M jmax ns η) (labelPart s) ∧
      mpos V x (hexp m M jmax ns η) (labelPart s) ≤ ldeg s * TT m M jmax ns := by
  refine ⟨Ex.mpos_split V x _ s, ?_⟩
  have hl : ldeg s ≤ 3 := by have := (site_props hj hs).1; omega
  have := (pattern_le_top h.hH η V x (Ex.isPattern_labelPart hl)).1
  rwa [SwAux.ldeg_labelPart] at this

theorem site_pos_le (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {s : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) :
    mpos V x (hexp m M jmax ns η) (macroPart s) ≤ mpos V x (hexp m M jmax ns η) s ∧
    mpos V x (hexp m M jmax ns η) s ≤ mpos V x (hexp m M jmax ns η) (macroPart s) + 3 * TT m M jmax ns := by
  obtain ⟨e, hl⟩ := site_pos_lab h η hj hs
  have hd : ldeg s ≤ 3 := by have := (site_props hj hs).1; omega
  have : ldeg s * TT m M jmax ns ≤ 3 * TT m M jmax ns := Nat.mul_le_mul_right _ hd
  omega

theorem site_lt_of_flt (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {s1 s2 : Var b ns →₀ ℕ} (hs1 : s1 ∈ siteSet b m M H j) (hs2 : s2 ∈ siteSet b m M H j)
    (hf : flt (macroPart s1) (macroPart s2)) :
    mpos V x (hexp m M jmax ns η) s1 < mpos V x (hexp m M jmax ns η) s2 := by
  have a := site_pos_le h η hj hs1
  have c := site_pos_le h η hj hs2
  have d := macro_lt h (hexp m M jmax ns η) (by omega) (SwAux.macroPart_mem hs1) (SwAux.macroPart_mem hs2) hf
  have e := Theta_gt h
  omega

theorem flt_trich {j : ℕ} (hj : j ≤ 3) {μ1 μ2 : Var b ns →₀ ℕ} (h1 : μ1 ∈ macroSet b ns m j)
    (h2 : μ2 ∈ macroSet b ns m j) : flt μ1 μ2 ∨ μ1 = μ2 ∨ flt μ2 μ1 := by
  rw [flt_iff_key, flt_iff_key]
  rcases lt_trichotomy (keyM b μ1) (keyM b μ2) with h | h | h
  · exact Or.inl h
  · right; left
    simp only [keyM, toLex_inj, Prod.mk.injEq] at h
    exact macro_key_inj hj h1 h2 h.1 h.2
  · exact Or.inr (Or.inr h)

theorem mul_neg_iff' {c g : ℚ} (hc : 0 < c) : c * g < 0 ↔ g < 0 :=
  ⟨fun h' => by by_contra hh; have : 0 ≤ g := not_lt.1 hh; nlinarith, fun h' => mul_neg_of_pos_of_neg hc h'⟩

theorem coeff_mul_Ypow (p : MvPolynomial (Var b ns) ℚ) (n : ℕ) (μ : Var b ns →₀ ℕ) :
    (p * X Var.Y ^ n).coeff μ = if n ≤ μ .Y then p.coeff (μ - Finsupp.single .Y n) else 0 := by
  rw [X_pow_eq_monomial, coeff_mul_monomial']
  simp only [mul_one, Finsupp.single_le_iff]

theorem kappa_eq_gc (M : Macro b) (j s : ℕ) (μ : Var b ns →₀ ℕ) :
    kappa b m M j s μ = (j.choose s : ℚ) * SwAux.gc m M j s μ := by
  unfold kappa SwAux.gc; rw [coeff_mul_Ypow]

/-- the sign of a numerator is the sign of `κ^{(ldeg)}` of its macro part (PROOF Lemma 6.5 (c)) -/
theorem num_sign_all (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {s : Var b ns →₀ ℕ} (hs : s ∈ siteSet b m M H j) :
    ((siteList m M jmax H η V x j).num ⟨s, hs⟩ < 0 ↔ kappa b m M j (ldeg s) (macroPart s) < 0) ∧
    ((siteList m M jmax H η V x j).num ⟨s, hs⟩ = 0 ↔ kappa b m M j (ldeg s) (macroPart s) = 0) := by
  have hj3 : j ≤ 3 := by omega
  have hb7 : 7 ≤ b := by have := h.hH.hb; omega
  have hl : ldeg s ≤ j := by have := (site_props hj hs).1; omega
  have hC : (0 : ℚ) < j.choose (ldeg s) := by exact_mod_cast Nat.choose_pos hl
  rw [kappa_eq_gc, mul_neg_iff' hC, mul_eq_zero, or_iff_right hC.ne']
  by_cases h0 : ldeg s = 0
  · have hm := SwAux.macroPart_of_ldeg_zero h0
    have hmerge : ∀ ν, s ≠ topM b m 3 + triU ν := fun ν e => by rw [e, ldeg_topM_triU] at h0; omega
    obtain ⟨⟨z, hz⟩, _⟩ := coeff_npoly_pow_int (m := m) (j := j) hb7 hj3 M H h.hH.hAtopd s
    have hnum : (siteList m M jmax H η V x j).num ⟨s, hs⟩ = z := by
      show ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff s⌋ + mergeNum b m η j s = z
      rw [hz, Int.floor_intCast, SwAux.mergeNum_zero hmerge, add_zero]
    have hg : SwAux.gc m M j (ldeg s) (macroPart s) = (npoly b m M H ^ j).coeff s := by
      rw [hm, h0, coeff_npoly_pow_macro M H h0]; unfold SwAux.gc; simp
    have hd : (0 : ℚ) < (dd b : ℚ) ^ j := by have := dd_pos (by omega : 3 ≤ b); positivity
    rw [hnum, hg]
    constructor
    · rw [← Int.cast_lt (R := ℚ), Int.cast_zero, ← hz, mul_neg_iff' hd]
    · rw [← Int.cast_inj (α := ℚ), Int.cast_zero, ← hz, mul_eq_zero, or_iff_right hd.ne']
  · by_cases hk0 : ∃ ν, s = topM b m 3 + triU ν
    · obtain ⟨ν, rfl⟩ := hk0
      have hj' : j = 3 := by have := (site_props hj hs).1; rw [ldeg_topM_triU] at this; omega
      subst hj'
      rw [macroPart_topM_triU, ldeg_topM_triU]
      have e1 : (siteList m M jmax H η V x 3).num ⟨_, hs⟩
          = (siteList m M jmax H η V x 3).num ⟨_, SwAux.k0_mem h ν⟩ := rfl
      rw [e1, SwAux.num_k0 h η ν]
      have hX := Arith.XX_pos hb7
      have hpos : 0 < 6 * XX b * aC b (H.ctype ν) + XX b * b ^ (hh b + 3 * (if η ν = true then PP b else 0)) := by
        have : 0 < XX b * b ^ (hh b + 3 * (if η ν = true then PP b else 0)) :=
          Nat.mul_pos (by omega) (by positivity)
        omega
      have hd : 0 < dd b ^ 3 := by have := dd_pos (by omega : 3 ≤ b); positivity
      have hg : SwAux.gc (ns := ns) m M 3 3 (topM b m 3) = 1 := by
        unfold SwAux.gc topM; rw [coeff_mul_Ypow]; simp
      rw [hg]
      constructor
      · constructor
        · intro hn; exfalso; have : (0 : ℤ) < ((dd b ^ 3 : ℕ) : ℤ) * ((6 * XX b * aC b (H.ctype ν)
            + XX b * b ^ (hh b + 3 * (if η ν = true then PP b else 0)) : ℕ) : ℤ) := by positivity
          omega
        · intro hn; norm_num at hn
      · constructor
        · intro hn; exfalso; have : (0 : ℤ) < ((dd b ^ 3 : ℕ) : ℤ) * ((6 * XX b * aC b (H.ctype ν)
            + XX b * b ^ (hh b + 3 * (if η ν = true then PP b else 0)) : ℕ) : ℤ) := by positivity
          omega
        · intro hn; norm_num at hn
    · exact SwAux.num_sign h η hj3 hs (by omega) (fun ν e => hk0 ⟨ν, e⟩)

/-- the `T`-site `μ' T^s` of a non-vanishing `κ^{(s)}_{μ'}` -/
theorem tsite_mem (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (_hj : j = 2 ∨ j = 3)
    {μ' : Var b ns →₀ ℕ} (hμ' : μ' ∈ macroSet b ns m j) {s : ℕ} (hs : s ≤ j) (hk : kappa b m M j s μ' ≠ 0) :
    μ' + Finsupp.single .T s ∈ siteSet b m M H j ∧ macroPart (μ' + Finsupp.single .T s) = μ' ∧
      ldeg (μ' + Finsupp.single .T s) = s ∧
      mpos V x (hexp m M jmax ns η) (μ' + Finsupp.single .T s)
        = mpos V x (hexp m M jmax ns η) μ' + s * TT m M jmax ns := by
  have hm := (mem_macroSet_props hμ').1
  have hl0 := (SwAux.ldeg_of_macroSet hμ').1
  have hmp : macroPart (μ' + Finsupp.single .T s) = μ' := by
    ext v; rw [Ex.macroPart_apply]; conv_rhs => rw [← hm]
    rw [Ex.macroPart_apply]
    cases v <;> simp [isMacroVar]
  have hld : ldeg (μ' + Finsupp.single .T s) = s := by
    rw [ldeg_add, hl0, Fm.ldeg_single_lab (by trivial)]; simp
  refine ⟨?_, hmp, hld, ?_⟩
  · rcases Nat.eq_zero_or_pos s with h0 | h0
    · subst h0; simpa using SwAux.macroSet_mem_siteSet (M := M) (H := H) hμ'
    · refine SwAux.mem_siteSet_of ?_ ?_
      · obtain ⟨a, ha, e⟩ := SwAux.coeff_eq_gc h (j := j) (s := μ' + Finsupp.single .T s) (by rw [hld]; exact hs)
        rw [e, hld, hmp]
        rw [kappa_eq_gc] at hk
        exact mul_ne_zero ha.ne' (right_ne_zero_of_mul hk)
      · intro ν e
        have := congrArg (fun f => f Var.T) e
        have hT : μ' Var.T = 0 := by
          rw [← hm, Ex.macroPart_apply]; simp [isMacroVar]
        simp [topM, triS, hT] at this
        omega
  · rw [mpos_add, Ex.mpos_single]; simp [vpos, hexp]

end clus

end Ex

/-- the inherited sign at the top of a cluster is the formal sign `sgnTop` (Lemma 6.5 (c)) -/
theorem negLe_clusterTop {M : Macro b} {H : High ns} {η : Fin ns → Bool} {V : ℕ} {x : ℕ → ℕ}
    (h : RootOk m M jmax H V x) {j : ℕ} (hj : j = 2 ∨ j = 3) {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j)
    (k : {s // s ∈ siteSet b m M H j}) (hk : macroPart k.1 = μ)
    (htop : ∀ k' : {s // s ∈ siteSet b m M H j}, macroPart k'.1 = μ →
      (siteList m M jmax H η V x j).pos k' ≤ (siteList m M jmax H η V x j).pos k) :
    (siteList m M jmax H η V x j).negLe b k = sgnTop b m M j μ ∧
      (siteList m M jmax H η V x j).up (dd b ^ j) k = upF b m M j μ := by
  have hj3 : j ≤ 3 := by omega
  have hok := (siteList_ok (η := η) h hj).1
  have hpos : ∀ l : {s // s ∈ siteSet b m M H j},
      (siteList m M jmax H η V x j).pos l = mpos V x (hexp m M jmax ns η) l.1 := fun _ => rfl
  have hldeg : ∀ l : {s // s ∈ siteSet b m M H j}, ldeg l.1 ≤ j := fun l => by
    have := (Ex.site_props hj l.2).1; omega
  have hle : ∀ l : {s // s ∈ siteSet b m M H j},
      (siteList m M jmax H η V x j).pos l ≤ (siteList m M jmax H η V x j).pos k ↔ ¬ flt μ (macroPart l.1) := by
    intro l; constructor
    · intro hl hf; rw [← hk] at hf
      have := Ex.site_lt_of_flt h η hj k.2 l.2 hf
      rw [hpos, hpos] at hl; omega
    · intro hf
      rcases Ex.flt_trich hj3 (SwAux.macroPart_mem l.2) hμ with h1 | h1 | h1
      · rw [hpos, hpos]; rw [← hk] at h1; exact (Ex.site_lt_of_flt h η hj l.2 k.2 h1).le
      · exact htop l h1
      · exact absurd h1 hf
  -- within one cluster: a site below the `T`-site of a higher label degree
  have hclus : ∀ (l : {s // s ∈ siteSet b m M H j}) (s' : ℕ),
      mpos V x (hexp m M jmax ns η) l.1
        ≤ mpos V x (hexp m M jmax ns η) (macroPart l.1) + ldeg l.1 * TT m M jmax ns ∧
      (ldeg l.1 < s' → mpos V x (hexp m M jmax ns η) l.1
        < mpos V x (hexp m M jmax ns η) (macroPart l.1) + s' * TT m M jmax ns) := by
    intro l s'
    obtain ⟨e, hl⟩ := Ex.site_pos_lab h η hj l.2
    have hT := Ex.TT_pos h
    refine ⟨by omega, fun hs => ?_⟩
    have : (ldeg l.1 + 1) * TT m M jmax ns ≤ s' * TT m M jmax ns := Nat.mul_le_mul_right _ hs
    rw [add_mul] at this; omega
  constructor
  · apply Bool.eq_iff_iff.2
    rw [negLe_iff hok, sgnTop, decide_eq_true_eq]
    constructor
    · rintro ⟨l, hl1, hl2, hl3⟩
      refine ⟨macroPart l.1, SwAux.macroPart_mem l.2, ldeg l.1, hldeg l, (hle l).1 hl1,
        (Ex.num_sign_all h η hj l.2).1.1 hl2, ?_⟩
      intro μ'' hμ'' s'' hs'' hnf hlex
      by_contra hκ
      obtain ⟨hmem, hmp, hld, hps⟩ := Ex.tsite_mem h η hj hμ'' hs'' hκ
      have h1 := (hle ⟨_, hmem⟩).2 (by rw [hmp]; exact hnf)
      have h2 : (siteList m M jmax H η V x j).pos l < (siteList m M jmax H η V x j).pos ⟨_, hmem⟩ := by
        rcases hlex with hf | ⟨e, hs⟩
        · rw [hpos, hpos]; exact Ex.site_lt_of_flt h η hj l.2 hmem (by rw [hmp]; exact hf)
        · rw [hpos, hpos, hps, e]; exact (hclus l s'').2 hs
      have h3 := hl3 ⟨_, hmem⟩ h2 h1
      have h4 := (Ex.num_sign_all h η hj hmem).2.1 h3
      rw [hmp, hld] at h4
      exact hκ h4
    · rintro ⟨μ', hμ', s, hs, hnf, hneg, hmax⟩
      obtain ⟨hmem, hmp, hld, hps⟩ := Ex.tsite_mem h η hj hμ' hs hneg.ne
      refine ⟨⟨_, hmem⟩, (hle _).2 (by rw [hmp]; exact hnf), ?_, ?_⟩
      · have := (Ex.num_sign_all h η hj hmem).1.2; rw [hmp, hld] at this; exact this hneg
      · intro l' h1 h2
        by_contra hne
        have hκ : kappa b m M j (ldeg l'.1) (macroPart l'.1) ≠ 0 :=
          fun e => hne ((Ex.num_sign_all h η hj l'.2).2.2 e)
        refine hκ (hmax _ (SwAux.macroPart_mem l'.2) _ (hldeg l') ((hle l').1 h2) ?_)
        rw [hpos, hpos, hps] at h1
        rcases Ex.flt_trich hj3 hμ' (SwAux.macroPart_mem l'.2) with h3 | h3 | h3
        · exact Or.inl h3
        · right; refine ⟨h3.symm, ?_⟩
          by_contra hs'; replace hs' := not_lt.1 hs'
          have := (hclus l' s).1
          have : ldeg l'.1 * TT m M jmax ns ≤ s * TT m M jmax ns := Nat.mul_le_mul_right _ hs'
          rw [← h3] at *; omega
        · exfalso
          have := Ex.site_lt_of_flt (η := η) h hj l'.2 hmem (by rw [hmp]; exact h3)
          rw [hps] at this; omega
  · -- the upper fraction: label sites are `≡ 0 (mod d^j)`, the label-free sites above `k` are the macro
    -- monomials above `μ`
    have hD : (((dd b ^ j : ℕ) : ℤ)) = (dd b : ℤ) ^ j := by push_cast; rfl
    have hmerge : ∀ s : Var b ns →₀ ℕ, ldeg s = 0 → ∀ ν, s ≠ topM b m 3 + triU ν :=
      fun s h0 ν e => by rw [e, ldeg_topM_triU] at h0; omega
    unfold Sites.up upF
    rw [hD]
    congr 1
    rw [← Finset.sum_filter_add_sum_filter_not ((siteList m M jmax H η V x j).above k)
      (fun l => ldeg l.1 = 0)]
    obtain ⟨c, hc⟩ : (dd b : ℤ) ^ j ∣ ∑ l ∈ ((siteList m M jmax H η V x j).above k).filter
        (fun l => ¬ ldeg l.1 = 0), (siteList m M jmax H η V x j).num l :=
      Finset.dvd_sum fun l hl => SwAux.num_dvd h η hj3 l.2 (by have := (Finset.mem_filter.1 hl).2; omega)
    rw [hc, Int.add_mul_emod_self_left]
    congr 1
    refine Finset.sum_bij' (fun l _ => l.1)
      (fun μ' hμ' => ⟨μ', SwAux.macroSet_mem_siteSet (Finset.mem_filter.1 hμ').1⟩) ?_ ?_ ?_ ?_ ?_
    · intro l hl
      obtain ⟨hab, h0⟩ := Finset.mem_filter.1 hl
      have hlt : (siteList m M jmax H η V x j).pos k < (siteList m M jmax H η V x j).pos l := by
        simpa [Sites.above] using hab
      have hm := SwAux.macroPart_of_ldeg_zero h0
      refine Finset.mem_filter.2 ⟨hm ▸ SwAux.macroPart_mem l.2, ?_⟩
      have := mt (hle l).2 (not_le.2 hlt)
      rw [hm] at this; exact not_not.1 this
    · intro μ' hμ'
      obtain ⟨hμ'm, hf⟩ := Finset.mem_filter.1 hμ'
      refine Finset.mem_filter.2 ⟨?_, (SwAux.ldeg_of_macroSet hμ'm).1⟩
      simp only [Sites.above, Finset.mem_filter, Finset.mem_univ, true_and]
      by_contra hn
      have := (hle ⟨μ', SwAux.macroSet_mem_siteSet hμ'm⟩).1 (not_lt.1 hn)
      rw [SwAux.macroPart_of_ldeg_zero (SwAux.ldeg_of_macroSet hμ'm).1] at this
      exact this hf
    · intro l _; rfl
    · intro μ' _; rfl
    · intro l hl
      have h0 := (Finset.mem_filter.1 hl).2
      show ⌊(dd b : ℚ) ^ j * (npoly b m M H ^ j).coeff l.1⌋ + mergeNum b m η j l.1 = _
      rw [coeff_npoly_pow_macro M H h0, SwAux.mergeNum_zero (hmerge _ h0), add_zero]

/-- `F` is independent of the number of switches (renaming of variables) -/
theorem Fcnt_ns (M : Macro b) (t : ℕ → ℚ) (c : ℕ) : Fcnt ns b m M t c = Fcnt 0 b m M t c := by
  unfold Fcnt
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj3 : j ≤ 3 := by simp only [Finset.mem_insert, Finset.mem_singleton] at hj; omega
  rw [Ex.macroSet_map (ns := ns), ← Ex.Rn_topM (ns := ns) (m := m) j]
  rw [show Ex.Rn b ns (topM b m j) = (⟨Ex.Rn b ns, Ex.Rn_inj b ns⟩ : (Var b 0 →₀ ℕ) ↪ (Var b ns →₀ ℕ)) (topM b m j)
    from rfl, ← Finset.map_erase, Finset.sum_map]
  refine Finset.sum_congr rfl fun μ _ => ?_
  simp only [Function.Embedding.coeFn_mk, Ex.gapQ_Rn hj3, Ex.piSl_Rn]


/-- the coordinate sum of `F` -/
theorem Fcnt_sum {M : Macro b} (hb : 20 ≤ b) (hm : 8 ≤ m) (t : ℕ → ℚ) :
    ∑ c ∈ range b, Fcnt ns b m M t c = 5 * (m + 1) := by
  have hP : (0 : ℚ) < PP b := by exact_mod_cast Arith.PP_pos (by omega)
  have hπ : ∀ j (μ : Var b ns →₀ ℕ), ∑ c ∈ range b, (piSl b m M j μ c : ℚ) = PP b := by
    intro j μ
    unfold piSl
    have hD : 1 ≤ dd b ^ j := Nat.one_le_pow _ _ (dd_pos (by omega))
    have hf : upF b m M j μ < dd b ^ j := by
      unfold upF
      have hD' : (0 : ℤ) < (dd b : ℤ) ^ j := by exact_mod_cast hD
      have h1 := Int.emod_nonneg (∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
        ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) hD'.ne'
      have h2 := Int.emod_lt_of_pos (∑ μ' ∈ (macroSet b ns m j).filter (fun μ' => flt μ μ'),
        ⌊(dd b : ℚ) ^ j * (n0poly (ns := ns) b m M ^ j).coeff μ'⌋) hD'
      have e : ((dd b ^ j : ℕ) : ℤ) = (dd b : ℤ) ^ j := by push_cast; rfl
      omega
    exact_mod_cast sum_perVec (by omega) hD hf _
  unfold Fcnt
  rw [Finset.sum_comm]
  have e : ∀ j ∈ ({2, 3} : Finset ℕ), ∑ c ∈ range b, ∑ μ ∈ (macroSet b ns m j).erase (topM b m j),
      gapQ b m j t μ * (piSl b m M j μ c : ℚ) / PP b = j * (m + 1) := by
    intro j hj
    have hj' : j = 2 ∨ j = 3 := by simpa using hj
    rw [Finset.sum_comm, ← Ex.sum_gapQ (by omega) (by omega) t]
    refine Finset.sum_congr rfl fun μ _ => ?_
    rw [← Finset.sum_div, ← Finset.mul_sum, hπ, mul_div_assoc, div_self hP.ne', mul_one]
  rw [Finset.sum_congr rfl e, Finset.sum_pair (by norm_num)]
  push_cast; ring


namespace Ex

/-! #### Two chamber points: same order, the count moves by the macro gaps (Lemma 7.2) -/

section next

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem nextPos_of {S : Sites ι} {k nk : ι} (h1 : S.pos k < S.pos nk)
    (h2 : ∀ l, S.pos k < S.pos l → S.pos nk ≤ S.pos l) : S.nextPos k = S.pos nk := by
  have hn : (S.above k).Nonempty := ⟨nk, by simp [Sites.above, h1]⟩
  unfold Sites.nextPos; rw [dif_pos hn]
  refine le_antisymm (Finset.min'_le _ _ (Finset.mem_image_of_mem _ (by simp [Sites.above, h1]))) ?_
  refine Finset.le_min' _ _ _ fun y hy => ?_
  obtain ⟨l, hl, rfl⟩ := Finset.mem_image.1 hy
  exact h2 l (by simpa [Sites.above] using hl)

theorem next_site {S : Sites ι} {k t : ι} (htop : S.IsTop t) (hinj : Function.Injective S.pos) (hk : k ≠ t) :
    ∃ nk, S.pos k < S.pos nk ∧ S.nextPos k = S.pos nk ∧ ∀ l, S.pos k < S.pos l → S.pos nk ≤ S.pos l := by
  have hkt : S.pos k < S.pos t := lt_of_le_of_ne (htop k) fun e => hk (hinj e)
  have hn : (univ.filter fun l => S.pos k < S.pos l).Nonempty := ⟨t, by simp [hkt]⟩
  obtain ⟨nk, hnk, hmin⟩ := (univ.filter fun l => S.pos k < S.pos l).exists_min_image S.pos hn
  have h1 : S.pos k < S.pos nk := by simpa using hnk
  have h2 : ∀ l, S.pos k < S.pos l → S.pos nk ≤ S.pos l := fun l hl => hmin l (by simp [hl])
  exact ⟨nk, h1, nextPos_of h1 h2, h2⟩

end next

theorem cast_gap {a c w P : ℕ} (ha : P ∣ a) (hc : P ∣ c) (hw : P ∣ w) (hP : 1 ≤ P) (h : a + w ≤ c) :
    ((((c - a) - w) / P : ℕ) : ℚ) = ((c : ℚ) - a - w) / P := by
  have hd : P ∣ (c - a) - w := Nat.dvd_sub (Nat.dvd_sub hc ha) hw
  rw [Nat.cast_div hd (by positivity), Nat.cast_sub (by omega), Nat.cast_sub (by omega)]

theorem macroPart_add_T {μ' : Var b ns →₀ ℕ} (hm : macroPart μ' = μ') (s : ℕ) :
    macroPart (μ' + Finsupp.single .T s) = μ' := by
  ext v; rw [Ex.macroPart_apply]; conv_rhs => rw [← hm]
  rw [Ex.macroPart_apply]
  cases v <;> simp [isMacroVar]

theorem macroPart_topSite (j : ℕ) : macroPart (topSite b m ns j) = topM b m j := by
  unfold topSite
  exact macroPart_add_T (mem_macroSet_props (topM_mem (b := b) (ns := ns) (m := m) j)).1 j

theorem succM_mem {j : ℕ} {μ : Var b ns →₀ ℕ} (hμ : μ ∈ macroSet b ns m j) : succM b m j μ ∈ macroSet b ns m j := by
  unfold succM
  split_ifs with hn
  · exact (Finset.mem_filter.1 (Classical.choose_spec (((macroSet b ns m j).filter
      (fun μ' => flt μ μ')).exists_min_image (fun μ' => toLex (μ' .Y, tsum b μ')) hn)).1).1
  · exact hμ

/-- `V · gap(x/V)` is the distance of the two macro positions -/
theorem V_gapQ {j : ℕ} (E : HighExp ns) {V : ℕ} (hV : 0 < V) (x : ℕ → ℕ) {μ : Var b ns →₀ ℕ}
    (hμ : μ ∈ macroSet b ns m j) :
    (V : ℚ) * gapQ b m j (fun l => (x l : ℚ) / V) μ
      = (mpos V x E (succM b m j μ) : ℚ) - mpos V x E μ := by
  have hV' : (V : ℚ) ≠ 0 := by exact_mod_cast hV.ne'
  rw [Ex.mpos_macro V x E (mem_macroSet_props (succM_mem hμ)).1, Ex.mpos_macro V x E (mem_macroSet_props hμ).1]
  unfold gapQ tsumAt
  push_cast
  simp only [mul_div_assoc', ← Finset.sum_div]
  field_simp
  ring

section pts

variable {M : Macro b} {H : High ns} {V V' : ℕ} {x x' : ℕ → ℕ}

theorem lab_indep (E : HighExp ns) (s : Var b ns →₀ ℕ) :
    mpos V x E (labelPart s) = mpos V' x' E (labelPart s) := by
  unfold mpos Finsupp.sum
  refine Finset.sum_congr rfl fun v hv => ?_
  rw [Finsupp.mem_support_iff, Ex.labelPart_apply, Ex.macroPart_apply] at hv
  cases v <;> simp_all [vpos, isMacroVar]

theorem hord_pts (h : RootOk m M jmax H V x) (h' : RootOk m M jmax H V' x') (η : Fin ns → Bool) {j : ℕ}
    (hj : j = 2 ∨ j = 3) (k l : {s // s ∈ siteSet b m M H j}) :
    (siteList m M jmax H η V x j).pos k < (siteList m M jmax H η V x j).pos l ↔
      (siteList m M jmax H η V' x' j).pos k < (siteList m M jmax H η V' x' j).pos l := by
  show mpos V x _ k.1 < mpos V x _ l.1 ↔ mpos V' x' _ k.1 < mpos V' x' _ l.1
  rcases flt_trich (by omega) (SwAux.macroPart_mem k.2) (SwAux.macroPart_mem l.2) with h1 | h1 | h1
  · exact iff_of_true (site_lt_of_flt h η hj k.2 l.2 h1) (site_lt_of_flt h' η hj k.2 l.2 h1)
  · rw [Ex.mpos_split V x _ k.1, Ex.mpos_split V x _ l.1, Ex.mpos_split V' x' _ k.1, Ex.mpos_split V' x' _ l.1,
      lab_indep (V := V) (x := x) (V' := V') (x' := x') _ k.1, lab_indep (V := V) (x := x) (V' := V') (x' := x') _ l.1, h1]
    omega
  · exact iff_of_false (not_lt.2 (site_lt_of_flt h η hj l.2 k.2 h1).le)
      (not_lt.2 (site_lt_of_flt h' η hj l.2 k.2 h1).le)

/-- the next site above a cluster top lies in the cluster of the formal successor -/
theorem succ_of_next (h : RootOk m M jmax H V x) (η : Fin ns → Bool) {j : ℕ} (hj : j = 2 ∨ j = 3)
    {k nk : {s // s ∈ siteSet b m M H j}}
    (hct : ∀ l : {s // s ∈ siteSet b m M H j}, macroPart l.1 = macroPart k.1 →
      (siteList m M jmax H η V x j).pos l ≤ (siteList m M jmax H η V x j).pos k)
    (h1 : (siteList m M jmax H η V x j).pos k < (siteList m M jmax H η V x j).pos nk)
    (h3 : ∀ l, (siteList m M jmax H η V x j).pos k < (siteList m M jmax H η V x j).pos l →
      (siteList m M jmax H η V x j).pos nk ≤ (siteList m M jmax H η V x j).pos l) :
    macroPart nk.1 = succM b m j (macroPart k.1) := by
  have hj3 : j ≤ 3 := by omega
  have hk := SwAux.macroPart_mem k.2
  have hn := SwAux.macroPart_mem nk.2
  have hf : flt (macroPart k.1) (macroPart nk.1) := by
    rcases flt_trich hj3 hk hn with e | e | e
    · exact e
    · exact absurd (hct nk e.symm) (not_le.2 h1)
    · exact absurd (site_lt_of_flt h η hj nk.2 k.2 e) (not_lt.2 h1.le)
  have hmin : ∀ y ∈ macroSet b ns m j, keyM b (macroPart k.1) < keyM b y →
      keyM b (macroPart nk.1) ≤ keyM b y := by
    intro y hy hky
    by_contra hc
    rw [not_le, ← flt_iff_key] at hc
    have hy' := SwAux.macroSet_mem_siteSet (M := M) (H := H) hy
    have hmy := (mem_macroSet_props hy).1
    have a1 := site_lt_of_flt (η := η) h hj k.2 hy' (by rw [hmy, flt_iff_key]; exact hky)
    have a2 := h3 ⟨y, hy'⟩ a1
    have a3 := site_lt_of_flt (η := η) h hj hy' nk.2 (by rw [hmy]; exact hc)
    exact absurd a2 (not_le.2 a3)
  have hr : ∀ a ∈ macroSet b ns m j, ∀ c ∈ macroSet b ns m j, flt a c ↔ keyM b a < keyM b c :=
    fun a _ c _ => flt_iff_key a c
  obtain ⟨s1, s2, s3⟩ := scc_spec hr hk ⟨_, hn, (flt_iff_key _ _).1 hf⟩
  rw [succM_eq_scc]
  have e1 := s3 _ hn ((flt_iff_key _ _).1 hf)
  have e2 := hmin _ s1 s2
  have e3 := le_antisymm e2 e1
  simp only [keyM, toLex_inj, Prod.mk.injEq] at e3
  exact macro_key_inj hj3 hn s1 e3.1 e3.2

end pts

section move

variable {M : Macro b} {H : High ns} {V V' : ℕ} {x x' : ℕ → ℕ}

theorem dpos (η : Fin ns → Bool) (s : Var b ns →₀ ℕ) :
    (mpos V' x' (hexp m M jmax ns η) s : ℚ) - mpos V x (hexp m M jmax ns η) s
      = (mpos V' x' (hexp m M jmax ns η) (macroPart s) : ℚ) - mpos V x (hexp m M jmax ns η) (macroPart s) := by
  rw [Ex.mpos_split V x _ s, Ex.mpos_split V' x' _ s, lab_indep (V := V) (x := x) (V' := V') (x' := x') _ s]
  push_cast; ring

/-- the macro sum `Σ_{μ ≠ top} (pos(succ μ) − pos μ) · π_μ / P` of one power at one point -/
noncomputable def Agap (M : Macro b) (η : Fin ns → Bool) (V : ℕ) (x : ℕ → ℕ) (j c : ℕ) : ℚ :=
  ∑ μ ∈ (macroSet b ns m j).erase (topM b m j),
    ((mpos V x (hexp m M jmax ns η) (succM b m j μ) : ℚ) - mpos V x (hexp m M jmax ns η) μ)
      * (piSl b m M j μ c : ℚ) / PP b

/-- **the count of one power moves by the macro gaps** (Lemma 7.2, by `count_formula` at both points) -/
theorem count_pow_move (h : RootOk m M jmax H V x) (h' : RootOk m M jmax H V' x') (η : Fin ns → Bool) {j : ℕ}
    (hj : j = 2 ∨ j = 3) (c : ℕ) :
    ((Nat.digits b (nR m M jmax H η V' x' ^ j)).count c : ℚ) - (Nat.digits b (nR m M jmax H η V x ^ j)).count c
      = Agap (m := m) (jmax := jmax) M η V' x' j c - Agap (m := m) (jmax := jmax) M η V x j c := by
  have hj3 : j ≤ 3 := by omega
  obtain ⟨hok, htop, hU, -⟩ := siteList_ok (η := η) h hj
  obtain ⟨hok', htop', hU', -⟩ := siteList_ok (η := η) h' hj
  have hord : ∀ k l, (siteList m M jmax H η V x j).pos k < (siteList m M jmax H η V x j).pos l ↔
      (siteList m M jmax H η V' x' j).pos k < (siteList m M jmax H η V' x' j).pos l := hord_pts h h' η hj
  set S := siteList m M jmax H η V x j with hS
  set S' := siteList m M jmax H η V' x' j with hS'
  set t : {s // s ∈ siteSet b m M H j} := ⟨topSite b m ns j, topSite_mem h.hH.hAtop1 hj⟩ with ht
  have hle : ∀ k l, S'.pos k ≤ S'.pos l ↔ S.pos k ≤ S.pos l := fun k l => by
    rw [← not_lt, ← not_lt, hord]
  have hnum : S'.num = S.num := rfl
  have habove : ∀ k, S'.above k = S.above k := fun k => by
    ext l; simp only [Sites.above, mem_filter, mem_univ, true_and]; exact (hord k l).symm
  have hup : ∀ k, S'.up (dd b ^ j) k = S.up (dd b ^ j) k := fun k => by unfold Sites.up; rw [habove, hnum]
  have hneLe : ∀ k, S'.negLe b k = S.negLe b k := fun k => by
    apply Bool.eq_iff_iff.2
    rw [negLe_iff hok', negLe_iff hok, hnum]
    simp only [hle, ← hord]
  have hneLt : ∀ k, S'.negLt b k = S.negLt b k := fun k => by
    apply Bool.eq_iff_iff.2
    rw [negLt_iff hok', negLt_iff hok, hnum]
    simp only [← hord]
  have cf := count_formula hok htop c
  have cf' := count_formula hok' htop' c
  rw [hU] at cf; rw [hU'] at cf'
  simp only [hup, hneLe, hneLt] at cf'
  have cfq := congrArg (Nat.cast : ℕ → ℚ) cf
  have cfq' := congrArg (Nat.cast : ℕ → ℚ) cf'
  push_cast at cfq cfq'
  -- the per-site difference
  set F : (Var b ns →₀ ℕ) → ℚ := fun μ =>
    ((((mpos V' x' (hexp m M jmax ns η) (succM b m j μ) : ℚ) - mpos V' x' (hexp m M jmax ns η) μ)
      - ((mpos V x (hexp m M jmax ns η) (succM b m j μ) : ℚ) - mpos V x (hexp m M jmax ns η) μ))
      * (piSl b m M j μ c : ℚ) / PP b) with hF
  have hP1 := hok.hP
  have hPq : (0 : ℚ) < PP b := by exact_mod_cast hP1
  have hterm : ∀ k ∈ univ.erase t,
      ((((S'.gap k - wW m M jmax) / PP b : ℕ) : ℚ) - (((S.gap k - wW m M jmax) / PP b : ℕ) : ℚ))
        * (perVec b (dd b ^ j) (PP b) (S.up (dd b ^ j) k) (S.negLe b k) c : ℚ)
      = if (∀ l : {s // s ∈ siteSet b m M H j}, macroPart l.1 = macroPart k.1 → S.pos l ≤ S.pos k)
        then F (macroPart k.1) else 0 := by
    intro k hk
    have hkt := (Finset.mem_erase.1 hk).1
    obtain ⟨nk, h1, h2, h3⟩ := next_site htop.isTop hok.inj hkt
    have h2' : S'.nextPos k = S'.pos nk := by
      refine nextPos_of ((hord k nk).1 h1) fun l hl => ?_
      have := h3 l ((hord k l).2 hl)
      rcases this.eq_or_lt with e | e
      · rw [hok.inj e]
      · exact ((hord nk l).1 e).le
    have g1 : S.gap k = S.pos nk - S.pos k := by unfold Sites.gap; rw [h2]
    have g2 : S'.gap k = S'.pos nk - S'.pos k := by unfold Sites.gap; rw [h2']
    rw [g1, g2, cast_gap (hok'.mulP k) (hok'.mulP nk) hok'.hPw hP1 (hok'.sep k nk ((hord k nk).1 h1)),
      cast_gap (hok.mulP k) (hok.mulP nk) hok.hPw hP1 (hok.sep k nk h1)]
    have d1 := dpos (V := V) (x := x) (V' := V') (x' := x') (m := m) (M := M) (jmax := jmax) η nk.1
    have d2 := dpos (V := V) (x := x) (V' := V') (x' := x') (m := m) (M := M) (jmax := jmax) η k.1
    have e : ((S'.pos nk : ℚ) - S'.pos k - wW m M jmax) / PP b - ((S.pos nk : ℚ) - S.pos k - wW m M jmax) / PP b
        = (((mpos V' x' (hexp m M jmax ns η) (macroPart nk.1) : ℚ) - mpos V x (hexp m M jmax ns η) (macroPart nk.1))
          - ((mpos V' x' (hexp m M jmax ns η) (macroPart k.1) : ℚ) - mpos V x (hexp m M jmax ns η) (macroPart k.1)))
          / PP b := by
      have p1 : (S'.pos nk : ℚ) = mpos V' x' (hexp m M jmax ns η) nk.1 := rfl
      have p2 : (S'.pos k : ℚ) = mpos V' x' (hexp m M jmax ns η) k.1 := rfl
      have p3 : (S.pos nk : ℚ) = mpos V x (hexp m M jmax ns η) nk.1 := rfl
      have p4 : (S.pos k : ℚ) = mpos V x (hexp m M jmax ns η) k.1 := rfl
      rw [p1, p2, p3, p4, div_sub_div_same]; congr 1; linarith [d1, d2]
    rw [e]
    split_ifs with hct
    · have hsucc := succ_of_next h η hj hct h1 h3
      obtain ⟨hneg, hupF⟩ := negLe_clusterTop h hj (SwAux.macroPart_mem k.2) k rfl hct
      rw [hsucc, hneg, hupF, hF]
      simp only [piSl]
      ring
    · simp only [not_forall, not_le, exists_prop] at hct
      obtain ⟨l, hl, hkl⟩ := hct
      have hmn : macroPart nk.1 = macroPart k.1 := by
        rcases (h3 l hkl).eq_or_lt with e | e
        · rw [hok.inj e, hl]
        · exact SwAux.same_macro_between h η hj k.2 l.2 nk.2 hl h1 e
      rw [hmn]; ring
  have hsum : ∑ k ∈ univ.erase t, ((((S'.gap k - wW m M jmax) / PP b : ℕ) : ℚ)
        - (((S.gap k - wW m M jmax) / PP b : ℕ) : ℚ))
        * (perVec b (dd b ^ j) (PP b) (S.up (dd b ^ j) k) (S.negLe b k) c : ℚ)
      = ∑ μ ∈ (macroSet b ns m j).erase (topM b m j), F μ := by
    rw [Finset.sum_congr rfl hterm, ← Finset.sum_filter]
    have hmt : macroPart t.1 = topM b m j := macroPart_topSite j
    refine Finset.sum_bij (fun k _ => macroPart k.1) ?_ ?_ ?_ (fun _ _ => rfl)
    · intro k hk
      obtain ⟨hk1, hct⟩ := Finset.mem_filter.1 hk
      refine Finset.mem_erase.2 ⟨fun e => ?_, SwAux.macroPart_mem k.2⟩
      have a1 := hct t (by rw [hmt, e])
      have a2 := htop.isTop k
      exact (Finset.mem_erase.1 hk1).1 (hok.inj (le_antisymm a2 a1))
    · intro k1 hk1 k2 hk2 e
      have a1 := (Finset.mem_filter.1 hk1).2 k2 e.symm
      have a2 := (Finset.mem_filter.1 hk2).2 k1 e
      exact hok.inj (le_antisymm a2 a1)
    · intro μ hμ
      obtain ⟨hμt, hμm⟩ := Finset.mem_erase.1 hμ
      have hmμ := (mem_macroSet_props hμm).1
      have hne : (univ.filter fun l : {s // s ∈ siteSet b m M H j} => macroPart l.1 = μ).Nonempty :=
        ⟨⟨μ, SwAux.macroSet_mem_siteSet hμm⟩, by simp [hmμ]⟩
      obtain ⟨k, hk, hkmax⟩ := (univ.filter fun l : {s // s ∈ siteSet b m M H j} => macroPart l.1 = μ).exists_max_image
        S.pos hne
      have hkμ : macroPart k.1 = μ := by simpa using hk
      refine ⟨k, Finset.mem_filter.2 ⟨Finset.mem_erase.2 ⟨fun e => ?_, Finset.mem_univ _⟩, fun l hl => ?_⟩, hkμ⟩
      · rw [e, hmt] at hkμ; exact hμt hkμ.symm
      · exact hkmax l (by simp [hl, hkμ])
  have hA : Agap (m := m) (jmax := jmax) M η V' x' j c - Agap (m := m) (jmax := jmax) M η V x j c
      = ∑ μ ∈ (macroSet b ns m j).erase (topM b m j), F μ := by
    unfold Agap; rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun μ _ => ?_
    rw [hF]; ring
  rw [hnum] at cfq'
  rw [hA, ← hsum]
  simp only [sub_mul, Finset.sum_sub_distrib]
  linarith [cfq, cfq']

end move

theorem G_indep {M : Macro b} {H : High ns} {V V' : ℕ} {x x' : ℕ → ℕ} (h : RootOk m M jmax H V x)
    (h' : RootOk m M jmax H V' x') (η : Fin ns → Bool) (c : ℕ) :
    (KNice5.cnt b (nR m M jmax H η V' x') c : ℚ) - V' * Fcnt ns b m M (fun j => (x' j : ℚ) / V') c
      = (KNice5.cnt b (nR m M jmax H η V x) c : ℚ) - V * Fcnt ns b m M (fun j => (x j : ℚ) / V) c := by
  have hVF : ∀ {V : ℕ} {x : ℕ → ℕ}, 0 < V → (V : ℚ) * Fcnt ns b m M (fun j => (x j : ℚ) / V) c
      = Agap (m := m) (jmax := jmax) M η V x 2 c + Agap (m := m) (jmax := jmax) M η V x 3 c := by
    intro V x hV
    unfold Fcnt Agap
    rw [Finset.mul_sum, Finset.sum_pair (by norm_num)]
    congr 1 <;>
    · rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun μ hμ => ?_
      rw [← V_gapQ (hexp m M jmax ns η) hV x (Finset.mem_erase.1 hμ).2]
      ring
  rw [KNice5.cnt_eq, KNice5.cnt_eq, hVF h'.hch.1, hVF h.hch.1]
  push_cast
  have e2 := count_pow_move h h' η (j := 2) (Or.inl rfl) c
  have e3 := count_pow_move h h' η (j := 3) (Or.inr rfl) c
  linarith

end Ex

/-- **Lemma 7.2 (exact affine formula)**: on the chamber, the count vector is `V · F(x/V) + E`, with `E`
depending on the macro data, the high part and the setting, not on `(V, x)` -/
theorem count_affine {M : Macro b} {H : High ns} (hb : 20 ≤ b) (hm : 8 ≤ m) (hM : MacroBounds b m M)
    (hH : HighOk b m M jmax ns H) (η : Fin ns → Bool) :
    ∃ E : ℕ → ℚ, (∑ c ∈ range b, E c
        = 5 * TT m M jmax ns + Niceness.len b (H.Atop ^ 2) + Niceness.len b (H.Atop ^ 3)) ∧
      ∀ V x, Chamber b (PP b) (Theta m M jmax ns) V x → (∀ j < b, 0 < x j) →
        ∀ c, (KNice5.cnt b (nR m M jmax H η V x) c : ℚ) = V * Fcnt ns b m M (fun j => (x j : ℚ) / V) c + E c := by
  by_cases hex : ∃ V x, Chamber b (PP b) (Theta m M jmax ns) V x ∧ ∀ j < b, 0 < x j
  · obtain ⟨V0, x0, hch0, hx0⟩ := hex
    have h0 : RootOk m M jmax H V0 x0 := ⟨hm, hM, hH, chamber_sep hb hch0 hx0, hch0⟩
    refine ⟨fun c => (KNice5.cnt b (nR m M jmax H η V0 x0) c : ℚ)
      - V0 * Fcnt ns b m M (fun j => (x0 j : ℚ) / V0) c, ?_, ?_⟩
    · rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Fcnt_sum hb hm]
      have hs := KNice5.sum_cnt (n := nR m M jmax H η V0 x0) (by omega : 2 ≤ b)
      rw [Fin.sum_univ_eq_sum_range (fun c => KNice5.cnt b (nR m M jmax H η V0 x0) c)] at hs
      have hl := len_nR (η := η) h0
      have hq : (∑ c ∈ range b, (KNice5.cnt b (nR m M jmax H η V0 x0) c : ℚ))
          = ((Niceness.len b (nR m M jmax H η V0 x0 ^ 2) + Niceness.len b (nR m M jmax H η V0 x0 ^ 3) : ℕ) : ℚ) := by
        exact_mod_cast hs
      rw [hq, hl]; push_cast; ring
    · intro V x hch hx c
      have h1 : RootOk m M jmax H V x := ⟨hm, hM, hH, chamber_sep hb hch hx, hch⟩
      have := Ex.G_indep h0 h1 η c
      linarith
  · refine ⟨fun c => if c = 0 then (5 * (TT m M jmax ns : ℚ) + (Niceness.len b (H.Atop ^ 2) : ℚ)
      + (Niceness.len b (H.Atop ^ 3) : ℚ)) else 0, ?_, ?_⟩
    · rw [Finset.sum_ite_eq' (range b) 0]
      simp [show 0 < b by omega]
    · intro V x hch hx; exact absurd ⟨V, x, hch, hx⟩ hex

/-- `F` is affine: `F(t) = α + Σ_j t_j β_j` with `α = F(0)`, `β_j = F(e_j) − F(0)` -/
noncomputable def alphaF (M : Macro b) (c : ℕ) : ℚ := Fcnt 0 b m M (fun _ => 0) c

noncomputable def betaF (M : Macro b) (j c : ℕ) : ℚ :=
  Fcnt 0 b m M (fun i => if i = j then 1 else 0) c - Fcnt 0 b m M (fun _ => 0) c

theorem Fcnt_affine (M : Macro b) (t : ℕ → ℚ) (c : ℕ) :
    Fcnt 0 b m M t c = alphaF (m := m) M c + ∑ j ∈ range b, t j * betaF (m := m) M j c := by
  rw [Ex.Fcnt_lin, alphaF]
  congr 1
  have hbeta : ∀ j (hj : j < b), betaF (m := m) M j c = Ex.DlF (ns := 0) (m := m) M ⟨j, hj⟩ c := by
    intro j hj
    rw [betaF, Ex.Fcnt_lin (t := fun i => if i = j then 1 else 0), add_sub_cancel_left]
    rw [Finset.sum_eq_single ⟨j, hj⟩]
    · simp
    · intro l _ hl
      have : (l : ℕ) ≠ j := fun h => hl (Fin.ext h)
      simp [this]
    · simp
  rw [← Fin.sum_univ_eq_sum_range (fun j => t j * betaF (m := m) M j c)]
  exact Finset.sum_congr rfl fun l _ => by rw [hbeta l l.2]


end Conj5
