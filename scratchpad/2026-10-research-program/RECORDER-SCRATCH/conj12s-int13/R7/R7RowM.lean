import R7Defs
import R6Row

/-!
# Round 7, leg 2: the row layer at a general lower bound `M` (B0a, B1, B2 of `F12S/DESIGN-ROUND7.md` §2.2)

* B0a `okM_16`: `Row.OKM 16000000 r s ↔ r.OK s` (fidelity of the copies in `R7Defs`);
* B1 `S_monoM`: round 6's `S_mono` (`R6Costs`) with `16·10⁶` replaced by `M`;
* B2 `row_soundM`: round 6's `row_sound'` (`R6Row`) with `16000000 ≤ M`, `M ≤ m` and `Row.OKM M`.
  `SideOK` stays at `16·10⁶`, so `master` (needs `16·10⁶ ≤ m`, from `16·10⁶ ≤ M ≤ m`) is used unchanged.
  The constant `16000000` of the round-6 proof becomes `M` in: `Z₀` (`Row.Z₀M`), `S_mono` → `S_monoM`, `Row.consts`,
  `Row.chords`, `Row.costs`, `Row.budget` (through `Z₀`) and the elimination bound; it stays in `master`, in `r1`
  (`2 < f·16·10⁶` from `SideOK`) and in `hT2` (`2 ≤ ⌊f·m⌋`, which needs only `m ≥ 16·10⁶`).
-/

namespace F12S.R7

open Real Finset F12S F12S.R6

/-! ## B0a -/

/-- B0a: `Row.OKM` at `16·10⁶` is `Row.OK` -/
theorem okM_16 (r : Row) (surv : List (ℕ × ℤ)) : Row.OKM 16000000 r surv ↔ r.OK surv := by
  have hc : Row.constsM 16000000 r ↔ r.consts := by
    simp only [Row.constsM, Row.consts, Nat.cast_ofNat]
  unfold Row.OKM Row.OK
  rw [hc]
  exact Iff.rfl

/-! ## B1 -/

/-- B1 `S_monoM`: the constants at `M` dominate those at `m ≥ M` -/
theorem S_monoM {M m eLo : ℕ} {f : ℝ} (hM0 : 0 < M) (hm : M ≤ m) (he : 0 < eLo) (hf : 2 < f * M) :
    Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt ((M : ℝ) / eLo) / (f * M - 1) ∧
    1 / (4 * Real.sqrt (Nat.floor (f * m))) ≤ 1 / (4 * Real.sqrt (f * M - 1)) := by
  have hm' : (M : ℝ) ≤ m := by exact_mod_cast hm
  have hM0' : (0 : ℝ) < M := by exact_mod_cast hM0
  have hf0 : 0 < f := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  have hfm : f * M ≤ f * m := by nlinarith
  have hfl : f * m - 1 < (Nat.floor (f * m) : ℝ) := Nat.sub_one_lt_floor _
  have hpos : 0 < f * M - 1 := by linarith
  have hfl' : f * M - 1 ≤ (Nat.floor (f * m) : ℝ) := by linarith
  have he' : (0 : ℝ) < eLo := by exact_mod_cast he
  constructor
  · have h1 : Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt ((m : ℝ) / eLo) / (f * m - 1) :=
      div_le_div_of_nonneg_left (Real.sqrt_nonneg _) (by linarith) hfl.le
    refine h1.trans ?_
    rw [div_le_div_iff₀ (by linarith) hpos]
    set a := Real.sqrt (m : ℝ) with ha
    set b := Real.sqrt (M : ℝ) with hb
    have ha2 : a ^ 2 = m := Real.sq_sqrt (by positivity)
    have hb2 : b ^ 2 = M := Real.sq_sqrt (by positivity)
    have ha0 : 0 ≤ a := Real.sqrt_nonneg _
    have hb0 : 0 ≤ b := Real.sqrt_nonneg _
    have hab : b ≤ a := Real.sqrt_le_sqrt hm'
    have hfab : 0 ≤ 1 + f * a * b := by
      have := mul_nonneg (mul_nonneg hf0.le ha0) hb0; linarith
    have key : a * (f * b ^ 2 - 1) ≤ b * (f * a ^ 2 - 1) := by
      nlinarith [mul_nonneg (sub_nonneg.mpr hab) hfab]
    rw [ha2, hb2] at key
    have hq : 0 < Real.sqrt (eLo : ℝ) := Real.sqrt_pos.mpr he'
    rw [Real.sqrt_div' _ he'.le, Real.sqrt_div' _ he'.le, div_mul_eq_mul_div, div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right key hq.le
  · apply one_div_le_one_div_of_le (by positivity)
    have := Real.sqrt_le_sqrt hfl'
    linarith

/-! ## B2 -/

/-- B2 `row_soundM`: if a row's numbers hold at `M`, a long digit with this input and `m ≥ M` has its exceptional
line among the survivors, with `r ≤ cap` -/
theorem row_soundM (M : ℕ) (hM : 16000000 ≤ M) (r : Row) (surv : List (ℕ × ℤ)) (hOK : Row.OKM M r surv)
    {m x : ℕ} {A u : ℤ}
    (hm : M ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x)
    (hg : gN m x = r.g) (hd : dN m x = r.d) (hg1 : 1 < r.g) (hQ : 1 ≤ r.Q)
    (hrel : (r.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (r.Q : ℤ) A = 1)
    (ht : u.natAbs = r.t) (hu : u ≠ 0) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ D ∈ surv, rN (ZN m r.Q x) R D.1 D.2 ≤ r.cap D := by
  have hm16 : 16000000 ≤ m := le_trans hM hm
  obtain ⟨hside, hconsts, hchords, hclasses, hbudget, hlines, helim⟩ := hOK
  obtain ⟨hSide, hmu, hbS, hZ0big⟩ := hside
  have hm0 : 0 < m := by omega
  have hS' : SideOK (gN m x) r.Q u.natAbs r.P := by rw [hg, ht]; exact hSide
  obtain ⟨R, hR, hmaster⟩ := master r.P hm16 hA hx1 hxm (by rw [hg]; exact hg1) hL hQ hrel hco hu hS'
  refine ⟨R, hR, ?_⟩
  -- real side conditions
  have hSide2 := hSide
  simp only [SideOK] at hSide2
  obtain ⟨s1, _, _, s4, s5, s6, s7, _, _, _, _⟩ := hSide2
  have r1 : (2 : ℝ) < (r.P.f : ℝ) * 16000000 := by exact_mod_cast s1
  have hh : (0 : ℝ) < r.P.h := by exact_mod_cast s4
  have hhw : (r.P.h : ℝ) ≤ r.P.w := by exact_mod_cast s5
  have hc : (0 : ℝ) < r.P.c := by exact_mod_cast s6
  have hcp : (r.P.c : ℝ) ≤ r.P.p := by exact_mod_cast s7
  have hw0 : (0 : ℝ) ≤ r.P.w := by linarith
  have hp0 : (0 : ℝ) ≤ r.P.p := by linarith
  have hmuR : (0 : ℝ) < r.mu := by exact_mod_cast hmu
  have hbSR : (r.b₀ : ℝ) < r.S := by exact_mod_cast hbS
  -- the denominators
  obtain ⟨_, heLo, heHi, _⟩ := e_bounds hm0 hQ hx1 hxm hrel hco hu
  rw [hd, ht] at heLo
  rw [hg, hd, ht] at heHi
  set Z := ZN m r.Q x with hZdef
  set e := eN m r.Q x with hedef
  have hZe : Z * e = m := Z_mul_e
  have he0 : 0 < e := Nat.gcd_pos_of_pos_left _ hm0
  have hZpos : 0 < Z := Z_pos hm0
  have hI0 : 2 * I₀ ^ 2 = 2048 := by simp [I₀]
  have hZ0pos : 0 < (Row.Z₀M M r) := by omega
  have heHi0 : 0 < eHi r.g r.d r.Q r.t := by
    rcases Nat.eq_zero_or_pos (eHi r.g r.d r.Q r.t) with h0 | h0
    · exfalso; have : (Row.Z₀M M r) = 0 := by unfold Row.Z₀M; rw [h0, Nat.div_zero]
      omega
    · exact h0
  have hee : e ≤ eHi r.g r.d r.Q r.t := Nat.le_of_dvd heHi0 heHi
  have hZ0Z : (Row.Z₀M M r) ≤ Z := by
    unfold Row.Z₀M; rw [hZdef]; unfold ZN; rw [← hedef]
    exact Nat.div_le_div hm hee he0.ne'
  have heLo0 : 0 < eLo r.d r.Q r.t := Nat.pos_of_dvd_of_pos heLo he0
  have heLoe : eLo r.d r.Q r.t ≤ e := Nat.le_of_dvd he0 heLo
  have hZR : (Z : ℝ) = m / e := by
    rw [← hZe]; push_cast; field_simp
  have hZle : (Z : ℝ) ≤ m / eLo r.d r.Q r.t := by
    rw [hZR]
    exact div_le_div_of_nonneg_left (by positivity) (by exact_mod_cast heLo0) (by exact_mod_cast heLoe)
  -- T, S, b₀
  set T := Nat.floor ((r.P.f : ℝ) * m) with hTdef
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm16
  have hT2 : 2 ≤ T := by
    apply Nat.le_floor; push_cast; nlinarith
  have hT0 : 0 < T := by omega
  have hMR : (16000000 : ℝ) ≤ M := by exact_mod_cast hM
  have hf0 : (0 : ℝ) < r.P.f := by nlinarith
  have r1M : (2 : ℝ) < (r.P.f : ℝ) * M := by nlinarith
  obtain ⟨hSm1, hSm2⟩ := S_monoM (eLo := eLo r.d r.Q r.t) (f := (r.P.f : ℝ)) (by omega) hm heLo0 r1M
  have hSZ : Real.sqrt Z / T ≤ r.S := by
    refine le_trans ?_ (hSm1.trans hconsts.1)
    exact div_le_div_of_nonneg_right (Real.sqrt_le_sqrt hZle) (Nat.cast_nonneg _)
  have hb : 1 / (4 * Real.sqrt T) ≤ r.b₀ := hSm2.trans hconsts.2
  have hS0 : (0 : ℝ) < r.S := lt_of_le_of_lt (le_trans (by positivity) hb) hbSR
  have hsplit := split' (Z := Z) (Z₀ := (Row.Z₀M M r)) (T := T) (R := R) (S := (r.S : ℝ)) (b₀ := (r.b₀ : ℝ)) r.P I₀
    hZ0Z hZ0pos hT0 hSZ hb (by linarith) hh hc hw0 hp0
  -- costs
  have hR' : IsCoprime R (Z : ℤ) := R_unit hm0 hQ hx1 hxm hR
  have hs0 : (0 : ℝ) ≤ r.S - r.b₀ := by linarith
  have hZ0R : (0 : ℝ) < (Row.Z₀M M r) := by exact_mod_cast hZ0pos
  have hUle := U_le (w := (r.P.w : ℝ)) hh 4096 (by norm_num)
  have hVle := U_le (w := (r.P.p : ℝ)) hc 4096 (by norm_num)
  have hU0 : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else |coef r.P.w r.P.h j|) :=
    tsum_nonneg (fun j => by split_ifs <;> [exact le_refl 0; exact abs_nonneg _])
  have hV0 : 0 ≤ ∑' i : ℤ, (if i = 0 then 0 else |coef r.P.p r.P.c i|) :=
    tsum_nonneg (fun j => by split_ifs <;> [exact le_refl 0; exact abs_nonneg _])
  have hbase : (r.S : ℝ) * (((r.P.w : ℝ) + ∑' j : ℤ, if j = 0 then 0 else |coef r.P.w r.P.h j|) *
           ((r.P.p : ℝ) + ∑' i : ℤ, if i = 0 then 0 else |coef r.P.p r.P.c i|) - r.P.w * r.P.p) ≤
      (r.S : ℝ) * (((r.P.w : ℝ) + (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef r.P.w r.P.h j| +
          2 / (π ^ 2 * r.P.h * ((4096 : ℕ) : ℝ)))) *
        ((r.P.p : ℝ) + (2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef r.P.p r.P.c i| +
          2 / (π ^ 2 * r.P.c * ((4096 : ℕ) : ℝ)))) - r.P.w * r.P.p) := by
    apply mul_le_mul_of_nonneg_left _ hS0.le
    have := mul_le_mul (add_le_add_left hUle (r.P.w : ℝ)) (add_le_add_left hVle (r.P.p : ℝ))
      (by linarith) (by linarith)
    linarith
  have haxis := axis_le' r.P hZ0Z hZ0pos hR' ((r.S : ℝ) - r.b₀) hh hc hw0 hp0
  have hax1 := axis_tail_le (w := (r.P.w : ℝ)) hh 4096 (by norm_num) hZ0R hs0
  have hax2 := axis_tail_le (w := (r.P.p : ℝ)) hc 4096 (by norm_num) hZ0R hs0
  have hax1' := mul_le_mul_of_nonneg_left hax1 hp0
  have hax2' := mul_le_mul_of_nonneg_left hax2 hw0
  -- joint
  simp only [Row.chordsM] at hchords
  have hθ : (0 : ℝ) ≤ r.θ := by
    obtain ⟨_, _, _, _, h1, h2⟩ := hchords _ one_one_mem_boxDirs
    have : (0 : ℝ) ≤ (r.Cd (1, 1) : ℝ) := by exact_mod_cast h1
    have : ((r.Cd (1, 1) : ℚ) : ℝ) ≤ r.θ := by exact_mod_cast h2
    linarith
  have h5 : ¬ 5 ∣ Z := by
    intro h5
    exact hA.1 (dvd_trans h5 ⟨e, hZe.symm⟩)
  have hbox := box_le' (Z := Z) (Z₀ := (Row.Z₀M M r)) (R := R) r.P I₀ Qmax (by simp [I₀, Qmax]) hZ0Z (by omega) h5 hR'
    ((r.S : ℝ) - r.b₀) (fun D => (r.Bd D : ℝ)) (fun D => (r.Cd D : ℝ)) (fun D => (r.Ulo D : ℝ)) (r.θ : ℝ)
    (fun q => (r.Hq q : ℝ)) hθ
    (fun D hD => ⟨(hchords D hD).2.2.1, (hchords D hD).2.2.2.1⟩)
    (fun D hD => (hchords D hD).1) (fun D hD => (hchords D hD).2.1)
    (fun D hD => ⟨by exact_mod_cast (hchords D hD).2.2.2.2.1, by exact_mod_cast (hchords D hD).2.2.2.2.2⟩)
    (classes_int r hclasses)
  -- budget
  obtain ⟨tailUb, _, hout, hbud⟩ := hbudget
  have hout' := hout hZ0Z hR'
  simp only [Row.costsM] at hbud
  have hmuline : (r.mu : ℝ) ≤ lineEx r.P (Row.Z₀M M r) Z R := by
    linarith
  clear hbud hbox hbase haxis hax1 hax2 hax1' hax2' hsplit hmaster hchords hclasses hout hout' hUle hVle
  -- the line
  rcases line_le (Z := Z) (Z₀ := (Row.Z₀M M r)) (R := R) r.P hZ0Z hZ0pos hh hc with h0 | ⟨L, n, hL1, hn, hcop, _, hle⟩
  · exfalso; rw [h0] at hmuline; linarith
  set r₀ := rN Z R L n with hr₀
  have hr0 : 1 ≤ r₀ := rN_pos hZpos R L n
  have hr0R : (1 : ℝ) ≤ r₀ := by exact_mod_cast hr0
  have hsq1 : 1 ≤ Real.sqrt r₀ := by rw [Real.one_le_sqrt]; exact hr0R
  set Sl := ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * |coef r.P.w r.P.h (((k : ℤ) + 1) * n)| *
      |coef r.P.p r.P.c (((k : ℤ) + 1) * L)| with hSl
  have hS0l : 0 ≤ Sl := tsum_nonneg (fun k => by positivity)
  by_cases hfar : I₀ < L ∨ (I₀ : ℤ) < |n|
  · exfalso
    have hf := far_line r.P I₀ L n hfar hL1 hn hh hc
    have hl1 := hlines.1
    have : 2 / Real.sqrt r₀ * Sl ≤ 2 * Sl := by
      exact mul_le_mul_of_nonneg_right (div_le_self two_pos.le hsq1) hS0l
    linarith
  push_neg at hfar
  have hD := mem_boxDirs_of hL1 hfar.1 hn (by exact_mod_cast hfar.2) hcop
  have htail := line_tail r.P L n hL1 hn hh hc
  have hl2 := hlines.2 _ hD
  simp only at hl2
  set X := ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef r.P.w r.P.h ((k : ℤ) * n)| *
      |coef r.P.p r.P.c ((k : ℤ) * L)| +
      4 / (5 * π ^ 4 * (r.P.h : ℝ) * r.P.c * ((L : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) with hX
  have hcapR : (r₀ : ℝ) < (r.cap (L, n) : ℝ) + 1 := by
    have hsr : 0 < Real.sqrt r₀ := by linarith
    have h1 : (r.mu : ℝ) * Real.sqrt r₀ ≤ 2 * X := by
      have : (r.mu : ℝ) ≤ 2 / Real.sqrt r₀ * X := by
        have := mul_le_mul_of_nonneg_left htail (by positivity : (0 : ℝ) ≤ 2 / Real.sqrt r₀)
        linarith
      rw [div_mul_eq_mul_div, le_div_iff₀ hsr] at this
      linarith
    have h2 : (r.mu : ℝ) * Real.sqrt r₀ < r.mu * Real.sqrt ((r.cap (L, n) : ℝ) + 1) := by linarith
    have h3 := lt_of_mul_lt_mul_left h2 hmuR.le
    rwa [Real.sqrt_lt_sqrt_iff (by positivity)] at h3
  have hcap : r₀ ≤ r.cap (L, n) := by
    have : (r₀ : ℝ) < ((r.cap (L, n) + 1 : ℕ) : ℝ) := by push_cast; exact hcapR
    have := Nat.cast_lt.mp this
    omega
  rcases helim _ hD with hmem | ⟨hpoly, hsmall⟩
  · exact ⟨(L, n), hmem, hcap⟩
  · exfalso
    simp only at hpoly hsmall
    have hdiv := elim5 (A := A) (u := u) (R := R) hm0 hQ hx1 hxm hrel hR (L : ℤ) n
    rw [hg, ← Int.natAbs_sq u, ht] at hdiv
    have hle1 : Z / r₀ ≤ ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2).natAbs :=
      Nat.le_of_dvd (Int.natAbs_pos.mpr hpoly) (Int.natCast_dvd.mp hdiv)
    have hZr : Z / r₀ * r₀ = Z := Nat.div_mul_cancel (rN_dvd Z R L n)
    set K := ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2).natAbs
    have h1 : Z ≤ K * r.cap (L, n) := by
      calc Z = Z / r₀ * r₀ := hZr.symm
        _ ≤ K * r.cap (L, n) := Nat.mul_le_mul hle1 hcap
    have h2 : m ≤ K * r.cap (L, n) * eHi r.g r.d r.Q r.t := by
      calc m = Z * e := hZe.symm
        _ ≤ K * r.cap (L, n) * eHi r.g r.d r.Q r.t := Nat.mul_le_mul h1 hee
    have h3 : K * r.cap (L, n) * eHi r.g r.d r.Q r.t = eHi r.g r.d r.Q r.t * r.cap (L, n) * K := by ring
    omega

end F12S.R7
