import F6A.Defs

/-!
# F6A.Prefix: the prefix residues of `A³` and `A²` (abstract; no parity of `k`)
(BLUEPRINT-F6A §5; written proof PROOF-v1 §2, Lemmas 2.1–2.4). Everything here is stated for arbitrary
integers satisfying the relation package `Rel`; `Params.rel_of_side` supplies it for the parameters of `k`.
-/

namespace F6A

open Finset Polynomial

/-- the coefficients `H_ι`: `h, D, …, D, z` -/
def Hc (s : ℕ) (h z D : ℤ) (ι : ℕ) : ℤ :=
  if ι = 0 then h else if ι < s then D else if ι = s then z else 0

/-- the coefficients `A_ι = [ι = 0] - [ι = s] + p H_ι + p² T_ι` (`0` beyond `s`) -/
def Ac (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) (ι : ℕ) : ℤ :=
  (if ι = 0 then 1 else 0) - (if ι = s then 1 else 0) + p * Hc s h z D ι
    + (p : ℤ) ^ 2 * (if ι ≤ s then T ι else 0)

/-- the polynomial with coefficients `c 0, …, c s` -/
noncomputable def polyOf (s : ℕ) (c : ℕ → ℤ) : ℤ[X] := ∑ ι ∈ range (s + 1), C (c ι) * X ^ ι

/-- the prefix value `Σ_{ν ≤ t} [f]_ν B^(t - ν)` -/
def pre (f : ℤ[X]) (B : ℤ) (t : ℕ) : ℤ := ∑ ν ∈ range (t + 1), f.coeff ν * B ^ (t - ν)

/-- the relations between the parameters that the reset uses (PROOF §1 table, Lemma 1.1, Lemma 2.2) -/
structure Rel (p m s : ℕ) (h z D J κ0 κ2 v0 v2 a c β : ℤ) (T : ℕ → ℤ) (B : ℤ) : Prop where
  h3 : 3 * h = v0 + κ0 * p
  z3 : 3 * z = κ2 * p - v2 - m
  D3 : 3 * D = J * p - m
  T0 : (p : ℤ) ∣ 3 * T 0 - (a - κ0 - 3 * h ^ 2)
  Ts : (p : ℤ) ∣ 3 * T s - (1 - s - κ2 - m * v2 - β - c + 3 * z ^ 2)
  Ti : ∀ ι : ℕ, 0 < ι → ι < s →
    (p : ℤ) ∣ 3 * T ι - (-2 - m * v0 - β - J - 6 * h * D - 3 * ((ι : ℤ) - 1) * D ^ 2)
  Gm : (p : ℤ) ∣ m * (v0 - v2) + D * (2 * (v0 - v2) - s * m) + 3
  Bm : (p : ℤ) ^ 3 ∣ B - (1 + m * p + β * (p : ℤ) ^ 2)

theorem pre_zero (f : ℤ[X]) (B : ℤ) : pre f B 0 = f.coeff 0 := by
  simp [pre]

theorem pre_succ (f : ℤ[X]) (B : ℤ) (t : ℕ) : pre f B (t + 1) = B * pre f B t + f.coeff (t + 1) := by
  unfold pre
  rw [Finset.sum_range_succ, Finset.mul_sum, Nat.sub_self, pow_zero, mul_one]
  congr 1
  apply Finset.sum_congr rfl
  intro ν hν
  have : ν ≤ t := Nat.lt_succ_iff.mp (Finset.mem_range.mp hν)
  rw [show t + 1 - ν = (t - ν) + 1 by omega, pow_succ]
  ring

theorem coeff_polyOf (s : ℕ) (c : ℕ → ℤ) (ν : ℕ) :
    (polyOf s c).coeff ν = if ν ≤ s then c ν else 0 := by
  simp [polyOf, Finset.sum_ite_eq]

theorem natDegree_polyOf (s : ℕ) (c : ℕ → ℤ) : (polyOf s c).natDegree ≤ s := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro N hN
  rw [coeff_polyOf]
  split_ifs
  · omega
  · rfl

