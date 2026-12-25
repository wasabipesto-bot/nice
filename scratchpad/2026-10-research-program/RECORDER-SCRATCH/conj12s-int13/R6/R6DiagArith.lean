import R6Diag

/-!
# Round 6, leg 13 (builder C): the integer part of I2 `leaf_sound`

From a checked leaf and a modulus/digit of its case: the case filter, `m = hN`, `gcd(m, x²) = 4`, the inverse `R`,
`4R = 4 + B′N` with `B′ ≡ B (mod h)`, and the congruences that tie the actual `V`, `A′`, `J` of PG §5 to the
residues computed by `okCert`. No `sorry`.
-/

set_option linter.unusedVariables false

namespace F12S.R6

open F12S

/-! ## The pieces of `okCert`, named -/

def oh2 (h : ℕ) : ℤ := (h : ℤ) * h
def oh3 (h : ℕ) : ℤ := oh2 h * h
def ok_ (ε : ℤ) (j : ℕ) : ℤ := ε * j
def oK (ε : ℤ) (j : ℕ) : ℤ := ok_ ε j * (ok_ ε j - 1) / 2
def oX4 (h n a : ℕ) (z : ℤ) : ℤ := (cx0 n a z ^ 3 / 4) % (h : ℤ)
def oP (h n a : ℕ) (z ε : ℤ) (j : ℕ) : ℤ :=
  ((h : ℤ) * cE n a z * ok_ ε j + cpsi n a z - ε * cc0 n a z * h) % (4 * oh3 h)
def ov (h n a : ℕ) (z ε : ℤ) (j : ℕ) : ℤ := (oP h n a z ε j + 2 * oh2 h) % (4 * oh2 h) - 2 * oh2 h
def oJh (h n a : ℕ) (z ε : ℤ) (j : ℕ) : ℤ :=
  (oX4 h n a z * (oK ε j % (h : ℤ)) + (oP h n a z ε j - ov h n a z ε j) / (4 * oh2 h)) % (h : ℤ)
def oV (h n a : ℕ) (z ε : ℤ) (j : ℕ) : ℤ :=
  (oh2 h * cE n a z * oK ε j + (h : ℤ) * cpsi n a z * ok_ ε j + (a : ℤ) ^ 3 + ε * cc0 n a z * oh2 h) % oh3 h
def oAp (h n a : ℕ) (z ε : ℤ) (B j : ℕ) : ℤ :=
  (oV h n a z ε j - ε * (cc0 n a z * oh2 h + (a : ℤ) ^ 2 * h) + (B : ℤ) * oJh h n a z ε j * oh2 h) % oh3 h
def oT : ℤ := 2 * cM * cS
def oW (h : ℕ) : ℤ := oh3 h * oT
def ochg (h : ℕ) (z ε : ℤ) (lo hi j : ℕ) : ℤ := oh3 h * z ^ 3 * oK ε j * ((lo : ℤ) + hi)
def oZ1 (h n a : ℕ) (z ε : ℤ) (lo hi j : ℕ) : ℤ := (oV h n a z ε j * oT + ochg h z ε lo hi j) % oW h
def oZ2 (h n a : ℕ) (z ε : ℤ) (lo hi j : ℕ) : ℤ := oZ1 h n a z ε lo hi j + ov h n a z ε j * h * oT
def oZ3 (h n a : ℕ) (z ε : ℤ) (B lo hi j : ℕ) : ℤ := (oAp h n a z ε B j * oT + ochg h z ε lo hi j) % oW h
def oerr (h : ℕ) (ε : ℤ) (lo hi j : ℕ) : ℤ := oh3 h * (8 * oK ε j * ((hi : ℤ) - lo) + 2 * cS * (12 * j + 12))
def ounit (h : ℕ) : ℤ := oh3 h * 2 * cS

