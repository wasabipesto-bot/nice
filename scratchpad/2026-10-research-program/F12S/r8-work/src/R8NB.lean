import R8NPorts
import R8NTent
import R8NSpacing

/-!
# Round 8, track N, leg N6: C12.66 (NB) from the seven-row ledger (`R8NB`)

`nb_row_sound'` and `c12_66_of_ledger'` of the sketch `R8NB.lean`. Inputs:
- built and used directly: G1–G4 (`R8NPorts`), group T (`R8NTent`), `loss_le'` (`R8NSpacing`), round 6's `R_unit`,
  `gd_rows`, `rN_pos`, `tsum_split0`;
- explicit hypotheses (rule 3): `MasterSLStmt` (M1 `master_SL`, builder A, leg N3), and `LineBoundsNB r` (the far
  and tail bounds of the exceptional line for the row's weights; round 6's `far_line`/`line_tail` for the NB weights:
  in no leg yet).

Rule-5 change (`NOTES-G.md`): `nb_row_sound'` adds `(hd27 : r.d ≤ 27)`. `split_G` needs `√Z/T ≤ S` at `Z = ⌊m/d⌋`,
`T = ⌊(⌈m/10⌉ − 5)/2⌋` for every `m ≥ M`; `RowNB.side` gives it at `m = M` only. The step from `M` to all `m`
(`ZT_le`) holds for `d ≤ 40` (it uses `1/Z₀ ≤ 2/T₀`) and fails in general for large `d`. `c12_66_of_ledger'` gets
`d ≤ 27` from `gd_rows`.
-/

set_option linter.unusedVariables false

namespace F12S.R8

open Real Finset F12S F12S.R6

/-- M1 `master_SL` of the sketch `R8Layer.lean`, as a statement (rule 3; builder A, leg N3) -/
def MasterSLStmt : Prop :=
  ∀ {m x : ℕ}, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∀ {w h : ℝ}, 0 < h → h ≤ w → w + h < 1 → w + h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000) →
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      let g : ℝ := gN m x
      let T : ℕ := ((m + 9) / 10 - 5) / 2
      let β : ℝ := (x : ℝ) ^ 3 / ((gN m x : ℝ) * m)
      let Z : ℕ := m / dN m x
      w * aNB ^ 2 / g ≤
        (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          wtG (fun j => |coef w h j|) (Ycoef aNB) ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)

