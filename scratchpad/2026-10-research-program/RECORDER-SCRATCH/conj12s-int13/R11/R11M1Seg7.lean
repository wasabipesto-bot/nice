import R11Defs
import R8SMiddle

/-!
# Round 11, leg L5: M1 `mid7_digit` (XII8 Lemmas 1, 3 for the segment of `X₇`) (`R11M1Seg7`)

The cube polynomial `(a z^L + (c − a) z^v − c)³`, `L = u + v`, has ten monomials (`l5_cube_expand`); the sum of
`cubeCoef · g` over the exponents above any cut is the sum over the monomials above the cut (`l5_expand`). Above
`cut7 u v = max(2L, L + 2v)` only `a³ z^(3L)` and `3a²(c − a) z^(2L+v)` remain (`l5_expand7`), with coefficient sum
`X₇`. With `Y = a·b^L`, `Z = (c − a)·b^v − c`: `m³n³ = (Y + Z)³ = b^K·H + PL`, `PL = −3Y²c + 3YZ² + Z³`,
`|PL| ≤ 4m³·b^cut7 < b^kn` (`l5_low_bound`); round 8's `mid_floor` then gives the digit, as in `mid_cube_digit`.
Helpers carry the prefix `l5_`.
-/

set_option linter.unusedVariables false

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness F12S.Next.C0

local notation "PC" => Polynomial.C
local notation "PX" => (Polynomial.X : Polynomial ℤ)

/-- the sum of `coeff · g` of one monomial over the exponents above `cut` -/
theorem l5_mono_sum (N cut e : ℕ) (he : e < N) (x : ℤ) (g : ℕ → ℤ) :
    ∑ f ∈ (Finset.range N).filter (fun f => cut < f), (PC x * PX ^ e).coeff f * g f =
      if cut < e then x * g e else 0 := by
  by_cases hc : cut < e
  · rw [if_pos hc, Finset.sum_eq_single e]
    · rw [Polynomial.coeff_C_mul_X_pow, if_pos rfl]
    · intro f _ hf
      rw [Polynomial.coeff_C_mul_X_pow, if_neg hf, zero_mul]
    · intro h
      exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr he, hc⟩) h
  · rw [if_neg hc]
    apply Finset.sum_eq_zero
    intro f hf
    have hf' := (Finset.mem_filter.mp hf).2
    rw [Polynomial.coeff_C_mul_X_pow, if_neg (by omega), zero_mul]

