import F12B.Scale

/-!
# F12B.Tail: sums over spaced sets, and the spacing of the bins of small order
(PROOF §3.1 "the residues of j modulo n_* lie in at most A⁶ classes", "There can be at most one
remaining j"; CHECK-C §2 "Tail (ii)", "Uniqueness (iii)")
-/

namespace F12B

open Finset

/-- a set of naturals above `J` with gaps at least `D`: `Σ 1/j ≤ 1/J + Λ(M)/D` -/
theorem spaced_sum {S : Finset ℕ} {D J M : ℕ} (hD : 1 ≤ D) (hJ : 1 ≤ J)
    (hS : ∀ j ∈ S, J < j ∧ j ≤ M) (hsp : ∀ j ∈ S, ∀ j' ∈ S, j < j' → j + D ≤ j') :
    ∑ j ∈ S, (1 : ℝ) / j ≤ 1 / J + (LL M : ℝ) / D := by
  have hD0 : 0 < D := hD
  have hDr : (0 : ℝ) < D := by exact_mod_cast hD0
  have hJr : (0 : ℝ) < J := by exact_mod_cast hJ
  -- the map `j ↦ j / D` is strictly monotone, hence injective, on `S`
  have hlt : ∀ j ∈ S, ∀ j' ∈ S, j < j' → j / D < j' / D := by
    intro j hj j' hj' hjj
    have h1 := hsp j hj j' hj' hjj
    have h2 : (j / D + 1) * D ≤ j' :=
      calc (j / D + 1) * D = j / D * D + D := by ring
        _ ≤ j + D := Nat.add_le_add_right (Nat.div_mul_le_self j D) D
        _ ≤ j' := h1
    exact Nat.lt_of_succ_le ((Nat.le_div_iff_mul_le hD0).mpr h2)
  have hinj : ∀ j ∈ S, ∀ j' ∈ S, j / D = j' / D → j = j' := by
    intro j hj j' hj' he
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · exact absurd he (Nat.ne_of_lt (hlt j hj j' hj' h))
    · exact absurd he (Nat.ne_of_gt (hlt j' hj' j hj h))
  rw [← Finset.sum_filter_add_sum_filter_not S (fun j => j / D = 0)]
  -- at most one element below `D`, and it is above `J`
  have hA : ∑ j ∈ S.filter (fun j => j / D = 0), (1 : ℝ) / j ≤ 1 / J := by
    have hcard : (S.filter (fun j => j / D = 0)).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro x hx y hy
      rw [Finset.mem_filter] at hx hy
      exact hinj x hx.1 y hy.1 (hx.2.trans hy.2.symm)
    calc ∑ j ∈ S.filter (fun j => j / D = 0), (1 : ℝ) / j
        ≤ ∑ j ∈ S.filter (fun j => j / D = 0), (1 : ℝ) / J := by
          refine Finset.sum_le_sum fun j hj => ?_
          rw [Finset.mem_filter] at hj
          have : (J : ℝ) ≤ j := by exact_mod_cast (hS j hj.1).1.le
          exact one_div_le_one_div_of_le hJr this
      _ = ((S.filter (fun j => j / D = 0)).card : ℝ) * (1 / (J : ℝ)) := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ 1 * (1 / (J : ℝ)) := by
          gcongr
          exact_mod_cast hcard
      _ = 1 / J := one_mul _
  -- the others: `j ≥ D·⌊j/D⌋` with distinct `⌊j/D⌋ ∈ [1, M]`
  have hB : ∑ j ∈ S.filter (fun j => ¬ j / D = 0), (1 : ℝ) / j ≤ (LL M : ℝ) / D := by
    set S1 := S.filter (fun j => ¬ j / D = 0) with hS1
    calc ∑ j ∈ S1, (1 : ℝ) / j ≤ ∑ j ∈ S1, (1 / (D : ℝ)) * (1 / ((j / D : ℕ) : ℝ)) := by
          refine Finset.sum_le_sum fun j hj => ?_
          rw [hS1, Finset.mem_filter] at hj
          have ht : (0 : ℝ) < ((j / D : ℕ) : ℝ) := by
            have : 0 < j / D := Nat.pos_of_ne_zero hj.2
            exact_mod_cast this
          have hle : (D : ℝ) * ((j / D : ℕ) : ℝ) ≤ j := by
            have := Nat.div_mul_le_self j D
            rw [mul_comm]; exact_mod_cast this
          rw [one_div_mul_one_div]
          exact one_div_le_one_div_of_le (by positivity) hle
      _ = (1 / (D : ℝ)) * ∑ t ∈ S1.image (fun j => j / D), (1 : ℝ) / t := by
          rw [Finset.mul_sum, Finset.sum_image]
          intro x hx y hy hxy
          have hx' : x ∈ S1 := by simpa only [Finset.mem_coe] using hx
          have hy' : y ∈ S1 := by simpa only [Finset.mem_coe] using hy
          rw [hS1, Finset.mem_filter] at hx' hy'
          exact hinj x hx'.1 y hy'.1 hxy
      _ ≤ (1 / (D : ℝ)) * ∑ t ∈ Icc 1 M, (1 : ℝ) / t := by
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro t ht
            rw [Finset.mem_image] at ht
            obtain ⟨j, hj, rfl⟩ := ht
            rw [hS1, Finset.mem_filter] at hj
            rw [Finset.mem_Icc]
            exact ⟨Nat.pos_of_ne_zero hj.2, (Nat.div_le_self j D).trans (hS j hj.1).2⟩
          · intro t _ _; positivity
      _ ≤ (1 / (D : ℝ)) * LL M := by
          apply mul_le_mul_of_nonneg_left (harm_le M) (by positivity)
      _ = (LL M : ℝ) / D := by ring
  linarith

/-- a multiple of `X` that vanishes modulo `m` has a large multiplier -/
theorem dvd_mul_gcd {m : ℕ} (hm : 2 ≤ m) {X q : ℤ} (h1 : (m : ℤ) ∣ q * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * q := by
  rw [Int.gcd_eq_gcd_ab X m]
  have e : (X * Int.gcdA X m + (m : ℤ) * Int.gcdB X m) * q
      = (q * X) * Int.gcdA X m + (m : ℤ) * (Int.gcdB X m * q) := by ring
  rw [e]
  exact dvd_add (dvd_mul_of_dvd_left h1 _) (dvd_mul_right _ _)

/-- two bins of the same small order `d` are far apart -/
theorem bad_spacing_same {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * (j - j')) := by
  have e : ((d : ℤ) * (j - j')) * X = (d * (h + j * (m + 1)) * X) - (d * (h + j' * (m + 1)) * X)
      - (m : ℤ) * (d * (j - j') * X) := by ring
  exact dvd_mul_gcd hm (by rw [e]; exact dvd_sub (dvd_sub h1 h2) (dvd_mul_right _ _))

/-- two bins of small orders `d`, `d'` -/
theorem bad_spacing {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d d' : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d' * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * d' * (j - j')) := by
  have e : ((d : ℤ) * d' * (j - j')) * X = (d' : ℤ) * (d * (h + j * (m + 1)) * X)
      - (d : ℤ) * (d' * (h + j' * (m + 1)) * X) - (m : ℤ) * (d * d' * (j - j') * X) := by ring
  exact dvd_mul_gcd hm (by
    rw [e]
    exact dvd_sub (dvd_sub (dvd_mul_of_dvd_right h1 _) (dvd_mul_of_dvd_right h2 _)) (dvd_mul_right _ _))

/-- a bin of small order has a lifted frequency with a small denominator -/
theorem bad_den {m : ℕ} (hm : 2 ≤ m) {X ν : ℤ} {d : ℕ} (h1 : (m : ℤ) ∣ d * ν * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * d * ν := by
  have := dvd_mul_gcd hm (q := (d : ℤ) * ν) h1
  rwa [← mul_assoc] at this

end F12B
