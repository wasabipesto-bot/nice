import R9B4Line1
import R9A1Master
import R9B2Split

/-!
# Round 9, leg L8, part 2: B4 `short_line` (builder N)

TL §2 through all rounds. A2 `master_agg` (leg L1, compiled) at `(w, h) = (w2, h2)` gives `R` and the aggregated
lower bound; the small vectors are pairwise collinear (`det_dvd'` and Lagrange's identity, as round 6's
`collinear`) and never on an axis (`axis_den`), so they lie on one primitive line `(L, n)`, `L ≥ 1`, `n ≠ 0`
(`prim_dir`; any line if there is none). In each round, `Round62.OK`'s first field at the true series values (B1
`series_U2`, compiled in `R9B2SplitA`) with A2 and B2 `split_TL` gives `μ ≤ line`, and B3 `round_caps` gives
`r ≤ cap`. Round 0 has `D2 = 0`; round `k + 1` has `D2 = nextD2(round k) ≥ r·max(L, N)`.

B2 `split_TL` (leg L2, builder B, DONE 22:13 UTC) is the hypothesis `hB2 : l8_SplitTL` (its frozen type) of
`short_line_H`; the frozen `short_line` at the end discharges it with `split_TL` (`R9B2Split`).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option maxRecDepth 100000

namespace F12S.R9

open Real Finset F12S F12S.R6 F12S.R8

/-- the frozen type of B2 `split_TL` (`R9Layer`), as a hypothesis (rule 3; discharged by leg L2) -/
def l8_SplitTL : Prop :=
  ∀ {m : ℕ}, 1000000000 ≤ m → ∀ {R : ℤ}, IsCoprime R (m : ℤ) → ∀ {T : ℕ}, (m : ℝ) / 20 - 3 ≤ T →
    ∀ {L : ℕ} {n : ℤ}, 1 ≤ L → n ≠ 0 → Int.gcd L n = 1 → SmallOn m R L n → ∀ (D2 : ℕ),
    (D2 = 0 ∨ F12S.R6.rN m R L n * max L n.natAbs ≤ D2) →
    let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    let u : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
    let D1 : ℝ := ∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j
    let K : ℝ := ∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i
    let b0 : ℝ := (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j)
    let b1 : ℝ := (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j)
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (F12S.R6.rN m R ij.1 ij.2)) ≤
      C2 u D1 K + (if D2 = 0 then W5 u K b0 b1 else min (W5 u K b0 b1) (W6 D2 u D1 K)) +
      (2 / √(F12S.R6.rN m R L n : ℝ)) * ∑' k : ℕ,
        √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * x ((k + 1) * n) * Ycoef aTL ((k + 1) * L)

/-! ## Arithmetic -/

/-- `T = Tw m ≥ m/20 − 3` (equality at `m = 10⁹`) -/
theorem l8_Tw {m : ℕ} (hm : 1000000000 ≤ m) : (m : ℝ) / 20 - 3 ≤ (Tw m : ℕ) := by
  have h : m ≤ 20 * Tw m + 60 := by unfold Tw; omega
  have h' : (m : ℝ) ≤ 20 * (Tw m : ℝ) + 60 := by exact_mod_cast h
  linarith

theorem l8_coprime {m x : ℕ} {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) : IsCoprime R (m : ℤ) := by
  obtain ⟨c, hc⟩ := Int.modEq_iff_dvd.mp hR
  exact ⟨(x : ℤ) ^ 2, c, by linarith⟩

