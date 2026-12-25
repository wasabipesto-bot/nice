import R12C4Even
import R12C0Cube
import R14R1Int
import R14A0T
import R15Defs

/-!
# Round 15, leg C4 (`R15C4Even`): TD §5, "Even r"

Leg C4 of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model module:
`R12C4Even` (constants `.0012`, `700 000`, `5 500 000`, `11 000 000`; the integer test is
round 14's `refl_int41`, the bound of `T` is round 14's `t41_ge`). Helpers carry the prefix `c4_` and the
suffix `41`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `E = ⌈.084m⌉ ≥ .084m` -/
lemma c4_E41 (m : ℕ) : 84 * m ≤ E41 m * 1000 := by
  show 84 * m ≤ (84 * m + 1000 - 1) / 1000 * 1000
  omega

/-- (i), (i′) for `r ≥ 700 000` -/
lemma c4_large41 {U T M R : ℝ} (hU : 12 / 10000 ≤ U) (hR : 700000 ≤ R) (hRM : R ≤ M)
    (hT : 4199 / 100000 * M ≤ T) (hM : 3 * 2 ^ 58 ≤ M)
    (b1 : U ≤ (1 + R ^ 2 / (4 * T ^ 2)) / √R) (b2 : T ≤ R → U ≤ √R / T) : False := by
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 3 * 2 ^ 58 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hR0 : 0 < R := by linarith
  have hsR : 0 < √R := Real.sqrt_pos.2 hR0
  by_cases hTR : T ≤ R
  · have h1 := b2 hTR
    have h2 : R < (12 / 10000 * T) ^ 2 := by
      have h3 : (12 / 10000 * (4199 / 100000 * M)) ^ 2 ≤ (12 / 10000 * T) ^ 2 := by
        apply pow_le_pow_left₀ (by positivity); linarith
      have h4 : M < (12 / 10000 * (4199 / 100000 * M)) ^ 2 := by
        have e : (12 / 10000 * (4199 / 100000 * M)) ^ 2 = (12 / 10000 * (4199 / 100000)) ^ 2 * M * M := by ring
        rw [e]
        have h5 : 1 < (12 / 10000 * (4199 / 100000) : ℝ) ^ 2 * M := by nlinarith
        nlinarith
      linarith
    have h6 : √R < 12 / 10000 * T := (Real.sqrt_lt' (by positivity)).mpr h2
    have h7 : √R / T < 12 / 10000 := by rw [div_lt_iff₀ hT0]; linarith
    linarith
  · push Not at hTR
    by_cases h10 : 10 * R ≤ T
    · have hq : R ^ 2 / (4 * T ^ 2) ≤ 1 / 400 := by
        rw [div_le_iff₀ (by positivity)]; nlinarith [mul_le_mul h10 h10 (by positivity) (by positivity)]
      have hs : (401 / 400) / (12 / 10000) < √R := by
        rw [Real.lt_sqrt (by norm_num)]
        have : ((401 : ℝ) / 400 / (12 / 10000)) ^ 2 < 700000 := by norm_num
        linarith
      rw [div_lt_iff₀ (by norm_num)] at hs
      have h2 : (1 + R ^ 2 / (4 * T ^ 2)) / √R < 12 / 10000 := by
        rw [div_lt_iff₀ hsR]; linarith
      linarith
    · push Not at h10
      have hq : R ^ 2 / (4 * T ^ 2) ≤ 1 / 4 := by
        rw [div_le_iff₀ (by positivity)]; nlinarith [mul_self_lt_mul_self hR0.le hTR]
      have hs : (5 / 4) / (12 / 10000) < √R := by
        rw [Real.lt_sqrt (by norm_num)]
        have : ((5 : ℝ) / 4 / (12 / 10000)) ^ 2 < 2000000 := by norm_num
        have : (2000000 : ℝ) < R := by nlinarith
        linarith
      rw [div_lt_iff₀ (by norm_num)] at hs
      have h2 : (1 + R ^ 2 / (4 * T ^ 2)) / √R < 12 / 10000 := by
        rw [div_lt_iff₀ hsR]; linarith
      linarith

/-- the inversion of (ii) for `r < 700 000`: `2mθ < 11 000 000` -/
lemma c4_theta41 {U θ T M R : ℝ} (hU : 12 / 10000 ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R < 700000) (hT : 4199 / 100000 * M ≤ T) (hM : 3 * 2 ^ 58 ≤ M) : 2 * M * θ < 11000000 := by
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 3 * 2 ^ 58 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hs0 : 0 < Real.sin (π * θ) := by
    apply Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hθ0)
    nlinarith [Real.pi_pos]
  have hsq : √R < 837 := by rw [Real.sqrt_lt' (by norm_num)]; linarith
  have hRsq : R * √R ≤ 700000 * 837 := mul_le_mul hR.le hsq.le (Real.sqrt_nonneg _) (by norm_num)
  have hmain : 12 / 10000 * (T ^ 2 * Real.sin (π * θ) ^ 2) ≤ 700000 * 837 := by
    have h1 := hU.trans hb
    rw [le_div_iff₀ (mul_pos (pow_pos hT0 2) (pow_pos hs0 2))] at h1
    linarith
  have hJ : 2 * θ ≤ Real.sin (π * θ) := by
    have h1 := Real.mul_le_sin (x := π * θ) (by positivity) (by nlinarith [Real.pi_pos])
    have e : 2 / π * (π * θ) = 2 * θ := by field_simp
    rw [e] at h1
    exact h1
  have hTM : (4199 / 100000 * M) ^ 2 ≤ T ^ 2 := pow_le_pow_left₀ (by positivity) hT 2
  have hst : (4199 / 100000 * M) ^ 2 * (2 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) hJ 2) (by positivity) (by positivity)
  have hθ3 : θ ≤ 1 / 1000 := by
    by_contra hc
    push Not at hc
    have h1 : M / 1000 ≤ M * θ := by nlinarith
    have h2 : (M / 1000) ^ 2 ≤ (M * θ) ^ 2 := pow_le_pow_left₀ (by positivity) h1 2
    have h3 : ((3 * 2 ^ 58 : ℝ) / 1000) ^ 2 ≤ (M / 1000) ^ 2 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 2
    nlinarith [hst, hmain, h2, h3]
  have hpi1 : (3141592 : ℝ) / 1000000 < π := lt_of_eq_of_lt (by norm_num) Real.pi_gt_d6
  have hpi2 : π < (315 : ℝ) / 100 := lt_of_lt_of_eq Real.pi_lt_d2 (by norm_num)
  have hx : 0 < π * θ := mul_pos Real.pi_pos hθ0
  have hx1 : π * θ ≤ 315 / 100000 := by
    have := mul_le_mul hpi2.le hθ3 hθ0.le (by norm_num)
    linarith
  have hcube := Real.sin_gt_sub_cube hx
  have hx3 : (π * θ) ^ 3 ≤ (315 / 100000) ^ 2 * (π * θ) := by
    have h1 : (π * θ) ^ 2 ≤ (315 / 100000) ^ 2 := pow_le_pow_left₀ hx.le hx1 2
    calc (π * θ) ^ 3 = (π * θ) ^ 2 * (π * θ) := by ring
      _ ≤ (315 / 100000) ^ 2 * (π * θ) := mul_le_mul_of_nonneg_right h1 hx.le
  have hpθ : 3141592 / 1000000 * θ ≤ π * θ := mul_le_mul_of_nonneg_right hpi1.le hθ0.le
  have h314 : 314 / 100 * θ ≤ Real.sin (π * θ) := by nlinarith
  have hst2 : (4199 / 100000 * M) ^ 2 * (314 / 100 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) h314 2) (by positivity) (by positivity)
  have hfin : (2 * M * θ) ^ 2 < 11000000 ^ 2 := by nlinarith [hst2, hmain]
  by_contra hc
  push Not at hc
  have := pow_le_pow_left₀ (by norm_num) hc 2
  linarith

