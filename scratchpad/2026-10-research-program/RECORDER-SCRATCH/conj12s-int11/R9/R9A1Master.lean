import R9Defs
import R8NMaster
import R8NTent
import R8NMasterFinal

/-!
# Round 9, leg L1: A1 `masterTL`, A2 `master_agg` (`R9A1Master`)

A1 is track N's `master_alias_H` (`R8NMaster`, builder A) at `g = gN m x = 1` (a unit `x`), with group T supplied
from `R8NTent` (`alias_sum`, `Ycoef_hasSum`, `xw_evenW`). A2 aggregates A1: the origin's aliases `s ≠ 0` are paid
in full (`nmFq ≤ 1`, T1 at `i = 0`: `w(Y₀ − a²)`), every other mode by Lemma C (`nm_mode_bound`, read through the
exact `nm_mode_alias`) and T1 per `(i, j)`.

Rule 3: the expansion of SL (6), `F12S.R8.NMExpansion`, is still open (track N); both theorems take it as the
explicit hypothesis `hE` and are named `masterTL_H`, `master_agg_H`. After `hE` their types are the frozen ones of
`sketch/round9/R9Layer.lean`, verbatim. Once a supplier `nm_expansion : NMExpansion` exists:
`masterTL := masterTL_H nm_expansion`, `master_agg := master_agg_H nm_expansion`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- a unit has `gN m x = 1` -/
theorem l1_gN_one {m x : ℕ} (hco : Nat.Coprime x m) : gN m x = 1 := by
  unfold gN
  exact (Nat.Coprime.pow_left 2 hco).symm

/-- `fejQ` with the linear coefficient `γ·(k₀ + 1/m)` is track N's `nmFq` -/
theorem l1_fejQ_eq (m T : ℕ) (k₀ : ℤ) (γ : ℝ) :
    fejQ T γ (γ * ((k₀ : ℝ) + 1 / (m : ℝ))) = nmFq m T k₀ γ := by
  unfold fejQ nmFq
  refine congrArg (fun z : ℂ => ‖z‖) (congrArg (fun z : ℂ => (1 / ((T : ℂ) ^ 2)) * z)
    (Finset.sum_congr rfl fun v _ => ?_))
  push_cast
  ring_nf

set_option maxHeartbeats 1000000 in
/-- A1 `masterTL` with the expansion of SL (6) as the explicit hypothesis `hE` (rule 3) -/
theorem masterTL_H (hE : NMExpansion)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      w * a ^ 2 ≤
        (∑' s : ℤ, if s = 0 then 0 else
          w * Hs a s * Hs a (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            let ξ : ℝ := ij.2 * R / m + s
            |F12S.R6.coef w h ij.2| * Hs a ξ * Hs a (ij.1 - ξ) *
              fejQ (Tw m) ((ξ + ij.1 / m) * (x : ℝ) ^ 3) ((ξ + ij.1 / m) * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ))) := by
  have hg1 := l1_gN_one hco
  have hw1 : w + h < 1 := by linarith
  have harc' : w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000) := by
    rw [hg1]; push_cast; linarith
  obtain ⟨R, hR, k₀, hmain⟩ := master_alias_H hE (fun g hg a ha ha2 β i => alias_sum g hg ha ha2 β i)
    (fun ha ha2 => Ycoef_hasSum ha ha2) (fun hh => xw_evenW hh) (m := m) (x := x) (by omega) hx1 hxm
    (by rw [hg1]) hL ha ha2 hh hhw hw1 harc'
  refine ⟨R, by rw [hg1, Nat.cast_one] at hR; exact hR, k₀, ?_⟩
  simp only [hg1, Nat.cast_one, div_one] at hmain
  simp only [l1_fejQ_eq]
  exact hmain

