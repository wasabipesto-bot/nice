import R12G3Quad

/-!
# Round 12, leg L3: C0 `cube_bounds` (ND (4) and the expansion used for (5)) (`R12C0Cube`)

From G3 `quad_bounds` with `ψ(κ) = h·F(k₀ + κ)/m` for the phase (1) `F = Fq m X c₁ η c₀`:
with `h·X·r = A·m` and `h·c₁·r = m·s`, `ψ(κ) = (A/r)·C(κ,2) + βκ + γ` exactly, where
`β = (A·k₀ + s)/r + η·A/(r·m)` (design Part 4.2). The bounds (i), (i′) are G3's. For (ii),
`r·β + η_r = (A·k₀ + s) + η·A/m + η_r` is `±(A/m + η_r)` up to an integer, so `sin²(π·)` agrees
(`c0_sin_sq_of`, `c0_trans`). For the expansion, the integer `A·k₀ + s` shifts the kernel index `j` modulo `r`,
and `D_T` has period one (`c0_DT_add_int`, `c0_sum_shift`). Helpers carry the prefix `c0_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10 WeylTop

/-- `sin²(x + nπ) = sin² x` -/
lemma c0_sin_sq_add_nat (x : ℝ) (n : ℕ) : Real.sin (x + n * π) ^ 2 = Real.sin x ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show x + ((n + 1 : ℕ) : ℝ) * π = (x + n * π) + π by push_cast; ring, Real.sin_add_pi, neg_sq, ih]

/-- `D_T` has period one -/
lemma c0_DT_add_one (T : ℕ) (z : ℝ) : DT T (z + 1) = DT T z := by
  have h1 : Real.sin (π * (z + 1)) = -Real.sin (π * z) := by rw [mul_add, mul_one, Real.sin_add_pi]
  have h2 : Real.sin (π * T * (z + 1)) ^ 2 = Real.sin (π * T * z) ^ 2 := by
    rw [show π * T * (z + 1) = π * T * z + (T : ℕ) * π by ring, c0_sin_sq_add_nat]
  unfold DT
  rw [h1]
  by_cases hs : Real.sin (π * z) = 0
  · rw [if_pos (by rw [hs, neg_zero]), if_pos hs]
  · rw [if_neg (by rwa [neg_eq_zero]), if_neg hs, div_pow, div_pow, h2, mul_pow, mul_pow, neg_sq]

lemma c0_DT_add_int (T : ℕ) (z : ℝ) (n : ℤ) : DT T (z + n) = DT T z := by
  induction n using Int.induction_on with
  | zero => simp
  | succ k ih =>
    rw [show z + ((k + 1 : ℤ) : ℝ) = (z + (k : ℤ)) + 1 by push_cast; ring, c0_DT_add_one, ih]
  | pred k ih =>
    have h := c0_DT_add_one T (z + ((-(k : ℤ) - 1 : ℤ) : ℝ))
    rw [show z + ((-(k : ℤ) - 1 : ℤ) : ℝ) + 1 = z + ((-(k : ℤ) : ℤ) : ℝ) by push_cast; ring, ih] at h
    exact h.symm

/-- a `d`-periodic real function has the same sum over every window of length `d` -/
lemma c0_window (p : ℤ → ℝ) {d : ℕ} (hp : ∀ a, p (a + d) = p a) (k : ℕ) :
    ∑ t ∈ range d, p ((k : ℤ) + t) = ∑ t ∈ range d, p (t : ℤ) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := sum_range_succ (fun t => p ((k : ℤ) + t)) d
    have h2 := sum_range_succ' (fun t => p ((k : ℤ) + t)) d
    beta_reduce at h1 h2
    have e : ∀ t : ℕ, p ((k : ℤ) + ((t + 1 : ℕ) : ℤ)) = p (((k + 1 : ℕ) : ℤ) + t) := by
      intro t; congr 1; push_cast; ring
    simp_rw [e] at h2
    have e2 : p ((k : ℤ) + (d : ℕ)) = p (k : ℤ) := by rw [hp]
    rw [← ih]
    simp only [Nat.cast_zero, add_zero] at h2
    linear_combination h1 - h2 + e2

/-- an integer shift of the kernel index modulo `r` does not change the sum of the kernels -/
lemma c0_sum_shift (T r : ℕ) (hr : 1 ≤ r) (c : ℝ) (N : ℤ) :
    ∑ j ∈ range r, DT T ((c + j + N) / r) = ∑ j ∈ range r, DT T ((c + j) / r) := by
  have hrR : (r : ℝ) ≠ 0 := by
    have : (0 : ℝ) < r := by exact_mod_cast hr
    exact this.ne'
  have hrZ : (0 : ℤ) < r := by exact_mod_cast hr
  let g : ℤ → ℝ := fun a => DT T ((c + a) / r)
  have hper : ∀ a : ℤ, g (a + r) = g a := by
    intro a
    show DT T ((c + ((a + r : ℤ) : ℝ)) / r) = DT T ((c + a) / r)
    rw [← c0_DT_add_int T ((c + a) / r) 1]
    congr 1
    push_cast
    field_simp
    ring
  have hperk : ∀ a k : ℤ, g (a + r * k) = g a := by
    intro a k
    induction k using Int.induction_on with
    | zero => rw [mul_zero, add_zero]
    | succ k ih => rw [show a + (r : ℤ) * (k + 1) = (a + r * k) + r by ring, hper, ih]
    | pred k ih => rw [← ih, show a + (r : ℤ) * (-(k : ℤ)) = (a + r * (-(k : ℤ) - 1)) + r by ring, hper]
  have hρ : ((N % r).toNat : ℤ) = N % r := Int.toNat_of_nonneg (Int.emod_nonneg _ hrZ.ne')
  have e : ((N % r : ℤ) : ℝ) + (r : ℝ) * ((N / r : ℤ) : ℝ) = N := by
    exact_mod_cast Int.emod_add_mul_ediv N r
  calc ∑ j ∈ range r, DT T ((c + j + N) / r) = ∑ j ∈ range r, g (((N % r).toNat : ℤ) + j) := by
        refine sum_congr rfl (fun j _ => ?_)
        rw [← hperk (((N % r).toNat : ℤ) + j) (N / r)]
        show DT T ((c + j + N) / r) = DT T ((c + ((((N % r).toNat : ℤ) + j + r * (N / r) : ℤ) : ℝ)) / r)
        rw [hρ]
        congr 2
        push_cast
        linear_combination -e
    _ = ∑ j ∈ range r, g (j : ℤ) := c0_window g hper _
    _ = ∑ j ∈ range r, DT T ((c + j) / r) := by
        refine sum_congr rfl (fun j _ => ?_)
        show DT T ((c + ((j : ℤ) : ℝ)) / r) = _
        rw [Int.cast_natCast]

/-- `sin²(π(y + n)) = sin²(πy)` -/
lemma c0_sin_sq_int (y : ℝ) (n : ℤ) : Real.sin (π * (y + n)) ^ 2 = Real.sin (π * y) ^ 2 := by
  have h1 := x3_sin_sq (y + n) n
  have h2 := x3_sin_sq y 0
  rw [add_sub_cancel_right] at h1
  rw [Int.cast_zero, sub_zero] at h2
  rw [← h1, h2]

lemma c0_sin_sq_of (y z : ℝ) (n : ℤ) (h : z = y + n ∨ z = -y + n) :
    Real.sin (π * z) ^ 2 = Real.sin (π * y) ^ 2 := by
  rcases h with rfl | rfl
  · exact c0_sin_sq_int y n
  · rw [c0_sin_sq_int, mul_neg, Real.sin_neg, neg_sq]

/-- bound (ii) moves between two arguments with the same `sin²(π·)` -/
lemma c0_trans {Q : ℝ} {r T : ℕ} (y y' : ℝ) (hs : Real.sin (π * y') ^ 2 = Real.sin (π * y) ^ 2)
    (hθ : 0 < |y - round y|)
    (hg : 0 < |y' - round y'| →
      Q ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * |y' - round y'|) ^ 2)) :
    Q ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * |y - round y|) ^ 2) := by
  have e1 : Real.sin (π * |y - round y|) ^ 2 = Real.sin (π * y) ^ 2 := x3_sin_sq y (round y)
  have e2 : Real.sin (π * |y' - round y'|) ^ 2 = Real.sin (π * y') ^ 2 := x3_sin_sq y' (round y')
  have hle : |y - round y| ≤ 1 / 2 := abs_sub_round y
  have hpos : 0 < Real.sin (π * |y - round y|) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · exact mul_pos Real.pi_pos hθ
    · nlinarith [Real.pi_pos]
  have hpos2 : 0 < Real.sin (π * |y - round y|) ^ 2 := pow_pos hpos 2
  have hθ' : 0 < |y' - round y'| := by
    rcases (abs_nonneg (y' - round y')).lt_or_eq with h | h
    · exact h
    · exfalso
      have h0 : Real.sin (π * |y' - round y'|) ^ 2 = 0 := by rw [← h]; simp
      rw [e2, hs, ← e1] at h0
      linarith
  have := hg hθ'
  rwa [e2, hs, ← e1] at this

/-- C0 `cube_bounds` (ND (4) and the expansion used for (5)): for the phase (1), a frequency `h` with
`h·X/m = A/r` in lowest terms and `r·h·c₁/m` integral, `θ = ‖A/m + [2 | r]/2‖` (for `X = dZ`: `A = NZ`,
`θ = ‖NZ/m + [2 | r]/2‖`). From G3 with `β = A·k₀/r + h·c₁/m + η·A/(r·m)` -/
theorem cube_bounds {m : ℕ} (hm : 2 ≤ m) {X c₁ η : ℤ} (c₀ : ℝ) (hη : η = 1 ∨ η = -1) {T : ℕ} (hT : 1 ≤ T)
    (k₀ : ℤ) {h r : ℕ} {A : ℤ} (hr : 1 ≤ r) (hA : Int.gcd A r = 1) (hrel : (h : ℤ) * X * r = A * m)
    (hlin : (m : ℤ) ∣ h * c₁ * r) :
    let ηr : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(A : ℝ) / m + ηr - round ((A : ℝ) / m + ηr)|
    let U : ℂ := Ucub m (Fq m X c₁ η c₀) T k₀ h
    ‖U‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖U‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖U‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    ‖U‖ ≤ 1 / √(r : ℝ) * ∑ j ∈ Finset.range r, DT T (((η : ℝ) * A / m + ηr + j) / r) := by
  dsimp only
  obtain ⟨s, hs⟩ := hlin
  have hm0 : (m : ℝ) ≠ 0 := by
    have : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
    exact this.ne'
  have hr0 : (r : ℝ) ≠ 0 := by
    have : (0 : ℝ) < r := by exact_mod_cast hr
    exact this.ne'
  have e1 : ((h : ℤ) : ℝ) * X = A * m / r := by
    rw [eq_div_iff hr0]; exact_mod_cast hrel
  have e2 : ((h : ℤ) : ℝ) * c₁ = m * s / r := by
    rw [eq_div_iff hr0]; exact_mod_cast hs
  have hψ : ∀ κ : ℤ, ∃ n : ℤ, ((h : ℤ) : ℝ) * (Fq m X c₁ η c₀ (k₀ + κ) / m) =
      (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) +
        (((A * k₀ + s : ℤ) : ℝ) / r + (η : ℝ) * A / (r * m)) * κ +
        ((A : ℝ) / r * ((k₀ : ℝ) * ((k₀ : ℝ) - 1) / 2) + (s : ℝ) * k₀ / r + (η : ℝ) * A * k₀ / (r * m) +
          (h : ℝ) * c₀ / m) + n := by
    intro κ
    refine ⟨0, ?_⟩
    calc ((h : ℤ) : ℝ) * (Fq m X c₁ η c₀ (k₀ + κ) / m)
        = (((h : ℤ) : ℝ) * X) * (((k₀ + κ : ℤ) : ℝ) * (((k₀ + κ : ℤ) : ℝ) - 1) / 2) / m
          + (((h : ℤ) : ℝ) * c₁) * ((k₀ + κ : ℤ) : ℝ) / m
          + (η : ℝ) * (((h : ℤ) : ℝ) * X) * ((k₀ + κ : ℤ) : ℝ) / (m : ℝ) ^ 2
          + ((h : ℤ) : ℝ) * c₀ / m := by unfold Fq; ring
      _ = (A * m / r) * (((k₀ + κ : ℤ) : ℝ) * (((k₀ + κ : ℤ) : ℝ) - 1) / 2) / m
          + (m * s / r) * ((k₀ + κ : ℤ) : ℝ) / m
          + (η : ℝ) * (A * m / r) * ((k₀ + κ : ℤ) : ℝ) / (m : ℝ) ^ 2
          + ((h : ℤ) : ℝ) * c₀ / m := by rw [e1, e2]
      _ = _ := by push_cast; field_simp; ring
  have hUq : Ucub m (Fq m X c₁ η c₀) T k₀ h = ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T,
      (wT T κ : ℂ) * eX (((h : ℤ) : ℝ) * (Fq m X c₁ η c₀ (k₀ + κ) / m)) := rfl
  rw [hUq]
  have hG := quad_bounds hT hr hA _ _ (fun κ => ((h : ℤ) : ℝ) * (Fq m X c₁ η c₀ (k₀ + κ) / m)) hψ
  dsimp only at hG
  obtain ⟨g1, g2, g3, g4⟩ := hG
  refine ⟨g1, g2, fun hθ0 => ?_, ?_⟩
  · refine c0_trans _ _ ?_ hθ0 g3
    have hb : (r : ℝ) * (((A * k₀ + s : ℤ) : ℝ) / r + (η : ℝ) * A / (r * m)) =
        ((A * k₀ + s : ℤ) : ℝ) + (η : ℝ) * A / m := by
      field_simp
    rw [hb]
    rcases hη with rfl | rfl
    · exact c0_sin_sq_of _ _ (A * k₀ + s) (Or.inl (by push_cast; ring))
    · by_cases hr2 : r % 2 = 0
      · simp only [hr2, ↓reduceIte]
        exact c0_sin_sq_of _ _ (A * k₀ + s + 1) (Or.inr (by push_cast; ring))
      · simp only [hr2, ↓reduceIte]
        exact c0_sin_sq_of _ _ (A * k₀ + s) (Or.inr (by push_cast; ring))
  · refine g4.trans (le_of_eq ?_)
    rw [← c0_sum_shift T r hr ((η : ℝ) * A / m + (if r % 2 = 0 then 1 / 2 else 0 : ℝ)) (A * k₀ + s)]
    refine congrArg (fun S => 1 / √(r : ℝ) * S) (sum_congr rfl (fun j _ => congrArg (DT T) ?_))
    push_cast
    field_simp
    ring

end F12S.R12
