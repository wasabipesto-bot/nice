import F12S.C70.Bridge

/-!
# C70, part 2: arithmetic tools and the exhaustion of shapes (DESIGN-DISCHARGE.md §1(c))
Split from `F12S/sketch/C70.lean` (§§2–3). Proofs: role C70-B; statements as in the skeleton.
-/

namespace F12S.C70
open F12S

/-! ## 2. Arithmetic tools for §4 -/

theorem bezout2 (t H : ℤ) (h : IsCoprime (2 * t) H) : ∃ z w : ℤ, 2 * t * z = 1 + H * w := by
  obtain ⟨u, v, huv⟩ := h
  exact ⟨u, -v, by linarith⟩

theorem bezout6 (H : ℤ) (h : IsCoprime (6 : ℤ) H) : ∃ z w : ℤ, 6 * z = 1 + H * w := by
  obtain ⟨u, v, huv⟩ := h
  exact ⟨u, -v, by linarith⟩

/-- U prime to 30, composite: D = least prime factor ≥ 7, H = U / D ≥ D -/
theorem split_lpf (U : ℕ) (h30 : Nat.Coprime U 30) (hU : 2 ≤ U) (hnp : ¬ U.Prime) :
    7 ≤ U.minFac ∧ U.minFac * (U / U.minFac) = U ∧ U.minFac ≤ U / U.minFac ∧
      Nat.Coprime (U / U.minFac) 30 := by
  have hp : U.minFac.Prime := Nat.minFac_prime (by omega)
  have hdvd : U.minFac ∣ U := Nat.minFac_dvd U
  have hmul : U.minFac * (U / U.minFac) = U := Nat.mul_div_cancel' hdvd
  have hcop : Nat.Coprime U.minFac 30 := Nat.Coprime.coprime_dvd_left hdvd h30
  refine ⟨?_, hmul, ?_, Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd hdvd) h30⟩
  · generalize U.minFac = p at hp hcop
    by_contra h
    have h2 := hp.two_le
    interval_cases p
    · exact absurd hcop (by decide)
    · exact absurd hcop (by decide)
    · exact absurd hp (by norm_num)
    · exact absurd hcop (by decide)
    · exact absurd hp (by norm_num)
  · have hsq := Nat.minFac_sq_le_self (by omega) hnp
    rw [pow_two] at hsq
    exact Nat.le_of_mul_le_mul_left (by rw [hmul]; exact hsq) hp.pos

/-- the window from the two-run equation with the factors of §4 (`placed`, cases G = 3, 4, 8, 9) -/
theorem window_placed (m X q D G H B t c : ℤ) (hm : m = G * D * H) (hD : 0 < D) (hG : 0 < G)
    (hM : 0 < m) (hq : 0 < q) (hx : q * X = m * B + G * t) (hdv : G ∣ 2 * B)
    (hcop : IsCoprime (2 * t) H) (hc : 5 ≤ c) (ho : c % 2 = 1) (hb : 2 * (c + 2) ^ 2 ≤ H)
    (ht : 4 * |t| * (m + 1) ≤ c * m) (hwidth : 500 * (H + 6 * c * q * D) < 49 * m) : Window m X := by
  intro a
  obtain ⟨z, w, hz⟩ := bezout2 t H hcop
  exact Lumen.ThreeResiduals.placed m X q D G H B t z w c a hm hD hG hM hq hx hdv hz hc ho hb ht hwidth

/-- the conclusion of `translate8` / `shortTranslate8` is a window (12·(j − a) < m ⇒ 500·(j − a) < 49·m) -/
theorem window_of_translate (m X : ℤ) (hm : 0 < m)
    (h : ∀ a : ℤ, ∃ l R : ℤ, a ≤ l ∧ l < l + 2 * R ∧ 12 * (l + 2 * R - a) < m ∧
      Lumen.HeavyNine.Z m X l = Lumen.HeavyNine.Z m X (l + 2 * R)) : Window m X := by
  intro a
  obtain ⟨l, R, h1, h2, h3, h4⟩ := h a
  refine ⟨l, l + 2 * R, h1, h2, by omega, ?_⟩
  rwa [Z_eq_lab, Z_eq_lab] at h4