theorem okCert_spec {h n a : ℕ} {z ε : ℤ} {B lo hi j : ℕ} (hc : okCert h n a z ε B lo hi j = true) :
    oerr h ε lo hi j + ounit h < oZ1 h n a z ε lo hi j ∧
    oerr h ε lo hi j + ounit h < oW h - oZ1 h n a z ε lo hi j ∧
    oerr h ε lo hi j + ounit h * (8 * j + 18) < oZ2 h n a z ε lo hi j ∧
    oerr h ε lo hi j + ounit h * (8 * j + 18) < oW h - oZ2 h n a z ε lo hi j ∧
    oerr h ε lo hi j + ounit h * 48 < oZ3 h n a z ε B lo hi j ∧
    5 * (oZ3 h n a z ε B lo hi j + (oerr h ε lo hi j + ounit h * 48)) < 2 * oW h := by
  unfold okCert at hc
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := hc
  exact ⟨h1, h2, h3, h4, h5, h6⟩

theorem caseOK_spec {h n a : ℕ} {z : ℤ} {B : ℕ} (hc : caseOK h n a z B = true) :
    (h = 3 ∨ h = 4 ∨ h = 9) ∧ n < 4 * h ^ 3 ∧ 0 < a ∧ a < h ∧ Nat.gcd a h = 1 ∧ (z = 2 ∨ z = -2) ∧
    (h * n) % 4 = 0 ∧ cx0 n a z % 2 = 0 ∧
    Int.gcd (Int.gcd ((h * n / 4 : ℕ) : ℤ) (cY n a z)) h = 1 ∧ ((B : ℤ) * cY n a z + cc0 n a z) % h = 0 := by
  unfold caseOK at hc
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
  tauto

theorem check_spec {L : Leaf} (hc : L.check = true) :
    caseOK L.h L.Nres L.a L.z L.B = true ∧ (L.ε = 1 ∨ L.ε = -1) ∧ 2 ≤ L.j ∧ L.j ≤ 50000 ∧ L.lo ≤ L.hi ∧
      okCert L.h L.Nres L.a L.z L.ε L.B L.lo L.hi L.j = true := by
  unfold Leaf.check at hc
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
  tauto

/-! ## The case: `m = hN`, `N ≡ n (mod 4h³)`, `x = z + aN` -/

theorem case_N {h n m : ℕ} (hh : 0 < h) (hmod : m % (4 * h ^ 3 * h) = h * n) :
    ∃ q : ℕ, m = h * (n + 4 * h ^ 3 * q) := by
  refine ⟨m / (4 * h ^ 3 * h), ?_⟩
  have := Nat.div_add_mod m (4 * h ^ 3 * h)
  rw [hmod] at this
  nlinarith [this]