/-- the reversed sum is the value of the reflected polynomial -/
theorem rev_eq_eval (f : ℤ[X]) {N : ℕ} (hf : f.natDegree ≤ N) (B : ℤ) :
    ∑ ν ∈ range (N + 1), f.coeff ν * B ^ (N - ν) = (reflect N f).eval B := by
  have hd : (reflect N f).natDegree < N + 1 := by
    have h1 := natDegree_reflect_le (N := N) (p := f)
    have h2 : max N f.natDegree = N := max_eq_left hf
    omega
  rw [eval_eq_sum_range' hd]
  symm
  rw [← Finset.sum_range_reflect]
  apply Finset.sum_congr rfl
  intro j hj
  have hj' : j ≤ N := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
  rw [coeff_reflect, revAt_le (by omega : N + 1 - 1 - j ≤ N)]
  congr 2
  omega

/-- the reversed evaluation is multiplicative: `rev N f = Σ_{ν ≤ N} [f]_ν B^(N - ν)` -/
theorem rev_mul (f g : ℤ[X]) {N M : ℕ} (hf : f.natDegree ≤ N) (hg : g.natDegree ≤ M) (B : ℤ) :
    ∑ ν ∈ range (N + M + 1), (f * g).coeff ν * B ^ (N + M - ν)
      = (∑ ν ∈ range (N + 1), f.coeff ν * B ^ (N - ν)) * ∑ ν ∈ range (M + 1), g.coeff ν * B ^ (M - ν) := by
  rw [rev_eq_eval f hf, rev_eq_eval g hg,
    rev_eq_eval (f * g) (natDegree_mul_le.trans (add_le_add hf hg)), reflect_mul f g hf hg, eval_mul]

/-- `Ĥ = H + p T` as polynomials -/
theorem polyOf_Hhat (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) :
    polyOf s (fun ι => Hc s h z D ι + p * T ι) = polyOf s (Hc s h z D) + C (p : ℤ) * polyOf s T := by
  ext ν
  simp only [coeff_add, coeff_C_mul, coeff_polyOf]
  split_ifs <;> ring

/-- `A = (1 - X^s) + p Ĥ` as polynomials -/
theorem polyOf_Ac (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) :
    polyOf s (Ac p s h z D T)
      = 1 - X ^ s + C (p : ℤ) * polyOf s (fun ι => Hc s h z D ι + p * T ι) := by
  ext ν
  simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_polyOf, coeff_one, coeff_X_pow]
  unfold Ac
  split_ifs <;> first | omega | ring

/-- the cube of `A`, with the part divisible by `p³` collected -/
theorem A3_expand (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) : ∃ E : ℤ[X],
    (polyOf s (Ac p s h z D T)) ^ 3
      = (1 - C 3 * X ^ s + C 3 * X ^ (2 * s) - X ^ (3 * s))
        + C (3 * (p : ℤ)) * polyOf s (fun ι => Hc s h z D ι + p * T ι)
        - C (6 * (p : ℤ)) * (X ^ s * polyOf s (fun ι => Hc s h z D ι + p * T ι))
        + C (3 * (p : ℤ)) * (X ^ (2 * s) * polyOf s (fun ι => Hc s h z D ι + p * T ι))
        + C (3 * (p : ℤ) ^ 2) * (polyOf s (Hc s h z D)) ^ 2
        - C (3 * (p : ℤ) ^ 2) * (X ^ s * (polyOf s (Hc s h z D)) ^ 2)
        + C ((p : ℤ) ^ 3) * E := by
  refine ⟨(polyOf s (Hc s h z D) + C (p : ℤ) * polyOf s T) ^ 3
    + 3 * (1 - X ^ s) * (2 * polyOf s (Hc s h z D) * polyOf s T + C (p : ℤ) * (polyOf s T) ^ 2), ?_⟩
  rw [polyOf_Ac, polyOf_Hhat]
  simp only [C_mul, C_pow, C_ofNat]
  ring

