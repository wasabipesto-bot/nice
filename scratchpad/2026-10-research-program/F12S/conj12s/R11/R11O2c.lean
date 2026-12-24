import R11O2b

/-!
# Round 11, leg L14, part c (`R11O2c`): the two halves of the cost in case I for `m = 8P`, and EB's table

* `l14_U_par`, `l14_part1par`, `l14_P1`: the frequencies `P ∤ h` with the parity weight (round 10's `o2_U_par`,
  `o2_part1par`, `o2_P1` for `m = 8P`): cost `≤ .4866·(2b√m/T²)`.
* `l14_part2`: the frequencies `h = ±jP`, `1 ≤ j ≤ 15`, with per-`j` bounds `β j`: cost `≤ Σ_j w_j β_j` (W1).
* `l14_act`, `l14_β`: the active set and EB's per-`j` bound `c_r·min(1, (68.1q/(jt))²)` (`10⁻⁷` when inactive);
  `l14_β_mono`: decreasing in `t`; the table sums `l14_C…` at the left ends of the rows and at the thresholds.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness WeylTop

/-! ## 1. `P ∤ h` -/

/-- `|U(h)| ≤ γ(h)·√m/T` at `P ∤ h` -/
lemma l14_U_par {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ h : ℤ) (h0 : h ≠ 0) (hlo : -2 * ((8 * P : ℕ) : ℤ) < h) (hhi : h < 2 * ((8 * P : ℕ) : ℤ))
    (hPh : ¬ (P : ℤ) ∣ h) :
    ‖Ucube (8 * P) x T k₀ h‖ ≤ (if Even h then 1 / √2 else 1) * (√((8 * P : ℕ) : ℝ) / T) := by
  have key : ∀ n : ℕ, 1 ≤ n → n ≤ 2 * (8 * P) - 1 → ¬ P ∣ n →
      ‖Ucube (8 * P) x T k₀ n‖ ≤ (if Even n then 1 / √2 else 1) * (√((8 * P : ℕ) : ℝ) / T) := by
    intro n hn1 hn2 hPn
    obtain ⟨-, L2, -, -⟩ := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hn1 hn2
    obtain ⟨hr1, hr2⟩ := l13_r_bounds (n := n) hP hx hPn
    refine (L2 (hTP.trans hr1)).trans ?_
    split_ifs with he
    · have hg2 : 2 ≤ Nat.gcd (8 * P) n := by
        have h2 : 2 ∣ Nat.gcd (8 * P) n := Nat.dvd_gcd ⟨4 * P, by ring⟩ (even_iff_two_dvd.mp he)
        exact Nat.le_of_dvd (Nat.gcd_pos_of_pos_left _ (by omega)) h2
      have hr3 : 8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) ≤ 4 * P := by
        calc _ ≤ 8 * P / Nat.gcd (8 * P) n := Nat.div_le_self _ _
          _ ≤ 8 * P / 2 := Nat.div_le_div_left hg2 (by norm_num)
          _ = 4 * P := by omega
      have hr3' : ((8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) : ℕ) : ℝ) ≤
          ((4 * P : ℕ) : ℝ) := by exact_mod_cast hr3
      have hsq : √((8 * P : ℕ) : ℝ) = √2 * √((4 * P : ℕ) : ℝ) := by
        rw [← Real.sqrt_mul (by norm_num)]; congr 1; push_cast; ring
      rw [hsq]
      have h2pos : (0 : ℝ) < √2 := by positivity
      calc √((8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) : ℕ) : ℝ) / T
          ≤ √((4 * P : ℕ) : ℝ) / T := by gcongr
        _ = 1 / √2 * (√2 * √((4 * P : ℕ) : ℝ) / T) := by field_simp
    · rw [one_mul]
      have hr2' : ((8 * P / Nat.gcd (8 * P) n / Nat.gcd (8 * P / Nat.gcd (8 * P) n) (x ^ 3) : ℕ) : ℝ) ≤
          ((8 * P : ℕ) : ℝ) := by exact_mod_cast hr2
      gcongr
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg h
  · have := key n (by omega) (by push_cast at hhi; omega) (fun hd => hPh (Int.natCast_dvd_natCast.mpr hd))
    simpa only [Int.even_coe_nat] using this
  · rw [o1_U_norm_neg]
    have := key n (by omega) (by push_cast at hlo; omega)
      (fun hd => hPh (Int.dvd_neg.mpr (Int.natCast_dvd_natCast.mpr hd)))
    simpa only [even_neg, Int.even_coe_nat] using this