/-- `gcd(m, x²) = 4` for every digit of a case that passes the filter -/
theorem case_g {h n a N q : ℕ} {z : ℤ} {B : ℕ} (hc : caseOK h n a z B = true) (hN : N = n + 4 * h ^ 3 * q)
    {x : ℕ} (hx : (x : ℤ) = z + a * N) : gN (h * N) x = 4 := by
  obtain ⟨hh, hn, ha0, hah, hcop, hz, h4, hx0, hg, -⟩ := caseOK_spec hc
  have hxx0 : (x : ℤ) = cx0 n a z + 4 * h ^ 3 * (a * q) := by
    rw [hx, hN, cx0]; push_cast; ring
  have hx2 : 2 ∣ x := by
    have : (2 : ℤ) ∣ x := by
      rw [hxx0]; exact dvd_add (Int.dvd_of_emod_eq_zero hx0) ⟨2 * h ^ 3 * (a * q), by ring⟩
    exact_mod_cast this
  obtain ⟨y, rfl⟩ := hx2
  obtain ⟨y0, hy0⟩ : ∃ y0 : ℤ, cx0 n a z = 2 * y0 := ⟨cx0 n a z / 2, by omega⟩
  have hYY : cY n a z = y0 * y0 := by
    show cx0 n a z * cx0 n a z / 4 = _
    rw [hy0, show 2 * y0 * (2 * y0) = 4 * (y0 * y0) by ring]; omega
  have hyy : (y : ℤ) = y0 + 2 * h ^ 3 * (a * q) := by push_cast at hxx0; linarith
  have hz2 : (2 : ℤ) ∣ z := by rcases hz with rfl | rfl <;> norm_num
  -- 4 ∣ hN
  have h4N : 4 ∣ h * N := by
    rw [hN, Nat.mul_add]; exact Nat.dvd_add (Nat.dvd_of_mod_eq_zero h4) ⟨h * h ^ 3 * q, by ring⟩
  obtain ⟨M4, hM4⟩ := h4N
  -- y odd
  have hyodd : ¬ 2 ∣ y := by
    intro ⟨t, ht⟩
    have hxt : (2 : ℤ) * (2 * t) = z + a * N := by rw [← hx, ht]; push_cast; ring
    rcases hh with rfl | rfl | rfl
    · have hn4 : 4 ∣ n := by omega
      have : (4 : ℤ) ∣ (a : ℤ) * N := by
        rw [hN]; push_cast
        exact dvd_mul_of_dvd_right (dvd_add (by exact_mod_cast hn4) ⟨(3 : ℤ) ^ 3 * q, by ring⟩) _
      obtain ⟨w, hw⟩ := this
      rw [hw] at hxt; rcases hz with rfl | rfl <;> omega
    · have ha2 : ¬ 2 ∣ a := fun h2 => by
        have := Nat.dvd_gcd h2 (by norm_num : 2 ∣ 4); rw [hcop] at this; norm_num at this
      have hn2 : 2 ∣ n := by
        have h1 : (2 : ℤ) ∣ (a : ℤ) * n := by
          have := dvd_sub (Int.dvd_of_emod_eq_zero hx0) hz2
          rw [cx0] at this; simpa using this
        rcases Int.prime_two.dvd_or_dvd h1 with h3 | h3
        · exact absurd (by exact_mod_cast h3) ha2
        · exact_mod_cast h3
      have e1 : (2 : ℤ) ∣ ((4 * n / 4 : ℕ) : ℤ) := by
        rw [Nat.mul_div_cancel_left n (by norm_num)]; exact_mod_cast hn2
      have e2 : (2 : ℤ) ∣ y0 := ⟨t - 64 * (a * q), by push_cast at hyy; linarith⟩
      have e3 : (2 : ℤ) ∣ cY n a z := hYY ▸ dvd_mul_of_dvd_left e2 _
      have hu := (Int.isCoprime_iff_gcd_eq_one.mpr hg).isUnit_of_dvd' (Int.dvd_coe_gcd e1 e3)
        (show (2 : ℤ) ∣ ((4 : ℕ) : ℤ) by norm_num)
      rcases Int.isUnit_iff.mp hu with h | h <;> norm_num at h
    · have hn4 : 4 ∣ n := by omega
      have : (4 : ℤ) ∣ (a : ℤ) * N := by
        rw [hN]; push_cast
        exact dvd_mul_of_dvd_right (dvd_add (by exact_mod_cast hn4) ⟨(9 : ℤ) ^ 3 * q, by ring⟩) _
      obtain ⟨w, hw⟩ := this
      rw [hw] at hxt; rcases hz with rfl | rfl <;> omega
  -- gcd(M4, y) = 1
  have hcopy : Nat.Coprime M4 y := by
    refine Nat.coprime_of_dvd fun p hp hpM hpy => ?_
    have hp2 : p ≠ 2 := by rintro rfl; exact hyodd hpy
    have hpz : ∀ {r : ℕ}, r.Prime → r ∣ 2 → r = 2 := fun hr h2 =>
      (Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h2
    have hphN : p ∣ h * N := by rw [hM4]; exact dvd_mul_of_dvd_right hpM 4
    rcases (Nat.Prime.dvd_mul hp).mp hphN with hph | hpN
    · -- p ∣ h: p = 3, then 3 divides the three numbers of the gcd filter
      have hp3 : p = 3 := by
        rcases hh with rfl | rfl | rfl
        · exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp hph
        · exact absurd (hpz hp (hp.dvd_of_dvd_pow (show p ∣ 2 ^ 2 by simpa using hph))) hp2
        · exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
            (hp.dvd_of_dvd_pow (show p ∣ 3 ^ 2 by simpa using hph))
      subst hp3
      have h3h : (3 : ℤ) ∣ h := by exact_mod_cast hph
      have e2 : (3 : ℤ) ∣ y0 := by
        have : y0 = y - 2 * h ^ 3 * (a * q) := by linarith
        rw [this]; exact dvd_sub (by exact_mod_cast hpy) (dvd_mul_of_dvd_left
          (dvd_mul_of_dvd_right (dvd_pow h3h (by norm_num)) 2) _)
      have e3 : (3 : ℤ) ∣ cY n a z := hYY ▸ dvd_mul_of_dvd_left e2 _
      have e1 : (3 : ℤ) ∣ ((h * n / 4 : ℕ) : ℤ) := by
        have hhn : h * n = 4 * (h * n / 4) := (Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h4)).symm
        have : 3 ∣ 4 * (h * n / 4) := hhn ▸ dvd_mul_of_dvd_left hph n
        exact_mod_cast (Nat.Coprime.dvd_of_dvd_mul_left (by norm_num) this)
      have hu := (Int.isCoprime_iff_gcd_eq_one.mpr hg).isUnit_of_dvd' (Int.dvd_coe_gcd e1 e3) h3h
      rcases Int.isUnit_iff.mp hu with h | h <;> norm_num at h
    · -- p ∣ N: then p ∣ z = ±2
      have : (p : ℤ) ∣ z := by
        have hz' : z = 2 * y - a * N := by push_cast at hx; linarith
        rw [hz']; exact dvd_sub (dvd_mul_of_dvd_right (by exact_mod_cast hpy) 2)
          (dvd_mul_of_dvd_right (by exact_mod_cast hpN) _)
      have : p ∣ 2 := by
        have := Int.natAbs_dvd_natAbs.mpr this
        rcases hz with rfl | rfl <;> simpa using this
      exact hp2 (hpz hp this)
  show Nat.gcd (h * N) ((2 * y) ^ 2) = 4
  rw [hM4, show (2 * y) ^ 2 = 4 * y ^ 2 by ring, Nat.gcd_mul_left, (Nat.Coprime.pow_right 2 hcopy)]

/-- `Y₀` is prime to `h` (from the gcd filter) -/
theorem case_Ycop {h n a : ℕ} {z : ℤ} {B : ℕ} (hc : caseOK h n a z B = true) : IsCoprime (cY n a z) (h : ℤ) := by
  obtain ⟨hh, hn, ha0, hah, hcop, hz, h4, hx0, hg, -⟩ := caseOK_spec hc
  have hcoprime := Int.isCoprime_iff_gcd_eq_one.mpr hg
  rw [Int.isCoprime_iff_gcd_eq_one]
  show Nat.gcd (cY n a z).natAbs h = 1
  refine Nat.coprime_of_dvd fun p hp hpY hph => ?_
  have hpY' : (p : ℤ) ∣ cY n a z := Int.ofNat_dvd_left.mpr hpY
  have hph' : (p : ℤ) ∣ (h : ℤ) := by exact_mod_cast hph
  have hpn : (p : ℤ) ∣ ((h * n / 4 : ℕ) : ℤ) := by
    rcases hh with rfl | rfl | rfl
    · have hp3 : p = 3 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp hph
      subst hp3
      have hhn : 3 * n = 4 * (3 * n / 4) := (Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h4)).symm
      have : 3 ∣ 4 * (3 * n / 4) := hhn ▸ dvd_mul_right 3 n
      exact_mod_cast (Nat.Coprime.dvd_of_dvd_mul_left (by norm_num) this)
    · have hp2 : p = 2 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp
        (hp.dvd_of_dvd_pow (show p ∣ 2 ^ 2 by simpa using hph))
      subst hp2
      have ha2 : ¬ 2 ∣ a := fun h2 => by
        have := Nat.dvd_gcd h2 (by norm_num : 2 ∣ 4); rw [hcop] at this; norm_num at this
      have h1 : (2 : ℤ) ∣ (a : ℤ) * n := by
        have := dvd_sub (Int.dvd_of_emod_eq_zero hx0) (show (2 : ℤ) ∣ z by rcases hz with rfl | rfl <;> norm_num)
        rw [cx0] at this; simpa using this
      rw [Nat.mul_div_cancel_left n (by norm_num)]
      rcases Int.prime_two.dvd_or_dvd h1 with h3 | h3
      · exact absurd (by exact_mod_cast h3) ha2
      · exact_mod_cast h3
    · have hp3 : p = 3 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
        (hp.dvd_of_dvd_pow (show p ∣ 3 ^ 2 by simpa using hph))
      subst hp3
      have hhn : 9 * n = 4 * (9 * n / 4) := (Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h4)).symm
      have : 3 ∣ 4 * (9 * n / 4) := hhn ▸ dvd_mul_of_dvd_left (by norm_num : 3 ∣ 9) n
      exact_mod_cast (Nat.Coprime.dvd_of_dvd_mul_left (by norm_num) this)
  have hu := hcoprime.isUnit_of_dvd' (Int.dvd_coe_gcd hpn hpY') hph'
  rcases Int.isUnit_iff.mp hu with h | h
  · exact hp.one_lt.ne' (by exact_mod_cast h)
  · omega