/-- the square of `A`, with the part divisible by `p²` collected -/
theorem A2_expand (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) : ∃ E : ℤ[X],
    (polyOf s (Ac p s h z D T)) ^ 2
      = (1 - C 2 * X ^ s + X ^ (2 * s))
        + C (2 * (p : ℤ)) * polyOf s (Hc s h z D)
        - C (2 * (p : ℤ)) * (X ^ s * polyOf s (Hc s h z D))
        + C ((p : ℤ) ^ 2) * E := by
  refine ⟨2 * (1 - X ^ s) * polyOf s T + (polyOf s (Hc s h z D) + C (p : ℤ) * polyOf s T) ^ 2, ?_⟩
  rw [polyOf_Ac, polyOf_Hhat]
  simp only [C_mul, C_pow, C_ofNat]
  ring

/-- the coefficients of `H` are the `H_ι` (they vanish beyond `s`) -/
theorem coeff_polyOf_Hc (s : ℕ) (h z D : ℤ) (i : ℕ) :
    (polyOf s (Hc s h z D)).coeff i = Hc s h z D i := by
  rw [coeff_polyOf]
  unfold Hc
  split_ifs <;> omega

/-- a sum of a function constant on an interval -/
theorem sum_Ico_const {f : ℕ → ℤ} {a b : ℕ} (hab : a ≤ b) (c : ℤ)
    (hf : ∀ i, a ≤ i → i < b → f i = c) : ∑ i ∈ Ico a b, f i = ((b : ℤ) - a) * c := by
  rw [Finset.sum_congr rfl (fun i hi => hf i (Finset.mem_Ico.mp hi).1 (Finset.mem_Ico.mp hi).2),
    Finset.sum_const, Nat.card_Ico, nsmul_eq_mul, Nat.cast_sub hab]