/-- z₃ ≤ 2 -/
theorem lead0_le_two (b p q : ℕ) : lead0 b p q ≤ 2 := by
  unfold lead0; split_ifs <;> omega

/-! ### helpers of role C70-B (small facts about numbers prime to 30) -/

theorem sh_cop30 (U : ℕ) (h2 : ¬ 2 ∣ U) (h3 : ¬ 3 ∣ U) (h5 : ¬ 5 ∣ U) : Nat.Coprime U 30 := by
  have a := (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr h2
  have b := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3
  have c := (Nat.Prime.coprime_iff_not_dvd Nat.prime_five).mpr h5
  exact (Nat.coprime_mul_iff_left.mpr ⟨Nat.coprime_mul_iff_left.mpr ⟨a, b⟩, c⟩).symm

theorem sh_odd (U : ℕ) (h : Nat.Coprime U 30) : U % 2 = 1 := by
  by_contra h'
  have h2 : 2 ∣ Nat.gcd U 30 := Nat.dvd_gcd (by omega) (by norm_num)
  rw [h.gcd_eq_one] at h2
  norm_num at h2

theorem sh_cop (H : ℕ) (h : Nat.Coprime H 30) (e : ℤ) (he : e = 1 ∨ e = -1) :
    IsCoprime (2 * (6 * e)) (H : ℤ) ∧ IsCoprime (2 * (3 * e)) (H : ℤ) ∧ IsCoprime (6 : ℤ) (H : ℤ) := by
  have c2 : Nat.Coprime 2 H := (Nat.Coprime.coprime_dvd_right (by norm_num) h).symm
  have c3 : Nat.Coprime 3 H := (Nat.Coprime.coprime_dvd_right (by norm_num) h).symm
  have i2 : IsCoprime (2 : ℤ) H := by exact_mod_cast Nat.isCoprime_iff_coprime.mpr c2
  have i3 : IsCoprime (3 : ℤ) H := by exact_mod_cast Nat.isCoprime_iff_coprime.mpr c3
  have i6 : IsCoprime (6 : ℤ) H := by
    have := i2.mul_left i3
    rwa [show (2 : ℤ) * 3 = 6 by norm_num] at this
  have i12 : IsCoprime (12 : ℤ) H := by
    have := i2.mul_left i6
    rwa [show (2 : ℤ) * 6 = 12 by norm_num] at this
  refine ⟨?_, ?_, i6⟩
  · rcases he with rfl | rfl
    · rw [show (2 : ℤ) * (6 * 1) = 12 by norm_num]; exact i12
    · rw [show (2 : ℤ) * (6 * -1) = -12 by norm_num]; exact i12.neg_left
  · rcases he with rfl | rfl
    · rw [show (2 : ℤ) * (3 * 1) = 6 by norm_num]; exact i6
    · rw [show (2 : ℤ) * (3 * -1) = -6 by norm_num]; exact i6.neg_left

/-! ## 3. §4, the exhaustion of shapes (m > 16·10⁶, Adm m, 1 ≤ x < m, g = gcd(m, x²), e = ±1) -/

/-- row (3; 1; 18): m odd, 9 ∤ m, U = m/3 prime to 30; U composite → §2 with G = 3, h = 6e, c = 25 -/
theorem row3 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 3) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = 3 * m * A + 18 * e)
    (hexc : ¬ IsGP 3 m) : Window m ((x : ℤ) ^ 3) := by
  have hgd : Nat.gcd m (x ^ 2) = 3 := hg
  have h3m : 3 ∣ m := by rw [← hgd]; exact Nat.gcd_dvd_left _ _
  have h3x : 3 ∣ x := Nat.prime_three.dvd_of_dvd_pow (by rw [← hgd]; exact Nat.gcd_dvd_right _ _)
  have h9m : ¬ 9 ∣ m := by
    intro h9
    obtain ⟨y, hy⟩ := h3x
    have h := Nat.dvd_gcd h9 (⟨y ^ 2, by rw [hy]; ring⟩ : 9 ∣ x ^ 2)
    rw [hgd] at h
    norm_num at h
  -- m is odd: m even forces x odd (as 2 ∤ g), and then x³ is odd while 3mA + 18e is even
  have hodd : m % 2 = 1 := by
    by_contra hev
    have h2m : 2 ∣ m := by omega
    by_cases hx2 : 2 ∣ x
    · have h := Nat.dvd_gcd h2m (dvd_pow hx2 two_ne_zero)
      rw [hgd] at h
      norm_num at h
    · obtain ⟨k, hk⟩ := h2m
      obtain ⟨y, hy⟩ : ∃ y, x = 2 * y + 1 := ⟨x / 2, by omega⟩
      have h : 2 * (4 * (y : ℤ) ^ 3 + 6 * y ^ 2 + 3 * y) + 1 = 2 * (3 * (k : ℤ) * A + 9 * e) := by
        have h' : (x : ℤ) ^ 3 = 2 * (4 * (y : ℤ) ^ 3 + 6 * y ^ 2 + 3 * y) + 1 := by
          rw [hy]; push_cast; ring
        rw [← h', hX, hk]; push_cast; ring
      generalize 4 * (y : ℤ) ^ 3 + 6 * y ^ 2 + 3 * y = u at h
      generalize 3 * (k : ℤ) * A + 9 * e = v at h
      omega
  obtain ⟨U, hmU⟩ := h3m
  have hU30 : Nat.Coprime U 30 := sh_cop30 U (by omega) (by omega) (by have := hadm.1; omega)
  have hU2 : 2 ≤ U := by omega
  have hnp : ¬ U.Prime := fun hp => hexc ⟨U, hp, hmU⟩
  obtain ⟨hD7, hDH, hDle, hH30⟩ := split_lpf U hU30 hU2 hnp
  generalize U / U.minFac = H at hDH hDle hH30
  generalize U.minFac = D at hD7 hDH hDle
  -- H² ≥ U ≥ 5,333,334 > 2309²
  have hH : 2310 ≤ H := by
    by_contra h
    have : D * H ≤ 2309 * 2309 := Nat.mul_le_mul (by omega) (by omega)
    omega
  have hm' : (m : ℤ) = 3 * D * H := by rw [hmU, ← hDH]; push_cast; ring
  have hD' : (7 : ℤ) ≤ D := by exact_mod_cast hD7
  have hH' : (2310 : ℤ) ≤ H := by exact_mod_cast hH
  refine window_placed (m : ℤ) ((x : ℤ) ^ 3) 1 D 3 H (3 * A) (6 * e) 25 hm' (by omega) (by norm_num)
    (by omega) (by norm_num) (by linear_combination hX) ⟨2 * A, by ring⟩ (sh_cop H hH30 e he).1
    (by norm_num) (by norm_num) (by norm_num; omega) ?_ ?_
  · rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 500(H + 150D) < 147DH, worst case D = 7, H = 2310
    rw [hm']
    nlinarith [mul_nonneg (sub_nonneg.2 hD') (sub_nonneg.2 hH')]

/-- row (9; 4; 27): m odd, 27 ∤ m (cubes mod 9), U = m/9 prime to 30; §2 with G = 9, h = 3e, c = 13 -/
theorem row9 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 9) (he : e = 1 ∨ e = -1) (hX : 4 * (x : ℤ) ^ 3 = 9 * m * A + 27 * e)
    (hexc : ¬ IsGP 9 m) : Window m ((x : ℤ) ^ 3) := by
  have hgd : Nat.gcd m (x ^ 2) = 9 := hg
  have h9m : 9 ∣ m := by rw [← hgd]; exact Nat.gcd_dvd_left _ _
  have h3x : 3 ∣ x := Nat.prime_three.dvd_of_dvd_pow
    (dvd_trans (by norm_num : 3 ∣ 9) (by rw [← hgd]; exact Nat.gcd_dvd_right _ _))
  -- m is odd: 4x³ is even, 9mA + 27e is odd for even m
  have hodd : m % 2 = 1 := by
    by_contra hev
    obtain ⟨k, hk⟩ : 2 ∣ m := by omega
    have h : 2 * (2 * (x : ℤ) ^ 3) = 2 * (9 * (k : ℤ) * A) + 27 * e := by
      rw [hk] at hX; push_cast at hX; linear_combination hX
    generalize 2 * (x : ℤ) ^ 3 = u at h
    generalize 9 * (k : ℤ) * A = v at h
    omega
  -- 27 ∤ m: with x = 3y, 4y³ ≡ e (mod 9), impossible for cubes (0, ±1 mod 9)
  have h27 : ¬ 27 ∣ m := by
    rintro ⟨k, hk⟩
    obtain ⟨y, hy⟩ := h3x
    have h : 27 * (4 * (y : ℤ) ^ 3) = 27 * (9 * ((k : ℤ) * A) + e) := by
      rw [hk, hy] at hX; push_cast at hX; linear_combination hX
    have hn := Lumen.HeavyNine.ninths (y : ℤ)
    generalize (y : ℤ) ^ 3 = u at h hn
    generalize (k : ℤ) * A = v at h
    omega
  obtain ⟨U, hmU⟩ := h9m
  have hU30 : Nat.Coprime U 30 := sh_cop30 U (by omega) (by omega) (by have := hadm.1; omega)
  have hU2 : 2 ≤ U := by omega
  have hnp : ¬ U.Prime := fun hp => hexc ⟨U, hp, hmU⟩
  obtain ⟨hD7, hDH, hDle, hH30⟩ := split_lpf U hU30 hU2 hnp
  generalize U / U.minFac = H at hDH hDle hH30
  generalize U.minFac = D at hD7 hDH hDle
  -- H² ≥ U ≥ 1,777,778 > 1333²
  have hH : 1334 ≤ H := by
    by_contra h
    have : D * H ≤ 1333 * 1333 := Nat.mul_le_mul (by omega) (by omega)
    omega
  have hm' : (m : ℤ) = 9 * D * H := by rw [hmU, ← hDH]; push_cast; ring
  have hD' : (7 : ℤ) ≤ D := by exact_mod_cast hD7
  have hH' : (1334 : ℤ) ≤ H := by exact_mod_cast hH
  refine window_placed (m : ℤ) ((x : ℤ) ^ 3) 4 D 9 H (9 * A) (3 * e) 13 hm' (by omega) (by norm_num)
    (by omega) (by norm_num) (by linear_combination hX) ⟨2 * A, by ring⟩ (sh_cop H hH30 e he).2.1
    (by norm_num) (by norm_num) (by norm_num; omega) ?_ ?_
  · rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 500(H + 312D) < 441DH, worst case D = 7, H = 1334
    rw [hm']
    nlinarith [mul_nonneg (sub_nonneg.2 hD') (sub_nonneg.2 hH')]

/-- row (4; 1; 24), the structure: 3 ∤ m, m = 4·2^j·U with U prime to 30 -/
theorem row4_shape (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 4) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = 4 * m * A + 24 * e) :
    ∃ j U : ℕ, m = 4 * 2 ^ j * U ∧ Nat.Coprime U 30 := by
  have hgd : Nat.gcd m (x ^ 2) = 4 := hg
  have h4m : 4 ∣ m := by rw [← hgd]; exact Nat.gcd_dvd_left _ _
  -- 3 ∤ m: else 3 ∣ x³, so 3 ∣ x and 3 ∣ g = 4
  have h3m : ¬ 3 ∣ m := by
    rintro ⟨k, hk⟩
    have hd : ((3 : ℕ) : ℤ) ∣ ((x ^ 3 : ℕ) : ℤ) :=
      ⟨4 * k * A + 8 * e, by push_cast; rw [hX, hk]; push_cast; ring⟩
    have h3x : 3 ∣ x := Nat.prime_three.dvd_of_dvd_pow (Int.natCast_dvd_natCast.mp hd)
    have h := Nat.dvd_gcd ⟨k, hk⟩ (dvd_pow h3x two_ne_zero)
    rw [hgd] at h
    norm_num at h
  obtain ⟨n, hn⟩ := h4m
  obtain ⟨j, U, hUo, hnU⟩ := Nat.exists_eq_two_pow_mul_odd (show n ≠ 0 by omega)
  have hU2 : U % 2 = 1 := Nat.odd_iff.mp hUo
  refine ⟨j, U, by rw [hn, hnU]; ring, sh_cop30 U (by omega) ?_ ?_⟩
  · intro h; apply h3m; rw [hn, hnU]
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right h _) _
  · intro h; apply hadm.1; rw [hn, hnU]
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right h _) _