/-- a small vector is on no axis (`m ≤ |i|·r(i, 0)`, `m ≤ |j|·r(0, j)`) -/
theorem l8_axis {m : ℕ} (hm : 0 < m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {i j : ℤ} (hij : (i, j) ≠ 0)
    (hs : ((rN m R i j : ℕ) : ℝ) ^ 2 * ((i : ℝ) ^ 2 + (j : ℝ) ^ 2) < m) : i ≠ 0 ∧ j ≠ 0 := by
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have key : ∀ (a : ℤ) (r : ℕ), (m : ℝ) ≤ |(a : ℝ)| * r → (m : ℝ) ≤ (r : ℝ) ^ 2 * (a : ℝ) ^ 2 := by
    intro a r h
    have h0 : (0 : ℝ) ≤ m := by positivity
    have h2 : (m : ℝ) * m ≤ (|(a : ℝ)| * r) * (|(a : ℝ)| * r) := mul_le_mul h h h0 (le_trans h0 h)
    have e : (|(a : ℝ)| * r) * (|(a : ℝ)| * r) = (r : ℝ) ^ 2 * (a : ℝ) ^ 2 := by
      rw [← sq_abs (a : ℝ)]; ring
    have h3 : (m : ℝ) ≤ m * m := by nlinarith
    linarith
  constructor
  · rintro rfl
    have hj : j ≠ 0 := by rintro rfl; exact hij rfl
    have h := key j _ (axis_den hm hR hj).1
    have e0 : ((0 : ℤ) : ℝ) ^ 2 + (j : ℝ) ^ 2 = (j : ℝ) ^ 2 := by simp
    rw [e0] at hs
    linarith
  · rintro rfl
    have hi : i ≠ 0 := by rintro rfl; exact hij rfl
    have h := key i _ (axis_den hm hR hi).2
    have e0 : (i : ℝ) ^ 2 + ((0 : ℤ) : ℝ) ^ 2 = (i : ℝ) ^ 2 := by simp
    rw [e0] at hs
    linarith

/-- two small vectors are collinear (round 6's `collinear`, with smallness `r²|v|² < m`) -/
theorem l8_collinear {m : ℕ} (hm : 0 < m) (R : ℤ) (v v' : ℤ × ℤ)
    (hv : ((rN m R v.1 v.2 : ℕ) : ℝ) ^ 2 * ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2) < m)
    (hv' : ((rN m R v'.1 v'.2 : ℕ) : ℝ) ^ 2 * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2) < m) :
    v.1 * v'.2 - v'.1 * v.2 = 0 := by
  set r := rN m R v.1 v.2 with hr
  set r' := rN m R v'.1 v'.2 with hr'
  set X : ℤ := (r : ℤ) * r' * (v.1 * v'.2 - v'.1 * v.2) with hX
  have hdvd : (m : ℤ) ∣ X := det_dvd' hm R v.1 v.2 v'.1 v'.2
  have hsq : (X : ℝ) ^ 2 < (m : ℝ) ^ 2 := by
    have hlag : ((v.1 : ℝ) * v'.2 - v'.1 * v.2) ^ 2 ≤
        ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2) * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2) := by
      nlinarith [sq_nonneg ((v.1 : ℝ) * v'.1 + (v.2 : ℝ) * v'.2)]
    have e : (X : ℝ) ^ 2 = (r : ℝ) ^ 2 * (r' : ℝ) ^ 2 * ((v.1 : ℝ) * v'.2 - v'.1 * v.2) ^ 2 := by
      rw [hX]; push_cast; ring
    have h1 : (X : ℝ) ^ 2 ≤ ((r : ℝ) ^ 2 * ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2)) *
        ((r' : ℝ) ^ 2 * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2)) := by
      rw [e]
      have := mul_le_mul_of_nonneg_left hlag (by positivity : (0 : ℝ) ≤ (r : ℝ) ^ 2 * (r' : ℝ) ^ 2)
      linarith
    have h2 : ((r : ℝ) ^ 2 * ((v.1 : ℝ) ^ 2 + (v.2 : ℝ) ^ 2)) *
        ((r' : ℝ) ^ 2 * ((v'.1 : ℝ) ^ 2 + (v'.2 : ℝ) ^ 2)) < (m : ℝ) * m :=
      mul_lt_mul'' hv hv' (by positivity) (by positivity)
    nlinarith
  have hsqZ : X ^ 2 < (m : ℤ) ^ 2 := by exact_mod_cast hsq
  have habs : |X| < (m : ℤ) := abs_lt_of_sq_lt_sq hsqZ (by positivity)
  have hX0 : X = 0 := Int.eq_zero_of_abs_lt_dvd hdvd habs
  have hr0 : (r : ℤ) ≠ 0 := by exact_mod_cast (rN_pos hm R v.1 v.2).ne'
  have hr0' : (r' : ℤ) ≠ 0 := by exact_mod_cast (rN_pos hm R v'.1 v'.2).ne'
  rw [hX] at hX0
  rcases mul_eq_zero.mp hX0 with h | h
  · exact absurd h (mul_ne_zero hr0 hr0')
  · exact h

/-- TL §2's line: a primitive `(L, n)`, `L ≥ 1`, `n ≠ 0`, containing every small vector -/
theorem l8_line {m : ℕ} (hm : 0 < m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) :
    ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧ SmallOn m R L n := by
  by_cases h : ∃ i j : ℤ, (i, j) ≠ 0 ∧ ((rN m R i j : ℕ) : ℝ) ^ 2 * ((i : ℝ) ^ 2 + (j : ℝ) ^ 2) < m
  · obtain ⟨i0, j0, h0, hs0⟩ := h
    obtain ⟨hi0, hj0⟩ := l8_axis hm hR h0 hs0
    obtain ⟨L, n, c, hL, hcop, hc, e1, e2⟩ := prim_dir i0 j0 hi0
    have hn : n ≠ 0 := by rintro rfl; rw [mul_zero] at e2; exact hj0 e2
    refine ⟨L, n, hL, hn, hcop, ?_⟩
    intro i j hij hs
    have hdet : i0 * j - i * j0 = 0 := l8_collinear hm R (i0, j0) (i, j) hs0 hs
    rw [e1, e2] at hdet
    have h' : (L : ℤ) * j = i * n := by
      have h2 : c * ((L : ℤ) * j - i * n) = 0 := by linear_combination hdet
      rcases mul_eq_zero.mp h2 with h3 | h3
      · exact absurd h3 hc
      · linarith
    have hco : IsCoprime (L : ℤ) n := Int.isCoprime_iff_gcd_eq_one.mpr hcop
    obtain ⟨k, hk⟩ := hco.dvd_of_dvd_mul_right (⟨j, h'.symm⟩ : (L : ℤ) ∣ i * n)
    refine ⟨k, by rw [hk]; ring, ?_⟩
    have hL0 : (L : ℤ) ≠ 0 := by exact_mod_cast (show L ≠ 0 by omega)
    apply mul_left_cancel₀ hL0
    rw [h', hk]; ring
  · push_neg at h
    refine ⟨1, 1, le_rfl, one_ne_zero, by simp, ?_⟩
    intro i j hij hs
    exact absurd hs (not_lt.mpr (h i j hij))

/-- `max` of a list bounds its members -/
theorem l8_le_foldr : ∀ (l : List ℕ) (a : ℕ), a ∈ l → a ≤ l.foldr max 0
  | [], a, h => by simp at h
  | b :: t, a, h => by
    rw [List.foldr_cons]
    rcases List.mem_cons.mp h with rfl | h'
    · exact le_max_left _ _
    · exact le_trans (l8_le_foldr t a h') (le_max_right _ _)

/-- the `D²` handed on: `r ≤ cap` (so the direction is listed) gives `r·max(L, N) ≤ nextD2` -/
theorem l8_nextD2 (rd : Round62) {L N r : ℕ} (hr : 1 ≤ r) (hcap : r ≤ capOf rd L N) :
    r * max L N ≤ nextD2 rd := by
  unfold capOf at hcap
  cases h : rd.dirs.find? (fun e => e.L = L ∧ e.N = N) with
  | none => rw [h] at hcap; simp at hcap; omega
  | some e =>
    rw [h] at hcap
    have hcap' : r ≤ e.cap := hcap
    have hmem : e ∈ rd.dirs := List.mem_of_find?_eq_some h
    have hp : e.L = L ∧ e.N = N := by simpa using List.find?_some h
    have hle : e.cap * max e.L e.N ≤ nextD2 rd := by
      unfold nextD2
      exact l8_le_foldr _ _ (List.mem_map.mpr ⟨e, hmem, rfl⟩)
    rw [hp.1, hp.2] at hle
    exact le_trans (Nat.mul_le_mul_right _ hcap') hle

/-- `|x_{k n}| = |x_{k |n|}|` -/
theorem l8_coef_abs (k : ℕ) (n : ℤ) :
    |coef w2 h2 (((k : ℤ) + 1) * n)| = |coef w2 h2 (((k + 1) * n.natAbs : ℕ) : ℤ)| := by
  have key : ∀ N : ℕ, (n = N ∨ n = -(N : ℤ)) →
      |coef w2 h2 (((k : ℤ) + 1) * n)| = |coef w2 h2 (((k + 1) * N : ℕ) : ℤ)| := by
    intro N hN
    rcases hN with rfl | rfl
    · simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    · rw [show ((k : ℤ) + 1) * -(N : ℤ) = -((((k + 1) * N : ℕ) : ℤ)) by push_cast; ring, coef_neg]
  exact key _ (Int.natAbs_eq n)

/-! ## Non-negativity of the true series values -/

theorem l8_u_nonneg : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else |F12S.R6.coef w2 h2 j|) :=
  tsum_nonneg (fun j => by split_ifs <;> simp)

theorem l8_D1_nonneg : 0 ≤ ∑' j : ℤ, (if j = 0 then 0 else √|(j : ℝ)| * |F12S.R6.coef w2 h2 j|) :=
  tsum_nonneg (fun j => by split_ifs <;> positivity)

theorem l8_K_nonneg : 0 ≤ ∑' i : ℤ, (if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) :=
  tsum_nonneg (fun i => by
    split_ifs
    · exact le_rfl
    · exact mul_nonneg (Real.sqrt_nonneg _) (l8_y_nonneg i))

theorem l8_b0_nonneg : 0 ≤ (⨆ j : Icc (1 : ℤ) 16, |F12S.R6.coef w2 h2 j|) +
    2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), |F12S.R6.coef w2 h2 j|) :=
  add_nonneg (Real.iSup_nonneg (fun j => abs_nonneg _))
    (mul_nonneg (by norm_num) (tsum_nonneg (fun b => Real.iSup_nonneg (fun j => abs_nonneg _))))

theorem l8_b1_nonneg : 0 ≤ (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * |F12S.R6.coef w2 h2 j|) +
    2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * |F12S.R6.coef w2 h2 j|) :=
  add_nonneg (Real.iSup_nonneg (fun j => mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)))
    (mul_nonneg (by norm_num) (tsum_nonneg (fun b =>
      Real.iSup_nonneg (fun j => mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)))))

/-! ## One round -/

/-- one round: its `OK`, A2's lower bound and B2's split give `r(L, n) ≤ cap` -/
theorem l8_one_round (hB2 : l8_SplitTL) {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ))
    {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hsm : SmallOn m R L n)
    (hagg : w2 * (2 * aTL ^ 2 - Y0TL) ≤
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          |F12S.R6.coef w2 h2 ij.2| * Ycoef aTL ij.1 * Lumen.Fejer.rho (Tw m) (F12S.R6.rN m R ij.1 ij.2))
    (rd : Round62) (hOK : rd.OK)
    (hD : rd.D2 = 0 ∨ F12S.R6.rN m R L n * max L n.natAbs ≤ rd.D2) :
    F12S.R6.rN m R L n ≤ capOf rd L n.natAbs := by
  have hs := hB2 hm hR (l8_Tw hm) hL hn hcop hsm rd.D2 hD
  have hser := series_U2
  dsimp only at hs hser
  obtain ⟨hu, hD1, hK, hb0, hb1⟩ := hser
  have hOK' := hOK
  unfold Round62.OK at hOK'
  have hmu := hOK'.1 _ _ _ _ _ l8_u_nonneg l8_D1_nonneg l8_K_nonneg l8_b0_nonneg l8_b1_nonneg hu hD1 hK hb0 hb1
  have hline : (rd.mu : ℝ) ≤ (2 / √(F12S.R6.rN m R L n : ℝ)) * ∑' k : ℕ,
      √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * |F12S.R6.coef w2 h2 (((k : ℤ) + 1) * n)| *
        Ycoef aTL (((k : ℤ) + 1) * L) := by
    linarith
  have heq : (∑' k : ℕ, √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) *
      |F12S.R6.coef w2 h2 (((k : ℤ) + 1) * n)| * Ycoef aTL (((k : ℤ) + 1) * L)) =
      ∑' k : ℕ, l8_f (F12S.R6.rN m R L n) L n.natAbs k := by
    refine tsum_congr (fun k => ?_)
    unfold l8_f
    rw [l8_coef_abs k n]
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_one]
  rw [heq] at hline
  have hN : 1 ≤ n.natAbs := Int.natAbs_pos.mpr hn
  have hcopN : Nat.Coprime L n.natAbs := hcop
  have hr : 1 ≤ F12S.R6.rN m R L n := rN_pos (by omega) R L n
  exact round_caps rd hOK hL hN hcopN hr hline

/-! ## B4 -/

/-- B4 `short_line` with B2 `split_TL` as the explicit hypothesis `hB2` (rule 3) -/
theorem short_line_H (hB2 : l8_SplitTL) {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK)
    (hne : rounds ≠ [])
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs := by
  obtain ⟨R, hR, hagg⟩ := master_agg (w := w2) (h := h2) hm hx1 hxm hco hL l2_h2_pos
    (by unfold w2 h2; norm_num) (by unfold w2 h2; norm_num)
  have hRc := l8_coprime hR
  have hm0 : 0 < m := by omega
  obtain ⟨L, n, hL1, hn, hcop, hsm⟩ := l8_line hm0 hRc
  refine ⟨R, hR, L, n, hL1, hn, hcop, hsm, ?_⟩
  have hround : ∀ rd : Round62, rd.OK → (rd.D2 = 0 ∨ rN m R L n * max L n.natAbs ≤ rd.D2) →
      rN m R L n ≤ capOf rd L n.natAbs :=
    fun rd hOKr hD => l8_one_round hB2 hm hRc hL1 hn hcop hsm hagg rd hOKr hD
  have hr1 : 1 ≤ rN m R L n := rN_pos hm0 R L n
  have hidx : ∀ k (hk : k < rounds.length), rN m R L n ≤ capOf (rounds.get ⟨k, hk⟩) L n.natAbs := by
    intro k
    induction k with
    | zero =>
      intro hk
      obtain ⟨rd, hrd, h0⟩ := hfirst
      have hget : rounds.get ⟨0, hk⟩ = rd := by
        cases rounds with
        | nil => simp at hk
        | cons a l =>
          simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hrd
          subst hrd
          rfl
      exact hround _ (hok _ (List.get_mem _ _)) (Or.inl (by rw [hget]; exact h0))
    | succ k ih =>
      intro hk
      have h1 := ih (by omega)
      exact hround _ (hok _ (List.get_mem _ _)) (Or.inr (by rw [hlink k hk]; exact l8_nextD2 _ hr1 h1))
  intro rd hrd
  obtain ⟨⟨k, hk⟩, rfl⟩ := List.mem_iff_get.mp (List.mem_of_mem_getLast? hrd)
  exact hidx k hk

/-- B4 `short_line`: TL §2 through all rounds: a long unit digit has `R` and a primitive line `(L, n)` containing
its small vectors, with `r(L, n) ≤ cap` of the last round -/
theorem short_line {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK) (hne : rounds ≠ [])
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs :=
  short_line_H (@fun m hm R hR T hT L n hL hn hcop hsm D2 hD => @split_TL m hm R hR T hT L n hL hn hcop hsm D2 hD)
    hok hne hfirst hlink hm hx1 hxm hco hL

end F12S.R9