/-- **PROOF Lemma 2.1, the `H²` column.** -/
theorem coeff_H2 (s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (ν : ℕ) :
    ((polyOf s (Hc s h z D)) ^ 2).coeff ν
      = if ν = 0 then h ^ 2
        else if ν < s then 2 * h * D + ((ν : ℤ) - 1) * D ^ 2
        else if ν = s then 2 * h * z + ((s : ℤ) - 1) * D ^ 2
        else if ν < 2 * s then 2 * z * D + (2 * (s : ℤ) - 1 - ν) * D ^ 2
        else if ν = 2 * s then z ^ 2 else 0 := by
  rw [pow_two, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  simp only [coeff_polyOf_Hc]
  rw [Finset.range_eq_Ico]
  rcases Nat.eq_zero_or_pos ν with rfl | hν0
  · simp [Hc, pow_two]
  rw [ite_eq_right (by omega)]
  by_cases hA : ν < s
  · rw [ite_eq_left hA, ← Finset.sum_Ico_consecutive _ (by omega : 0 ≤ 1) (by omega : 1 ≤ ν + 1),
      ← Finset.sum_Ico_consecutive _ (by omega : 1 ≤ ν) (by omega : ν ≤ ν + 1),
      sum_Ico_const (by omega) (h * D) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (D * D) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (D * h) (by intro i h1 h2; unfold Hc; split_ifs <;> omega)]
    push_cast
    ring
  rw [ite_eq_right hA]
  by_cases hB : ν = s
  · subst hB
    rw [ite_eq_left rfl, ← Finset.sum_Ico_consecutive _ (by omega : 0 ≤ 1) (by omega : 1 ≤ ν + 1),
      ← Finset.sum_Ico_consecutive _ (by omega : 1 ≤ ν) (by omega : ν ≤ ν + 1),
      sum_Ico_const (by omega) (h * z) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (D * D) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (z * h) (by intro i h1 h2; unfold Hc; split_ifs <;> omega)]
    push_cast
    ring
  rw [ite_eq_right hB]
  by_cases hC : ν < 2 * s
  · rw [ite_eq_left hC]
    obtain ⟨t, rfl⟩ : ∃ t, ν = s + t := ⟨ν - s, by omega⟩
    rw [← Finset.sum_Ico_consecutive _ (by omega : 0 ≤ t) (by omega : t ≤ s + t + 1),
      ← Finset.sum_Ico_consecutive _ (by omega : t ≤ t + 1) (by omega : t + 1 ≤ s + t + 1),
      ← Finset.sum_Ico_consecutive _ (by omega : t + 1 ≤ s) (by omega : s ≤ s + t + 1),
      ← Finset.sum_Ico_consecutive _ (by omega : s ≤ s + 1) (by omega : s + 1 ≤ s + t + 1),
      sum_Ico_const (by omega) 0 (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (D * z) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (D * D) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (z * D) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) 0 (by intro i h1 h2; unfold Hc; split_ifs <;> omega)]
    push_cast
    ring
  rw [ite_eq_right hC]
  by_cases hD : ν = 2 * s
  · rw [ite_eq_left hD]
    subst hD
    rw [← Finset.sum_Ico_consecutive _ (by omega : 0 ≤ s) (by omega : s ≤ 2 * s + 1),
      ← Finset.sum_Ico_consecutive _ (by omega : s ≤ s + 1) (by omega : s + 1 ≤ 2 * s + 1),
      sum_Ico_const (by omega) 0 (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) (z * z) (by intro i h1 h2; unfold Hc; split_ifs <;> omega),
      sum_Ico_const (by omega) 0 (by intro i h1 h2; unfold Hc; split_ifs <;> omega)]
    push_cast
    ring
  rw [ite_eq_right hD, sum_Ico_const (by omega) 0
    (by intro i h1 h2; unfold Hc; split_ifs <;> omega)]
  ring

/-- **PROOF Lemma 2.1, cube.** `[A³]_ν` modulo `p³` through shifts of `Ĥ = H + pT` and of `H²`. -/
theorem coeff_A3 (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) (ν : ℕ) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff ν
      ≡ ((if ν = 0 then 1 else 0) - (if ν = s then 3 else 0) + (if ν = 2 * s then 3 else 0)
            - (if ν = 3 * s then 1 else 0))
        + 3 * p * ((polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff ν
            - 2 * (if s ≤ ν then (polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff (ν - s) else 0)
            + (if 2 * s ≤ ν then (polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff (ν - 2 * s) else 0))
        + 3 * (p : ℤ) ^ 2 * (((polyOf s (Hc s h z D)) ^ 2).coeff ν
            - (if s ≤ ν then ((polyOf s (Hc s h z D)) ^ 2).coeff (ν - s) else 0))
        [ZMOD (p : ℤ) ^ 3] := by
  obtain ⟨E, hE⟩ := A3_expand p s h z D T
  rw [hE]
  simp only [coeff_add, coeff_sub]
  rw [coeff_C_mul_X_pow, coeff_C_mul_X_pow]
  simp only [coeff_C_mul, coeff_one, coeff_X_pow, coeff_X_pow_mul']
  rw [Int.modEq_iff_dvd]
  exact ⟨-(E.coeff ν), by ring⟩

/-- **PROOF Lemma 2.1, square.** `[A²]_ν` modulo `p²`. -/
theorem coeff_A2 (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) (ν : ℕ) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff ν
      ≡ ((if ν = 0 then 1 else 0) - (if ν = s then 2 else 0) + (if ν = 2 * s then 1 else 0))
        + 2 * p * ((polyOf s (Hc s h z D)).coeff ν
            - (if s ≤ ν then (polyOf s (Hc s h z D)).coeff (ν - s) else 0))
        [ZMOD (p : ℤ) ^ 2] := by
  obtain ⟨E, hE⟩ := A2_expand p s h z D T
  rw [hE]
  simp only [coeff_add, coeff_sub]
  rw [coeff_C_mul_X_pow]
  simp only [coeff_C_mul, coeff_one, coeff_X_pow, coeff_X_pow_mul']
  rw [Int.modEq_iff_dvd]
  exact ⟨-(E.coeff ν), by ring⟩

/-! ### The six regimes of `[A³]_ν` and the four of `[A²]_ν` (the `if`s of `coeff_A3`, `coeff_A2` resolved) -/

/-- an equality read as a congruence -/
theorem modEq_of_eq' {n a b : ℤ} (h : a = b) : a ≡ b [ZMOD n] := h ▸ Int.ModEq.refl a

/-- `ν = 0` -/
theorem cA3_zero (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff 0
      ≡ 1 + 3 * p * (h + p * T 0) + 3 * (p : ℤ) ^ 2 * h ^ 2 [ZMOD (p : ℤ) ^ 3] := by
  have H := coeff_A3 p s hs h z D T 0
  simp only [coeff_polyOf, coeff_H2 s hs, Hc] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- `0 < ν < s` -/
theorem cA3_low (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) {ν : ℕ} (h0 : 0 < ν) (h1 : ν < s) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff ν
      ≡ 3 * p * (D + p * T ν) + 3 * (p : ℤ) ^ 2 * (2 * h * D + ((ν : ℤ) - 1) * D ^ 2)
      [ZMOD (p : ℤ) ^ 3] := by
  have H := coeff_A3 p s hs h z D T ν
  simp only [coeff_polyOf, coeff_H2 s hs, Hc] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- `ν = s` -/
theorem cA3_s (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff s
      ≡ -3 + 3 * p * ((z + p * T s) - 2 * (h + p * T 0))
        + 3 * (p : ℤ) ^ 2 * ((2 * h * z + ((s : ℤ) - 1) * D ^ 2) - h ^ 2) [ZMOD (p : ℤ) ^ 3] := by
  have H := coeff_A3 p s hs h z D T s
  simp only [coeff_polyOf, coeff_H2 s hs, Hc, Nat.sub_self] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- `ν = s + ι`, `0 < ι < s` -/
theorem cA3_mid (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) {ν ι : ℕ} (hν : ν = s + ι)
    (h0 : 0 < ι) (h1 : ι < s) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff ν
      ≡ 3 * p * (-2 * (D + p * T ι))
        + 3 * (p : ℤ) ^ 2 * ((2 * z * D + ((s : ℤ) - 1 - ι) * D ^ 2) - (2 * h * D + ((ι : ℤ) - 1) * D ^ 2))
      [ZMOD (p : ℤ) ^ 3] := by
  subst hν
  have H := coeff_A3 p s hs h z D T (s + ι)
  simp only [coeff_polyOf, coeff_H2 s hs, Hc, Nat.add_sub_cancel_left] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- `ν = 2s` -/
theorem cA3_2s (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff (2 * s)
      ≡ 3 + 3 * p * (-2 * (z + p * T s) + (h + p * T 0))
        + 3 * (p : ℤ) ^ 2 * (z ^ 2 - (2 * h * z + ((s : ℤ) - 1) * D ^ 2)) [ZMOD (p : ℤ) ^ 3] := by
  have H := coeff_A3 p s hs h z D T (2 * s)
  rw [show 2 * s - s = s by omega, Nat.sub_self] at H
  simp only [coeff_polyOf, coeff_H2 s hs, Hc] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- `ν = 2s + ι`, `0 < ι < s` -/
theorem cA3_high (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) {ν ι : ℕ} (hν : ν = 2 * s + ι)
    (h0 : 0 < ι) (h1 : ι < s) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff ν
      ≡ 3 * p * (D + p * T ι) + 3 * (p : ℤ) ^ 2 * (-(2 * z * D + ((s : ℤ) - 1 - ι) * D ^ 2))
      [ZMOD (p : ℤ) ^ 3] := by
  subst hν
  have H := coeff_A3 p s hs h z D T (2 * s + ι)
  rw [show 2 * s + ι - s = s + ι by omega, Nat.add_sub_cancel_left] at H
  simp only [coeff_polyOf, coeff_H2 s hs, Hc] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- squares, `ν = 0` -/
theorem cA2_zero (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff 0 ≡ 1 + p * (2 * h) [ZMOD (p : ℤ) ^ 2] := by
  have H := coeff_A2 p s hs h z D T 0
  simp only [coeff_polyOf, Hc] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- squares, `0 < ν < s` -/
theorem cA2_low (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) {ν : ℕ} (h0 : 0 < ν) (h1 : ν < s) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff ν ≡ p * (2 * D) [ZMOD (p : ℤ) ^ 2] := by
  have H := coeff_A2 p s hs h z D T ν
  simp only [coeff_polyOf, Hc] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- squares, `ν = s` -/
theorem cA2_s (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff s ≡ -2 + p * (2 * (z - h)) [ZMOD (p : ℤ) ^ 2] := by
  have H := coeff_A2 p s hs h z D T s
  simp only [coeff_polyOf, Hc, Nat.sub_self] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- squares, `ν = s + ι`, `0 < ι < s` -/
theorem cA2_mid (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) {ν ι : ℕ} (hν : ν = s + ι)
    (h0 : 0 < ι) (h1 : ι < s) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff ν ≡ p * (-2 * D) [ZMOD (p : ℤ) ^ 2] := by
  subst hν
  have H := coeff_A2 p s hs h z D T (s + ι)
  simp only [coeff_polyOf, Hc, Nat.add_sub_cancel_left] at H
  simp (disch := omega) only [ite_eq_left, ite_eq_right] at H
  exact H.trans (modEq_of_eq' (by push_cast; ring))

/-- `X - Y = p² e + p³ q` with `p ∣ e` gives `X ≡ Y (mod p³)` -/
theorem mod3_of {P X Y e q : ℤ} (he : P ∣ e) (h : X - Y = P ^ 2 * e + P ^ 3 * q) :
    X ≡ Y [ZMOD P ^ 3] := by
  obtain ⟨t, ht⟩ := he
  rw [Int.modEq_iff_dvd]
  exact ⟨-(t + q), by linear_combination (-1 : ℤ) * h + (-P ^ 2) * ht⟩

/-- `X - Y = p² q` gives `X ≡ Y (mod p²)` -/
theorem mod2_of {P X Y q : ℤ} (h : X - Y = P ^ 2 * q) : X ≡ Y [ZMOD P ^ 2] := by
  rw [Int.modEq_iff_dvd]
  exact ⟨-q, by linear_combination (-1 : ℤ) * h⟩

/-- the recurrence, one step back -/
theorem pre_succ' (f : ℤ[X]) (B : ℤ) {t : ℕ} (ht : 0 < t) :
    pre f B t = B * pre f B (t - 1) + f.coeff t := by
  obtain ⟨u, rfl⟩ : ∃ u, t = u + 1 := ⟨t - 1, by omega⟩
  rw [pre_succ, Nat.add_sub_cancel]

/-- **PROOF Lemma 2.2 (cube prefixes), third 0.** -/
theorem cube_prefix0 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B i ≡ 1 + p * v0 + (p : ℤ) ^ 2 * (a - 2 * i)
      [ZMOD (p : ℤ) ^ 3] := by
  have hB : B ≡ 1 + m * p + β * (p : ℤ) ^ 2 [ZMOD (p : ℤ) ^ 3] := (Int.modEq_iff_dvd.2 R.Bm).symm
  induction i with
  | zero =>
    rw [pre_zero]
    refine (cA3_zero p s hs h z D T).trans (mod3_of R.T0 (q := 0) ?_)
    push_cast
    linear_combination (p : ℤ) * R.h3
  | succ i ih =>
    rw [pre_succ]
    refine ((hB.mul (ih (by omega))).add (cA3_low p s hs h z D T (ν := i + 1) (by omega) hi)).trans
      (mod3_of (R.Ti (i + 1) (by omega) hi)
        (q := m * (a - 2 * i) + β * v0 + p * β * (a - 2 * i)) ?_)
    push_cast
    linear_combination (p : ℤ) * R.D3

/-- **PROOF Lemma 2.2, third 1** (signed form: `U₁ + p²(d + i) = -2 - p (v₀ + v₂) + p² (d + 1 + i)`). -/
theorem cube_prefix1 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B (s + i)
      ≡ -2 - p * (v0 + v2) + (p : ℤ) ^ 2
          * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2) + 1 + i)
      [ZMOD (p : ℤ) ^ 3] := by
  have hB : B ≡ 1 + m * p + β * (p : ℤ) ^ 2 [ZMOD (p : ℤ) ^ 3] := (Int.modEq_iff_dvd.2 R.Bm).symm
  induction i with
  | zero =>
    rw [Nat.add_zero, pre_succ' _ _ (by omega : 0 < s)]
    have hW := cube_prefix0 R hs (i := s - 1) (by omega)
    have e1 : ((s - 1 : ℕ) : ℤ) = (s : ℤ) - 1 := by omega
    rw [e1] at hW
    refine ((hB.mul hW).add (cA3_s p s hs h z D T)).trans
      (mod3_of (R.Ts.sub (R.T0.mul_left 2))
        (q := m * (a - 2 * ((s : ℤ) - 1)) + β * v0 + p * β * (a - 2 * ((s : ℤ) - 1))) ?_)
    push_cast
    linear_combination (p : ℤ) * R.z3 - 2 * (p : ℤ) * R.h3
  | succ i ih =>
    rw [show s + (i + 1) = (s + i) + 1 by omega, pre_succ]
    refine ((hB.mul (ih (by omega))).add
      (cA3_mid p s hs h z D T (ν := s + i + 1) (ι := i + 1) (by omega) (by omega) hi)).trans
      (mod3_of (((R.Ti (i + 1) (by omega) hi).mul_left (-2)).add R.Gm)
        (q := m * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
              + 1 + i)
          - β * (v0 + v2)
          + p * β * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
              + 1 + i)
          + 2 * D * (κ0 + κ2) + ((s : ℤ) - 2) * D * J) ?_)
    push_cast
    linear_combination (-2 * (p : ℤ) + (p : ℤ) ^ 2 * ((s : ℤ) - 2) * D) * R.D3
      + 2 * (p : ℤ) ^ 2 * D * (R.h3 + R.z3)

/-- **PROOF Lemma 2.2, third 2.** -/
theorem cube_prefix2 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B (2 * s + i) ≡ 1 + p * v2 + (p : ℤ) ^ 2 * (c + i)
      [ZMOD (p : ℤ) ^ 3] := by
  have hB : B ≡ 1 + m * p + β * (p : ℤ) ^ 2 [ZMOD (p : ℤ) ^ 3] := (Int.modEq_iff_dvd.2 R.Bm).symm
  induction i with
  | zero =>
    rw [Nat.add_zero, pre_succ' _ _ (by omega : 0 < 2 * s)]
    have hW := cube_prefix1 R hs (i := s - 1) (by omega)
    have e1 : ((s - 1 : ℕ) : ℤ) = (s : ℤ) - 1 := by omega
    rw [e1, show s + (s - 1) = 2 * s - 1 by omega] at hW
    refine ((hB.mul hW).add (cA3_2s p s hs h z D T)).trans
      (mod3_of ((R.Ts.mul_left (-2)).add R.T0)
        (q := m * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
              + 1 + ((s : ℤ) - 1))
          - β * (v0 + v2)
          + p * β * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
              + 1 + ((s : ℤ) - 1))) ?_)
    push_cast
    linear_combination (-2 * (p : ℤ)) * R.z3 + (p : ℤ) * R.h3
  | succ i ih =>
    rw [show 2 * s + (i + 1) = (2 * s + i) + 1 by omega, pre_succ]
    refine ((hB.mul (ih (by omega))).add
      (cA3_high p s hs h z D T (ν := 2 * s + i + 1) (ι := i + 1) (by omega) (by omega) hi)).trans
      (mod3_of ((R.Ti (i + 1) (by omega) hi).sub R.Gm)
        (q := m * (c + i) + β * v2 + p * β * (c + i) - 2 * D * (κ0 + κ2) - ((s : ℤ) - 2) * D * J) ?_)
    push_cast
    linear_combination ((p : ℤ) - (p : ℤ) ^ 2 * ((s : ℤ) - 2) * D) * R.D3
      - 2 * (p : ℤ) ^ 2 * D * (R.h3 + R.z3)

/-- **PROOF Lemma 2.3 (square prefixes)**; no relation is needed beyond `B ≡ 1 + m p (mod p²)`. -/
theorem sq_prefix {p m s : ℕ} (h z D : ℤ) (T : ℕ → ℤ) {B : ℤ}
    (hB : (p : ℤ) ^ 2 ∣ B - (1 + m * p)) (hs : 1 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 2) B i ≡ 1 + p * (2 * h + i * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2]
    ∧ pre ((polyOf s (Ac p s h z D T)) ^ 2) B (s + i)
        ≡ -1 + p * (2 * z + ((s : ℤ) - 1) * (m + 2 * D) + m - i * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2] := by
  have hB' : B ≡ 1 + m * p [ZMOD (p : ℤ) ^ 2] := (Int.modEq_iff_dvd.2 hB).symm
  have low : ∀ j : ℕ, j < s → pre ((polyOf s (Ac p s h z D T)) ^ 2) B j
      ≡ 1 + p * (2 * h + j * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2] := by
    intro j hj
    induction j with
    | zero =>
      rw [pre_zero]
      exact (cA2_zero p s hs h z D T).trans (modEq_of_eq' (by push_cast; ring))
    | succ j ih =>
      rw [pre_succ]
      refine ((hB'.mul (ih (by omega))).add (cA2_low p s hs h z D T (ν := j + 1) (by omega) hj)).trans
        (mod2_of (q := m * (2 * h + j * (m + 2 * D))) ?_)
      push_cast
      ring
  refine ⟨low i hi, ?_⟩
  induction i with
  | zero =>
    rw [Nat.add_zero, pre_succ' _ _ (by omega : 0 < s)]
    have hW := low (s - 1) (by omega)
    have e1 : ((s - 1 : ℕ) : ℤ) = (s : ℤ) - 1 := by omega
    rw [e1] at hW
    refine ((hB'.mul hW).add (cA2_s p s hs h z D T)).trans
      (mod2_of (q := m * (2 * h + ((s : ℤ) - 1) * (m + 2 * D))) ?_)
    push_cast
    ring
  | succ i ih =>
    rw [show s + (i + 1) = (s + i) + 1 by omega, pre_succ]
    refine ((hB'.mul (ih (by omega))).add
      (cA2_mid p s hs h z D T (ν := s + i + 1) (ι := i + 1) (by omega) (by omega) hi)).trans
      (mod2_of (q := m * (2 * z + ((s : ℤ) - 1) * (m + 2 * D) + m - i * (m + 2 * D))) ?_)
    push_cast
    ring

/-- **PROOF Lemma 2.4 (the anchor), tripled**: uniform in the parity of `k`. -/
theorem three_d {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) :
    (p : ℤ) ∣ 3 * (-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
      - (-3 * a - 3 * c + (v0 - v2) ^ 2 - 9 * s - 3) := by
  obtain ⟨g, hg⟩ := R.Gm
  refine ⟨3 * g + (2 * ((v0 - v2) - m) * (κ0 + κ2) + (κ0 + κ2) ^ 2 * p
      + ((s : ℤ) - 1) * (J ^ 2 * p - 2 * J * m) - J * (2 * (v0 - v2) - s * m)), ?_⟩
  linear_combination 3 * hg + (3 * (h + z) + ((v0 - v2) - m + (κ0 + κ2) * p)) * (R.h3 + R.z3)
    + (((s : ℤ) - 1) * (3 * D + J * p - m) + (s * m - 2 * (v0 - v2))) * R.D3

end F6A
