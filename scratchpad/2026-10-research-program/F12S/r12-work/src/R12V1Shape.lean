import R12Defs

/-!
# Round 12, leg L22 (V1 `cube_shape`), builder 4

ND §5, first paragraph: for `|t| = q` in a row prime to three, `y³ ≡ ε (mod m/q)`, hence `y ≡ ε (mod m/(3q))`
(cubing is injective on odd residues modulo `2^j`; modulo `9`, `y³ ≡ ±1` forces `y ≡ ±1 (mod 3)`), so
`x = αm + e` with `e = ±1` (`d = 1`) or `±2` (`d = 8`), `α = h|e|/(3q)`; `h` is odd when `q > 1` because
`3H = h(y² + εy + 1)` and `H` is prime to `q`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- modulo `9`: `9 ∣ y³ − ε` gives `3 ∣ y − ε` -/
theorem v1_mod3 {y ε : ℤ} (hε : ε = 1 ∨ ε = -1) (h9 : (9 : ℤ) ∣ y ^ 3 - ε) : (3 : ℤ) ∣ y - ε := by
  obtain ⟨k, hk⟩ := h9
  have hy : y = 9 * (y / 9) + y % 9 := by have := Int.emod_add_ediv_mul y 9; linarith
  have h0 := Int.emod_nonneg y (show (9 : ℤ) ≠ 0 by norm_num)
  have h1 := Int.emod_lt_of_pos y (show (0 : ℤ) < 9 by norm_num)
  obtain ⟨r, hr⟩ : ∃ r, r = y % 9 := ⟨_, rfl⟩
  obtain ⟨a, ha⟩ : ∃ a, a = y / 9 := ⟨_, rfl⟩
  rw [← hr, ← ha] at hy
  rw [← hr] at h0 h1
  have hr9 : (9 : ℤ) ∣ r ^ 3 - ε := ⟨k - (81 * a ^ 3 + 27 * a ^ 2 * r + 3 * a * r ^ 2), by
    linear_combination hk - (y ^ 2 + y * (9 * a + r) + (9 * a + r) ^ 2) * hy⟩
  rcases hε with rfl | rfl <;> interval_cases r <;> omega

/-- modulo `2^j`: `2^j ∣ y³ − ε` with `y` odd gives `2^j ∣ y − ε` -/
theorem v1_mod2 {y ε : ℤ} {j : ℕ} (hε : ε = 1 ∨ ε = -1) (hy : Odd y) (h : (2 : ℤ) ^ j ∣ y ^ 3 - ε) :
    (2 : ℤ) ^ j ∣ y - ε := by
  have hf : y ^ 3 - ε = (y - ε) * (y ^ 2 + ε * y + 1) := by
    rcases hε with rfl | rfl <;> ring
  have hodd : Odd (y ^ 2 + ε * y + 1) := by
    rcases hε with rfl | rfl
    · simpa using (hy.pow.add_odd hy).add_one
    · have : Odd (-y) := hy.neg
      simpa [neg_mul, one_mul, ← sub_eq_add_neg] using (hy.pow.add_odd this).add_one
  have hc : IsCoprime (2 : ℤ) (y ^ 2 + ε * y + 1) := by
    rw [Prime.coprime_iff_not_dvd Int.prime_two]
    rw [← even_iff_two_dvd]
    exact Int.not_even_iff_odd.mpr hodd
  rw [hf] at h
  exact (hc.pow_left).dvd_of_dvd_mul_right h