/-- one mode `(i, j) ≠ 0` of A1 at `g = 1`: its Fejér mean is at most `ρ_T(r(i, j))` (Lemma C through track N's
`nm_mode_bound`, read against the exact `nm_mode_alias`) -/
theorem l1_mode {m T : ℕ} (hm : 0 < m) (hT : 1 ≤ T) {Xz : ℤ} (hXz : Nat.gcd m Xz.natAbs = 1)
    {a : ℝ} (ha : 0 ≤ a) (w h : ℝ) (R k₀ : ℤ) {i j : ℤ} (hij : (i, j) ≠ 0) (s : ℤ) :
    |coef w h j| * Hs a ((j : ℝ) * R / m + s) * Hs a ((i : ℝ) - ((j : ℝ) * R / m + s)) *
        nmFq m T k₀ (((j : ℝ) * R / m + s + (i : ℝ) / m) * Xz) ≤
      |coef w h j| * Hs a ((j : ℝ) * R / m + s) * Hs a ((i : ℝ) - ((j : ℝ) * R / m + s)) *
        Lumen.Fejer.rho T (rN m R i j) := by
  have eA := nm_mode_alias (m := m) (g := 1) hT (Xz := Xz) (a := a) R k₀ 0 0
    (fun j => ((|coef w h j| : ℝ) : ℂ)) ((i, j), s)
  have eB := nm_mode_bound (m := m) (g := 1) (T := T) hm le_rfl hT (Xz := Xz) (by simp) (a := a) R k₀ 0 0
    (fun j => ((|coef w h j| : ℝ) : ℂ)) ((i, j), s)
  rw [eA] at eB
  simp only [Nat.cast_one, div_one, hXz, Nat.div_one, if_neg hij, Complex.norm_real, Real.norm_eq_abs,
    abs_abs] at eB
  rw [abs_of_nonneg (mul_nonneg (nm_Hs_nonneg ha _) (nm_Hs_nonneg ha _))] at eB
  convert eB using 1 <;> ring

