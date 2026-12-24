import R10E4Mass
import R10E4Dig
import R10E4Choice

/-!
# Round 10, leg L11 (`R10E4Last`): E4 `even_last` (F §§2.3–2.4 with FB §1; XII7 Lemma R)

The last even class `Y = (x/2)³ = Pa + ε`, `a` odd, `x/2` even, collides. Parts: `R10E4Dig` (digits and rounding),
`R10E4Count` (a good pair from Lemma R), `R10E4Mass` (the mass `M`), `R10E4Choice` (choice of `k₀`, `C₀`, arc).
Parameters: `H = ⌊P/40⌋`; general class `S = ⌊P/4⌋`, `R = ⌊P/7⌋`; special class (`h² ≡ 1`) `S = ⌊P/20⌋`, `T₃ = P`.
Helpers carry the prefix `e4_`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

lemma e4_Cshift (k₀ n : ℤ) : (k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2 =
    4 * (n * (n - 1) / 2) + (2 * k₀ + 1) * n + k₀ * (k₀ - 1) / 2 := by
  have h1 : (k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2 * 2 = (k₀ + 2 * n) * (k₀ + 2 * n - 1) :=
    Int.ediv_mul_cancel (even_iff_two_dvd.mp (Int.even_mul_pred_self _))
  have h2 : n * (n - 1) / 2 * 2 = n * (n - 1) :=
    Int.ediv_mul_cancel (even_iff_two_dvd.mp (Int.even_mul_pred_self _))
  have h3 : k₀ * (k₀ - 1) / 2 * 2 = k₀ * (k₀ - 1) :=
    Int.ediv_mul_cancel (even_iff_two_dvd.mp (Int.even_mul_pred_self _))
  have : ((k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2) * 2 =
      (4 * (n * (n - 1) / 2) + (2 * k₀ + 1) * n + k₀ * (k₀ - 1) / 2) * 2 := by
    linear_combination h1 - 4 * h2 - h3
  exact mul_right_cancel₀ two_ne_zero this

lemma e4_lift {P z σ j : ℤ} (hP : 0 < P) (hz0 : 0 ≤ z) (hzP : z < P) (hσ1 : 1 ≤ σ) (hσP : σ ≤ P - 1)
    (hj0 : 0 ≤ j) (hjP : j ≤ P - 1) (hd : (z - σ - j) % P = 0) :
    z + (if σ ≤ z then 0 else P) = σ + j := by
  obtain ⟨q, hq⟩ := Int.dvd_of_emod_eq_zero hd
  have hq1 : q ≤ 0 := by
    by_contra hc; push_neg at hc
    have : P * 1 ≤ P * q := mul_le_mul_of_nonneg_left (by omega) hP.le
    linarith
  have hq2 : -1 ≤ q := by
    by_contra hc; push_neg at hc
    have : P * q ≤ P * (-2) := mul_le_mul_of_nonneg_left (by omega) hP.le
    linarith
  have : q = 0 ∨ q = -1 := by omega
  rcases this with rfl | rfl
  · rw [if_pos (by linarith)]; linarith
  · rw [if_neg (by linarith)]; linarith

lemma e4_w3_pos {M T : ℕ} {y₀ y : ℤ} (h : 0 < e4_w3 M T y₀ y) :
    ∃ y' : ℤ, (y' - y) % (M : ℤ) = 0 ∧ |y' - y₀| < T := by
  unfold e4_w3 at h
  obtain ⟨y', _, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_of_gt h)
  split_ifs at hne with hc
  · refine ⟨y', hc, ?_⟩
    have hpos : 0 < (T : ℝ) - |((y' - y₀ : ℤ) : ℝ)| := by
      by_contra hn; push_neg at hn
      exact hne (max_eq_left hn)
    have : ((|y' - y₀| : ℤ) : ℝ) < (T : ℝ) := by push_cast at hpos ⊢; linarith
    exact_mod_cast this
  · exact absurd rfl hne

/-- the quadratic `Q(n)` in Lemma R's form -/
def e4_Q (Y a k₀ C₀ n : ℤ) : ℤ :=
  8 * Y * (n * (n - 1) / 2) + (2 * Y * (2 * k₀ + 1) + a) * n + (2 * Y * (k₀ * (k₀ - 1) / 2) + C₀)

/-- `δ₀ = 2P²·d₀` -/
def e4_d0 (P a ε ρ σ k₀ C₀ : ℤ) : ℤ :=
  4 * P ^ 2 * a * k₀ + 4 * P * ε * k₀ + P * a + ε - 2 * P ^ 2 * (ρ + 1) + 2 * P * σ - 8 * P ^ 2 * C₀

set_option maxHeartbeats 400000 in
/-- the collision, from a choice of `k₀, C₀`, the two supports and an arc certificate -/
theorem e4_core {P h E : ℕ} {ε a : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hε : ε = 1 ∨ ε = -1)
    (hY : (h : ℤ) ^ 3 = P * a + ε)
    {εw A lo hi : ℤ} (hW : Window (4 * P) (2 * h) E εw A lo hi)
    {c ρ σ s : ℤ} (hρ0 : 0 ≤ ρ) (hρ4 : ρ < 4) (hσ1 : 1 ≤ σ) (hσP : σ ≤ (P : ℤ) - 1) (hs0 : ¬ (P : ℤ) ∣ s)
    (hsq : ∀ a' : ℤ, square (4 * P) (2 * h) εw a' =
      4 * ((c + a' * s) % P) + ρ + if σ ≤ (c + a' * s) % P then 1 else 0)
    {H T₂ T₃ : ℕ} (hH1 : 1 ≤ H) (hH : 2 * H < P) (hT₂ : 1 ≤ T₂) (hT₂' : 2 * T₂ < P) (hT₃ : 1 ≤ T₃)
    (hT₃' : T₃ ≤ P) (k₀ C₀ p₀ y₀ : ℤ)
    (hk : ∀ n : ℤ, |n| < H → lo ≤ k₀ + 2 * n ∧ k₀ + 2 * n ≤ hi)
    (hp : ∀ p : ℤ, |p - p₀| < T₂ → A ≤ p ∧ p ≤ A + E - 5)
    (hδ : |e4_d0 P a ε ρ σ k₀ C₀| + 8 * P * H ≤ 2 * (P : ℤ) ^ 2)
    (hmain : (√(P : ℝ) + 8) * H * T₂ * T₃ < ((H : ℝ) ^ 2 / P) *
      ∑ p ∈ Icc (p₀ - T₂) (p₀ + T₂), x6_tri T₂ p₀ p * e4_w3 P T₃ y₀ (c + p * s))
    (hcert : ∀ n p : ℤ, |p - p₀| < T₂ → 0 < e4_w3 P T₃ y₀ (e4_Q ((h : ℤ) ^ 3) a k₀ C₀ n) →
      (e4_Q ((h : ℤ) ^ 3) a k₀ C₀ n - c - p * s) % P = 0 →
      ∃ j, e4_inArc P H (e4_d0 P a ε ρ σ k₀ C₀) j ∧
        (e4_Q ((h : ℤ) ^ 3) a k₀ C₀ n % P - σ - j) % P = 0) : False := by
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have hP2 : P ≠ 2 := by omega
  have hα : ¬ (P : ℤ) ∣ 8 * (h : ℤ) ^ 3 := by
    intro hd
    have h8 : (P : ℤ) ∣ 8 * ε := by
      have := dvd_sub hd (dvd_mul_of_dvd_left (dvd_mul_right (P : ℤ) a) 8)
      convert this using 1; rw [hY]; ring
    have h8' : |8 * ε| < (P : ℤ) := by rcases hε with rfl | rfl <;> norm_num <;> omega
    have := Int.eq_zero_of_abs_lt_dvd h8 h8'
    rcases hε with rfl | rfl <;> omega
  obtain ⟨n, p, hn, hpp, hw, hcond, hz2, hz3⟩ := e4_pair (β := 2 * (h : ℤ) ^ 3 * (2 * k₀ + 1) + a)
    (γ := 2 * (h : ℤ) ^ 3 * (k₀ * (k₀ - 1) / 2) + C₀) hP hP2 hα hs0 hH1 hH hT₂ hT₂' hT₃ hT₃' 0 p₀ y₀ hmain
  rw [sub_zero] at hn
  obtain ⟨j, ⟨hj0, hjP, ha1, ha2⟩, hzj⟩ := hcert n p hpp hw hcond
  set Qn := e4_Q ((h : ℤ) ^ 3) a k₀ C₀ n with hQn
  set δ₀ := e4_d0 P a ε ρ σ k₀ C₀ with hδ₀
  have hz0 : 0 ≤ Qn % P := Int.emod_nonneg _ hP'.ne'
  have hzP : Qn % P < P := Int.emod_lt_of_pos _ hP'
  have hzt := e4_lift hP' hz0 hzP hσ1 hσP hj0 hjP hzj
  -- the cube digit at `k₀ + 2n`
  have hdig := e4_cubeG (h := h) hP.pos (k₀ + 2 * n)
  have hG := e4_cube hP.pos hY k₀ C₀ ρ σ n
  have hQ' : 2 * (h : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2) + a * n + C₀ = Qn := by
    rw [hQn, e4_Q, e4_Cshift]; ring
  rw [hQ'] at hG
  have hεn : -(H : ℤ) ≤ ε * n ∧ ε * n ≤ H := by
    obtain ⟨h1, h2⟩ := abs_lt.mp hn
    rcases hε with rfl | rfl <;> constructor <;> linarith
  have hδn : |δ₀ + 8 * P * ε * n| ≤ 2 * (P : ℤ) ^ 2 := by
    have e1 : 8 * (P : ℤ) * ε * n = 8 * P * (ε * n) := by ring
    have h1 : |8 * (P : ℤ) * (ε * n)| ≤ 8 * P * H := by
      rw [abs_mul, abs_of_pos (by positivity : (0 : ℤ) < 8 * P)]
      exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨hεn.1, hεn.2⟩) (by positivity)
    rw [e1]
    have := abs_add_le δ₀ (8 * (P : ℤ) * (ε * n))
    linarith
  have hr1 : 4 * (P : ℤ) ^ 2 ≤ 8 * (P : ℤ) ^ 2 * (σ + j - σ) + 4 * P * (δ₀ + 8 * P * ε * n) := by
    have key : 8 * (P : ℤ) ^ 2 * (σ + j - σ) + 4 * P * (δ₀ + 8 * P * ε * n) - 4 * (P : ℤ) ^ 2 =
        4 * P * (2 * P * j - (P + 8 * P * H - δ₀)) + 32 * (P : ℤ) ^ 2 * (H + ε * n) := by ring
    have t1 : 0 ≤ 4 * (P : ℤ) * (2 * P * j - (P + 8 * P * H - δ₀)) :=
      mul_nonneg (by positivity) (sub_nonneg.mpr ha1)
    have t2 : 0 ≤ 32 * (P : ℤ) ^ 2 * (H + ε * n) := mul_nonneg (by positivity) (by linarith [hεn.1])
    linarith
  have hr2 : 8 * (P : ℤ) ^ 2 * (σ + j - σ) + 4 * P * (δ₀ + 8 * P * ε * n) ≤ 8 * (P : ℤ) ^ 3 - 12 * (P : ℤ) ^ 2 := by
    have key : 8 * (P : ℤ) ^ 3 - 12 * (P : ℤ) ^ 2 - (8 * (P : ℤ) ^ 2 * (σ + j - σ) + 4 * P * (δ₀ + 8 * P * ε * n)) =
        4 * P * (2 * (P : ℤ) ^ 2 - 3 * P - δ₀ - 8 * P * H - 2 * P * j) + 32 * (P : ℤ) ^ 2 * (H - ε * n) := by
      ring
    have t1 : 0 ≤ 4 * (P : ℤ) * (2 * (P : ℤ) ^ 2 - 3 * P - δ₀ - 8 * P * H - 2 * P * j) :=
      mul_nonneg (by positivity) (by linarith)
    have t2 : 0 ≤ 32 * (P : ℤ) ^ 2 * (H - ε * n) := mul_nonneg (by positivity) (by linarith [hεn.2])
    linarith
  have hround := e4_round (P := P) (Qv := Qn) (ρ := ρ) (σ := σ) (δ := δ₀ + 8 * P * ε * n)
    (zt := σ + j) (G := 16 * (P : ℤ) ^ 2 * (h : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1) / 2) +
      4 * P * (h : ℤ) ^ 3 * (k₀ + 2 * n) + (h : ℤ) ^ 3)
    hP' (by rw [hG, hδ₀, e4_d0] <;> ring) hρ0 hρ4 hσ1 hσP hz2 hz3 hδn hzt.symm hr1 hr2
  -- the square digit at `p` is the same
  have hmod : (c + p * s) % P = Qn % P := by
    have : (P : ℤ) ∣ Qn - (c + p * s) := by
      have := Int.dvd_of_emod_eq_zero hcond
      convert this using 1; rw [hQn, e4_Q]; ring
    exact (Int.modEq_iff_dvd.mpr this)
  have hne := hW.disjoint p (k₀ + 2 * n) (hp p hpp).1 (hp p hpp).2 (hk n hn).1 (hk n hn).2
  apply hne
  rw [hdig, hround, hsq p, hmod]

/-! ## Scalar inequalities (exact, with `√P ≥ 2000`) -/

lemma e4_sqrt {P : ℕ} (hP : 4000000 ≤ P) : 2000 ≤ √(P : ℝ) ∧ √(P : ℝ) ^ 2 = P := by
  have hp : (4000000 : ℝ) ≤ P := by exact_mod_cast hP
  refine ⟨Real.le_sqrt_of_sq_le (by nlinarith), Real.sq_sqrt (by positivity)⟩

lemma e4_num_sp {P H S : ℕ} (hP : 4000000 ≤ P) (hH : 40 * H ≤ P ∧ P < 40 * H + 40)
    (hS : 20 * S ≤ P ∧ P < 20 * S + 20) :
    (√(P : ℝ) + 8) * H * S * P < ((H : ℝ) ^ 2 / P) * (S ^ 2 * P) := by
  obtain ⟨hu, hu2⟩ := e4_sqrt hP
  set u := √(P : ℝ)
  have hHl : P ≤ 41 * H := by omega
  have hSl : P ≤ 21 * S := by omega
  have hp : (4000000 : ℝ) ≤ P := by exact_mod_cast hP
  have hH' : (P : ℝ) ≤ 41 * H := by exact_mod_cast hHl
  have hS' : (P : ℝ) ≤ 21 * S := by exact_mod_cast hSl
  have hH0 : (0 : ℝ) < H := by exact_mod_cast (show 0 < H by omega)
  have hS0 : (0 : ℝ) < S := by exact_mod_cast (show 0 < S by omega)
  have hp0 : (0 : ℝ) < P := by linarith
  have e : ((H : ℝ) ^ 2 / P) * (S ^ 2 * P) = (H * S) * (H * S) := by field_simp
  rw [e]
  have h1 : 861 * (u + 8) < u ^ 2 := by nlinarith
  have h2 : (P : ℝ) * P ≤ 861 * (H * S) := by
    have := mul_le_mul hH' hS' hp0.le (by positivity)
    nlinarith
  have h3 : 861 * ((u + 8) * P) < (P : ℝ) * P := by
    rw [← hu2] at *; nlinarith
  have h4 : (u + 8) * P < H * S := by nlinarith
  have hHS : 0 < (H : ℝ) * S := by positivity
  calc (u + 8) * H * S * P = ((u + 8) * P) * (H * S) := by ring
    _ < (H * S) * (H * S) := mul_lt_mul_of_pos_right h4 hHS

lemma e4_num_gen {P H S R : ℕ} (hP : 4000000 ≤ P) (hH : 40 * H ≤ P ∧ P < 40 * H + 40)
    (hS : 4 * S ≤ P ∧ P < 4 * S + 4) (hR : 7 * R ≤ P ∧ P < 7 * R + 7) :
    (√(P : ℝ) + 8) * H * S * R < ((H : ℝ) ^ 2 / P) *
      ((R : ℝ) ^ 2 * S ^ 2 / P - (P : ℝ) ^ 2 * S / 6724 - (P : ℝ) ^ 2 * R / 14884) := by
  obtain ⟨hu, hu2⟩ := e4_sqrt hP
  set u := √(P : ℝ)
  have hHl : P ≤ 41 * H := by omega
  have hSl : 2499 * P ≤ 10000 * S := by omega
  have hRl : 1428 * P ≤ 10000 * R := by omega
  have hp : (4000000 : ℝ) ≤ P := by exact_mod_cast hP
  have hp0 : (0 : ℝ) < P := by linarith
  set p : ℝ := (P : ℝ) with hpdef
  have hH' : p ≤ 41 * H := by rw [hpdef]; exact_mod_cast hHl
  have hS' : 2499 * p ≤ 10000 * S := by rw [hpdef]; exact_mod_cast hSl
  have hR' : 1428 * p ≤ 10000 * R := by rw [hpdef]; exact_mod_cast hRl
  have hSu : 4 * (S : ℝ) ≤ p := by rw [hpdef]; exact_mod_cast hS.1
  have hRu : 7 * (R : ℝ) ≤ p := by rw [hpdef]; exact_mod_cast hR.1
  have hH0 : (0 : ℝ) < H := by exact_mod_cast (show 0 < H by omega)
  have hS0 : (0 : ℝ) ≤ S := Nat.cast_nonneg _
  have hR0 : (0 : ℝ) ≤ R := Nat.cast_nonneg _
  -- the bracket
  have hRS : (1428 * 2499 : ℝ) * (p * p) ≤ 10 ^ 8 * (R * S) := by
    have := mul_le_mul hR' hS' (by positivity) (by positivity)
    nlinarith
  have hRS2 : ((1428 * 2499 : ℝ) * (p * p)) ^ 2 ≤ (10 ^ 8 * (R * S)) ^ 2 :=
    pow_le_pow_left₀ (by positivity) hRS 2
  have hB1 : (1428 * 2499 : ℝ) ^ 2 / 10 ^ 16 * p ^ 3 ≤ (R : ℝ) ^ 2 * S ^ 2 / p := by
    rw [le_div_iff₀ hp0]; nlinarith
  have hB2 : (p : ℝ) ^ 2 * S / 6724 ≤ p ^ 3 / 26896 := by
    rw [div_le_div_iff₀ (by norm_num) (by norm_num)]; nlinarith [sq_nonneg p]
  have hB3 : (p : ℝ) ^ 2 * R / 14884 ≤ p ^ 3 / 104188 := by
    rw [div_le_div_iff₀ (by norm_num) (by norm_num)]; nlinarith [sq_nonneg p]
  have hBk : 12266 / 10 ^ 7 * p ^ 3 ≤ (R : ℝ) ^ 2 * S ^ 2 / p - p ^ 2 * S / 6724 - p ^ 2 * R / 14884 := by
    have : (12266 / 10 ^ 7 : ℝ) ≤ (1428 * 2499 : ℝ) ^ 2 / 10 ^ 16 - 1 / 26896 - 1 / 104188 := by norm_num
    nlinarith [pow_pos hp0 3]
  -- the comparison
  have hSR : (S : ℝ) * R ≤ p * p / 28 := by nlinarith
  have hfin : (u + 8) * (p * p / 28) < (1 / 41) * (12266 / 10 ^ 7 * p ^ 3) := by
    rw [← hu2]
    have hq : (u + 8) * 41 * 10 ^ 7 < 28 * 12266 * u ^ 2 := by nlinarith
    have h4 : 0 < u ^ 4 := by positivity
    have h5 := mul_lt_mul_of_pos_right hq h4
    have e1 : (u + 8) * (u ^ 2 * u ^ 2 / 28) = ((u + 8) * 41 * 10 ^ 7) * u ^ 4 / (28 * 41 * 10 ^ 7) := by ring
    have e2 : 1 / 41 * (12266 / 10 ^ 7 * (u ^ 2) ^ 3) = (28 * 12266 * u ^ 2) * u ^ 4 / (28 * 41 * 10 ^ 7) := by
      ring
    rw [e1, e2]
    exact div_lt_div_of_pos_right h5 (by norm_num)
  have hHp : (1 / 41 : ℝ) ≤ H / p := by rw [div_le_div_iff₀ (by norm_num) hp0]; linarith
  have hBk0 : 0 ≤ 12266 / 10 ^ 7 * p ^ 3 := by positivity
  calc (u + 8) * H * S * R = H * ((u + 8) * (S * R)) := by ring
    _ ≤ H * ((u + 8) * (p * p / 28)) := by gcongr
    _ < H * ((1 / 41) * (12266 / 10 ^ 7 * p ^ 3)) := by gcongr
    _ ≤ H * ((H / p) * ((R : ℝ) ^ 2 * S ^ 2 / p - p ^ 2 * S / 6724 - p ^ 2 * R / 14884)) := by
        gcongr
    _ = ((H : ℝ) ^ 2 / p) * ((R : ℝ) ^ 2 * S ^ 2 / p - p ^ 2 * S / 6724 - p ^ 2 * R / 14884) := by
        field_simp

/-! ## The main argument -/

lemma e4_s3 {P h : ℕ} {ε a : ℤ} (hε : ε = 1 ∨ ε = -1) (hY : (h : ℤ) ^ 3 = P * a + ε) :
    ((((h : ℤ) ^ 2 % P : ℤ)) : ZMod P) ^ 3 = 1 := by
  have e2 : (h : ZMod P) ^ 3 = (ε : ZMod P) := by
    have := congrArg (Int.cast : ℤ → ZMod P) hY
    push_cast at this
    rw [this, ZMod.natCast_self, zero_mul, zero_add]
  rw [ZMod.intCast_mod]
  push_cast
  rw [← pow_mul, show 2 * 3 = 3 * 2 by rfl, pow_mul, e2]
  rcases hε with rfl | rfl <;> norm_num

set_option maxHeartbeats 1600000 in
theorem e4_main {P h E : ℕ} {ε a : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hh1 : 1 ≤ h) (hh2 : h < 2 * P)
    (hε : ε = 1 ∨ ε = -1) (ha : Odd a) (hY : (h : ℤ) ^ 3 = P * a + ε) (hh : Even h)
    (hE : E = (P + 1) / 2 + 140)
    {εw A lo hi : ℤ} (hεw : εw = 1 ∨ εw = -1) (hW : Window (4 * P) (2 * h) E εw A lo hi)
    (hcube : ∀ k : ℤ, 2 ≤ εw * k → εw * k ≤ (E : ℤ) - 5 → lo ≤ k ∧ k ≤ hi) : False := by
  haveI : NeZero P := ⟨hP.ne_zero⟩
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have hPodd : P % 2 = 1 := by
    rcases hP.eq_two_or_odd with h2 | h2
    · omega
    · exact h2
  have hPh : ¬ P ∣ h := by
    rintro ⟨t, ht⟩
    have h1 : 0 < t := by
      rcases Nat.eq_zero_or_pos t with h0 | h0
      · subst h0; omega
      · exact h0
    have h2 : t < 2 := by
      by_contra hc; push_neg at hc
      have : P * 2 ≤ P * t := Nat.mul_le_mul_left P hc
      omega
    have : t = 1 := by omega
    subst this
    obtain ⟨k, hk⟩ := hh
    omega
  obtain ⟨c, ρ, σ, hρ0, hρ4, hσ1, hσP, hσs, hsq⟩ := e4_sq hP hPh hεw
  set s : ℤ := (h : ℤ) ^ 2 % P with hs_def
  have hs0' : 0 ≤ s := Int.emod_nonneg _ hP'.ne'
  have hsP : s < P := Int.emod_lt_of_pos _ hP'
  have hs1' : s ≠ 0 := by
    intro h0
    have h3 : (P : ℤ) ∣ (h : ℤ) ^ 2 := Int.dvd_of_emod_eq_zero h0
    have h4 : P ∣ h ^ 2 := by exact_mod_cast h3
    exact hPh (hP.dvd_of_dvd_pow h4)
  have hs0 : ¬ (P : ℤ) ∣ s := by
    intro hd
    exact hs1' (Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_of_nonneg hs0']; exact hsP))
  set H : ℕ := P / 40 with hHdef
  have hH40 : 40 * H ≤ P ∧ P < 40 * H + 40 := ⟨by omega, by omega⟩
  have hH1 : 1 ≤ H := by omega
  have hH2 : 2 * H < P := by omega
  obtain ⟨m', hm'⟩ : ∃ m' : ℤ, a * εw - 1 = 2 * m' := by
    obtain ⟨a', ha'⟩ := ha
    rcases hεw with rfl | rfl
    · exact ⟨a', by rw [ha']; ring⟩
    · exact ⟨-a' - 1, by rw [ha']; ring⟩
  set κ : ℤ := P * a + ε - 2 * (P : ℤ) ^ 2 * (ρ + 1) + 2 * P * σ with hκ
  have hδeq : ∀ k' C : ℤ, e4_d0 P a ε ρ σ (εw * k') (C + k' * m') =
      4 * (P : ℤ) ^ 2 * k' + 4 * P * (ε * εw) * k' + κ - 8 * (P : ℤ) ^ 2 * C := by
    intro k' C
    unfold e4_d0
    rw [hκ]
    linear_combination (4 * (P : ℤ) ^ 2 * k') * hm'
  have hηpm : ε * εw = 1 ∨ ε * εw = -1 := by
    rcases hε with rfl | rfl <;> rcases hεw with rfl | rfl <;> norm_num
  have hεw2 : εw * εw = 1 := by rcases hεw with rfl | rfl <;> norm_num
  have hkr : ∀ k' : ℤ, 2 * (H : ℤ) + 1 ≤ k' → k' ≤ (E : ℤ) - 5 - 2 * H → ∀ n : ℤ, |n| < H →
      lo ≤ εw * k' + 2 * n ∧ εw * k' + 2 * n ≤ hi := by
    intro k' h1 h2 n hn
    have e : εw * (εw * k' + 2 * n) = k' + 2 * (εw * n) := by linear_combination k' * hεw2
    have hb : -(H : ℤ) < εw * n ∧ εw * n < H := by
      obtain ⟨h3, h4⟩ := abs_lt.mp hn
      rcases hεw with rfl | rfl <;> constructor <;> linarith
    exact hcube _ (by rw [e]; omega) (by rw [e]; omega)
  have h100 : (100 : ℤ) ≤ P := by exact_mod_cast (show 100 ≤ P by omega)
  have hPH : 40 * ((P : ℤ) * H) ≤ (P : ℤ) ^ 2 := by
    have := mul_le_mul_of_nonneg_left (show (40 : ℤ) * H ≤ P by exact_mod_cast hH40.1) hP'.le
    nlinarith
  have hP595 : 1000 * (P : ℤ) ≤ (P : ℤ) ^ 2 := by nlinarith
  by_cases hs1 : s = 1
  · -- the special class: `h² ≡ 1`, so `h = P + ε`
    have hPz : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
    have hYd : (P : ℤ) ∣ (h : ℤ) ^ 3 - ε := ⟨a, by rw [hY]; ring⟩
    have hd : (P : ℤ) ∣ ((h : ℤ) - 1) * ((h : ℤ) + 1) := by
      have := Int.emod_add_mul_ediv ((h : ℤ) ^ 2) P
      rw [← hs_def, hs1] at this
      exact ⟨(h : ℤ) ^ 2 / P, by linear_combination (-1 : ℤ) * this⟩
    have hhP : (h : ℤ) = P + ε := by
      rcases hPz.dvd_or_dvd hd with ⟨t, ht⟩ | ⟨t, ht⟩
      · have hε1 : ε = 1 := by
          have h5 : (P : ℤ) ∣ 1 - ε := by
            have e : 1 - ε = ((h : ℤ) ^ 3 - ε) - ((h : ℤ) - 1) * ((h : ℤ) ^ 2 + h + 1) := by ring
            rw [e]; exact dvd_sub hYd (dvd_mul_of_dvd_left ⟨t, ht⟩ _)
          have := Int.eq_zero_of_abs_lt_dvd h5 (by rcases hε with rfl | rfl <;> norm_num <;> omega)
          omega
        have ht0 : 0 ≤ t := by
          by_contra hc; push_neg at hc
          have : (P : ℤ) * t ≤ P * (-1) := mul_le_mul_of_nonneg_left (by omega) hP'.le
          omega
        have ht1 : t ≤ 1 := by
          by_contra hc; push_neg at hc
          have : (P : ℤ) * 2 ≤ P * t := mul_le_mul_of_nonneg_left (by omega) hP'.le
          omega
        have : t = 0 ∨ t = 1 := by omega
        rcases this with rfl | rfl
        · exfalso; obtain ⟨k, hk⟩ := hh; omega
        · rw [hε1]; linarith
      · have hε1 : ε = -1 := by
          have h5 : (P : ℤ) ∣ -1 - ε := by
            have e : -1 - ε = ((h : ℤ) ^ 3 - ε) - ((h : ℤ) + 1) * ((h : ℤ) ^ 2 - h + 1) := by ring
            rw [e]; exact dvd_sub hYd (dvd_mul_of_dvd_left ⟨t, ht⟩ _)
          have := Int.eq_zero_of_abs_lt_dvd h5 (by rcases hε with rfl | rfl <;> norm_num <;> omega)
          omega
        have ht0 : 1 ≤ t := by
          by_contra hc; push_neg at hc
          have : (P : ℤ) * t ≤ P * 0 := mul_le_mul_of_nonneg_left (by omega) hP'.le
          omega
        have ht1 : t ≤ 2 := by
          by_contra hc; push_neg at hc
          have : (P : ℤ) * 3 ≤ P * t := mul_le_mul_of_nonneg_left (by omega) hP'.le
          omega
        have : t = 1 ∨ t = 2 := by omega
        rcases this with rfl | rfl
        · rw [hε1]; linarith
        · exfalso; obtain ⟨k, hk⟩ := hh; omega
    have hε2 : ε ^ 2 = 1 := by rcases hε with rfl | rfl <;> norm_num
    have hε3 : ε ^ 3 = ε := by rcases hε with rfl | rfl <;> norm_num
    have ha_eq : a = (P : ℤ) ^ 2 + 3 * ε * P + 3 := by
      have h6 : (P : ℤ) * a = (P : ℤ) * ((P : ℤ) ^ 2 + 3 * ε * P + 3) := by
        have h7 := hY
        rw [hhP] at h7
        linear_combination (-1 : ℤ) * h7 + 3 * (P : ℤ) * hε2 + hε3
      exact mul_left_cancel₀ hP'.ne' h6
    have hσ' : σ = 1 ∨ σ = P - 1 := by rw [hs1] at hσs; exact hσs
    obtain ⟨w, hw⟩ : ∃ w : ℤ, (P : ℤ) + 3 * ε = 2 * w :=
      ⟨((P : ℤ) + 3 * ε) / 2, by rcases hε with rfl | rfl <;> omega⟩
    obtain ⟨I₀, r₀, hκI, hr₀⟩ : ∃ I₀ r₀ : ℤ, κ = 2 * (P : ℤ) ^ 2 * I₀ + r₀ ∧ |r₀| ≤ 6 * P := by
      rcases hσ' with hσ1' | hσ2'
      · refine ⟨w - (ρ + 1), 5 * P + ε, ?_, ?_⟩
        · rw [hκ, ha_eq, hσ1']; linear_combination (P : ℤ) ^ 2 * hw
        · rw [abs_le]; rcases hε with rfl | rfl <;> constructor <;> linarith
      · refine ⟨w - ρ, P + ε, ?_, ?_⟩
        · rw [hκ, ha_eq, hσ2']; linear_combination (P : ℤ) ^ 2 * hw
        · rw [abs_le]; rcases hε with rfl | rfl <;> constructor <;> linarith
    set S : ℕ := P / 20 with hSdef
    have hS20 : 20 * S ≤ P ∧ P < 20 * S + 20 := ⟨by omega, by omega⟩
    have hkUe : (P : ℤ) - 2 * (((P : ℤ) - 1) / 2 - 2 * H) + 2 = 4 * H + 3 := by omega
    obtain ⟨k', C, hk1, hk2, hδc⟩ := e4_choice_sp (P := (P : ℤ)) (η := ε * εw) h100 hηpm I₀ r₀
      (2 * H + 1) (((P : ℤ) - 1) / 2 - 2 * H) hr₀ (by positivity) (by omega) (by omega)
      (8 * P * H + 8 * P) (le_of_eq (by ring)) (by rw [hkUe]; nlinarith)
    set k₀ := εw * k'
    set C₀ := C + k' * m'
    have hδ1 : |e4_d0 P a ε ρ σ k₀ C₀| ≤ 8 * P * H + 14 * P := by
      rw [hδeq, hκI]; linarith
    obtain ⟨j₀, p₀, hp1, hp2, hal, harc⟩ := e4_arc_sp (P := (P : ℤ)) (H := (H : ℤ)) (S := (S : ℤ))
      (δ₀ := e4_d0 P a ε ρ σ k₀ C₀) (σ := σ) (c := c) (pmin := A + S) (room := (E : ℤ) - 5 - 2 * S)
      hP' (by positivity) (by positivity) (by omega) hδ1 (by omega)
    refine e4_core hP hP4 hε hY hW hρ0 hρ4 hσ1 hσP hs0 hsq (H := H) (T₂ := S) (T₃ := P) hH1 hH2
      (by omega) (by omega) (by omega) le_rfl k₀ C₀ p₀ 0 (hkr k' (by omega) (by omega)) ?_ ?_ ?_ ?_
    · intro p hp
      obtain ⟨h1, h2⟩ := abs_lt.mp hp
      have hE5 : (2 * S : ℤ) ≤ (E : ℤ) - 5 := by omega
      exact ⟨by linarith, by linarith⟩
    · linarith
    · have hsum : ∑ p ∈ Icc (p₀ - S) (p₀ + S), x6_tri S p₀ p * e4_w3 P P 0 (c + p * s) =
          (S : ℝ) ^ 2 * P := by
        simp_rw [e4_w3_full]
        rw [← Finset.sum_mul, x6_sum_tri]
      rw [hsum]
      exact e4_num_sp hP4 hH40 hS20
    · intro n p hpp _ hcond
      obtain ⟨h1, h2⟩ := abs_lt.mp hpp
      refine ⟨j₀ + (p - p₀), harc _ (by omega) (by omega), ?_⟩
      have d1 := Int.dvd_of_emod_eq_zero hcond
      have d2 := Int.dvd_of_emod_eq_zero hal
      set Qn := e4_Q ((h : ℤ) ^ 3) a k₀ C₀ n
      have d3 : (P : ℤ) ∣ Qn - Qn % P := ⟨Qn / P, by have := Int.emod_add_mul_ediv Qn P; linarith⟩
      apply Int.emod_eq_zero_of_dvd
      rw [hs1] at d1
      have e : Qn % P - σ - (j₀ + (p - p₀)) = (Qn - c - p * 1) + (c + p₀ - σ - j₀) - (Qn - Qn % P) := by ring
      rw [e]
      exact dvd_sub (dvd_add d1 d2) d3
  · -- the general class
    set S : ℕ := P / 4 with hSdef
    set R : ℕ := P / 7 with hRdef
    have hS4 : 4 * S ≤ P ∧ P < 4 * S + 4 := ⟨by omega, by omega⟩
    have hR7 : 7 * R ≤ P ∧ P < 7 * R + 7 := ⟨by omega, by omega⟩
    obtain ⟨k', C, hk1, hk2, hδc⟩ := e4_choice (P := (P : ℤ)) (η := ε * εw) h100 hηpm κ
      (2 * H + 1) ((E : ℤ) - 5 - 2 * H) (by omega)
    set k₀ := εw * k'
    set C₀ := C + k' * m'
    have hδ5 : 5 * |e4_d0 P a ε ρ σ k₀ C₀| ≤ 6 * (P : ℤ) ^ 2 + 60 * P := by rw [hδeq]; exact hδc
    have hPR : 7 * ((P : ℤ) * R) ≤ (P : ℤ) ^ 2 := by
      have := mul_le_mul_of_nonneg_left (show (7 : ℤ) * R ≤ P by exact_mod_cast hR7.1) hP'.le
      nlinarith
    obtain ⟨j₀, hj₀⟩ := e4_arc_gen (P := (P : ℤ)) (H := (H : ℤ)) (R := (R : ℤ))
      (δ₀ := e4_d0 P a ε ρ σ k₀ C₀) hP' (by positivity) (by positivity) (by linarith) (by linarith)
    have hs3 : ((s : ℤ) : ZMod P) ^ 3 = 1 := e4_s3 hε hY
    have hs1z : ((s : ℤ) : ZMod P) ≠ 1 := by
      intro h1
      have h2 : ((s - 1 : ℤ) : ZMod P) = 0 := by push_cast; rw [h1]; ring
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h2
      have := Int.eq_zero_of_abs_lt_dvd h2 (by rw [abs_lt]; constructor <;> omega)
      exact hs1 (by omega)
    refine e4_core hP hP4 hε hY hW hρ0 hρ4 hσ1 hσP hs0 hsq (H := H) (T₂ := S) (T₃ := R) hH1 hH2
      (by omega) (by omega) (by omega) (by omega) k₀ C₀ (A + S) (σ + j₀)
      (hkr k' (by omega) (by omega)) ?_ ?_ ?_ ?_
    · intro p hp
      obtain ⟨h1, h2⟩ := abs_lt.mp hp
      have hE5 : (2 * S : ℤ) ≤ (E : ℤ) - 5 := by omega
      exact ⟨by linarith, by linarith⟩
    · linarith
    · have hm := e4_mass hP (by omega) (S := S) (R := R) (by omega) (by omega) (A + S) (σ + j₀) c s hs3 hs1z
      have hn := e4_num_gen hP4 hH40 hS4 hR7
      exact lt_of_lt_of_le hn (mul_le_mul_of_nonneg_left hm (by positivity))
    · intro n p _ hw _
      obtain ⟨y', hy1, hy2⟩ := e4_w3_pos hw
      obtain ⟨h1, h2⟩ := abs_lt.mp hy2
      refine ⟨y' - σ, hj₀ _ (by omega) (by omega), ?_⟩
      set Qn := e4_Q ((h : ℤ) ^ 3) a k₀ C₀ n
      have d1 := Int.dvd_of_emod_eq_zero hy1
      have d3 : (P : ℤ) ∣ Qn - Qn % P := ⟨Qn / P, by have := Int.emod_add_mul_ediv Qn P; linarith⟩
      apply Int.emod_eq_zero_of_dvd
      have e : Qn % P - σ - (y' - σ) = -(y' - Qn) - (Qn - Qn % P) := by ring
      rw [e]
      exact dvd_sub (dvd_neg.mpr d1) d3

/-- E4 `even_last` (F §§2.3–2.4 with FB §1; XII7 Lemma R): the last class collides (frozen statement) -/
theorem even_last {P x : ℕ} {ε a : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hev : Even x) (hend : JGe (4 * P + 1) x (Eeven P) ∨ KGe (4 * P + 1) x (Eeven P))
    (hε : ε = 1 ∨ ε = -1) (ha : Odd a) (hY : ((x / 2 : ℕ) : ℤ) ^ 3 = P * a + ε) (hh : Even (x / 2)) : False := by
  obtain ⟨h, rfl⟩ : ∃ h, x = 2 * h := ⟨x / 2, (Nat.two_mul_div_two_of_even hev).symm⟩
  rw [Nat.mul_div_cancel_left h (by norm_num)] at hY hh
  have hE : Eeven P = (P + 1) / 2 + 140 := rfl
  rcases hend with hJ | hK
  · refine e4_main hP hP4 (by omega) (by omega) hε ha hY hh hE (Or.inr rfl)
      (Lumen.Address.low (by omega) hx1 hxm hJ) (fun k h1 h2 => ?_)
    constructor <;> omega
  · refine e4_main hP hP4 (by omega) (by omega) hε ha hY hh hE (Or.inl rfl)
      (Lumen.Address.high (by omega) hx1 hxm (by rw [hE]; omega) hK) (fun k h1 h2 => ?_)
    constructor <;> omega

end F12S.R10
