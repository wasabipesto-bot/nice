import R12C4bGrid
import R12C5Odd
import R12N1aSin

/-!
# Round 12, leg L14: C6 `five` (ND (5), with the rational table)

From C4b, `1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0013·(2b/T) + 8/b³`. Given `qZ = mH + t`, `gcd(q, H) = 1`,
`q ≤ 143`, `0 < |t| ≤ 700`, each grid index `j` (`e = gcd(j, K/d)`, `r = (K/d)/e`, `N = j/e`, `A = NZ`) has
(`c6_index`)

    2f(h_j/b)·|U(h_j)| ≤ [q | N]·w72(j·72/K)·C(r)·min(1, (7.18·q·r/(N|t|))²) + 552123/T²:

* the weight (`c6_weight`): `2f(h_j/b) ≤ min(1, 2f(j/K) + 2/m₀) ≤ w72(j·72/K)` (the Lipschitz constant one of `2f`,
  `|sin x − sin y| ≤ |x − y|`, and N1a `w72_le`);
* `q ∤ N` (`c6_far`): `θ = ‖NZ/m‖ ≥ 1/q − N|t|/(qm) ≥ 1/(2q)`, so C0 (ii) with `sin(πθ) ≥ 2θ` gives
  `|U| ≤ r^(3/2)·q²/T² ≤ 27·143²/T²`;