/-- the line bounds of NB §5 (`cap.py`) for the row's weights: the series of an exceptional primitive line
`(L, n)` is at most its first 64 terms plus `4Y/(3πL²|n|·64·8)`, and twice it is at most `6wY/65²` when `L > 64`,
at most `2Y·(7/5)/(π²h·65²)` when `|n| > 64` (`Y = 1/(2π²a²)`; round 6's `line_tail`, `far_line` for these weights) -/
def LineBoundsNB (r : RowNB) : Prop :=
  ∀ (L : ℕ) (n : ℤ), 1 ≤ L → n ≠ 0 →
    ((∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * r.xw (((k : ℤ) + 1) * n) * r.yw (((k : ℤ) + 1) * L)) ≤
      ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * r.xw ((k : ℤ) * n) * r.yw ((k : ℤ) * L) +
        4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * (L : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8)) ∧
    (64 < L → 2 * (∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * r.xw (((k : ℤ) + 1) * n) * r.yw (((k : ℤ) + 1) * L)) ≤
      6 * (r.w : ℝ) * (1 / (2 * π ^ 2 * aNB ^ 2)) / 65 ^ 2) ∧
    (64 < |n| → 2 * (∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * r.xw (((k : ℤ) + 1) * n) * r.yw (((k : ℤ) + 1) * L)) ≤
      2 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (7 / 5) / (π ^ 2 * (r.h : ℝ) * 65 ^ 2))

/-! ## `√Z/T` from `m = M` to every `m ≥ M` -/

lemma ZT_le (m d : ℕ) (hm : 16000000 ≤ m) (hd1 : 1 ≤ d) (hd27 : d ≤ 27) :
    ((m / d : ℕ) : ℤ) * 799997 ^ 2 ≤ ((16000000 / d : ℕ) : ℤ) * ((((m + 9) / 10 - 5) / 2 : ℕ) : ℤ) ^ 2 := by
  have hZa : d * (m / d) ≤ m := Nat.mul_div_le m d
  have hZ0a := Nat.lt_mul_div_succ 16000000 (by omega : 0 < d)
  have hZ0big : 592592 ≤ 16000000 / d := (Nat.le_div_iff_mul_le (by omega)).mpr (by omega)
  have hT1 : 799997 ≤ ((m + 9) / 10 - 5) / 2 := by omega
  have hT20 : m ≤ 20 * (((m + 9) / 10 - 5) / 2) + 60 := by omega
  have hmono : 16000000 / d ≤ m / d := Nat.div_le_div_right hm
  generalize m / d = Z at *
  generalize 16000000 / d = Z₀ at *
  generalize ((m + 9) / 10 - 5) / 2 = T at *
  have hTz : (799997 : ℤ) ≤ T := by exact_mod_cast hT1
  have hZ0z : (592592 : ℤ) ≤ Z₀ := by exact_mod_cast hZ0big
  rcases (show Z ≤ Z₀ ∨ Z = Z₀ + 1 ∨ Z₀ + 2 ≤ Z by omega) with h | h | h
  · have hZz : (Z : ℤ) ≤ Z₀ := by exact_mod_cast h
    have h1 : (799997 : ℤ) ^ 2 ≤ (T : ℤ) ^ 2 := pow_le_pow_left₀ (by norm_num) hTz 2
    have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℤ) ≤ Z₀)
    have h3 := mul_le_mul_of_nonneg_right hZz (by positivity : (0 : ℤ) ≤ 799997 ^ 2)
    linarith
  · subst h
    have hm1 : 16000000 < m := lt_of_lt_of_le hZ0a hZa
    have hT2 : (799998 : ℤ) ≤ T := by exact_mod_cast (show 799998 ≤ T by omega)
    have h1 : (799998 : ℤ) ^ 2 ≤ (T : ℤ) ^ 2 := pow_le_pow_left₀ (by norm_num) hT2 2
    have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℤ) ≤ Z₀)
    push_cast
    nlinarith
  · obtain ⟨k, rfl⟩ : ∃ k, Z = Z₀ + k := ⟨Z - Z₀, by omega⟩
    have hk : (2 : ℤ) ≤ k := by exact_mod_cast (show 2 ≤ k by omega)
    have hZa' : ((d : ℤ) * Z₀ + d * k) ≤ m := by
      exact_mod_cast (show d * Z₀ + d * k ≤ m by rw [← Nat.mul_add]; exact hZa)
    have hZ0a' : (16000000 : ℤ) + 1 ≤ d * Z₀ + d := by
      exact_mod_cast (show 16000000 + 1 ≤ d * Z₀ + d by rw [Nat.mul_add, Nat.mul_one] at hZ0a; exact hZ0a)
    have hT20' : (m : ℤ) ≤ 20 * T + 60 := by exact_mod_cast hT20
    have hd27' : (d : ℤ) ≤ 27 := by exact_mod_cast hd27
    set u : ℤ := (T : ℤ) - 799997 with hu
    have hu0 : 0 ≤ u := by linarith
    have h1 : (d : ℤ) * (k - 1) ≤ 20 * u := by linarith
    have hdZ0 : (15999974 : ℤ) ≤ d * Z₀ := by linarith
    have h2 : (Z₀ : ℤ) * (d * (k - 1)) ≤ Z₀ * (20 * u) := mul_le_mul_of_nonneg_left h1 (by positivity)
    have h3 : (15999974 : ℤ) * (k - 1) ≤ d * Z₀ * (k - 1) := mul_le_mul_of_nonneg_right hdZ0 (by linarith)
    have hTsq : (T : ℤ) ^ 2 = 799997 ^ 2 + 1599994 * u + u ^ 2 := by rw [hu]; ring
    have h4 : (0 : ℤ) ≤ Z₀ * u ^ 2 := by positivity
    push_cast
    rw [hTsq]
    linarith

