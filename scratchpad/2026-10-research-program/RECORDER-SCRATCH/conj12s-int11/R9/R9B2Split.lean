import R9B2SplitA

/-!
# Round 9, leg L2: B2 `split_TL` (builder B); B1 `series_U2` and the helpers are in `R9B2SplitA`

TL §2: the aggregated sum is at most `C + W + line` (`C`: all `√r/T` and the axes; `W`: (5), or the smaller of
(5) and (6) once `D² ≥ r·max(L, N)`; the line `k(L, n)` with `r(kL, kn) = r/gcd(|k|, r)`).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxRecDepth 100000

namespace F12S.R9

open Real Finset F12S F12S.R6 F12S.R6.C69 F12S.R8

/-! ## B2: one row of (5), the line, the assembly -/

/-- the weight of `(i, j)` in the off-line sum: `1/√r` off the axes and off the line, `0` otherwise -/
noncomputable def l2_a (m : ℕ) (R : ℤ) (L : ℕ) (n i j : ℤ) : ℝ := by
  classical exact if i ≠ 0 ∧ j ≠ 0 ∧ ¬ l2_on L n i j then 1 / √(rN m R i j : ℝ) else 0

theorem l2_a_nonneg (m : ℕ) (R : ℤ) (L : ℕ) (n i j : ℤ) : 0 ≤ l2_a m R L n i j := by
  unfold l2_a; split_ifs <;> positivity

theorem l2_a_le_one {m : ℕ} (hm : 1000000000 ≤ m) (R : ℤ) (L : ℕ) (n i j : ℤ) : l2_a m R L n i j ≤ 1 := by
  unfold l2_a; split_ifs
  · exact l2_inv_sqrt_le_one hm R i j
  · norm_num