* `q | N`, `N = qN′` (`c6_near`): C0's expansion `|U| ≤ r^(-1/2)·Σ_{i<r} D_T((ηNZ/m + i)/r)`; shifted by the
  integer `ηN′H` (C0's `c0_sum_shift`) the arguments are `(c + i)/r`, `c = ηN′t/m`; the term `i = 0` is at most
  `min(1, 1/(T·3.14·|c|/r)²) ≤ min(1, (7.18·r/(N′|t|))²)` (`T ≥ .04439m`, `sin(πz) ≥ 3.14z` for `z ≤ .001`), the
  others at most `r²/T²` each (their distance to the integers is at least `1/(2r)`), and `r^(-1/2) ≤ C(r)`.
Summed: `1/2 ≤ S5q d q |t| + 143·552123/T² + .0013·45.1 + 8/b³ < S5q + .06`. Helpers carry the prefix `c6_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10 WeylTop

/-- `D_T ≤ 1` -/
lemma c6_DT_le_one (T : ℕ) (hT : 1 ≤ T) (z : ℝ) : DT T z ≤ 1 := by
  rw [← x3_DT T hT z]
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  have h1 : ‖∑ i ∈ range T, ee (z * i)‖ ≤ T := by
    calc ‖∑ i ∈ range T, ee (z * i)‖ ≤ ∑ i ∈ range T, ‖ee (z * i)‖ := norm_sum_le _ _
      _ = T := by simp [norm_ee]
  have h2 : ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
  rw [one_div, ← div_eq_inv_mul, div_le_one (by positivity)]
  exact h2

/-- `D_T(z) ≤ 1/(T² sin²(πz))` -/
lemma c6_DT_le_sin (T : ℕ) (z : ℝ) (hs : Real.sin (π * z) ≠ 0) :
    DT T z ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
  unfold DT
  rw [if_neg hs, div_pow, mul_pow]
  exact div_le_div_of_nonneg_right (Real.sin_sq_le_one _) (by positivity)

/-- the main kernel: `D_T(z) ≤ 1/(T·3.14·|z|)²` for `0 < |z| ≤ .001` -/
lemma c6_main (T : ℕ) (z : ℝ) (hz0 : z ≠ 0) (hz : |z| ≤ 1 / 1000) :
    DT T z ≤ 1 / ((T : ℝ) ^ 2 * (314 / 100 * |z|) ^ 2) := by
  have hθ : 0 < |z| := abs_pos.mpr hz0
  have h314 := c5_sin314 hθ hz
  have hpos : 0 < Real.sin (π * |z|) := lt_of_lt_of_le (by positivity) h314
  have hs : Real.sin (π * z) ^ 2 = Real.sin (π * |z|) ^ 2 := by
    rcases abs_cases z with ⟨h, -⟩ | ⟨h, -⟩
    · rw [h]
    · rw [h, mul_neg, Real.sin_neg, neg_sq]
  have hsne : Real.sin (π * z) ≠ 0 := by
    intro h0
    rw [h0] at hs
    have : Real.sin (π * |z|) ^ 2 = 0 := by rw [← hs]; ring
    have := pow_pos hpos 2
    linarith
  refine le_trans (c6_DT_le_sin T z hsne) ?_
  rw [hs]
  rcases Nat.eq_zero_or_pos T with hT0 | hT0
  · subst hT0; simp
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT0
  apply one_div_le_one_div_of_le (by positivity)
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) h314 2) (by positivity)

/-- the far kernels: `D_T((c + j)/r) ≤ r²/T²` for `1 ≤ j < r`, `|c| ≤ 1/2` -/
lemma c6_far_DT (T r j : ℕ) (hT : 1 ≤ T) (hr : 1 ≤ r) (hj1 : 1 ≤ j) (hjr : j < r) (c : ℝ) (hc : |c| ≤ 1 / 2) :
    DT T ((c + j) / r) ≤ (r : ℝ) ^ 2 / (T : ℝ) ^ 2 := by
  have hrR : (0 : ℝ) < r := by exact_mod_cast hr
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  have hjR : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have hjr' : (j : ℝ) + 1 ≤ r := by exact_mod_cast hjr
  obtain ⟨hc1, hc2⟩ := abs_le.mp hc
  set x := (c + j) / r with hx
  have hx1 : 1 / (2 * r) ≤ x := by rw [hx, div_le_div_iff₀ (by positivity) hrR]; nlinarith
  have hx2 : x ≤ 1 - 1 / (2 * r) := by
    rw [hx, div_le_iff₀ hrR]
    have : (1 - 1 / (2 * (r : ℝ))) * r = r - 1 / 2 := by field_simp
    rw [this]; linarith
  -- `sin(πx) ≥ 1/r`
  have hs : 1 / (r : ℝ) ≤ Real.sin (π * x) := by
    by_cases hh : x ≤ 1 / 2
    · have := c5_jordan (by linarith [show (0 : ℝ) < 1 / (2 * r) by positivity]) hh
      have e : 2 * (1 / (2 * (r : ℝ))) = 1 / r := by field_simp
      linarith
    · push Not at hh
      have hpos2 : (0 : ℝ) < 1 / (2 * r) := by positivity
      have hy0 : 0 ≤ 1 - x := by linarith
      have hy1 : 1 - x ≤ 1 / 2 := by linarith
      have := c5_jordan hy0 hy1
      have e1 : Real.sin (π * (1 - x)) = Real.sin (π * x) := by
        rw [show π * (1 - x) = π - π * x by ring, Real.sin_pi_sub]
      have e : 2 * (1 / (2 * (r : ℝ))) = 1 / r := by field_simp
      rw [e1] at this
      linarith
  have hs0 : 0 < Real.sin (π * x) := lt_of_lt_of_le (by positivity) hs
  refine le_trans (c6_DT_le_sin T x hs0.ne') ?_
  have h2 : (1 / (r : ℝ)) ^ 2 ≤ Real.sin (π * x) ^ 2 := pow_le_pow_left₀ (by positivity) hs 2
  calc 1 / ((T : ℝ) ^ 2 * Real.sin (π * x) ^ 2) ≤ 1 / ((T : ℝ) ^ 2 * (1 / (r : ℝ)) ^ 2) :=
        one_div_le_one_div_of_le (by positivity) (mul_le_mul_of_nonneg_left h2 (by positivity))
    _ = (r : ℝ) ^ 2 / (T : ℝ) ^ 2 := by field_simp

/-- the sum of the `r` kernels: the term `0` and at most `729/T²` -/
lemma c6_sum (T r : ℕ) (hT : 1 ≤ T) (hr : 1 ≤ r) (hr9 : r ≤ 9) (c : ℝ) (hc : |c| ≤ 1 / 2) :
    ∑ j ∈ range r, DT T ((c + j) / r) ≤ DT T (c / r) + 729 / (T : ℝ) ^ 2 := by
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  rw [Finset.sum_range_succ']
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  have h1 : ∑ j ∈ range r', DT T ((c + ((j + 1 : ℕ) : ℝ)) / ((r' + 1 : ℕ) : ℝ)) ≤
      ∑ j ∈ range r', ((r' + 1 : ℕ) : ℝ) ^ 2 / (T : ℝ) ^ 2 :=
    sum_le_sum (fun j hj => c6_far_DT T (r' + 1) (j + 1) hT hr (by omega)
      (by have := Finset.mem_range.mp hj; omega) c hc)
  rw [sum_const, card_range, nsmul_eq_mul] at h1
  have h2 : (r' : ℝ) * (((r' + 1 : ℕ) : ℝ) ^ 2 / (T : ℝ) ^ 2) ≤ 729 / (T : ℝ) ^ 2 := by
    rw [← mul_div_assoc]
    apply div_le_div_of_nonneg_right _ (by positivity)
    have : (r' : ℝ) ≤ 8 := by exact_mod_cast (show r' ≤ 8 by omega)
    push_cast
    have h0 : (0 : ℝ) ≤ r' := Nat.cast_nonneg _
    nlinarith
  simp only [Nat.cast_zero, add_zero] at h1 ⊢
  linarith

/-- `r^(-1/2) ≤ C(r)` and `≤ 1` for `r ∈ {1, 3, 9}` -/
lemma c6_Cq {r : ℕ} (hr : r ∣ 9) : 1 / √(r : ℝ) ≤ (Cq r : ℝ) ∧ 1 / √(r : ℝ) ≤ 1 := by
  have hr' : r = 1 ∨ r = 3 ∨ r = 9 := by
    have h := Nat.mem_divisors.mpr ⟨hr, (by norm_num : (9 : ℕ) ≠ 0)⟩
    have e : Nat.divisors 9 = {1, 3, 9} := by decide
    rw [e] at h
    simpa using h
  rcases hr' with rfl | rfl | rfl
  · norm_num [Cq]
  · have h3 : (1000 / 578 : ℝ) ≤ √3 := by
      calc (1000 / 578 : ℝ) = √((1000 / 578) ^ 2) := (Real.sqrt_sq (by norm_num)).symm
        _ ≤ √3 := Real.sqrt_le_sqrt (by norm_num)
    have hs0 : (0 : ℝ) < √3 := lt_of_lt_of_le (by norm_num) h3
    have hc : ((Cq 3 : ℚ) : ℝ) = 578 / 1000 := by norm_num [Cq]
    push_cast
    rw [hc]
    constructor
    · rw [div_le_iff₀ hs0]; nlinarith
    · rw [div_le_one hs0]; linarith
  · push_cast
    rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    norm_num [Cq]

/-- the weight of a grid index: `2f(h_j/b) ≤ min(1, 2f(j/K) + 2/m₀) ≤ w72(j·72/K)` -/
lemma c6_weight {m K j : ℕ} (hm : 9 * 2 ^ 58 ≤ m) (hK : K = 9 ∨ K = 72) (hKm : K ∣ m) (hj1 : 1 ≤ j)
    (hj2 : j ≤ 2 * K - 1) :
    2 * Fmin (((j * (m / K) : ℕ) : ℝ) / ((m : ℝ) + 1)) ≤ ((w72 (j * (72 / K)) : ℚ) : ℝ) := by
  have hK0 : 0 < K := by rcases hK with rfl | rfl <;> norm_num
  have hKR : (0 : ℝ) < K := by exact_mod_cast hK0
  have hmR : (9 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hm
  have hm0 : (0 : ℝ) < m := by linarith [show (0 : ℝ) < 9 * 2 ^ 58 by norm_num]
  set y : ℝ := (j : ℝ) / K with hy
  have hx : ((j * (m / K) : ℕ) : ℝ) / ((m : ℝ) + 1) = y * m / (m + 1) := by
    rw [hy, Nat.cast_mul, Nat.cast_div hKm hKR.ne']
    field_simp
  rw [hx]
  have hjR : (j : ℝ) ≤ 2 * K - 1 := by
    have : ((j : ℕ) : ℝ) ≤ ((2 * K - 1 : ℕ) : ℝ) := by exact_mod_cast hj2
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; exact this
  have hy0 : 0 ≤ y := by positivity
  have hy2 : y ≤ 2 := by rw [hy, div_le_iff₀ hKR]; linarith
  set x : ℝ := y * m / (m + 1) with hxdef
  have hx0 : 0 ≤ x := by positivity
  have hxy : y - x = y / (m + 1) := by rw [hxdef]; field_simp; ring
  have hxy0 : 0 ≤ y - x := by rw [hxy]; positivity
  have hxy2 : y - x ≤ 2 / (9 * 2 ^ 58) := by
    rw [hxy]
    calc y / ((m : ℝ) + 1) ≤ 2 / ((m : ℝ) + 1) := div_le_div_of_nonneg_right hy2 (by positivity)
      _ ≤ 2 / (9 * 2 ^ 58) := div_le_div_of_nonneg_left (by norm_num) (by norm_num) (by linarith)
  have hx2 : x ≤ 2 := by linarith
  -- the Lipschitz bound
  have hLip : 2 * Fmin x ≤ 2 * Fmin y + (y - x) := by
    unfold Fmin
    rw [if_pos (by rw [abs_of_nonneg hx0]; exact hx2), if_pos (by rw [abs_of_nonneg hy0]; exact hy2),
      abs_of_nonneg hx0, abs_of_nonneg hy0]
    have h1 : Real.sin (π * x) - Real.sin (π * y) ≤ π * (y - x) := by
      have := Real.abs_sin_sub_sin_le (π * x) (π * y)
      rw [show π * x - π * y = -(π * (y - x)) by ring, abs_neg,
        abs_of_nonneg (mul_nonneg Real.pi_pos.le hxy0)] at this
      exact le_trans (le_abs_self _) this
    have h2 : Real.sin (π * x) / π - Real.sin (π * y) / π ≤ y - x := by
      rw [← sub_div, div_le_iff₀ Real.pi_pos]; linarith
    linarith
  have hw := w72_le (j := j * (72 / K)) (by rcases hK with rfl | rfl <;> omega)
    (by rcases hK with rfl | rfl <;> omega)
  have hj' : ((j * (72 / K) : ℕ) : ℝ) / 72 = y := by
    rw [hy]; rcases hK with rfl | rfl <;> push_cast <;> norm_num <;> ring
  rw [hj'] at hw
  refine le_trans ?_ hw
  apply le_min
  · have := c5_Fmin_le x; linarith
  · linarith

/-- the far indices: `θ ≥ 1/(2q)` gives `|U| ≤ 552123/T²` -/
lemma c6_far {U θ T R q : ℝ} (hb : 0 < θ → U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2))
    (hθq : 1 / (2 * q) ≤ θ) (hθ1 : θ ≤ 1 / 2) (hq1 : 1 ≤ q) (hq : q ≤ 143) (hR0 : 0 ≤ R) (hR : R ≤ 9)
    (hT : 0 < T) : U ≤ 552123 / T ^ 2 := by
  have hq0 : 0 < q := by linarith
  have hθ0 : 0 < θ := lt_of_lt_of_le (by positivity) hθq
  have hJ := c5_jordan hθ0.le hθ1
  have hs : 1 / q ≤ Real.sin (π * θ) := by
    have : 2 * (1 / (2 * q)) = 1 / q := by field_simp
    linarith
  have hs0 : 0 < Real.sin (π * θ) := lt_of_lt_of_le (by positivity) hs
  have hqs : 1 ≤ q * Real.sin (π * θ) := by
    rw [div_le_iff₀ hq0] at hs; linarith
  have hsq : √R ≤ 3 := by
    calc √R ≤ √9 := Real.sqrt_le_sqrt hR
      _ = 3 := by rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hRsq : R * √R ≤ 27 := by nlinarith [Real.sqrt_nonneg R]
  have h1 : R * √R ≤ 552123 * Real.sin (π * θ) ^ 2 := by
    have hq2 : q ^ 2 ≤ 143 ^ 2 := pow_le_pow_left₀ hq0.le hq 2
    have hqs2 : 1 ≤ (q * Real.sin (π * θ)) ^ 2 := by nlinarith
    have : 27 * (q * Real.sin (π * θ)) ^ 2 ≤ 552123 * Real.sin (π * θ) ^ 2 := by
      have := mul_le_mul_of_nonneg_right hq2 (sq_nonneg (Real.sin (π * θ)))
      nlinarith
    nlinarith
  refine le_trans (hb hθ0) ?_
  calc R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2) ≤ 552123 * Real.sin (π * θ) ^ 2 / (T ^ 2 * Real.sin (π * θ) ^ 2) :=
        div_le_div_of_nonneg_right h1 (by positivity)
    _ = 552123 / T ^ 2 := by field_simp

/-- off `q | N`: `‖NZ/m − n‖ ≥ 1/(2q)` for every integer `n` -/
lemma c6_theta {m q N : ℕ} {Z H t : ℤ} (hm : 200200 ≤ m) (hq1 : 1 ≤ q) (hN : N ≤ 143) (ht : |t| ≤ 700)
    (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) (hnd : ¬ (q : ℤ) ∣ (N : ℤ) * H) (n : ℤ) :
    1 / (2 * (q : ℝ)) ≤ |(N : ℝ) * Z / m - n| := by
  have hmR : (200200 : ℝ) ≤ m := by exact_mod_cast hm
  have hm0 : (0 : ℝ) < m := by linarith
  have hqR : (1 : ℝ) ≤ q := by exact_mod_cast hq1
  have hq0 : (0 : ℝ) < q := by linarith
  have hrelR : (q : ℝ) * Z = m * H + t := by exact_mod_cast hrel
  obtain ⟨D, hD⟩ : ∃ D : ℤ, D = (N : ℤ) * H - q * n := ⟨_, rfl⟩
  have hD0 : D ≠ 0 := by
    intro h0
    apply hnd
    exact ⟨n, by linarith⟩
  have hD1 : (1 : ℝ) ≤ |(D : ℝ)| := by
    have : (1 : ℤ) ≤ |D| := Int.one_le_abs hD0
    rw [← Int.cast_abs]; exact_mod_cast this
  have hDR : (D : ℝ) = N * H - q * n := by rw [hD]; push_cast; ring
  have e1 : (N : ℝ) * Z / m * m = N * Z := div_mul_cancel₀ _ hm0.ne'
  have key : (q : ℝ) * m * ((N : ℝ) * Z / m - n) = m * D + N * t := by
    have : (q : ℝ) * m * ((N : ℝ) * Z / m - n) = q * ((N : ℝ) * Z / m * m) - q * m * n := by ring
    rw [this, e1, hDR]
    linear_combination (N : ℝ) * hrelR
  have hNR : (N : ℝ) ≤ 143 := by exact_mod_cast hN
  have htR : |(t : ℝ)| ≤ 700 := by rw [← Int.cast_abs]; exact_mod_cast ht
  have hNt : |(N : ℝ) * t| ≤ 143 * 700 := by
    rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg N)]
    exact mul_le_mul hNR htR (abs_nonneg _) (by norm_num)
  have hmD : (m : ℝ) ≤ |(m : ℝ) * D| := by
    rw [abs_mul, abs_of_pos hm0]; nlinarith
  have hsum : (m : ℝ) / 2 ≤ |(m : ℝ) * D + N * t| := by
    have := abs_sub_abs_le_abs_sub ((m : ℝ) * D) (-((N : ℝ) * t))
    rw [abs_neg, sub_neg_eq_add] at this
    linarith
  rw [← key, abs_mul, abs_of_pos (mul_pos hq0 hm0)] at hsum
  rw [div_le_iff₀ (by positivity)]
  by_contra hc
  push Not at hc
  have := mul_lt_mul_of_pos_right hc (show (0 : ℝ) < m / 2 by linarith)
  nlinarith

/-- one grid index: `2f(h_j/b)·|U(h_j)| ≤ [q | N]·w·C(r)·min(1, (7.18qr/(N|t|))²) + 552123/T²` -/
lemma c6_index {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 143)
    (ht0 : t ≠ 0) (ht : |t| ≤ 700) (hco : Int.gcd H q = 1) (hrelq : (q : ℤ) * Z = (m : ℤ) * H + t)
    {j : ℕ} (hj1 : 1 ≤ j) (hj2 : j ≤ 2 * Kgrid d - 1) :
    2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
        ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖ ≤
      ((if q ∣ Ngrid d j then w72 (j * (72 / Kgrid d)) * Cq (rgrid d j) *
          min 1 ((((718 * q * rgrid d j : ℕ) : ℚ) / ((100 * Ngrid d j * t.natAbs : ℕ) : ℚ)) ^ 2) else 0 : ℚ) : ℝ) +
        552123 / (T39 m : ℝ) ^ 2 := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 9 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 2594073385365405696 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E m
  have hT1 : 1 ≤ T39 m := by show 1 ≤ (E39 m - 5) / 2; omega
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hTR := c4_T (m := m) (by omega)
  have hMR : (9 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hMR' : (2594073385365405696 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hm0R : (0 : ℝ) < m := by linarith
  have hT1R : (1 : ℝ) ≤ T39 m := by exact_mod_cast hT1
  have hT0R : (0 : ℝ) < T39 m := by linarith
  -- the weight
  have hK : Kgrid d = 9 ∨ Kgrid d = 72 := by
    unfold Kgrid; split_ifs
    · exact Or.inr rfl
    · exact Or.inl rfl
  have e3 : (m / Kgrid d) * d * Kd d = m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · show 9 * 2 ^ i / 9 * 1 * 9 = 9 * 2 ^ i; omega
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      rw [hk, pow_add, show (2 : ℕ) ^ 3 = 8 from rfl]
      show 9 * (2 ^ k * 8) / 72 * 8 * 9 = 9 * (2 ^ k * 8)
      omega
    · show 9 * 2 ^ i / 9 * 9 * 1 = 9 * 2 ^ i; omega
  have hKm : Kgrid d ∣ m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · exact ⟨2 ^ i, rfl⟩
    · obtain ⟨k, hk⟩ : ∃ k, i = k + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      exact ⟨2 ^ k, by rw [hk, pow_add]; show 9 * (2 ^ k * 2 ^ 3) = 72 * 2 ^ k; ring⟩
    · exact ⟨2 ^ i, rfl⟩
  have hw := c6_weight hmbig hK hKm hj1 hj2
  have hW0 : 0 ≤ 2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) := by
    have := x2_Fmin_nonneg (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)); linarith
  have hW1 : 2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) ≤ 1 := by
    have := c5_Fmin_le (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)); linarith
  -- the grid data `e`, `r`, `N` (as in C5)
  obtain ⟨e, he⟩ : ∃ e, e = Nat.gcd j (Kd d) := ⟨_, rfl⟩
  have he0 : 0 < e := by rw [he]; exact Nat.gcd_pos_of_pos_left _ hj1
  obtain ⟨r, hr⟩ : ∃ r, r = Kd d / e := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N, N = j / e := ⟨_, rfl⟩
  have hrg : rgrid d j = r := by rw [hr, he]; rfl
  have hNg : Ngrid d j = N := by rw [hN, he]; rfl
  rw [hrg, hNg]
  have e1 : N * e = j := by rw [hN, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have e2 : r * e = Kd d := by rw [hr, he]; exact Nat.div_mul_cancel (Nat.gcd_dvd_right _ _)
  have hcopNr : Nat.Coprime N r := by
    rw [hN, hr, he]; exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left _ hj1)
  have hKd9 : Kd d ∣ 9 := by unfold Kd; split_ifs <;> norm_num
  have hrKd : r ∣ Kd d := Dvd.intro e e2
  have hr9 : r ∣ 9 := hrKd.trans hKd9
  have hr1 : 1 ≤ r := Nat.pos_of_dvd_of_pos hr9 (by norm_num)
  have hrodd : r % 2 = 1 := Nat.odd_iff.mp ((by decide : Odd 9).of_dvd_nat hr9)
  have hrR : (r : ℝ) ≤ 9 := by exact_mod_cast Nat.le_of_dvd (by norm_num) hr9
  have hr9' : r ≤ 9 := Nat.le_of_dvd (by norm_num) hr9
  have hN1 : 1 ≤ N := by
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · rw [h0, zero_mul] at e1; omega
    · exact h0
  have hK72 : Kgrid d ≤ 72 := by rcases hK with h | h <;> omega
  have hN143 : N ≤ 143 := by
    have : N ≤ N * e := Nat.le_mul_of_pos_right N he0
    omega
  have hrelN : j * (m / Kgrid d) * d * r = N * m := by
    have key : j * (m / Kgrid d) * d * r * e = N * m * e := by
      calc j * (m / Kgrid d) * d * r * e = j * ((m / Kgrid d) * d * (r * e)) := by ring
        _ = j * m := by rw [e2, e3]
        _ = N * m * e := by rw [← e1]; ring
    exact Nat.eq_of_mul_eq_mul_right he0 key
  have hrelZ : (j : ℤ) * ((m : ℤ) / (Kgrid d : ℤ)) * d * r = N * m := by exact_mod_cast hrelN
  obtain ⟨Aint, hAint⟩ : ∃ a : ℤ, a = (N : ℤ) * Z := ⟨_, rfl⟩
  have hrel : ((j * (m / Kgrid d) : ℕ) : ℤ) * X * r = Aint * m := by
    rw [hAint, hT.hX]; push_cast; linear_combination Z * hrelZ
  have hlin : (m : ℤ) ∣ ((j * (m / Kgrid d) : ℕ) : ℤ) * c₁ * r := by
    obtain ⟨c', hc'⟩ := hT.lin
    exact ⟨N * c', by rw [hc']; push_cast; linear_combination c' * hrelZ⟩
  have hZr : IsCoprime (r : ℤ) Z := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd9, _⟩
    · exact (c5_cop9 h3).of_isCoprime_of_dvd_left (by exact_mod_cast hr9)
    · subst hd9
      have : r ∣ 1 := hrKd
      exact isCoprime_one_left.of_isCoprime_of_dvd_left (by exact_mod_cast this)
  have hA : Int.gcd Aint r = 1 := by
    rw [hAint]
    exact Int.isCoprime_iff_gcd_eq_one.mp ((Nat.isCoprime_iff_coprime.mpr hcopNr).mul_left hZr.symm)
  have hc := cube_bounds (m := m) (by omega) c₀ hT.eta (T := T39 m) hT1 k₀ hr1 hA hrel hlin
  dsimp only at hc
  obtain ⟨-, -, b3, b4⟩ := hc
  have hr2 : ¬ (r % 2 = 0) := by omega
  rw [if_neg hr2, add_zero, x3_rpow] at b3
  rw [if_neg hr2] at b4
  simp only [add_zero] at b4
  have hU0 := norm_nonneg (Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ))
  by_cases hqN : q ∣ N
  · rw [if_pos hqN]
    obtain ⟨N', hN'⟩ := hqN
    have hN'1 : 1 ≤ N' := by
      rcases Nat.eq_zero_or_pos N' with h0 | h0
      · rw [h0, mul_zero] at hN'; omega
      · exact h0
    have hN'143 : N' ≤ 143 := by
      have : N' ≤ q * N' := Nat.le_mul_of_pos_left N' (by omega)
      omega
    have hrelR : (q : ℝ) * Z = m * H + t := by exact_mod_cast hrelq
    set c : ℝ := (η : ℝ) * N' * t / m with hc
    have hηR : (η : ℝ) = 1 ∨ (η : ℝ) = -1 := by
      rcases hT.eta with h | h
      · left; rw [h]; norm_num
      · right; rw [h]; norm_num
    have hηa : |(η : ℝ)| = 1 := by rcases hηR with h | h <;> rw [h] <;> norm_num
    have hN'R1 : (1 : ℝ) ≤ N' := by exact_mod_cast hN'1
    have hN'R : (N' : ℝ) ≤ 143 := by exact_mod_cast hN'143
    have htR : |(t : ℝ)| ≤ 700 := by rw [← Int.cast_abs]; exact_mod_cast ht
    have ht0R : (0 : ℝ) < |(t : ℝ)| := abs_pos.mpr (by exact_mod_cast ht0)
    have hca : |c| = N' * |(t : ℝ)| / m := by
      rw [hc, abs_div, abs_mul, abs_mul, hηa, abs_of_pos hm0R, abs_of_nonneg (Nat.cast_nonneg N')]; ring
    have hNt : (N' : ℝ) * |(t : ℝ)| ≤ 143 * 700 := mul_le_mul hN'R htR (abs_nonneg _) (by norm_num)
    have hca2 : |c| ≤ 1 / 2 := by
      rw [hca, div_le_iff₀ hm0R]; linarith
    -- the arguments of the kernels
    have hsum : ∑ j' ∈ range r, DT (T39 m) (((η : ℝ) * Aint / m + j') / r) =
        ∑ j' ∈ range r, DT (T39 m) ((c + j') / r) := by
      rw [← c0_sum_shift (T39 m) r hr1 c (η * N' * H)]
      refine sum_congr rfl (fun j' _ => ?_)
      congr 2
      rw [hc, hAint]
      push_cast
      rw [hN']
      push_cast
      field_simp
      linear_combination (η : ℝ) * N' * hrelR
    rw [hsum] at b4
    have hS := c6_sum (T39 m) r hT1 hr1 hr9' c hca2
    -- the main kernel
    have hrR0 : (0 : ℝ) < r := by exact_mod_cast hr1
    have hz0 : c / r ≠ 0 := by
      apply div_ne_zero _ hrR0.ne'
      rw [hc]
      apply div_ne_zero _ hm0R.ne'
      apply mul_ne_zero (mul_ne_zero _ (by positivity)) (by exact_mod_cast ht0)
      rcases hηR with h | h <;> rw [h] <;> norm_num
    have hza : |c / r| = N' * |(t : ℝ)| / r / m := by
      rw [abs_div, hca, abs_of_pos hrR0]; ring
    have hz : |c / r| ≤ 1 / 1000 := by
      rw [hza, div_le_iff₀ hm0R, div_le_iff₀ hrR0]
      have : (1 : ℝ) ≤ r := by exact_mod_cast hr1
      nlinarith
    have hD1 := c6_DT_le_one (T39 m) hT1 (c / r)
    have hD2 := c6_main (T39 m) (c / r) hz0 hz
    have htn : ((t.natAbs : ℕ) : ℝ) = |(t : ℝ)| := by
      rw [← Int.cast_natCast, Int.natCast_natAbs, Int.cast_abs]
    have hqR : (1 : ℝ) ≤ q := by exact_mod_cast hq1
    have hq0' : (q : ℝ) ≠ 0 := by positivity
    have hN'0 : (N' : ℝ) ≠ 0 := by positivity
    have hr0' : (r : ℝ) ≠ 0 := hrR0.ne'
    have ht0' : |(t : ℝ)| ≠ 0 := ht0R.ne'
    have hB : 1 / ((T39 m : ℝ) ^ 2 * (314 / 100 * |c / r|) ^ 2) ≤
        (718 * (q : ℝ) * r / (100 * (N : ℝ) * ((t.natAbs : ℕ) : ℝ))) ^ 2 := by
      have ha0 : (0 : ℝ) < N' * |(t : ℝ)| / r := by positivity
      have hlow : 100 / 718 * (N' * |(t : ℝ)| / r) ≤ (T39 m : ℝ) * (314 / 100 * |c / r|) := by
        rw [hza]
        have h1 : (4439 / 100000 * m) * (314 / 100 * (N' * |(t : ℝ)| / r / m)) ≤
            (T39 m : ℝ) * (314 / 100 * (N' * |(t : ℝ)| / r / m)) :=
          mul_le_mul_of_nonneg_right hTR (by positivity)
        have h2 : (4439 / 100000 * (m : ℝ)) * (314 / 100 * (N' * |(t : ℝ)| / r / m)) =
            4439 / 100000 * (314 / 100) * (N' * |(t : ℝ)| / r) := by field_simp
        rw [h2] at h1
        nlinarith
      have e : 718 * (q : ℝ) * r / (100 * (N : ℝ) * ((t.natAbs : ℕ) : ℝ)) =
          1 / (100 / 718 * (N' * |(t : ℝ)| / r)) := by
        rw [hN', htn]; push_cast; field_simp
      rw [e, show 1 / ((T39 m : ℝ) ^ 2 * (314 / 100 * |c / r|) ^ 2) =
        (1 / ((T39 m : ℝ) * (314 / 100 * |c / r|))) ^ 2 by ring]
      apply pow_le_pow_left₀ (by positivity)
      exact one_div_le_one_div_of_le (by positivity) hlow
    have hDT0 : 0 ≤ DT (T39 m) (c / r) := by unfold DT; split_ifs <;> positivity
    have hmain : DT (T39 m) (c / r) ≤
        ((min 1 ((((718 * q * r : ℕ) : ℚ) / ((100 * N * t.natAbs : ℕ) : ℚ)) ^ 2) : ℚ) : ℝ) := by
      push_cast
      exact le_min hD1 (hD2.trans hB)
    have hM0 : (0 : ℝ) ≤ ((min 1 ((((718 * q * r : ℕ) : ℚ) / ((100 * N * t.natAbs : ℕ) : ℚ)) ^ 2) : ℚ) : ℝ) := by
      push_cast
      exact le_min zero_le_one (sq_nonneg _)
    obtain ⟨hC1, hC2⟩ := c6_Cq hr9
    rw [Rat.cast_mul, Rat.cast_mul]
    generalize ((min 1 ((((718 * q * r : ℕ) : ℚ) / ((100 * N * t.natAbs : ℕ) : ℚ)) ^ 2) : ℚ) : ℝ) = Mv at hmain hM0 ⊢
    generalize ((Cq r : ℚ) : ℝ) = Cv at hC1 ⊢
    have hsq0 : (0 : ℝ) ≤ 1 / √(r : ℝ) := by positivity
    have h1 : 1 / √(r : ℝ) * ∑ j' ∈ range r, DT (T39 m) ((c + j') / r) ≤
        1 / √(r : ℝ) * (DT (T39 m) (c / r) + 729 / (T39 m : ℝ) ^ 2) := mul_le_mul_of_nonneg_left hS hsq0
    have h2 : 1 / √(r : ℝ) * DT (T39 m) (c / r) ≤ Cv * Mv :=
      mul_le_mul hC1 hmain hDT0 (le_trans hsq0 hC1)
    have h3 : 1 / √(r : ℝ) * (729 / (T39 m : ℝ) ^ 2) ≤ 729 / (T39 m : ℝ) ^ 2 :=
      mul_le_of_le_one_left (by positivity) hC2
    have hUb : ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖ ≤
        Cv * Mv + 729 / (T39 m : ℝ) ^ 2 := by
      refine b4.trans ?_
      rw [mul_add] at h1
      linarith
    have hwC : 0 ≤ Cv * Mv := mul_nonneg (le_trans hsq0 hC1) hM0
    have g4 : (729 : ℝ) / (T39 m : ℝ) ^ 2 ≤ 552123 / (T39 m : ℝ) ^ 2 :=
      div_le_div_of_nonneg_right (by norm_num) (by positivity)
    have hE10 : (0 : ℝ) ≤ 729 / (T39 m : ℝ) ^ 2 := by positivity
    generalize 729 / (T39 m : ℝ) ^ 2 = E1 at hUb g4 hE10
    generalize 552123 / (T39 m : ℝ) ^ 2 = E2 at g4 ⊢
    generalize ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖ = u at hUb ⊢
    generalize 2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) = W at hw hW0 hW1 ⊢
    generalize ((w72 (j * (72 / Kgrid d)) : ℚ) : ℝ) = wv at hw ⊢
    have g1 := mul_le_mul_of_nonneg_left hUb hW0
    have g2 := mul_le_mul_of_nonneg_right hw hwC
    have g3 : W * E1 ≤ E1 := mul_le_of_le_one_left hE10 hW1
    rw [mul_add] at g1
    linarith
  · rw [if_neg hqN, Rat.cast_zero, zero_add]
    have hnd : ¬ (q : ℤ) ∣ (N : ℤ) * H := by
      intro hdv
      have hcop : IsCoprime (q : ℤ) H := by
        have := Int.isCoprime_iff_gcd_eq_one.mpr hco
        exact this.symm
      exact hqN (by exact_mod_cast hcop.dvd_of_dvd_mul_right hdv)
    generalize hy : (Aint : ℝ) / m = y at b3
    have hθq : 1 / (2 * (q : ℝ)) ≤ |y - round y| := by
      rw [← hy, hAint]; push_cast
      exact c6_theta (by omega) hq1 hN143 ht hrelq hnd _
    have hUf := c6_far b3 hθq (abs_sub_round y) (by exact_mod_cast hq1) (by exact_mod_cast hq)
      (Nat.cast_nonneg r) hrR hT0R
    calc 2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖
        ≤ ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖ := mul_le_of_le_one_left hU0 hW1
      _ ≤ _ := hUf

/-- C6 `five` (ND (5), with the rational table): a relation `qZ = mH + t`, `gcd(q, H) = 1`, `q ≤ 143`,
`0 < |t| ≤ 700` of a tested phase gives `.44 ≤ S5q d q |t|` (from C4b, C0, N1a) -/
theorem five {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 143) (ht0 : t ≠ 0)
    (ht : |t| ≤ 700) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S5q d q t.natAbs := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 9 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 2594073385365405696 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E m
  have hT1 : 1 ≤ T39 m := by show 1 ≤ (E39 m - 5) / 2; omega
  have hTR := c4_T (m := m) (by omega)
  have hMR' : (2594073385365405696 : ℝ) ≤ m := by exact_mod_cast hmbig'
  have hT0 : (0 : ℝ) < T39 m := by linarith
  have hK72 : Kgrid d ≤ 72 := by unfold Kgrid; split_ifs <;> norm_num
  obtain ⟨k₀, hk₀⟩ := grid_cert hT
  have hsum := Finset.sum_le_sum (fun j hj => c6_index hT k₀ hq1 hq ht0 ht hco hrel (j := j)
    (Finset.mem_Icc.mp hj).1 (Finset.mem_Icc.mp hj).2)
  rw [Finset.sum_add_distrib, sum_const, Nat.card_Icc, nsmul_eq_mul, ← Rat.cast_sum] at hsum
  have hS : (S5q d q t.natAbs : ℝ) = ((∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
      (if q ∣ Ngrid d j then w72 (j * (72 / Kgrid d)) * Cq (rgrid d j) *
          min 1 ((((718 * q * rgrid d j : ℕ) : ℚ) / ((100 * Ngrid d j * t.natAbs : ℕ) : ℚ)) ^ 2) else 0) : ℚ) : ℝ) := rfl
  rw [← hS] at hsum
  have hcard : ((2 * Kgrid d - 1 + 1 - 1 : ℕ) : ℝ) ≤ 143 := by
    exact_mod_cast (by omega : 2 * Kgrid d - 1 + 1 - 1 ≤ 143)
  have hbT : 2 * ((m : ℝ) + 1) / (T39 m : ℝ) ≤ 451 / 10 := by
    rw [div_le_iff₀ hT0]; linarith
  have hb3 : 8 / ((m : ℝ) + 1) ^ 3 ≤ 1 / 1000000 := by
    have h20 : (200 : ℝ) ≤ m + 1 := by linarith
    have h8 : (8000000 : ℝ) ≤ ((m : ℝ) + 1) ^ 3 := by
      calc (8000000 : ℝ) = 200 ^ 3 := by norm_num
        _ ≤ ((m : ℝ) + 1) ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
    rw [div_le_iff₀ (by positivity)]; linarith
  have hTT : (552123 : ℝ) / (T39 m : ℝ) ^ 2 ≤ 1 / 1000000000 := by
    have h1 : (100000000000 : ℝ) ≤ T39 m := by nlinarith
    have h2 : (100000000000 : ℝ) ^ 2 ≤ (T39 m : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) h1 2
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hE143 : ((2 * Kgrid d - 1 + 1 - 1 : ℕ) : ℝ) * (552123 / (T39 m : ℝ) ^ 2) ≤ 143 / 1000000000 :=
    le_trans (mul_le_mul hcard hTT (by positivity) (by norm_num)) (by norm_num)
  have hfin : (44 / 100 : ℝ) ≤ (S5q d q t.natAbs : ℝ) := by
    nlinarith [hk₀, hsum, hbT, hb3, hE143]
  have hfin' : ((44 / 100 : ℚ) : ℝ) ≤ (S5q d q t.natAbs : ℝ) := by
    rw [show ((44 / 100 : ℚ) : ℝ) = 44 / 100 by norm_num]; exact hfin
  exact Rat.cast_le.mp hfin'

end F12S.R12
