import R12C0Cube
import R12R1Int

/-!
# Round 12, leg L9: C4 `even_small` (ND §3, "Even r") (`R12C4Even`)

For `1 ≤ h ≤ 2m − 1` put `G = gcd(hX, m)`, `r = m/G`, `A = hX/G` (so `h·X·r = A·m`, `gcd(A, r) = 1`). The rows
give `m | h·d·r` (`Z` is prime to `m`, or to `2^i` for `d = 9`), hence `G | h·d`; put `N = h·d/G`, so `A = N·Z`
and `0 < N < 2dr`; `m | h·c₁·r` follows from `d | c₁`. Off the grid `r` is even (`r` odd puts `2^i | G`, hence
`m/K | h`), and then `N` is odd (else `2G | gcd(hX, m)`). With C0:
- `r ≥ 600 000`: (i) and (i′) give `|U| < .0013` (`c4_large`: `(1 + 1/400)/√600000 < .0013`, the text's line);
- `r < 600 000`: if `|U| ≥ .0013`, (ii) gives `2m·θ < 8 800 000` (`c4_theta`: first `sin(πθ) ≥ 2θ`, then
  `θ ≤ .001` and `sin(πθ) ≥ 3.14θ`, the text's route), and `2NZ = mH + t` with `H = 2·round(NZ/m + 1/2) − 1` odd,
  `t ≡ 2 (mod 4)`, `|t| = 2mθ < 8 800 000`; R1 `refl_int` with `q = 2N < 4d·600 000` is a contradiction.
Helpers carry the prefix `c4_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- `E = ⌈.0888m⌉ ≥ .0888m` -/
lemma c4_E (m : ℕ) : 111 * m ≤ E39 m * 1250 := by
  show 111 * m ≤ (111 * m + 1250 - 1) / 1250 * 1250
  omega

/-- `T = ⌊(E − 5)/2⌋ ≥ .04439m` -/
lemma c4_T {m : ℕ} (hm : 300000 ≤ m) : (4439 : ℝ) / 100000 * m ≤ T39 m := by
  have hE := c4_E m
  have h1 : 4439 * m ≤ 100000 * T39 m := by
    show 4439 * m ≤ 100000 * ((E39 m - 5) / 2); omega
  have h2 : ((4439 * m : ℕ) : ℝ) ≤ ((100000 * T39 m : ℕ) : ℝ) := by exact_mod_cast h1
  push_cast at h2
  linarith

/-- (i), (i′) for `r ≥ 600 000` -/
lemma c4_large {U T M R : ℝ} (hU : 13 / 10000 ≤ U) (hR : 600000 ≤ R) (hRM : R ≤ M)
    (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 58 ≤ M)
    (b1 : U ≤ (1 + R ^ 2 / (4 * T ^ 2)) / √R) (b2 : T ≤ R → U ≤ √R / T) : False := by
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 9 * 2 ^ 58 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hR0 : 0 < R := by linarith
  have hsR : 0 < √R := Real.sqrt_pos.2 hR0
  by_cases hTR : T ≤ R
  · have h1 := b2 hTR
    have h2 : R < (13 / 10000 * T) ^ 2 := by
      have h3 : (13 / 10000 * (4439 / 100000 * M)) ^ 2 ≤ (13 / 10000 * T) ^ 2 := by
        apply pow_le_pow_left₀ (by positivity); linarith
      have h4 : M < (13 / 10000 * (4439 / 100000 * M)) ^ 2 := by
        have e : (13 / 10000 * (4439 / 100000 * M)) ^ 2 = (13 / 10000 * (4439 / 100000)) ^ 2 * M * M := by ring
        rw [e]
        have h5 : 1 < (13 / 10000 * (4439 / 100000) : ℝ) ^ 2 * M := by nlinarith
        nlinarith
      linarith
    have h6 : √R < 13 / 10000 * T := (Real.sqrt_lt' (by positivity)).mpr h2
    have h7 : √R / T < 13 / 10000 := by rw [div_lt_iff₀ hT0]; linarith
    linarith
  · push Not at hTR
    by_cases h10 : 10 * R ≤ T
    · have hq : R ^ 2 / (4 * T ^ 2) ≤ 1 / 400 := by
        rw [div_le_iff₀ (by positivity)]; nlinarith [mul_le_mul h10 h10 (by positivity) (by positivity)]
      have hs : (401 / 400) / (13 / 10000) < √R := by
        rw [Real.lt_sqrt (by norm_num)]
        have : ((401 : ℝ) / 400 / (13 / 10000)) ^ 2 < 600000 := by norm_num
        linarith
      rw [div_lt_iff₀ (by norm_num)] at hs
      have h2 : (1 + R ^ 2 / (4 * T ^ 2)) / √R < 13 / 10000 := by
        rw [div_lt_iff₀ hsR]; linarith
      linarith
    · push Not at h10
      have hq : R ^ 2 / (4 * T ^ 2) ≤ 1 / 4 := by
        rw [div_le_iff₀ (by positivity)]; nlinarith [mul_self_lt_mul_self hR0.le hTR]
      have hs : (5 / 4) / (13 / 10000) < √R := by
        rw [Real.lt_sqrt (by norm_num)]
        have : ((5 : ℝ) / 4 / (13 / 10000)) ^ 2 < 1000000 := by norm_num
        have : (1000000 : ℝ) < R := by nlinarith
        linarith
      rw [div_lt_iff₀ (by norm_num)] at hs
      have h2 : (1 + R ^ 2 / (4 * T ^ 2)) / √R < 13 / 10000 := by
        rw [div_lt_iff₀ hsR]; linarith
      linarith

/-- the inversion of (ii) for `r < 600 000`: `2mθ < 8 800 000` -/
lemma c4_theta {U θ T M R : ℝ} (hU : 13 / 10000 ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R < 600000) (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 58 ≤ M) : 2 * M * θ < 8800000 := by
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 9 * 2 ^ 58 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hs0 : 0 < Real.sin (π * θ) := by
    apply Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hθ0)
    nlinarith [Real.pi_pos]
  have hsq : √R < 775 := by rw [Real.sqrt_lt' (by norm_num)]; linarith
  have hRsq : R * √R ≤ 600000 * 775 := mul_le_mul hR.le hsq.le (Real.sqrt_nonneg _) (by norm_num)
  have hmain : 13 / 10000 * (T ^ 2 * Real.sin (π * θ) ^ 2) ≤ 600000 * 775 := by
    have h1 := hU.trans hb
    rw [le_div_iff₀ (mul_pos (pow_pos hT0 2) (pow_pos hs0 2))] at h1
    linarith
  have hJ : 2 * θ ≤ Real.sin (π * θ) := by
    have h1 := Real.mul_le_sin (x := π * θ) (by positivity) (by nlinarith [Real.pi_pos])
    have e : 2 / π * (π * θ) = 2 * θ := by field_simp
    rw [e] at h1
    exact h1
  have hTM : (4439 / 100000 * M) ^ 2 ≤ T ^ 2 := pow_le_pow_left₀ (by positivity) hT 2
  have hst : (4439 / 100000 * M) ^ 2 * (2 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) hJ 2) (by positivity) (by positivity)
  have hθ3 : θ ≤ 1 / 1000 := by
    by_contra hc
    push Not at hc
    have h1 : M / 1000 ≤ M * θ := by nlinarith
    have h2 : (M / 1000) ^ 2 ≤ (M * θ) ^ 2 := pow_le_pow_left₀ (by positivity) h1 2
    have h3 : ((9 * 2 ^ 58 : ℝ) / 1000) ^ 2 ≤ (M / 1000) ^ 2 :=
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
  have hst2 : (4439 / 100000 * M) ^ 2 * (314 / 100 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) h314 2) (by positivity) (by positivity)
  have hfin : (2 * M * θ) ^ 2 < 8800000 ^ 2 := by nlinarith [hst2, hmain]
  by_contra hc
  push Not at hc
  have := pow_le_pow_left₀ (by norm_num) hc 2
  linarith

/-- an odd integer is prime to every power of two -/
lemma c4_cop2 {Z : ℤ} (hZ : Odd Z) (i : ℕ) : IsCoprime ((2 : ℤ) ^ i) Z := by
  obtain ⟨k, hk⟩ := hZ
  exact IsCoprime.pow_left ⟨-k, 1, by rw [hk]; ring⟩

/-- an integer prime to three is prime to `9·2^i` together with being odd -/
lemma c4_cop3 {Z : ℤ} (hZ : Odd Z) (h3 : ¬ (3 : ℤ) ∣ Z) (i : ℕ) : IsCoprime ((9 : ℤ) * 2 ^ i) Z := by
  have h3' : IsCoprime (3 : ℤ) Z := by
    have : Z % 3 = 1 ∨ Z % 3 = 2 := by omega
    rcases this with h1 | h1
    · exact ⟨-(Z / 3), 1, by omega⟩
    · exact ⟨-(2 * (Z / 3) + 1), 2, by omega⟩
  have h9 : IsCoprime ((3 : ℤ) ^ 2) Z := h3'.pow_left
  rw [show (9 : ℤ) = 3 ^ 2 by norm_num]
  exact h9.mul_left (c4_cop2 hZ i)

/-- C4 `even_small` (ND §3, "Even r"): off the grid `h = j·m/K` the cube average is below `.0013` (from C0,
the inversion to `2NZ = mH + t`, `|t| < 8 800 000`, `N < 2d·600 000`, and R1) -/
theorem even_small {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kgrid d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ h‖ < 13 / 10000 := by
  have hi58 := hT.i58
  have hm := hT.hm
  have hX := hT.hX
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hmbig : 9 * 2 ^ 58 ≤ m := by rw [hm]; omega
  have hmbig' : 2594073385365405696 ≤ m := by norm_num at hmbig; exact hmbig
  have hE := c4_E m
  have hm0 : 0 < m := by omega
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hd0 : 0 < d := by omega
  have hcop2 := c4_cop2 hT.oddZ i
  have hmZ : (m : ℤ) = 9 * 2 ^ i := by exact_mod_cast hm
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
    rcases hT.row with ⟨_, h3⟩ | ⟨hd9, _⟩
    · have hc : IsCoprime (m : ℤ) Z := by rw [hmZ]; exact c4_cop3 hT.oddZ h3 i
      exact hc.dvd_of_dvd_mul_right hkey
    · subst hd9
      have h1 : (2 : ℤ) ^ i ∣ ((h : ℤ) * ((9 : ℕ) : ℤ) * r) * Z :=
        (show (2 : ℤ) ^ i ∣ (m : ℤ) from ⟨9, by rw [hmZ]; ring⟩).trans hkey
      have h2 : (2 : ℤ) ^ i ∣ 9 * ((h : ℤ) * r) := by
        have := hcop2.dvd_of_dvd_mul_right h1
        rw [show (h : ℤ) * ((9 : ℕ) : ℤ) * r = 9 * ((h : ℤ) * r) by push_cast; ring] at this
        exact this
      have h29 : IsCoprime ((2 : ℤ) ^ i) 9 := IsCoprime.pow_left ⟨-4, 1, by norm_num⟩
      have h3 : (2 : ℤ) ^ i ∣ (h : ℤ) * r := h29.dvd_of_dvd_mul_left h2
      rw [hmZ, show (h : ℤ) * ((9 : ℕ) : ℤ) * r = 9 * ((h : ℤ) * r) by push_cast; ring]
      exact mul_dvd_mul_left 9 h3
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
  have hT1 : 1 ≤ T39 m := by show 1 ≤ (E39 m - 5) / 2; omega
  by_contra hU
  push Not at hU
  have hc := cube_bounds (m := m) (by omega) c₀ hT.eta (T := T39 m) hT1 k₀ hr1 hA hrel hlin'
  dsimp only at hc
  obtain ⟨b1, b2, b3, -⟩ := hc
  have hMR : (9 * 2 ^ 58 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hTR := c4_T (m := m) (by omega)
  have hrm : (r : ℝ) ≤ m := by exact_mod_cast (Nat.div_le_self m G)
  by_cases hr6 : 600000 ≤ r
  · exact c4_large hU (by exact_mod_cast hr6) hrm hTR hMR b1 (fun h' => b2 (by exact_mod_cast h'))
  push Not at hr6
  -- off the grid `r` is even
  have hreven : r % 2 = 0 := by
    by_contra hodd
    apply hgrid
    have hro : Odd r := Nat.odd_iff.mpr (by omega)
    have h2G : 2 ^ i ∣ G := by
      have h1 : 2 ^ i ∣ r * G := by rw [hrG, hm]; exact Dvd.intro_left 9 rfl
      exact (Nat.Coprime.pow_left i (Nat.coprime_two_left.mpr hro)).dvd_of_dvd_mul_left h1
    have hZd : (2 : ℤ) ^ i ∣ ((h : ℤ) * d) * Z := by
      have h1 : ((2 ^ i : ℕ) : ℤ) ∣ (G : ℤ) := Int.natCast_dvd_natCast.mpr h2G
      push_cast at h1
      rw [show ((h : ℤ) * d) * Z = h * X by rw [hX]; ring]
      exact h1.trans hGhX
    have hhd : (2 : ℤ) ^ i ∣ (h : ℤ) * d := hcop2.dvd_of_dvd_mul_right hZd
    have hhdN : 2 ^ i ∣ h * d := by exact_mod_cast hhd
    rcases hd with rfl | rfl | rfl
    · have hK : m / Kgrid 1 = 2 ^ i := by
        rw [hm]; show 9 * 2 ^ i / 9 = 2 ^ i; omega
      rw [hK]; simpa using hhdN
    · have e2i : 2 ^ i = 2 ^ (i - 3) * 8 := by
        rw [show (8 : ℕ) = 2 ^ 3 by norm_num, ← pow_add]; congr 1; omega
      have hK : m / Kgrid 8 = 2 ^ (i - 3) := by
        rw [hm]; show 9 * 2 ^ i / 72 = 2 ^ (i - 3); rw [e2i]; omega
      rw [hK]
      rw [e2i] at hhdN
      exact Nat.dvd_of_mul_dvd_mul_right (by norm_num) hhdN
    · have hK : m / Kgrid 9 = 2 ^ i := by
        rw [hm]; show 9 * 2 ^ i / 9 = 2 ^ i; omega
      rw [hK]
      exact (Nat.Coprime.pow_left i (by decide : Nat.Coprime 2 9)).dvd_of_dvd_mul_right hhdN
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
    obtain ⟨m', hm'⟩ : (4 : ℤ) ∣ (m : ℤ) := ⟨9 * 2 ^ j, by rw [hmZ, hj, pow_add]; ring⟩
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
  have hlt := c4_theta hU (b3 hθpos) hθpos (abs_sub_round y) (by positivity) (by exact_mod_cast hr6) hTR hMR
  have htlt : |t| < 8800000 := by
    have : |(t : ℝ)| < 8800000 := by rw [hθt]; exact hlt
    rw [← Int.cast_abs] at this
    exact_mod_cast this
  -- R1
  have hqZ : ((2 * N.toNat : ℕ) : ℤ) = 2 * N := by push_cast; rw [Int.toNat_of_nonneg hN0.le]
  have hNb : N < 2 * d * 600000 := by
    have : (2 : ℤ) * d * r < 2 * d * 600000 :=
      mul_lt_mul_of_pos_left (by exact_mod_cast hr6) (by positivity)
    linarith
  have hNt : N.toNat < 2 * d * 600000 := by
    have : ((N.toNat : ℕ) : ℤ) < ((2 * d * 600000 : ℕ) : ℤ) := by
      rw [Int.toNat_of_nonneg hN0.le]; push_cast; exact hNb
    exact_mod_cast this
  refine refl_int (q := 2 * N.toNat) (H := 2 * R0 - 1) (t := t) hi58 hm hd hX hT.eta hT.lin hT.len
    hT.seg.cinj (even_two_mul _) ⟨R0 - 1, by ring⟩ ht4 (by rw [hqZ, htd]; ring) ?_ ?_
  · rw [hqZ]
    have ht' : |t| ≤ 8799999 := by omega
    have hmZ' : (9 * 2 ^ 58 : ℤ) ≤ m := by exact_mod_cast hmbig
    rcases hd with rfl | rfl | rfl
    · have hp : |t| * N ≤ 8799999 * 1199999 :=
        mul_le_mul ht' (by omega) hN0.le (by norm_num)
      rw [show Dint 1 = 9 from rfl]
      push_cast
      linarith only [hp, hmZ', abs_nonneg t, hN0]
    · have hp : |t| * N ≤ 8799999 * 9599999 :=
        mul_le_mul ht' (by omega) hN0.le (by norm_num)
      rw [show Dint 8 = 9 from rfl]
      push_cast
      linarith only [hp, hmZ', abs_nonneg t, hN0]
    · have hp : |t| * N ≤ 8799999 * 10799999 :=
        mul_le_mul ht' (by omega) hN0.le (by norm_num)
      rw [show Dint 9 = 2 from rfl]
      push_cast
      linarith only [hp, hmZ', abs_nonneg t, hN0]
  · rcases hd with rfl | rfl | rfl
    · rw [show Dint 1 = 9 from rfl]; omega
    · rw [show Dint 8 = 9 from rfl]; omega
    · rw [show Dint 9 = 2 from rfl]; omega

end F12S.R12
