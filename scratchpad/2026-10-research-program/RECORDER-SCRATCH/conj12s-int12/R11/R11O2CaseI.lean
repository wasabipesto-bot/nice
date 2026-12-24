import R11O2d

/-!
# Round 11, leg L14 (`R11O2CaseI`): O2 `odd_caseI8` (EB §§1.1, 1.2): case I is impossible

Case I, `qX = 4PA + τ` (`q` odd `≤ 15`, `A` odd, `gcd(A, q) = 1`, `τ` odd, `|τ| ≤ 300`), for an odd digit with an
end `≥ E8 P`. Window, `T = ⌊(E − 5)/2⌋`, centres and `P ∤ x` as in O1 (`R11O1Class`). With `s = [x²]ₘ`,
`t = |τ|` and EB's table (`l14_rows`, `R11O2d`):
* `C(q, t) < .142` (above the rows, and every `q ≥ 9`): X2's median weights, `.357 + C + 10⁻⁶ < .5`;
* `(q, t)` in a row, `|s|ₘ ≥ 100`: X1 with the weights `w_T·sin²(πℓ_a/m)`, `V(0) ≥ (1 − D_T(s/m))/2`; at `P ∤ h`
  X4, X5b with round 10's `1.14` (cost `≤ .4866·(2b√m/T²)`); at `h = ±jP` the separation of the row
  (`|V(jP)| ≤ 1.13·72.34/B² + tails(J)`) and `|U(jP)| ≤ β_j`; the row closes (`l14_RowOK`);
* `(q, t)` in a row, `|s|ₘ < 100`: X2b's median weights, `|V(jP)| ≤ |Q(jP)| ≤ 1/1000` for `j ≠ 8`
  (`l14_Q_small`); `.357 + 7.508/1000 < .5`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness WeylTop

lemma l14_hy (P : ℕ) (hP2 : 2000000 ≤ P) (n : ℕ) (hn15 : n ≤ 15) :
    0 ≤ ((((n * P : ℕ) : ℤ)) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) ∧
      ((((n * P : ℕ) : ℤ)) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) ≤ 15 / 8 := by
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hn15R : (n : ℝ) ≤ 15 := by exact_mod_cast hn15
  constructor
  · positivity
  · push_cast
    rw [div_le_iff₀ (by positivity)]; nlinarith

lemma l14_wsum : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) = 7508 / 1000 := by
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num [wtab]