set_option maxHeartbeats 1000000 in
/-- the aggregation of A1 (TL (3) and Lemma C): the origin's other aliases paid in full, every other mode by
Lemma C and T1 -/
theorem l1_agg {m T : ℕ} (hm : 0 < m) (hT : 1 ≤ T) {Xz : ℤ} (hXz : Nat.gcd m Xz.natAbs = 1) {X : ℝ}
    (hX : (Xz : ℝ) = X) {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w)
    (R k₀ : ℤ) (hρ : ∀ i j : ℤ, Lumen.Fejer.rho T (rN m R i j) ≤ 2)
    (hmain : w * a ^ 2 ≤
      (∑' s : ℤ, if s = 0 then 0 else w * Hs a s * Hs a (-s) * nmFq m T k₀ (s * X)) +
      ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
        ∑' s : ℤ, |coef w h ij.2| * Hs a (ij.2 * R / m + s) * Hs a (ij.1 - (ij.2 * R / m + s)) *
          nmFq m T k₀ ((ij.2 * R / m + s + ij.1 / m) * X)) :
    w * (2 * a ^ 2 - Ycoef a 0) ≤
      ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
        |coef w h ij.2| * Ycoef a ij.1 * Lumen.Fejer.rho T (rN m R ij.1 ij.2) := by
  subst hX
  have hw0 : 0 ≤ w := by linarith
  have hHH : ∀ u v : ℝ, 0 ≤ Hs a u * Hs a v := fun u v =>
    mul_nonneg (nm_Hs_nonneg ha.le _) (nm_Hs_nonneg ha.le _)
  have hFq0 : ∀ γ, 0 ≤ nmFq m T k₀ γ := by intro γ; unfold nmFq; positivity
  have hFq1 : ∀ γ, nmFq m T k₀ γ ≤ 1 := fun γ => nm_Fq_le_one hT k₀ γ
  -- T1 at g = 1
  have hal : ∀ (β : ℝ) (i : ℤ), HasSum (fun s : ℤ => Hs a (β + s) * Hs a (i - (β + s))) (Ycoef a i) := by
    intro β i
    have := alias_sum 1 le_rfl ha ha2 β i
    convert this using 1
    funext s
    simp only [Nat.cast_one, div_one]
    rw [show (i : ℝ) - (β + s) = i - β - s by ring]
  -- the origin: Σ_{s ≠ 0} w·H(s)·H(−s) = w·(Y₀ − a²)
  have h0 : HasSum (fun s : ℤ => w * (Hs a s * Hs a (-s))) (w * Ycoef a 0) := by
    have := (hal 0 0).mul_left w
    convert this using 1
    funext s
    simp only [zero_add, Int.cast_zero, zero_sub]
  have hsplit := h0.summable.tsum_eq_add_tsum_ite (0 : ℤ)
  rw [h0.tsum_eq] at hsplit
  have hf00 : w * (Hs a ((0 : ℤ) : ℝ) * Hs a (-((0 : ℤ) : ℝ))) = w * a ^ 2 := by
    simp only [Int.cast_zero, neg_zero, nm_Hs_zero]; ring
  rw [hf00] at hsplit
  have hS0 : (∑' s : ℤ, if s = 0 then 0 else w * Hs a s * Hs a (-s) * nmFq m T k₀ (s * Xz)) ≤
      ∑' s : ℤ, if s = 0 then 0 else w * (Hs a s * Hs a (-s)) := by
    have hle : ∀ s : ℤ, (if s = 0 then 0 else w * Hs a s * Hs a (-s) * nmFq m T k₀ (s * Xz)) ≤
        (if s = 0 then 0 else w * (Hs a s * Hs a (-s))) := by
      intro s
      split_ifs
      · exact le_rfl
      · have hP : 0 ≤ w * Hs a s * Hs a (-s) := by rw [mul_assoc]; exact mul_nonneg hw0 (hHH _ _)
        calc w * Hs a s * Hs a (-s) * nmFq m T k₀ (s * Xz) ≤ w * Hs a s * Hs a (-s) * 1 :=
              mul_le_mul_of_nonneg_left (hFq1 _) hP
          _ = w * (Hs a s * Hs a (-s)) := by ring
    have hnn : ∀ s : ℤ, 0 ≤ (if s = 0 then 0 else w * Hs a s * Hs a (-s) * nmFq m T k₀ (s * Xz)) := by
      intro s
      split_ifs
      · exact le_rfl
      · have hP : 0 ≤ w * Hs a s * Hs a (-s) := by rw [mul_assoc]; exact mul_nonneg hw0 (hHH _ _)
        exact mul_nonneg hP (hFq0 _)
    have hnn' : ∀ s : ℤ, 0 ≤ (if s = 0 then 0 else w * (Hs a s * Hs a (-s))) := by
      intro s; split_ifs
      · exact le_rfl
      · exact mul_nonneg hw0 (hHH _ _)
    have hRs : Summable (fun s : ℤ => if s = 0 then 0 else w * (Hs a s * Hs a (-s))) := by
      refine Summable.of_nonneg_of_le hnn' (fun s => ?_) h0.summable
      split_ifs
      · exact mul_nonneg hw0 (hHH _ _)
      · exact le_rfl
    exact (Summable.of_nonneg_of_le hnn hle hRs).tsum_le_tsum hle hRs
  -- the modes (i, j) ≠ 0
  have hY0 : ∀ i, 0 ≤ Ycoef a i := Ycoef_nonneg ha ha2.le
  have hYs : Summable (Ycoef a) := (Ycoef_hasSum ha ha2).summable
  have hxw := xw_evenW (w := w) hh
  have hρ0 : ∀ i j : ℤ, 0 ≤ Lumen.Fejer.rho T (rN m R i j) := fun i j => nm_rho_nonneg _ _
  have hprod : Summable (fun p : ℤ × ℤ => Ycoef a p.1 * |coef w h p.2|) := by
    have h0f : (0 : ℤ → ℝ) ≤ Ycoef a := fun i => hY0 i
    have h0g : (0 : ℤ → ℝ) ≤ (fun j => |coef w h j|) := fun j => hxw.1 j
    exact Summable.mul_of_nonneg (f := Ycoef a) (g := fun j => |coef w h j|) hYs hxw.2.2.1 h0f h0g
  have hin : ∀ p : ℤ × ℤ, p ≠ 0 →
      (∑' s : ℤ, |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) *
          nmFq m T k₀ ((p.2 * R / m + s + p.1 / m) * Xz)) ≤
        |coef w h p.2| * Ycoef a p.1 * Lumen.Fejer.rho T (rN m R p.1 p.2) := by
    intro p hp
    have hA := (hal ((p.2 : ℝ) * R / m) p.1).mul_left (|coef w h p.2| * Lumen.Fejer.rho T (rN m R p.1 p.2))
    have hle : ∀ s : ℤ, |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) *
          nmFq m T k₀ ((p.2 * R / m + s + p.1 / m) * Xz) ≤
        |coef w h p.2| * Lumen.Fejer.rho T (rN m R p.1 p.2) *
          (Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s))) := by
      intro s
      have hp' : (p.1, p.2) ≠ 0 := by simpa using hp
      have := l1_mode hm hT hXz ha.le w h R k₀ hp' s
      linarith
    have hnn : ∀ s : ℤ, 0 ≤ |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) *
          nmFq m T k₀ ((p.2 * R / m + s + p.1 / m) * Xz) := by
      intro s
      have h1 : 0 ≤ |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) := by
        rw [mul_assoc]; exact mul_nonneg (abs_nonneg _) (hHH _ _)
      exact mul_nonneg h1 (hFq0 _)
    calc _ ≤ _ := (Summable.of_nonneg_of_le hnn hle hA.summable).tsum_le_tsum hle hA.summable
      _ = _ := hA.tsum_eq
      _ = _ := by ring
  have hRt0 : ∀ p : ℤ × ℤ, 0 ≤ (if p = 0 then 0 else
      |coef w h p.2| * Ycoef a p.1 * Lumen.Fejer.rho T (rN m R p.1 p.2)) := by
    intro p; split_ifs
    · exact le_rfl
    · exact mul_nonneg (mul_nonneg (abs_nonneg _) (hY0 _)) (hρ0 _ _)
  have hRtS : Summable (fun p : ℤ × ℤ => if p = 0 then 0 else
      |coef w h p.2| * Ycoef a p.1 * Lumen.Fejer.rho T (rN m R p.1 p.2)) := by
    refine Summable.of_nonneg_of_le hRt0 (fun p => ?_) (hprod.mul_left 2)
    split_ifs
    · exact mul_nonneg (by norm_num) (mul_nonneg (hY0 _) (abs_nonneg _))
    · have h1 : 0 ≤ |coef w h p.2| * Ycoef a p.1 := mul_nonneg (abs_nonneg _) (hY0 _)
      have h2 := hρ p.1 p.2
      nlinarith
  have hLt0 : ∀ p : ℤ × ℤ, 0 ≤ (if p = 0 then 0 else
      ∑' s : ℤ, |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) *
          nmFq m T k₀ ((p.2 * R / m + s + p.1 / m) * Xz)) := by
    intro p; split_ifs
    · exact le_rfl
    · apply tsum_nonneg
      intro s
      have h1 : 0 ≤ |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) := by
        rw [mul_assoc]; exact mul_nonneg (abs_nonneg _) (hHH _ _)
      exact mul_nonneg h1 (hFq0 _)
  have hLtle : ∀ p : ℤ × ℤ, (if p = 0 then 0 else
      ∑' s : ℤ, |coef w h p.2| * Hs a (p.2 * R / m + s) * Hs a (p.1 - (p.2 * R / m + s)) *
          nmFq m T k₀ ((p.2 * R / m + s + p.1 / m) * Xz)) ≤
      (if p = 0 then 0 else |coef w h p.2| * Ycoef a p.1 * Lumen.Fejer.rho T (rN m R p.1 p.2)) := by
    intro p; split_ifs with hp
    · exact le_rfl
    · exact hin p hp
  have hS1 := (Summable.of_nonneg_of_le hLt0 hLtle hRtS).tsum_le_tsum hLtle hRtS
  have hfin : w * (2 * a ^ 2 - Ycoef a 0) = 2 * (w * a ^ 2) - w * Ycoef a 0 := by ring
  rw [hfin]
  linarith

