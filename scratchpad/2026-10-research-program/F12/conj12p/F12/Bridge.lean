import F12.Forms

/-!
# The bridge: digits of `n²`, `n³` for a two-run `n` (BLUEPRINT-F12 §2.5–2.6)

`n = [a]^u [c]^v` in base `b`, `m = b - 1`, `L = u + v`.  No primality here.
-/

namespace F12

open Finset

/-! ## Auxiliary lemmas (leg BRIDGE) -/

/-- (4.1) with its bounds, in `ℤ`, for `b = m + 1`: `m n = a b^L - D`, `|D| ≤ m b^v`, `n < b^L`. -/
theorem tworun_D {m n u v a c : ℕ} (hm : 1 ≤ m) (ha : a ≤ m) (hc : c ≤ m) (hu : 1 ≤ u)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) :
    (m : ℤ) * n = a * ((m : ℤ) + 1) ^ (u + v) - (((a : ℤ) - c) * ((m : ℤ) + 1) ^ v + c) ∧
    |((a : ℤ) - c) * ((m : ℤ) + 1) ^ v + c| ≤ m * ((m : ℤ) + 1) ^ v ∧
    (n : ℤ) < ((m : ℤ) + 1) ^ (u + v) := by
  refine ⟨?_, ?_, ?_⟩
  · have h := tworun_val (b := m + 1) (by omega) hd
    push_cast at h
    rw [add_sub_cancel_right] at h
    linarith
  · have hV : (1 : ℤ) ≤ ((m : ℤ) + 1) ^ v := one_le_pow₀ (by linarith)
    have ha' : (a : ℤ) ≤ m := by exact_mod_cast ha
    have hc' : (c : ℤ) ≤ m := by exact_mod_cast hc
    have ha0 : (0 : ℤ) ≤ a := by positivity
    have hc0 : (0 : ℤ) ≤ c := by positivity
    rw [abs_le]
    constructor
    · nlinarith [mul_le_mul_of_nonneg_right hc' (by linarith : (0 : ℤ) ≤ ((m : ℤ) + 1) ^ v),
        mul_nonneg ha0 (by linarith : (0 : ℤ) ≤ ((m : ℤ) + 1) ^ v)]
    · nlinarith [mul_le_mul_of_nonneg_right ha' (by linarith : (0 : ℤ) ≤ ((m : ℤ) + 1) ^ v),
        mul_nonneg hc0 (by linarith : (0 : ℤ) ≤ ((m : ℤ) + 1) ^ v - 1)]
  · have := (tworun_bounds (b := m + 1) (by omega) hu hd).2
    exact_mod_cast this

/-- `|P² - M²| < G` from `M = P - D` and the bounds of (4.1). -/
theorem sq_gap {m M P D V W G : ℤ} (hM : M = P - D) (hM0 : 0 ≤ M) (hMW : M ≤ m * W)
    (hP0 : 0 ≤ P) (hPW : P ≤ m * W) (hD : |D| ≤ m * V) (hG : 2 * m ^ 2 * (W * V) < G) :
    |P ^ 2 - M ^ 2| < G := by
  have hS0 : 0 ≤ M + P := by positivity
  have hS : M + P ≤ 2 * (m * W) := by linarith
  have hfac : P ^ 2 - M ^ 2 = D * (M + P) := by subst hM; ring
  rw [hfac, abs_mul, abs_of_nonneg hS0]
  have hV : 0 ≤ m * V := le_trans (abs_nonneg _) hD
  calc |D| * (M + P) ≤ (m * V) * (2 * (m * W)) := mul_le_mul hD hS hS0 hV
    _ = 2 * m ^ 2 * (W * V) := by ring
    _ < G := hG

/-- `|P³ - M³| < G` from `M = P - D` and the bounds of (4.1). -/
theorem cube_gap {m M P D V W G : ℤ} (hM : M = P - D) (hM0 : 0 ≤ M) (hMW : M ≤ m * W)
    (hP0 : 0 ≤ P) (hPW : P ≤ m * W) (hD : |D| ≤ m * V) (hG : 3 * m ^ 3 * (W ^ 2 * V) < G) :
    |P ^ 3 - M ^ 3| < G := by
  have hS0 : 0 ≤ M ^ 2 + M * P + P ^ 2 := by positivity
  have hmW : 0 ≤ m * W := le_trans hM0 hMW
  have hS : M ^ 2 + M * P + P ^ 2 ≤ 3 * (m * W) ^ 2 := by
    nlinarith [mul_le_mul hMW hMW hM0 hmW, mul_le_mul hMW hPW hP0 hmW, mul_le_mul hPW hPW hP0 hmW]
  have hfac : P ^ 3 - M ^ 3 = D * (M ^ 2 + M * P + P ^ 2) := by subst hM; ring
  rw [hfac, abs_mul, abs_of_nonneg hS0]
  have hV : 0 ≤ m * V := le_trans (abs_nonneg _) hD
  calc |D| * (M ^ 2 + M * P + P ^ 2) ≤ (m * V) * (3 * (m * W) ^ 2) := mul_le_mul hD hS hS0 hV
    _ = 3 * m ^ 3 * (W ^ 2 * V) := by ring
    _ < G := hG