/-- the cost at `P ∤ h` with the parity weight -/
lemma l14_part1par {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (M : ℤ → ℝ) (hM0 : ∀ h, 0 ≤ M h)
    (hVM : ∀ h, ‖Vsq (8 * P) x ε S v h‖ ≤ M h) {C : ℝ}
    (hmass : ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (if Even h then 1 / √2 else 1) * M h ≤ C)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((8 * P : ℕ) : ℤ) < h ∧ h < 2 * ((8 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
      ≤ √((8 * P : ℕ) : ℝ) / T * C := by
  have hγ0 : ∀ h : ℤ, 0 ≤ (if Even h then 1 / √2 else (1 : ℝ)) := fun h => by split_ifs <;> positivity
  have hsum : Summable (fun h : ℤ => Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) *
      (if Even h then 1 / √2 else 1) * M h) := by
    apply summable_of_ne_finset_zero
      (s := Finset.Icc (-(2 * ((8 * P : ℕ) : ℤ) + 2)) (2 * ((8 * P : ℕ) : ℤ) + 2))
    intro h hh
    have hz : 2 * ((8 * P : ℕ) : ℤ) + 2 < |h| := by
      rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hh
      rw [lt_abs]
      rcases hh with h1 | h1
      · right; linarith
      · left; exact h1
    have hzR : 2 * ((8 * P : ℕ) : ℝ) + 2 < |(h : ℝ)| := by exact_mod_cast hz
    have hb : (0 : ℝ) < ((8 * P : ℕ) : ℝ) + 1 := by positivity
    rw [o1_F_zero, zero_mul, zero_mul]
    rw [abs_div, abs_of_pos hb, lt_div_iff₀ hb]
    linarith
  have hT0 : (0 : ℝ) ≤ √((8 * P : ℕ) : ℝ) / T := by positivity
  calc _ ≤ ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h), √((8 * P : ℕ) : ℝ) / T *
          (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (if Even h then 1 / √2 else 1) * M h) := by
        apply sum_le_sum
        intro h hh
        rw [mem_filter] at hh
        obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
        have hU := l14_U_par hP hP2 hx1 hx hT hTP k₀ h h0 hlo hhi hh.2
        have hF := o1_F_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
        have hV := hVM h
        have hVn := norm_nonneg (Vsq (8 * P) x ε S v h)
        calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
            ≤ Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) *
                ((if Even h then 1 / √2 else 1) * (√((8 * P : ℕ) : ℝ) / T)) * M h :=
              mul_le_mul (mul_le_mul_of_nonneg_left hU hF) hV hVn (mul_nonneg hF (mul_nonneg (hγ0 h) hT0))
          _ = _ := by ring
    _ = √((8 * P : ℕ) : ℝ) / T * ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
          Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (if Even h then 1 / √2 else 1) * M h := by rw [mul_sum]
    _ ≤ √((8 * P : ℕ) : ℝ) / T * ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) *
          (if Even h then 1 / √2 else 1) * M h := by
        apply mul_le_mul_of_nonneg_left _ hT0
        exact hsum.sum_le_tsum _ (fun i _ => mul_nonneg (mul_nonneg (o1_F_nonneg _) (hγ0 i)) (hM0 i))
    _ ≤ √((8 * P : ℕ) : ℝ) / T * C := mul_le_mul_of_nonneg_left hmass hT0

lemma l14_P1 (P T : ℕ) (hT : 1 ≤ T) :
    √((8 * P : ℕ) : ℝ) / T * ((1 + 1 / √2) / 2 * (114 / 100) * ((8 * P : ℕ) : ℝ) / T) ≤
      4866 / 10000 * (√((8 * P : ℕ) : ℝ) / T * (2 * (((8 * P : ℕ) : ℝ) + 1) / T)) := by
  have hs2 := o2_isqrt2
  have hk : (1 + 1 / √2) / 2 * (114 / 100) ≤ 4866 / 10000 * 2 := by linarith
  have ha0 : 0 ≤ √((8 * P : ℕ) : ℝ) / T := by positivity
  have hX : ((8 * P : ℕ) : ℝ) / T ≤ (((8 * P : ℕ) : ℝ) + 1) / T := by gcongr; linarith
  have hX0 : 0 ≤ ((8 * P : ℕ) : ℝ) / T := by positivity
  calc √((8 * P : ℕ) : ℝ) / T * ((1 + 1 / √2) / 2 * (114 / 100) * ((8 * P : ℕ) : ℝ) / T)
      = √((8 * P : ℕ) : ℝ) / T * ((1 + 1 / √2) / 2 * (114 / 100)) * (((8 * P : ℕ) : ℝ) / T) := by ring
    _ ≤ √((8 * P : ℕ) : ℝ) / T * (4866 / 10000 * 2) * ((((8 * P : ℕ) : ℝ) + 1) / T) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hk ha0) hX hX0 (by positivity)
    _ = _ := by ring

lemma l14_b3 {P : ℕ} (hP2 : 2000000 ≤ P) : 8 / (((8 * P : ℕ) : ℝ) + 1) ^ 3 ≤ 1 / 1000000 := by
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  push_cast
  nlinarith [pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1000) (show (1000 : ℝ) ≤ 8 * P + 1 by linarith) 3]