/-- the ten monomials of the cube polynomial -/
theorem l5_cube_expand (a c u v : ℕ) :
    (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)) ^ 3 =
      PC ((a : ℤ) ^ 3) * PX ^ (3 * (u + v)) + PC (3 * (a : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ (2 * (u + v) + v) +
      PC (-(3 * (a : ℤ) ^ 2 * c)) * PX ^ (2 * (u + v)) +
      PC (3 * (a : ℤ) * ((c : ℤ) - a) ^ 2) * PX ^ (u + v + 2 * v) +
      PC (-(6 * (a : ℤ) * c * ((c : ℤ) - a))) * PX ^ (u + v + v) + PC (3 * (a : ℤ) * (c : ℤ) ^ 2) * PX ^ (u + v) +
      PC (((c : ℤ) - a) ^ 3) * PX ^ (3 * v) + PC (-(3 * (c : ℤ) * ((c : ℤ) - a) ^ 2)) * PX ^ (2 * v) +
      PC (3 * (c : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ v + PC (-((c : ℤ) ^ 3)) * PX ^ 0 := by
  simp only [map_mul, map_pow, map_sub, map_neg, map_ofNat]
  ring

/-- the sum of `cubeCoef · g` over the exponents above any cut, monomial by monomial -/
theorem l5_expand (a c u v cut : ℕ) (g : ℕ → ℤ) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), cubeCoef a c u v f * g f =
      (if cut < 3 * (u + v) then (a : ℤ) ^ 3 * g (3 * (u + v)) else 0) +
      (if cut < 2 * (u + v) + v then 3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * g (2 * (u + v) + v) else 0) +
      (if cut < 2 * (u + v) then -(3 * (a : ℤ) ^ 2 * c) * g (2 * (u + v)) else 0) +
      (if cut < u + v + 2 * v then 3 * (a : ℤ) * ((c : ℤ) - a) ^ 2 * g (u + v + 2 * v) else 0) +
      (if cut < u + v + v then -(6 * (a : ℤ) * c * ((c : ℤ) - a)) * g (u + v + v) else 0) +
      (if cut < u + v then 3 * (a : ℤ) * (c : ℤ) ^ 2 * g (u + v) else 0) +
      (if cut < 3 * v then ((c : ℤ) - a) ^ 3 * g (3 * v) else 0) +
      (if cut < 2 * v then -(3 * (c : ℤ) * ((c : ℤ) - a) ^ 2) * g (2 * v) else 0) +
      (if cut < v then 3 * (c : ℤ) ^ 2 * ((c : ℤ) - a) * g v else 0) +
      (if cut < 0 then -((c : ℤ) ^ 3) * g 0 else 0) := by
  have hc : ∀ f, cubeCoef a c u v f = (PC ((a : ℤ) ^ 3) * PX ^ (3 * (u + v)) +
      PC (3 * (a : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ (2 * (u + v) + v) +
      PC (-(3 * (a : ℤ) ^ 2 * c)) * PX ^ (2 * (u + v)) +
      PC (3 * (a : ℤ) * ((c : ℤ) - a) ^ 2) * PX ^ (u + v + 2 * v) +
      PC (-(6 * (a : ℤ) * c * ((c : ℤ) - a))) * PX ^ (u + v + v) + PC (3 * (a : ℤ) * (c : ℤ) ^ 2) * PX ^ (u + v) +
      PC (((c : ℤ) - a) ^ 3) * PX ^ (3 * v) + PC (-(3 * (c : ℤ) * ((c : ℤ) - a) ^ 2)) * PX ^ (2 * v) +
      PC (3 * (c : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ v + PC (-((c : ℤ) ^ 3)) * PX ^ 0).coeff f := by
    intro f
    unfold cubeCoef
    rw [l5_cube_expand]
  simp only [hc, Polynomial.coeff_add, add_mul, Finset.sum_add_distrib]
  rw [l5_mono_sum _ _ _ (show 3 * (u + v) < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show 2 * (u + v) + v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show 2 * (u + v) < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show u + v + 2 * v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show u + v + v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show u + v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show 3 * v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show 2 * v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show v < 3 * (u + v) + 1 by omega),
    l5_mono_sum _ _ _ (show 0 < 3 * (u + v) + 1 by omega)]

/-- above `cut7 u v` only the two top monomials remain -/
theorem l5_expand7 (a c u v : ℕ) (hu : 1 ≤ u) (hv : 1 ≤ v) (g : ℕ → ℤ) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut7 u v < f), cubeCoef a c u v f * g f =
      (a : ℤ) ^ 3 * g (3 * (u + v)) + 3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * g (2 * (u + v) + v) := by
  rw [l5_expand]
  have h7 : cut7 u v = u + v + v + max u v := rfl
  rw [h7, if_pos (show u + v + v + max u v < 3 * (u + v) by omega),
    if_pos (show u + v + v + max u v < 2 * (u + v) + v by omega),
    if_neg (show ¬ u + v + v + max u v < 2 * (u + v) by omega),
    if_neg (show ¬ u + v + v + max u v < u + v + 2 * v by omega),
    if_neg (show ¬ u + v + v + max u v < u + v + v by omega),
    if_neg (show ¬ u + v + v + max u v < u + v by omega),
    if_neg (show ¬ u + v + v + max u v < 3 * v by omega),
    if_neg (show ¬ u + v + v + max u v < 2 * v by omega),
    if_neg (show ¬ u + v + v + max u v < v by omega),
    if_neg (show ¬ u + v + v + max u v < 0 by omega)]
  ring

/-- `Fcut k / m = R / m³` with `R = Σ_{f>cut} Y_f·(1 + m·t + m²·C(t, 2))`, `t = f − k − 1` (round 8's `mid_real`
for any cut) -/
theorem l5_real {m a c u v cut kn : ℕ} (hm : 1 ≤ m) :
    Fcut m a c u v cut (kn : ℤ) / m =
      (Int.cast (∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), (cubeCoef a c u v f *
        (1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) + (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)))) :
          ℝ) / ((m ^ 3 : ℕ) : ℝ) := by
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f) with hfs
  have hC : ∀ f : ℕ, ((((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2 : ℤ) : ℝ) =
      ((f : ℝ) - ((kn : ℤ) : ℝ) - 1) * ((f : ℝ) - ((kn : ℤ) : ℝ) - 2) / 2 := by
    intro f
    rw [Int.cast_div (Int.even_mul_pred_self _).two_dvd (by norm_num)]
    push_cast; ring
  have hRr : (Int.cast (∑ f ∈ fs, (cubeCoef a c u v f * (1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) +
      (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)))) : ℝ) =
      ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) + (m : ℝ) * ∑ f ∈ fs, (f : ℝ) * (cubeCoef a c u v f : ℝ) -
        (m : ℝ) * (((kn : ℤ) : ℝ) + 1) * ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) +
        (m : ℝ) ^ 2 * ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) *
          (((f : ℝ) - ((kn : ℤ) : ℝ) - 1) * ((f : ℝ) - ((kn : ℤ) : ℝ) - 2) / 2) := by
    rw [Int.cast_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro f _
    simp only [Int.cast_mul, Int.cast_add, Int.cast_one, Int.cast_pow, Int.cast_natCast]
    rw [hC f]
    push_cast
    ring
  have hm0 : (m : ℝ) ≠ 0 := by positivity
  rw [hRr]
  simp only [Fcut]
  push_cast
  field_simp
  ring

/-- the low part of the cube above `cut`: `|−3Y²c + 3YZ² + Z³| < b^kn` when `2L, L + 2v, 3v ≤ cut` and
`cut + 4 ≤ kn` -/
theorem l5_low_bound {M a c : ℤ} {L v cut kn : ℕ} (hM : 1 ≤ M) (ha1 : 1 ≤ a) (haM : a ≤ M - 1) (hc1 : 1 ≤ c)
    (hcM : c ≤ M - 1) (hv : 1 ≤ v) (h2L : 2 * L ≤ cut) (hL2v : L + 2 * v ≤ cut) (h3v : 3 * v ≤ cut)
    (hkn : cut + 4 ≤ kn) :
    |-(3 * (a * (M + 1) ^ L) ^ 2 * c) + 3 * (a * (M + 1) ^ L) * ((c - a) * (M + 1) ^ v - c) ^ 2 +
      ((c - a) * (M + 1) ^ v - c) ^ 3| < (M + 1) ^ kn := by
  set B : ℤ := M + 1 with hB
  have hB1 : 1 ≤ B := by rw [hB]; linarith
  have hB0 : 0 ≤ B := by linarith
  set U : ℤ := B ^ cut with hU
  have hBL : 0 ≤ B ^ L := pow_nonneg hB0 L
  have hBv0 : 0 ≤ B ^ v := pow_nonneg hB0 v
  have hBv : B ≤ B ^ v := by
    calc B = B ^ 1 := (pow_one B).symm
      _ ≤ B ^ v := pow_le_pow_right₀ hB1 hv
  set Y : ℤ := a * B ^ L with hY
  set Z : ℤ := (c - a) * B ^ v - c with hZ
  have hY0 : 0 ≤ Y := mul_nonneg (by linarith) hBL
  have hYle : Y ≤ M * B ^ L := mul_le_mul_of_nonneg_right (by linarith) hBL
  have hZabs : |Z| ≤ M * B ^ v := by
    rw [abs_le]
    constructor
    · have h1 : 2 * B ^ v ≤ (c - a + M) * B ^ v := mul_le_mul_of_nonneg_right (by linarith) hBv0
      rw [hZ]; linarith
    · have h1 : (c - a) * B ^ v ≤ M * B ^ v := mul_le_mul_of_nonneg_right (by linarith) hBv0
      rw [hZ]; linarith
  have hM0 : 0 ≤ M := by linarith
  have hMBv : 0 ≤ M * B ^ v := mul_nonneg hM0 hBv0
  -- the three powers of `B` below `U`
  have p1 : B ^ L * B ^ L ≤ U := by rw [← pow_add]; exact pow_le_pow_right₀ hB1 (by omega)
  have p2 : B ^ L * (B ^ v * B ^ v) ≤ U := by rw [← pow_add, ← pow_add]; exact pow_le_pow_right₀ hB1 (by omega)
  have p3 : B ^ v * (B ^ v * B ^ v) ≤ U := by rw [← pow_add, ← pow_add]; exact pow_le_pow_right₀ hB1 (by omega)
  have hM3 : 0 ≤ M ^ 3 := by positivity
  -- term 1: `0 ≤ Y²c ≤ M³U`
  have t1a : 0 ≤ Y ^ 2 * c := mul_nonneg (by positivity) (by linarith)
  have t1b : Y ^ 2 * c ≤ M ^ 3 * U := by
    have hY2 : Y ^ 2 ≤ (M * B ^ L) ^ 2 := pow_le_pow_left₀ hY0 hYle 2
    have : Y ^ 2 * c ≤ (M * B ^ L) ^ 2 * M := mul_le_mul hY2 (by linarith) (by linarith) (by positivity)
    have e : (M * B ^ L) ^ 2 * M = M ^ 3 * (B ^ L * B ^ L) := by ring
    rw [e] at this
    exact this.trans (mul_le_mul_of_nonneg_left p1 hM3)
  -- term 2: `0 ≤ YZ² ≤ M³U`
  have hZ2 : Z ^ 2 ≤ (M * B ^ v) ^ 2 := by
    rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg Z) hZabs 2
  have t2a : 0 ≤ Y * Z ^ 2 := mul_nonneg hY0 (sq_nonneg Z)
  have t2b : Y * Z ^ 2 ≤ M ^ 3 * U := by
    have : Y * Z ^ 2 ≤ (M * B ^ L) * (M * B ^ v) ^ 2 := mul_le_mul hYle hZ2 (sq_nonneg Z) (by positivity)
    have e : (M * B ^ L) * (M * B ^ v) ^ 2 = M ^ 3 * (B ^ L * (B ^ v * B ^ v)) := by ring
    rw [e] at this
    exact this.trans (mul_le_mul_of_nonneg_left p2 hM3)
  -- term 3: `|Z³| ≤ M³U`
  have t3 : |Z ^ 3| ≤ M ^ 3 * U := by
    rw [abs_pow]
    have : |Z| ^ 3 ≤ (M * B ^ v) ^ 3 := pow_le_pow_left₀ (abs_nonneg Z) hZabs 3
    have e : (M * B ^ v) ^ 3 = M ^ 3 * (B ^ v * (B ^ v * B ^ v)) := by ring
    rw [e] at this
    exact this.trans (mul_le_mul_of_nonneg_left p3 hM3)
  have t3' := abs_le.mp t3
  -- `4M³ < B⁴`
  have hU0 : 0 < U := by positivity
  have h4 : 4 * M ^ 3 < B ^ 4 := by rw [hB]; nlinarith [sq_nonneg (M - 1), sq_nonneg M, pow_pos (by linarith : (0:ℤ) < M) 3]
  have h4U : 4 * M ^ 3 * U < B ^ 4 * U := mul_lt_mul_of_pos_right h4 hU0
  have hBk : B ^ 4 * U ≤ B ^ kn := by rw [hU, ← pow_add]; exact pow_le_pow_right₀ hB1 (by omega)
  rw [abs_lt]
  constructor <;> linarith

/-- M1 `mid7_digit` (XII8 Lemmas 1, 3 (a), (d) for the segment of `X₇`): round 8's `mid_cube_digit` for the
exponents above `cut7 u v = max(2L, L + 2v)` -/
theorem mid7_digit {m n u v a c : ℕ} (hm : 8 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a)
    (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) {kn : ℕ} (hk1 : cut7 u v + 4 ≤ kn)
    (hk2 : kn + 1 ≤ cut7 u v + min u v) (hX : ¬ (m : ℤ) ∣ X7 a c) :
    digit m (Fcut m a c u v (cut7 u v) (kn : ℤ) / m) = ((dig (m + 1) (n ^ 3) kn : ℕ) : ℤ) := by
  have h7 : cut7 u v = u + v + v + max u v := rfl
  have hu5 : 5 ≤ u := by omega
  have hv5 : 5 ≤ v := by omega
  have hK : kn + 1 ≤ 2 * (u + v) + v := by omega
  have hk1' : u + v + v + max u v + 4 ≤ kn := by omega
  -- the value `m³ n³`
  have hD := two_run_eq hd
  push_cast at hD
  have hmn : (m : ℤ) * n = a * ((m : ℤ) + 1) ^ (u + v) + ((c : ℤ) - a) * ((m : ℤ) + 1) ^ v - c := by
    linear_combination hD
  set B : ℤ := (m : ℤ) + 1 with hB
  set t1 := 2 * (u + v) + v - (kn + 1) with ht1
  set t3 := 3 * (u + v) - (kn + 1) with ht3
  set H : ℤ := 3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * B ^ t1 + (a : ℤ) ^ 3 * B ^ t3 with hH
  set PL : ℤ := -(3 * ((a : ℤ) * B ^ (u + v)) ^ 2 * c) + 3 * ((a : ℤ) * B ^ (u + v)) *
      (((c : ℤ) - a) * B ^ v - c) ^ 2 + (((c : ℤ) - a) * B ^ v - c) ^ 3 with hPL
  have hN : (m : ℤ) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = B ^ (kn + 1) * H + PL := by
    have e1 : B ^ (kn + 1) * B ^ t1 = B ^ (2 * (u + v) + v) := by rw [← pow_add]; congr 1; omega
    have e3 : B ^ (kn + 1) * B ^ t3 = B ^ (3 * (u + v)) := by rw [← pow_add]; congr 1; omega
    have q3 : (B ^ (u + v)) ^ 3 = B ^ (3 * (u + v)) := by rw [← pow_mul, mul_comm]
    have q21 : (B ^ (u + v)) ^ 2 * B ^ v = B ^ (2 * (u + v) + v) := by rw [← pow_mul, ← pow_add, mul_comm 2]
    rw [hH, hPL]
    push_cast
    linear_combination (((m : ℤ) * n) ^ 2 + (m : ℤ) * n * ((a : ℤ) * B ^ (u + v) + ((c : ℤ) - a) * B ^ v - c) +
        ((a : ℤ) * B ^ (u + v) + ((c : ℤ) - a) * B ^ v - c) ^ 2) * hmn + (a : ℤ) ^ 3 * q3 - (a : ℤ) ^ 3 * e3 +
      3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * q21 - 3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * e1
  -- `R` and `X`
  set R : ℤ := ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut7 u v < f),
      cubeCoef a c u v f * (1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) +
      (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2)) with hR
  have c1 : ((2 * (u + v) + v : ℕ) : ℤ) - ((kn : ℤ) + 1) = (t1 : ℤ) := by omega
  have c3 : ((3 * (u + v) : ℕ) : ℤ) - ((kn : ℤ) + 1) = (t3 : ℤ) := by omega
  have hRe : R = (a : ℤ) ^ 3 * (1 + (m : ℤ) * (t3 : ℤ) + (m : ℤ) ^ 2 * ((t3 : ℤ) * ((t3 : ℤ) - 1) / 2)) +
      3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * (1 + (m : ℤ) * (t1 : ℤ) + (m : ℤ) ^ 2 * ((t1 : ℤ) * ((t1 : ℤ) - 1) / 2)) := by
    rw [hR, l5_expand7 a c u v (by omega) (by omega) (fun f => 1 + (m : ℤ) * ((f : ℤ) - (kn + 1)) +
      (m : ℤ) ^ 2 * (((f : ℤ) - (kn + 1)) * ((f : ℤ) - (kn + 1) - 1) / 2))]
    beta_reduce
    rw [c1, c3]
  have hHR : (m : ℤ) ^ 3 ∣ H - R := by
    have d1 := (mid_pow_cube (m : ℤ) t1).symm.dvd
    have d3 := (mid_pow_cube (m : ℤ) t3).symm.dvd
    have e : H - R =
        3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * (B ^ t1 - (1 + (m : ℤ) * (t1 : ℤ) +
          (m : ℤ) ^ 2 * ((t1 : ℤ) * ((t1 : ℤ) - 1) / 2))) +
        (a : ℤ) ^ 3 * (B ^ t3 - (1 + (m : ℤ) * (t3 : ℤ) + (m : ℤ) ^ 2 * ((t3 : ℤ) * ((t3 : ℤ) - 1) / 2))) := by
      rw [hRe, hH]; ring
    rw [e]
    exact dvd_add (Dvd.dvd.mul_left d1 _) (Dvd.dvd.mul_left d3 _)
  have hRX : (m : ℤ) ∣ R - X7 a c := by
    rw [hRe]
    unfold X7
    exact ⟨(a : ℤ) ^ 3 * ((t3 : ℤ) + (m : ℤ) * ((t3 : ℤ) * ((t3 : ℤ) - 1) / 2)) +
      3 * (a : ℤ) ^ 2 * ((c : ℤ) - a) * ((t1 : ℤ) + (m : ℤ) * ((t1 : ℤ) * ((t1 : ℤ) - 1) / 2)), by ring⟩
  -- the bound on the low part
  have hm1 : (1 : ℤ) ≤ (m : ℤ) := by exact_mod_cast (by omega : 1 ≤ m)
  have haM' : (a : ℤ) ≤ (m : ℤ) - 1 := by
    have : (a : ℤ) < m := by exact_mod_cast ham
    linarith
  have hcM' : (c : ℤ) ≤ (m : ℤ) - 1 := by
    have : (c : ℤ) < m := by exact_mod_cast hcm
    linarith
  have hPLb : |PL| < B ^ kn := by
    rw [hPL]
    exact l5_low_bound (L := u + v) (cut := u + v + v + max u v) hm1 (by exact_mod_cast ha1) haM'
      (by exact_mod_cast hc1) hcM' (by omega) (by omega) (by omega) (by omega) hk1'
  have hfl := mid_floor (by omega) hN hPLb hHR hRX hX
  rw [l5_real (by omega), rat_digit m (m ^ 3) R (by positivity)]
  show _ = ((n ^ 3 / (m + 1) ^ kn % (m + 1) : ℕ) : ℤ)
  rw [hfl]
  push_cast
  ring

end F12S.R11