/-- `2 C(k, 2) = k (k - 1)` in `ℤ`. -/
theorem two_mul_choose_two (k : ℕ) : (2 : ℤ) * (k.choose 2 : ℕ) = k * ((k : ℤ) - 1) := by
  induction k with
  | zero => simp
  | succ j ih =>
    rw [Nat.choose_succ_succ', Nat.choose_one_right]
    push_cast
    linear_combination ih

/-- `C(k, 2) = k (k - 1) / 2` in `ℤ`. -/
theorem choose_two_int (k : ℕ) : ((k.choose 2 : ℕ) : ℤ) = (k : ℤ) * ((k : ℤ) - 1) / 2 := by
  have h1 := two_mul_choose_int (k : ℤ)
  have h2 := two_mul_choose_two k
  linarith

/-- `b` is a unit modulo powers of `m = b - 1`: if `m^e ∣ b^j · x^e` then `m ∣ x`. -/
theorem dvd_of_pow_dvd {m x e j : ℕ} (he : e ≠ 0) (h : m ^ e ∣ x ^ e * (m + 1) ^ j) : m ∣ x := by
  have hcop : Nat.Coprime (m ^ e) ((m + 1) ^ j) :=
    Nat.Coprime.pow _ _ (Nat.coprime_self_add_right.mpr (Nat.coprime_one_right m))
  exact (Nat.pow_dvd_pow_iff he).mp (hcop.dvd_of_dvd_mul_right h)

/-- the residue of `a³ b^k` modulo `m³` is the numerator of the cube phase -/
theorem hi_cube_res (m a k : ℕ) :
    ((a ^ 3 * (m + 1) ^ k % m ^ 3 : ℕ) : ℤ) = cubeNum m a k % (m : ℤ) ^ 3 := by
  have h := (Int.natCast_modEq_iff (a := (m + 1) ^ k) (b := 1 + k * m + k.choose 2 * m ^ 2)
    (n := m ^ 3)).mpr (pow_b_mod_cube m k)
  have h2 := h.mul_left ((a : ℤ) ^ 3)
  push_cast at h2 ⊢
  have h3 : (a : ℤ) ^ 3 * ((m : ℤ) + 1) ^ k ≡ cubeNum m a k [ZMOD (m : ℤ) ^ 3] := by
    refine h2.trans ?_
    unfold cubeNum
    rw [← choose_two_int k]
    have : (a : ℤ) ^ 3 * (1 + (k : ℤ) * m + ((k.choose 2 : ℕ) : ℤ) * (m : ℤ) ^ 2)
        = (a : ℤ) ^ 3 * ((m : ℤ) ^ 2 * ((k.choose 2 : ℕ) : ℤ) + m * k + 1) := by ring
    rw [this]
  exact h3

/-- the low run: `b^(i+1) ∣ m n + c` for `i < v` (from (4.1): `m n + c = b^v (a b^u - a + c)`). -/
theorem lo_div {m n u v a c i : ℕ} (hm : 1 ≤ m) (ha : a ≤ m) (hc : c ≤ m) (hu : 1 ≤ u)
    (hiv : i < v) (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) :
    (m + 1) ^ (i + 1) ∣ m * n + c := by
  obtain ⟨hmn, -, -⟩ := tworun_D hm ha hc hu hd
  have h : (((m + 1) ^ v : ℕ) : ℤ) ∣ ((m * n + c : ℕ) : ℤ) := by
    refine ⟨a * ((m : ℤ) + 1) ^ u - a + c, ?_⟩
    push_cast
    rw [hmn]
    ring
  have h' : (m + 1) ^ v ∣ m * n + c := Int.natCast_dvd_natCast.mp h
  exact (pow_dvd_pow _ (by omega : i + 1 ≤ v)).trans h'

/-- High square digits: position `2L - 1 - k` of `n²`, for `k + 4 ≤ u`. -/
theorem sq_hi {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : 1 ≤ a) (ha' : a + 2 ≤ b) (hc : c < b)
    (hv : 1 ≤ v) (hk : k + 4 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) (2 * (u + v) - 1 - k) = sqHi b a k := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  obtain ⟨E, hE⟩ : ∃ E, u = k + 1 + E := ⟨u - k - 1, by omega⟩
  have hE3 : 3 ≤ E := by omega
  obtain ⟨i, hi⟩ : ∃ i, 2 * (u + v) - 1 - k = i := ⟨_, rfl⟩
  rw [hi]
  have hiE : i = (u + v) + v + E := by omega
  have hexp : k + (i + 1) = 2 * (u + v) := by omega
  obtain ⟨hmn, hD, hn⟩ :=
    tworun_D (m := m) (by omega) (by omega : a ≤ m) (by omega : c ≤ m) (by omega) hd
  have hm0 : (0 : ℤ) ≤ m := by positivity
  have hm2 : (2 : ℤ) ≤ m := by exact_mod_cast (by omega : 2 ≤ m)
  have hB1 : (1 : ℤ) ≤ (m : ℤ) + 1 := by linarith
  have hW0 : (0 : ℤ) < ((m : ℤ) + 1) ^ (u + v) := by positivity
  have hV0 : (0 : ℤ) < ((m : ℤ) + 1) ^ v := by positivity
  have ha' : (a : ℤ) ≤ m := by exact_mod_cast (by omega : a ≤ m)
  have hgap : |((a : ℤ) * ((m : ℤ) + 1) ^ (u + v)) ^ 2 - ((m : ℤ) * n) ^ 2|
      < ((m : ℤ) + 1) ^ i := by
    refine sq_gap (V := ((m : ℤ) + 1) ^ v) (W := ((m : ℤ) + 1) ^ (u + v)) hmn (by positivity)
      ?_ (by positivity) ?_ hD ?_
    · exact mul_le_mul_of_nonneg_left hn.le hm0
    · exact mul_le_mul_of_nonneg_right ha' hW0.le
    · have h3 : 2 * (m : ℤ) ^ 2 < ((m : ℤ) + 1) ^ 3 := by
        have : ((m : ℤ) + 1) ^ 3 = (m : ℤ) ^ 3 + 3 * (m : ℤ) ^ 2 + 3 * m + 1 := by ring
        rw [this]
        nlinarith [pow_nonneg hm0 3, pow_nonneg hm0 2]
      have hE' : ((m : ℤ) + 1) ^ 3 ≤ ((m : ℤ) + 1) ^ E := pow_le_pow_right₀ hB1 hE3
      have hBi : ((m : ℤ) + 1) ^ i
          = ((m : ℤ) + 1) ^ E * (((m : ℤ) + 1) ^ (u + v) * ((m : ℤ) + 1) ^ v) := by
        rw [hiE]; ring
      rw [hBi]
      calc 2 * (m : ℤ) ^ 2 * (((m : ℤ) + 1) ^ (u + v) * ((m : ℤ) + 1) ^ v)
          < ((m : ℤ) + 1) ^ 3 * (((m : ℤ) + 1) ^ (u + v) * ((m : ℤ) + 1) ^ v) :=
            mul_lt_mul_of_pos_right h3 (by positivity)
        _ ≤ ((m : ℤ) + 1) ^ E * (((m : ℤ) + 1) ^ (u + v) * ((m : ℤ) + 1) ^ v) :=
            mul_le_mul_of_nonneg_right hE' (by positivity)
  have hP : (a : ℤ) ^ 2 * ((m : ℤ) + 1) ^ k * ((m : ℤ) + 1) ^ (i + 1)
      = ((a : ℤ) * ((m : ℤ) + 1) ^ (u + v)) ^ 2 := by
    rw [mul_assoc, ← pow_add, hexp]; ring
  have hM : (m : ℤ) ^ 2 * (n : ℤ) ^ 2 = ((m : ℤ) * n) ^ 2 := by ring
  have h1 : m ^ 2 * n ^ 2 < a ^ 2 * (m + 1) ^ k * (m + 1) ^ (i + 1) + (m + 1) ^ i := by
    zify
    rw [hP, hM]
    linarith [(abs_lt.mp hgap).1]
  have h2 : a ^ 2 * (m + 1) ^ k * (m + 1) ^ (i + 1) < m ^ 2 * n ^ 2 + (m + 1) ^ i := by
    zify
    rw [hP, hM]
    linarith [(abs_lt.mp hgap).2]
  have hZ : ¬ m ^ 2 ∣ (m + 1) * (a ^ 2 * (m + 1) ^ k) := by
    intro h
    have h' : m ∣ a := dvd_of_pow_dvd (e := 2) (j := k + 1) (by norm_num)
      (by rw [show a ^ 2 * (m + 1) ^ (k + 1) = (m + 1) * (a ^ 2 * (m + 1) ^ k) by ring]; exact h)
    have := Nat.le_of_dvd (by omega) h'
    omega
  rw [dig_of_approx (Q := m ^ 2) (Z := a ^ 2 * (m + 1) ^ k) (by omega) (pow_pos (by omega) 2) hZ h1 h2]
  have hres : a ^ 2 * (m + 1) ^ k % m ^ 2 = a ^ 2 * (1 + k * m) % m ^ 2 :=
    (pow_b_mod_sq m k).mul_left (a ^ 2)
  unfold sqHi
  simp only [hm1]
  rw [hres]

/-- High cube digits: position `3L - 1 - k` of `n³`, for `k + 5 ≤ u`. -/
theorem cu_hi {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : 1 ≤ a) (ha' : a + 2 ≤ b) (hc : c < b)
    (hv : 1 ≤ v) (hk : k + 5 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) (3 * (u + v) - 1 - k) = cubeDig b a k := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  obtain ⟨E, hE⟩ : ∃ E, u = k + 1 + E := ⟨u - k - 1, by omega⟩
  have hE4 : 4 ≤ E := by omega
  obtain ⟨i, hi⟩ : ∃ i, 3 * (u + v) - 1 - k = i := ⟨_, rfl⟩
  rw [hi]
  have hiE : i = 2 * (u + v) + v + E := by omega
  have hexp : k + (i + 1) = 3 * (u + v) := by omega
  obtain ⟨hmn, hD, hn⟩ :=
    tworun_D (m := m) (by omega) (by omega : a ≤ m) (by omega : c ≤ m) (by omega) hd
  have hm0 : (0 : ℤ) ≤ m := by positivity
  have hB1 : (1 : ℤ) ≤ (m : ℤ) + 1 := by linarith
  have hW0 : (0 : ℤ) < ((m : ℤ) + 1) ^ (u + v) := by positivity
  have hV0 : (0 : ℤ) < ((m : ℤ) + 1) ^ v := by positivity
  have ha' : (a : ℤ) ≤ m := by exact_mod_cast (by omega : a ≤ m)
  have hgap : |((a : ℤ) * ((m : ℤ) + 1) ^ (u + v)) ^ 3 - ((m : ℤ) * n) ^ 3|
      < ((m : ℤ) + 1) ^ i := by
    refine cube_gap (V := ((m : ℤ) + 1) ^ v) (W := ((m : ℤ) + 1) ^ (u + v)) hmn
      (by positivity) ?_ (by positivity) ?_ hD ?_
    · exact mul_le_mul_of_nonneg_left hn.le hm0
    · exact mul_le_mul_of_nonneg_right ha' hW0.le
    · have h4 : 3 * (m : ℤ) ^ 3 < ((m : ℤ) + 1) ^ 4 := by
        have : ((m : ℤ) + 1) ^ 4
            = (m : ℤ) ^ 4 + 4 * (m : ℤ) ^ 3 + 6 * (m : ℤ) ^ 2 + 4 * m + 1 := by ring
        rw [this]
        nlinarith [pow_nonneg hm0 4, pow_nonneg hm0 3, pow_nonneg hm0 2]
      have hE' : ((m : ℤ) + 1) ^ 4 ≤ ((m : ℤ) + 1) ^ E := pow_le_pow_right₀ hB1 hE4
      have hBi : ((m : ℤ) + 1) ^ i
          = ((m : ℤ) + 1) ^ E * ((((m : ℤ) + 1) ^ (u + v)) ^ 2 * ((m : ℤ) + 1) ^ v) := by
        rw [hiE]; ring
      rw [hBi]
      calc 3 * (m : ℤ) ^ 3 * ((((m : ℤ) + 1) ^ (u + v)) ^ 2 * ((m : ℤ) + 1) ^ v)
          < ((m : ℤ) + 1) ^ 4 * ((((m : ℤ) + 1) ^ (u + v)) ^ 2 * ((m : ℤ) + 1) ^ v) :=
            mul_lt_mul_of_pos_right h4 (by positivity)
        _ ≤ ((m : ℤ) + 1) ^ E * ((((m : ℤ) + 1) ^ (u + v)) ^ 2 * ((m : ℤ) + 1) ^ v) :=
            mul_le_mul_of_nonneg_right hE' (by positivity)
  have hP : (a : ℤ) ^ 3 * ((m : ℤ) + 1) ^ k * ((m : ℤ) + 1) ^ (i + 1)
      = ((a : ℤ) * ((m : ℤ) + 1) ^ (u + v)) ^ 3 := by
    rw [mul_assoc, ← pow_add, hexp]; ring
  have hM : (m : ℤ) ^ 3 * (n : ℤ) ^ 3 = ((m : ℤ) * n) ^ 3 := by ring
  have h1 : m ^ 3 * n ^ 3 < a ^ 3 * (m + 1) ^ k * (m + 1) ^ (i + 1) + (m + 1) ^ i := by
    zify
    rw [hP, hM]
    linarith [(abs_lt.mp hgap).1]
  have h2 : a ^ 3 * (m + 1) ^ k * (m + 1) ^ (i + 1) < m ^ 3 * n ^ 3 + (m + 1) ^ i := by
    zify
    rw [hP, hM]
    linarith [(abs_lt.mp hgap).2]
  have hZ : ¬ m ^ 3 ∣ (m + 1) * (a ^ 3 * (m + 1) ^ k) := by
    intro h
    have h' : m ∣ a := dvd_of_pow_dvd (e := 3) (j := k + 1) (by norm_num)
      (by rw [show a ^ 3 * (m + 1) ^ (k + 1) = (m + 1) * (a ^ 3 * (m + 1) ^ k) by ring]; exact h)
    have := Nat.le_of_dvd (by omega) h'
    omega
  rw [dig_of_approx (Q := m ^ 3) (Z := a ^ 3 * (m + 1) ^ k) (by omega) (pow_pos (by omega) 3) hZ h1 h2]
  unfold cubeDig
  simp only [hm1]
  rw [← hi_cube_res, Int.toNat_natCast]

/-- Low square digits: position `i` of `n²`, for `2 ≤ i < v`. -/
theorem sq_lo {b n u v a c i : ℕ} (hb : 3 ≤ b) (hc : 1 ≤ c) (hc' : c + 2 ≤ b) (ha : a < b)
    (hu : 1 ≤ u) (hi : 2 ≤ i) (hiv : i < v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) i = sqLo b c i := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  have hm2 : m + 1 - 2 = m - 1 := by omega
  have hdiv0 := lo_div (m := m) (i := i) (by omega) (by omega : a ≤ m) (by omega : c ≤ m) hu hiv hd
  have hcn : c ≤ m * n := by
    have h1 := tworun_mod (b := m + 1) (by omega) (by omega) (by omega) hd
    have h2 : n % (m + 1) ≤ n := Nat.mod_le _ _
    have h3 : n ≤ m * n := Nat.le_mul_of_pos_left n (by omega)
    omega
  have hc2le : c ^ 2 ≤ m ^ 2 * n ^ 2 := by
    rw [← mul_pow]; exact Nat.pow_le_pow_left hcn 2
  have hprod : (m * n + c) * (m * n - c) = m ^ 2 * n ^ 2 - c ^ 2 := by
    zify [hcn, hc2le]; ring
  have hdiv : (m + 1) ^ (i + 1) ∣ m ^ 2 * n ^ 2 - c ^ 2 :=
    hdiv0.trans (Dvd.intro (m * n - c) hprod)
  obtain ⟨R, hR⟩ : ∃ R, R = m ^ 2 * n ^ 2 - c ^ 2 := ⟨_, rfl⟩
  have hR' : R + c ^ 2 = m ^ 2 * n ^ 2 := by omega
  rw [← hR] at hdiv
  obtain ⟨Z, hZb⟩ : ∃ Z, Z * (m + 1) ^ (i + 1) = R :=
    ⟨R / (m + 1) ^ (i + 1), Nat.div_mul_cancel hdiv⟩
  have hc2 : c ^ 2 < (m + 1) ^ i :=
    lt_of_lt_of_le (Nat.pow_lt_pow_left (by omega : c < m + 1) (by norm_num))
      (Nat.pow_le_pow_right (by omega) hi)
  have hbi : 0 < (m + 1) ^ i := by positivity
  have h1 : m ^ 2 * n ^ 2 < Z * (m + 1) ^ (i + 1) + (m + 1) ^ i := by rw [hZb]; omega
  have h2 : Z * (m + 1) ^ (i + 1) < m ^ 2 * n ^ 2 + (m + 1) ^ i := by rw [hZb]; omega
  have hcop : Nat.Coprime (m ^ 2) ((m + 1) ^ (i + 1)) :=
    Nat.Coprime.pow _ _ (Nat.coprime_self_add_right.mpr (Nat.coprime_one_right m))
  have hZ : ¬ m ^ 2 ∣ (m + 1) * Z := by
    intro h
    have h' : m ^ 2 ∣ Z * (m + 1) ^ (i + 1) :=
      h.trans ⟨(m + 1) ^ i, by rw [pow_succ]; ring⟩
    rw [hZb] at h'
    have h'' : m ^ 2 ∣ c ^ 2 := (Nat.dvd_add_right h').mp (by rw [hR']; exact dvd_mul_right _ _)
    have := Nat.le_of_dvd (by omega) ((Nat.pow_dvd_pow_iff (by norm_num)).mp h'')
    omega
  rw [dig_of_approx (Q := m ^ 2) (Z := Z) (by omega) (pow_pos (by omega) 2) hZ h1 h2]
  -- the residue
  have hinv := (inv_pow_sq m i (by omega)).mul_left (c ^ 2)
  have e1 : c ^ 2 * ((i * m + (m - 1)) * (m + 1) ^ (i + 1) + 1)
      = c ^ 2 * (i * m + (m - 1)) * (m + 1) ^ (i + 1) + c ^ 2 := by ring
  rw [e1, mul_zero] at hinv
  have hZ0 : Z * (m + 1) ^ (i + 1) + c ^ 2 ≡ 0 [MOD m ^ 2] := by
    rw [hZb, hR']; exact Nat.modEq_zero_iff_dvd.mpr (dvd_mul_right _ _)
  have hmod : Z ≡ c ^ 2 * (i * m + (m - 1)) [MOD m ^ 2] :=
    Nat.ModEq.cancel_right_of_coprime hcop (Nat.ModEq.add_right_cancel' _ (hZ0.trans hinv.symm))
  unfold sqLo
  simp only [hm1, hm2]
  rw [hmod]

/-- Low cube digits: position `i` of `n³`, for `3 ≤ i < v`. -/
theorem cu_lo {b n u v a c i : ℕ} (hb : 3 ≤ b) (hc : 1 ≤ c) (hc' : c + 2 ≤ b) (ha : a < b)
    (hu : 1 ≤ u) (hi : 3 ≤ i) (hiv : i < v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) i = cubeDig b c (-(i : ℤ) - 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  have hdiv0 := lo_div (m := m) (i := i) (by omega) (by omega : a ≤ m) (by omega : c ≤ m) hu hiv hd
  have hdiv : (m + 1) ^ (i + 1) ∣ m ^ 3 * n ^ 3 + c ^ 3 := by
    refine hdiv0.trans ?_
    rw [← mul_pow]
    exact Odd.nat_add_dvd_pow_add_pow _ _ (by decide)
  obtain ⟨R, hR⟩ : ∃ R, R = m ^ 3 * n ^ 3 + c ^ 3 := ⟨_, rfl⟩
  rw [← hR] at hdiv
  obtain ⟨Z, hZb⟩ : ∃ Z, Z * (m + 1) ^ (i + 1) = R :=
    ⟨R / (m + 1) ^ (i + 1), Nat.div_mul_cancel hdiv⟩
  have hc3 : c ^ 3 < (m + 1) ^ i :=
    lt_of_lt_of_le (Nat.pow_lt_pow_left (by omega : c < m + 1) (by norm_num))
      (Nat.pow_le_pow_right (by omega) hi)
  have hbi : 0 < (m + 1) ^ i := by positivity
  have h1 : m ^ 3 * n ^ 3 < Z * (m + 1) ^ (i + 1) + (m + 1) ^ i := by rw [hZb]; omega
  have h2 : Z * (m + 1) ^ (i + 1) < m ^ 3 * n ^ 3 + (m + 1) ^ i := by rw [hZb]; omega
  have hcop : Nat.Coprime (m ^ 3) ((m + 1) ^ (i + 1)) :=
    Nat.Coprime.pow _ _ (Nat.coprime_self_add_right.mpr (Nat.coprime_one_right m))
  have hZ : ¬ m ^ 3 ∣ (m + 1) * Z := by
    intro h
    have h' : m ^ 3 ∣ Z * (m + 1) ^ (i + 1) :=
      h.trans ⟨(m + 1) ^ i, by rw [pow_succ]; ring⟩
    rw [hZb, hR] at h'
    have h'' : m ^ 3 ∣ c ^ 3 := (Nat.dvd_add_right (dvd_mul_right _ _)).mp h'
    have := Nat.le_of_dvd (by omega) ((Nat.pow_dvd_pow_iff (by norm_num)).mp h'')
    omega
  rw [dig_of_approx (Q := m ^ 3) (Z := Z) (by omega) (pow_pos (by omega) 3) hZ h1 h2]
  -- the residue, in `ℤ`
  have hinv := (inv_pow_cube m i).mul_left ((c : ℤ) ^ 3)
  rw [mul_one] at hinv
  have hZc : (Z : ℤ) * ((m : ℤ) + 1) ^ (i + 1) ≡ (c : ℤ) ^ 3 [ZMOD (m : ℤ) ^ 3] := by
    have : (Z : ℤ) * ((m : ℤ) + 1) ^ (i + 1) = (m : ℤ) ^ 3 * (n : ℤ) ^ 3 + (c : ℤ) ^ 3 := by
      exact_mod_cast hZb.trans hR
    rw [this]
    exact (Int.modEq_iff_dvd.mpr (by simp)).symm
  have hdvd := Int.modEq_iff_dvd.mp ((hZc.trans hinv.symm))
  have hcop' : IsCoprime ((m : ℤ) ^ 3) (((m : ℤ) + 1) ^ (i + 1)) := by
    have := Nat.isCoprime_iff_coprime.mpr hcop
    push_cast at this
    exact this
  have hmod : (Z : ℤ) ≡ cubeNum m c (-(i : ℤ) - 1) [ZMOD (m : ℤ) ^ 3] := by
    apply Int.modEq_iff_dvd.mpr
    apply hcop'.dvd_of_dvd_mul_right
    have e : (cubeNum m c (-(i : ℤ) - 1) - Z) * ((m : ℤ) + 1) ^ (i + 1)
        = (c : ℤ) ^ 3 * (((m : ℤ) ^ 2 * ((-(i : ℤ) - 1) * (-(i : ℤ) - 1 - 1) / 2)
            + m * (-(i : ℤ) - 1) + 1) * ((m : ℤ) + 1) ^ (i + 1))
          - Z * ((m : ℤ) + 1) ^ (i + 1) := by
      unfold cubeNum; ring
    rw [e]
    exact hdvd
  have hcast : ((Z % m ^ 3 : ℕ) : ℤ) = cubeNum m c (-(i : ℤ) - 1) % (m : ℤ) ^ 3 := by
    push_cast
    exact hmod
  unfold cubeDig
  simp only [hm1]
  rw [← hcast, Int.toNat_natCast]

/-! ## The special digits -/

/-- `c ∈ {0, 1}`: the unit digits of `n²` and `n³` are equal. -/
theorem lo_unit {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c ≤ 1) (hv : 1 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) 0 = Niceness.dig b (n ^ 3) 0 := by
  have h := tworun_mod hb (by omega) hv hd
  unfold Niceness.dig
  simp only [pow_zero, Nat.div_one]
  rw [Nat.pow_mod, h, Nat.pow_mod n 3, h]
  interval_cases c <;> simp

/-- `c = m`, `v ≥ 2`: the two lowest digits of `n³` are both `m`. -/
theorem lo_top {b n u v a : ℕ} (hb : 3 ≤ b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v (b - 1) ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) 0 = b - 1 ∧ Niceness.dig b (n ^ 3) 1 = b - 1 := by
  obtain ⟨r, rfl⟩ : ∃ r, b = r + 3 := ⟨b - 3, by omega⟩
  have h := tworun_mod_sq (b := r + 3) (by omega) (by omega) hv hd
  have e1 : r + 3 - 1 = r + 2 := by omega
  rw [e1] at h ⊢
  -- `n ≡ -1 (mod b²)`, so `n³ ≡ -1 (mod b²)`
  have h3 : n ^ 3 % (r + 3) ^ 2 = (r + 2) * (r + 3 + 1) := by
    rw [Nat.pow_mod, h]
    have e : ((r + 2) * (r + 3 + 1)) ^ 3
        = (r + 2) * (r + 3 + 1) + (r + 3) ^ 2 * ((r + 2) * (r + 3 + 1) * (r ^ 2 + 6 * r + 7)) := by
      ring
    rw [e, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by nlinarith)]
  have e2 : (r + 2) * (r + 3 + 1) = (r + 2) + (r + 3) * (r + 2) := by ring
  unfold Niceness.dig
  constructor
  · simp only [pow_zero, Nat.div_one]
    rw [← Nat.mod_mod_of_dvd (n ^ 3) (dvd_pow_self (r + 3) (by norm_num : 2 ≠ 0)), h3, e2,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  · rw [pow_one, ← Nat.mod_mul_right_div_self, ← pow_two, h3, e2,
      Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega)]
    omega

/-- `c = m - 1`, `v ≥ 2`: the two lowest digits of `n²` are both `4`. -/
theorem lo_top1 {b n u v a : ℕ} (hb : 6 ≤ b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v (b - 2) ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) 0 = 4 ∧ Niceness.dig b (n ^ 2) 1 = 4 := by
  obtain ⟨s, rfl⟩ : ∃ s, b = s + 6 := ⟨b - 6, by omega⟩
  have h := tworun_mod_sq (b := s + 6) (by omega) (by omega) hv hd
  have e1 : s + 6 - 2 = s + 4 := by omega
  rw [e1] at h
  -- `n ≡ -(b + 2) (mod b²)`, so `n² ≡ 4 b + 4 (mod b²)`
  have h2 : n ^ 2 % (s + 6) ^ 2 = 4 * (s + 6) + 4 := by
    rw [Nat.pow_mod, h]
    have e : ((s + 4) * (s + 6 + 1)) ^ 2
        = (4 * (s + 6) + 4) + (s + 6) ^ 2 * (s ^ 2 + 10 * s + 21) := by ring
    rw [e, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by nlinarith)]
  have e2 : 4 * (s + 6) + 4 = 4 + (s + 6) * 4 := by ring
  unfold Niceness.dig
  constructor
  · simp only [pow_zero, Nat.div_one]
    rw [← Nat.mod_mod_of_dvd (n ^ 2) (dvd_pow_self (s + 6) (by norm_num : 2 ≠ 0)), h2, e2,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]
  · rw [pow_one, ← Nat.mod_mul_right_div_self, ← pow_two, h2, e2,
      Nat.add_mul_div_left _ _ (by omega), Nat.div_eq_of_lt (by omega)]

/-- `a = m`, `u ≥ 2`: the leading digits of `n²` and of `n³` are both `m`. -/
theorem hi_top {b n u v c : ℕ} (hb : 3 ≤ b) (hu : 2 ≤ u) (hc : c < b)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u (b - 1)) :
    Niceness.dig b (n ^ 2) (2 * (u + v) - 1) = b - 1 ∧
      Niceness.dig b (n ^ 3) (3 * (u + v) - 1) = b - 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  rw [hm1] at hd ⊢
  obtain ⟨j, rfl⟩ : ∃ j, u = j + 2 := ⟨u - 2, by omega⟩
  obtain ⟨hmn, hD, hn⟩ := tworun_D (m := m) (by omega) le_rfl (by omega : c ≤ m) (by omega) hd
  have hm0 : (0 : ℤ) < m := by exact_mod_cast (by omega : 0 < m)
  have hm2 : (2 : ℤ) ≤ m := by exact_mod_cast (by omega : 2 ≤ m)
  set P : ℤ := ((m : ℤ) + 1) ^ (j + v) with hP
  have hP0 : 0 < P := by positivity
  have hL : ((m : ℤ) + 1) ^ (j + 2 + v) = ((m : ℤ) + 1) ^ 2 * P := by rw [hP]; ring
  have hVP : ((m : ℤ) + 1) ^ v ≤ P :=
    pow_le_pow_right₀ (by linarith) (by omega)
  -- `n ≥ b^L - b^v ≥ (b² - 1) P`
  have hnlo : ((m : ℤ) ^ 2 + 2 * m) * P ≤ n := by
    have h1 := (le_abs_self _).trans hD
    have h2 : (m : ℤ) * (((m : ℤ) ^ 2 + 2 * m) * P) ≤ m * n := by
      rw [hmn, hL]; nlinarith [mul_le_mul_of_nonneg_left hVP hm0.le]
    exact le_of_mul_le_mul_left h2 hm0
  have hK : (0 : ℤ) ≤ ((m : ℤ) ^ 2 + 2 * m) * P := by positivity
  rw [hL] at hn
  unfold Niceness.dig
  constructor
  · have e : 2 * (j + 2 + v) - 1 = 2 * (j + v) + 3 := by omega
    rw [e]
    have hd2 : ((m : ℤ) + 1) ^ (2 * (j + v) + 3) = ((m : ℤ) + 1) ^ 3 * P ^ 2 := by
      rw [hP]; ring
    rw [Nat.div_eq_of_lt_le (k := m), Nat.mod_eq_of_lt (by omega)]
    · zify; rw [hd2]
      have hpoly : (m : ℤ) * ((m : ℤ) + 1) ^ 3 ≤ ((m : ℤ) ^ 2 + 2 * m) ^ 2 := by nlinarith
      calc (m : ℤ) * (((m : ℤ) + 1) ^ 3 * P ^ 2) = (m * ((m : ℤ) + 1) ^ 3) * P ^ 2 := by ring
        _ ≤ ((m : ℤ) ^ 2 + 2 * m) ^ 2 * P ^ 2 :=
            mul_le_mul_of_nonneg_right hpoly (by positivity)
        _ = (((m : ℤ) ^ 2 + 2 * m) * P) ^ 2 := by ring
        _ ≤ (n : ℤ) ^ 2 := pow_le_pow_left₀ hK hnlo 2
    · zify; rw [hd2]
      calc (n : ℤ) ^ 2 < (((m : ℤ) + 1) ^ 2 * P) ^ 2 :=
            pow_lt_pow_left₀ hn (by positivity) (by norm_num)
        _ = ((m : ℤ) + 1) * (((m : ℤ) + 1) ^ 3 * P ^ 2) := by ring
  · have e : 3 * (j + 2 + v) - 1 = 3 * (j + v) + 5 := by omega
    rw [e]
    have hd3 : ((m : ℤ) + 1) ^ (3 * (j + v) + 5) = ((m : ℤ) + 1) ^ 5 * P ^ 3 := by
      rw [hP]; ring
    rw [Nat.div_eq_of_lt_le (k := m), Nat.mod_eq_of_lt (by omega)]
    · zify; rw [hd3]
      have hpoly : (m : ℤ) * ((m : ℤ) + 1) ^ 5 ≤ ((m : ℤ) ^ 2 + 2 * m) ^ 3 := by
        have : ((m : ℤ) ^ 2 + 2 * m) ^ 3 - (m : ℤ) * ((m : ℤ) + 1) ^ 5
            = (m : ℤ) * ((m : ℤ) ^ 4 + 2 * (m : ℤ) ^ 3 - 2 * (m : ℤ) ^ 2 - 5 * m - 1) := by ring
        have h4 : (0 : ℤ) ≤ (m : ℤ) ^ 4 + 2 * (m : ℤ) ^ 3 - 2 * (m : ℤ) ^ 2 - 5 * m - 1 := by
          nlinarith [mul_le_mul hm2 hm2 (by norm_num) (by linarith)]
        nlinarith [mul_nonneg hm0.le h4]
      calc (m : ℤ) * (((m : ℤ) + 1) ^ 5 * P ^ 3) = (m * ((m : ℤ) + 1) ^ 5) * P ^ 3 := by ring
        _ ≤ ((m : ℤ) ^ 2 + 2 * m) ^ 3 * P ^ 3 :=
            mul_le_mul_of_nonneg_right hpoly (by positivity)
        _ = (((m : ℤ) ^ 2 + 2 * m) * P) ^ 3 := by ring
        _ ≤ (n : ℤ) ^ 3 := pow_le_pow_left₀ hK hnlo 3
    · zify; rw [hd3]
      calc (n : ℤ) ^ 3 < (((m : ℤ) + 1) ^ 2 * P) ^ 3 :=
            pow_lt_pow_left₀ hn (by positivity) (by norm_num)
        _ = ((m : ℤ) + 1) * (((m : ℤ) + 1) ^ 5 * P ^ 3) := by ring

theorem sqHi_one {b : ℕ} (hb : 6 ≤ b) : sqHi b 1 1 = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  unfold sqHi
  simp only [hm1, one_pow, one_mul]
  rw [show 1 + m = m + 1 by ring, Nat.mod_eq_of_lt (by nlinarith)]
  exact Nat.div_eq_of_lt_le (by nlinarith) (by nlinarith)

theorem cubeDig_one {b : ℕ} (hb : 6 ≤ b) : cubeDig b 1 ((2 : ℕ) : ℤ) = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  have hm1 : m + 1 - 1 = m := by omega
  unfold cubeDig
  simp only [hm1]
  have hlt : (m + 1) ^ 2 < m ^ 3 := by nlinarith
  have e : cubeNum m 1 ((2 : ℕ) : ℤ) % ((m : ℕ) : ℤ) ^ 3 = (((m + 1) ^ 2 % m ^ 3 : ℕ) : ℤ) := by
    have : cubeNum m 1 ((2 : ℕ) : ℤ) = (((m + 1) ^ 2 : ℕ) : ℤ) := by
      unfold cubeNum; push_cast; norm_num; ring
    rw [this]; push_cast; rfl
  rw [e, Int.toNat_natCast, Nat.mod_eq_of_lt hlt]
  exact Nat.div_eq_of_lt_le (by nlinarith) (by nlinarith)

theorem sqHi_top1 {b : ℕ} (hb : 6 ≤ b) : sqHi b (b - 2) 4 = 2 := by
  obtain ⟨t, rfl⟩ : ∃ t, b = t + 3 := ⟨b - 3, by omega⟩
  have e1 : t + 3 - 1 = t + 2 := by omega
  have e2 : t + 3 - 2 = t + 1 := by omega
  unfold sqHi
  simp only [e1, e2]
  have e : (t + 1) ^ 2 * (1 + 4 * (t + 2)) = (2 * t + 5) + (t + 2) ^ 2 * (4 * t + 1) := by ring
  rw [e, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by nlinarith)]
  exact Nat.div_eq_of_lt_le (by nlinarith) (by nlinarith)

theorem cubeDig_top1 {b : ℕ} (hb : 6 ≤ b) : cubeDig b (b - 2) ((2 : ℕ) : ℤ) = 2 := by
  obtain ⟨t, rfl⟩ : ∃ t, b = t + 3 := ⟨b - 3, by omega⟩
  have e1 : t + 3 - 1 = t + 2 := by omega
  have e2 : t + 3 - 2 = t + 1 := by omega
  unfold cubeDig
  simp only [e1, e2]
  have hlt : 2 * t ^ 2 + 9 * t + 9 < (t + 2) ^ 3 := by nlinarith
  have e : cubeNum (t + 2) (t + 1) ((2 : ℕ) : ℤ) % (((t + 2 : ℕ)) : ℤ) ^ 3
      = ((2 * t ^ 2 + 9 * t + 9 : ℕ) : ℤ) := by
    have : cubeNum (t + 2) (t + 1) ((2 : ℕ) : ℤ)
        = ((2 * t ^ 2 + 9 * t + 9 : ℕ) : ℤ) + (((t + 2 : ℕ)) : ℤ) ^ 3 * ((t ^ 2 + 3 * t : ℕ) : ℤ) := by
      unfold cubeNum; push_cast; norm_num; ring
    rw [this, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by positivity)]
    exact_mod_cast hlt
  rw [e, Int.toNat_natCast]
  exact Nat.div_eq_of_lt_le (by nlinarith) (by nlinarith)

end F12
