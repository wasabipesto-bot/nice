import F12B.Scale
import F12B.Fourier

/-!
# F12B.Bins: the exact expansion of a rounded phase (PROOF §3.1 "Binning"; CHECK-C §1(b), §2)
-/

namespace F12B

open Finset WeylTop

theorem binc_norm_le_one {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) : ‖binc M y₀ θ‖ ≤ 1 := by
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  unfold binc
  rw [norm_mul, norm_div, norm_one, Complex.norm_natCast]
  have h1 : ‖∑ y ∈ Ico y₀ M, ee (-(θ * y / M))‖ ≤ M := by
    calc _ ≤ ∑ y ∈ Ico y₀ M, ‖ee (-(θ * y / M))‖ := norm_sum_le _ _
      _ = ((Ico y₀ M).card : ℝ) := by
          rw [Finset.sum_congr rfl (fun y _ => norm_ee _)]; simp
      _ ≤ M := by rw [Nat.card_Ico]; exact_mod_cast Nat.sub_le M y₀
  rw [div_mul_eq_mul_div, one_mul, div_le_one hM']
  exact h1

/-- `‖-x‖ = ‖x‖` for the distance to the integers -/
theorem distInt_neg (x : ℝ) : distInt (-x) = distInt x := by
  apply le_antisymm
  · calc distInt (-x) ≤ |-x - ((-round x : ℤ) : ℝ)| := distInt_le _ _
      _ = distInt x := by
          rw [show -x - ((-round x : ℤ) : ℝ) = -(x - round x) by push_cast; ring, abs_neg]; rfl
  · calc distInt x ≤ |x - ((-round (-x) : ℤ) : ℝ)| := distInt_le _ _
      _ = distInt (-x) := by
          rw [show x - ((-round (-x) : ℤ) : ℝ) = -(-x - round (-x)) by push_cast; ring, abs_neg]; rfl

/-- the geometric bound: `|c| ≤ 1 / (2 M ‖θ/M‖)` -/
theorem binc_norm_le {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) :
    ‖binc M y₀ θ‖ * (2 * M * distInt (θ / M)) ≤ 1 := by
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  set S : ℂ := ∑ y ∈ Ico y₀ M, ee (-(θ * y / M)) with hS
  have hre : S = ∑ k ∈ range (M - y₀), ee (-(θ * y₀ / M) + (-(θ / M)) * k) := by
    rw [hS, Finset.sum_Ico_eq_sum_range]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    congr 1; push_cast; ring
  have hL := linear_sum_bound (-(θ * y₀ / M)) (-(θ / M)) (M - y₀)
  rw [distInt_neg, ← hre] at hL
  unfold binc
  rw [← hS, norm_mul, norm_div, norm_one, Complex.norm_natCast]
  have : 1 / (M : ℝ) * ‖S‖ * (2 * M * distInt (θ / M)) = 2 * (‖S‖ * distInt (θ / M)) := by
    field_simp
  rw [this]
  linarith

/-- the distance to the integers of a number of absolute value at most `1/2` -/
theorem distInt_eq_abs {x : ℝ} (hx : |x| ≤ 1 / 2) : distInt x = |x| := by
  apply le_antisymm
  · simpa using distInt_le x 0
  · unfold distInt
    by_cases hr : round x = 0
    · rw [hr]; simp
    · have h1 : (1 : ℝ) ≤ |((round x : ℤ) : ℝ)| := by
        rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hr
      have h2 := abs_sub_abs_le_abs_sub ((round x : ℤ) : ℝ) x
      rw [abs_sub_comm] at h2
      linarith

theorem distInt_small {M : ℕ} (hM : 0 < M) {θ : ℝ} (hθ : 2 * |θ| ≤ M) :
    distInt (θ / M) = |θ| / M := by
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  have h : |θ / M| = |θ| / M := by rw [abs_div, abs_of_pos hM']
  rw [distInt_eq_abs, h]
  rw [h, div_le_iff₀ hM']
  linarith

/-- the distance of `(j + κ)/M` to the integers for a signed residue `j ≠ 0` and `|κ| ≤ 1/2` -/
theorem distInt_bin {M : ℕ} (hM : 2 ≤ M) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : (|(j : ℝ)| - 1 / 2) / M ≤ distInt (((j : ℝ) + κ) / M) := by
  have hM' : (0 : ℝ) < M := by exact_mod_cast (show 0 < M by omega)
  have hjM : 2 * |(j : ℝ)| ≤ M := by
    have := sres_abs hj
    rw [← Int.cast_abs]; exact_mod_cast this
  have hj1 : (1 : ℝ) ≤ |(j : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hj0
  unfold distInt
  set z : ℤ := round (((j : ℝ) + κ) / M) with hz
  have key : |(j : ℝ)| - 1 / 2 ≤ |(j : ℝ) + κ - z * M| := by
    by_cases hz0 : z = 0
    · rw [hz0, Int.cast_zero, zero_mul, sub_zero]
      have h := abs_sub_abs_le_abs_sub (j : ℝ) (-κ)
      rw [abs_neg, sub_neg_eq_add] at h
      linarith
    · have hz1 : (1 : ℝ) ≤ |(z : ℝ)| := by
        rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hz0
      have hzM : (M : ℝ) ≤ |(z : ℝ) * M| := by
        rw [abs_mul, abs_of_pos hM']; nlinarith
      have h := abs_sub_abs_le_abs_sub ((z : ℝ) * M) ((j : ℝ) + κ)
      rw [abs_sub_comm] at h
      have h3 := abs_add_le (j : ℝ) κ
      linarith
  rw [show ((j : ℝ) + κ) / M - z = ((j : ℝ) + κ - z * M) / M by field_simp, abs_div,
    abs_of_pos hM']
  exact (div_le_div_iff_of_pos_right hM').mpr key

/-- the envelope: `|c_j| ≤ 1/(2|j| - 1)` -/
theorem binc_env {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : ‖binc M y₀ ((j : ℝ) + κ)‖ * (2 * |(j : ℝ)| - 1) ≤ 1 := by
  have hM' : (0 : ℝ) < M := by exact_mod_cast (show 0 < M by omega)
  have h1 := binc_norm_le (show 0 < M by omega) y₀ ((j : ℝ) + κ)
  have h2 := distInt_bin hM hj hj0 hκ
  have h3 : 2 * |(j : ℝ)| - 1 ≤ 2 * M * distInt (((j : ℝ) + κ) / M) := by
    have := mul_le_mul_of_nonneg_left h2 (by positivity : (0 : ℝ) ≤ 2 * M)
    rw [show 2 * (M : ℝ) * ((|(j : ℝ)| - 1 / 2) / M) = 2 * |(j : ℝ)| - 1 by
      field_simp] at this
    exact this
  calc _ ≤ ‖binc M y₀ ((j : ℝ) + κ)‖ * (2 * M * distInt (((j : ℝ) + κ) / M)) :=
        mul_le_mul_of_nonneg_left h3 (norm_nonneg _)
    _ ≤ 1 := h1

/-- `Σ_{|j| ≤ n} F(j) = 1 + 2 H(n)` for `F(0) = 1`, `F(j) = 1/|j|` -/
theorem sum_Icc_sym (n : ℕ) :
    ∑ j ∈ Icc (-(n : ℤ)) n, (if j = 0 then (1 : ℝ) else 1 / |(j : ℝ)|)
      = 1 + 2 * ∑ k ∈ Icc 1 n, (1 : ℝ) / k := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hset : Icc (-((n + 1 : ℕ) : ℤ)) ((n + 1 : ℕ) : ℤ)
        = insert (-((n + 1 : ℕ) : ℤ)) (insert ((n + 1 : ℕ) : ℤ) (Icc (-(n : ℤ)) n)) := by
      ext x; simp only [mem_Icc, mem_insert]; push_cast; omega
    rw [hset, sum_insert (by simp only [mem_insert, mem_Icc]; push_cast; omega),
      sum_insert (by simp only [mem_Icc]; push_cast; omega), ih,
      Finset.sum_Icc_succ_top (by omega), if_neg (by omega), if_neg (by omega)]
    push_cast
    rw [abs_neg, abs_of_pos (by positivity)]
    ring

/-- the absolute sum of the bin coefficients -/
theorem sum_binc_le {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {κ : ℝ} (hκ : |κ| ≤ 1 / 2) :
    ∑ j ∈ sres M, ‖binc M y₀ ((j : ℝ) + κ)‖ ≤ 2 * LL M := by
  have hM0 : 0 < M := by omega
  set F : ℤ → ℝ := fun j => if j = 0 then 1 else 1 / |(j : ℝ)| with hF
  have hle : ∀ j ∈ sres M, ‖binc M y₀ ((j : ℝ) + κ)‖ ≤ F j := by
    intro j hj
    by_cases hj0 : j = 0
    · simp only [hF, if_pos hj0]; exact binc_norm_le_one hM0 _ _
    · simp only [hF, if_neg hj0]
      have h1 := binc_env hM y₀ hj hj0 hκ
      have hj1 : (1 : ℝ) ≤ |(j : ℝ)| := by
        rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hj0
      rw [le_div_iff₀ (by linarith)]
      nlinarith [norm_nonneg (binc M y₀ ((j : ℝ) + κ))]
  have hsub : sres M ⊆ Icc (-((M / 2 : ℕ) : ℤ)) ((M / 2 : ℕ) : ℤ) := by
    intro j hj
    unfold sres at hj
    rw [mem_Ico] at hj
    rw [mem_Icc]
    omega
  have hFnn : ∀ j, 0 ≤ F j := by
    intro j; simp only [hF]; split_ifs <;> positivity
  have hLL : LL (M / 2) + 1 ≤ LL M := by
    unfold LL
    rw [Nat.log_div_base]
    have : 1 ≤ Nat.log 2 M := Nat.le_log_of_pow_le (by norm_num) (by simpa using hM)
    omega
  have hLLR : (LL (M / 2) : ℝ) + 1 ≤ LL M := by exact_mod_cast hLL
  calc ∑ j ∈ sres M, ‖binc M y₀ ((j : ℝ) + κ)‖ ≤ ∑ j ∈ sres M, F j := sum_le_sum hle
    _ ≤ ∑ j ∈ Icc (-((M / 2 : ℕ) : ℤ)) ((M / 2 : ℕ) : ℤ), F j :=
        sum_le_sum_of_subset_of_nonneg hsub (fun j _ _ => hFnn j)
    _ = 1 + 2 * ∑ k ∈ Icc 1 (M / 2), (1 : ℝ) / k := sum_Icc_sym (M / 2)
    _ ≤ 1 + 2 * (LL (M / 2) : ℝ) := by gcongr; exact harm_le _
    _ ≤ 2 * LL M := by linarith

/-- the finite Fourier expansion of `y ↦ e(-θ y / M) [y₀ ≤ y]` on `0 ≤ y < M` -/
theorem bin_expand {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) (y : ℕ) (hy : y < M) :
    ∑ j ∈ sres M, binc M y₀ ((j : ℝ) + θ) * ee ((j : ℝ) * y / M)
      = if y₀ ≤ y then ee (-(θ * y / M)) else 0 := by
  have hM' : (M : ℝ) ≠ 0 := by exact_mod_cast hM.ne'
  have hterm : ∀ j : ℤ, binc M y₀ ((j : ℝ) + θ) * ee ((j : ℝ) * y / M)
      = ∑ y' ∈ Ico y₀ M, 1 / (M : ℂ) *
          (ee (-(θ * y' / M)) * ee ((((y : ℤ) - y' : ℤ) : ℝ) * j / M)) := by
    intro j
    unfold binc
    rw [mul_assoc, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun y' _ => ?_)
    rw [← ee_add, ← ee_add]
    congr 2
    push_cast
    ring
  have step1 : ∑ j ∈ sres M, binc M y₀ ((j : ℝ) + θ) * ee ((j : ℝ) * y / M)
      = ∑ y' ∈ Ico y₀ M, 1 / (M : ℂ) * (ee (-(θ * y' / M)) *
          ∑ j ∈ sres M, ee ((((y : ℤ) - y' : ℤ) : ℝ) * j / M)) := by
    rw [Finset.sum_congr rfl (fun j _ => hterm j), Finset.sum_comm]
    refine Finset.sum_congr rfl (fun y' _ => ?_)
    rw [Finset.mul_sum, Finset.mul_sum]
  have hterm2 : ∀ y' ∈ Ico y₀ M, 1 / (M : ℂ) * (ee (-(θ * y' / M)) *
        ∑ j ∈ sres M, ee ((((y : ℤ) - y' : ℤ) : ℝ) * j / M))
        = if y = y' then ee (-(θ * y / M)) else 0 := by
    intro y' hy'
    rw [orth_sres hM]
    rw [mem_Ico] at hy'
    by_cases hyy : y = y'
    · subst hyy
      have hMC : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
      rw [if_pos (by simp), if_pos rfl, ← mul_assoc, mul_comm (1 / (M : ℂ)), mul_assoc,
        one_div_mul_cancel hMC, mul_one]
    · have : ¬ (M : ℤ) ∣ ((y : ℤ) - y') := by
        intro hd
        have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
        omega
      rw [if_neg this, if_neg hyy, mul_zero, mul_zero]
  rw [step1, Finset.sum_congr rfl hterm2, Finset.sum_ite_eq]
  simp only [mem_Ico]
  by_cases h0 : y₀ ≤ y
  · rw [if_pos ⟨h0, hy⟩, if_pos h0]
  · rw [if_neg (fun h => h0 h.1), if_neg h0]

/-- **the exact expansion of a digit** (PROOF §3.1, first display): for every integer `Y` and
frequency `h`, `e(h ⌊b (Y mod m^p)/m^p⌋ / b) = Σ_j c_j e((h + j b) Y / m^p)`, `b = m + 1` -/
theorem bdig_expand {m : ℕ} (hm : 2 ≤ m) (p : ℕ) (hp : 1 ≤ p) (h Y : ℤ) :
    ee ((h : ℝ) * (bdig (m + 1) p Y : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres (m ^ p), binc (m ^ p) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ee (((h : ℝ) + j * ((m : ℝ) + 1)) * Y / ((m ^ p : ℕ) : ℝ)) := by
  have hM0 : 0 < m ^ p := pow_pos (by omega) p
  have hPR : ((m ^ p : ℕ) : ℝ) = (m : ℝ) ^ p := by push_cast; rfl
  have hP0 : (m : ℝ) ^ p ≠ 0 := by rw [← hPR]; exact_mod_cast hM0.ne'
  have hm1 : (m : ℝ) + 1 ≠ 0 := by positivity
  set Y' : ℕ := (Y % (m : ℤ) ^ p).toNat with hY'
  have hY'eq : ((Y' : ℕ) : ℤ) = Y % (m : ℤ) ^ p :=
    Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hM0.ne'))
  set d : ℕ := (m + 1) * Y' / m ^ p with hd
  set y : ℕ := (m + 1) * Y' % m ^ p with hy
  have hdy : m ^ p * d + y = (m + 1) * Y' := Nat.div_add_mod _ _
  have hylt : y < m ^ p := Nat.mod_lt _ hM0
  have hbd : bdig (m + 1) p Y = d := by
    unfold bdig
    simp only [Nat.add_sub_cancel]
    rfl
  have hq : (Y' : ℤ) + (m : ℤ) ^ p * (Y / (m : ℤ) ^ p) = Y := by
    rw [hY'eq, add_comm]; exact Int.mul_ediv_add_emod Y _
  set q : ℤ := Y / (m : ℤ) ^ p with hqdef
  have hqR : (Y' : ℝ) + (m : ℝ) ^ p * q = Y := by exact_mod_cast hq
  have hdyR : (m : ℝ) ^ p * d + y = ((m : ℝ) + 1) * Y' := by exact_mod_cast hdy
  have hterm : ∀ j : ℤ, ee (((h : ℝ) + j * ((m : ℝ) + 1)) * Y / ((m ^ p : ℕ) : ℝ))
      = ee ((h : ℝ) * Y' / ((m ^ p : ℕ) : ℝ)) * ee ((j : ℝ) * y / ((m ^ p : ℕ) : ℝ)) := by
    intro j
    rw [← ee_add]
    have hz : ((h : ℝ) + j * ((m : ℝ) + 1)) * Y / ((m ^ p : ℕ) : ℝ)
        = ((h : ℝ) * Y' / ((m ^ p : ℕ) : ℝ) + (j : ℝ) * y / ((m ^ p : ℕ) : ℝ))
          + ((h * q + j * (d + (m + 1) * q) : ℤ) : ℝ) := by
      rw [hPR, ← hqR]
      push_cast
      field_simp
      linear_combination (-(j : ℝ)) * hdyR
    rw [hz, ee_add, ee_intCast, mul_one]
  rw [Finset.sum_congr rfl (fun j _ => by rw [hterm j, mul_left_comm]), ← Finset.mul_sum,
    bin_expand hM0 0 _ y hylt, if_pos (Nat.zero_le _), ← ee_add, hbd]
  congr 1
  rw [hPR]
  push_cast
  field_simp
  linear_combination (h : ℝ) * hdyR

/-- the expansion of the label of a linear block (PROOF §2 "Linear estimate", first display, with
the cut written as a second bin coefficient) -/
theorem linLab_expand {m : ℕ} (hm : 2 ≤ m) (B s y₀ : ℕ) (h : ℤ) (i : ℕ) :
    ee ((h : ℝ) * (linLab m B s y₀ i : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres m, (binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
            + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1)))
          * ee (((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m) := by
  have hm0 : 0 < m := by omega
  have hmR : (m : ℝ) ≠ 0 := by exact_mod_cast hm0.ne'
  have hm1 : (m : ℝ) + 1 ≠ 0 := by positivity
  set n : ℕ := (B + s * i) % m with hn
  set q : ℕ := (B + s * i) / m with hq
  have hnq : m * q + n = B + s * i := Nat.div_add_mod _ _
  have hnlt : n < m := Nat.mod_lt _ hm0
  have hlab : linLab m B s y₀ i = n + (if y₀ ≤ n then 1 else 0) := rfl
  set κ : ℝ := (h : ℝ) / ((m : ℝ) + 1) with hκ
  have hterm : ∀ j : ℤ, ee (((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m)
      = ee ((h : ℝ) * n / m) * ee ((j : ℝ) * n / m) := by
    intro j
    rw [← ee_add]
    have hz : ((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m
        = ((h : ℝ) * n / m + (j : ℝ) * n / m) + (((h + j) * q : ℤ) : ℝ) := by
      rw [← hnq]; push_cast; field_simp; ring
    rw [hz, ee_add, ee_intCast, mul_one]
  have hsplit : ∀ j : ℤ, (binc m 0 ((j : ℝ) + κ) + (ee κ - 1) * binc m y₀ ((j : ℝ) + κ))
        * ee (((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m)
      = ee ((h : ℝ) * n / m) * (binc m 0 ((j : ℝ) + κ) * ee ((j : ℝ) * n / m))
        + ee ((h : ℝ) * n / m) * ((ee κ - 1) * (binc m y₀ ((j : ℝ) + κ) * ee ((j : ℝ) * n / m))) := by
    intro j; rw [hterm j]; ring
  rw [Finset.sum_congr rfl (fun j _ => hsplit j), Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, ← Finset.mul_sum, bin_expand hm0 0 κ n hnlt, bin_expand hm0 y₀ κ n hnlt,
    if_pos (Nat.zero_le _), hlab]
  have hcast : ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 := by push_cast; ring
  rw [hcast]
  have hring : ∀ a x e : ℂ, a * x + a * ((e - 1) * x) = a * x * e := by intros; ring
  split_ifs with hy
  · rw [hring, ← ee_add, ← ee_add]
    congr 1
    rw [hκ]
    push_cast
    field_simp
    ring
  · have e : (h : ℝ) * n / m + -(κ * n / m) = (h : ℝ) * n / ((m : ℝ) + 1) := by
      rw [hκ]; field_simp; ring
    rw [mul_zero, mul_zero, add_zero, ← ee_add, e, add_zero]

end F12B