noncomputable abbrev l2_A : ℝ := (1000000000 : ℝ) ^ (-(1 / 4 : ℝ))
noncomputable abbrev l2_V : ℝ := ((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ)

/-- one row `i ≠ 0` of (5) -/
theorem l2_row {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {L : ℕ} {n : ℤ}
    (hsm : SmallOn m R L n) (i : ℤ) :
    ∑' j : ℤ, |coef w2 h2 j| * l2_a m R L n i j ≤
      l2_V * (∑' j : ℤ, if j = 0 then 0 else |coef w2 h2 j|) +
      2 * (l2_A * (√|(i : ℝ)| * l2_B (fun j => |coef w2 h2 j|) +
        l2_B (fun j => √|(j : ℝ)| * |coef w2 h2 j|))) := by
  obtain ⟨hx0, hxev, hxs, hxs'⟩ := l2_x_even
  have hA0 : 0 ≤ l2_A := Real.rpow_nonneg (by norm_num) _
  have hV0 : 0 ≤ l2_V := Real.rpow_nonneg (by positivity) _
  set a : ℤ → ℝ := fun j => l2_a m R L n i j with ha
  set c : ℤ → ℝ := fun j => l2_A * (√|(i : ℝ)| + √|(j : ℝ)|) with hc
  have hX's : Summable (fun j : ℤ => if j = 0 then 0 else |coef w2 h2 j|) :=
    Summable.of_nonneg_of_le (fun j => by split_ifs <;> simp) (fun j => by split_ifs <;> simp) hxs
  -- off the line and the axes, `a ≤ c`
  have hac : ∀ j, l2_V < a j → a j ≤ c j := by
    intro j hj
    simp only [ha, l2_a] at hj ⊢
    split_ifs at hj ⊢ with hcond
    · obtain ⟨hi, hj0, hoff⟩ := hcond
      apply l2_off5 hm (l2_rN_pos hm R i j)
      by_contra hlt
      push_neg at hlt
      obtain ⟨k, hk1, hk2⟩ := hsm i j (fun h => hi (congrArg Prod.fst h)) hlt
      exact hoff ⟨k, hk1, hk2⟩
    · exact absurd hj (not_lt.mpr hV0)
  have hrank : ∀ j₁ j₂ j₃ : ℤ, j₁ < j₂ → j₂ < j₃ → j₃ - j₁ ≤ 32 →
      ¬ (l2_V < a j₁ ∧ l2_V < a j₂ ∧ l2_V < a j₃) := by
    intro j₁ j₂ j₃ h12 h23 h13 ⟨b1, b2, b3⟩
    have key : ∀ j, l2_V < a j → l2_V < 1 / √(rN m R i j : ℝ) := by
      intro j hj
      simp only [ha, l2_a] at hj
      split_ifs at hj
      · exact hj
      · exact absurd hj (not_lt.mpr hV0)
    exact l2_rank hm hR i j₁ j₂ j₃ h12 h23 h13 ⟨key _ b1, key _ b2, key _ b3⟩
  have ha00 : a 0 ≤ l2_V := by
    simp only [ha, l2_a]
    split_ifs with h
    · exact absurd rfl h.2.1
    · exact hV0
  have hX0 : ∀ j, 0 ≤ (if j = 0 then 0 else |coef w2 h2 j|) := fun j => by split_ifs <;> simp
  have hpt : ∀ j, |coef w2 h2 j| * a j ≤ l2_V * (if j = 0 then 0 else |coef w2 h2 j|) +
      (if l2_V < a j then |coef w2 h2 j| * c j else 0) := by
    intro j
    have hx := abs_nonneg (coef w2 h2 j)
    by_cases hv : l2_V < a j
    · rw [if_pos hv]
      have h1 := mul_le_mul_of_nonneg_left (hac j hv) hx
      have h2 : 0 ≤ l2_V * (if j = 0 then 0 else |coef w2 h2 j|) := mul_nonneg hV0 (hX0 j)
      linarith
    · rw [if_neg hv, add_zero]
      push_neg at hv
      by_cases hj : j = 0
      · have : a j = 0 := by simp only [ha, l2_a]; rw [if_neg (fun h => h.2.1 hj)]
        rw [this, mul_zero, if_pos hj, mul_zero]
      · rw [if_neg hj, mul_comm l2_V]
        exact mul_le_mul_of_nonneg_left hv hx
  have hfib : ∀ S : Finset ℤ, ∑ j ∈ S, (if l2_V < a j then |coef w2 h2 j| * c j else 0) ≤
      2 * (l2_A * (√|(i : ℝ)| * l2_B (fun j => |coef w2 h2 j|) +
        l2_B (fun j => √|(j : ℝ)| * |coef w2 h2 j|))) := fun S =>
    l2_fiber (A := l2_A) (V := l2_V) (κ := √|(i : ℝ)|) (fun j => |coef w2 h2 j|) a c
      (fun j => abs_nonneg _) (fun j => by show |coef w2 h2 (-j)| = |coef w2 h2 j|; rw [coef_neg]) hA0
      (Real.sqrt_nonneg _) ha00 (fun j _ => le_of_eq rfl) hrank
      (l2_blk_summable (fun j => |coef w2 h2 j|) (fun j => abs_nonneg _) hxs)
      (l2_blk_summable (fun j => √|(j : ℝ)| * |coef w2 h2 j|)
        (fun j => mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)) hxs') S
  apply Real.tsum_le_of_sum_le (fun j => mul_nonneg (abs_nonneg _) (l2_a_nonneg m R L n i j))
  intro S
  calc ∑ j ∈ S, |coef w2 h2 j| * a j
      ≤ ∑ j ∈ S, (l2_V * (if j = 0 then 0 else |coef w2 h2 j|) +
          (if l2_V < a j then |coef w2 h2 j| * c j else 0)) := Finset.sum_le_sum (fun j _ => hpt j)
    _ = l2_V * ∑ j ∈ S, (if j = 0 then 0 else |coef w2 h2 j|) +
          ∑ j ∈ S, (if l2_V < a j then |coef w2 h2 j| * c j else 0) := by
        rw [Finset.sum_add_distrib, Finset.mul_sum]
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left
          (Summable.sum_le_tsum _ (fun j _ => hX0 j) hX's) hV0) (hfib S)

open Classical in
/-- the line `k(L, n)`, `k ≠ 0`: its total is TL (7)'s right side -/
theorem l2_line {m : ℕ} (hm : 1000000000 ≤ m) (R : ℤ) {L : ℕ} (hL : 1 ≤ L) {n : ℤ} (hn : n ≠ 0) :
    HasSum (fun ij : ℤ × ℤ => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ l2_on L n ij.1 ij.2 then
        |coef w2 h2 ij.2| * Ycoef aTL ij.1 * (1 / √(rN m R ij.1 ij.2 : ℝ)) else 0)
      ((2 / √(rN m R L n : ℝ)) * ∑' k : ℕ,
        √(Nat.gcd (k + 1) (rN m R L n) : ℝ) * |coef w2 h2 ((k + 1) * n)| * Ycoef aTL ((k + 1) * L)) := by
  have hL0 : (L : ℤ) ≠ 0 := by exact_mod_cast (by omega : L ≠ 0)
  have hr0 : 0 < rN m R L n := l2_rN_pos hm R L n
  have hrR : (0 : ℝ) < √(rN m R L n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hr0)
  have hinj : Function.Injective (fun k : ℤ => (k * (L : ℤ), k * n)) := by
    intro a b hab
    simp only [Prod.mk.injEq] at hab
    exact mul_right_cancel₀ hL0 hab.1
  have hsupp : ∀ ij ∉ Set.range (fun k : ℤ => (k * (L : ℤ), k * n)),
      (if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ l2_on L n ij.1 ij.2 then
        |coef w2 h2 ij.2| * Ycoef aTL ij.1 * (1 / √(rN m R ij.1 ij.2 : ℝ)) else 0) = 0 := by
    intro ij hij
    rw [if_neg]
    rintro ⟨_, _, k, hk1, hk2⟩
    exact hij ⟨k, by ext <;> simp [hk1, hk2]⟩
  rw [← hinj.hasSum_iff hsupp]
  have hfe : ∀ k : ℤ, (fun ij : ℤ × ℤ => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ l2_on L n ij.1 ij.2 then
        |coef w2 h2 ij.2| * Ycoef aTL ij.1 * (1 / √(rN m R ij.1 ij.2 : ℝ)) else 0) (k * (L : ℤ), k * n) =
      if k = 0 then 0 else |coef w2 h2 (k * n)| * Ycoef aTL (k * L) *
        (√(Nat.gcd k.natAbs (rN m R L n) : ℝ) / √(rN m R L n : ℝ)) := by
    intro k
    by_cases hk : k = 0
    · subst hk; simp
    · have hkL : k * (L : ℤ) ≠ 0 := mul_ne_zero hk hL0
      have hkn : k * n ≠ 0 := mul_ne_zero hk hn
      simp only
      rw [if_pos ⟨hkL, hkn, k, rfl, rfl⟩, if_neg hk, l2_line_val hm R L n k hk]
  rw [show ((fun ij : ℤ × ℤ => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ l2_on L n ij.1 ij.2 then
        |coef w2 h2 ij.2| * Ycoef aTL ij.1 * (1 / √(rN m R ij.1 ij.2 : ℝ)) else 0) ∘
      (fun k : ℤ => (k * (L : ℤ), k * n))) = fun k => if k = 0 then 0 else |coef w2 h2 (k * n)| *
        Ycoef aTL (k * L) * (√(Nat.gcd k.natAbs (rN m R L n) : ℝ) / √(rN m R L n : ℝ)) from
    funext hfe]
  set h : ℤ → ℝ := fun k => if k = 0 then 0 else |coef w2 h2 (k * n)| *
        Ycoef aTL (k * L) * (√(Nat.gcd k.natAbs (rN m R L n) : ℝ) / √(rN m R L n : ℝ)) with hh
  have h0 : h 0 = 0 := by simp [hh]
  have hev : ∀ k, h (-k) = h k := by
    intro k
    by_cases hk : k = 0
    · subst hk; simp
    · simp only [hh, neg_eq_zero, hk, if_false, Int.natAbs_neg]
      rw [show -k * n = -(k * n) by ring, show -k * (L : ℤ) = -(k * L) by ring, coef_neg, Ycoef_neg]
  have hratio : ∀ k : ℤ, √(Nat.gcd k.natAbs (rN m R L n) : ℝ) / √(rN m R L n : ℝ) ≤ 1 := by
    intro k
    rw [div_le_one hrR]
    exact Real.sqrt_le_sqrt (by exact_mod_cast Nat.gcd_le_right _ hr0)
  have hs : Summable (fun k : ℕ => h ((k : ℤ) + 1)) := by
    have hxs := l2_x_even.2.2.1
    have hinj2 : Function.Injective (fun k : ℕ => ((k : ℤ) + 1) * n) := by
      intro a b hab
      have := mul_right_cancel₀ hn hab
      omega
    refine Summable.of_nonneg_of_le (fun k => ?_) (fun k => ?_) (hxs.comp_injective hinj2)
    · simp only [hh]; rw [if_neg (by omega)]
      exact mul_nonneg (mul_nonneg (abs_nonneg _) (l2_Y_even.1 _)) (by positivity)
    · simp only [hh, Function.comp]; rw [if_neg (by omega)]
      have q1 := l2_Y_le_one (((k : ℤ) + 1) * L)
      have q2 := hratio ((k : ℤ) + 1)
      have hY0 := l2_Y_even.1 (((k : ℤ) + 1) * L)
      have hx0 := abs_nonneg (coef w2 h2 (((k : ℤ) + 1) * n))
      calc |coef w2 h2 (((k : ℤ) + 1) * n)| * Ycoef aTL (((k : ℤ) + 1) * L) *
            (√(Nat.gcd ((k : ℤ) + 1).natAbs (rN m R L n) : ℝ) / √(rN m R L n : ℝ))
          ≤ |coef w2 h2 (((k : ℤ) + 1) * n)| * 1 * 1 := by
            apply mul_le_mul (mul_le_mul_of_nonneg_left q1 hx0) q2 (by positivity) (by positivity)
        _ = _ := by ring
  have hH := hasSum_int_even h0 hev hs
  convert hH using 1
  rw [show (2 / √(rN m R L n : ℝ)) * ∑' k : ℕ, √(Nat.gcd (k + 1) (rN m R L n) : ℝ) *
      |coef w2 h2 ((k + 1) * n)| * Ycoef aTL ((k + 1) * L) =
      2 * ∑' k : ℕ, √(Nat.gcd (k + 1) (rN m R L n) : ℝ) *
      |coef w2 h2 ((k + 1) * n)| * Ycoef aTL ((k + 1) * L) / √(rN m R L n : ℝ) by
    rw [tsum_div_const]; ring]
  congr 1
  apply tsum_congr
  intro k
  simp only [hh]
  rw [if_neg (by omega)]
  have hab : ((k : ℤ) + 1).natAbs = k + 1 := by
    rw [show (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ) by push_cast; ring, Int.natAbs_natCast]
  rw [hab]
  push_cast
  ring

/-! ## B2 -/

theorem l2_prod {f g : ℤ → ℝ} {a b : ℝ} (hf : HasSum f a) (hg : HasSum g b) (hf0 : ∀ i, 0 ≤ f i)
    (hg0 : ∀ j, 0 ≤ g j) : HasSum (fun ij : ℤ × ℤ => f ij.1 * g ij.2) (a * b) :=
  hf.mul hg (Summable.mul_of_nonneg hf.summable hg.summable (fun i => hf0 i) (fun j => hg0 j))

theorem l2_ite_hasSum {f : ℤ → ℝ} (hf0 : ∀ i, 0 ≤ f i) {g : ℤ → ℝ} (hg : Summable g) (hfg : ∀ i, f i ≤ g i) :
    HasSum (fun i => if i = 0 then 0 else f i) (∑' i, if i = 0 then 0 else f i) :=
  (Summable.of_nonneg_of_le (fun i => by split_ifs; exacts [le_refl 0, hf0 i])
    (fun i => by split_ifs; exacts [(hf0 i).trans (hfg i), hfg i]) hg).hasSum

open Classical in
/-- B2 -/
theorem split_TL {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {T : ℕ}
    (hT : (m : ℝ) / 20 - 3 ≤ T) {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1)
    (hsm : SmallOn m R L n) (D2 : ℕ) (hD : D2 = 0 ∨ F12S.R6.rN m R L n * max L n.natAbs ≤ D2) :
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
        √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * x ((k + 1) * n) * Ycoef aTL ((k + 1) * L) := by
  intro x u D1 K b0 b1
  obtain ⟨hx0, hxev, hxs, hxs'⟩ := l2_x_even
  obtain ⟨hy0, hyev, hys, hys'⟩ := l2_Y_even
  have hmR : (1000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hT0 : (0 : ℝ) < T := by linarith
  have hSM : 0 < √(1000000000 : ℝ) := Real.sqrt_pos.mpr (by norm_num)
  have hA0 : 0 ≤ l2_A := Real.rpow_nonneg (by norm_num) _
  have hV0 : 0 ≤ l2_V := Real.rpow_nonneg (by positivity) _
  -- the basic series
  have hX : HasSum (fun j : ℤ => if j = 0 then 0 else |coef w2 h2 j|) u :=
    l2_ite_hasSum (fun j => abs_nonneg _) hxs (fun j => le_rfl)
  have hDs : HasSum (fun j : ℤ => if j = 0 then 0 else √|(j : ℝ)| * |coef w2 h2 j|) D1 :=
    l2_ite_hasSum (fun j => mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)) hxs' (fun j => le_rfl)
  have hKs : HasSum (fun i : ℤ => if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) K :=
    l2_ite_hasSum (fun i => mul_nonneg (Real.sqrt_nonneg _) (hy0 i)) hys' (fun i => le_rfl)
  have hYs' : HasSum (fun i : ℤ => if i = 0 then 0 else Ycoef aTL i) (1 - Y0TL) := by
    have h := l2_Y_hasSum.update 0 0
    have e : (fun i : ℤ => if i = 0 then (0 : ℝ) else Ycoef aTL i) = Function.update (Ycoef aTL) 0 0 := by
      funext i; rw [Function.update_apply]
    rw [e]; convert h using 1; rw [l2_Y0]; ring
  have hxall : HasSum (fun j : ℤ => |coef w2 h2 j|) (w2 + u) := by
    have := hxs.hasSum
    rwa [tsum_split0 _ hxs, l2_x0] at this
  have hX0 : HasSum (fun j : ℤ => if j = 0 then w2 else 0) w2 := hasSum_ite_eq 0 w2
  have hYz : HasSum (fun i : ℤ => if i = 0 then Y0TL else 0) Y0TL := hasSum_ite_eq 0 Y0TL
  have w20 : (0 : ℝ) ≤ w2 := by unfold w2; norm_num
  have Y00 : (0 : ℝ) ≤ Y0TL := by unfold Y0TL; have := l2_aTL_pos; positivity
  have nz1 : ∀ i : ℤ, 0 ≤ (if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) := fun i => by
    split_ifs; exacts [le_refl 0, mul_nonneg (Real.sqrt_nonneg _) (hy0 i)]
  have nz2 : ∀ j : ℤ, 0 ≤ (if j = 0 then w2 else 0) := fun j => by split_ifs <;> linarith
  have nz3 : ∀ i : ℤ, 0 ≤ (if i = 0 then Y0TL else 0) := fun i => by split_ifs <;> linarith
  have nz4 : ∀ j : ℤ, 0 ≤ (if j = 0 then 0 else √|(j : ℝ)| * |coef w2 h2 j|) := fun j => by
    split_ifs; exacts [le_refl 0, mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg _)]
  have nz5 : ∀ i : ℤ, 0 ≤ (if i = 0 then 0 else Ycoef aTL i) := fun i => by
    split_ifs; exacts [le_refl 0, hy0 i]
  have nz6 : ∀ j : ℤ, 0 ≤ (if j = 0 then 0 else |coef w2 h2 j|) := fun j => by
    split_ifs; exacts [le_refl 0, abs_nonneg _]
  -- the four pieces
  set P1 : ℤ × ℤ → ℝ := fun ij => (√(m : ℝ) / T) * (Ycoef aTL ij.1 * |coef w2 h2 ij.2|) with hP1
  set Pa : ℤ × ℤ → ℝ := fun ij => (1 / √(1000000000 : ℝ)) *
    ((if ij.1 = 0 then 0 else √|(ij.1 : ℝ)| * Ycoef aTL ij.1) * (if ij.2 = 0 then w2 else 0) +
     (if ij.1 = 0 then Y0TL else 0) * (if ij.2 = 0 then 0 else √|(ij.2 : ℝ)| * |coef w2 h2 ij.2|)) with hPa
  set Pl : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 ∧ l2_on L n ij.1 ij.2 then
    |coef w2 h2 ij.2| * Ycoef aTL ij.1 * (1 / √(rN m R ij.1 ij.2 : ℝ)) else 0 with hPl
  set Po : ℤ × ℤ → ℝ := fun ij => Ycoef aTL ij.1 * (|coef w2 h2 ij.2| * l2_a m R L n ij.1 ij.2) with hPo
  have hP1s : HasSum P1 ((√(m : ℝ) / T) * (1 * (w2 + u))) :=
    (l2_prod l2_Y_hasSum hxall hy0 (fun j => abs_nonneg _)).mul_left _
  have hPas : HasSum Pa ((1 / √(1000000000 : ℝ)) * (K * w2 + Y0TL * D1)) :=
    ((l2_prod hKs hX0 nz1 nz2).add (l2_prod hYz hDs nz3 nz4)).mul_left _
  have hPls := l2_line hm R hL hn (n := n)
  have hPo0 : ∀ ij, 0 ≤ Po ij := fun ij =>
    mul_nonneg (hy0 _) (mul_nonneg (abs_nonneg _) (l2_a_nonneg _ _ _ _ _ _))
  have hPoS : Summable Po := by
    refine Summable.of_nonneg_of_le hPo0 (fun ij => ?_)
      (Summable.mul_of_nonneg hys hxs (fun i => hy0 i) (fun j => abs_nonneg _))
    simp only [hPo]
    apply mul_le_mul_of_nonneg_left _ (hy0 _)
    calc |coef w2 h2 ij.2| * l2_a m R L n ij.1 ij.2 ≤ |coef w2 h2 ij.2| * 1 :=
          mul_le_mul_of_nonneg_left (l2_a_le_one hm R L n _ _) (abs_nonneg _)
      _ = _ := mul_one _
  -- pointwise: the summand is below the four pieces
  have hP1_0 : ∀ ij, 0 ≤ P1 ij := fun ij =>
    mul_nonneg (div_nonneg (Real.sqrt_nonneg _) (Nat.cast_nonneg _)) (mul_nonneg (hy0 _) (abs_nonneg _))
  have hPa_0 : ∀ ij, 0 ≤ Pa ij := fun ij =>
    mul_nonneg (by positivity) (add_nonneg (mul_nonneg (nz1 _) (nz2 _)) (mul_nonneg (nz3 _) (nz4 _)))
  have hPl_0 : ∀ ij, 0 ≤ Pl ij := fun ij => by
    simp only [hPl]; split_ifs
    · exact mul_nonneg (mul_nonneg (abs_nonneg _) (hy0 _)) (by positivity)
    · exact le_refl 0
  have hpt : ∀ ij : ℤ × ℤ, (if ij = 0 then 0 else
      x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (rN m R ij.1 ij.2)) ≤ P1 ij + Pa ij + Pl ij + Po ij := by
    rintro ⟨i, j⟩
    have p1 := hP1_0 (i, j)
    have pa := hPa_0 (i, j)
    have pl := hPl_0 (i, j)
    have po := hPo0 (i, j)
    by_cases h0 : (i, j) = (0 : ℤ × ℤ)
    · rw [if_pos h0]; linarith
    rw [if_neg h0]
    have hxy : 0 ≤ |coef w2 h2 j| * Ycoef aTL i := mul_nonneg (abs_nonneg _) (hy0 i)
    have step1 : |coef w2 h2 j| * Ycoef aTL i * Lumen.Fejer.rho T (rN m R i j) ≤
        |coef w2 h2 j| * Ycoef aTL i * (1 / √(rN m R i j : ℝ)) + P1 (i, j) := by
      have := mul_le_mul_of_nonneg_left (l2_rho hm R i j hT) hxy
      have e : P1 (i, j) = |coef w2 h2 j| * Ycoef aTL i * (√(m : ℝ) / T) := by simp only [hP1]; ring
      rw [e]; linarith
    have step2 : |coef w2 h2 j| * Ycoef aTL i * (1 / √(rN m R i j : ℝ)) ≤ Pa (i, j) + Pl (i, j) + Po (i, j) := by
      by_cases hi : i = 0
      · subst hi
        have hj : j ≠ 0 := fun hj => h0 (by rw [hj]; rfl)
        have key : |coef w2 h2 j| * Ycoef aTL 0 * (1 / √(rN m R 0 j : ℝ)) ≤ Pa (0, j) := by
          show _ ≤ (1 / √(1000000000 : ℝ)) *
            ((if (0 : ℤ) = 0 then 0 else √|((0 : ℤ) : ℝ)| * Ycoef aTL 0) * (if j = 0 then w2 else 0) +
             (if (0 : ℤ) = 0 then Y0TL else 0) * (if j = 0 then 0 else √|(j : ℝ)| * |coef w2 h2 j|))
          simp only [eq_self_iff_true, if_true, if_neg hj, zero_mul, zero_add, l2_Y0]
          have ax := l2_axis_j hm hR hj
          calc |coef w2 h2 j| * Y0TL * (1 / √(rN m R 0 j : ℝ)) ≤ |coef w2 h2 j| * Y0TL * (√|(j : ℝ)| / √(1000000000 : ℝ)) :=
                mul_le_mul_of_nonneg_left ax (mul_nonneg (abs_nonneg _) Y00)
            _ = _ := by ring
        linarith
      · by_cases hj : j = 0
        · subst hj
          have key : |coef w2 h2 0| * Ycoef aTL i * (1 / √(rN m R i 0 : ℝ)) ≤ Pa (i, 0) := by
            show _ ≤ (1 / √(1000000000 : ℝ)) *
              ((if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) * (if (0 : ℤ) = 0 then w2 else 0) +
               (if i = 0 then Y0TL else 0) * (if (0 : ℤ) = 0 then 0 else √|((0 : ℤ) : ℝ)| * |coef w2 h2 0|))
            rw [if_neg hi, if_pos rfl, if_neg hi, zero_mul, add_zero, l2_x0]
            have ax := l2_axis_i hm hR hi
            calc w2 * Ycoef aTL i * (1 / √(rN m R i 0 : ℝ)) ≤ w2 * Ycoef aTL i * (√|(i : ℝ)| / √(1000000000 : ℝ)) :=
                  mul_le_mul_of_nonneg_left ax (mul_nonneg w20 (hy0 i))
              _ = _ := by ring
          linarith
        · by_cases hon : l2_on L n i j
          · have key : |coef w2 h2 j| * Ycoef aTL i * (1 / √(rN m R i j : ℝ)) = Pl (i, j) := by
              show _ = if i ≠ 0 ∧ j ≠ 0 ∧ l2_on L n i j then
                |coef w2 h2 j| * Ycoef aTL i * (1 / √(rN m R i j : ℝ)) else 0
              rw [if_pos ⟨hi, hj, hon⟩]
            linarith
          · have key : |coef w2 h2 j| * Ycoef aTL i * (1 / √(rN m R i j : ℝ)) = Po (i, j) := by
              show _ = Ycoef aTL i * (|coef w2 h2 j| * l2_a m R L n i j)
              unfold l2_a
              rw [if_pos ⟨hi, hj, hon⟩]
              ring
            linarith
    show |coef w2 h2 j| * Ycoef aTL i * Lumen.Fejer.rho T (rN m R i j) ≤ _
    linarith
  -- the sums
  have hGs := ((hP1s.add hPas).add hPls).add hPoS.hasSum
  have hF0 : ∀ ij : ℤ × ℤ, 0 ≤ (if ij = 0 then 0 else
      x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (rN m R ij.1 ij.2)) := fun ij => by
    split_ifs
    · exact le_refl 0
    · refine mul_nonneg (mul_nonneg (abs_nonneg _) (hy0 _)) ?_
      unfold Lumen.Fejer.rho; split_ifs <;> positivity
  have hFS := Summable.of_nonneg_of_le hF0 hpt hGs.summable
  have hmain := (Summable.tsum_le_tsum hpt hFS hGs.summable).trans (le_of_eq hGs.tsum_eq)
  -- (5)
  have hb0 : b0 = l2_B (fun j => |coef w2 h2 j|) := rfl
  have hb1 : b1 = l2_B (fun j => √|(j : ℝ)| * |coef w2 h2 j|) := rfl
  have hQ : HasSum (fun i : ℤ => (l2_V * u + 2 * l2_A * b1) * (if i = 0 then 0 else Ycoef aTL i) +
      (2 * l2_A * b0) * (if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i))
      ((l2_V * u + 2 * l2_A * b1) * (1 - Y0TL) + (2 * l2_A * b0) * K) :=
    (hYs'.mul_left _).add (hKs.mul_left _)
  have h5 : ∑' ij, Po ij ≤ W5 u K b0 b1 := by
    rw [hPoS.tsum_prod' (fun i => hPoS.prod_factor i)]
    refine (Summable.tsum_le_tsum (fun i => ?_) hPoS.prod hQ.summable).trans (le_of_eq ?_)
    · simp only [hPo]
      rw [tsum_mul_left]
      by_cases hi : i = 0
      · subst hi
        have : ∀ j, l2_a m R L n 0 j = 0 := fun j => by unfold l2_a; rw [if_neg (fun h => h.1 rfl)]
        simp [this]
      · rw [if_neg hi, if_neg hi]
        have hr := l2_row hm hR hsm i
        have e : (l2_V * u + 2 * l2_A * b1) * Ycoef aTL i + 2 * l2_A * b0 * (√|(i : ℝ)| * Ycoef aTL i) =
            Ycoef aTL i * (l2_V * u + 2 * (l2_A * (√|(i : ℝ)| * b0 + b1))) := by ring
        rw [e]
        exact mul_le_mul_of_nonneg_left hr (hy0 i)
    · rw [hQ.tsum_eq]; unfold W5; ring
  -- (6)
  have h6 : D2 ≠ 0 → ∑' ij, Po ij ≤ W6 D2 u D1 K := by
    intro hD0
    have hDle : rN m R L n * max L n.natAbs ≤ D2 := hD.resolve_left hD0
    have hR6 : HasSum (fun ij : ℤ × ℤ => (√(D2 : ℝ) / √(1000000000 : ℝ)) *
        ((if ij.1 = 0 then 0 else √|(ij.1 : ℝ)| * Ycoef aTL ij.1) * (if ij.2 = 0 then 0 else |coef w2 h2 ij.2|) +
         (if ij.1 = 0 then 0 else Ycoef aTL ij.1) * (if ij.2 = 0 then 0 else √|(ij.2 : ℝ)| * |coef w2 h2 ij.2|)))
        ((√(D2 : ℝ) / √(1000000000 : ℝ)) * (K * u + (1 - Y0TL) * D1)) :=
      ((l2_prod hKs hX nz1 nz6).add (l2_prod hYs' hDs nz5 nz4)).mul_left _
    refine (Summable.tsum_le_tsum (fun ij => ?_) hPoS hR6.summable).trans (le_of_eq ?_)
    · obtain ⟨i, j⟩ := ij
      have hrhs : 0 ≤ (√(D2 : ℝ) / √(1000000000 : ℝ)) *
          ((if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) * (if j = 0 then 0 else |coef w2 h2 j|) +
           (if i = 0 then 0 else Ycoef aTL i) * (if j = 0 then 0 else √|(j : ℝ)| * |coef w2 h2 j|)) :=
        mul_nonneg (by positivity) (add_nonneg (mul_nonneg (nz1 _) (nz6 _)) (mul_nonneg (nz5 _) (nz4 _)))
      show Ycoef aTL i * (|coef w2 h2 j| * l2_a m R L n i j) ≤ _
      by_cases hc : i ≠ 0 ∧ j ≠ 0 ∧ ¬ l2_on L n i j
      · obtain ⟨hi, hj, hoff⟩ := hc
        unfold l2_a
        rw [if_pos ⟨hi, hj, hoff⟩, if_neg hi, if_neg hj, if_neg hi, if_neg hj]
        have h6' := l2_off6 hm R hL hcop hDle hi hoff
        calc Ycoef aTL i * (|coef w2 h2 j| * (1 / √(rN m R i j : ℝ)))
            ≤ Ycoef aTL i * (|coef w2 h2 j| * (√(D2 : ℝ) * (√|(i : ℝ)| + √|(j : ℝ)|) / √(1000000000 : ℝ))) :=
              mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h6' (abs_nonneg _)) (hy0 i)
          _ = _ := by ring
      · have : l2_a m R L n i j = 0 := by unfold l2_a; rw [if_neg hc]
        rw [this, mul_zero, mul_zero]
        exact hrhs
    · rw [hR6.tsum_eq]; unfold W6; ring
  -- assembly
  have hu0 : 0 ≤ u := tsum_nonneg nz6
  have hC : (√(m : ℝ) / T) * (1 * (w2 + u)) + (1 / √(1000000000 : ℝ)) * (K * w2 + Y0TL * D1) ≤ C2 u D1 K := by
    unfold C2
    have := mul_le_mul_of_nonneg_right (l2_sqrt_T hm hT) (add_nonneg w20 hu0)
    have e1 : (1 / √(1000000000 : ℝ)) * (K * w2 + Y0TL * D1) = (K * w2 + Y0TL * D1) / √(1000000000 : ℝ) := by ring
    have e2 : √(1000000000 : ℝ) * (w2 + u) / (1000000000 / 20 - 3) =
        √(1000000000 : ℝ) / (1000000000 / 20 - 3) * (w2 + u) := by ring
    rw [e1, e2]; linarith
  have hW : ∑' ij, Po ij ≤ (if D2 = 0 then W5 u K b0 b1 else min (W5 u K b0 b1) (W6 D2 u D1 K)) := by
    split_ifs with hD0
    · exact h5
    · exact le_min h5 (h6 hD0)
  have hline : (2 / √(rN m R L n : ℝ)) * ∑' k : ℕ,
      √(Nat.gcd (k + 1) (rN m R L n) : ℝ) * |coef w2 h2 ((k + 1) * n)| * Ycoef aTL ((k + 1) * L) =
      (2 / √(F12S.R6.rN m R L n : ℝ)) * ∑' k : ℕ,
        √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * x ((k + 1) * n) * Ycoef aTL ((k + 1) * L) := rfl
  rw [← hline]
  show ∑' ij : ℤ × ℤ, (if ij = 0 then 0 else
      x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (rN m R ij.1 ij.2)) ≤ _
  linarith

end F12S.R9