set_option maxHeartbeats 4000000 in
/-- the core: case I with a window -/
lemma l14_core {P x E T q : ℕ} {A τ ε Aw lo hi k₀ a₀ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x)
    (hxm : x < 8 * P) (hod : ¬ Even x) (hε : ε = 1 ∨ ε = -1) (W : Window (8 * P) x E ε Aw lo hi)
    (hE13 : 13 ≤ E) (hT : 1 ≤ T) (hT1 : 29968 * P ≤ 100000 * T) (hTb : 10 * (8 * P + 1) ≤ 267 * T)
    (hTP : T ≤ P) (hT3 : 10 * T ≤ 3 * P)
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (ha : Aw ≤ a₀ - T + 1) (ha' : a₀ + T - 1 ≤ Aw + E - 5)
    (hq : Odd q) (hq15 : q ≤ 15) (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ)
    (hτ1 : |τ| ≤ 300) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  have hP0 := hP.pos
  have hm : 2 ≤ 8 * P := by omega
  have hPx : ¬ P ∣ x := by
    intro hPx
    have hg := W.g_bound (by omega)
    have hPg : P ∣ gN (8 * P) x := Nat.dvd_gcd (dvd_mul_left P 8) (dvd_pow hPx (by norm_num))
    have hg0 : 0 < gN (8 * P) x := Nat.gcd_pos_of_pos_left _ (by omega)
    have h1 := Nat.le_of_dvd hg0 hPg
    have h2 : P * (E - 4) ≤ 8 * P := le_trans (Nat.mul_le_mul_right _ h1) hg
    have h3 : 9 * P ≤ P * (E - 4) := by
      have : 9 ≤ E - 4 := by omega
      calc 9 * P = P * 9 := by ring
        _ ≤ P * (E - 4) := Nat.mul_le_mul_left P this
    omega
  have hT5 : 500000 ≤ T := by omega
  -- `t = |τ|`
  have hτ0 : τ ≠ 0 := by rintro rfl; obtain ⟨k, hk⟩ := hτ; omega
  have htR : |(τ : ℝ)| = ((τ.natAbs : ℕ) : ℝ) := by
    have h1 : ((τ.natAbs : ℕ) : ℤ) = |τ| := Int.natCast_natAbs τ
    have h2 : (((τ.natAbs : ℕ) : ℤ) : ℝ) = ((|τ| : ℤ) : ℝ) := by rw [h1]
    rw [Int.cast_natCast] at h2
    rw [h2, Int.cast_abs]
  have htN : 1 ≤ τ.natAbs ∧ τ.natAbs % 2 = 1 ∧ τ.natAbs ≤ 300 := by
    obtain ⟨k, hk⟩ := hτ
    have hτ1' := abs_le.mp hτ1
    rcases Int.natAbs_eq τ with h | h <;> omega
  -- the cube averages at `jP`
  have hUj : ∀ n : ℕ, 1 ≤ n → n ≤ 15 →
      ‖Ucube (8 * P) x T k₀ ((n * P : ℕ) : ℤ)‖ ≤ l14_β q (τ.natAbs : ℕ) n := by
    intro n h1 h15
    unfold l14_β
    split_ifs with hact
    · rw [← htR]
      exact l14_U_act hP hP2 hx1 hod hT5 hTb k₀ hq hq15 hA hτ0 hτ1 hrel n h1 h15 hact.1 hact.2
    · have hin : n = 8 ∨ ¬ q ∣ n / Nat.gcd 8 n := by
        unfold l14_act at hact
        by_cases h8 : n = 8
        · exact Or.inl h8
        · exact Or.inr (fun hd => hact ⟨h8, hd⟩)
      exact l14_U_inact hP hP2 hx1 hod hT5 k₀ hq hq15 hA hco hτ1 hrel n h1 h15 hin
  have hU8 : ‖Ucube (8 * P) x T k₀ ((8 * P : ℕ) : ℤ)‖ ≤ 1 / 10000000 := by
    have := hUj 8 (by norm_num) (by norm_num)
    have hna : ¬ l14_act q 8 := fun h => h.1 rfl
    unfold l14_β at this; rw [if_neg hna] at this; exact this
  -- the square progression
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  set s : ℕ := x ^ 2 % (8 * P) with hsdef
  have hxo : Odd x := Nat.not_even_iff_odd.mp hod
  have hcopx : Nat.Coprime x (8 * P) := by
    apply Nat.Coprime.mul_right
    · have : Nat.Coprime x 2 := (Nat.coprime_two_right).mpr hxo
      simpa using Nat.Coprime.pow_right 3 this
    · exact (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hP).mpr hPx))
  have hcop : Nat.Coprime s (8 * P) := by
    have h2 : Nat.Coprime (x ^ 2) (8 * P) := Nat.Coprime.pow_left 2 hcopx
    unfold Nat.Coprime at h2 ⊢
    rw [hsdef, ← Nat.gcd_rec, Nat.gcd_comm]
    exact h2
  have hsodd : (s : ℤ) % 2 = 1 := by
    have h1 : s % 2 = 1 := by
      rw [hsdef, Nat.mod_mod_of_dvd _ (⟨4 * P, by ring⟩ : 2 ∣ 8 * P)]
      exact Nat.odd_iff.mp (hxo.pow)
    exact_mod_cast h1
  have hs_lt : s < 8 * P := Nat.mod_lt _ (by omega)
  have hH : ∀ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      h ≠ 0 ∧ -2 * ((8 * P : ℕ) : ℤ) < h ∧ h < 2 * ((8 * P : ℕ) : ℤ) := by
    intro h hh
    rw [mem_filter, mem_Ioo] at hh
    exact ⟨hh.2, hh.1.1, hh.1.2⟩
  obtain ⟨hsc, -⟩ := l13_scalar hP2 hTb
  have hb3 : 0 ≤ 8 / (((8 * P : ℕ) : ℝ) + 1) ^ 3 := by positivity
  have hb3' := l14_b3 hP2
  have hK0 : 0 ≤ √((8 * P : ℕ) : ℝ) / T * (2 * (((8 * P : ℕ) : ℝ) + 1) / T) := by positivity
  have hw := l14_wsum
  rcases l14_rows (q := q) (tN := τ.natAbs) hq hq15 htN.1 htN.2.1 with hmedC | ⟨J, tm, B, C, hrow, hCle⟩
  · ------------------------------------------------------------------ the median bound suffices
    obtain ⟨S, v, hSs, hv, hV1, hmass⟩ := median_mass hm hx1 hxm hε W hT ha ha'
    have hS : ∀ a ∈ S, Aw ≤ a ∧ a ≤ Aw + E - 5 := fun a h =>
      ⟨by linarith [(hSs a h).1], by linarith [(hSs a h).2]⟩
    have hc := cert1 hm W hT hlo hhi S hS v hv hV1.le
    rw [hV1] at hc
    rw [← Finset.sum_filter_add_sum_filter_not _ (fun h => (P : ℤ) ∣ h)] at hc
    have h1 := l13_part1 hP hP2 hx1 hPx hT hTP k₀ ε S v hmass _ hH
    have h2 := l14_part2 (x := x) (T := T) hP2 k₀ ε S v (l14_β q (τ.natAbs : ℕ)) (l14_β_nonneg q _)
      (fun n hn1 hn15 => by
        have hV : ‖Vsq (8 * P) x ε S v ((n * P : ℕ) : ℤ)‖ ≤ 1 := (o1_V_le _ _ _ _ _ hv _).trans (le_of_eq hV1)
        calc _ ≤ l14_β q (τ.natAbs : ℕ) n * 1 :=
              mul_le_mul (hUj n hn1 hn15) hV (norm_nonneg _) (l14_β_nonneg q _ n)
          _ = _ := mul_one _) _ hH
    linarith
  · obtain ⟨hJ4, hJ6, htm, hB1, hB100, hsize, hC0, hclose⟩ := hrow
    have hτm : |τ| ≤ (tm : ℤ) := by
      have : ((τ.natAbs : ℕ) : ℤ) = |τ| := Int.natCast_natAbs τ
      rw [← this]; exact_mod_cast htm
    have hsize' : (q : ℤ) ^ 2 * ((B : ℤ) - 1) ^ 3 + (J : ℤ) ^ 3 * (tm : ℤ) ^ 2 < P := by
      have : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
      linarith
    by_cases hfar : 100 ≤ s ∧ s + 100 ≤ 8 * P
    · ------------------------------------------------------------------ the smooth weights
      set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
      set v : ℤ → ℝ := fun a => wT T (a - a₀) *
        Real.sin (π * ((((ℓ + a * (s : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ))) ^ 2 with hv
      have hv0 : ∀ a, 0 ≤ v a := fun a => mul_nonneg (x4_wT_nonneg _ _) (sq_nonneg _)
      have hSA : ∀ a ∈ S, Aw ≤ a ∧ a ≤ Aw + E - 5 := by
        intro a haS; rw [hS, Finset.mem_Icc] at haS; constructor <;> linarith [haS.1, haS.2]
      have hV1 : ∑ a ∈ S, v a ≤ 1 := by
        calc ∑ a ∈ S, v a ≤ ∑ a ∈ S, wT T (a - a₀) := by
              refine sum_le_sum (fun a _ => ?_)
              exact mul_le_of_le_one_right (x4_wT_nonneg _ _) (Real.sin_sq_le_one _)
          _ = 1 := o2_wsum T hT a₀
      have hc := cert1 hm W hT hlo hhi S hSA v hv0 hV1
      rw [← Finset.sum_filter_add_sum_filter_not ((Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ))
        (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0)) (fun h => (P : ℤ) ∣ h)] at hc
      have hV0 : (1 - DT T ((s : ℝ) / ((8 * P : ℕ) : ℝ))) / 2 ≤ ∑ a ∈ S, v a :=
        o2_V0 (8 * P) (by omega) ℓ s T hT a₀
      have hDs : DT T ((s : ℝ) / ((8 * P : ℕ) : ℝ)) ≤ 7234 / 1000000 := by
        have hfarN : ∀ N : ℤ, (100 : ℝ) ≤ |(((s : ℤ) - N * ((8 * P : ℕ) : ℤ) : ℤ) : ℝ)| := fun N =>
          o2_farN (s : ℤ) ((8 * P : ℕ) : ℤ) N (by exact_mod_cast hfar.1) (by push_cast; exact_mod_cast hfar.2)
        have hd := o2_round_dist (s : ℤ) ((8 * P : ℕ) : ℤ) (by push_cast; omega) 100 hfarN
        have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
        push_cast at hd ⊢
        have hδ1 : (100 : ℝ) / (8 * P) ≤ 1 / 2 := by rw [div_le_iff₀ (by positivity)]; linarith
        refine (o2_DT_far T hT _ _ (by positivity) hδ1 hd).trans ?_
        have := l14_Dnum hP2 hTb 100 (by norm_num) le_rfl
        push_cast at this
        exact this.trans (by norm_num)
      have hX4 : ∀ h : ℤ, ‖Vsq (8 * P) x ε S v h‖ ≤ ∑' i : ℤ, ‖cSin2 ((i : ℝ) - h / (((8 * P : ℕ) : ℝ) + 1))‖ *
          DT T (((h : ℝ) - i) * s / ((8 * P : ℕ) : ℝ)) := fun h =>
        x4_weight_gen (by omega) hprog hT a₀ h (fun t => Real.sin (π * t) ^ 2) (by fun_prop) (by simp) (by simp)
          cSin2 (fun u => by
            rw [cSin2]
            exact intervalIntegral.integral_congr (fun t _ => by push_cast; ring))
          (x4_summ cSin2 x4_cSin2_bound)
      have hmass := sq_mass_par (m := 8 * P) hm ⟨4 * P, by ring⟩ hT (by omega) hcop cSin2 (114 / 100)
        (o2_hL (8 * P) (by omega))
      have h1 := l14_part1par hP hP2 hx1 hPx hT hTP k₀ ε S v _ (fun h => tsum_nonneg (fun i =>
        mul_nonneg (norm_nonneg _) (x4_DT_nonneg _ _))) hX4 hmass _ hH
      -- `h = ±jP`
      have hVle1 : ∀ h : ℤ, ‖Vsq (8 * P) x ε S v h‖ ≤ 1 := fun h => (o1_V_le _ _ _ _ _ hv0 h).trans hV1
      have hVb : ∀ n : ℕ, 1 ≤ n → n ≤ 15 → n ≠ 8 →
          ‖Vsq (8 * P) x ε S v ((n * P : ℕ) : ℤ)‖ ≤ 113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J := by
        intro n hn1 hn15 hn8
        obtain ⟨hy0, hy1⟩ := l14_hy P hP2 n hn15
        refine l14_V_far (m := 8 * P) (by omega) hprog hT a₀ ((n * P : ℕ) : ℤ) hy0 hy1 J hJ4 hJ6 _
          (by positivity) (fun i hi => ?_)
        have e : ((((n * P : ℕ) : ℤ)) : ℝ) = ((((n : ℤ) * (P : ℤ) : ℤ)) : ℝ) := by push_cast; ring
        rw [e]
        exact l14_sep_DT hP hP2 hod hq hτ J tm (by omega) hτm hrel hT hTb B hB1 hB100 hsize' (n : ℤ)
          (by exact_mod_cast hn1) (by exact_mod_cast hn15) (by exact_mod_cast hn8) i hi
      have hVb0 : 0 ≤ 113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J := by
        have := (norm_nonneg (Vsq (8 * P) x ε S v ((1 * P : ℕ) : ℤ))).trans (hVb 1 le_rfl (by norm_num) (by norm_num))
        exact this
      have h2 := l14_part2 (x := x) (T := T) hP2 k₀ ε S v
        (fun n => l14_β q (τ.natAbs : ℕ) n * (113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J) + 1 / 10000000)
        (fun n => add_nonneg (mul_nonneg (l14_β_nonneg q _ n) hVb0) (by norm_num))
        (fun n hn1 hn15 => by
          by_cases h8 : n = 8
          · subst h8
            have hV := hVle1 ((8 * P : ℕ) : ℤ)
            have hb0 := mul_nonneg (l14_β_nonneg q (τ.natAbs : ℕ) 8) hVb0
            calc _ ≤ 1 / 10000000 * 1 := mul_le_mul hU8 hV (norm_nonneg _) (by norm_num)
              _ ≤ _ := by linarith
          · have hb0 := mul_nonneg (l14_β_nonneg q (τ.natAbs : ℕ) n) hVb0
            calc _ ≤ l14_β q (τ.natAbs : ℕ) n * (113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J) :=
                  mul_le_mul (hUj n hn1 hn15) (hVb n hn1 hn15 h8) (norm_nonneg _) (l14_β_nonneg q _ n)
              _ ≤ _ := by linarith)
        _ hH
      have hsplit : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) *
          (l14_β q (τ.natAbs : ℕ) (n + 1) * (113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J) + 1 / 10000000) =
          (∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q (τ.natAbs : ℕ) (n + 1)) *
            (113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J) +
          (∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ)) * (1 / 10000000) := by
        rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]
        refine sum_congr rfl (fun n _ => ?_)
        ring
      rw [hsplit, hw] at h2
      have hCV := mul_le_mul_of_nonneg_right hCle hVb0
      have hP1 := h1.trans (l14_P1 P T hT)
      nlinarith
    · ------------------------------------------------------------------ the median subcase
      have hnear : (s : ℤ) < 100 ∨ 8 * (P : ℤ) - 100 < s := by
        have : s < 100 ∨ 8 * P < s + 100 := by omega
        rcases this with h | h
        · left; exact_mod_cast h
        · right; have : (8 * P : ℤ) < s + 100 := by exact_mod_cast h
          linarith
      obtain ⟨I, Jm, θa, θb, top, hIc, hJc, hI, hJ, hv0, hV1, hmass, hVPQ⟩ :=
        median_struct hm hx1 hxm hε W hT ha ha' hprog
      set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
      have hSA : ∀ a ∈ S, Aw ≤ a ∧ a ≤ Aw + E - 5 := by
        intro a haS; rw [hS, Finset.mem_Icc] at haS; constructor <;> linarith [haS.1, haS.2]
      set v : ℤ → ℝ := fun a => (((I ×ˢ Jm).filter (fun ij => a₀ + (ij.1 : ℤ) - ij.2 = a)).card : ℝ) /
        (((T + 1) / 2 : ℕ) : ℝ) ^ 2 with hv
      have hv0' : ∀ a, 0 ≤ v a := hv0
      have hV1' : ∑ a ∈ S, v a = 1 := hV1
      have hmass' : ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖ ≤
          2 * (((8 * P : ℕ) : ℝ) + 1) / T := hmass
      have hc := cert1 hm W hT hlo hhi S hSA v hv0' hV1'.le
      rw [hV1'] at hc
      rw [← Finset.sum_filter_add_sum_filter_not _ (fun h => (P : ℤ) ∣ h)] at hc
      have h1 := l13_part1 hP hP2 hx1 hPx hT hTP k₀ ε S v hmass' _ hH
      have hn2 : 1 ≤ (T + 1) / 2 := by omega
      have hVsmall : ∀ n : ℕ, 1 ≤ n → n ≤ 15 → n ≠ 8 → ‖Vsq (8 * P) x ε S v ((n * P : ℕ) : ℤ)‖ ≤ 1 / 1000 := by
        intro n hn1 hn15 hn8
        have e : ((n * P : ℕ) : ℤ) = (n : ℤ) * P := by push_cast; ring
        rw [e]
        rw [show ‖Vsq (8 * P) x ε S v ((n : ℤ) * P)‖ = _ from hVPQ ((n : ℤ) * P)]
        have hPf := o2_P_le hn2 I hIc (fun i => -(((n : ℤ) * P : ℤ) : ℝ) *
          (((ℓ + (a₀ + i) * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
        have hQ := l14_Q_small hP2 hT5 hT3 ((x ^ 2 % (8 * P) : ℕ) : ℤ) (by positivity)
          (by exact_mod_cast hs_lt) hsodd hnear θb top (n : ℤ) (by exact_mod_cast hn1) (by exact_mod_cast hn15)
          (by exact_mod_cast hn8)
        rw [hJ]
        calc _ ≤ 1 * (1 / 1000) := mul_le_mul hPf hQ (norm_nonneg _) zero_le_one
          _ = 1 / 1000 := by ring
      have h2 := l14_part2 (x := x) (T := T) hP2 k₀ ε S v (fun _ => 1 / 1000) (fun _ => by norm_num)
        (fun n hn1 hn15 => by
          by_cases h8 : n = 8
          · subst h8
            have hV : ‖Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ)‖ ≤ 1 :=
              (o1_V_le _ _ _ _ _ hv0' _).trans (le_of_eq hV1')
            calc _ ≤ 1 / 10000000 * 1 := mul_le_mul hU8 hV (norm_nonneg _) (by norm_num)
              _ ≤ 1 / 1000 := by norm_num
          · have hU := x1_norm_U (m := 8 * P) (x := x) hT k₀ ((n * P : ℕ) : ℤ)
            calc _ ≤ 1 * (1 / 1000) := mul_le_mul hU (hVsmall n hn1 hn15 h8) (norm_nonneg _) zero_le_one
              _ = 1 / 1000 := by ring)
        _ hH
      rw [← Finset.sum_mul, hw] at h2
      linarith

/-- O2 `odd_caseI8` (EB §§1.1, 1.2): case I is impossible -/
theorem odd_caseI8 {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hq : Odd q) (hq15 : q ≤ 15)
    (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  set E := E8 P with hEdef
  have hE13 : 13 ≤ E := by omega
  have hT1 : 29968 * P ≤ 100000 * ((E - 5) / 2) := by omega
  have hTb : 10 * (8 * P + 1) ≤ 267 * ((E - 5) / 2) := by omega
  have hTP : (E - 5) / 2 ≤ P := by omega
  have hT3 : 10 * ((E - 5) / 2) ≤ 3 * P := by omega
  have hT : 1 ≤ (E - 5) / 2 := by omega
  have hm : 2 ≤ 8 * P := by omega
  rcases hend with hJ | hK
  · have W := Lumen.Address.low hm hx1 hxm hJ
    exact l14_core hP hP2 hx1 hxm hod (Or.inr rfl) W hE13 hT hT1 hTb hTP hT3
      (k₀ := -(((E - 5) / 2 : ℕ) : ℤ)) (a₀ := (((E - 5) / 2 : ℕ) : ℤ) + 2)
      (by omega) (by omega) (by omega) (by omega) hq hq15 hA hco hτ hτ1 hrel
  · have W := Lumen.Address.high hm hx1 hxm (by omega) hK
    exact l14_core hP hP2 hx1 hxm hod (Or.inl rfl) W hE13 hT hT1 hTb hTP hT3
      (k₀ := (((E - 5) / 2 : ℕ) : ℤ) + 1) (a₀ := (((E - 5) / 2 : ℕ) : ℤ))
      (by omega) (by omega) (by omega) (by omega) hq hq15 hA hco hτ hτ1 hrel

end F12S.R11
