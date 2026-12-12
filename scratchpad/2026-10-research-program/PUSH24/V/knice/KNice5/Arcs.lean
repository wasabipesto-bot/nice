import KNice5.Kernel
import KNice5.Feasible

/-!
# KNice5.Arcs: the grid, the `b − 1` major arcs, the major arc at `0` (BLUEPRINT-V §5.11, PROOF §8,
departure V-D9: the torus `[−1/2, 1/2)^(b−1)` is replaced by the grid `(ℤ/m)^(b−1)`, `(b−1) | m`)

Vectors are indexed by `Fin b`; the last coordinate (`c = b − 1`) of every frequency is `0`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- his `A` for `k`: the roots of total length `kb` in the residue of `KFeasible` -/
noncomputable def Ak (b k : ℕ) : Finset ℕ :=
  (range (b ^ (k * b))).filter (fun n => Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1])

/-- the grid `(ℤ/m)^(b−1)` (last coordinate `0`) -/
def gridR (b m : ℕ) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if (c : ℕ) < b - 1 then range m else {0})

/-- `χ(a/m) = Σ_{n∈A} e(Σ_c (a_c/m) N_c(n))` -/
noncomputable def chiA (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ∑ n ∈ Ak b k, ee (∑ c : Fin b, (a c : ℝ) / m * (cnt b n c : ℝ))

/-- `F(a) = χ(a/m)·e(−k Σ_c a_c/m)` -/
noncomputable def FR (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ee (-((k : ℝ) * ∑ c : Fin b, (a c : ℝ) / m)) * chiA b k m a

/-- the major arc at `0`: `Σ_c ‖a_c/m‖² ≤ 1/16` -/
def Major0 (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∑ c : Fin b, distInt ((a c : ℝ) / m) ^ 2 ≤ 1 / 16

/-- minor: at ℓ²-distance `> 1/4` from every `P_J = (Jc/(b−1))_c` (modulo `ℤ^(b−1)`) -/
def Minor (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∀ J < b - 1, (1 / 16 : ℝ) < ∑ c : Fin b, distInt ((a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)) ^ 2

/-- the shift by `P_J` on the grid -/
def shiftR (b m J : ℕ) (a : Fin b → ℕ) : Fin b → ℕ :=
  fun c => if (c : ℕ) < b - 1 then (a c + J * (c : ℕ) * (m / (b - 1))) % m else 0

instance (b k : ℕ) : DecidablePred (fun n => Niceness.KNice b k n) := fun _ =>
  inferInstanceAs (Decidable (∀ d < b, _))

noncomputable instance (b m : ℕ) : DecidablePred (Major0 b m) := Classical.decPred _

noncomputable instance (b m : ℕ) : DecidablePred (Minor b m) := Classical.decPred _

/-! ### Auxiliary lemmas (leg R, runner VR) -/

theorem ee_add_intR (x : ℝ) (z : ℤ) : ee (x + z) = ee x := by
  rw [ee_add, ee_intCast, mul_one]

theorem ee_zeroR : ee 0 = 1 := by simpa using ee_intCast 0

theorem ee_fsumR {ι : Type*} (s : Finset ι) (g : ι → ℝ) :
    ee (∑ i ∈ s, g i) = ∏ i ∈ s, ee (g i) := by
  unfold ee; push_cast; rw [Finset.mul_sum, Complex.exp_sum]

/-- `‖e(x) − 1‖ ≤ 2π‖x‖` -/
theorem norm_ee_sub_one_le (x : ℝ) : ‖ee x - 1‖ ≤ 2 * Real.pi * distInt x := by
  have h : ee x = ee (x - round x) := by
    have := ee_add_intR (x - round x) (round x)
    rw [sub_add_cancel] at this; exact this
  rw [h, ee_eq]
  refine (Real.norm_exp_I_mul_ofReal_sub_one_le).trans ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)]
  simp only [distInt]; exact le_rfl

/-- `‖z − 1‖² = 2 − 2 Re z` on the unit circle -/
theorem norm_sub_one_sq {z : ℂ} (hz : ‖z‖ = 1) : ‖z - 1‖ ^ 2 = 2 - 2 * z.re := by
  have h1 := Complex.sq_norm z
  rw [hz, Complex.normSq_apply] at h1
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im, sub_zero]
  nlinarith

/-- a vector with the same sum as `z` and equal to `z` off the last coordinate is `z` -/
theorem eq_last_of_sum {b : ℕ} {y z : Fin b → ℕ} (hs : ∑ c, y c = ∑ c, z c)
    (h : ∀ c : Fin b, (c : ℕ) < b - 1 → y c = z c) : y = z := by
  funext c
  by_cases hc : (c : ℕ) < b - 1
  · exact h c hc
  · have e1 := Finset.add_sum_erase univ y (mem_univ c)
    have e2 := Finset.add_sum_erase univ z (mem_univ c)
    have e3 : ∑ x ∈ univ.erase c, y x = ∑ x ∈ univ.erase c, z x := by
      refine Finset.sum_congr rfl fun x hx => h x ?_
      have hne : (x : ℕ) ≠ (c : ℕ) := fun h' => Finset.ne_of_mem_erase hx (Fin.ext h')
      have := x.2; have := c.2; omega
    omega

theorem prod_fin_ite {M : Type*} [CommMonoid M] (b : ℕ) (x : M) :
    ∏ c : Fin b, (if (c : ℕ) < b - 1 then x else 1) = x ^ (b - 1) := by
  rw [Fin.prod_univ_eq_prod_range (fun i => if i < b - 1 then x else 1) b]
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · simp
  · obtain ⟨n, rfl⟩ : ∃ n, b = n + 1 := ⟨b - 1, by omega⟩
    rw [Finset.prod_range_succ, Nat.add_sub_cancel, if_neg (lt_irrefl n), mul_one,
      Finset.prod_congr rfl (fun i hi => if_pos (Finset.mem_range.1 hi)), prod_const, card_range]

theorem mem_gridR {b m : ℕ} {a : Fin b → ℕ} :
    a ∈ gridR b m ↔ ∀ c : Fin b, (if (c : ℕ) < b - 1 then a c < m else a c = 0) := by
  unfold gridR; rw [Fintype.mem_piFinset]
  refine forall_congr' fun c => ?_
  split_ifs <;> simp

theorem card_gridR (b m : ℕ) : (gridR b m).card = m ^ (b - 1) := by
  unfold gridR; rw [Fintype.card_piFinset, ← prod_fin_ite b m]
  refine Finset.prod_congr rfl fun c _ => ?_
  split_ifs <;> simp

/-- the grid sum of a character: `m^(b−1)` if `m` divides the first `b − 1` coordinates, else `0` -/
theorem grid_char {b m : ℕ} (hm : 0 < m) (v : Fin b → ℤ) :
    ∑ a ∈ gridR b m, ee (∑ c, (a c : ℝ) / m * (v c : ℝ))
      = if (∀ c : Fin b, (c : ℕ) < b - 1 → (m : ℤ) ∣ v c) then (m : ℂ) ^ (b - 1) else 0 := by
  have e1 : ∀ a : Fin b → ℕ, ee (∑ c, (a c : ℝ) / m * (v c : ℝ))
      = ∏ c, ee ((a c : ℝ) / m * (v c : ℝ)) := fun a => ee_fsumR _ _
  simp_rw [e1]
  unfold gridR
  rw [← Finset.prod_univ_sum (fun c : Fin b => if (c : ℕ) < b - 1 then range m else {0})
      (fun c x => ee ((x : ℝ) / m * (v c : ℝ)))]
  have e2 : ∀ c : Fin b, ∑ x ∈ (if (c : ℕ) < b - 1 then range m else {0}), ee ((x : ℝ) / m * (v c : ℝ))
      = if (c : ℕ) < b - 1 then (if (m : ℤ) ∣ v c then (m : ℂ) else 0) else 1 := by
    intro c
    by_cases h : (c : ℕ) < b - 1
    · rw [if_pos h, if_pos h, ← sum_ee_div m hm (v c)]
      refine Finset.sum_congr rfl fun x _ => ?_
      congr 1; ring
    · rw [if_neg h, if_neg h, sum_singleton]; simp [ee_zeroR]
  simp_rw [e2]
  by_cases hall : ∀ c : Fin b, (c : ℕ) < b - 1 → (m : ℤ) ∣ v c
  · rw [if_pos hall, ← prod_fin_ite b (m : ℂ)]
    refine Finset.prod_congr rfl fun c _ => ?_
    by_cases h : (c : ℕ) < b - 1
    · rw [if_pos h, if_pos (hall c h), if_pos h]
    · rw [if_neg h, if_neg h]
  · rw [if_neg hall]
    push_neg at hall
    obtain ⟨c, hc, hnd⟩ := hall
    exact Finset.prod_eq_zero (mem_univ c) (by rw [if_pos hc, if_neg hnd])