/-! ## Prime-power classes for every unit `v` -/

lemma classes_int (r : RowNB) (hcl : r.classes) :
    ∀ q ∈ Icc 2 QNB, IsPrimePow q → ¬ 5 ∣ q → ∀ v : ℤ, IsCoprime v (q : ℤ) →
      ∑ D ∈ (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v), ((r.Cd D : ℚ) : ℝ) ≤ ((r.Hq q : ℚ) : ℝ) := by
  intro q hq hpp h5 v hv
  have hq2 : 2 ≤ q := (mem_Icc.1 hq).1
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast (by omega : q ≠ 0)
  have hqpos : (0 : ℤ) < q := by exact_mod_cast (by omega : 0 < q)
  set v' : ℕ := (v % (q : ℤ)).toNat with hv'
  have hv'z : ((v' : ℕ) : ℤ) = v % q := Int.toNat_of_nonneg (Int.emod_nonneg _ hq0)
  have hv'r : v' ∈ Finset.range q := by
    rw [mem_range]
    have := Int.emod_lt_of_pos v hqpos
    omega
  have hv'c : Nat.Coprime v' q := by
    obtain ⟨a, b, hab⟩ := hv
    have hc : IsCoprime ((v' : ℕ) : ℤ) (q : ℤ) :=
      ⟨a, b + a * (v / q), by rw [hv'z, Int.emod_def]; linear_combination hab⟩
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_natCast_natCast] at hc
    exact hc
  have h := hcl q hq hpp h5 v' hv'r hv'c
  have hfil : (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * v) =
      (boxDirs INB).filter (fun D => (q : ℤ) ∣ (D.1 : ℤ) + D.2 * (v' : ℤ)) := by
    apply filter_congr
    intro D _
    have hd : (q : ℤ) ∣ ((D.1 : ℤ) + D.2 * v) - ((D.1 : ℤ) + D.2 * (v' : ℤ)) :=
      ⟨D.2 * (v / q), by rw [hv'z, Int.emod_def]; ring⟩
    constructor
    · intro h1
      have := dvd_sub h1 hd
      rwa [sub_sub_cancel] at this
    · intro h1
      have := dvd_add h1 hd
      rwa [add_sub_cancel] at this
  rw [hfil]
  exact_mod_cast h

/-! ## N1 -/

set_option maxRecDepth 20000 in
/-- N1 `nb_row_sound` (primed: `r.d ≤ 27`), against `master_SL` and the line bounds (rule 3) -/
theorem nb_row_sound' (r : RowNB) (hOK : r.side ∧ r.chords ∧ r.classes ∧ r.budget ∧ r.lines)
    {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x)
    (hg : gN m x = r.g) (hd : dN m x = r.d) (hg1 : 1 < r.g)
    (hw : (r.w : ℝ) = r.g * (76 / 1000)) (hh : (r.h : ℝ) = r.g * (23999 / 1000000))
    (hB : ¬ Branch1 m x) (hd27 : r.d ≤ 27)
    (hMaster : MasterSLStmt) (hLines : LineBoundsNB r) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ∃ D ∈ boxDirs INB, rN (m / r.d) R D.1 D.2 ≤ r.cap D := by
  obtain ⟨hside, hchords, hclasses, hbudget, hlines⟩ := hOK
  obtain ⟨hh0, hhw, hwg, hw1, hmu, hbS, hZ0big, hSZ, hb0⟩ := hside
  have hm0 : 0 < m := by omega
  have hdpos : 0 < r.d := by rw [← hd]; exact Nat.gcd_pos_of_pos_left _ hm0
  have hgR : (1 : ℝ) < (gN m x : ℝ) := by rw [hg]; exact_mod_cast hg1
  -- the master inequality
  have hhR : (0 : ℝ) < r.h := by exact_mod_cast hh0
  have hhwR : (r.h : ℝ) ≤ r.w := by exact_mod_cast hhw
  have hw1R : (r.w : ℝ) + r.h < 1 := by exact_mod_cast hw1
  have harc : (r.w : ℝ) + r.h < (gN m x : ℝ) * (1 / 10 - 5 / 16000000) := by
    rw [hg]
    have := (Rat.cast_lt (K := ℝ)).2 hwg
    push_cast at this
    linarith
  have hg1' : 1 < gN m x := by rw [hg]; exact hg1
  obtain ⟨R, hR, hmain⟩ := hMaster hm hA hx1 hxm hg1' hL hhR hhwR hw1R harc
  refine ⟨R, hR, ?_⟩
  by_contra hcon
  push Not at hcon
  dsimp only at hmain hlines hchords
  rw [hd] at hmain
  have hZ0big' : 8192 < r.Z₀ := by unfold INB at hZ0big; norm_num at hZ0big; exact hZ0big
  -- the origin (S2, primed) and the loss
  obtain ⟨lossUb, axisUb, tailUb, hub, hloss, htail, haxis, hbud⟩ := hbudget
  have hmd : 64 * dN m x < m := by
    rw [hd]
    have h1 : 16000000 / r.d * r.d ≤ 16000000 := Nat.div_mul_le_self 16000000 r.d
    have h2 : 8193 ≤ 16000000 / r.d := hZ0big'
    have h3 : 8193 * r.d ≤ 16000000 / r.d * r.d := Nat.mul_le_mul_right _ h2
    omega
  have hO := loss_le' hm hA hx1 hxm hg1' hB hmd alias_sum (w := (r.w : ℝ)) (by linarith)
  dsimp only at hO
  rw [hg] at hO hmain
  -- names
  set Z : ℕ := m / r.d with hZdef
  set T : ℕ := ((m + 9) / 10 - 5) / 2 with hTdef
  have hZ0Z : r.Z₀ ≤ Z := Nat.div_le_div_right hm
  have hZ0pos : 0 < r.Z₀ := by omega
  have hZ02 : 2 ≤ r.Z₀ := by omega
  have hTpos : 0 < T := by omega
  have hRZ : IsCoprime R (Z : ℤ) := by
    have := R_unit (Q := 1) hm0 le_rfl hx1 hxm hR
    have e : ZN m 1 x = Z := by
      unfold ZN eN; rw [hZdef, ← hd]; unfold dN; simp
    rwa [e] at this
  have h5 : ¬ 5 ∣ Z := by
    intro h
    exact hA.1 (h.trans (Nat.div_dvd_of_dvd (by rw [← hd]; exact Nat.gcd_dvd_left _ _)))
  have haNB : 0 < aNB ∧ aNB < 1 / 2 := by unfold aNB; constructor <;> norm_num
  have hxE : EvenW r.xw := xw_evenW hhR
  have hyE : EvenW r.yw := yw_evenW haNB.1 haNB.2
  -- √Z/T ≤ S and the base
  have hST : Real.sqrt Z / T ≤ r.S := by
    refine le_trans ?_ hSZ
    have key := ZT_le m r.d hm hdpos hd27
    have keyR : (Z : ℝ) * 799997 ^ 2 ≤ (r.Z₀ : ℝ) * (T : ℝ) ^ 2 := by exact_mod_cast key
    have hTR : (0 : ℝ) < T := by exact_mod_cast hTpos
    rw [show ((16000000 : ℝ) / 20 - 3) = 799997 by norm_num, div_le_div_iff₀ hTR (by norm_num)]
    have e1 : Real.sqrt (Z : ℝ) * 799997 = Real.sqrt ((Z : ℝ) * 799997 ^ 2) := by
      rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (by norm_num)]
    have e2 : Real.sqrt (r.Z₀ : ℝ) * T = Real.sqrt ((r.Z₀ : ℝ) * (T : ℝ) ^ 2) := by
      rw [Real.sqrt_mul (by positivity), Real.sqrt_sq hTR.le]
    rw [e1, e2]
    exact Real.sqrt_le_sqrt keyR
  have hbT : 1 / (4 * Real.sqrt T) ≤ r.b₀ := by
    refine le_trans ?_ hb0
    have hT' : ((16000000 : ℝ) / 20 - 3) ≤ T := by
      have : 799997 ≤ T := by omega
      have : (799997 : ℝ) ≤ T := by exact_mod_cast this
      linarith
    apply one_div_le_one_div_of_le (by positivity)
    exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hT') (by norm_num)
  have hs : (0 : ℝ) < r.S - r.b₀ := by
    have : (r.b₀ : ℝ) < r.S := by exact_mod_cast hbS
    linarith
  have hsplit := split_G (Z := Z) (Z₀ := r.Z₀) (T := T) (R := R) r.xw r.yw hxE hyE INB hZ0Z hZ0pos hTpos
    hST hbT hs
  -- the base term is the row's `base`
  have hbase : (r.S : ℝ) * ((∑' j : ℤ, r.xw j) * (∑' i : ℤ, r.yw i) - r.xw 0 * r.yw 0) = r.base := by
    have hx0 : r.xw 0 = r.w := by
      show |coef (r.w : ℝ) r.h 0| = r.w
      rw [coef, if_pos rfl]; exact abs_of_nonneg (by linarith)
    unfold RowNB.base
    rw [tsum_split0 r.xw hxE.2.2.1, hx0]
  -- the five pieces
  have hOl : (r.w : ℝ) * ((2 * aNB / 3 - aNB ^ 2 / (r.g : ℝ)) * (16000000 / (600 * (16000000 / 20 - 3))) ^ 2 +
      2 * (r.g : ℝ) ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3)) ≤ lossUb := hloss
  have hAx := haxis hZ0Z hRZ
  have hTl := htail hZ0Z hRZ
  have hcU : ∀ D ∈ boxDirs INB, 0 < ((r.Ulo D : ℚ) : ℝ) ∧
      ((r.Ulo D : ℚ) : ℝ) ≤ (1 / 2) * Real.logb 2 ((r.Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2)) := by
    intro D hD
    obtain ⟨-, -, h3, h4, -⟩ := hchords D hD
    exact ⟨h3, h4⟩
  have hcB : ∀ D ∈ boxDirs INB, fPG r.xw r.yw r.Z₀ (r.S - r.b₀) (min (INB / D.1) (INB / D.2.natAbs)) D.1
      D.2.natAbs 0 ≤ ((r.Bd D : ℚ) : ℝ) := by
    intro D hD
    exact (hchords D hD).1
  have hcBU : ∀ D ∈ boxDirs INB, fPG r.xw r.yw r.Z₀ (r.S - r.b₀) (min (INB / D.1) (INB / D.2.natAbs)) D.1
      D.2.natAbs ((1 / 2) * Real.logb 2 ((r.Z₀ : ℝ) * ((D.1 : ℝ) ^ 2 + (D.2 : ℝ) ^ 2))) ≤
        ((r.Bd D : ℚ) : ℝ) + ((r.Cd D : ℚ) : ℝ) * ((r.Ulo D : ℚ) : ℝ) := by
    intro D hD
    exact (hchords D hD).2.1
  have hBox := box_le_G (Z := Z) (Z₀ := r.Z₀) (R := R) r.xw r.yw hxE hyE INB QNB
    (by unfold INB QNB; norm_num) hZ0Z hZ02 h5 hRZ (r.S - r.b₀)
    (fun D => ((r.Bd D : ℚ) : ℝ)) (fun D => ((r.Cd D : ℚ) : ℝ)) (fun D => ((r.Ulo D : ℚ) : ℝ)) (r.θ : ℝ)
    (fun q => ((r.Hq q : ℚ) : ℝ))
    (by
      have hD : ((1 : ℕ), (1 : ℤ)) ∈ boxDirs INB := by
        show ((1 : ℕ), (1 : ℤ)) ∈ boxDirs 64
        exact mem_filter.2 ⟨mem_product.2 ⟨mem_Icc.2 ⟨le_rfl, by norm_num⟩, mem_Icc.2 ⟨by norm_num, by norm_num⟩⟩,
          by norm_num, rfl⟩
      have := (hchords _ hD).2.2.2.2
      have h1 : (0 : ℚ) ≤ r.θ := le_trans this.1 this.2
      exact_mod_cast h1)
    hcU hcB hcBU
    (fun D hD => by
      have := (hchords D hD).2.2.2.2
      exact ⟨by exact_mod_cast this.1, by exact_mod_cast this.2⟩)
    (classes_int r hclasses)
  -- the exceptional line
  have hline : lineExG r.xw r.yw r.Z₀ Z R < r.mu := by
    obtain ⟨hlL, hlN, hlD⟩ := hlines
    have hmuR : (0 : ℝ) < r.mu := by exact_mod_cast hmu
    rcases line_le_G (Z := Z) (Z₀ := r.Z₀) (R := R) r.xw r.yw hxE hyE hZ0Z hZ0pos with h0 |
        ⟨L, n, hL1, hn, hco, hsm, hle⟩
    · rw [h0]; exact hmuR
    · obtain ⟨hT1, hF1, hF2⟩ := hLines L n hL1 hn
      set Ser := ∑' k : ℕ, Real.sqrt ((k : ℝ) + 1) * r.xw (((k : ℤ) + 1) * n) * r.yw (((k : ℤ) + 1) * L)
        with hSer
      have hSer0 : 0 ≤ Ser := tsum_nonneg (fun k => mul_nonneg (mul_nonneg (Real.sqrt_nonneg _)
        (hxE.1 _)) (hyE.1 _))
      have hZp : 0 < Z := lt_of_lt_of_le hZ0pos hZ0Z
      have hr1 : (1 : ℝ) ≤ (rN Z R L n : ℝ) := by exact_mod_cast rN_pos hZp R L n
      by_cases hbx : L ≤ 64 ∧ -64 ≤ n ∧ n ≤ 64
      · have hDm : ((L, n) : ℕ × ℤ) ∈ boxDirs INB := by
          unfold boxDirs INB
          simp only [mem_filter, mem_product, mem_Icc]
          exact ⟨⟨⟨hL1, hbx.1⟩, hbx.2.1, hbx.2.2⟩, hn, hco⟩
        have hc := hcon (L, n) hDm
        have hcR : ((r.cap (L, n) : ℕ) : ℝ) + 1 ≤ (rN Z R L n : ℝ) := by
          exact_mod_cast (show r.cap (L, n) + 1 ≤ rN Z R L n by exact hc)
        have hq : 2 / Real.sqrt (rN Z R L n : ℝ) ≤ 2 / Real.sqrt (((r.cap (L, n) : ℕ) : ℝ) + 1) :=
          div_le_div_of_nonneg_left (by norm_num) (Real.sqrt_pos.2 (by positivity))
            (Real.sqrt_le_sqrt hcR)
        have hlt := hlD (L, n) hDm
        calc lineExG r.xw r.yw r.Z₀ Z R ≤ (2 / Real.sqrt (rN Z R L n)) * Ser := hle
          _ ≤ (2 / Real.sqrt (((r.cap (L, n) : ℕ) : ℝ) + 1)) * Ser := mul_le_mul_of_nonneg_right hq hSer0
          _ ≤ (2 / Real.sqrt (((r.cap (L, n) : ℕ) : ℝ) + 1)) *
              (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * r.xw ((k : ℤ) * n) * r.yw ((k : ℤ) * L) +
                4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * (L : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8)) :=
              mul_le_mul_of_nonneg_left hT1 (by positivity)
          _ < r.mu := hlt
      · have hq : 2 / Real.sqrt (rN Z R L n : ℝ) ≤ 2 := by
          rw [div_le_iff₀ (Real.sqrt_pos.2 (by linarith))]
          have : (1 : ℝ) ≤ Real.sqrt (rN Z R L n : ℝ) := by
            rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hr1
          linarith
        have h2 : lineExG r.xw r.yw r.Z₀ Z R ≤ 2 * Ser :=
          hle.trans (mul_le_mul_of_nonneg_right hq hSer0)
        rcases (show 64 < L ∨ 64 < |n| by
            by_contra hc'; push Not at hc'; exact hbx ⟨hc'.1, (abs_le.1 hc'.2).1, (abs_le.1 hc'.2).2⟩)
          with hfar | hfar
        · have := hF1 hfar
          linarith
        · have := hF2 hfar
          linarith
  -- the contradiction
  have hbase' := hbase
  have hBox' : boxExG r.xw r.yw (r.S - r.b₀) r.Z₀ INB Z R ≤ ∑ D ∈ boxDirs INB, ((r.Bd D : ℚ) : ℝ) +
      (r.θ : ℝ) * Real.logb 2 r.Z₀ + ∑ q ∈ (Icc 2 QNB).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((r.Hq q : ℚ) : ℝ) - r.θ) * Real.logb 2 q.minFac := hBox
  have hmodes : (∑' ij : ℤ × ℤ, if ij = 0 then 0 else
      wtG (fun j => |coef (r.w : ℝ) r.h j|) (Ycoef aNB) ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2)) ≤
      r.base + axisExG r.xw r.yw (r.S - r.b₀) Z R + boxExG r.xw r.yw (r.S - r.b₀) r.Z₀ INB Z R +
        outExG r.xw r.yw r.Z₀ INB Z R + lineExG r.xw r.yw r.Z₀ Z R := by
    rw [← hbase]; exact hsplit
  linarith

/-! ## N2 -/

/-- N2 `c12_66_of_ledger` (conclusion as frozen), against `master_SL` and the line bounds of every row (rule 3) -/
theorem c12_66_of_ledger' {rows : List RowNB} (hL6 : LedgerNB rows)
    (hMaster : MasterSLStmt) (hLines : ∀ r ∈ rows, LineBoundsNB r) :
    ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
      Branch1 m x ∨
      ∃ r ∈ rows, r.g = gN m x ∧ r.d = dN m x ∧ ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
        ∃ D ∈ boxDirs INB, rN (m / r.d) R D.1 D.2 ≤ r.cap D := by
  intro m x hm hA hx1 hxm hg hL
  by_cases hB : Branch1 m x
  · exact Or.inl hB
  right
  have hgd := gd_rows (by omega) hA hx1 hxm hg hL
  obtain ⟨r, hr, hrg, hrd, hrw, hrh⟩ := hL6.complete _ _ hgd
  have hd27 : dN m x ≤ 27 := by
    simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hgd
    omega
  refine ⟨r, hr, hrg, hrd, nb_row_sound' r (hL6.ok r hr) hm hA hx1 hxm hL hrg.symm hrd.symm (by rw [hrg]; exact hg)
    ?_ ?_ hB (by rw [hrd]; exact hd27) hMaster (hLines r hr)⟩
  · have := congrArg (fun q : ℚ => (q : ℝ)) hrw
    simp only [Rat.cast_mul, Rat.cast_natCast, Rat.cast_div, Rat.cast_ofNat] at this
    rw [this, hrg]
  · have := congrArg (fun q : ℚ => (q : ℝ)) hrh
    simp only [Rat.cast_mul, Rat.cast_natCast, Rat.cast_div, Rat.cast_ofNat] at this
    rw [this, hrg]

end F12S.R8
