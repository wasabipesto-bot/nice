import R6Split
import R6Joint
import R6LedgerDefs

/-!
# Round 6, leg 9: soundness of one row (J1 of `F12S/DESIGN-ROUND6.md` §2.2)

J1 is proved as `row_sound'`: the frozen `row_sound` plus `(hu : u ≠ 0)` (see `NOTES-A.md`: `Row.OK` does not
exclude `t = 0`, and the master inequality needs `u ≠ 0`). Chain: C1 `master` → D3 `split'` → (finite costs:
T6 `coef_tails`, D4 `axis_le'`, E4 `box_le'`, the row's own F2 bound) → μ ≤ `lineEx` → G1 `line_le` →
G2 `far_line` / G3 `line_tail` with N6 → `r ≤ cap` → N7 with A7 `elim5`.
-/

namespace F12S.R6

open Real Finset F12S

/-! ## Finite sums against `tsum` over ℤ -/

lemma sum_Icc_shift (f : ℤ → ℝ) (N : ℕ) :
    ∑ j ∈ Icc (1 : ℕ) N, f j = ∑ k ∈ range N, f ((k : ℤ) + 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_Icc_succ_top (by omega), ih, sum_range_succ]
    push_cast; ring_nf

/-- an even function: the sum over `n ≠ 0` is twice the sum through `N` plus the tail `|n| > N` -/
lemma even_split (f : ℤ → ℝ) (hev : ∀ n, f (-n) = f n) (h0 : ∀ n, 0 ≤ f n) (hs : Summable f) (N : ℕ) :
    ∑' n : ℤ, (if n = 0 then 0 else f n) =
      2 * ∑ j ∈ Icc (1 : ℕ) N, f j + ∑' n : ℤ, (if (N : ℤ) < |n| then f n else 0) := by
  have hinj : Function.Injective (fun k : ℕ => (k : ℤ) + 1) := by intro a b h; simp only at h; omega
  have hsk : Summable (fun k : ℕ => f ((k : ℤ) + 1)) := hs.comp_injective hinj
  have hg := hasSum_int_even (h := fun n : ℤ => if n = 0 then 0 else f n) (by simp)
    (fun n => by
      show (if -n = 0 then 0 else f (-n)) = (if n = 0 then 0 else f n)
      simp only [neg_eq_zero, hev])
    (hsk.congr (fun k => by beta_reduce; rw [if_neg (by omega)]))
  have hhs : Summable (fun k : ℕ => (fun n : ℤ => if (N : ℤ) < |n| then f n else 0) ((k : ℤ) + 1)) :=
    Summable.of_nonneg_of_le (fun k => by beta_reduce; split_ifs <;> [exact h0 _; exact le_refl 0])
      (fun k => by beta_reduce; split_ifs <;> [exact le_refl _; exact h0 _]) hsk
  have hh := hasSum_int_even (h := fun n : ℤ => if (N : ℤ) < |n| then f n else 0) (by simp)
    (fun n => by simp only [abs_neg, hev]) hhs
  rw [hg.tsum_eq, hh.tsum_eq]
  have e1 : ∑' k : ℕ, (fun n : ℤ => if n = 0 then 0 else f n) ((k : ℤ) + 1) = ∑' k : ℕ, f ((k : ℤ) + 1) := by
    apply tsum_congr; intro k; beta_reduce; rw [if_neg (by omega)]
  rw [e1, ← hsk.sum_add_tsum_nat_add N, ← hhs.sum_add_tsum_nat_add N, sum_Icc_shift]
  have e2 : ∑ k ∈ range N, (fun n : ℤ => if (N : ℤ) < |n| then f n else 0) ((k : ℤ) + 1) = 0 := by
    apply sum_eq_zero; intro k hk; rw [mem_range] at hk; beta_reduce
    rw [if_neg]; rw [abs_of_nonneg (by omega)]; omega
  have e3 : ∑' k : ℕ, (fun n : ℤ => if (N : ℤ) < |n| then f n else 0) (((k + N : ℕ) : ℤ) + 1) =
      ∑' k : ℕ, f (((k + N : ℕ) : ℤ) + 1) := by
    apply tsum_congr; intro k; beta_reduce; rw [if_pos]; rw [abs_of_nonneg (by omega)]; push_cast; omega
  rw [e2, e3]
  ring

lemma coef_even (w h : ℝ) : ∀ n : ℤ, |coef w h (-n)| = |coef w h n| := fun n => by rw [coef_neg]

/-- the full axis sum is at most the row's finite expression (T6) -/
lemma U_le {w h : ℝ} (hh : 0 < h) (N : ℕ) (hN : 1 ≤ N) :
    ∑' j : ℤ, (if j = 0 then 0 else |coef w h j|) ≤
      2 * ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| + 2 / (π ^ 2 * h * N) := by
  rw [even_split (fun j => |coef w h j|) (coef_even w h) (fun _ => abs_nonneg _) (coef_summable hh) N]
  have := (coef_tails (w := w) hh N hN).1
  linarith

lemma axis_tail_le {w h : ℝ} (hh : 0 < h) (N : ℕ) (hN : 1 ≤ N) {Z₀ s : ℝ} (hZ0 : 0 < Z₀) (hs : 0 ≤ s) :
    ∑' j : ℤ, (if j = 0 then 0 else |coef w h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s)) ≤
      2 * ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| * max 0 (Real.sqrt ((j : ℝ) / Z₀) - s) +
        4 / (π ^ 2 * h * Real.sqrt N) / Real.sqrt Z₀ := by
  set f : ℤ → ℝ := fun j => |coef w h j| * max 0 (Real.sqrt (|(j : ℝ)| / Z₀) - s) with hf
  have hf0 : ∀ j, 0 ≤ f j := fun j => mul_nonneg (abs_nonneg _) (le_max_left _ _)
  have hfle : ∀ j : ℤ, f j ≤ Real.sqrt |(j : ℝ)| * |coef w h j| / Real.sqrt Z₀ := by
    intro j
    simp only [hf]
    rw [mul_comm (Real.sqrt _), mul_div_assoc, ← Real.sqrt_div (abs_nonneg _)]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    exact max_le (Real.sqrt_nonneg _) (by linarith)
  have hgs : Summable (fun j : ℤ => Real.sqrt |(j : ℝ)| * |coef w h j| / Real.sqrt Z₀) :=
    (sqrt_coef_summable (w := w) hh).div_const _
  have hfs : Summable f := Summable.of_nonneg_of_le hf0 hfle hgs
  have hev : ∀ j, f (-j) = f j := fun j => by simp only [hf, coef_even, Int.cast_neg, abs_neg]
  rw [even_split f hev hf0 hfs N]
  have hfin : ∑ j ∈ Icc (1 : ℕ) N, f j = ∑ j ∈ Icc (1 : ℕ) N, |coef w h j| * max 0 (Real.sqrt ((j : ℝ) / Z₀) - s) := by
    apply sum_congr rfl; intro j _; simp only [hf, Int.cast_natCast, Nat.abs_cast]
  rw [hfin]
  have htail : ∑' n : ℤ, (if (N : ℤ) < |n| then f n else 0) ≤
      (∑' n : ℤ, (if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0)) / Real.sqrt Z₀ := by
    rw [← tsum_div_const]
    have hs1 : Summable (fun n : ℤ => if (N : ℤ) < |n| then f n else 0) :=
      Summable.of_nonneg_of_le (fun n => by split_ifs <;> [exact hf0 n; exact le_refl 0])
        (fun n => by split_ifs <;> [exact le_refl _; exact hf0 n]) hfs
    have hs2 : Summable (fun n : ℤ => (if (N : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) /
        Real.sqrt Z₀) := by
      refine Summable.of_nonneg_of_le (fun n => ?_) (fun n => ?_) hgs
      · split_ifs <;> positivity
      · split_ifs
        · exact le_refl _
        · rw [zero_div]; positivity
    refine hs1.tsum_le_tsum (fun n => ?_) hs2
    split_ifs
    · exact hfle n
    · rw [zero_div]
  have := (coef_tails (w := w) hh N hN).2
  have := div_le_div_of_nonneg_right this (Real.sqrt_nonneg Z₀)
  linarith

/-! ## Small facts -/

lemma one_one_mem_boxDirs : ((1 : ℕ), (1 : ℤ)) ∈ boxDirs I₀ := by
  simp [boxDirs, I₀]

lemma mem_boxDirs_of {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL : L ≤ I₀) (hn : n ≠ 0) (hn' : |n| ≤ I₀)
    (hcop : Int.gcd L n = 1) : ((L, n) : ℕ × ℤ) ∈ boxDirs I₀ := by
  unfold boxDirs
  rw [mem_filter, mem_product, mem_Icc, mem_Icc]
  exact ⟨⟨⟨hL1, hL⟩, abs_le.mp hn'⟩, hn, hcop⟩

lemma rN_dvd (Z : ℕ) (R L n : ℤ) : rN Z R L n ∣ Z := by
  unfold rN; rw [igcd]; exact Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _)

/-- the class sums for every integer residue, from the ones for `v < q` -/
lemma classes_int (r : Row) (hcl : r.classes) :
    ∀ q ∈ Icc 2 Qmax, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ D ∈ (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), (r.Cd D : ℝ) ≤ (r.Hq q : ℝ) := by
  intro q hq hpp h5 v hv
  have hq0 : (0 : ℤ) < q := by rw [mem_Icc] at hq; exact_mod_cast (by omega : 0 < q)
  set v' : ℕ := (v % q).toNat with hv'
  have hv'z : (v' : ℤ) = v % q := Int.toNat_of_nonneg (Int.emod_nonneg _ hq0.ne')
  have hvr : v' ∈ range q := by
    rw [mem_range]; have := Int.emod_lt_of_pos v hq0; omega
  have hcop : Nat.Coprime v' q := by
    have h1 : Int.gcd v q = 1 := Int.isCoprime_iff_gcd_eq_one.mp hv
    have h2 : Int.gcd (v % q) q = Int.gcd v q := Int.gcd_emod v q
    rw [← hv'z, Int.gcd_natCast_natCast] at h2
    rw [Nat.Coprime, h2, h1]
  have H := hcl q hq hpp h5 v' hvr hcop
  have hfilt : (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) =
      (boxDirs I₀).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * (v' : ℕ)) := by
    apply filter_congr
    intro D _
    have e : (D.1 : ℤ) + D.2 * v = ((D.1 : ℤ) + D.2 * (v' : ℕ)) + q * (D.2 * (v / q)) := by
      rw [hv'z]; have := Int.emod_def v q; linear_combination (-D.2) * this
    rw [e]
    exact dvd_add_left (dvd_mul_right _ _)
  rw [hfilt]
  have := (Rat.cast_le (K := ℝ)).mpr H
  push_cast at this
  exact this

/-! ## J1 -/

/-- J1 (soundness of one row, from groups A–G): the frozen `row_sound` plus `u ≠ 0` (see `NOTES-A.md`) -/
theorem row_sound' (r : Row) (surv : List (ℕ × ℤ)) (hOK : r.OK surv) {m x : ℕ} {A u : ℤ}
    (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x)
    (hg : gN m x = r.g) (hd : dN m x = r.d) (hg1 : 1 < r.g) (hQ : 1 ≤ r.Q)
    (hrel : (r.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (r.Q : ℤ) A = 1)
    (ht : u.natAbs = r.t) (hu : u ≠ 0) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ D ∈ surv, rN (ZN m r.Q x) R D.1 D.2 ≤ r.cap D := by
  obtain ⟨hside, hconsts, hchords, hclasses, hbudget, hlines, helim⟩ := hOK
  obtain ⟨hSide, hmu, hbS, hZ0big⟩ := hside
  have hm0 : 0 < m := by omega
  have hS' : SideOK (gN m x) r.Q u.natAbs r.P := by rw [hg, ht]; exact hSide
  obtain ⟨R, hR, hmaster⟩ := master r.P hm hA hx1 hxm (by rw [hg]; exact hg1) hL hQ hrel hco hu hS'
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
  have hZ0pos : 0 < r.Z₀ := by omega
  have heHi0 : 0 < eHi r.g r.d r.Q r.t := by
    rcases Nat.eq_zero_or_pos (eHi r.g r.d r.Q r.t) with h0 | h0
    · exfalso; have : r.Z₀ = 0 := by unfold Row.Z₀; rw [h0, Nat.div_zero]
      omega
    · exact h0
  have hee : e ≤ eHi r.g r.d r.Q r.t := Nat.le_of_dvd heHi0 heHi
  have hZ0Z : r.Z₀ ≤ Z := by
    unfold Row.Z₀; rw [hZdef]; unfold ZN; rw [← hedef]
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
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hT2 : 2 ≤ T := by
    apply Nat.le_floor; push_cast; nlinarith
  have hT0 : 0 < T := by omega
  obtain ⟨hSm1, hSm2⟩ := S_mono (eLo := eLo r.d r.Q r.t) (f := (r.P.f : ℝ)) hm heLo0 r1
  have hSZ : Real.sqrt Z / T ≤ r.S := by
    refine le_trans ?_ (hSm1.trans hconsts.1)
    exact div_le_div_of_nonneg_right (Real.sqrt_le_sqrt hZle) (Nat.cast_nonneg _)
  have hb : 1 / (4 * Real.sqrt T) ≤ r.b₀ := hSm2.trans hconsts.2
  have hS0 : (0 : ℝ) < r.S := lt_of_le_of_lt (le_trans (by positivity) hb) hbSR
  have hsplit := split' (Z := Z) (Z₀ := r.Z₀) (T := T) (R := R) (S := (r.S : ℝ)) (b₀ := (r.b₀ : ℝ)) r.P I₀
    hZ0Z hZ0pos hT0 hSZ hb (by linarith) hh hc hw0 hp0
  -- costs
  have hR' : IsCoprime R (Z : ℤ) := R_unit hm0 hQ hx1 hxm hR
  have hs0 : (0 : ℝ) ≤ r.S - r.b₀ := by linarith
  have hZ0R : (0 : ℝ) < r.Z₀ := by exact_mod_cast hZ0pos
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
  simp only [Row.chords] at hchords
  have hθ : (0 : ℝ) ≤ r.θ := by
    obtain ⟨_, _, _, _, h1, h2⟩ := hchords _ one_one_mem_boxDirs
    have : (0 : ℝ) ≤ (r.Cd (1, 1) : ℝ) := by exact_mod_cast h1
    have : ((r.Cd (1, 1) : ℚ) : ℝ) ≤ r.θ := by exact_mod_cast h2
    linarith
  have h5 : ¬ 5 ∣ Z := by
    intro h5
    exact hA.1 (dvd_trans h5 ⟨e, hZe.symm⟩)
  have hbox := box_le' (Z := Z) (Z₀ := r.Z₀) (R := R) r.P I₀ Qmax (by simp [I₀, Qmax]) hZ0Z (by omega) h5 hR'
    ((r.S : ℝ) - r.b₀) (fun D => (r.Bd D : ℝ)) (fun D => (r.Cd D : ℝ)) (fun D => (r.Ulo D : ℝ)) (r.θ : ℝ)
    (fun q => (r.Hq q : ℝ)) hθ
    (fun D hD => ⟨(hchords D hD).2.2.1, (hchords D hD).2.2.2.1⟩)
    (fun D hD => (hchords D hD).1) (fun D hD => (hchords D hD).2.1)
    (fun D hD => ⟨by exact_mod_cast (hchords D hD).2.2.2.2.1, by exact_mod_cast (hchords D hD).2.2.2.2.2⟩)
    (classes_int r hclasses)
  -- budget
  obtain ⟨tailUb, _, hout, hbud⟩ := hbudget
  have hout' := hout hZ0Z hR'
  simp only [Row.costs] at hbud
  have hmuline : (r.mu : ℝ) ≤ lineEx r.P r.Z₀ Z R := by
    linarith
  clear hbud hbox hbase haxis hax1 hax2 hax1' hax2' hsplit hmaster hchords hclasses hout hout' hUle hVle
  -- the line
  rcases line_le (Z := Z) (Z₀ := r.Z₀) (R := R) r.P hZ0Z hZ0pos hh hc with h0 | ⟨L, n, hL1, hn, hcop, _, hle⟩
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

end F12S.R6
