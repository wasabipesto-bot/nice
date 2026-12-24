import R10O2CaseId
import R10X5bPar

/-!
# Round 10, leg L13: O2 `odd_caseI` (FB §§3, 4; F §3.2) (`R10O2CaseI`)

Case I (`qX = 2PA + τ`, `q ∈ {1,3,5,7}`) is impossible for an odd digit with an end `≥ Eodd P`. The window,
`T = ⌊(E − 5)/2⌋`, the centres and `P ∤ x` are as in D's O1 (`odd_class_of`). With `s = [x²]ₘ`:
* `|s|ₘ ≥ 100`: X1 with the weights `w_T·sin²(πℓ_a/m)`. `V(0) ≥ (1 − D_T(s/m))/2 ≥ .4963`. At `P ∤ h`:
  `|U| ≤ γ(h)√m/T` and X4, X5b with `L = 1.14` (part a): cost `≤ .4866·(2b√m/T²)`. At `h = ±jP`: `|U(jP)| ≤ .708`,
  `|V(jP)| ≤ 1.13·72.34/B² + .0101` by the separation (`B = 100` for `q = 1`, `35` for `q ≥ 3`), and
  `|U| ≤ 10⁻⁶` where `θ ≥ .07`. Totals `.2127` (q = 1) and `.2406` (q ≥ 3) against `V(0)/2 ≥ .2481`.
* `|s|ₘ < 100`: X2b's median weights; `|V(jP)| ≤ |Q(jP)| ≤ 1/100` (part d); `.357 + 3.51·.00708 < .5`.
Every input is DONE and imported: X0 (`sq_prog`), X1 (`cert1`), X2b (`median_struct`), X3 (`lemma8`),
X4 (`R10X4Sq`), X5b (`sq_mass_par`), D's `R10O1Class` helpers.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address WeylTop

lemma o2_round_dist (y m : ℤ) (hm : 0 < m) (B : ℝ) (hB : ∀ N : ℤ, B ≤ |((y - N * m : ℤ) : ℝ)|) :
    B / m ≤ |(y : ℝ) / m - round ((y : ℝ) / m)| := by
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm
  have e : (y : ℝ) / m - round ((y : ℝ) / m) = ((y - round ((y : ℝ) / m) * m : ℤ) : ℝ) / m := by
    push_cast; field_simp
  rw [e, abs_div, abs_of_pos hmR]
  exact div_le_div_of_nonneg_right (hB _) hmR.le

lemma o2_F_le_one (t : ℝ) : Fmin t ≤ 1 := by
  unfold Fmin
  split_ifs
  · have := Real.sin_le_one (π * |t|)
    have h1 : Real.sin (π * |t|) / π ≤ 1 := by
      rw [div_le_one Real.pi_pos]; linarith [Real.pi_gt_three]
    have := abs_nonneg t
    linarith
  · norm_num

/-- the separated frequencies: `D_T((jP − i)s/m) ≤ 72.34/B²` for `|i| ≤ 5` -/
lemma o2_sep_DT {P x T q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hod : ¬ Even x)
    (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hτ : Odd τ) (hτ1 : |τ| ≤ 121)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) (hT : 1 ≤ T) (hTb : 10 * (4 * P + 1) ≤ 267 * T)
    (B : ℕ) (hB1 : 1 ≤ B) (hB : B ≤ 100) (hBq : (q : ℤ) ^ 2 * ((B : ℤ) - 1) ^ 3 + 125 * 14641 < P)
    (n : ℤ) (hn1 : 1 ≤ n) (hn7 : n ≤ 7) (hn4 : n ≠ 4) (i : ℤ) (hi : |i| ≤ 5) :
    DT T ((((n * (P : ℤ) : ℤ) : ℝ) - i) * ((x ^ 2 % (4 * P) : ℕ) : ℝ) / ((4 * P : ℕ) : ℝ)) ≤
      7234 / 100 / (B : ℝ) ^ 2 := by
  have hsx0 : (((x ^ 2 % (4 * P) : ℕ) : ℤ)) ≡ (x : ℤ) ^ 2 [ZMOD ((4 * P : ℕ) : ℤ)] := by
    push_cast; exact Int.mod_modEq _ _
  set sN : ℕ := x ^ 2 % (4 * P) with hsN
  set m : ℤ := ((4 * P : ℕ) : ℤ) with hmdef
  have hm : m = 4 * P := by rw [hmdef]; push_cast; ring
  have hm0 : 0 < m := by rw [hm]; omega
  set s : ℤ := (sN : ℤ) with hsdef
  have hsx : s ≡ (x : ℤ) ^ 2 [ZMOD m] := hsx0
  set y : ℤ := (n * P - i) * s with hy
  have hfar : ∀ N : ℤ, (B : ℝ) ≤ |((y - N * m : ℤ) : ℝ)| := by
    intro N
    by_contra hc
    push_neg at hc
    have hc' : |y - N * m| < B := by exact_mod_cast hc
    set ν := -(y - N * m) with hν
    have hνmod : ν ≡ (i - n * P) * (x : ℤ) ^ 2 [ZMOD (4 * P)] := by
      have h1 : ν ≡ (i - n * P) * s [ZMOD m] := Int.modEq_iff_dvd.mpr ⟨-N, by rw [hν, hy]; ring⟩
      have h2 := h1.trans ((Int.ModEq.refl (i - n * P)).mul hsx)
      rwa [hm] at h2
    have hνB : |ν| ≤ (B : ℤ) - 1 := by rw [hν, abs_neg]; omega
    apply o2_sep hP hP4 hod hq hτ hτ1 hrel n hn1 hn7 hn4 i hi ν hνmod
    have h3 : |ν| ^ 3 ≤ ((B : ℤ) - 1) ^ 3 := pow_le_pow_left₀ (abs_nonneg ν) hνB 3
    have hq0 : (0 : ℤ) ≤ (q : ℤ) ^ 2 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h3 hq0]
  have hd := o2_round_dist y m hm0 B hfar
  have e : (((n * (P : ℤ) : ℤ) : ℝ) - i) * ((x ^ 2 % (4 * P) : ℕ) : ℝ) / ((4 * P : ℕ) : ℝ) = (y : ℝ) / m := by
    rw [hy, hsdef, hmdef]; push_cast; ring
  rw [e]
  have hmR : ((m : ℤ) : ℝ) = ((4 * P : ℕ) : ℝ) := by rw [hmdef]; push_cast; ring
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hBR : (B : ℝ) ≤ 100 := by exact_mod_cast hB
  have hB1R : (1 : ℝ) ≤ B := by exact_mod_cast hB1
  rw [hmR] at hd ⊢
  have hδ1 : (B : ℝ) / ((4 * P : ℕ) : ℝ) ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]; push_cast; linarith
  refine (o2_DT_far T hT _ _ (by positivity) hδ1 hd).trans ?_
  exact o2_Dnum hP4 hTb (B : ℝ) hB1R hBR