/-- j = 0: U composite, G = 4, h = 6e, c = 25, H ≥ 2001 -/
theorem row4_j0 (m : ℕ) (X A e : ℤ) (U : ℕ) (hm : 16000000 < m) (hmU : m = 4 * U)
    (hU : Nat.Coprime U 30) (hnp : ¬ U.Prime) (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) :
    Window m X := by
  obtain ⟨hD7, hDH, hDle, hH30⟩ := split_lpf U hU (by omega) hnp
  generalize U / U.minFac = H at hDH hDle hH30
  generalize U.minFac = D at hD7 hDH hDle
  -- H² ≥ U ≥ 4,000,001 > 2000²
  have hH : 2001 ≤ H := by
    by_contra h
    have : D * H ≤ 2000 * 2000 := Nat.mul_le_mul (by omega) (by omega)
    omega
  have hm' : (m : ℤ) = 4 * D * H := by rw [hmU, ← hDH]; push_cast; ring
  have hD' : (7 : ℤ) ≤ D := by exact_mod_cast hD7
  have hH' : (2001 : ℤ) ≤ H := by exact_mod_cast hH
  refine window_placed (m : ℤ) X 1 D 4 H (4 * A) (6 * e) 25 hm' (by omega) (by norm_num)
    (by omega) (by norm_num) (by linear_combination hX) ⟨2 * A, by ring⟩ (sh_cop H hH30 e he).1
    (by norm_num) (by norm_num) (by norm_num; omega) ?_ ?_
  · rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 500(H + 150D) < 196DH, worst case D = 7, H = 2001
    rw [hm']
    nlinarith [mul_nonneg (sub_nonneg.2 hD') (sub_nonneg.2 hH')]

/-- j = 1: U composite, G = 8, h = 3e, c = 13, H ≥ 1415 -/
theorem row4_j1 (m : ℕ) (X A e : ℤ) (U : ℕ) (hm : 16000000 < m) (hmU : m = 8 * U)
    (hU : Nat.Coprime U 30) (hnp : ¬ U.Prime) (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) :
    Window m X := by
  obtain ⟨hD7, hDH, hDle, hH30⟩ := split_lpf U hU (by omega) hnp
  generalize U / U.minFac = H at hDH hDle hH30
  generalize U.minFac = D at hD7 hDH hDle
  -- H² ≥ U ≥ 2,000,001 > 1414²
  have hH : 1415 ≤ H := by
    by_contra h
    have : D * H ≤ 1414 * 1414 := Nat.mul_le_mul (by omega) (by omega)
    omega
  have hm' : (m : ℤ) = 8 * D * H := by rw [hmU, ← hDH]; push_cast; ring
  have hD' : (7 : ℤ) ≤ D := by exact_mod_cast hD7
  have hH' : (1415 : ℤ) ≤ H := by exact_mod_cast hH
  refine window_placed (m : ℤ) X 1 D 8 H (4 * A) (3 * e) 13 hm' (by omega) (by norm_num)
    (by omega) (by norm_num) (by linear_combination hX) ⟨A, by ring⟩ (sh_cop H hH30 e he).2.1
    (by norm_num) (by norm_num) (by norm_num; omega) ?_ ?_
  · rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 500(H + 78D) < 392DH, worst case D = 7, H = 1415
    rw [hm']
    nlinarith [mul_nonneg (sub_nonneg.2 hD') (sub_nonneg.2 hH')]

/-- j ≥ 2, H = U ≥ 450: G = 8, D = 2^(j−1), h = 3e, c = 13 -/
theorem row4_big (m : ℕ) (X A e : ℤ) (j U : ℕ) (hj : 2 ≤ j) (hmU : m = 4 * 2 ^ j * U)
    (hU : Nat.Coprime U 30) (hH : 450 ≤ U) (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) :
    Window m X := by
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 2 := ⟨j - 2, by omega⟩
  have hm' : (m : ℤ) = 8 * (2 * (2 : ℤ) ^ i) * U := by rw [hmU]; push_cast; ring
  have hP : (0 : ℤ) < 2 ^ i := by positivity
  generalize (2 : ℤ) ^ i = P at hm' hP
  have hP1 : (1 : ℤ) ≤ P := by omega
  have hU' : (450 : ℤ) ≤ U := by exact_mod_cast hH
  have hm12 : (12 : ℤ) ≤ m := by
    rw [hm']; nlinarith [mul_nonneg (sub_nonneg.2 hP1) (sub_nonneg.2 hU')]
  refine window_placed (m : ℤ) X 1 (2 * P) 8 U (4 * A) (3 * e) 13 hm' (by omega) (by norm_num)
    (by omega) (by norm_num) (by linear_combination hX) ⟨A, by ring⟩ (sh_cop U hU e he).2.1
    (by norm_num) (by norm_num) (by norm_num; omega) ?_ ?_
  · rcases he with rfl | rfl <;> norm_num <;> omega
  · -- 500(H + 78D) < 392DH with D = 2P: worst case P = 1, H = 450
    rw [hm']
    nlinarith [mul_nonneg (sub_nonneg.2 hP1) (sub_nonneg.2 hU')]

/-- j ≥ 2, 61 ≤ U ≤ 449: `translate8` with R = 2^(j−1) (R even, 3U odd, so R ∤ 3U) -/
theorem row4_mid (m : ℕ) (X A e : ℤ) (j U : ℕ) (hm : 16000000 < m) (hj : 2 ≤ j)
    (hmU : m = 4 * 2 ^ j * U) (hU : Nat.Coprime U 30) (hH : 61 ≤ U) (hH' : U ≤ 449)
    (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) : Window m X := by
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 2 := ⟨j - 2, by omega⟩
  have hm' : (m : ℤ) = 8 * (2 * (2 : ℤ) ^ i) * U := by rw [hmU]; push_cast; ring
  have hP : (0 : ℤ) < 2 ^ i := by positivity
  generalize (2 : ℤ) ^ i = P at hm' hP
  have hUo := sh_odd U hU
  -- R = 2P ≥ 144: else m = 8·R·U ≤ 8·143·449 < 16·10⁶
  have hR : (144 : ℤ) ≤ 2 * P := by
    by_contra h
    have h' : 2 * P ≤ 143 := by omega
    have : (m : ℤ) ≤ 8 * (143 * 449) := by
      rw [hm']
      nlinarith [mul_nonneg (sub_nonneg.2 h') (show (0 : ℤ) ≤ U by omega)]
    omega
  have hc : ¬ (2 * P) ∣ 3 * (U : ℤ) := by
    rintro ⟨k, hk⟩
    have h : 3 * (U : ℤ) = 2 * (P * k) := by rw [hk]; ring
    generalize P * k = v at h
    omega
  obtain ⟨z, w, hz⟩ := bezout6 U (sh_cop U hU e he).2.2
  refine window_of_translate (m : ℤ) X (by omega) (fun a => ?_)
  obtain ⟨l, hl⟩ :=
    Lumen.ThreeResiduals.translate8 (m : ℤ) X A e U (2 * P) z w a hX he hm' (by omega) hz hR hc
  exact ⟨l, 2 * P, hl⟩

/-- j ≥ 2, 7 ≤ U ≤ 60: `shortTranslate8` -/
theorem row4_small (m : ℕ) (X A e : ℤ) (j U : ℕ) (hm : 16000000 < m) (hj : 2 ≤ j)
    (hmU : m = 4 * 2 ^ j * U) (hU : Nat.Coprime U 30) (hH : 7 ≤ U) (hH' : U ≤ 60)
    (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) : Window m X := by
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 2 := ⟨j - 2, by omega⟩
  have hm' : (m : ℤ) = 8 * (2 * (2 : ℤ) ^ i) * U := by rw [hmU]; push_cast; ring
  have hP : (0 : ℤ) < 2 ^ i := by positivity
  generalize (2 : ℤ) ^ i = P at hm' hP
  -- R = 2P ≥ 144: else m = 8·R·U ≤ 8·143·60 < 16·10⁶
  have hR : (144 : ℤ) ≤ 2 * P := by
    by_contra h
    have h' : 2 * P ≤ 143 := by omega
    have : (m : ℤ) ≤ 8 * (143 * 60) := by
      rw [hm']
      nlinarith [mul_nonneg (sub_nonneg.2 h') (show (0 : ℤ) ≤ U by omega)]
    omega
  obtain ⟨z, w, hz⟩ := bezout6 U (sh_cop U hU e he).2.2
  refine window_of_translate (m : ℤ) X (by omega) (fun a => ?_)
  obtain ⟨l, hl⟩ := Lumen.ThreeResiduals.shortTranslate8 (m : ℤ) X A e U (2 * P) z w a hX he hm'
    (by omega) hz hR (by omega) (by omega)
  exact ⟨l, 2 * P, hl⟩

theorem row4 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 4) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = 4 * m * A + 24 * e)
    (hexc : ¬ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)) : Window m ((x : ℤ) ^ 3) := by
  obtain ⟨j, U, hmU, hU⟩ := row4_shape m x A e hm hadm h1 hx hg he hX
  rcases Nat.lt_or_ge j 2 with hj | hj
  · interval_cases j
    · have hm4 : m = 4 * U := by rw [hmU]; ring
      by_cases hp : U.Prime
      · exact absurd (Or.inl ⟨U, hp, hm4⟩) hexc
      · exact row4_j0 m _ A e U hm hm4 hU hp he hX
    · have hm8 : m = 8 * U := by rw [hmU]; ring
      by_cases hp : U.Prime
      · exact absurd (Or.inr (Or.inl ⟨U, hp, hm8⟩)) hexc
      · exact row4_j1 m _ A e U hm hm8 hU hp he hX
  · by_cases hU1 : U = 1
    · exact absurd (Or.inr (Or.inr ⟨j + 2, by rw [hmU, hU1]; ring⟩)) hexc
    · have hU0 : U ≠ 0 := by rintro rfl; rw [mul_zero] at hmU; omega
      have hU7 : 7 ≤ U := by
        by_contra h
        interval_cases U
        · exact hU0 rfl
        · exact hU1 rfl
        all_goals exact absurd hU (by decide)
      rcases le_or_gt 450 U with h450 | h450
      · exact row4_big m _ A e j U hj hmU hU h450 he hX
      · rcases le_or_gt 61 U with h61 | h61
        · exact row4_mid m _ A e j U hm hj hmU hU h61 (by omega) he hX
        · exact row4_small m _ A e j U hm hj hmU hU hU7 (by omega) he hX

/-- unpacking the field's hypotheses into the three rows -/
theorem resid_rows (m x Q : ℕ) (A τ : ℤ) (hR : Rel m x (gN m x) Q A τ)
    (hT : (gN m x, Q, τ.natAbs) ∈ ResidT) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧
      ((gN m x = 3 ∧ (x : ℤ) ^ 3 = 3 * m * A + 18 * e) ∨
       (gN m x = 4 ∧ (x : ℤ) ^ 3 = 4 * m * A + 24 * e) ∨
       (gN m x = 9 ∧ 4 * (x : ℤ) ^ 3 = 9 * m * A + 27 * e)) := by
  unfold Rel at hR
  simp only [ResidT, List.mem_cons, List.mem_nil_iff, or_false, Prod.mk.injEq] at hT
  rcases hT with ⟨hg, hQ, hτ⟩ | ⟨hg, hQ, hτ⟩ | ⟨hg, hQ, hτ⟩
  · have h' := Int.natAbs_eq_iff.mp hτ
    rw [hg, hQ] at hR
    push_cast at hR h'
    rcases h' with h | h
    · exact ⟨1, Or.inl rfl, Or.inl ⟨hg, by rw [h] at hR; linarith⟩⟩
    · exact ⟨-1, Or.inr rfl, Or.inl ⟨hg, by rw [h] at hR; linarith⟩⟩
  · have h' := Int.natAbs_eq_iff.mp hτ
    rw [hg, hQ] at hR
    push_cast at hR h'
    rcases h' with h | h
    · exact ⟨1, Or.inl rfl, Or.inr (Or.inl ⟨hg, by rw [h] at hR; linarith⟩)⟩
    · exact ⟨-1, Or.inr rfl, Or.inr (Or.inl ⟨hg, by rw [h] at hR; linarith⟩)⟩
  · have h' := Int.natAbs_eq_iff.mp hτ
    rw [hg, hQ] at hR
    push_cast at hR h'
    rcases h' with h | h
    · exact ⟨1, Or.inl rfl, Or.inr (Or.inr ⟨hg, by rw [h] at hR; linarith⟩)⟩
    · exact ⟨-1, Or.inr rfl, Or.inr (Or.inr ⟨hg, by rw [h] at hR; linarith⟩)⟩

end F12S.C70
