import R6Row
import R6Line
import R7Defs

/-!
# Round 7, leg 5: the fixed line at a general lower bound `M` (`R7LineM`)

B0b `line_okM_16`, B3 `fixed_lineM`, B4 `line_excludesM` of the sketch `F12S/sketch/round7/R7Layer.lean`
(`F12S/DESIGN-ROUND7.md` §§2.2, 2.3). B3 is a port of round 6's `fixed_line'` (`R6Line`) with the off-line extra
at `M` (`master_gen` is used unchanged: it needs `16·10⁶ ≤ m` and `SideOK` at `16·10⁶` only). B4 is the finite
step, written for general `M` so that this file does not depend on round 6's `R6Final`: the helpers of that step
are private copies here (suffix `7`) of builder A's `R6Final` §4 lemmas, which are `M`-free.
-/

set_option linter.constructorNameAsVariable false

namespace F12S.R7

open Real Finset F12S F12S.R6

/-! ## B0b -/

/-- B0b: `Line4.OKM` at `16·10⁶` is `Line4.OK` -/
theorem line_okM_16 (l : Line4) : Line4.OKM 16000000 l ↔ l.OK := by
  unfold Line4.OKM Line4.OK
  simp only [Nat.cast_ofNat]

/-! ## `S` and `b₀` at `M` (a private copy of round 6 D2 `S_mono` at a general `M`; builder F's B1 `S_monoM` is the
frozen form, not imported here) -/

theorem S_mono_atM {M m eLo : ℕ} {f : ℝ} (hm : M ≤ m) (he : 0 < eLo) (hf : 2 < f * M) :
    Real.sqrt ((m : ℝ) / eLo) / Nat.floor (f * m) ≤ Real.sqrt ((M : ℝ) / eLo) / (f * M - 1) ∧
    1 / (4 * Real.sqrt (Nat.floor (f * m))) ≤ 1 / (4 * Real.sqrt (f * M - 1)) := by
  have hm' : (M : ℝ) ≤ m := by exact_mod_cast hm
  have hM0 : (0 : ℝ) ≤ M := Nat.cast_nonneg _
  have hf0 : 0 < f := by
    by_contra h
    rw [not_lt] at h
    have : f * M ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hM0
    linarith
  have hfm : f * M ≤ f * m := mul_le_mul_of_nonneg_left hm' hf0.le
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
    have hb2 : b ^ 2 = M := Real.sq_sqrt hM0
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

/-! ## Off the line at `M` (round 6 `off_alpha` with `16·10⁶` ↦ `M`) -/

lemma off_alphaM {M : ℕ} (hMpos : (0 : ℝ) < M) {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (N r : ℕ)
    (hr : rN Z R 1 (-(N : ℤ)) = r) {e : ℝ} (he : 0 < e)
    (hZe : (M : ℝ) / e ≤ (Z : ℝ)) (i j : ℤ) (hoff : j + N * i ≠ 0) :
    alpha Z R (i, j) ≤ Real.sqrt (e * r * |(j : ℝ)| / M) + Real.sqrt (e * r * N * |(i : ℝ)| / M) := by
  have hd := det_dvd' hZ R 1 (-(N : ℤ)) i j
  rw [hr] at hd
  have hval : (r : ℤ) * rN Z R i j * (1 * j - i * -(N : ℤ)) = (r : ℤ) * rN Z R i j * (j + N * i) := by ring
  rw [hval] at hd
  have hr0 : 0 < rN Z R 1 (-(N : ℤ)) := rN_pos hZ R 1 _
  rw [hr] at hr0
  have hne : (r : ℤ) * rN Z R i j * (j + N * i) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by exact_mod_cast hr0.ne') (by exact_mod_cast (rN_pos hZ R i j).ne')) hoff
  have hle : (Z : ℤ) ≤ |(r : ℤ) * rN Z R i j * (j + N * i)| := Int.le_of_dvd (abs_pos.mpr hne) ((dvd_abs _ _).mpr hd)
  have hleR : (Z : ℝ) ≤ (r : ℝ) * rN Z R i j * (|(j : ℝ)| + N * |(i : ℝ)|) := by
    have h1 : ((|(r : ℤ) * rN Z R i j * (j + N * i)| : ℤ) : ℝ) ≤ (r : ℝ) * rN Z R i j * (|(j : ℝ)| + N * |(i : ℝ)|) := by
      push_cast
      rw [abs_mul, abs_mul, Nat.abs_cast, Nat.abs_cast]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      calc |(j : ℝ) + N * i| ≤ |(j : ℝ)| + |(N : ℝ) * i| := abs_add_le _ _
        _ = |(j : ℝ)| + N * |(i : ℝ)| := by rw [abs_mul, Nat.abs_cast]
    have h2 : (Z : ℝ) ≤ ((|(r : ℤ) * rN Z R i j * (j + N * i)| : ℤ) : ℝ) := by exact_mod_cast hle
    linarith
  have hMe : (0 : ℝ) < (M : ℝ) / e := div_pos hMpos he
  have hal := alpha_le_of (r := rN Z R i j) (a := (r : ℝ) * (|(j : ℝ)| + N * |(i : ℝ)|)) hMe
    (by nlinarith [hZe, hleR])
  unfold alpha; simp only
  refine hal.trans ?_
  rw [show (r : ℝ) * (|(j : ℝ)| + N * |(i : ℝ)|) / ((M : ℝ) / e) =
      e * r * |(j : ℝ)| / (M : ℝ) + e * r * N * |(i : ℝ)| / (M : ℝ) by field_simp [hMpos.ne']]
  exact sqrt_add_le' (by positivity) (by positivity)

/-! ## B3 -/

set_option maxHeartbeats 400000 in
/-- B3 `fixed_lineM`: with the line `(1, −N)` fixed at denominator `r`, a long digit with `m ≥ M` forces
`lineLower ≤ base + offExtra`, the off-line extra now at `M` -/
theorem fixed_lineM (M : ℕ) (hM : 16000000 ≤ M) {m x : ℕ} {A u : ℤ} (l : Line4) (hm : M ≤ m) (hA : Adm m)
    (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (hS : SideOK l.g l.Q l.t l.P)
    (hconsts : Real.sqrt ((M : ℝ) / (eLo l.d l.Q l.t : ℝ)) / ((l.P.f : ℝ) * M - 1) ≤ l.S ∧
      1 / (4 * Real.sqrt ((l.P.f : ℝ) * M - 1)) ≤ l.b₀)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r)
    (hu : u ≠ 0) (hN : 1 ≤ l.N) (hbS : (l.b₀ : ℝ) < l.S) :
    let P := l.P
    let s : ℝ := l.S - l.b₀
    let e : ℝ := eHi l.g l.d l.Q l.t
    max ((P.w : ℝ) * P.p - 2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * l.N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)))
        ((P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N) ≤
      l.S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
              (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) +
      ∑' ij : ℤ × ℤ, wt P ij * (max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / M) - s / 2) +
                                max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / M) - s / 2)) := by
  intro P s e
  have hm16 : 16000000 ≤ m := le_trans hM hm
  have hm0 : 0 < m := by omega
  have hS' : SideOK (gN m x) l.Q u.natAbs l.P := by rw [hg, ht]; exact hS
  obtain ⟨V, Y, hF, hbd⟩ := master_gen l.P hm16 hA hx1 hxm hL hQ hrel hco hu hS' R hR
  have hS2 := hS
  simp only [SideOK] at hS2
  obtain ⟨s1, _, _, s4, s5, s6, s7, s8, s9, _, _⟩ := hS2
  have r1 : (2 : ℝ) < (l.P.f : ℝ) * 16000000 := by exact_mod_cast s1
  have hMR16 : (16000000 : ℝ) ≤ M := by exact_mod_cast hM
  have hMpos : (0 : ℝ) < M := by linarith
  have hfpos : (0 : ℝ) < l.P.f := by linarith
  have r1M : (2 : ℝ) < (l.P.f : ℝ) * M := by
    have := mul_le_mul_of_nonneg_left hMR16 hfpos.le
    linarith
  have hh : (0 : ℝ) < l.P.h := by exact_mod_cast s4
  have hhw : (l.P.h : ℝ) ≤ l.P.w := by exact_mod_cast s5
  have hc : (0 : ℝ) < l.P.c := by exact_mod_cast s6
  have hcp : (l.P.c : ℝ) ≤ l.P.p := by exact_mod_cast s7
  have h8 : (l.P.w : ℝ) + l.P.h < 1 := by exact_mod_cast s8
  have h9 : (l.P.p : ℝ) + l.P.c < 1 := by exact_mod_cast s9
  have hw0 : (0 : ℝ) ≤ l.P.w := by linarith
  have hp0 : (0 : ℝ) ≤ l.P.p := by linarith
  -- denominators
  obtain ⟨_, heLo, heHi, _⟩ := e_bounds hm0 hQ hx1 hxm hrel hco hu
  rw [hd, ht] at heLo
  rw [hg, hd, ht] at heHi
  set Z := ZN m l.Q x with hZdef
  set eN' := eN m l.Q x with hedef
  have hZe : Z * eN' = m := Z_mul_e
  have he0 : 0 < eN' := Nat.gcd_pos_of_pos_left _ hm0
  have hZpos : 0 < Z := Z_pos hm0
  have ht0 : 0 < l.t := by rw [← ht]; exact Int.natAbs_pos.mpr hu
  have hg0 : 0 < l.g := by rw [← hg]; exact Nat.gcd_pos_of_pos_left _ hm0
  have heHi0 : 0 < eHi l.g l.d l.Q l.t := by
    unfold eHi; apply Nat.gcd_pos_of_pos_right; positivity
  have hee : eN' ≤ eHi l.g l.d l.Q l.t := Nat.le_of_dvd heHi0 heHi
  have heLo0 : 0 < eLo l.d l.Q l.t := Nat.pos_of_dvd_of_pos heLo he0
  have heLoe : eLo l.d l.Q l.t ≤ eN' := Nat.le_of_dvd he0 heLo
  have hZR : (Z : ℝ) = m / eN' := by rw [← hZe]; push_cast; field_simp
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm16
  have hMm : (M : ℝ) ≤ m := by exact_mod_cast hm
  have hE0 : (0 : ℝ) < e := by simp only [e]; exact_mod_cast heHi0
  have hZE : (M : ℝ) / e ≤ (Z : ℝ) := by
    rw [hZR]
    calc (M : ℝ) / e ≤ (M : ℝ) / (eN' : ℝ) :=
          div_le_div_of_nonneg_left hMpos.le (by exact_mod_cast he0) (by simp only [e]; exact_mod_cast hee)
      _ ≤ m / eN' := div_le_div_of_nonneg_right hMm (by positivity)
  have hZle : (Z : ℝ) ≤ m / eLo l.d l.Q l.t := by
    rw [hZR]
    exact div_le_div_of_nonneg_left (by positivity) (by exact_mod_cast heLo0) (by exact_mod_cast heLoe)
  set T := Nat.floor ((l.P.f : ℝ) * m) with hTdef
  have hT2 : 2 ≤ T := by apply Nat.le_floor; push_cast; nlinarith
  have hT0 : 0 < T := by omega
  obtain ⟨hSm1, hSm2⟩ := S_mono_atM (eLo := eLo l.d l.Q l.t) (f := (l.P.f : ℝ)) hm heLo0 r1M
  have hSZ : Real.sqrt Z / T ≤ l.S := by
    refine le_trans ?_ (hSm1.trans hconsts.1)
    exact div_le_div_of_nonneg_right (Real.sqrt_le_sqrt hZle) (Nat.cast_nonneg _)
  have hb : 1 / (4 * Real.sqrt T) ≤ l.b₀ := hSm2.trans hconsts.2
  have hS0 : (0 : ℝ) < l.S := lt_of_le_of_lt (le_trans (by positivity) hb) hbS
  have hs0 : 0 ≤ s := by simp only [s]; linarith
  have hrpos : 0 < l.r := by rw [← hr]; exact rN_pos hZpos R 1 _
  -- the functions
  set φ : ℤ → ℝ := fun v => ((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 with hφ
  set cc : ℤ × ℤ → ℝ := fun ij => coef P.p P.c ij.1 * coef P.w P.h ij.2 with hcc
  set F : ℤ × ℤ → ℂ := fun ij => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
    ((φ v : ℝ) : ℂ) * ((cc ij : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)) with hFdef
  have hFs : HasSum F 0 := hF
  have hFb : ∀ ij, ‖F ij‖ ≤ wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) := hbd
  have hφsum : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v = 1 := by
    have h := tent_one hT0
    unfold Lumen.Fejer.tent at h
    simp only [mul_one, zero_add, ← Complex.ofReal_sum] at h
    exact Complex.ofReal_eq_one.mp h
  have hφ0 : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ φ v := by
    intro v hv
    rw [mem_Icc] at hv
    simp only [hφ]
    apply div_nonneg _ (by positivity)
    have : |(v : ℝ)| ≤ T := by
      rw [← Int.cast_abs]
      have : |v| ≤ (T : ℤ) := abs_le.mpr ⟨by omega, by omega⟩
      exact_mod_cast this
    linarith
  have hF0 : F 0 = (((P.w : ℝ) * P.p : ℝ) : ℂ) := by
    simp only [hFdef, hcc]
    have e0 : ∀ v : ℤ, ((φ v : ℝ) : ℂ) * (((coef P.p P.c (0 : ℤ × ℤ).1 * coef P.w P.h (0 : ℤ × ℤ).2 : ℝ) : ℂ) *
        WeylTop.ee ((((0 : ℤ × ℤ).1 : ℤ) : ℝ) * Y v + (((0 : ℤ × ℤ).2 : ℤ) : ℝ) * V v)) =
        (((P.w : ℝ) * P.p : ℝ) : ℂ) * ((φ v : ℝ) : ℂ) := by
      intro v
      simp [coef, WeylTop.ee]
      ring
    rw [sum_congr rfl (fun v _ => e0 v), ← mul_sum]
    have : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ)) = 1 := by exact_mod_cast hφsum
    rw [this, mul_one]
  -- the three comparison functions
  set off : ℤ × ℤ → Prop := fun ij => ij.2 + (l.N : ℤ) * ij.1 ≠ 0 with hoff
  set B1 : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else (l.S : ℝ) * wt P ij with hB1
  set B2 : ℤ × ℤ → ℝ := fun ij => if ij ≠ 0 ∧ ij.2 + (l.N : ℤ) * ij.1 = 0 then wt P ij * alpha Z R ij else 0
    with hB2
  set B3 : ℤ × ℤ → ℝ := fun ij => wt P ij * (max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / M) - s / 2) +
      max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / M) - s / 2)) with hB3
  have hwt0 := wt_nonneg P
  have hal0 := alpha_nonneg Z R
  have hal1 := alpha_le_one hZpos R
  have hB10 : ∀ ij, 0 ≤ B1 ij := fun ij => by
    simp only [hB1]; split_ifs <;> [exact le_refl 0; exact mul_nonneg hS0.le (hwt0 ij)]
  have hB20 : ∀ ij, 0 ≤ B2 ij := fun ij => by
    simp only [hB2]; split_ifs <;> [exact mul_nonneg (hwt0 ij) (hal0 ij); exact le_refl 0]
  have hB30 : ∀ ij, 0 ≤ B3 ij := fun ij => mul_nonneg (hwt0 ij) (by positivity)
  have hsw := wt_summable P hh hc
  have sB1 : Summable B1 := Summable.of_nonneg_of_le hB10 (fun ij => by
      simp only [hB1]; split_ifs <;> [exact mul_nonneg hS0.le (hwt0 ij); exact le_refl _])
    (hsw.mul_left (l.S : ℝ))
  have sB2 : Summable B2 := Summable.of_nonneg_of_le hB20 (fun ij => by
      simp only [hB2]; split_ifs
      · exact mul_le_of_le_one_right (hwt0 ij) (hal1 ij)
      · exact hwt0 ij) hsw
  have sB3 : Summable B3 := by
    have sj : Summable (fun ij : ℤ × ℤ => |coef P.p P.c ij.1| * (Real.sqrt |(ij.2 : ℝ)| * |coef P.w P.h ij.2|)) :=
      summable_prod_gen (fun i => |coef P.p P.c i|) (fun j => Real.sqrt |(j : ℝ)| * |coef P.w P.h j|)
        (coef_summable hc) (sqrt_coef_summable hh) (abs_fun_nonneg (coef P.p P.c)) (sqrt_abs_nonneg_fun (coef P.w P.h))
    have si : Summable (fun ij : ℤ × ℤ => (Real.sqrt |(ij.1 : ℝ)| * |coef P.p P.c ij.1|) * |coef P.w P.h ij.2|) :=
      summable_prod_gen (fun i => Real.sqrt |(i : ℝ)| * |coef P.p P.c i|) (fun j => |coef P.w P.h j|)
        (sqrt_coef_summable hc) (coef_summable hh) (sqrt_abs_nonneg_fun (coef P.p P.c)) (abs_fun_nonneg (coef P.w P.h))
    refine Summable.of_nonneg_of_le hB30 (fun ij => ?_)
      ((sj.mul_left (Real.sqrt (e * l.r / M))).add (si.mul_left (Real.sqrt (e * l.r * l.N / M))))
    simp only [hB3, wt]
    have k1 : max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / M) - s / 2) ≤
        Real.sqrt (e * l.r / M) * Real.sqrt |(ij.2 : ℝ)| := by
      rw [← Real.sqrt_mul (by positivity), show e * l.r / M * |(ij.2 : ℝ)| =
        e * l.r * |(ij.2 : ℝ)| / M by ring]
      exact max_le (Real.sqrt_nonneg _) (by linarith)
    have k2 : max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / M) - s / 2) ≤
        Real.sqrt (e * l.r * l.N / M) * Real.sqrt |(ij.1 : ℝ)| := by
      rw [← Real.sqrt_mul (by positivity), show e * l.r * l.N / M * |(ij.1 : ℝ)| =
        e * l.r * l.N * |(ij.1 : ℝ)| / M by ring]
      exact max_le (Real.sqrt_nonneg _) (by linarith)
    have hw := mul_nonneg (abs_nonneg (coef P.p P.c ij.1)) (abs_nonneg (coef P.w P.h ij.2))
    have := mul_le_mul_of_nonneg_left (add_le_add k1 k2) hw
    nlinarith
  -- the per-mode bound
  have hrho : ∀ ij : ℤ × ℤ, Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤ l.S + max 0 (alpha Z R ij - s) := by
    intro ij
    have := rho_split hT0 (rN_pos hZpos R ij.1 ij.2) (rN_le (Z := Z) R ij.1 ij.2) hSZ hb
    unfold alpha; simp only [s]; exact this
  have hoffb : ∀ ij : ℤ × ℤ, ij.2 + (l.N : ℤ) * ij.1 ≠ 0 →
      wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤ (l.S : ℝ) * wt P ij + B3 ij := by
    intro ij hij
    have hα := off_alphaM hMpos hZpos R l.N l.r hr hE0 hZE ij.1 ij.2 hij
    have h1 := max_split_half (s := s) hα
    have := mul_le_mul_of_nonneg_left ((hrho ij).trans (add_le_add le_rfl h1)) (hwt0 ij)
    simp only [hB3]
    linarith
  -- lower bound 1
  set Bm : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) with hBm
  have hpt : ∀ ij, Bm ij ≤ B1 ij + B2 ij + B3 ij := by
    intro ij
    simp only [hBm]
    by_cases h0 : ij = 0
    · rw [if_pos h0]; linarith [hB10 ij, hB20 ij, hB30 ij]
    rw [if_neg h0]
    have hB1' : B1 ij = (l.S : ℝ) * wt P ij := by simp only [hB1, if_neg h0]
    by_cases hl : ij.2 + (l.N : ℤ) * ij.1 = 0
    · have hB2' : B2 ij = wt P ij * alpha Z R ij := by
        have hc2 : ij ≠ 0 ∧ ij.2 + (l.N : ℤ) * ij.1 = 0 := ⟨h0, hl⟩
        simp only [hB2, if_pos hc2]
      have h1 : max 0 (alpha Z R ij - s) ≤ alpha Z R ij := max_le (hal0 ij) (by linarith)
      have := mul_le_mul_of_nonneg_left ((hrho ij).trans (add_le_add le_rfl h1)) (hwt0 ij)
      rw [hB1', hB2']
      linarith [hB30 ij]
    · have := hoffb ij hl
      rw [hB1']
      linarith [hB20 ij]
  have hBm0 : ∀ ij, 0 ≤ Bm ij := fun ij => by
    simp only [hBm]; split_ifs <;> [exact le_refl 0; exact mul_nonneg (hwt0 ij) (rho_nonneg _ _)]
  have sBm : Summable Bm := Summable.of_nonneg_of_le hBm0 hpt ((sB1.add sB2).add sB3)
  have hwp : (P.w : ℝ) * P.p ≤ ∑' ij, Bm ij :=
    master_abstract hFs sBm hF0 (by simp [hBm]) (fun ij hij => by
      simp only [hBm, if_neg hij]; exact hFb ij)
  have hsum1 : ∑' ij, Bm ij ≤ ∑' ij, B1 ij + ∑' ij, B2 ij + ∑' ij, B3 ij := by
    rw [← sB1.tsum_add sB2, ← (sB1.add sB2).tsum_add sB3]
    exact sBm.tsum_le_tsum hpt ((sB1.add sB2).add sB3)
  have eB1 : ∑' ij, B1 ij = l.S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
              (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) :=
    base_eq P hh hc hw0 hp0 l.S
  -- the line sum
  have eB2 : ∑' ij, B2 ij = 2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * l.N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)) :=
    line_B2_sum hZpos R P hh hc l.N l.r hN hr
  -- lower bound 2
  set Iv : ℤ → ℝ := fun v => ∫ u in (0 : ℝ)..1, trap P.w P.h (V v + u) * trap P.p P.c (Y v + l.N * u) with hIv
  have hline := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) (fun v => ((φ v : ℝ) : ℂ))
    (fun v (ij : ℤ × ℤ) => if ij.2 + (l.N : ℤ) * ij.1 = 0 then
        ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v) else 0)
    (fun v => ((Iv v : ℝ) : ℂ))
    (fun v _ => line_hasSum hh hhw h8 hc hcp h9 l.N (V v) (Y v))
  have hG := hline.sub hFs
  rw [sub_zero] at hG
  have hGle : ∀ ij : ℤ × ℤ, ‖(fun ij : ℤ × ℤ => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
      (if ij.2 + (l.N : ℤ) * ij.1 = 0 then
        ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v) else 0))
        ij - F ij‖ ≤ B1 ij + B3 ij := by
    intro ij
    simp only
    by_cases hl : ij.2 + (l.N : ℤ) * ij.1 = 0
    · have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
          (if ij.2 + (l.N : ℤ) * ij.1 = 0 then
            ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)
            else 0)) = F ij := by
        simp only [hFdef, hcc]
        apply sum_congr rfl; intro v _; rw [if_pos hl]
      rw [e1, sub_self, norm_zero]
      linarith [hB10 ij, hB30 ij]
    · have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
          (if ij.2 + (l.N : ℤ) * ij.1 = 0 then
            ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)
            else 0)) = 0 := by
        apply sum_eq_zero; intro v _; rw [if_neg hl, mul_zero]
      rw [e1, zero_sub, norm_neg]
      have h0 : ij ≠ 0 := by
        intro h; apply hl; rw [h]; simp
      have hB1' : B1 ij = (l.S : ℝ) * wt P ij := by simp only [hB1, if_neg h0]
      rw [hB1']
      exact (hFb ij).trans (hoffb ij hl)
  have hre := re_le_of_hasSum hG (sB1.add sB3) hGle
  rw [sB1.tsum_add sB3] at hre
  have hsumre : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) * ((Iv v : ℝ) : ℂ)).re =
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v := by
    rw [← Complex.ofReal_re (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v)]
    congr 1; push_cast; rfl
  rw [hsumre] at hre
  have hlow2 : (P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N ≤
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v := by
    calc _ = ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          ((P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N) := by
            rw [← sum_mul, hφsum, one_mul]
      _ ≤ _ := by
          apply sum_le_sum
          intro v hv
          exact mul_le_mul_of_nonneg_left (proj_lower hh hhw h8 hc hcp h9 hN (V v) (Y v)) (hφ0 v hv)
  apply max_le
  · linarith
  · linarith

/-! ## Helpers of B4: copies of builder A's `R6Final` §4 lemmas (`M`-free), suffix `7` -/

lemma sum_Icc_shift_nat7 (f : ℕ → ℝ) (N : ℕ) : ∑ k ∈ Icc (1 : ℕ) N, f k = ∑ k ∈ range N, f (k + 1) := by
  induction N with
  | zero => simp
  | succ N ih => rw [sum_Icc_succ_top (by omega), ih, sum_range_succ]

/-- Σ_{k ≥ 0} 1/(k + 65)⁴ ≤ 1/(3·64³) -/
lemma inv_pow4_tail7 : ∑' k : ℕ, 1 / ((k : ℝ) + 65) ^ 4 ≤ 1 / (3 * 64 ^ 3) := by
  have hstep : ∀ n : ℕ, ∑ k ∈ range n, 1 / ((k : ℝ) + 65) ^ 4 ≤ 1 / (3 * 64 ^ 3) - 1 / (3 * ((n : ℝ) + 64) ^ 3) := by
    intro n
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [sum_range_succ]
      have hK : (65 : ℝ) ≤ (n : ℝ) + 65 := by have := Nat.cast_nonneg (α := ℝ) n; linarith
      set K : ℝ := (n : ℝ) + 65 with hKdef
      have e1 : ((n + 1 : ℕ) : ℝ) + 64 = K := by push_cast; ring
      have e2 : (n : ℝ) + 64 = K - 1 := by ring
      rw [e1]
      rw [e2] at ih
      have key : 1 / K ^ 4 ≤ 1 / (3 * (K - 1) ^ 3) - 1 / (3 * K ^ 3) := by
        have hK1 : 0 < K - 1 := by linarith
        rw [div_sub_div _ _ (by positivity) (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
        nlinarith [mul_pos hK1 hK1, sq_nonneg (K - 1), pow_pos hK1 3, pow_pos hK1 4, pow_pos hK1 5,
          pow_pos hK1 6, pow_pos hK1 7]
      linarith
  refine Real.tsum_le_of_sum_range_le (fun k => by positivity) (fun n => ?_)
  have := hstep n
  have : 0 ≤ 1 / (3 * ((n : ℝ) + 64) ^ 3) := by positivity
  linarith

lemma line_term_le7 {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) {N r : ℕ} (hN : 1 ≤ N) (hr : 0 < r) (k : ℕ) (hk : 1 ≤ k) :
    |coef w h ((k : ℤ) * N)| * |coef p c (k : ℤ)| * Real.sqrt (Nat.gcd k r / (r : ℝ)) ≤
      1 / (π ^ 4 * h * c * (N : ℝ) ^ 2) * (1 / (k : ℝ) ^ 4) := by
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hkN : (k : ℤ) * N ≠ 0 := mul_ne_zero hk' (by exact_mod_cast (by omega : N ≠ 0))
  have h1 := coef_abs_le (w := w) hh hkN
  have h2 := coef_abs_le (w := p) hc hk'
  have h3 : Real.sqrt (Nat.gcd k r / (r : ℝ)) ≤ 1 := by
    rw [Real.sqrt_le_one, div_le_one (by exact_mod_cast hr)]
    exact_mod_cast Nat.gcd_le_right _ hr
  have hkR : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  calc |coef w h ((k : ℤ) * N)| * |coef p c (k : ℤ)| * Real.sqrt (Nat.gcd k r / (r : ℝ))
      ≤ (1 / (π ^ 2 * h * (((k : ℤ) * N : ℤ) : ℝ) ^ 2)) * (1 / (π ^ 2 * c * ((k : ℤ) : ℝ) ^ 2)) * 1 :=
        mul_le_mul (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) h3 (Real.sqrt_nonneg _) (by positivity)
    _ = 1 / (π ^ 4 * h * c * (N : ℝ) ^ 2) * (1 / (k : ℝ) ^ 4) := by
        push_cast
        field_simp

/-- the series of lower bound 1 is at most its first 64 terms plus `2/(3π⁴hcN²·64³)` -/
lemma line_series_le7 {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) {N r : ℕ} (hN : 1 ≤ N) (hr : 0 < r) :
    ∑' k : ℕ, |coef w h (((k : ℤ) + 1) * N)| * |coef p c ((k : ℤ) + 1)| *
        Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) ≤
      ∑ k ∈ Icc (1 : ℕ) 64, |coef w h ((k : ℤ) * N)| * |coef p c k| * Real.sqrt (Nat.gcd k r / (r : ℝ)) +
        2 / (3 * π ^ 4 * h * c * (N : ℝ) ^ 2 * 64 ^ 3) := by
  set f : ℕ → ℝ := fun k => |coef w h ((k : ℤ) * N)| * |coef p c (k : ℤ)| * Real.sqrt (Nat.gcd k r / (r : ℝ))
    with hf
  have hf0 : ∀ k, 0 ≤ f k := fun k => by positivity
  have hshift : ∀ k : ℕ, |coef w h (((k : ℤ) + 1) * N)| * |coef p c ((k : ℤ) + 1)| *
      Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) = f (k + 1) := by
    intro k; simp only [hf]; push_cast; ring_nf
  simp only [hshift]
  set C := 1 / (π ^ 4 * h * c * (N : ℝ) ^ 2) with hC
  have hC0 : 0 < C := by
    have : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    positivity
  have hle : ∀ k : ℕ, f (k + 1) ≤ C * (1 / ((k : ℝ) + 1) ^ 4) := by
    intro k; have := line_term_le7 (w := w) (p := p) hh hc hN hr (k + 1) (by omega); push_cast at this; exact this
  have hs4 : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 4) := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 4))
    simpa using this
  have hs : Summable (fun k : ℕ => f (k + 1)) :=
    Summable.of_nonneg_of_le (fun k => hf0 _) hle (hs4.mul_left C)
  rw [← hs.sum_add_tsum_nat_add 64, sum_Icc_shift_nat7]
  have htail : ∑' k : ℕ, f (k + 64 + 1) ≤ C * (1 / (3 * 64 ^ 3)) := by
    have hs65 : Summable (fun k : ℕ => C * (1 / ((k : ℝ) + 65) ^ 4)) := by
      have := (summable_nat_add_iff 65).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 4))
      exact (by simpa using this : Summable (fun k : ℕ => 1 / ((k : ℝ) + 65) ^ 4)).mul_left C
    calc ∑' k : ℕ, f (k + 64 + 1) ≤ ∑' k : ℕ, C * (1 / ((k : ℝ) + 65) ^ 4) := by
          refine (Summable.of_nonneg_of_le (fun k => hf0 _) (fun k => ?_) hs65).tsum_le_tsum (fun k => ?_) hs65
          · have := hle (k + 64); push_cast at this; rw [show (k : ℝ) + 64 + 1 = k + 65 by ring] at this
            exact this
          · have := hle (k + 64); push_cast at this; rw [show (k : ℝ) + 64 + 1 = k + 65 by ring] at this
            exact this
      _ = C * ∑' k : ℕ, 1 / ((k : ℝ) + 65) ^ 4 := tsum_mul_left
      _ ≤ C * (1 / (3 * 64 ^ 3)) := mul_le_mul_of_nonneg_left inv_pow4_tail7 hC0.le
  have : C * (1 / (3 * 64 ^ 3)) ≤ 2 / (3 * π ^ 4 * h * c * (N : ℝ) ^ 2 * 64 ^ 3) := by
    rw [hC]
    have : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [show (0 : ℝ) < π ^ 4 * h * c * (N : ℝ) ^ 2 * (3 * 64 ^ 3) by positivity]
  linarith

/-- the extra charge of H1 along one axis, against its finite form -/
lemma ex_tail_le7 {w h : ℝ} (hh : 0 < h) (N : ℕ) (hN : 1 ≤ N) {a b s' : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (hs : 0 ≤ s') :
    ∑' j : ℤ, |coef w h j| * max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') ≤
      2 * ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| * max 0 (Real.sqrt (a * j / b) - s') +
        4 * Real.sqrt (a / b) / (Real.sqrt N * π ^ 2 * h) := by
  set f : ℤ → ℝ := fun j => |coef w h j| * max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') with hf
  have hf0 : ∀ j, 0 ≤ f j := fun j => mul_nonneg (abs_nonneg _) (le_max_left _ _)
  have hfle : ∀ j : ℤ, f j ≤ Real.sqrt (a / b) * (Real.sqrt |(j : ℝ)| * |coef w h j|) := by
    intro j
    simp only [hf]
    have : max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') ≤ Real.sqrt (a / b) * Real.sqrt |(j : ℝ)| := by
      rw [← Real.sqrt_mul (by positivity), show a / b * |(j : ℝ)| = a * |(j : ℝ)| / b by ring]
      exact max_le (Real.sqrt_nonneg _) (by linarith)
    have := mul_le_mul_of_nonneg_left this (abs_nonneg (coef w h j))
    linarith
  have hgs : Summable (fun j : ℤ => Real.sqrt (a / b) * (Real.sqrt |(j : ℝ)| * |coef w h j|)) :=
    (sqrt_coef_summable (w := w) hh).mul_left _
  have hfs : Summable f := Summable.of_nonneg_of_le hf0 hfle hgs
  have hev : ∀ j, f (-j) = f j := fun j => by simp only [hf, coef_even, Int.cast_neg, abs_neg]
  have h00 : f 0 = 0 := by
    simp only [hf, Int.cast_zero, abs_zero, mul_zero, zero_div, Real.sqrt_zero, zero_sub]
    rw [max_eq_left (by linarith), mul_zero]
  have hite : ∑' j, f j = ∑' j : ℤ, (if j = 0 then 0 else f j) := by
    apply tsum_congr; intro j; split_ifs with h0
    · rw [h0, h00]
    · rfl
  show ∑' j, f j ≤ _
  rw [hite, even_split f hev hf0 hfs N]
  have hfin : ∑ j ∈ Icc (1 : ℕ) N, f j = ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| * max 0 (Real.sqrt (a * j / b) - s') := by
    apply sum_congr rfl; intro j _; simp only [hf, Int.cast_natCast, Nat.abs_cast]
  rw [hfin]
  have htail : ∑' n : ℤ, (if (N : ℤ) < |n| then f n else 0) ≤
      Real.sqrt (a / b) * ∑' n : ℤ, (if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) := by
    rw [← tsum_mul_left]
    have hs1 : Summable (fun n : ℤ => if (N : ℤ) < |n| then f n else 0) :=
      Summable.of_nonneg_of_le (fun n => by split_ifs <;> [exact hf0 n; exact le_refl 0])
        (fun n => by split_ifs <;> [exact le_refl _; exact hf0 n]) hfs
    have hs2 : Summable (fun n : ℤ => Real.sqrt (a / b) *
        (if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0)) := by
      refine Summable.of_nonneg_of_le (fun n => ?_) (fun n => ?_) hgs
      · split_ifs <;> positivity
      · split_ifs
        · exact le_refl _
        · rw [mul_zero]; positivity
    refine hs1.tsum_le_tsum (fun n => ?_) hs2
    split_ifs
    · exact hfle n
    · rw [mul_zero]
  have h2 := (coef_tails (w := w) hh N hN).2
  have h3 := mul_le_mul_of_nonneg_left h2 (Real.sqrt_nonneg (a / b))
  have e : Real.sqrt (a / b) * (4 / (π ^ 2 * h * Real.sqrt N)) = 4 * Real.sqrt (a / b) / (Real.sqrt N * π ^ 2 * h) := by
    field_simp
  linarith

lemma tsum_split_y7 {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) :
    ∑' i : ℤ, |coef p c i| = p + ∑' i : ℤ, (if i = 0 then 0 else |coef p c i|) := by
  rw [tsum_split0 _ (coef_summable hc)]
  simp [coef, abs_of_nonneg hp0]

/-- `Σ' wt·a(j) = (Σ' y)(Σ' x·a)` -/
lemma tsum_wt_right7 (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (a : ℤ → ℝ) (ha0 : ∀ j, 0 ≤ a j)
    (hs : Summable (fun j : ℤ => |coef P.w P.h j| * a j)) :
    ∑' ij : ℤ × ℤ, wt P ij * a ij.2 = (∑' i : ℤ, |coef P.p P.c i|) * ∑' j : ℤ, |coef P.w P.h j| * a j := by
  have hn1 : Summable (fun n : ℤ => ‖|coef P.p P.c n|‖) := by simpa using coef_summable (w := (P.p : ℝ)) hc
  have hn2 : Summable (fun n : ℤ => ‖|coef P.w P.h n| * a n‖) := by
    refine hs.congr (fun n => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (abs_nonneg _) (ha0 n))]
  rw [tsum_prod_gen (fun n => |coef P.p P.c n|) (fun n => |coef P.w P.h n| * a n) hn1 hn2]
  apply tsum_congr; intro ij; simp only [wt]; ring