/-! ## 2. `h = ±jP` -/

/-- the cost at `h = ±jP` with per-`j` bounds `β j` (W1 for the weights) -/
lemma l14_part2 {P x T : ℕ} (hP2 : 2000000 ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (β : ℕ → ℝ)
    (hβ0 : ∀ n, 0 ≤ β n)
    (hβ : ∀ n : ℕ, 1 ≤ n → n ≤ 15 →
      ‖Ucube (8 * P) x T k₀ ((n * P : ℕ) : ℤ)‖ * ‖Vsq (8 * P) x ε S v ((n * P : ℕ) : ℤ)‖ ≤ β n)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((8 * P : ℕ) : ℤ) < h ∧ h < 2 * ((8 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
      ≤ ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * β (n + 1) := by
  have hP0 : (0 : ℤ) < P := by exact_mod_cast (show 0 < P by omega)
  set g : ℤ → ℝ := fun h => Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * β (h / (P : ℤ)).natAbs with hg
  have hg0 : ∀ h, 0 ≤ g h := fun h => mul_nonneg (o1_F_nonneg _) (hβ0 _)
  set A := (range 15).image (fun n : ℕ => ((n : ℤ) + 1) * P) with hAdef
  set B := (range 15).image (fun n : ℕ => -(((n : ℤ) + 1) * P)) with hBdef
  have hJ : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h), ∃ c : ℤ, h = (P : ℤ) * c ∧ c ≠ 0 ∧ -15 ≤ c ∧ c ≤ 15 := by
    intro h hh
    rw [mem_filter] at hh
    obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
    obtain ⟨c, rfl⟩ := hh.2
    push_cast at hlo hhi
    have hc0 : c ≠ 0 := by rintro rfl; simp at h0
    have hc1 : -16 < c := by
      by_contra hc; push_neg at hc; nlinarith
    have hc2 : c < 16 := by
      by_contra hc; push_neg at hc; nlinarith
    exact ⟨c, rfl, hc0, by omega, by omega⟩
  have hfg : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h),
      Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖ ≤ g h := by
    intro h hh
    obtain ⟨c, rfl, hc0, hc1, hc2⟩ := hJ h hh
    have hdiv : (P : ℤ) * c / (P : ℤ) = c := by rw [mul_comm]; exact Int.mul_ediv_cancel _ hP0.ne'
    have hUV : ‖Ucube (8 * P) x T k₀ ((P : ℤ) * c)‖ * ‖Vsq (8 * P) x ε S v ((P : ℤ) * c)‖ ≤ β c.natAbs := by
      rcases lt_or_gt_of_ne hc0 with hn | hp
      · have := hβ (-c).toNat (by omega) (by omega)
        have e : (((-c).toNat * P : ℕ) : ℤ) = -((P : ℤ) * c) := by
          push_cast; rw [Int.toNat_of_nonneg (by omega)]; ring
        rw [e, o1_U_norm_neg, o2_V_neg] at this
        rwa [show (-c).toNat = c.natAbs by omega] at this
      · have := hβ c.toNat (by omega) (by omega)
        have e : ((c.toNat * P : ℕ) : ℤ) = (P : ℤ) * c := by
          push_cast; rw [Int.toNat_of_nonneg (by omega)]; ring
        rw [e] at this
        rwa [show c.toNat = c.natAbs by omega] at this
    rw [hg]; simp only; rw [hdiv, mul_assoc]
    exact mul_le_mul_of_nonneg_left hUV (o1_F_nonneg _)
  have hsub : H.filter (fun h => (P : ℤ) ∣ h) ⊆ A ∪ B := by
    intro h hh
    obtain ⟨c, rfl, hc0, hc1, hc2⟩ := hJ h hh
    rw [Finset.mem_union]
    rcases lt_or_gt_of_ne hc0 with hn | hp
    · right
      rw [hBdef, Finset.mem_image]
      refine ⟨(-c - 1).toNat, Finset.mem_range.2 (by omega), ?_⟩
      rw [show (((-c - 1).toNat : ℕ) : ℤ) = -c - 1 by omega]; ring
    · left
      rw [hAdef, Finset.mem_image]
      refine ⟨(c - 1).toNat, Finset.mem_range.2 (by omega), ?_⟩
      rw [show (((c - 1).toNat : ℕ) : ℤ) = c - 1 by omega]; ring
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro h hA hB
    rw [hAdef, Finset.mem_image] at hA
    rw [hBdef, Finset.mem_image] at hB
    obtain ⟨n, hn, rfl⟩ := hA
    obtain ⟨n', hn', he⟩ := hB
    have h1 : (0 : ℤ) ≤ n := by positivity
    have h2 : (0 : ℤ) ≤ n' := by positivity
    nlinarith
  have hinjA : Set.InjOn (fun n : ℕ => ((n : ℤ) + 1) * P) (range 15) := by
    intro a _ b _ hab
    have := mul_right_cancel₀ hP0.ne' hab
    omega
  have hinjB : Set.InjOn (fun n : ℕ => -(((n : ℤ) + 1) * P)) (range 15) := by
    intro a _ b _ hab
    have hab' : ((a : ℤ) + 1) * P = ((b : ℤ) + 1) * P := neg_inj.mp hab
    have := mul_right_cancel₀ hP0.ne' hab'
    omega
  have hgA : ∀ n : ℕ, g (((n : ℤ) + 1) * P) = Fmin (((n : ℝ) + 1) * P / (8 * (P : ℝ) + 1)) * β (n + 1) := by
    intro n
    rw [hg]; simp only
    rw [Int.mul_ediv_cancel _ hP0.ne']
    congr 2 <;> (try push_cast) <;> (try ring) <;> (try omega)
  have hgB : ∀ n : ℕ, g (-(((n : ℤ) + 1) * P)) = Fmin (((n : ℝ) + 1) * P / (8 * (P : ℝ) + 1)) * β (n + 1) := by
    intro n
    rw [hg]; simp only
    rw [show -(((n : ℤ) + 1) * P) = (-((n : ℤ) + 1)) * P by ring, Int.mul_ediv_cancel _ hP0.ne']
    have e : (((-((n : ℤ) + 1)) * P : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) =
        -(((n : ℝ) + 1) * P / (8 * (P : ℝ) + 1)) := by push_cast; ring
    rw [e, o1_F_even]
    congr 2 <;> omega
  calc _ ≤ ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h), g h := sum_le_sum hfg
    _ ≤ ∑ h ∈ A ∪ B, g h := sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hg0 h)
    _ = ∑ h ∈ A, g h + ∑ h ∈ B, g h := Finset.sum_union hdisj
    _ = ∑ n ∈ range 15, 2 * Fmin (((n : ℝ) + 1) * P / (8 * (P : ℝ) + 1)) * β (n + 1) := by
        rw [hAdef, hBdef, Finset.sum_image hinjA, Finset.sum_image hinjB, ← Finset.sum_add_distrib]
        refine sum_congr rfl (fun n _ => ?_)
        rw [hgA, hgB]; ring
    _ ≤ ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * β (n + 1) := by
        refine sum_le_sum (fun n _ => ?_)
        have hw := wtab_bound hP2 (j := n + 1) (by omega) (by
          have := Finset.mem_range.mp ‹n ∈ range 15›; omega)
        push_cast at hw
        exact mul_le_mul_of_nonneg_right hw (hβ0 _)

/-! ## 3. EB's table -/

/-- the active frequencies of case I: `j ≠ 8`, `q ∣ j/gcd(8, j)` -/
def l14_act (q n : ℕ) : Prop := n ≠ 8 ∧ q ∣ n / Nat.gcd 8 n

instance (q n : ℕ) : Decidable (l14_act q n) := by unfold l14_act; infer_instance

/-- EB's per-frequency bound -/
noncomputable def l14_β (q : ℕ) (t : ℝ) (n : ℕ) : ℝ :=
  if l14_act q n then l14_cr n * (min 1 ((681 * q / (10 * n * t)) ^ 2) + 1 / 1000000000) else 1 / 10000000

lemma l14_β_nonneg (q : ℕ) (t : ℝ) (n : ℕ) : 0 ≤ l14_β q t n := by
  unfold l14_β
  split_ifs
  · exact mul_nonneg (by unfold l14_cr; split_ifs <;> norm_num)
      (add_nonneg (le_min zero_le_one (sq_nonneg _)) (by norm_num))
  · norm_num

lemma l14_β_mono (q : ℕ) {t t0 : ℝ} (ht0 : 0 < t0) (ht : t0 ≤ t) (n : ℕ) (hn : 1 ≤ n) :
    l14_β q t n ≤ l14_β q t0 n := by
  unfold l14_β
  split_ifs
  · have hc : 0 ≤ l14_cr n := by unfold l14_cr; split_ifs <;> norm_num
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    apply mul_le_mul_of_nonneg_left _ hc
    apply add_le_add _ le_rfl
    apply min_le_min_left
    have htp : 0 < t := lt_of_lt_of_le ht0 ht
    apply pow_le_pow_left₀ (div_nonneg (by positivity) (mul_nonneg (by positivity) htp.le))
    exact div_le_div_of_nonneg_left (by positivity) (mul_pos (mul_pos (by norm_num) hn0) ht0)
      (mul_le_mul_of_nonneg_left ht (by positivity))
  · exact le_rfl

end F12S.R11