/-- `F(a) = Σ_{n∈A} e(Σ_c (a_c/m)(N_c(n) − k))` -/
theorem FR_eq (b k m : ℕ) (a : Fin b → ℕ) :
    FR b k m a = ∑ n ∈ Ak b k, ee (∑ c : Fin b, (a c : ℝ) / m * (((cnt b n c : ℤ) - k : ℤ) : ℝ)) := by
  unfold FR chiA; rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [← ee_add]; congr 1
  push_cast
  rw [Finset.mul_sum, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun c _ => by ring

theorem n_lt_of_len {b w n : ℕ} (hb : 2 ≤ b)
    (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = w) : n < b ^ w := by
  have h2 : Niceness.len b (n ^ 2) ≤ w := by omega
  unfold Niceness.len at h2
  have := (Nat.digits_length_le_iff (by omega) (n ^ 2)).1 h2
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact pow_pos (by omega) _
  · exact lt_of_le_of_lt (Nat.le_self_pow (by norm_num) n) this

theorem le_of_sum_eq {b N : ℕ} {y : Fin b → ℕ} (h : ∑ c, y c = N) (c : Fin b) : y c ≤ N :=
  h ▸ Finset.single_le_sum (f := y) (fun _ _ => Nat.zero_le _) (mem_univ c)

/-- the total count is `kb` on `A` -/
theorem sum_cnt_Ak {b k n : ℕ} (hb : 2 ≤ b) (hn : n ∈ Ak b k) : ∑ c : Fin b, cnt b n c = k * b := by
  rw [sum_cnt hb]; exact (mem_filter.1 hn).2.1

/-- the shift adds `Jc/(b−1)` modulo `1` -/
theorem shiftR_val {b m J : ℕ} (hb : 2 ≤ b) (hdiv : (b - 1) ∣ m) (hm : 0 < m) {a : Fin b → ℕ}
    (ha : a ∈ gridR b m) (c : Fin b) :
    ∃ z : ℤ, ((shiftR b m J a c : ℕ) : ℝ) / m
      = (a c : ℝ) / m + (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1) - z := by
  have hd : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
  have hd0 : (b : ℝ) - 1 ≠ 0 := by rw [← hd]; exact_mod_cast (by omega : b - 1 ≠ 0)
  have hmR : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  obtain ⟨q, hq⟩ := hdiv
  have hqR : (m : ℝ) = ((b : ℝ) - 1) * q := by rw [hq]; push_cast; rw [hd]
  have hac := (mem_gridR.1 ha) c
  unfold shiftR
  by_cases h : (c : ℕ) < b - 1
  · rw [if_pos h]
    have hmd : m / (b - 1) = q := by rw [hq]; exact Nat.mul_div_cancel_left q (by omega)
    rw [hmd]
    refine ⟨((a c + J * c * q) / m : ℕ), ?_⟩
    rw [Int.cast_natCast]
    have e := Nat.mod_add_div (a c + J * c * q) m
    have e' : (((a c + J * c * q) % m : ℕ) : ℝ)
        = (a c : ℝ) + J * c * q - m * (((a c + J * c * q) / m : ℕ) : ℝ) := by
      have := congrArg (Nat.cast : ℕ → ℝ) e; push_cast at this; linarith
    rw [e']
    have hq0 : (q : ℝ) ≠ 0 := by
      intro h0; apply hmR; rw [hqR, h0, mul_zero]
    rw [hqR]; field_simp
  · rw [if_neg h] at hac ⊢
    refine ⟨J, ?_⟩
    have hcl : (c : ℕ) = b - 1 := by have := c.2; omega
    rw [hac, hcl, hd]; push_cast; field_simp; ring

/-- PROOF §8 Step 1: inversion on the grid (exact, `kb < m`) -/
theorem inversionR {b k m : ℕ} (hb : 2 ≤ b) (hm : k * b < m) :
    ((((Ak b k).filter (fun n => Niceness.KNice b k n)).card : ℕ) : ℂ)
      = 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ gridR b m, FR b k m a := by
  have hm0 : 0 < m := lt_of_le_of_lt (Nat.zero_le _) hm
  have hkb : k ≤ k * b := Nat.le_mul_of_pos_right _ (by omega)
  have hmC : (m : ℂ) ^ (b - 1) ≠ 0 := pow_ne_zero _ (by exact_mod_cast hm0.ne')
  have e : ∑ a ∈ gridR b m, FR b k m a = ∑ n ∈ Ak b k, ∑ a ∈ gridR b m,
      ee (∑ c : Fin b, (a c : ℝ) / m * (((cnt b n c : ℤ) - k : ℤ) : ℝ)) := by
    simp_rw [FR_eq]; exact Finset.sum_comm
  rw [e, Finset.mul_sum, Finset.card_filter]; push_cast
  refine Finset.sum_congr rfl fun n hn => ?_
  have hg := grid_char (b := b) hm0 (fun c => (cnt b n c : ℤ) - k)
  push_cast at hg
  rw [hg]
  have hs := sum_cnt_Ak hb hn
  have hle : ∀ c : Fin b, cnt b n c ≤ k * b := fun c => le_of_sum_eq (y := fun c => cnt b n c) hs c
  have hiff : (∀ c : Fin b, (c : ℕ) < b - 1 → (m : ℤ) ∣ ((cnt b n c : ℤ) - k))
      ↔ Niceness.KNice b k n := by
    constructor
    · intro hall
      have heq : (fun c : Fin b => cnt b n c) = fun _ => k := by
        refine eq_last_of_sum ?_ fun c hc => ?_
        · rw [hs, sum_const, card_univ, Fintype.card_fin, smul_eq_mul, mul_comm]
        · have h0 := Int.eq_zero_of_abs_lt_dvd (hall c hc) (by
            have := hle c
            generalize k * b = W at *
            rw [abs_lt]; constructor <;> omega)
          omega
      intro d hd
      exact congrFun heq ⟨d, hd⟩
    · intro hk c _
      have : cnt b n c = k := hk c c.2
      rw [this, sub_self]; exact dvd_zero _
  by_cases h : Niceness.KNice b k n
  · rw [if_pos h, if_pos (hiff.2 h), one_div, inv_mul_cancel₀ hmC]
  · rw [if_neg h, if_neg (mt hiff.1 h), mul_zero]

/-- PROOF §8 Step 2: the symmetry (the `b − 1` major arcs are coherent copies) -/
theorem FR_shift {b k m J : ℕ} (hb : 2 ≤ b) (hdiv : (b - 1) ∣ m) {a : Fin b → ℕ}
    (ha : a ∈ gridR b m) : FR b k m (shiftR b m J a) = FR b k m a := by
  have hm : 0 < m := by
    have := (mem_gridR.1 ha) ⟨0, by omega⟩
    rw [if_pos (by simp; omega)] at this; omega
  have hd : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
  have hd0 : (b : ℝ) - 1 ≠ 0 := by rw [← hd]; exact_mod_cast (by omega : b - 1 ≠ 0)
  rw [FR_eq, FR_eq]
  refine Finset.sum_congr rfl fun n hn => ?_
  -- `Σ_c c (N_c − k) ≡ 0 (mod b − 1)`
  have hmod := (sum_mul_cnt_modEq (n := n) hb).trans (mem_filter.1 hn).2.2
  have hid : ∑ c : Fin b, (c : ℕ) = b * (b - 1) / 2 := by
    rw [Fin.sum_univ_eq_sum_range (fun i => i) b, Finset.sum_range_id]
  obtain ⟨Q, hQ⟩ : ((b - 1 : ℕ) : ℤ) ∣ ∑ c : Fin b, ((c : ℕ) : ℤ) * ((cnt b n c : ℤ) - k) := by
    have h1 := (Nat.ModEq.dvd hmod.symm)
    have e : ∑ c : Fin b, ((c : ℕ) : ℤ) * ((cnt b n c : ℤ) - k)
        = ((∑ c : Fin b, (c : ℕ) * cnt b n c : ℕ) : ℤ) - ((k * (b * (b - 1) / 2) : ℕ) : ℤ) := by
      rw [← hid]; push_cast
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun c _ => by ring
    rw [e]; exact h1
  have hQR : ∑ c : Fin b, ((c : ℕ) : ℝ) * ((cnt b n c : ℝ) - k) = ((b : ℝ) - 1) * (Q : ℝ) := by
    have := congrArg (Int.cast : ℤ → ℝ) hQ
    push_cast at this; rw [this, hd]
  choose z hz using fun c => shiftR_val (J := J) hb hdiv hm ha c
  simp only [Int.cast_sub, Int.cast_natCast]
  have key : ∑ c, ((shiftR b m J a c : ℕ) : ℝ) / m * ((cnt b n c : ℝ) - k)
      = ∑ c, (a c : ℝ) / m * ((cnt b n c : ℝ) - k) + ((J * Q : ℤ) : ℝ)
        + ((-∑ c, z c * ((cnt b n c : ℤ) - k) : ℤ) : ℝ) := by
    simp_rw [hz]
    have h1 : ∑ c : Fin b, (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1) * ((cnt b n c : ℝ) - k)
        = J * Q := by
      rw [show ∑ c : Fin b, (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1) * ((cnt b n c : ℝ) - k)
          = (J : ℝ) / ((b : ℝ) - 1) * ∑ c : Fin b, ((c : ℕ) : ℝ) * ((cnt b n c : ℝ) - k) by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun c _ => by ring]
      rw [hQR]; field_simp
    push_cast
    simp only [add_mul, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib, h1]
    ring
  rw [key, ee_add_intR, ee_add_intR]

theorem shiftR_mem {b m J : ℕ} (hm : 0 < m) {a : Fin b → ℕ} (ha : a ∈ gridR b m) :
    shiftR b m J a ∈ gridR b m := by
  rw [mem_gridR] at *
  intro c
  have := ha c
  unfold shiftR
  split_ifs with h
  · exact Nat.mod_lt _ hm
  · rfl

theorem shiftR_injOn {b m J : ℕ} (hdiv : (b - 1) ∣ m) :
    Set.InjOn (shiftR b m J) (gridR b m : Set (Fin b → ℕ)) := by
  intro a ha a' ha' he
  have h1 := mem_gridR.1 (Finset.mem_coe.1 ha)
  have h2 := mem_gridR.1 (Finset.mem_coe.1 ha')
  funext c
  have hc := congrFun he c
  have h1c := h1 c
  have h2c := h2 c
  unfold shiftR at hc
  by_cases h : (c : ℕ) < b - 1
  · simp only [if_pos h] at hc h1c h2c
    have := Nat.ModEq.add_right_cancel' _ (hc : Nat.ModEq m _ _)
    rw [Nat.ModEq, Nat.mod_eq_of_lt h1c, Nat.mod_eq_of_lt h2c] at this
    exact this
  · simp only [if_neg h] at h1c h2c
    rw [h1c, h2c]

/-- PROOF §8 Step 3, the arithmetic: `Σ_{c<d} ‖ic/d‖² ≥ d/64` for `d ∤ i` -/
theorem sum_dist_ge {d i : ℕ} (hd : 2 ≤ d) (hi : ¬ d ∣ i) :
    (d : ℝ) / 64 ≤ ∑ c ∈ range d, distInt ((i * c : ℕ) / (d : ℝ)) ^ 2 := by
  have hd0 : 0 < d := by omega
  have hz : ∑ c ∈ range d, ee ((c : ℝ) * ((i : ℤ) : ℝ) / d) = 0 := by
    rw [sum_ee_div d hd0 (i : ℤ), if_neg]; exact_mod_cast hi
  have hpt : ∀ c ∈ range d, (2 - 2 * (ee ((c : ℝ) * ((i : ℤ) : ℝ) / d)).re) / (4 * Real.pi ^ 2)
      ≤ distInt ((i * c : ℕ) / (d : ℝ)) ^ 2 := by
    intro c _
    have e : ((i * c : ℕ) : ℝ) / (d : ℝ) = (c : ℝ) * ((i : ℤ) : ℝ) / d := by push_cast; ring
    rw [e, ← norm_sub_one_sq (norm_ee _), div_le_iff₀ (by positivity)]
    have h1 := norm_ee_sub_one_le ((c : ℝ) * ((i : ℤ) : ℝ) / d)
    have h0 := norm_nonneg (ee ((c : ℝ) * ((i : ℤ) : ℝ) / d) - 1)
    have h2 := distInt_nonneg ((c : ℝ) * ((i : ℤ) : ℝ) / d)
    have h3 := mul_self_le_mul_self h0 h1
    nlinarith [Real.pi_pos]
  have hsum := Finset.sum_le_sum hpt
  rw [← Finset.sum_div, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Complex.re_sum, hz,
    Complex.zero_re, mul_zero, sub_zero, sum_const, card_range, nsmul_eq_mul] at hsum
  refine le_trans ?_ hsum
  have hpi : Real.pi ^ 2 < 10 := by nlinarith [Real.pi_lt_d2, Real.pi_pos]
  rw [div_le_div_iff₀ (by norm_num) (by positivity)]
  have : (0 : ℝ) ≤ d := Nat.cast_nonneg d
  nlinarith

/-- the ℓ² triangle inequality for `distInt` -/
theorem l2_dist_triangle {b : ℕ} (x y : Fin b → ℝ) :
    Real.sqrt (∑ c, distInt (x c + y c) ^ 2)
      ≤ Real.sqrt (∑ c, distInt (x c) ^ 2) + Real.sqrt (∑ c, distInt (y c) ^ 2) := by
  set u := fun c => distInt (x c) with hu
  set v := fun c => distInt (y c) with hv
  have hA := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ u v
  have h1 : ∑ c, distInt (x c + y c) ^ 2 ≤ ∑ c, (u c + v c) ^ 2 :=
    Finset.sum_le_sum fun c _ => pow_le_pow_left₀ (distInt_nonneg _) (distInt_add_le _ _) 2
  have h2 : ∑ c, (u c + v c) ^ 2 = ∑ c, u c ^ 2 + 2 * ∑ c, u c * v c + ∑ c, v c ^ 2 := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun c _ => by ring
  have hU : 0 ≤ ∑ c, u c ^ 2 := Finset.sum_nonneg fun c _ => sq_nonneg _
  have hV : 0 ≤ ∑ c, v c ^ 2 := Finset.sum_nonneg fun c _ => sq_nonneg _
  have h3 : ∑ c, (u c + v c) ^ 2 ≤ (Real.sqrt (∑ c, u c ^ 2) + Real.sqrt (∑ c, v c ^ 2)) ^ 2 := by
    rw [h2, add_sq, Real.sq_sqrt hU, Real.sq_sqrt hV]; nlinarith
  calc Real.sqrt (∑ c, distInt (x c + y c) ^ 2)
      ≤ Real.sqrt ((Real.sqrt (∑ c, u c ^ 2) + Real.sqrt (∑ c, v c ^ 2)) ^ 2) :=
        Real.sqrt_le_sqrt (h1.trans h3)
    _ = Real.sqrt (∑ c, u c ^ 2) + Real.sqrt (∑ c, v c ^ 2) :=
        Real.sqrt_sq (by positivity)

/-- the shift moves the ℓ²-distance to `P_J` onto the distance to `0` -/
theorem shift_dist {b m J : ℕ} (hb : 2 ≤ b) (hdiv : (b - 1) ∣ m) (hm : 0 < m) {a : Fin b → ℕ}
    (ha : a ∈ gridR b m) :
    ∑ c : Fin b, distInt ((shiftR b m J a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)) ^ 2
      = ∑ c : Fin b, distInt ((a c : ℝ) / m) ^ 2 := by
  refine Finset.sum_congr rfl fun c _ => ?_
  obtain ⟨z, hz⟩ := shiftR_val (J := J) hb hdiv hm ha c
  rw [hz, show (a c : ℝ) / m + (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1) - z
      - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1) = (a c : ℝ) / m - z by ring, distInt_sub_int]

theorem shiftR_shiftR {b m J J' : ℕ} (hdiv : (b - 1) ∣ m) (hJ : J + J' = b - 1)
    {a : Fin b → ℕ} (ha : a ∈ gridR b m) : shiftR b m J' (shiftR b m J a) = a := by
  funext c
  have hac := (mem_gridR.1 ha) c
  obtain ⟨q, hq⟩ := hdiv
  unfold shiftR
  by_cases h : (c : ℕ) < b - 1
  · rw [if_pos h] at hac ⊢
    rw [if_pos h]
    have hmd : m / (b - 1) = q := by rw [hq]; exact Nat.mul_div_cancel_left q (by omega)
    rw [hmd]
    have e : J * c * q + J' * c * q = c * m := by rw [hq, ← hJ]; ring
    rw [Nat.mod_add_mod, add_assoc, e, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hac]
  · rw [if_neg h] at hac ⊢
    exact hac.symm

/-- the `J`-th major arc (the ℓ²-ball of radius `1/4` around `P_J`) -/
def PJ (b m J : ℕ) (a : Fin b → ℕ) : Prop :=
  ∑ c : Fin b, distInt ((a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)) ^ 2 ≤ 1 / 16

noncomputable instance (b m J : ℕ) : DecidablePred (PJ b m J) := Classical.decPred _

/-- two major arcs `J < J' < b − 1` are disjoint once `b − 1 ≥ 17` -/
theorem PJ_disj {b m J J' : ℕ} (hb : 18 ≤ b) (hJJ : J < J') (hJ' : J' < b - 1) {a : Fin b → ℕ}
    (h1 : PJ b m J a) (h2 : PJ b m J' a) : False := by
  have tri := l2_dist_triangle (fun c : Fin b => (a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1))
    (fun c => -((a c : ℝ) / m - (J' * (c : ℕ) : ℝ) / ((b : ℝ) - 1)))
  simp only [distInt_neg] at tri
  have q16 : Real.sqrt (1 / 16) = 1 / 4 := by
    rw [show (1 / 16 : ℝ) = (1 / 4) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have e1 := Real.sqrt_le_sqrt h1
  have e2 := Real.sqrt_le_sqrt h2
  rw [q16] at e1 e2
  have hconv : ∀ c : Fin b, (a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)
      + -((a c : ℝ) / m - (J' * (c : ℕ) : ℝ) / ((b : ℝ) - 1))
      = (((J' - J) * (c : ℕ) : ℕ) : ℝ) / ((b - 1 : ℕ) : ℝ) := by
    intro c
    rw [Nat.cast_mul, Nat.cast_sub hJJ.le, Nat.cast_sub (by omega : 1 ≤ b)]; push_cast; ring
  simp only [hconv] at tri
  set S := ∑ c : Fin b, distInt ((((J' - J) * (c : ℕ) : ℕ) : ℝ) / ((b - 1 : ℕ) : ℝ)) ^ 2 with hS
  have hS0 : 0 ≤ S := Finset.sum_nonneg fun c _ => sq_nonneg _
  have hsq : S ≤ 1 / 4 := by
    have h := tri.trans (add_le_add e1 e2)
    have := Real.sq_sqrt hS0
    nlinarith [Real.sqrt_nonneg S]
  have hnd : ¬ (b - 1) ∣ (J' - J) := fun h =>
    absurd (Nat.le_of_dvd (by omega) h) (by omega)
  have hge := sum_dist_ge (d := b - 1) (i := J' - J) (by omega) hnd
  have hsub : ∑ c ∈ range (b - 1), distInt ((((J' - J) * c : ℕ) : ℝ) / ((b - 1 : ℕ) : ℝ)) ^ 2
      ≤ S := by
    rw [hS, Fin.sum_univ_eq_sum_range
      (fun c => distInt ((((J' - J) * c : ℕ) : ℝ) / ((b - 1 : ℕ) : ℝ)) ^ 2) b]
    exact Finset.sum_le_sum_of_subset_of_nonneg (fun x hx => by simp at hx ⊢; omega)
      (fun _ _ _ => sq_nonneg _)
  have h17 : (17 : ℝ) ≤ ((b - 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 17 ≤ b - 1)
  linarith

/-- PROOF §8 Step 3: the grid is `b − 1` disjoint copies of the major arc at `0` and the minor set -/
theorem grid_decomp {b k m : ℕ} (hb : 18 ≤ b) (hdiv : (b - 1) ∣ m) (hm : 0 < m) :
    ∑ a ∈ gridR b m, FR b k m a
      = ((b : ℂ) - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a
        + ∑ a ∈ (gridR b m).filter (Minor b m), FR b k m a := by
  have hb2 : 2 ≤ b := by omega
  -- each shifted major arc carries the same sum
  have hJsum : ∀ J < b - 1, ∑ a ∈ (gridR b m).filter (PJ b m J), FR b k m a
      = ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a := by
    intro J hJ
    symm
    refine Finset.sum_nbij' (shiftR b m J) (shiftR b m (b - 1 - J)) ?_ ?_ ?_ ?_ ?_
    · intro a ha
      rw [mem_filter] at ha ⊢
      refine ⟨shiftR_mem hm ha.1, ?_⟩
      unfold PJ; rw [shift_dist hb2 hdiv hm ha.1]; exact ha.2
    · intro a ha
      rw [mem_filter] at ha ⊢
      refine ⟨shiftR_mem hm ha.1, ?_⟩
      have e := shift_dist (J := J) hb2 hdiv hm (shiftR_mem (J := b - 1 - J) hm ha.1)
      rw [shiftR_shiftR hdiv (by omega : (b - 1 - J) + J = b - 1) ha.1] at e
      unfold Major0; rw [← e]; exact ha.2
    · intro a ha; exact shiftR_shiftR hdiv (by omega) (mem_filter.1 ha).1
    · intro a ha; exact shiftR_shiftR hdiv (by omega) (mem_filter.1 ha).1
    · intro a ha; exact (FR_shift hb2 hdiv (mem_filter.1 ha).1).symm
  -- every grid point is in exactly one major arc or minor
  have hpt : ∀ a ∈ gridR b m, FR b k m a = ∑ J ∈ range (b - 1),
      (if PJ b m J a then FR b k m a else 0) + (if Minor b m a then FR b k m a else 0) := by
    intro a _
    by_cases hmin : Minor b m a
    · rw [if_pos hmin, Finset.sum_eq_zero, zero_add]
      intro J hJ; rw [if_neg]; unfold PJ; exact not_le.2 (hmin J (mem_range.1 hJ))
    · rw [if_neg hmin, add_zero]
      unfold Minor at hmin; push_neg at hmin
      obtain ⟨J, hJ, hle⟩ := hmin
      have hP : PJ b m J a := hle
      rw [Finset.sum_eq_single_of_mem J (mem_range.2 hJ), if_pos hP]
      intro J' hJ' hne; rw [if_neg]; intro h'
      rcases lt_or_gt_of_ne hne with h | h
      · exact PJ_disj hb h hJ h' hP
      · exact PJ_disj hb h (mem_range.1 hJ') hP h'
  rw [Finset.sum_congr rfl hpt, Finset.sum_add_distrib, Finset.sum_comm, ← Finset.sum_filter]
  simp_rw [← Finset.sum_filter]
  rw [Finset.sum_congr rfl fun J hJ => hJsum J (mem_range.1 hJ), sum_const, card_range,
    nsmul_eq_mul, Nat.cast_sub (by omega : 1 ≤ b), Nat.cast_one]

/-- `|μ_θ|² ≤ 1 − 16 Σ_c ‖θ_c‖²/b²` when the last phase is `0` -/
theorem norm_lmean_sq_le {b : ℕ} (hb : 1 ≤ b) (θ : Fin b → ℝ)
    (hlast : ∀ c : Fin b, (c : ℕ) = b - 1 → θ c = 0) :
    ‖lmean b (fth θ)‖ ^ 2 ≤ 1 - 16 * (∑ c, distInt (θ c) ^ 2) / (b : ℝ) ^ 2 := by
  set w : ℂ := ∑ c : Fin b, ee (θ c) with hw
  have hl : lmean b (fth θ) = (b : ℂ)⁻¹ * w := by
    unfold lmean; congr 1
    rw [← Fin.sum_univ_eq_sum_range (fth θ) b]; simp only [fth_fin]; exact hw.symm
  set c₀ : Fin b := ⟨b - 1, by omega⟩
  have h1 : ee (θ c₀) = 1 := by rw [hlast c₀ rfl]; exact ee_zeroR
  have hw1 : w - 1 = ∑ c ∈ univ.erase c₀, ee (θ c) := by
    rw [hw, ← Finset.add_sum_erase _ _ (mem_univ c₀), h1]; ring
  have hn1 : ‖w - 1‖ ≤ (b : ℝ) - 1 := by
    rw [hw1]; refine (norm_sum_le _ _).trans ?_
    simp only [norm_ee, sum_const, card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one]
    rw [Nat.cast_sub hb]; simp
  have hS : ∑ c : Fin b, ‖ee (θ c) - 1‖ ^ 2 = 2 * b - 2 * w.re := by
    simp only [norm_sub_one_sq (norm_ee _)]
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, hw, Complex.re_sum]; simp; ring
  have hD : 16 * ∑ c, distInt (θ c) ^ 2 ≤ ∑ c : Fin b, ‖ee (θ c) - 1‖ ^ 2 := by
    rw [Finset.mul_sum]; refine Finset.sum_le_sum fun c _ => ?_
    have h4 := four_distInt_le_norm_ee_sub_one (θ c)
    have h5 := distInt_nonneg (θ c)
    nlinarith [mul_self_le_mul_self (by positivity) h4]
  have hW : ‖w‖ ^ 2 = ‖w - 1‖ ^ 2 + 2 * w.re - 1 := by
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im, sub_zero]; ring
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  have hb1 : (0 : ℝ) ≤ (b : ℝ) - 1 := by
    have : (1 : ℝ) ≤ b := by exact_mod_cast hb
    linarith
  have hsq : ‖w - 1‖ ^ 2 ≤ ((b : ℝ) - 1) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hn1 2
  have key : ‖w‖ ^ 2 ≤ (b : ℝ) ^ 2 - 16 * ∑ c, distInt (θ c) ^ 2 := by nlinarith
  rw [hl, norm_mul, norm_inv, Complex.norm_natCast, mul_pow, inv_pow,
    show (1 : ℝ) - 16 * (∑ c, distInt (θ c) ^ 2) / (b : ℝ) ^ 2
      = ((b : ℝ) ^ 2 - 16 * ∑ c, distInt (θ c) ^ 2) / (b : ℝ) ^ 2 by field_simp,
    inv_mul_eq_div]
  exact div_le_div_of_nonneg_right key (by positivity)

/-! ### Step 4: the pieces of `major0_lower` (leg R, runner VR) -/

theorem congR_iff {b N₁ r t : ℕ} :
    CongR b N₁ r t ↔ (N₁ + t) ^ 2 + (N₁ + t) ^ 3 ≡ r [MOD b - 1] := by
  unfold CongR; rw [Nat.ModEq.comm, Nat.modEq_iff_dvd]

/-- `A` is the class with the residue of `KFeasible` -/
theorem Ak_eq_image {b k N₁ M w₂ w₃ : ℕ} (hb : 2 ≤ b) (C : ClassData b (k * b) N₁ M w₂ w₃) :
    Ak b k = ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).image (fun t => N₁ + t) := by
  ext n
  simp only [Ak, mem_filter, mem_range, mem_image]
  constructor
  · rintro ⟨-, hlen, hmod⟩
    obtain ⟨h1, h2⟩ := (C.mem n).1 hlen
    refine ⟨n - N₁, ⟨by omega, ?_⟩, by omega⟩
    rw [congR_iff, Nat.add_sub_cancel' h1]; exact hmod
  · rintro ⟨t, ⟨ht, hc⟩, rfl⟩
    have hlen := (C.mem (N₁ + t)).2 ⟨by omega, by omega⟩
    exact ⟨n_lt_of_len hb hlen, hlen, congR_iff.1 hc⟩

theorem sum_Ak {β : Type*} [AddCommMonoid β] {b k N₁ M w₂ w₃ : ℕ} (hb : 2 ≤ b)
    (C : ClassData b (k * b) N₁ M w₂ w₃) (g : ℕ → β) :
    ∑ n ∈ Ak b k, g n
      = ∑ t ∈ (range M).filter (CongR b N₁ (k * (b * (b - 1) / 2))), g (N₁ + t) := by
  rw [Ak_eq_image hb C, Finset.sum_image (fun x _ y _ h => by simpa using h)]

theorem card_Ak {b k N₁ M w₂ w₃ : ℕ} (hb : 2 ≤ b) (C : ClassData b (k * b) N₁ M w₂ w₃) :
    (Ak b k).card = ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).card := by
  rw [Ak_eq_image hb C, Finset.card_image_of_injective _ (add_right_injective N₁)]

/-- `|A| ≥ ⌊M/(b−1)⌋`: the residue class of a feasible witness meets every block of `b − 1` -/
theorem card_S_ge {b k N₁ M w₂ w₃ : ℕ} (hb : 2 ≤ b) (C : ClassData b (k * b) N₁ M w₂ w₃)
    (hF : Niceness.KFeasible b k) :
    M / (b - 1) ≤ ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).card := by
  obtain ⟨n, hlen, hmod⟩ := hF
  obtain ⟨h1, h2⟩ := (C.mem n).1 hlen
  have hd0 : 0 < b - 1 := by omega
  have hρ : (n - N₁) % (b - 1) < b - 1 := Nat.mod_lt _ hd0
  have hcard := Finset.card_le_card_of_injOn (s := range (M / (b - 1)))
    (t := (range M).filter (CongR b N₁ (k * (b * (b - 1) / 2))))
    (fun j => (n - N₁) % (b - 1) + j * (b - 1)) ?_ ?_
  · simpa using hcard
  · intro j hj
    have hj' : j < M / (b - 1) := mem_range.1 (Finset.mem_coe.1 hj)
    rw [Finset.mem_coe, mem_filter, mem_range]
    beta_reduce
    refine ⟨?_, ?_⟩
    · have : (j + 1) * (b - 1) ≤ M :=
        (Nat.mul_le_mul_right _ hj').trans (Nat.div_mul_le_self M (b - 1))
      have e : (j + 1) * (b - 1) = j * (b - 1) + (b - 1) := by ring
      generalize (n - N₁) % (b - 1) = ρ at hρ ⊢
      generalize (j + 1) * (b - 1) = P at this e
      generalize j * (b - 1) = Q at e ⊢
      omega
    · rw [congR_iff]
      have e2 : (n - N₁) % (b - 1) + j * (b - 1) ≡ (n - N₁) % (b - 1) [MOD b - 1] :=
        Nat.add_mul_mod_self_right _ _ _
      have e1 : (n - N₁) % (b - 1) ≡ n - N₁ [MOD b - 1] := Nat.mod_modEq _ _
      have hc := Nat.ModEq.add_left N₁ (e2.trans e1)
      rw [Nat.add_sub_cancel' h1] at hc
      exact ((hc.pow 2).add (hc.pow 3)).trans hmod
  · intro j _ j' _ h
    simp only at h
    have : j * (b - 1) = j' * (b - 1) := by omega
    exact Nat.eq_of_mul_eq_mul_right hd0 this

/-- the frequencies of the major arc at `0` -/
def PR (b : ℕ) (θ : Fin b → ℝ) : Prop := ∑ c, distInt (θ c) ^ 2 ≤ 1 / 16

/-- `Φ_R(u) = m^(−(b−1)) Σ_{a ∈ Major0} e(Σ_c (a_c/m) u_c)` -/
noncomputable def PhiR (b m : ℕ) (u : Fin b → ℤ) : ℂ :=
  ∑ a ∈ (gridR b m).filter (Major0 b m), (1 / (m : ℂ) ^ (b - 1)) * ee (∑ c, (a c : ℝ) / m * (u c : ℝ))

theorem card_le_grid {b m : ℕ} (p : (Fin b → ℕ) → Prop) [DecidablePred p] :
    (((gridR b m).filter p).card : ℝ) * (1 / (m : ℝ) ^ (b - 1)) ≤ 1 := by
  have hc : (((gridR b m).filter p).card : ℝ) ≤ (m : ℝ) ^ (b - 1) := by
    have := Finset.card_filter_le (gridR b m) p
    rw [card_gridR] at this; exact_mod_cast this
  rcases eq_or_lt_of_le (pow_nonneg (Nat.cast_nonneg m : (0 : ℝ) ≤ m) (b - 1)) with h0 | h0
  · rw [← h0]; simp
  · rw [mul_one_div, div_le_one h0]; exact hc

theorem trig_PhiR {b m : ℕ} : TrigRep b (PR b) 1 (PhiR b m) := by
  refine ⟨{a // a ∈ (gridR b m).filter (Major0 b m)}, inferInstance, fun i c => (i.1 c : ℝ) / m,
    fun _ => 1 / (m : ℂ) ^ (b - 1), fun i => (mem_filter.1 i.2).2, ?_, fun u => ?_⟩
  · rw [sum_const, card_univ, Fintype.card_coe, nsmul_eq_mul]
    have : ‖(1 : ℂ) / (m : ℂ) ^ (b - 1)‖ = 1 / (m : ℝ) ^ (b - 1) := by
      rw [norm_div, norm_one, norm_pow, Complex.norm_natCast]
    rw [this]; exact card_le_grid _
  · unfold PhiR
    exact (Finset.sum_coe_sort ((gridR b m).filter (Major0 b m))
      (fun a => 1 / (m : ℂ) ^ (b - 1) * ee (∑ c, (a c : ℝ) / m * (u c : ℝ)))).symm

/-- the frequencies of the major arc satisfy the hypothesis of the comparison with `G = ℒ + 17` -/
theorem PR_ok {b : ℕ} (hb : 2 ≤ b) {θ : Fin b → ℝ} (h : PR b θ) :
    Real.log b + 5 + 5 * Real.sqrt (Sq b (fth θ)) ≤ ((Nat.log 2 b + 17 : ℕ) : ℝ) := by
  have hSq : Sq b (fth θ) ≤ (Real.pi / 2) ^ 2 := by
    unfold Sq; rw [← Fin.sum_univ_eq_sum_range (fun c => ‖fth θ c - 1‖ ^ 2) b]
    simp only [fth_fin]
    calc ∑ c, ‖ee (θ c) - 1‖ ^ 2 ≤ ∑ c, (2 * Real.pi) ^ 2 * distInt (θ c) ^ 2 :=
          Finset.sum_le_sum fun c _ => by
            have h1 := norm_ee_sub_one_le (θ c)
            have h2 := norm_nonneg (ee (θ c) - 1)
            rw [← mul_pow]; exact pow_le_pow_left₀ h2 (by linarith) 2
      _ = (2 * Real.pi) ^ 2 * ∑ c, distInt (θ c) ^ 2 := by rw [Finset.mul_sum]
      _ ≤ (2 * Real.pi) ^ 2 * (1 / 16) := mul_le_mul_of_nonneg_left h (by positivity)
      _ = (Real.pi / 2) ^ 2 := by ring
  have hsq : Real.sqrt (Sq b (fth θ)) ≤ Real.pi / 2 := by
    rw [show Real.pi / 2 = Real.sqrt ((Real.pi / 2) ^ 2) from
      (Real.sqrt_sq (by positivity)).symm]
    exact Real.sqrt_le_sqrt hSq
  have hlog : Real.log b ≤ (Nat.log 2 b : ℝ) + 1 := by
    have h1 : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
    have h2 : Real.log b < ((Nat.log 2 b + 1 : ℕ) : ℝ) * Real.log 2 := by
      rw [← Real.log_pow]
      exact Real.log_lt_log (by exact_mod_cast (by omega : 0 < b)) (by exact_mod_cast h1)
    have h3 : Real.log 2 < 1 := by have := Real.log_two_lt_d9; norm_num at this; linarith
    have h4 : (0 : ℝ) ≤ ((Nat.log 2 b + 1 : ℕ) : ℝ) := Nat.cast_nonneg _
    have h5 := mul_le_mul_of_nonneg_left h3.le h4
    push_cast at h2 h5 ⊢
    linarith
  push_cast
  nlinarith [Real.pi_lt_d2]

/-- the model over the whole grid picks the single composition `y = k·1 − e` -/
theorem model_full {b k m N D : ℕ} (hb : 2 ≤ b) (hm : k * b < m) (e : Fin b → ℕ)
    (he : ∑ c, e c = 4 * D) (hDk : 4 * D ≤ k) (hN : N + 4 * D = k * b) :
    ∑ y ∈ (univ : Finset (Fin b)).piAntidiag N, (Mult b N y : ℂ) *
        (1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ gridR b m,
          ee (∑ c, (a c : ℝ) / m * (((y c : ℤ) + e c - k : ℤ) : ℝ)))
      = (Mult b N (fun c => k - e c) : ℂ) := by
  have hm0 : 0 < m := lt_of_le_of_lt (Nat.zero_le _) hm
  have hkb : k ≤ k * b := Nat.le_mul_of_pos_right _ (by omega)
  have hmC : (m : ℂ) ^ (b - 1) ≠ 0 := pow_ne_zero _ (by exact_mod_cast hm0.ne')
  have hec : ∀ c, e c ≤ k := fun c => (le_of_sum_eq he c).trans hDk
  obtain ⟨ys, hysd⟩ : ∃ ys : Fin b → ℕ, ys = fun c => k - e c := ⟨_, rfl⟩
  rw [← hysd]
  have hysum : ∑ c, ys c = N := by
    rw [hysd, Finset.sum_tsub_distrib _ (fun c _ => hec c), he, sum_const, card_univ,
      Fintype.card_fin, smul_eq_mul]
    have : b * k = k * b := mul_comm _ _
    omega
  have hys : ys ∈ (univ : Finset (Fin b)).piAntidiag N := by
    rw [mem_piAntidiag]; exact ⟨hysum, fun _ _ => mem_univ _⟩
  rw [Finset.sum_eq_single_of_mem ys hys]
  · rw [grid_char hm0, if_pos, one_div, inv_mul_cancel₀ hmC, mul_one]
    intro c _
    have : ((ys c : ℕ) : ℤ) + e c - k = 0 := by
      rw [hysd]; simp only; rw [Nat.cast_sub (hec c)]; ring
    rw [this]; exact dvd_zero _
  · intro y hy hne
    rw [grid_char hm0, if_neg, mul_zero, mul_zero]
    intro hall; apply hne
    have hyN := (mem_piAntidiag.1 hy).1
    refine eq_last_of_sum (by rw [hyN, hysum]) fun c hc => ?_
    have hyc := le_of_sum_eq hyN c
    have hecD := le_of_sum_eq he c
    have h0 := Int.eq_zero_of_abs_lt_dvd (hall c hc) (by
      generalize k * b = W at *
      rw [abs_lt]; constructor <;> omega)
    rw [hysd]; simp only
    omega

/-- `19/20` of `P₀` survives at `y = k·1 − e` -/
theorem mult_ys {b k N D : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) (e : Fin b → ℕ)
    (he : ∑ c, e c = 4 * D) (hD : 20 * (4 * D) ^ 2 ≤ k)
    (hys : (fun c => k - e c) ∈ (univ : Finset (Fin b)).piAntidiag N) :
    19 / 20 * P0 b k N ≤ Mult b N (fun c => k - e c) := by
  have hDk : 4 * D ≤ k := le_trans (by nlinarith) hD
  have hec : ∀ c, e c ≤ k := fun c => (le_of_sum_eq he c).trans hDk
  have hsq : ∑ c, (((k - e c : ℕ) : ℝ) - k) ^ 2 = ∑ c, ((e c : ℕ) : ℝ) ^ 2 := by
    refine Finset.sum_congr rfl fun c _ => ?_; rw [Nat.cast_sub (hec c)]; ring
  have hsum : ∑ c, ((e c : ℕ) : ℝ) = ((4 * D : ℕ) : ℝ) := by rw [← he]; push_cast; rfl
  have hS : ∑ c, ((e c : ℕ) : ℝ) ^ 2 ≤ ((4 * D : ℕ) : ℝ) ^ 2 := by
    calc ∑ c, ((e c : ℕ) : ℝ) ^ 2 ≤ ∑ c, ((e c : ℕ) : ℝ) * ((4 * D : ℕ) : ℝ) :=
          Finset.sum_le_sum fun c _ => by
            rw [sq]; exact mul_le_mul_of_nonneg_left (by exact_mod_cast le_of_sum_eq he c)
              (Nat.cast_nonneg _)
      _ = ((4 * D : ℕ) : ℝ) ^ 2 := by rw [← Finset.sum_mul, hsum, sq]
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  have hD' : 20 * ((4 * D : ℕ) : ℝ) ^ 2 ≤ k := by exact_mod_cast hD
  have hs : ∑ c, (((k - e c : ℕ) : ℝ) - k) ^ 2 ≤ k := by rw [hsq]; nlinarith
  have hm := mult_ge hk hN hys hs
  have hP0 := P0_nonneg b k N
  have h20 : (∑ c, (((k - e c : ℕ) : ℝ) - k) ^ 2) / k ≤ 1 / 20 := by
    rw [hsq, div_le_div_iff₀ hkR (by norm_num)]; nlinarith
  have := mul_le_mul_of_nonneg_left h20 hP0
  nlinarith

/-- the model off the major arc is exponentially small -/
theorem model_off {b k m N : ℕ} (hb : 2 ≤ b) (hm : 0 < m) (e : Fin b → ℕ) {τ : ℝ} (hτ0 : 0 ≤ τ)
    (hτ : ∀ x : ℝ, 0 ≤ x → x ^ 2 ≤ 1 - 1 / (b : ℝ) ^ 2 → x ^ N ≤ τ) :
    ‖∑ y ∈ (univ : Finset (Fin b)).piAntidiag N, (Mult b N y : ℂ) *
        (1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
          ee (∑ c, (a c : ℝ) / m * (((y c : ℤ) + e c - k : ℤ) : ℝ)))‖ ≤ τ := by
  have hpt : ∀ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
      ∑ y ∈ (univ : Finset (Fin b)).piAntidiag N, (Mult b N y : ℂ) *
        (1 / (m : ℂ) ^ (b - 1) * ee (∑ c, (a c : ℝ) / m * (((y c : ℤ) + e c - k : ℤ) : ℝ)))
      = 1 / (m : ℂ) ^ (b - 1) * (ee (∑ c, (a c : ℝ) / m * ((e c : ℝ) - k))
          * lmean b (fth (fun c => (a c : ℝ) / m)) ^ N) := by
    intro a _
    rw [lmean_pow_fth (by omega), Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun y _ => ?_
    have : ∑ c, (a c : ℝ) / m * (((y c : ℤ) + e c - k : ℤ) : ℝ)
        = ∑ c, (a c : ℝ) / m * (y c : ℝ) + ∑ c, (a c : ℝ) / m * ((e c : ℝ) - k) := by
      rw [← Finset.sum_add_distrib]; refine Finset.sum_congr rfl fun c _ => ?_; push_cast; ring
    rw [this, ee_add]; ring
  have e1 : ∑ y ∈ (univ : Finset (Fin b)).piAntidiag N, (Mult b N y : ℂ) *
        (1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
          ee (∑ c, (a c : ℝ) / m * (((y c : ℤ) + e c - k : ℤ) : ℝ)))
      = ∑ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
          ∑ y ∈ (univ : Finset (Fin b)).piAntidiag N, (Mult b N y : ℂ) *
            (1 / (m : ℂ) ^ (b - 1) * ee (∑ c, (a c : ℝ) / m * (((y c : ℤ) + e c - k : ℤ) : ℝ))) := by
    simp_rw [Finset.mul_sum]; exact Finset.sum_comm
  rw [e1, Finset.sum_congr rfl hpt]
  refine (norm_sum_le _ _).trans ?_
  have hWn : ‖(1 : ℂ) / (m : ℂ) ^ (b - 1)‖ = 1 / (m : ℝ) ^ (b - 1) := by
    rw [norm_div, norm_one, norm_pow, Complex.norm_natCast]
  have hb1 : ∀ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
      ‖1 / (m : ℂ) ^ (b - 1) * (ee (∑ c, (a c : ℝ) / m * ((e c : ℝ) - k))
          * lmean b (fth (fun c => (a c : ℝ) / m)) ^ N)‖ ≤ 1 / (m : ℝ) ^ (b - 1) * τ := by
    intro a ha
    rw [norm_mul, norm_mul, norm_ee, one_mul, norm_pow, hWn]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    have ha' := mem_filter.1 ha
    have hlast : ∀ c : Fin b, (c : ℕ) = b - 1 → (fun c => (a c : ℝ) / m) c = 0 := by
      intro c hc
      have := (mem_gridR.1 ha'.1) c
      rw [if_neg (by omega)] at this
      simp [this]
    have h1 := norm_lmean_sq_le (by omega) _ hlast
    beta_reduce at h1
    have h2 : 1 < 16 * ∑ c, distInt ((a c : ℝ) / m) ^ 2 := by
      have := ha'.2; unfold Major0 at this; push_neg at this; linarith
    refine hτ _ (norm_nonneg _) (h1.trans ?_)
    have hbp : (0 : ℝ) < (b : ℝ) ^ 2 := by positivity
    rw [sub_le_sub_iff_left]
    exact div_le_div_of_nonneg_right h2.le hbp.le
  refine (Finset.sum_le_sum hb1).trans ?_
  rw [sum_const, nsmul_eq_mul, ← mul_assoc]
  calc _ ≤ 1 * τ := mul_le_mul_of_nonneg_right (card_le_grid _) hτ0
    _ = τ := one_mul τ

/-- `x^N ≤ 1/(4K^(b−1))` when `|x|² ≤ 1 − 1/b²` and `N` is large -/
theorem tail_real {b K N q : ℕ} (hb : 1 ≤ b) (hK : 1 ≤ K) (hN : 2 * (b ^ 2 * q) ≤ N)
    (hq : 4 * K ^ (b - 1) ≤ 2 ^ q) (x : ℝ) (hx0 : 0 ≤ x) (hx : x ^ 2 ≤ 1 - 1 / (b : ℝ) ^ 2) :
    x ^ N ≤ 1 / (4 * (K : ℝ) ^ (b - 1)) := by
  have hbR : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have hy0 : 0 ≤ 1 / (b : ℝ) ^ 2 := by positivity
  have hy1 : 1 / (b : ℝ) ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
  have hx1 : x ≤ 1 := by nlinarith
  have h1 : x ^ N ≤ x ^ (2 * (b ^ 2 * q)) := pow_le_pow_of_le_one hx0 hx1 hN
  have h2 : x ^ (2 * (b ^ 2 * q)) = ((x ^ 2) ^ (b ^ 2)) ^ q := by rw [← pow_mul, ← pow_mul]
  have h3 : (x ^ 2) ^ (b ^ 2) ≤ (1 - 1 / (b : ℝ) ^ 2) ^ (b ^ 2) :=
    pow_le_pow_left₀ (by positivity) hx _
  have h4 : (1 - 1 / (b : ℝ) ^ 2) ^ (b ^ 2) ≤ 1 / 2 := by
    have := one_sub_pow_le hy0 hy1 (b ^ 2)
    have e : ((b ^ 2 : ℕ) : ℝ) * (1 / (b : ℝ) ^ 2) = 1 := by
      push_cast; field_simp
    rw [e] at this
    have hp : 0 ≤ (1 - 1 / (b : ℝ) ^ 2) ^ (b ^ 2) := pow_nonneg (by linarith) _
    linarith
  have h5 : (1 / 2 : ℝ) ^ q ≤ 1 / (4 * (K : ℝ) ^ (b - 1)) := by
    rw [div_pow, one_pow]
    have hq' : 4 * (K : ℝ) ^ (b - 1) ≤ (2 : ℝ) ^ q := by exact_mod_cast hq
    have hK' : (0 : ℝ) < 4 * (K : ℝ) ^ (b - 1) := by
      have : (1 : ℝ) ≤ K := by exact_mod_cast hK
      positivity
    exact one_div_le_one_div_of_le hK' hq'
  calc x ^ N ≤ _ := h1
    _ = _ := h2
    _ ≤ (1 / 2) ^ q := pow_le_pow_left₀ (by positivity) (h3.trans h4) q
    _ ≤ _ := h5

/-- the exponent of the tail (the master inequality `b³λ² ≤ 25k`) -/
theorem tail_num {b k : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k) :
    2 * (b ^ 2 * (3 + (Nat.log 2 b + 1) * lamV b k * b)) ≤ k * (b - 1) ∧
      4 * (k * b) ^ (b - 1) ≤ 2 ^ (3 + (Nat.log 2 b + 1) * lamV b k * b) := by
  obtain ⟨hL, -, -, -, hb2⟩ := sizeV hG (by omega : Nat.log 2 b + 5 ≤ Nat.log 2 b + 17)
  have hb4 : 4 ≤ b := le_trans (by norm_num : 4 ≤ 2 ^ 2)
    ((Nat.pow_le_pow_right (by norm_num) (by norm_num : 2 ≤ 5364)).trans hb2)
  obtain ⟨-, hl5, hkbl⟩ := YV_pow (by omega) hk
  have hmas := k_master hb4 hk
  have hk1 : 1 ≤ k := le_trans (Nat.one_le_pow _ _ (by omega)) hk
  have hb2L : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
  generalize Nat.log 2 b = L at *
  generalize lamV b k = l at *
  have hb100 : 100 * (L + 1) + 3 ≤ b := by
    have h1 : (L + 17) ^ 2 ≤ (L + 17) ^ 447 := Nat.pow_le_pow_right (by omega) (by norm_num)
    have h2 : 103 * (L + 17) ≤ (L + 17) * (L + 17) := Nat.mul_le_mul_right _ (by omega)
    have h3 : (L + 17) ^ 2 = (L + 17) * (L + 17) := sq _
    omega
  have K1 : 12 * b + 4 * b ^ 2 * (L + 1) * l ≤ k := by
    have hbl : 100 * (L + 1) + 3 ≤ b * l := hb100.trans (Nat.le_mul_of_pos_right _ (by omega))
    have a1 : b ^ 2 * l * (100 * (L + 1) + 3) ≤ b ^ 2 * l * (b * l) := Nat.mul_le_mul_left _ hbl
    have a2 : 300 * b ≤ 3 * (b ^ 2 * l) := by
      have : 100 ≤ b * l := by omega
      calc 300 * b = 3 * (b * 100) := by ring
        _ ≤ 3 * (b * (b * l)) := by gcongr
        _ = 3 * (b ^ 2 * l) := by ring
    have a3 : b ^ 3 * l ^ 2 = b ^ 2 * l * (b * l) := by ring
    have a4 : 25 * (12 * b + 4 * b ^ 2 * (L + 1) * l) = 300 * b + 100 * (b ^ 2 * l * (L + 1)) := by
      ring
    have a5 : b ^ 2 * l * (100 * (L + 1) + 3) = 100 * (b ^ 2 * l * (L + 1)) + 3 * (b ^ 2 * l) := by
      ring
    omega
  constructor
  · have e : 2 * (2 * (b ^ 2 * (3 + (L + 1) * l * b)))
        = b * (12 * b + 4 * b ^ 2 * (L + 1) * l) := by ring
    have f1 : b * (12 * b + 4 * b ^ 2 * (L + 1) * l) ≤ b * k := Nat.mul_le_mul_left _ K1
    have f2 : b * k ≤ 2 * (k * (b - 1)) := by
      have : b ≤ 2 * (b - 1) := by omega
      calc b * k ≤ (2 * (b - 1)) * k := Nat.mul_le_mul_right _ this
        _ = 2 * (k * (b - 1)) := by ring
    omega
  · have hkb1 : 1 ≤ k * b := Nat.mul_pos (by omega) (by omega)
    calc 4 * (k * b) ^ (b - 1) ≤ 4 * (k * b) ^ b :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hkb1 (by omega))
      _ ≤ 4 * (b ^ l) ^ b := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hkbl _)
      _ ≤ 4 * ((2 ^ (L + 1)) ^ l) ^ b :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.pow_le_pow_left hb2L.le _) _)
      _ = 2 ^ (2 + (L + 1) * l * b) := by rw [← pow_mul, ← pow_mul, pow_add, mul_assoc (L + 1)]; norm_num
      _ ≤ 2 ^ (3 + (L + 1) * l * b) := Nat.pow_le_pow_right (by norm_num) (by omega)

/-- the comparison error against `|A|·(kb)^(−(b−1))/4` -/
theorem err_num {b k : ℕ} (hb : 2 ≤ b) (hk : b ^ 4 ≤ k) :
    8 * b * (k * b) ^ (b - 1) ≤ b ^ (YV b k - 2) := by
  obtain ⟨hY, -, -⟩ := YV_pow hb hk
  have hY2 : 2 ≤ YV b k := by unfold YV; omega
  have e1 : b ^ YV b k = b ^ 2 * b ^ (YV b k - 2) := by rw [← pow_add]; congr 1; omega
  have hkb : 1 ≤ k * b :=
    Nat.mul_pos (lt_of_lt_of_le (Nat.one_le_pow _ _ (by omega)) hk) (by omega)
  have h8 : 8 * b * b ^ 2 ≤ b ^ 8 := by
    have : 8 ≤ b ^ 5 := le_trans (by norm_num : 8 ≤ 2 ^ 5) (Nat.pow_le_pow_left hb 5)
    calc 8 * b * b ^ 2 ≤ b ^ 5 * b * b ^ 2 := by gcongr
      _ = b ^ 8 := by ring
  have h1 : (k * b) ^ (b - 1) ≤ (k * b) ^ (b + 1) := Nat.pow_le_pow_right hkb (by omega)
  have : b ^ 2 * (8 * b * (k * b) ^ (b - 1)) ≤ b ^ 2 * b ^ (YV b k - 2) := by
    rw [← e1]
    calc b ^ 2 * (8 * b * (k * b) ^ (b - 1)) = (8 * b * b ^ 2) * (k * b) ^ (b - 1) := by ring
      _ ≤ b ^ 8 * (k * b) ^ (b + 1) := Nat.mul_le_mul h8 h1
      _ ≤ b ^ YV b k := hY
  exact Nat.le_of_mul_le_mul_left this (by positivity)

theorem err_real {b K M S Y : ℕ} (hb : 1 ≤ b) (hK : 1 ≤ K) (hM : M ≤ 2 * b * S)
    (h8 : 8 * b * K ^ (b - 1) ≤ b ^ Y) :
    (M : ℝ) * (1 / (b : ℝ) ^ Y) ≤ (S : ℝ) * (1 / (4 * (K : ℝ) ^ (b - 1))) := by
  have hM' : (M : ℝ) ≤ 2 * b * S := by exact_mod_cast hM
  have h8' : 8 * (b : ℝ) * (K : ℝ) ^ (b - 1) ≤ (b : ℝ) ^ Y := by exact_mod_cast h8
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have hKR : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hKp : (0 : ℝ) < (K : ℝ) ^ (b - 1) := by positivity
  have hS : (0 : ℝ) ≤ S := Nat.cast_nonneg S
  rw [mul_one_div, mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right hM' (by positivity : (0 : ℝ) ≤ 4 * (K : ℝ) ^ (b - 1)),
    mul_le_mul_of_nonneg_left h8' hS]

theorem assemble_R {S P τ Mre Xre dist Mt : ℝ} (hMo : S * (19 / 20 * P - τ) ≤ Mre)
    (hre : Mre - dist ≤ Xre) (KC : dist ≤ Mt) (herr : Mt ≤ S * τ) (hPS : S * (4 * τ) ≤ S * P)
    (hτ : 0 ≤ τ) (hS : 0 ≤ S) : S * τ ≤ Xre := by
  nlinarith

/-- PROOF §8 Step 4: the major arc at `0` keeps a quarter of the model -/
theorem major0_lower {b k m : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) (hdiv : (b - 1) ∣ m) (hm : 2 * (k * b) < m) :
    ((Ak b k).card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1))
      ≤ (1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a).re := by
  have hG1 : Nat.log 2 b + 5 ≤ Nat.log 2 b + 17 := by omega
  obtain ⟨hL, -, -, -, hb2⟩ := sizeV hG hG1
  have hb4096 : 4096 ≤ b := le_trans (by norm_num : 4096 ≤ 2 ^ 12)
    ((Nat.pow_le_pow_right (by norm_num) (by norm_num : 12 ≤ 5364)).trans hb2)
  have hb2' : 2 ≤ b := by omega
  have hk1 : 1 ≤ k := le_trans (Nat.one_le_pow _ _ (by omega)) hk
  have hkb : k ≤ k * b := Nat.le_mul_of_pos_right _ (by omega)
  have hkb15 : 15 ≤ k * b := le_trans (by omega : 15 ≤ 1 * 4096) (Nat.mul_le_mul hk1 hb4096)
  have h5 : k * b % 5 ≠ 1 := ((feasible_iff (by omega)).1 hF).1
  obtain ⟨N₁, M, w₂, w₃, B⟩ := class_big hb4096 h5 hkb15
  obtain ⟨hbD, hD20⟩ := DV_facts hG hG1 hk
  have hD20' : 20 * (4 * DV b k) ^ 2 ≤ k :=
    le_trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) 2)) hD20
  have h4Dk : 4 * DV b k ≤ k := le_trans (le_trans (Nat.le_self_pow two_ne_zero _)
    (Nat.le_mul_of_pos_left _ (by norm_num))) hD20'
  have hNdef : NV b k + 4 * DV b k = k * b := by unfold NV; omega
  have hw2 := w2_room hG hG1 hk B.hw2
  have h2D2 : 2 * DV b k ≤ w₂ := by omega
  have h2D3 : 2 * DV b k ≤ w₃ := le_trans h2D2 B.hw23
  have hm0 : 0 < m := by omega
  have hm' : k * b < m := by omega
  have hKb : 1 ≤ k * b := by omega
  -- the comparison through the kernel `Φ_R`
  have KC := kernel_compare (r := k * (b * (b - 1) / 2)) hG hG1 hk B
    (fun θ h => PR_ok hb2' h) (trig_PhiR (b := b) (m := m))
  -- the left side is the target
  have hX : ∑ t ∈ (range M).filter (CongR b N₁ (k * (b * (b - 1) / 2))),
        PhiR b m (fun c => (cnt b (N₁ + t) c : ℤ) - k)
      = 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a := by
    unfold PhiR; beta_reduce
    simp_rw [FR_eq, sum_Ak hb2' B.toClassData]
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum]
  -- the tail
  obtain ⟨hq1, hq2⟩ := tail_num hG hk
  have hNq : 2 * (b ^ 2 * (3 + (Nat.log 2 b + 1) * lamV b k * b)) ≤ NV b k := by
    have := Nat.mul_sub_one k b
    omega
  have hτ := tail_real (by omega) hKb hNq hq2
  have hτ0 : (0 : ℝ) ≤ 1 / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) := by positivity
  -- the model, coordinate by coordinate
  have hmodel : ∀ t ∈ (range M).filter (CongR b N₁ (k * (b * (b - 1) / 2))),
      19 / 20 * P0 b k (NV b k) - 1 / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) ≤
      (∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k), (Mult b (NV b k) y : ℂ) *
        PhiR b m (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k)).re := by
    intro t _
    have he := sum_ecnt (n := N₁ + t) hb2' h2D2 h2D3
    have hsplit : ∀ v : Fin b → ℤ, PhiR b m v
        = 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ gridR b m, ee (∑ c, (a c : ℝ) / m * (v c : ℝ))
          - 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
              ee (∑ c, (a c : ℝ) / m * (v c : ℝ)) := by
      intro v; unfold PhiR
      rw [← Finset.mul_sum, ← Finset.sum_filter_add_sum_filter_not (gridR b m) (Major0 b m)]
      ring
    simp_rw [hsplit, mul_sub, Finset.sum_sub_distrib]
    rw [model_full hb2' hm' (fun c => ecnt b w₂ w₃ (DV b k) (N₁ + t) c) he h4Dk hNdef]
    have hoff := model_off (k := k) (N := NV b k) hb2' hm0
      (fun c => ecnt b w₂ w₃ (DV b k) (N₁ + t) c) hτ0 hτ
    have hmy := mult_ys (N := NV b k) hk1 (by omega) (fun c => ecnt b w₂ w₃ (DV b k) (N₁ + t) c) he hD20'
      (by
        rw [mem_piAntidiag]; refine ⟨?_, fun _ _ => mem_univ _⟩
        rw [Finset.sum_tsub_distrib _ (fun c _ => (le_of_sum_eq he c).trans h4Dk), he, sum_const,
          card_univ, Fintype.card_fin, smul_eq_mul]
        have : b * k = k * b := mul_comm _ _
        omega)
    rw [Complex.sub_re, Complex.ofReal_re]
    have := Complex.re_le_norm (∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k),
      (Mult b (NV b k) y : ℂ) * (1 / (m : ℂ) ^ (b - 1) *
        ∑ a ∈ (gridR b m).filter (fun a => ¬ Major0 b m a),
          ee (∑ c, (a c : ℝ) / m * (((y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k : ℤ) : ℝ))))
    linarith
  -- the error
  have hMS : M ≤ 2 * b * ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).card := by
    have h1 := Nat.div_add_mod M (b - 1)
    have h2 := Nat.mod_lt M (by omega : 0 < b - 1)
    have h3 : 1 ≤ M / (b - 1) := (Nat.one_le_div_iff (by omega)).2 (by have := B.hbM; omega)
    have h4 : b - 1 ≤ (b - 1) * (M / (b - 1)) := Nat.le_mul_of_pos_right _ h3
    have h5 : (b - 1) * (M / (b - 1))
        ≤ b * ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).card :=
      Nat.mul_le_mul (by omega) (card_S_ge hb2' B.toClassData hF)
    have e : 2 * b * ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).card
        = 2 * (b * ((range M).filter (CongR b N₁ (k * (b * (b - 1) / 2)))).card) := by ring
    omega
  have herr := err_real (by omega) hKb hMS (err_num hb2' hk)
  have hP0 := P0_ge hk1 hb2' (by omega : NV b k + 1 ≤ k * b)
  -- assemble
  rw [← hX, card_Ak hb2' B.toClassData]
  set S := (range M).filter (CongR b N₁ (k * (b * (b - 1) / 2))) with hS
  set X := ∑ t ∈ S, PhiR b m (fun c => (cnt b (N₁ + t) c : ℤ) - k) with hXd
  set Mo := ∑ t ∈ S, ∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k),
      (Mult b (NV b k) y : ℂ) * PhiR b m (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k)
    with hMod
  set τ := 1 / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) with hτd
  have hMo : (S.card : ℝ) * (19 / 20 * P0 b k (NV b k) - τ) ≤ Mo.re := by
    rw [hMod, Complex.re_sum]
    have := Finset.sum_le_sum hmodel
    rw [sum_const, nsmul_eq_mul] at this; exact this
  have hre : Mo.re - ‖X - Mo‖ ≤ X.re := by
    have := Complex.abs_re_le_norm (X - Mo); rw [Complex.sub_re] at this
    linarith [neg_abs_le (X.re - Mo.re)]
  have hE : (0 : ℝ) < ((k * b : ℕ) : ℝ) ^ (b - 1) := by
    have : (1 : ℝ) ≤ ((k * b : ℕ) : ℝ) := by exact_mod_cast hKb
    positivity
  have h4τ : 4 * τ = 1 / ((k * b : ℕ) : ℝ) ^ (b - 1) := by rw [hτd]; field_simp
  have hSc : (0 : ℝ) ≤ S.card := Nat.cast_nonneg _
  have hPS := mul_le_mul_of_nonneg_left (h4τ ▸ hP0 : 4 * τ ≤ P0 b k (NV b k)) hSc
  have hgoal : (S.card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) = S.card * τ := by
    rw [hτd, mul_one_div]
  rw [hgoal]
  have KC' : ‖X - Mo‖ ≤ (M : ℝ) * (1 / (b : ℝ) ^ (YV b k - 2)) := by
    have := KC; rw [one_mul] at this; exact this
  exact assemble_R hMo hre KC' herr hPS hτ0 hSc

end KNice5