/-- an integer prime to three is prime to `3·2^i` together with being odd -/
lemma c4_cop3_41 {Z : ℤ} (hZ : Odd Z) (h3 : ¬ (3 : ℤ) ∣ Z) (i : ℕ) : IsCoprime ((3 : ℤ) * 2 ^ i) Z := by
  have h3' : IsCoprime (3 : ℤ) Z := by
    have : Z % 3 = 1 ∨ Z % 3 = 2 := by omega
    rcases this with h1 | h1
    · exact ⟨-(Z / 3), 1, by omega⟩
    · exact ⟨-(2 * (Z / 3) + 1), 2, by omega⟩
  exact h3'.mul_left (c4_cop2 hZ i)

/-- C4 `even_small41` (TD §5, "Even r"): off the grid `h = j·m/K` the cube average is below `.0012` (from
round 12's `cube_bounds`, the inversion to `2NZ = mH + t`, `|t| < 11 000 000`, `N < 2d·700 000`, and round 14's
`refl_int41`). Round 12's `even_small` with the constants of TD -/
theorem even_small41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kg14 d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ h‖ < 12 / 10000 := by
  have hi58 := hT.i58
  have hm := hT.hm
  have hX := hT.hX
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hmbig : 3 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 864691128455135232 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E41 m
  have hm0 : 0 < m := by omega
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hd0 : 0 < d := by omega
  have hcop2 := c4_cop2 hT.oddZ i
  have hmZ : (m : ℤ) = 3 * 2 ^ i := by exact_mod_cast hm
  -- G, r, A
  set G : ℕ := Int.gcd ((h : ℤ) * X) (m : ℤ) with hGdef
  have hG0 : 0 < G := Int.gcd_pos_of_ne_zero_right _ (by exact_mod_cast hm0.ne')
  have hGm : (G : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_right _ _
  have hGhX : (G : ℤ) ∣ (h : ℤ) * X := Int.gcd_dvd_left _ _
  have hGmN : G ∣ m := by exact_mod_cast hGm
  set r : ℕ := m / G with hrdef
  have hrG : r * G = m := Nat.div_mul_cancel hGmN
  have hr1 : 1 ≤ r := Nat.div_pos (Nat.le_of_dvd hm0 hGmN) hG0
  have hmrG : (m : ℤ) = r * G := by exact_mod_cast hrG.symm
  set Aq : ℤ := (h : ℤ) * X / G with hAqdef
  have hAqG : Aq * G = (h : ℤ) * X := Int.ediv_mul_cancel hGhX
  have hrel : (h : ℤ) * X * r = Aq * m := by
    rw [hmrG]; linear_combination (-(r : ℤ)) * hAqG
  have hA : Int.gcd Aq r = 1 := by
    have h1 := Int.gcd_ediv_gcd_ediv_gcd (i := (h : ℤ) * X) (j := (m : ℤ)) (by exact_mod_cast hG0)
    have hr' : ((r : ℕ) : ℤ) = (m : ℤ) / (G : ℤ) := by rw [hrdef]; push_cast; rfl
    rw [hr']
    exact h1
  -- `m | h·d·r`
  have hkey : (m : ℤ) ∣ ((h : ℤ) * d * r) * Z := ⟨Aq, by rw [hX] at hrel; linear_combination hrel⟩
  have hdr : (m : ℤ) ∣ (h : ℤ) * d * r := by
    rcases hT.row with ⟨_, h3⟩ | ⟨hd3, _⟩
    · have hc : IsCoprime (m : ℤ) Z := by rw [hmZ]; exact c4_cop3_41 hT.oddZ h3 i
      exact hc.dvd_of_dvd_mul_right hkey
    · subst hd3
      have h1 : (2 : ℤ) ^ i ∣ ((h : ℤ) * ((3 : ℕ) : ℤ) * r) * Z :=
        (show (2 : ℤ) ^ i ∣ (m : ℤ) from ⟨3, by rw [hmZ]; ring⟩).trans hkey
      have h2 : (2 : ℤ) ^ i ∣ 3 * ((h : ℤ) * r) := by
        have := hcop2.dvd_of_dvd_mul_right h1
        rw [show (h : ℤ) * ((3 : ℕ) : ℤ) * r = 3 * ((h : ℤ) * r) by push_cast; ring] at this
        exact this
      have h23 : IsCoprime ((2 : ℤ) ^ i) 3 := IsCoprime.pow_left ⟨-1, 1, by norm_num⟩
      have h3 : (2 : ℤ) ^ i ∣ (h : ℤ) * r := h23.dvd_of_dvd_mul_left h2
      rw [hmZ, show (h : ℤ) * ((3 : ℕ) : ℤ) * r = 3 * ((h : ℤ) * r) by push_cast; ring]
      exact mul_dvd_mul_left 3 h3
  have hlin' : (m : ℤ) ∣ (h : ℤ) * c₁ * r := by
    obtain ⟨c', hc'⟩ := hT.lin
    rw [hc', show (h : ℤ) * (d * c') * r = ((h : ℤ) * d * r) * c' by ring]
    exact dvd_mul_of_dvd_left hdr c'
  -- `N = h·d/G`
  obtain ⟨N, hN⟩ : ∃ N : ℤ, (h : ℤ) * d = G * N := by
    obtain ⟨k, hk⟩ := hdr
    refine ⟨k, ?_⟩
    rw [hmrG] at hk
    have hr0 : (r : ℤ) ≠ 0 := by exact_mod_cast (show r ≠ 0 by omega)
    apply mul_right_cancel₀ hr0
    linear_combination hk
  have hG0' : (0 : ℤ) < G := by exact_mod_cast hG0
  have hAqN : Aq = N * Z := by
    apply mul_right_cancel₀ hG0'.ne'
    rw [hAqG, hX]
    linear_combination Z * hN
  have hN0 : 0 < N := by
    have : (0 : ℤ) < (h : ℤ) * d := mul_pos (by omega) (by omega)
    rw [hN] at this
    exact pos_of_mul_pos_right this hG0'.le
  have hN2 : N < 2 * d * r := by
    have h1 : (h : ℤ) * d < 2 * m * d := by
      have : (h : ℤ) < 2 * m := by omega
      have hd' : (0 : ℤ) < d := by exact_mod_cast hd0
      nlinarith
    rw [hN, hmrG] at h1
    by_contra hc
    push Not at hc
    nlinarith
  have hT1 : 1 ≤ T41 m := by show 1 ≤ (E41 m - 5) / 2; omega
  by_contra hU
  push Not at hU
  have hc := cube_bounds (m := m) (by omega) c₀ hT.eta (T := T41 m) hT1 k₀ hr1 hA hrel hlin'
  dsimp only at hc
  obtain ⟨b1, b2, b3, -⟩ := hc
  have hMR : (3 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hTR := t41_ge (m := m) (by omega)
  have hrm : (r : ℝ) ≤ m := by exact_mod_cast (Nat.div_le_self m G)
  by_cases hr7 : 700000 ≤ r
  · exact c4_large41 hU (by exact_mod_cast hr7) hrm hTR hMR b1 (fun h' => b2 (by exact_mod_cast h'))
  push Not at hr7
  -- off the grid `r` is even
  have hreven : r % 2 = 0 := by
    by_contra hodd
    apply hgrid
    have hro : Odd r := Nat.odd_iff.mpr (by omega)
    have h2G : 2 ^ i ∣ G := by
      have h1 : 2 ^ i ∣ r * G := by rw [hrG, hm]; exact Dvd.intro_left 3 rfl
      exact (Nat.Coprime.pow_left i (Nat.coprime_two_left.mpr hro)).dvd_of_dvd_mul_left h1
    have hZd : (2 : ℤ) ^ i ∣ ((h : ℤ) * d) * Z := by
      have h1 : ((2 ^ i : ℕ) : ℤ) ∣ (G : ℤ) := Int.natCast_dvd_natCast.mpr h2G
      push_cast at h1
      rw [show ((h : ℤ) * d) * Z = h * X by rw [hX]; ring]
      exact h1.trans hGhX
    have hhd : (2 : ℤ) ^ i ∣ (h : ℤ) * d := hcop2.dvd_of_dvd_mul_right hZd
    have hhdN : 2 ^ i ∣ h * d := by exact_mod_cast hhd
    rcases hd with rfl | rfl | rfl
    · have hK : m / Kg14 1 = 2 ^ i := by
        rw [hm]; show 3 * 2 ^ i / 3 = 2 ^ i; omega
      rw [hK]; simpa using hhdN
    · have e2i : 2 ^ i = 2 ^ (i - 3) * 8 := by
        rw [show (8 : ℕ) = 2 ^ 3 by norm_num, ← pow_add]; congr 1; omega
      have hK : m / Kg14 8 = 2 ^ (i - 3) := by
        rw [hm]; show 3 * 2 ^ i / 24 = 2 ^ (i - 3); rw [e2i]; omega
      rw [hK]
      rw [e2i] at hhdN
      exact Nat.dvd_of_mul_dvd_mul_right (by norm_num) hhdN
    · have hK : m / Kg14 3 = 2 ^ i := by
        rw [hm]; show 3 * 2 ^ i / 3 = 2 ^ i; omega
      rw [hK]
      exact (Nat.Coprime.pow_left i (by decide : Nat.Coprime 2 3)).dvd_of_dvd_mul_right hhdN
  -- `N` is odd
  have hNodd : Odd N := by
    rcases Int.even_or_odd N with ⟨n, hn⟩ | hodd
    swap
    · exact hodd
    exfalso
    obtain ⟨s, hs⟩ : ∃ s, r = 2 * s := ⟨r / 2, by omega⟩
    have h1 : (((2 * G : ℕ) : ℤ)) ∣ (h : ℤ) * X := ⟨n * Z, by
      rw [hX]; push_cast; linear_combination Z * hN + (G : ℤ) * Z * hn⟩
    have h2 : (((2 * G : ℕ) : ℤ)) ∣ (m : ℤ) := ⟨s, by rw [hmrG, hs]; push_cast; ring⟩
    have h3 : 2 * G ∣ G := Int.dvd_gcd h1 h2
    have := Nat.le_of_dvd hG0 h3
    omega
  -- `θ` and the relation `2NZ = mH + t`
  have hηr : (if r % 2 = 0 then (1 / 2 : ℝ) else 0) = 1 / 2 := by rw [if_pos hreven]
  rw [hηr, x3_rpow] at b3
  generalize hy : (Aq : ℝ) / m + 1 / 2 = y at b3
  set R0 : ℤ := round y with hR0
  obtain ⟨t, htd⟩ : ∃ t : ℤ, t = 2 * (N * Z) - m * (2 * R0 - 1) := ⟨_, rfl⟩
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have hmR0 : (m : ℝ) ≠ 0 := hmpos.ne'
  have htR : (t : ℝ) = 2 * m * (y - R0) := by
    rw [htd, ← hy, hAqN]
    push_cast
    field_simp
    ring
  have ht4 : t % 4 = 2 := by
    obtain ⟨w, hw⟩ : Odd (N * Z) := hNodd.mul hT.oddZ
    obtain ⟨j, hj⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
    obtain ⟨m', hm'⟩ : (4 : ℤ) ∣ (m : ℤ) := ⟨3 * 2 ^ j, by rw [hmZ, hj, pow_add]; ring⟩
    rw [htd, hw, hm', show 2 * (2 * w + 1) - 4 * m' * (2 * R0 - 1) = 2 + 4 * (w - m' * (2 * R0 - 1)) by ring,
      Int.add_mul_emod_self_left]
    norm_num
  have ht0 : t ≠ 0 := by intro h0; rw [h0] at ht4; norm_num at ht4
  have hθt : |(t : ℝ)| = 2 * m * |y - R0| := by
    rw [htR, abs_mul, abs_of_pos (by linarith)]
  have hθpos : 0 < |y - R0| := by
    have : 0 < |(t : ℝ)| := by
      rw [abs_pos]; exact_mod_cast ht0
    rw [hθt] at this
    exact pos_of_mul_pos_right this (by positivity)
  have hlt := c4_theta41 hU (b3 hθpos) hθpos (abs_sub_round y) (by positivity) (by exact_mod_cast hr7) hTR hMR
  have htlt : |t| < 11000000 := by
    have : |(t : ℝ)| < 11000000 := by rw [hθt]; exact hlt
    rw [← Int.cast_abs] at this
    exact_mod_cast this
  -- R1
  have hqZ : ((2 * N.toNat : ℕ) : ℤ) = 2 * N := by push_cast; rw [Int.toNat_of_nonneg hN0.le]
  have hNb : N < 2 * d * 700000 := by
    have : (2 : ℤ) * d * r < 2 * d * 700000 :=
      mul_lt_mul_of_pos_left (by exact_mod_cast hr7) (by positivity)
    linarith
  have hNt : N.toNat < 2 * d * 700000 := by
    have : ((N.toNat : ℕ) : ℤ) < ((2 * d * 700000 : ℕ) : ℤ) := by
      rw [Int.toNat_of_nonneg hN0.le]; push_cast; exact hNb
    exact_mod_cast this
  refine refl_int41 (q := 2 * N.toNat) (H := 2 * R0 - 1) (t := t) (by omega) hm hd hX hT.eta hT.lin hT.len
    hT.seg.cinj (even_two_mul _) ⟨R0 - 1, by ring⟩ ht4 (by rw [hqZ, htd]; ring) ?_ ?_
  · rw [hqZ]
    have ht' : |t| ≤ 10999999 := by omega
    have hmZ' : (3 * 2 ^ 58 : ℤ) ≤ m := by exact_mod_cast hmbig
    rcases hd with rfl | rfl | rfl
    · have hp : |t| * N ≤ 10999999 * 1399999 :=
        mul_le_mul ht' (by omega) hN0.le (by norm_num)
      rw [show Dint14 1 = 12 from rfl]
      push_cast
      linarith only [hp, hmZ', abs_nonneg t, hN0]
    · have hp : |t| * N ≤ 10999999 * 11199999 :=
        mul_le_mul ht' (by omega) hN0.le (by norm_num)
      rw [show Dint14 8 = 3 from rfl]
      push_cast
      linarith only [hp, hmZ', abs_nonneg t, hN0]
    · have hp : |t| * N ≤ 10999999 * 4199999 :=
        mul_le_mul ht' (by omega) hN0.le (by norm_num)
      rw [show Dint14 3 = 2 from rfl]
      push_cast
      linarith only [hp, hmZ', abs_nonneg t, hN0]
  · rcases hd with rfl | rfl | rfl
    · rw [show Dint14 1 = 12 from rfl]; omega
    · rw [show Dint14 8 = 3 from rfl]; omega
    · rw [show Dint14 3 = 2 from rfl]; omega

end F12S.R15