set_option maxHeartbeats 1000000 in
/-- A2 `master_agg` with the expansion of SL (6) as the explicit hypothesis `hE` (rule 3) -/
theorem master_agg_H (hE : NMExpansion)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧
      w * (2 * aTL ^ 2 - Y0TL) ≤
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          |F12S.R6.coef w h ij.2| * Ycoef aTL ij.1 * Lumen.Fejer.rho (Tw m) (F12S.R6.rN m R ij.1 ij.2) := by
  have ha : 0 < aTL := by unfold aTL; norm_num
  have ha2' : aTL < 1 / 2 := by unfold aTL; norm_num
  have ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - aTL := by
    unfold aTL
    have hmr : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
    rw [show (1 : ℝ) / 2 - (1 / 2 - 1 / 1000000000) = 1 / 1000000000 by norm_num]
    exact one_div_le_one_div_of_le (by norm_num) (by linarith)
  obtain ⟨R, hR, k₀, hmain⟩ := masterTL_H hE hm hx1 hxm hco hL ha ha2 hh hhw harc
  refine ⟨R, hR, ?_⟩
  have hm0 : 0 < m := by omega
  obtain ⟨hT, hTm⟩ := nm_T_facts (m := m) (by omega)
  have hXz : Nat.gcd m ((x : ℤ) ^ 3).natAbs = 1 := by
    rw [Int.natAbs_pow, Int.natAbs_natCast]
    exact (Nat.Coprime.pow_left 3 hco).symm
  have hρ : ∀ i j : ℤ, Lumen.Fejer.rho (Tw m) (rN m R i j) ≤ 2 := fun i j =>
    nm_rho_le_two hTm hT hm0 le_rfl R i j
  have hY0 : Ycoef aTL 0 = Y0TL := by simp [Ycoef, Y0TL]
  rw [← hY0]
  simp only [l1_fejQ_eq] at hmain
  exact l1_agg hm0 hT hXz (X := (x : ℝ) ^ 3) (by push_cast; ring) ha ha2' hh hhw R k₀ hρ hmain