lemma tsum_wt_left7 (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (b : ℤ → ℝ) (hb0 : ∀ i, 0 ≤ b i)
    (hs : Summable (fun i : ℤ => |coef P.p P.c i| * b i)) :
    ∑' ij : ℤ × ℤ, wt P ij * b ij.1 = (∑' i : ℤ, |coef P.p P.c i| * b i) * ∑' j : ℤ, |coef P.w P.h j| := by
  have hn1 : Summable (fun n : ℤ => ‖|coef P.p P.c n| * b n‖) := by
    refine hs.congr (fun n => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (abs_nonneg _) (hb0 n))]
  have hn2 : Summable (fun n : ℤ => ‖|coef P.w P.h n|‖) := by simpa using coef_summable (w := (P.w : ℝ)) hh
  rw [tsum_prod_gen (fun n => |coef P.p P.c n| * b n) (fun n => |coef P.w P.h n|) hn1 hn2]
  apply tsum_congr; intro ij; simp only [wt]; ring

lemma ex_summable7 {w h : ℝ} (hh : 0 < h) {a b s' : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (hs : 0 ≤ s') :
    Summable (fun j : ℤ => |coef w h j| * max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s')) := by
  refine Summable.of_nonneg_of_le (fun j => mul_nonneg (abs_nonneg _) (le_max_left _ _)) (fun j => ?_)
    ((sqrt_coef_summable (w := w) hh).mul_left (Real.sqrt (a / b)))
  have : max 0 (Real.sqrt (a * |(j : ℝ)| / b) - s') ≤ Real.sqrt (a / b) * Real.sqrt |(j : ℝ)| := by
    rw [← Real.sqrt_mul (by positivity), show a / b * |(j : ℝ)| = a * |(j : ℝ)| / b by ring]
    exact max_le (Real.sqrt_nonneg _) (by linarith)
  have := mul_le_mul_of_nonneg_left this (abs_nonneg (coef w h j))
  linarith

lemma sqrt4096_7 : Real.sqrt ((4096 : ℕ) : ℝ) = 64 := by
  rw [show ((4096 : ℕ) : ℝ) = 64 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## B4 -/

/-- B4 `line_excludesM`: a checked retest at `M` excludes its denominator: the finite form `Line4.OKM` contradicts
B3 (sums to 64 and 4096 plus the tails of PG §§4, 6 dominate the series; round 6 has the same step for `M = 16·10⁶`
in its leg 15) -/
theorem line_excludesM (M : ℕ) (hM : 16000000 ≤ M) {m x : ℕ} {A u : ℤ} (l : Line4) (hok : Line4.OKM M l)
    (hm : M ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r) (hu : u ≠ 0) (hN : 1 ≤ l.N) : False := by
  simp only [Line4.OKM] at hok
  obtain ⟨hS, hc1, hc2, hbS, hineq⟩ := hok
  have hbSR : (l.b₀ : ℝ) < l.S := by exact_mod_cast hbS
  have hf := fixed_lineM M hM l hm hA hx1 hxm hL hg hd hQ hrel hco ht hS ⟨hc1, hc2⟩ R hR hr hu hN hbSR
  simp only at hf
  have hS2 := hS
  simp only [SideOK] at hS2
  obtain ⟨_, _, _, s4, s5, s6, s7, _, _, _, _⟩ := hS2
  have hh : (0 : ℝ) < l.P.h := by exact_mod_cast s4
  have hc : (0 : ℝ) < l.P.c := by exact_mod_cast s6
  have hhw : (l.P.h : ℝ) ≤ l.P.w := by exact_mod_cast s5
  have hcp : (l.P.c : ℝ) ≤ l.P.p := by exact_mod_cast s7
  have hw0 : (0 : ℝ) ≤ l.P.w := by linarith
  have hp0 : (0 : ℝ) ≤ l.P.p := by linarith
  have hm16 : 16000000 ≤ m := le_trans hM hm
  have hm0 : 0 < m := by omega
  have hrpos : 0 < l.r := by rw [← hr]; exact rN_pos (Z_pos hm0) R 1 _
  have hs0 : (0 : ℝ) ≤ ((l.S : ℝ) - l.b₀) / 2 := by linarith
  have hE0 : (0 : ℝ) ≤ (eHi l.g l.d l.Q l.t : ℝ) := Nat.cast_nonneg _
  have hMR16 : (16000000 : ℝ) ≤ M := by exact_mod_cast hM
  have hMpos : (0 : ℝ) < M := by linarith
  set s2 := ((l.S : ℝ) - l.b₀) / 2 with hs2
  -- the two extra sums
  set aJ : ℤ → ℝ := fun j => max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * |(j : ℝ)| / M) - s2)
    with haJ
  set bI : ℤ → ℝ := fun i => max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N * |(i : ℝ)| / M) - s2)
    with hbI
  have haJ0 : ∀ j, 0 ≤ aJ j := fun j => le_max_left _ _
  have hbI0 : ∀ i, 0 ≤ bI i := fun i => le_max_left _ _
  have sJ := ex_summable7 (w := (l.P.w : ℝ)) hh (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r) (b := (M : ℝ))
    (by positivity) hMpos hs0
  have sI := ex_summable7 (w := (l.P.p : ℝ)) hc (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N) (b := (M : ℝ))
    (by positivity) hMpos hs0
  have hsplit : ∑' ij : ℤ × ℤ, wt l.P ij * (aJ ij.2 + bI ij.1) =
      ∑' ij : ℤ × ℤ, wt l.P ij * aJ ij.2 + ∑' ij : ℤ × ℤ, wt l.P ij * bI ij.1 := by
    have hwJ : Summable (fun ij : ℤ × ℤ => wt l.P ij * aJ ij.2) := by
      have := tsum_wt_right7 l.P hh hc aJ haJ0 sJ
      have h1 : Summable (fun ij : ℤ × ℤ => |coef l.P.p l.P.c ij.1| * (|coef l.P.w l.P.h ij.2| * aJ ij.2)) :=
        summable_prod_gen (fun i => |coef l.P.p l.P.c i|) (fun j => |coef l.P.w l.P.h j| * aJ j)
          (coef_summable hc) sJ (abs_fun_nonneg _) (fun j => mul_nonneg (abs_nonneg _) (haJ0 j))
      exact h1.congr (fun ij => by simp only [wt]; ring)
    have hwI : Summable (fun ij : ℤ × ℤ => wt l.P ij * bI ij.1) := by
      have h1 : Summable (fun ij : ℤ × ℤ => (|coef l.P.p l.P.c ij.1| * bI ij.1) * |coef l.P.w l.P.h ij.2|) :=
        summable_prod_gen (fun i => |coef l.P.p l.P.c i| * bI i) (fun j => |coef l.P.w l.P.h j|)
          sI (coef_summable hh) (fun i => mul_nonneg (abs_nonneg _) (hbI0 i)) (abs_fun_nonneg _)
      exact h1.congr (fun ij => by simp only [wt]; ring)
    rw [← hwJ.tsum_add hwI]
    apply tsum_congr; intro ij; ring
  have hJ := tsum_wt_right7 l.P hh hc aJ haJ0 sJ
  have hI := tsum_wt_left7 l.P hh hc bI hbI0 sI
  rw [tsum_split_y7 hc hp0] at hJ
  have hxsum : ∑' j : ℤ, |coef l.P.w l.P.h j| = l.P.w + ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|) :=
    tsum_split_y7 hh hw0
  rw [hxsum] at hI
  have eJ := ex_tail_le7 (w := (l.P.w : ℝ)) hh 4096 (by norm_num) (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r)
    (b := (M : ℝ)) (by positivity) hMpos hs0
  have eI := ex_tail_le7 (w := (l.P.p : ℝ)) hc 4096 (by norm_num) (a := (eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N)
    (b := (M : ℝ)) (by positivity) hMpos hs0
  rw [sqrt4096_7] at eJ eI
  have hU := U_le (w := (l.P.w : ℝ)) hh 4096 (by norm_num)
  have hV := U_le (w := (l.P.p : ℝ)) hc 4096 (by norm_num)
  have hU0 : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|) :=
    tsum_nonneg (fun j => by split_ifs <;> [exact le_refl 0; exact abs_nonneg _])
  have hV0 : 0 ≤ ∑' i : ℤ, (if i = 0 then 0 else |coef l.P.p l.P.c i|) :=
    tsum_nonneg (fun j => by split_ifs <;> [exact le_refl 0; exact abs_nonneg _])
  have hJ0 : 0 ≤ ∑' j : ℤ, |coef l.P.w l.P.h j| * aJ j := tsum_nonneg (fun j => mul_nonneg (abs_nonneg _) (haJ0 j))
  have hI0 : 0 ≤ ∑' i : ℤ, |coef l.P.p l.P.c i| * bI i := tsum_nonneg (fun j => mul_nonneg (abs_nonneg _) (hbI0 j))
  have hL1 := line_series_le7 (w := (l.P.w : ℝ)) (p := (l.P.p : ℝ)) hh hc hN hrpos
  have hS0 : (0 : ℝ) < l.S := by
    have : 0 < 1 / (4 * Real.sqrt ((l.P.f : ℝ) * M - 1)) := by
      have hf16 : (2 : ℝ) < (l.P.f : ℝ) * 16000000 := by
        simp only [SideOK] at hS; exact_mod_cast hS.1
      have hf1 : (2 : ℝ) < (l.P.f : ℝ) * M := by
        have hfpos : (0 : ℝ) < l.P.f := by linarith
        have := mul_le_mul_of_nonneg_left hMR16 hfpos.le
        linarith
      have : 0 < Real.sqrt ((l.P.f : ℝ) * M - 1) := Real.sqrt_pos.mpr (by linarith)
      positivity
    linarith
  -- the base
  have hbase : (l.S : ℝ) * (((l.P.w : ℝ) + ∑' j : ℤ, if j = 0 then 0 else |coef l.P.w l.P.h j|) *
           ((l.P.p : ℝ) + ∑' i : ℤ, if i = 0 then 0 else |coef l.P.p l.P.c i|) - l.P.w * l.P.p) ≤
      (l.S : ℝ) * (((l.P.w : ℝ) + (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef l.P.w l.P.h j| +
          2 / (π ^ 2 * l.P.h * ((4096 : ℕ) : ℝ)))) *
        ((l.P.p : ℝ) + (2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef l.P.p l.P.c i| +
          2 / (π ^ 2 * l.P.c * ((4096 : ℕ) : ℝ)))) - l.P.w * l.P.p) := by
    apply mul_le_mul_of_nonneg_left _ hS0.le
    have := mul_le_mul (add_le_add (le_refl (l.P.w : ℝ)) hU) (add_le_add (le_refl (l.P.p : ℝ)) hV)
      (add_nonneg hp0 hV0) (add_nonneg hw0 (hU0.trans hU))
    linarith only [this]
  have hprodJ := mul_le_mul (add_le_add (le_refl (l.P.p : ℝ)) hV) eJ hJ0 (add_nonneg hp0 (hV0.trans hV))
  have hprodI : (∑' i : ℤ, |coef l.P.p l.P.c i| * bI i) *
      ((l.P.w : ℝ) + ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|)) ≤
      ((l.P.w : ℝ) + (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef l.P.w l.P.h j| +
          2 / (π ^ 2 * l.P.h * ((4096 : ℕ) : ℝ)))) *
      (2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef l.P.p l.P.c i| *
          max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N * i / M) - s2) +
        4 * Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N / M) / (64 * π ^ 2 * l.P.c)) := by
    rw [mul_comm]
    exact mul_le_mul (add_le_add (le_refl (l.P.w : ℝ)) hU) eI hI0 (add_nonneg hw0 (hU0.trans hU))
  have hmax := max_le_max (show (l.P.w : ℝ) * l.P.p - 2 * (∑ k ∈ Icc (1 : ℕ) 64,
      |coef l.P.w l.P.h ((k : ℤ) * l.N)| * |coef l.P.p l.P.c k| * Real.sqrt (Nat.gcd k l.r / (l.r : ℝ)) +
      2 / (3 * π ^ 4 * (l.P.h : ℝ) * l.P.c * (l.N : ℝ) ^ 2 * 64 ^ 3)) ≤
      (l.P.w : ℝ) * l.P.p - 2 * ∑' k : ℕ, |coef l.P.w l.P.h (((k : ℤ) + 1) * l.N)| * |coef l.P.p l.P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)) by linarith only [hL1])
    (le_refl ((l.P.w : ℝ) - (1 - l.P.p) * (Nat.ceil ((l.N : ℝ) * (l.P.w + l.P.h)) : ℝ) / l.N))
  have hf' : max ((l.P.w : ℝ) * l.P.p - 2 * ∑' k : ℕ, |coef l.P.w l.P.h (((k : ℤ) + 1) * l.N)| *
        |coef l.P.p l.P.c ((k : ℤ) + 1)| * Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)))
      ((l.P.w : ℝ) - (1 - l.P.p) * (Nat.ceil ((l.N : ℝ) * (l.P.w + l.P.h)) : ℝ) / l.N) ≤
      (l.S : ℝ) * (((l.P.w : ℝ) + ∑' j : ℤ, if j = 0 then 0 else |coef l.P.w l.P.h j|) *
           ((l.P.p : ℝ) + ∑' i : ℤ, if i = 0 then 0 else |coef l.P.p l.P.c i|) - l.P.w * l.P.p) +
      (((l.P.p : ℝ) + ∑' i : ℤ, (if i = 0 then 0 else |coef l.P.p l.P.c i|)) *
          ∑' j : ℤ, |coef l.P.w l.P.h j| * aJ j +
        (∑' i : ℤ, |coef l.P.p l.P.c i| * bI i) *
          ((l.P.w : ℝ) + ∑' j : ℤ, (if j = 0 then 0 else |coef l.P.w l.P.h j|))) := by
    rw [← hJ, ← hI, ← hsplit]
    exact hf
  have hchain := hmax.trans (hf'.trans (add_le_add hbase (add_le_add hprodJ hprodI)))
  rw [← add_assoc] at hchain
  set Ux : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef (l.P.w : ℝ) (l.P.h : ℝ) (j : ℤ)| +
    2 / (π ^ 2 * (l.P.h : ℝ) * ((4096 : ℕ) : ℝ)) with hUx
  set Vy : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef (l.P.p : ℝ) (l.P.c : ℝ) (i : ℤ)| +
    2 / (π ^ 2 * (l.P.c : ℝ) * ((4096 : ℕ) : ℝ)) with hVy
  set L2 : ℝ := (l.P.w : ℝ) - (1 - l.P.p) * (Nat.ceil ((l.N : ℝ) * (l.P.w + l.P.h)) : ℝ) / l.N with hL2
  set L1 : ℝ := (l.P.w : ℝ) * l.P.p - 2 * (∑ k ∈ Icc (1 : ℕ) 64, |coef l.P.w l.P.h ((k : ℤ) * l.N)| *
    |coef l.P.p l.P.c k| * Real.sqrt (Nat.gcd k l.r / (l.r : ℝ)) +
    2 / (3 * π ^ 4 * (l.P.h : ℝ) * l.P.c * (l.N : ℝ) ^ 2 * 64 ^ 3)) with hL1d
  set exJ : ℝ := 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef (l.P.w : ℝ) (l.P.h : ℝ) (j : ℤ)| *
    max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * j / M) - s2) +
    4 * Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r / M) / (64 * π ^ 2 * l.P.h) with hexJ
  set exI : ℝ := 2 * ∑ i ∈ Icc (1 : ℕ) 4096, |coef (l.P.p : ℝ) (l.P.c : ℝ) (i : ℤ)| *
    max 0 (Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N * i / M) - s2) +
    4 * Real.sqrt ((eHi l.g l.d l.Q l.t : ℝ) * l.r * l.N / M) / (64 * π ^ 2 * l.P.c) with hexI
  clear_value Ux Vy L1 L2 exJ exI
  exact lt_irrefl _ (hineq.trans_le hchain)

end F12S.R7