/-- the shape, from `y³ = 9uH + ε`, `qu = 2^i` and `x = s·y` (`s = |e|`) -/
theorem v1_core {i q u y x s : ℕ} {a : ℕ} {ε H : ℤ} (hi : 58 ≤ i) (hqa : q = 2 ^ a) (ha5 : a ≤ 5)
    (hqu : q * u = 2 ^ i) (hs : (s = 1 ∧ (q = 1 ∨ q = 4)) ∨ (s = 2 ∧ (q = 4 ∨ q = 8 ∨ q = 16 ∨ q = 32)))
    (hy : Odd y) (hxy : x = s * y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i) (hε : ε = 1 ∨ ε = -1)
    (hcub : (y : ℤ) ^ 3 = 9 * u * H + ε) (hco : Int.gcd H q = 1) :
    ∃ (h : ℕ) (e : ℤ), Shape39 q h e ∧
      3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e := by
  have hu : u = 2 ^ (i - a) := by
    have h1 : 2 ^ i = 2 ^ a * 2 ^ (i - a) := by rw [← pow_add]; congr 1; omega
    rw [hqa, h1] at hqu
    exact Nat.eq_of_mul_eq_mul_left (by positivity) hqu
  have hu0 : 0 < u := by rw [hu]; positivity
  have hq0 : 0 < q := by rw [hqa]; positivity
  -- `y ≡ ε (mod 3u)`
  have h2 : (2 : ℤ) ^ (i - a) ∣ (y : ℤ) - ε := by
    apply v1_mod2 hε (by exact_mod_cast hy.natCast)
    refine ⟨9 * H, ?_⟩
    rw [hcub, hu]; push_cast; ring
  have h3 : (3 : ℤ) ∣ (y : ℤ) - ε := v1_mod3 hε ⟨u * H, by rw [hcub]; ring⟩
  have h6 : 3 * (u : ℤ) ∣ (y : ℤ) - ε := by
    have hc : IsCoprime (3 : ℤ) ((2 : ℤ) ^ (i - a)) := by
      apply IsCoprime.pow_right
      rw [Int.isCoprime_iff_gcd_eq_one]; rfl
    have := hc.mul_dvd h3 h2
    rw [hu]; push_cast; exact this
  obtain ⟨h', hh'⟩ := h6
  have hy1 : (1 : ℤ) ≤ y := by
    have : 1 ≤ y := hy.pos
    exact_mod_cast this
  have hεb : ε ≤ 1 := by rcases hε with rfl | rfl <;> norm_num
  have hh0 : 0 ≤ h' := by
    by_contra hc
    have : 3 * (u : ℤ) * h' < 0 := mul_neg_of_pos_of_neg (by positivity) (by omega)
    omega
  -- `3H = h'(y² + εy + 1)`
  have h3H : 3 * H = h' * ((y : ℤ) ^ 2 + ε * y + 1) := by
    have hf : (y : ℤ) ^ 3 - ε = ((y : ℤ) - ε) * ((y : ℤ) ^ 2 + ε * y + 1) := by
      rcases hε with rfl | rfl <;> ring
    have : 3 * (u : ℤ) * (3 * H) = 3 * (u : ℤ) * (h' * ((y : ℤ) ^ 2 + ε * y + 1)) := by
      linear_combination -hcub + hf + ((y : ℤ) ^ 2 + ε * y + 1) * hh'
    exact mul_left_cancel₀ (by positivity) this
  -- `h` is odd when `q > 1`
  have hodd : 1 < q → Odd h' := by
    intro hq1
    have h2q : (2 : ℤ) ∣ q := by
      have : 2 ∣ q := by rcases hs with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
      exact_mod_cast this
    have hHodd : ¬ (2 : ℤ) ∣ H := by
      intro h2H
      have : (2 : ℤ) ∣ (Int.gcd H q : ℤ) := Int.dvd_coe_gcd h2H h2q
      rw [hco] at this; norm_num at this
    have h3Hodd : Odd (3 * H) := by
      rw [← Int.not_even_iff_odd, even_iff_two_dvd]; omega
    rw [h3H] at h3Hodd
    exact (Int.odd_mul.mp h3Hodd).1
  have hsv : (s : ℤ) = 1 ∨ (s : ℤ) = 2 := by rcases hs with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rw [h1] <;> norm_num
  have hx' : (x : ℤ) = s * ε + 3 * s * u * h' := by
    rw [hxy]; push_cast; linear_combination (s : ℤ) * hh'
  have hm : ((9 * 2 ^ i : ℕ) : ℤ) = 9 * q * u := by rw [← hqu]; push_cast; ring
  have he : |(s : ℤ) * ε| = s := by
    rcases hε with rfl | rfl <;> simp
  have hu58 : (2 : ℤ) ≤ u := by
    have : 2 ≤ u := by
      rw [hu]
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (i - a) := Nat.pow_le_pow_right (by norm_num) (by omega)
    exact_mod_cast this
  refine ⟨h'.toNat, (s : ℤ) * ε, ⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rcases hs with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1] <;> rcases hε with rfl | rfl <;> norm_num <;> omega
  · rw [he, Int.toNat_of_nonneg hh0]
    have hxm' : (x : ℤ) < 9 * q * u := by rw [← hm]; exact_mod_cast hxm
    rw [hx'] at hxm'
    by_contra hc
    have hc' : 3 * (q : ℤ) + 1 ≤ h' * s := Int.lt_iff_add_one_le.mp (not_le.mp hc)
    have : 3 * (u : ℤ) * (3 * q + 1) ≤ 3 * u * (h' * s) := by
      apply mul_le_mul_of_nonneg_left hc' (by positivity)
    rcases hε with rfl | rfl <;> rcases hsv with h1 | h1 <;> rw [h1] at hxm' this <;> nlinarith
  · intro hq1
    have := hodd hq1
    rw [← Int.toNat_of_nonneg hh0] at this
    exact_mod_cast this
  · rintro ⟨h0, hneg⟩
    have : h' = 0 := by have := congrArg (fun n : ℕ => (n : ℤ)) h0; simp [Int.toNat_of_nonneg hh0] at this; exact this
    rw [this] at hx'
    have hx1' : (1 : ℤ) ≤ x := by exact_mod_cast hx1
    linarith
  · rintro ⟨h0, hpos⟩
    rw [he, Int.toNat_of_nonneg hh0] at h0
    have hxm' : (x : ℤ) < 9 * q * u := by rw [← hm]; exact_mod_cast hxm
    rw [hx'] at hxm'
    have : 3 * (s : ℤ) * u * h' = 3 * u * (h' * s) := by ring
    rw [this, h0] at hxm'
    linarith
  · rw [he, Int.toNat_of_nonneg hh0, hm, hx']
    ring

/-- V1 `cube_shape` (ND §5, first paragraph): `|t| = q` in a row prime to three gives `x = αm + e`,
`α = h|e|/(3q)`, in one of the 108 shapes -/
theorem cube_shape {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) :
    ∃ (h : ℕ) (e : ℤ), Shape39 q h e ∧
      3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e := by
  obtain ⟨hyodd, hrow'⟩ := hrow
  have hZ : Zrow d y = (y : ℤ) ^ 3 := by
    unfold Zrow; split_ifs with h9
    · omega
    · rfl
  rw [hZ] at hrel
  have hq : ((d = 1 ∧ (q = 1 ∨ q = 4)) ∨ (d = 8 ∧ (q = 4 ∨ q = 8 ∨ q = 16 ∨ q = 32))) ∧ t.natAbs = q := by
    rcases hd with rfl | rfl <;> simp [CubeTab] at hmem <;> omega
  obtain ⟨ε, hε, htε⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ t = ε * q := by
    rcases Int.natAbs_eq t with h1 | h1
    · exact ⟨1, Or.inl rfl, by rw [h1, hq.2]; ring⟩
    · exact ⟨-1, Or.inr rfl, by rw [h1, hq.2]; ring⟩
  obtain ⟨a, hqa, ha5⟩ : ∃ a, q = 2 ^ a ∧ a ≤ 5 := by
    rcases hq.1 with ⟨-, h1 | h1⟩ | ⟨-, h1 | h1 | h1 | h1⟩ <;> rw [h1]
    · exact ⟨0, by norm_num, by norm_num⟩
    · exact ⟨2, by norm_num, by norm_num⟩
    · exact ⟨2, by norm_num, by norm_num⟩
    · exact ⟨3, by norm_num, by norm_num⟩
    · exact ⟨4, by norm_num, by norm_num⟩
    · exact ⟨5, by norm_num, by norm_num⟩
  obtain ⟨u, hqu⟩ : ∃ u, q * u = 2 ^ i := ⟨2 ^ (i - a), by rw [hqa, ← pow_add]; congr 1; omega⟩
  have hcub : (y : ℤ) ^ 3 = 9 * u * H + ε := by
    have hm : ((9 * 2 ^ i : ℕ) : ℤ) = 9 * q * u := by rw [← hqu]; push_cast; ring
    rw [hm, htε] at hrel
    have hq0 : (q : ℤ) ≠ 0 := by rw [hqa]; positivity
    apply mul_left_cancel₀ hq0
    linear_combination hrel
  rcases hq.1 with ⟨hd1, hq1⟩ | ⟨hd8, hq8⟩
  · have hxy : x = 1 * y := by rcases hrow' with ⟨-, h1, -⟩ | ⟨h0, -⟩ | ⟨h0, -⟩ <;> omega
    exact v1_core hi58 hqa ha5 hqu (Or.inl ⟨rfl, hq1⟩) hyodd hxy hx1 hxm hε hcub hco
  · have hxy : x = 2 * y := by rcases hrow' with ⟨h0, -⟩ | ⟨-, h1, -⟩ | ⟨h0, -⟩ <;> omega
    exact v1_core hi58 hqa ha5 hqu (Or.inr ⟨rfl, hq8⟩) hyodd hxy hx1 hxm hε hcub hco

end F12S.R12