/-- the integer facts of PG §5 for one checked leaf and one digit of its case -/
theorem leaf_int {L : Leaf} (hc : L.check = true) {m x : ℕ} (hm : 16000000 ≤ m)
    (hcase : m % (4 * L.h ^ 3 * L.h) = L.h * L.Nres ∧ (x : ℤ) = L.z + L.a * (m / L.h)) :
    ∃ (N : ℕ) (R Bc J t1 t2 : ℤ),
      m = L.h * N ∧ (x : ℤ) = L.z + L.a * N ∧ gN m x = 4 ∧ R * (x : ℤ) ^ 2 ≡ 4 [ZMOD (m : ℤ)] ∧
      4 * R = 4 + Bc * N ∧
      4 * (L.h : ℤ) ^ 2 * J = (L.h : ℤ) ^ 2 * (L.z + L.a * N) ^ 3 * oK L.ε L.j +
        ((L.h : ℤ) * (12 * L.a + N * (3 * L.z * L.a ^ 2 + L.a ^ 3 * N)) * ok_ L.ε L.j +
          (3 * L.z * L.a ^ 2 + L.a ^ 3 * N) - L.ε * (2 * L.z * L.a + L.a ^ 2 * N) * L.h) - ov L.h L.Nres L.a L.z L.ε L.j ∧
      (L.h : ℤ) ^ 2 * (12 * L.a + N * (3 * L.z * L.a ^ 2 + L.a ^ 3 * N)) * oK L.ε L.j +
          (L.h : ℤ) * (3 * L.z * L.a ^ 2 + L.a ^ 3 * N) * ok_ L.ε L.j + (L.a : ℤ) ^ 3 +
          L.ε * (2 * L.z * L.a + L.a ^ 2 * N) * (L.h : ℤ) ^ 2 =
        oV L.h L.Nres L.a L.z L.ε L.j + (L.h : ℤ) ^ 3 * t1 ∧
      ((L.h : ℤ) ^ 2 * (12 * L.a + N * (3 * L.z * L.a ^ 2 + L.a ^ 3 * N)) * oK L.ε L.j +
          (L.h : ℤ) * (3 * L.z * L.a ^ 2 + L.a ^ 3 * N) * ok_ L.ε L.j + (L.a : ℤ) ^ 3 +
          L.ε * (2 * L.z * L.a + L.a ^ 2 * N) * (L.h : ℤ) ^ 2) -
          L.ε * ((2 * L.z * L.a + L.a ^ 2 * N) * (L.h : ℤ) ^ 2 + (L.a : ℤ) ^ 2 * L.h) + Bc * J * (L.h : ℤ) ^ 2 =
        oAp L.h L.Nres L.a L.z L.ε L.B L.j + (L.h : ℤ) ^ 3 * t2 := by
  obtain ⟨hcase0, hεs, hj2, hj5, hlohi, hok⟩ := check_spec hc
  obtain ⟨hh, hn, ha0, hah, hcop, hz, h4, hx0, hg, hBY⟩ := caseOK_spec hcase0
  obtain ⟨h, n, a, z, ε, B, lo, hi, j⟩ := L
  simp only at *
  have hh0 : 0 < h := by omega
  obtain ⟨q, hq⟩ := case_N hh0 hcase.1
  set N := n + 4 * h ^ 3 * q with hNdef
  have hmN : (m : ℤ) / h = N := by rw [hq]; push_cast; exact Int.mul_ediv_cancel_left _ (by exact_mod_cast hh0.ne')
  have hx : (x : ℤ) = z + a * N := by rw [hcase.2, hmN]
  have hg4 : gN m x = 4 := by rw [hq]; exact case_g hcase0 hNdef hx
  obtain ⟨R, hR⟩ := Lumen.Address.inverse m x
  rw [hg4] at hR
  push_cast at hR
  -- notation
  have hH0 : (h : ℤ) ≠ 0 := by exact_mod_cast hh0.ne'
  have hN0 : (N : ℤ) ≠ 0 := by
    have : 0 < N := by
      rcases Nat.eq_zero_or_pos N with h0 | h0
      · rw [h0] at hq; omega
      · exact h0
    exact_mod_cast this.ne'
  have hmz : (m : ℤ) = h * N := by rw [hq]; push_cast; ring
  have hNz : (N : ℤ) = n + 4 * (h : ℤ) ^ 3 * q := by rw [hNdef]; push_cast; ring
  have hz2 : z ^ 2 = 4 := by rcases hz with rfl | rfl <;> norm_num
  set c : ℤ := 2 * z * a + a ^ 2 * N with hc
  have hx2 : (x : ℤ) ^ 2 = 4 + c * N := by rw [hx, hc]; linear_combination hz2
  -- x even, Y = x²/4
  have hxx0 : (x : ℤ) = cx0 n a z + 4 * (h : ℤ) ^ 3 * (a * q) := by rw [hx, hNz, cx0]; ring
  have h2x0 : (2 : ℤ) ∣ cx0 n a z := Int.dvd_of_emod_eq_zero hx0
  obtain ⟨y0, hy0⟩ := h2x0
  have hY0 : cY n a z = y0 * y0 := by
    show cx0 n a z * cx0 n a z / 4 = _
    rw [hy0, show 2 * y0 * (2 * y0) = 4 * (y0 * y0) by ring]; omega
  set y : ℤ := y0 + 2 * (h : ℤ) ^ 3 * (a * q) with hy
  have hxy : (x : ℤ) = 2 * y := by rw [hxx0, hy0, hy]; ring
  set Y : ℤ := y * y with hYdef
  have h4Y : 4 * Y = 4 + c * N := by rw [hYdef, ← hx2, hxy]; ring
  -- the inverse: N ∣ 4(R − 1), B′ = 4(R − 1)/N
  have hdvd : (m : ℤ) ∣ 4 - R * (x : ℤ) ^ 2 := hR.dvd
  have hN4 : (N : ℤ) ∣ 4 * (R - 1) := by
    have h1 : (N : ℤ) ∣ 4 - R * (x : ℤ) ^ 2 := (Dvd.intro_left _ hmz.symm).trans hdvd
    have h2 : 4 * (R - 1) = -(4 - R * (x : ℤ) ^ 2) - R * c * N := by rw [hx2]; ring
    rw [h2]; exact dvd_sub (dvd_neg.mpr h1) (dvd_mul_left _ _)
  obtain ⟨Bc, hBc⟩ := hN4
  have h4R : 4 * R = 4 + Bc * N := by linear_combination hBc
  -- h ∣ B′Y + c, then B′ ≡ B (mod h)
  have hhBc : (h : ℤ) ∣ Bc * Y + c := by
    have h1 : (N : ℤ) * (Bc * Y + c) = -(4 - R * (x : ℤ) ^ 2) := by
      rw [hxy]; linear_combination (-Y) * h4R - h4Y + 4 * R * hYdef
    have h2 : (h : ℤ) * N ∣ N * (Bc * Y + c) := by rw [h1, ← hmz]; exact dvd_neg.mpr hdvd
    rw [mul_comm (h : ℤ)] at h2
    exact (mul_dvd_mul_iff_left hN0).mp h2
  have hYmod : Y ≡ cY n a z [ZMOD h] := by
    rw [hY0, hYdef, hy]
    exact (Int.modEq_iff_dvd.mpr ⟨-(a * q * (2 * (h : ℤ) ^ 2 * (2 * y0) + 4 * (h : ℤ) ^ 5 * (a * q))), by ring⟩)
  have hcmod : c ≡ cc0 n a z [ZMOD h] := by
    rw [hc, cc0, hNz]; exact Int.modEq_iff_dvd.mpr ⟨-(4 * a ^ 2 * (h : ℤ) ^ 2 * q), by ring⟩
  have hBmod : Bc ≡ B [ZMOD h] := by
    have e1 : Bc * cY n a z + cc0 n a z ≡ 0 [ZMOD h] :=
      ((hYmod.mul_left Bc).add hcmod).symm.trans (Int.modEq_zero_iff_dvd.mpr hhBc)
    have e2 : (B : ℤ) * cY n a z + cc0 n a z ≡ 0 [ZMOD h] := Int.modEq_zero_iff_dvd.mpr (Int.dvd_of_emod_eq_zero hBY)
    have e3 : (h : ℤ) ∣ (Bc - B) * cY n a z := by
      have := (Int.modEq_iff_dvd.mp (e2.trans e1.symm)); convert this using 1; ring
    exact (Int.modEq_iff_dvd.mpr ((case_Ycop hcase0).symm.dvd_of_dvd_mul_right e3)).symm
  -- P, v, J
  set k : ℤ := ok_ ε j with hk
  set K : ℤ := oK ε j with hK
  set P0 : ℤ := (h : ℤ) * cE n a z * k + cpsi n a z - ε * cc0 n a z * h with hP0
  set w : ℤ := q * ((h : ℤ) * k * (3 * z * a ^ 2 + a ^ 3 * N + n * a ^ 3) + a ^ 3 - ε * h * a ^ 2) with hw
  have hP1 : (h : ℤ) * (12 * a + N * (3 * z * a ^ 2 + a ^ 3 * N)) * k + (3 * z * a ^ 2 + a ^ 3 * N) - ε * c * h
      - P0 = 4 * (h : ℤ) ^ 3 * w := by
    rw [hP0, hw, hc, cE, cpsi, cc0, hNz]; ring
  have hoP : oP h n a z ε j = P0 % (4 * (h : ℤ) ^ 3) := by
    show P0 % (4 * oh3 h) = _; rw [oh3, oh2]; ring_nf
  set s3 : ℤ := P0 / (4 * (h : ℤ) ^ 3) with hs3
  have hP3 : P0 - oP h n a z ε j = 4 * (h : ℤ) ^ 3 * s3 := by rw [hoP, Int.emod_def]; ring
  set s2 : ℤ := (oP h n a z ε j + 2 * (h : ℤ) ^ 2) / (4 * (h : ℤ) ^ 2) with hs2
  have hov : ov h n a z ε j = (oP h n a z ε j + 2 * (h : ℤ) ^ 2) % (4 * (h : ℤ) ^ 2) - 2 * (h : ℤ) ^ 2 := by
    show (oP h n a z ε j + 2 * oh2 h) % (4 * oh2 h) - 2 * oh2 h = _; rw [oh2]; ring_nf
  have hP2 : oP h n a z ε j - ov h n a z ε j = 4 * (h : ℤ) ^ 2 * s2 := by rw [hov, Int.emod_def]; ring
  have hzy : (z : ℤ) + a * N = 2 * y := by rw [← hx, hxy]
  set J : ℤ := 2 * y ^ 3 * K + h * (w + s3) + s2 with hJ
  -- J ≡ oJh (mod h)
  have hyy0 : y ≡ y0 [ZMOD h] := Int.modEq_iff_dvd.mpr ⟨-(2 * (h : ℤ) ^ 2 * (a * q)), by rw [hy]; ring⟩
  have hs2' : (oP h n a z ε j - ov h n a z ε j) / (4 * oh2 h) = s2 := by
    rw [hP2, oh2, show (h : ℤ) * h = (h : ℤ) ^ 2 by ring]
    exact Int.mul_ediv_cancel_left _ (by positivity)
  have hX4 : oX4 h n a z = (2 * y0 ^ 3) % h := by
    show (cx0 n a z ^ 3 / 4) % (h : ℤ) = _
    rw [hy0, show (2 * y0) ^ 3 = 4 * (2 * y0 ^ 3) by ring, Int.mul_ediv_cancel_left _ (by norm_num)]
  have hJmod : J ≡ oJh h n a z ε j [ZMOD h] := by
    have e1 : J ≡ 2 * y0 ^ 3 * K + s2 [ZMOD h] := by
      rw [hJ]
      have : 2 * y ^ 3 * K + h * (w + s3) + s2 ≡ 2 * y ^ 3 * K + s2 [ZMOD h] :=
        Int.modEq_iff_dvd.mpr ⟨-(w + s3), by ring⟩
      exact this.trans ((((hyy0.pow 3).mul_left 2).mul_right K).add_right s2)
    have e2 : oJh h n a z ε j ≡ 2 * y0 ^ 3 * K + s2 [ZMOD h] := by
      show (oX4 h n a z * (oK ε j % (h : ℤ)) + (oP h n a z ε j - ov h n a z ε j) / (4 * oh2 h)) % (h : ℤ) ≡ _ [ZMOD h]
      rw [hs2', hX4]
      exact (Int.mod_modEq _ _).trans (((Int.mod_modEq _ _).mul (Int.mod_modEq _ _)).add_right s2)
    exact e1.trans e2.symm
  -- V
  set ψ : ℤ := 3 * z * a ^ 2 + a ^ 3 * N with hψ
  set V0 : ℤ := oh2 h * cE n a z * K + (h : ℤ) * cpsi n a z * k + (a : ℤ) ^ 3 + ε * cc0 n a z * oh2 h with hV0
  set w1 : ℤ := 4 * q * ((h : ℤ) ^ 2 * (ψ + n * a ^ 3) * K + h * a ^ 3 * k + ε * (h : ℤ) ^ 2 * a ^ 2) with hw1
  have hVd : (h : ℤ) ^ 2 * (12 * a + N * ψ) * K + (h : ℤ) * ψ * k + (a : ℤ) ^ 3 + ε * c * (h : ℤ) ^ 2 - V0 =
      (h : ℤ) ^ 3 * w1 := by
    rw [hV0, hw1, hψ, hc, cE, cpsi, cc0, oh2, hNz]; ring
  have hoV : oV h n a z ε j = V0 % (h : ℤ) ^ 3 := by
    show V0 % oh3 h = _; rw [oh3, oh2]; ring_nf
  have hV1 : V0 = oV h n a z ε j + (h : ℤ) ^ 3 * (V0 / (h : ℤ) ^ 3) := by rw [hoV, Int.emod_def]; ring
  -- A′
  obtain ⟨u', hu'⟩ := (hBmod.mul hJmod).dvd
  set A0 : ℤ := oV h n a z ε j - ε * (cc0 n a z * oh2 h + (a : ℤ) ^ 2 * h) + (B : ℤ) * oJh h n a z ε j * oh2 h with hA0
  have hoAp : oAp h n a z ε B j = A0 % (h : ℤ) ^ 3 := by
    show A0 % oh3 h = _; rw [oh3, oh2]; ring_nf
  have hA1 : A0 = oAp h n a z ε B j + (h : ℤ) ^ 3 * (A0 / (h : ℤ) ^ 3) := by rw [hoAp, Int.emod_def]; ring
  refine ⟨N, R, Bc, J, w1 + V0 / (h : ℤ) ^ 3,
    w1 + V0 / (h : ℤ) ^ 3 - 4 * ε * (h : ℤ) ^ 2 * q * a ^ 2 - u' + A0 / (h : ℤ) ^ 3,
    hq, hx, hg4, hR, h4R, ?_, ?_, ?_⟩
  · rw [hzy, hJ]; linear_combination -hP1 - hP3 - hP2
  · linear_combination hVd + hV1
  · have hcc : c - cc0 n a z = 4 * (h : ℤ) ^ 3 * q * a ^ 2 := by rw [hc, cc0, hNz]; ring
    conv_lhs at hA1 => rw [hA0, oh2]
    linear_combination hVd + hV1 + hA1 - ε * (h : ℤ) ^ 2 * hcc - (h : ℤ) ^ 2 * hu'

end F12S.R6