/-! ## The final forms (`NMExpansion` supplied by track N's `nm_expansion`, `R8NExpand`) -/

/-- A1 `masterTL` (TL (1), (2), averaged): for a long unit digit, with the tent radius `a` (`1/(m+1) ≤ 1/2 − a`,
so that the tent's support lies in `(1/b, 1 − 1/b)`) and the address trapezoid in the arc (`w + h < 1/10 − 5/M`,
`M = 16·10⁶`, track N's form; both TL trapezoids have `w + h = .099999`),
the main term `w·a²` is at most the sum over all other modes and aliases `ξ = jR/m + s` of their weights times the
centred Fejér mean of their phase (binomial coefficient `(ξ + i/m)x³`, linear coefficient `(ξ + i/m)x³(k₀ + 1/m)`).
Track N's `master_SL` is the aggregated form of the same test for `g > 1` (see `FOR-TRACK-N.md`). -/
theorem masterTL {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      w * a ^ 2 ≤
        (∑' s : ℤ, if s = 0 then 0 else
          w * Hs a s * Hs a (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            let ξ : ℝ := ij.2 * R / m + s
            |F12S.R6.coef w h ij.2| * Hs a ξ * Hs a (ij.1 - ξ) *
              fejQ (Tw m) ((ξ + ij.1 / m) * (x : ℝ) ^ 3) ((ξ + ij.1 / m) * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ))) :=
  masterTL_H nm_expansion hm hx1 hxm hco hL ha ha2 hh hhw harc

/-- A2 `master_agg`: the aggregated form at `a = aTL` (shift identity, Lemma C per mode; the origin's other
aliases paid in full, `w(Y₀ − a²)`) -/
theorem master_agg {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧
      w * (2 * aTL ^ 2 - Y0TL) ≤
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          |F12S.R6.coef w h ij.2| * Ycoef aTL ij.1 * Lumen.Fejer.rho (Tw m) (F12S.R6.rN m R ij.1 ij.2) :=
  master_agg_H nm_expansion hm hx1 hxm hco hL hh hhw harc

end F12S.R9