lemma o2_P_le {n₂ : ℕ} (hn : 1 ≤ n₂) (I : Finset ℕ) (hI : I.card = n₂) (f : ℕ → ℝ) :
    ‖(1 / (n₂ : ℂ)) * ∑ i ∈ I, eX (f i)‖ ≤ 1 := by
  rw [norm_mul, norm_div, norm_one, Complex.norm_natCast]
  have h : ‖∑ i ∈ I, eX (f i)‖ ≤ n₂ := by
    refine (norm_sum_le _ _).trans ?_
    simp only [x4_eX, norm_ee, sum_const, nsmul_eq_mul, mul_one, hI, le_refl]
  have hn' : (0 : ℝ) < n₂ := by exact_mod_cast hn
  rw [one_div_mul_eq_div, div_le_one hn']
  exact h

lemma o2_farN (s m N : ℤ) (hs : 100 ≤ s) (hs2 : s + 100 ≤ m) : (100 : ℝ) ≤ |((s - N * m : ℤ) : ℝ)| := by
  have : (100 : ℤ) ≤ |s - N * m| := by
    rcases le_or_gt N 0 with hN | hN
    · rw [abs_of_nonneg (by nlinarith)]; nlinarith
    · rw [abs_of_neg (by nlinarith)]; nlinarith
  exact_mod_cast this

lemma o2_hy (P : ℕ) (hP4 : 4000000 ≤ P) (n : ℤ) (hn1 : 1 ≤ n) (hn7 : n ≤ 7) :
    0 ≤ ((n * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) ∧
      ((n * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) ≤ 7 / 4 := by
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hn7R : (n : ℝ) ≤ 7 := by exact_mod_cast hn7
  constructor
  · push_cast; positivity
  · push_cast
    rw [div_le_iff₀ (by positivity)]; nlinarith

lemma o2_F_mul_le (t c : ℝ) (hc : 0 ≤ c) : Fmin t * c ≤ c := by
  nlinarith [o2_F_le_one t, o1_F_nonneg t]

lemma o2_b3 {P : ℕ} (hP4 : 4000000 ≤ P) : 8 / (((4 * P : ℕ) : ℝ) + 1) ^ 3 ≤ 1 / 1000000 := by
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  push_cast
  nlinarith [pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1000) (show (1000 : ℝ) ≤ 4 * P + 1 by linarith) 3]

lemma o2_isqrt2 : (1 : ℝ) / √2 ≤ 70711 / 100000 := by
  have : (141421 / 100000 : ℝ) ≤ √2 := by
    rw [show (141421 / 100000 : ℝ) = √((141421 / 100000) ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt (by norm_num)
  rw [div_le_iff₀ (by positivity)]; nlinarith

lemma o2_P1 (P T : ℕ) (hT : 1 ≤ T) :
    √((4 * P : ℕ) : ℝ) / T * ((1 + 1 / √2) / 2 * (114 / 100) * ((4 * P : ℕ) : ℝ) / T) ≤
      4866 / 10000 * (√((4 * P : ℕ) : ℝ) / T * (2 * (((4 * P : ℕ) : ℝ) + 1) / T)) := by
  have hs2 := o2_isqrt2
  have hk : (1 + 1 / √2) / 2 * (114 / 100) ≤ 4866 / 10000 * 2 := by linarith
  have hk0 : 0 ≤ (1 + 1 / √2) / 2 * (114 / 100) := by positivity
  have ha0 : 0 ≤ √((4 * P : ℕ) : ℝ) / T := by positivity
  have hX : ((4 * P : ℕ) : ℝ) / T ≤ (((4 * P : ℕ) : ℝ) + 1) / T := by gcongr; linarith
  have hX0 : 0 ≤ ((4 * P : ℕ) : ℝ) / T := by positivity
  calc √((4 * P : ℕ) : ℝ) / T * ((1 + 1 / √2) / 2 * (114 / 100) * ((4 * P : ℕ) : ℝ) / T)
      = √((4 * P : ℕ) : ℝ) / T * ((1 + 1 / √2) / 2 * (114 / 100)) * (((4 * P : ℕ) : ℝ) / T) := by ring
    _ ≤ √((4 * P : ℕ) : ℝ) / T * (4866 / 10000 * 2) * ((((4 * P : ℕ) : ℝ) + 1) / T) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hk ha0) hX hX0 (by positivity)
    _ = _ := by ring

lemma o2_jn (j : ℤ) (hj : j ∈ o1_J) : ∃ n : ℤ, 1 ≤ n ∧ n ≤ 7 ∧ (j = n ∨ j = -n) := by
  refine ⟨|j|, ?_, ?_, ?_⟩ <;>
  · simp only [o1_J, Finset.mem_insert, Finset.mem_singleton] at hj
    rcases hj with h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst h <;> norm_num

lemma o2_num_far (V0 D S1 S2 K e8 Y : ℝ) (hc : V0 / 2 ≤ S2 + S1 + e8) (hV0 : (1 - D) / 2 ≤ V0)
    (hD : D ≤ 7234 / 1000000) (hS1 : S1 ≤ 4866 / 10000 * K) (hK : K + e8 < 357 / 1000) (he8 : 0 ≤ e8)
    (he8' : e8 ≤ 1 / 1000000) (hS2 : S2 ≤ Y) (hY : Y ≤ 66960 / 1000000) : False := by
  linarith

lemma o2_num_near (S1 S2 K e8 Y : ℝ) (hc : 1 / 2 ≤ S2 + S1 + e8) (hS1 : S1 ≤ K) (hK : K + e8 < 357 / 1000)
    (hS2 : S2 ≤ Y) (hY : Y ≤ 25 / 1000) : False := by
  linarith

set_option maxHeartbeats 4000000 in
/-- the core: case I with a window -/
lemma o2_core {P x E T q : ℕ} {A τ ε Aw lo hi k₀ a₀ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 4 * P) (hod : ¬ Even x) (hε : ε = 1 ∨ ε = -1) (W : Window (4 * P) x E ε Aw lo hi)
    (hE9 : 9 ≤ E) (hT : 1 ≤ T) (hT20 : 3 * P ≤ 20 * T + 1560) (hTP : 20 * T ≤ 3 * P)
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (ha : Aw ≤ a₀ - T + 1) (ha' : a₀ + T - 1 ≤ Aw + E - 5)
    (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ)
    (hτ1 : |τ| ≤ 121) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) : False := by
  have hP0 := hP.pos
  have hm : 2 ≤ 4 * P := by omega
  have hPx : ¬ P ∣ x := by
    intro hPx
    have hg := W.g_bound (by omega)
    have hPg : P ∣ gN (4 * P) x := Nat.dvd_gcd (dvd_mul_left P 4) (dvd_pow hPx (by norm_num))
    have hg0 : 0 < gN (4 * P) x := Nat.gcd_pos_of_pos_left _ (by omega)
    have h1 := Nat.le_of_dvd hg0 hPg
    have h2 : P * (E - 4) ≤ 4 * P := le_trans (Nat.mul_le_mul_right _ h1) hg
    have h3 : 5 * P ≤ P * (E - 4) := by
      have : 5 ≤ E - 4 := by omega
      calc 5 * P = P * 5 := by ring
        _ ≤ P * (E - 4) := Nat.mul_le_mul_left P this
    omega
  have hT5 : 100000 ≤ T := by omega
  have hTb : 10 * (4 * P + 1) ≤ 267 * T := by omega
  have hTP' : T ≤ P := by omega
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  set s : ℕ := x ^ 2 % (4 * P) with hsdef
  have hxo : Odd x := Nat.not_even_iff_odd.mp hod
  have hcopx : Nat.Coprime x (4 * P) := by
    apply Nat.Coprime.mul_right
    · have : Nat.Coprime x 2 := (Nat.coprime_two_right).mpr hxo
      simpa using Nat.Coprime.pow_right 2 this
    · exact (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hP).mpr hPx))
  have hcop : Nat.Coprime s (4 * P) := by
    have h2 : Nat.Coprime (x ^ 2) (4 * P) := Nat.Coprime.pow_left 2 hcopx
    unfold Nat.Coprime at h2 ⊢
    rw [hsdef, ← Nat.gcd_rec, Nat.gcd_comm]
    exact h2
  have hsodd : (s : ℤ) % 2 = 1 := by
    have h1 : s % 2 = 1 := by
      rw [hsdef, Nat.mod_mod_of_dvd _ (⟨2 * P, by ring⟩ : 2 ∣ 4 * P)]
      exact Nat.odd_iff.mp (hxo.pow)
    exact_mod_cast h1
  have hs_lt : s < 4 * P := Nat.mod_lt _ (by omega)
  have hH : ∀ h ∈ (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      h ≠ 0 ∧ -2 * ((4 * P : ℕ) : ℤ) < h ∧ h < 2 * ((4 * P : ℕ) : ℤ) := by
    intro h hh
    rw [mem_filter, mem_Ioo] at hh
    exact ⟨hh.2, hh.1.1, hh.1.2⟩
  obtain ⟨hsc, -⟩ := o1_scalar hP4 hTb
  have hb3 : 0 ≤ 8 / (((4 * P : ℕ) : ℝ) + 1) ^ 3 := by positivity
  have hb3' := o2_b3 hP4
  have hK0 : 0 ≤ √((4 * P : ℕ) : ℝ) / T * (2 * (((4 * P : ℕ) : ℝ) + 1) / T) := by positivity
  have hjn : ∀ j ∈ o1_J, ∃ n : ℤ, 1 ≤ n ∧ n ≤ 7 ∧ (j = n ∨ j = -n) := o2_jn
  -- the norm of `U(jP)` and `V(jP)` only depend on `|j|`
  have hUsym : ∀ (n : ℤ) (h : ℤ), h = -(n * (P : ℤ)) → ‖Ucube (4 * P) x T k₀ h‖ = ‖Ucube (4 * P) x T k₀ (n * P)‖ := by
    intro n h hh; rw [hh, o1_U_norm_neg]
  by_cases hfar : 100 ≤ s ∧ s + 100 ≤ 4 * P
  · ------------------------------------------------------------------ the smooth weights
    set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
    set v : ℤ → ℝ := fun a => wT T (a - a₀) *
      Real.sin (π * ((((ℓ + a * (s : ℤ)) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) / ((4 * P : ℕ) : ℝ))) ^ 2 with hv
    have hv0 : ∀ a, 0 ≤ v a := fun a => mul_nonneg (x4_wT_nonneg _ _) (sq_nonneg _)
    have hSA : ∀ a ∈ S, Aw ≤ a ∧ a ≤ Aw + E - 5 := by
      intro a haS; rw [hS, Finset.mem_Icc] at haS; constructor <;> linarith [haS.1, haS.2]
    have hV1 : ∑ a ∈ S, v a ≤ 1 := by
      calc ∑ a ∈ S, v a ≤ ∑ a ∈ S, wT T (a - a₀) := by
            refine sum_le_sum (fun a _ => ?_)
            exact mul_le_of_le_one_right (x4_wT_nonneg _ _) (Real.sin_sq_le_one _)
        _ = 1 := o2_wsum T hT a₀
    have hc := cert1 hm W hT hlo hhi S hSA v hv0 hV1
    rw [← Finset.sum_filter_add_sum_filter_not ((Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter
      (fun h => h ≠ 0)) (fun h => (P : ℤ) ∣ h)] at hc
    -- `V(0)`
    have hV0 : (1 - DT T ((s : ℝ) / ((4 * P : ℕ) : ℝ))) / 2 ≤ ∑ a ∈ S, v a := o2_V0 (4 * P) (by omega) ℓ s T hT a₀
    have hDs : DT T ((s : ℝ) / ((4 * P : ℕ) : ℝ)) ≤ 7234 / 1000000 := by
      have hfarN : ∀ N : ℤ, (100 : ℝ) ≤ |(((s : ℤ) - N * ((4 * P : ℕ) : ℤ) : ℤ) : ℝ)| := fun N =>
        o2_farN (s : ℤ) ((4 * P : ℕ) : ℤ) N (by exact_mod_cast hfar.1) (by push_cast; exact_mod_cast hfar.2)
      have hd := o2_round_dist (s : ℤ) ((4 * P : ℕ) : ℤ) (by push_cast; omega) 100 hfarN
      have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
      push_cast at hd ⊢
      have hδ1 : (100 : ℝ) / (4 * P) ≤ 1 / 2 := by rw [div_le_iff₀ (by positivity)]; linarith
      refine (o2_DT_far T hT _ _ (by positivity) hδ1 hd).trans ?_
      have := o2_Dnum hP4 hTb 100 (by norm_num) le_rfl
      push_cast at this
      exact this.trans (by norm_num)
    -- `P ∤ h`
    have hX4 : ∀ h : ℤ, ‖Vsq (4 * P) x ε S v h‖ ≤ ∑' i : ℤ, ‖cSin2 ((i : ℝ) - h / (((4 * P : ℕ) : ℝ) + 1))‖ *
        DT T (((h : ℝ) - i) * s / ((4 * P : ℕ) : ℝ)) := fun h =>
      x4_weight_gen (by omega) hprog hT a₀ h (fun t => Real.sin (π * t) ^ 2) (by fun_prop) (by simp) (by simp)
        cSin2 (fun u => by
          rw [cSin2]
          exact intervalIntegral.integral_congr (fun t _ => by push_cast; ring))
        (x4_summ cSin2 x4_cSin2_bound)
    have hmass := sq_mass_par (m := 4 * P) hm ⟨2 * P, by ring⟩ hT (by omega) hcop cSin2 (114 / 100)
      (o2_hL (4 * P) (by omega))
    have h1 := o2_part1par hP hP4 hx1 hPx hT hTP' k₀ ε S v _ (fun h => tsum_nonneg (fun i =>
      mul_nonneg (norm_nonneg _) (x4_DT_nonneg _ _))) hX4 hmass _ hH
    -- `h = ±jP`
    have hVb : ∀ (B : ℕ), 1 ≤ B → B ≤ 100 → (q : ℤ) ^ 2 * ((B : ℤ) - 1) ^ 3 + 125 * 14641 < P →
        ∀ n : ℤ, 1 ≤ n → n ≤ 7 → n ≠ 4 →
        ‖Vsq (4 * P) x ε S v (n * P)‖ ≤ 113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + 101 / 10000 := by
      intro B hB1 hB hBq n hn1 hn7 hn4
      obtain ⟨hy0, hy1⟩ := o2_hy P hP4 n hn1 hn7
      exact o2_V_far (m := 4 * P) (by omega) hprog hT a₀ (n * P) hy0 hy1 _ (by positivity)
        (fun i hi => o2_sep_DT hP hP4 hod hq hτ hτ1 hrel hT hTb B hB1 hB hBq n hn1 hn7 hn4 i hi)
    have hUV : ∀ n : ℤ, 1 ≤ n → n ≤ 7 →
        ‖Ucube (4 * P) x T k₀ (n * P)‖ ≤ 1 ∧ (n ≠ 4 → ‖Ucube (4 * P) x T k₀ (n * P)‖ ≤ 708 / 1000) ∧
        ((n = 4 ∨ (q ≠ 1 ∧ ¬ (q : ℤ) ∣ n)) → ‖Ucube (4 * P) x T k₀ (n * P)‖ ≤ 1 / 1000000) := by
      intro n hn1 hn7
      obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = k := ⟨n.toNat, by omega⟩
      have hk1 : 1 ≤ k := by exact_mod_cast hn1
      have hk7 : k ≤ 7 := by exact_mod_cast hn7
      have e : ((k : ℤ) * P) = ((k * P : ℕ) : ℤ) := by push_cast; ring
      rw [e]
      refine ⟨?_, fun h4 => o2_U_big hP hx1 hod hT5 k₀ k hk1 hk7 (by exact_mod_cast h4), fun hact =>
        o2_U_tiny hP hP4 hx1 hod hT5 k₀ hq hA hco hτ1 hrel k hk1 hk7 ?_⟩
      · by_cases h4 : k = 4
        · exact (o2_U_tiny hP hP4 hx1 hod hT5 k₀ hq hA hco hτ1 hrel k hk1 hk7 (Or.inl h4)).trans (by norm_num)
        · exact (o2_U_big hP hx1 hod hT5 k₀ k hk1 hk7 h4).trans (by norm_num)
      · rcases hact with h | ⟨h1, h2⟩
        · left; exact_mod_cast h
        · right; exact ⟨h1, fun hd => h2 (Int.natCast_dvd_natCast.mpr hd)⟩
    have hVle1 : ∀ h : ℤ, ‖Vsq (4 * P) x ε S v h‖ ≤ 1 := fun h => (o1_V_le _ _ _ _ _ hv0 h).trans hV1
    rcases hq with hq1 | hq3
    · -- q = 1
      set βb : ℝ := 708 / 1000 * (113 / 100 * (7234 / 100 / ((100 : ℕ) : ℝ) ^ 2) + 101 / 10000) with hβb
      have h2 := o2_part2 (x := x) (T := T) hP4 k₀ ε S v (fun j => if j = 4 ∨ j = -4 then 1 / 1000000 else βb)
        (by
          intro j hj
          obtain ⟨n, hn1, hn7, hjn'⟩ := hjn j hj
          obtain ⟨hU1, hUb, hUt⟩ := hUV n hn1 hn7
          have hsym : ‖Ucube (4 * P) x T k₀ (j * P)‖ = ‖Ucube (4 * P) x T k₀ (n * P)‖ ∧
              ‖Vsq (4 * P) x ε S v (j * P)‖ = ‖Vsq (4 * P) x ε S v (n * P)‖ := by
            rcases hjn' with h | h <;> subst h
            · exact ⟨rfl, rfl⟩
            · rw [neg_mul, o1_U_norm_neg, o2_V_neg]; exact ⟨rfl, rfl⟩
          rw [hsym.1, hsym.2]
          by_cases h4 : n = 4
          · have hj4 : j = 4 ∨ j = -4 := by rcases hjn' with h | h <;> rw [h, h4] <;> simp
            rw [if_pos hj4]
            calc ‖Ucube (4 * P) x T k₀ (n * P)‖ * ‖Vsq (4 * P) x ε S v (n * P)‖ ≤ 1 / 1000000 * 1 :=
                  mul_le_mul (hUt (Or.inl h4)) (hVle1 _) (norm_nonneg _) (by norm_num)
              _ = _ := by ring
          · have hj4 : ¬ (j = 4 ∨ j = -4) := by
              rcases hjn' with h | h <;> rw [h] <;> omega
            rw [if_neg hj4]
            have hV := hVb 100 (by norm_num) le_rfl (by subst hq1; push_cast; omega) n hn1 hn7 h4
            exact mul_le_mul (hUb h4) hV (norm_nonneg _) (by norm_num))
        _ hH
      have hF := o2_Fsum1 hP4
      have esplit := Finset.sum_filter_add_sum_filter_not o1_J (fun j => j ≠ 4 ∧ j ≠ -4)
        (fun j : ℤ => Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j = 4 ∨ j = -4 then 1 / 1000000 else βb))
      have hset : o1_J.filter (fun j => ¬ (j ≠ 4 ∧ j ≠ -4)) = {-4, 4} := by decide
      rw [hset, Finset.sum_insert (by decide), Finset.sum_singleton] at esplit
      have hin : ∑ j ∈ o1_J.filter (fun j => j ≠ 4 ∧ j ≠ -4), Fmin (((j * (P : ℤ) : ℤ) : ℝ) /
          (((4 * P : ℕ) : ℝ) + 1)) * (if j = 4 ∨ j = -4 then 1 / 1000000 else βb) =
          βb * ∑ j ∈ o1_J.filter (fun j => j ≠ 4 ∧ j ≠ -4), Fmin (((j * (P : ℤ) : ℤ) : ℝ) /
          (((4 * P : ℕ) : ℝ) + 1)) := by
        rw [mul_sum]
        refine sum_congr rfl (fun j hj => ?_)
        rw [mem_filter] at hj
        rw [if_neg (by tauto)]; ring
      have hβb0 : 0 ≤ βb := by rw [hβb]; positivity
      have hFm4 := o2_F_le_one ((((-4) * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      have hF4 := o2_F_le_one ((((4) * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      simp only [show ((-4 : ℤ) = 4 ∨ (-4 : ℤ) = -4) by norm_num, show ((4 : ℤ) = 4 ∨ (4 : ℤ) = -4) by norm_num,
        if_true] at esplit
      have hβnum : βb ≤ 12939 / 1000000 := by rw [hβb]; norm_num
      have hprod := mul_le_mul hβnum hF (Finset.sum_nonneg (fun j _ => o1_F_nonneg _)) (by norm_num)
      have hx4 : ∀ j : ℤ, (j = 4 ∨ j = -4) → Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j = 4 ∨ j = -4 then 1 / 1000000 else βb) ≤ 1 / 1000000 := by
        intro j hj
        rw [if_pos hj]
        exact o2_F_mul_le _ _ (by norm_num)
      have hxa := hx4 (-4) (by norm_num)
      have hxb := hx4 4 (by norm_num)
      beta_reduce at esplit
      have hY : ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j = 4 ∨ j = -4 then 1 / 1000000 else βb) ≤ 38950 / 1000000 := by
        rw [← esplit, hin]; linarith
      exact o2_num_far _ _ _ _ _ _ _ hc hV0 hDs (h1.trans (o2_P1 P T hT))
        hsc hb3 hb3' h2 (hY.trans (by norm_num))

    · -- q ≥ 3
      have hq3' : q = 3 ∨ q = 5 ∨ q = 7 := hq3
      set βb : ℝ := 708 / 1000 * (113 / 100 * (7234 / 100 / ((35 : ℕ) : ℝ) ^ 2) + 101 / 10000) with hβb
      have hβb0 : 0 ≤ βb := by rw [hβb]; positivity
      have h2 := o2_part2 (x := x) (T := T) hP4 k₀ ε S v (fun j => if j ∈ o2_J3 then βb else 1 / 1000000)
        (by
          intro j hj
          obtain ⟨n, hn1, hn7, hjn'⟩ := hjn j hj
          obtain ⟨hU1, hUb, hUt⟩ := hUV n hn1 hn7
          have hsym : ‖Ucube (4 * P) x T k₀ (j * P)‖ = ‖Ucube (4 * P) x T k₀ (n * P)‖ ∧
              ‖Vsq (4 * P) x ε S v (j * P)‖ = ‖Vsq (4 * P) x ε S v (n * P)‖ := by
            rcases hjn' with h | h <;> subst h
            · exact ⟨rfl, rfl⟩
            · rw [neg_mul, o1_U_norm_neg, o2_V_neg]; exact ⟨rfl, rfl⟩
          rw [hsym.1, hsym.2]
          by_cases hJ3 : j ∈ o2_J3
          · rw [if_pos hJ3]
            have h4 : n ≠ 4 := by
              intro h4; rcases hjn' with h | h <;> rw [h, h4] at hJ3 <;> simp [o2_J3] at hJ3
            have hV := hVb 35 (by norm_num) (by norm_num)
              (by rcases hq3' with h | h | h <;> subst h <;> push_cast <;> omega) n hn1 hn7 h4
            exact mul_le_mul (hUb h4) hV (norm_nonneg _) (by norm_num)
          · rw [if_neg hJ3]
            have hact : n = 4 ∨ (q ≠ 1 ∧ ¬ (q : ℤ) ∣ n) := by
              have hn : n = 1 ∨ n = 2 ∨ n = 4 := by
                rcases hjn' with h | h <;> subst h <;> simp [o2_J3] at hJ3 <;> omega
              rcases hn with h | h | h
              · right; refine ⟨by omega, ?_⟩; subst h
                rcases hq3' with h' | h' | h' <;> subst h' <;> decide
              · right; refine ⟨by omega, ?_⟩; subst h
                rcases hq3' with h' | h' | h' <;> subst h' <;> decide
              · left; exact h
            calc ‖Ucube (4 * P) x T k₀ (n * P)‖ * ‖Vsq (4 * P) x ε S v (n * P)‖ ≤ 1 / 1000000 * 1 :=
                  mul_le_mul (hUt hact) (hVle1 _) (norm_nonneg _) (by norm_num)
              _ = _ := by ring)
        _ hH
      have hF := o2_Fsum3 hP4
      have esplit := Finset.sum_filter_add_sum_filter_not o1_J (fun j => j ∈ o2_J3)
        (fun j : ℤ => Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j ∈ o2_J3 then βb else 1 / 1000000))
      have hset1 : o1_J.filter (fun j => j ∈ o2_J3) = o2_J3 := by decide
      have hset2 : o1_J.filter (fun j => ¬ j ∈ o2_J3) = {-4, -2, -1, 1, 2, 4} := by decide
      rw [hset1, hset2] at esplit
      have hin : ∑ j ∈ o2_J3, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j ∈ o2_J3 then βb else 1 / 1000000) =
          βb * ∑ j ∈ o2_J3, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) := by
        rw [mul_sum]
        refine sum_congr rfl (fun j hj => ?_)
        rw [if_pos hj]; ring
      have hout : ∑ j ∈ ({-4, -2, -1, 1, 2, 4} : Finset ℤ), Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j ∈ o2_J3 then βb else 1 / 1000000) ≤ 6 / 1000000 := by
        calc _ ≤ ∑ j ∈ ({-4, -2, -1, 1, 2, 4} : Finset ℤ), (1 : ℝ) / 1000000 := by
              refine sum_le_sum (fun j hj => ?_)
              have hj' : j ∉ o2_J3 := by
                simp only [Finset.mem_insert, Finset.mem_singleton] at hj
                rcases hj with h | h | h | h | h | h <;> subst h <;> decide
              rw [if_neg hj']
              exact o2_F_mul_le _ _ (by norm_num)
          _ = 6 / 1000000 := by rw [sum_const]; simp; norm_num
      have hβnum : βb ≤ 54397 / 1000000 := by rw [hβb]; norm_num
      have hFβ : βb * ∑ j ∈ o2_J3, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤
          54397 / 1000000 * (123 / 100) :=
        mul_le_mul hβnum hF (Finset.sum_nonneg (fun j _ => o1_F_nonneg _)) (by norm_num)
      have hY : ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if j ∈ o2_J3 then βb else 1 / 1000000) ≤ 66960 / 1000000 := by
        rw [← esplit, hin]; linarith
      exact o2_num_far _ _ _ _ _ _ _ hc hV0 hDs (h1.trans (o2_P1 P T hT))
        hsc hb3 hb3' h2 hY
  · ------------------------------------------------------------------ the median weights
    have hnear : (s : ℤ) < 100 ∨ 4 * (P : ℤ) - 100 < s := by
      have : s < 100 ∨ 4 * P < s + 100 := by omega
      rcases this with h | h
      · left; exact_mod_cast h
      · right; have : (4 * P : ℤ) < s + 100 := by exact_mod_cast h
        linarith
    obtain ⟨I, J, θa, θb, top, hIc, hJc, hI, hJ, hv0, hV1, hmass, hVPQ⟩ :=
      median_struct hm hx1 hxm hε W hT ha ha' hprog
    set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
    have hSA : ∀ a ∈ S, Aw ≤ a ∧ a ≤ Aw + E - 5 := by
      intro a haS; rw [hS, Finset.mem_Icc] at haS; constructor <;> linarith [haS.1, haS.2]
    set v : ℤ → ℝ := fun a => (((I ×ˢ J).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) /
      (((T + 1) / 2 : ℕ) : ℝ) ^ 2 with hv
    have hv0' : ∀ a, 0 ≤ v a := hv0
    have hV1' : ∑ a ∈ S, v a = 1 := hV1
    have hmass' : ∑' h : ℤ, Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Vsq (4 * P) x ε S v h‖ ≤
        2 * (((4 * P : ℕ) : ℝ) + 1) / T := hmass
    have hc := cert1 hm W hT hlo hhi S hSA v hv0' hV1'.le
    rw [hV1'] at hc
    rw [← Finset.sum_filter_add_sum_filter_not _ (fun h => (P : ℤ) ∣ h)] at hc
    have h1 := o1_part1 hP hP4 hx1 hPx hT hTP' k₀ ε S v hmass' _ hH
    have hn2 : 1 ≤ (T + 1) / 2 := by omega
    have hVsmall : ∀ n : ℤ, 1 ≤ n → n ≤ 7 → n ≠ 4 → ‖Vsq (4 * P) x ε S v (n * P)‖ ≤ 1 / 100 := by
      intro n hn1 hn7 hn4
      rw [show ‖Vsq (4 * P) x ε S v (n * P)‖ = _ from hVPQ (n * P)]
      have hPf := o2_P_le hn2 I hIc (fun i => -((n * P : ℤ) : ℝ) *
        (((ℓ + (a₀ + i) * ((x ^ 2 % (4 * P) : ℕ) : ℤ)) % ((4 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
      have hQ := o2_Q_small hP4 hT5 hTP ((x ^ 2 % (4 * P) : ℕ) : ℤ) (by positivity)
        (by exact_mod_cast hs_lt) hsodd hnear θb top n (by omega)
      rw [hJ]
      calc _ ≤ 1 * (1 / 100) := mul_le_mul hPf hQ (norm_nonneg _) zero_le_one
        _ = 1 / 100 := by ring
    have h2 := o2_part2 (x := x) (T := T) hP4 k₀ ε S v (fun j => 708 / 100000)
      (by
        intro j hj
        obtain ⟨n, hn1, hn7, hjn'⟩ := hjn j hj
        have hsym : ‖Ucube (4 * P) x T k₀ (j * P)‖ = ‖Ucube (4 * P) x T k₀ (n * P)‖ ∧
            ‖Vsq (4 * P) x ε S v (j * P)‖ = ‖Vsq (4 * P) x ε S v (n * P)‖ := by
          rcases hjn' with h | h <;> subst h
          · exact ⟨rfl, rfl⟩
          · rw [neg_mul, o1_U_norm_neg, o2_V_neg]; exact ⟨rfl, rfl⟩
        rw [hsym.1, hsym.2]
        obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = k := ⟨n.toNat, by omega⟩
        have hk1 : 1 ≤ k := by exact_mod_cast hn1
        have hk7 : k ≤ 7 := by exact_mod_cast hn7
        have e : ((k : ℤ) * P) = ((k * P : ℕ) : ℤ) := by push_cast; ring
        by_cases h4 : k = 4
        · have hU := o2_U_tiny hP hP4 hx1 hod hT5 k₀ hq hA hco hτ1 hrel k hk1 hk7 (Or.inl h4)
          have hV : ‖Vsq (4 * P) x ε S v ((k : ℤ) * P)‖ ≤ 1 :=
            (o1_V_le _ _ _ _ _ hv0' _).trans (le_of_eq hV1')
          rw [e] at hV ⊢
          calc _ ≤ 1 / 1000000 * 1 := mul_le_mul hU hV (norm_nonneg _) (by norm_num)
            _ ≤ 708 / 100000 := by norm_num
        · have hU := o2_U_big hP hx1 hod hT5 k₀ k hk1 hk7 h4
          have hV := hVsmall k hn1 hn7 (by exact_mod_cast h4)
          rw [e] at hV ⊢
          calc _ ≤ 708 / 1000 * (1 / 100) := mul_le_mul hU hV (norm_nonneg _) (by norm_num)
            _ = 708 / 100000 := by norm_num)
      _ hH
    have hF := o1_Fsum hP4
    rw [← sum_mul] at h2
    have hY : 708 / 100000 * ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤ 25 / 1000 := by
      linarith
    rw [mul_comm] at hY
    exact o2_num_near _ _ _ _ _ hc h1 hsc h2 hY

/-- O2 `odd_caseI` (FB §§3, 4): case I is impossible -/
theorem odd_caseI {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hod : ¬ Even x) (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P))
    (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 121)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) : False := by
  have hE : Eodd P = (3 * P + 10 - 1) / 10 - 150 := rfl
  set E := Eodd P with hEdef
  have hE9 : 9 ≤ E := by omega
  have hT20 : 3 * P ≤ 20 * ((E - 5) / 2) + 1560 := by omega
  have hTP : 20 * ((E - 5) / 2) ≤ 3 * P := by omega
  have hT : 1 ≤ (E - 5) / 2 := by omega
  have hm : 2 ≤ 4 * P := by omega
  rcases hend with hJ | hK
  · have W := Lumen.Address.low hm hx1 hxm hJ
    exact o2_core hP hP4 hx1 hxm hod (Or.inr rfl) W hE9 hT hT20 hTP
      (k₀ := -(((E - 5) / 2 : ℕ) : ℤ)) (a₀ := (((E - 5) / 2 : ℕ) : ℤ) + 2)
      (by omega) (by omega) (by omega) (by omega) hq hA hco hτ hτ1 hrel
  · have W := Lumen.Address.high hm hx1 hxm (by omega) hK
    exact o2_core hP hP4 hx1 hxm hod (Or.inl rfl) W hE9 hT hT20 hTP
      (k₀ := (((E - 5) / 2 : ℕ) : ℤ) + 1) (a₀ := (((E - 5) / 2 : ℕ) : ℤ))
      (by omega) (by omega) (by omega) (by omega) hq hA hco hτ hτ1 hrel

end F12S.R10
