import R10Defs
import LemmaC

/-!
# Round 10, leg L4: X3 `lemma8` (XII5 Lemmas 7 and 8) (`R10X3Gauss`)

Text: `PUSH24/XII5/PROOF.md` §4. With `h/m = p/ℓ` in lowest terms, `e₀ = gcd(ℓ, x³)`, `r = ℓ/e₀`, the cube
phase `h·φ(k)` is the quadratic phase `(a/r)·C(k, 2) + βk + γ` with `a = p·x³/e₀` prime to `r`, `β = hx³/m²`.

Route: (i) and the `T ≤ r` bound are the package's Lemma C (`Lumen.Fejer.lemmaC`, whose `rho` is `√r/T` for
`T ≤ r` and `B_T(r)` otherwise), after `Ucube = tent` (`x3_U_tent`). (ii) and the `r = 1` identity follow round 9's
`fej_alias` route (copied below with the prefix `x3_`): Lemma 7 is the discrete Fourier expansion of the
`r`-periodic `e(aC(k,2)/r − ηk/r)` with coefficients of modulus `r^(−1/2)` (`x3_gauss`, `x3_invert`); the Fejér
mean of `e(φk)` is `|G(φ)|²/T²` (`x3_kernel`); the classes modulo `r` (`x3_classes`) with the geometric-sum bound
`1/|sin(π rφ)|` in place of round 9's `1/(2‖rφ‖)` give `Σ_t |G((t + η)/r + β)|² ≤ r²/sin²(π(rβ + η))`.
-/

namespace F12S.R10

open Real Finset F12S WeylTop

/-! ## Integer phases -/

def x3_eps (d : ℕ) : ℤ := if d % 2 = 0 then 1 else 0
def x3_tri (v : ℤ) : ℤ := v * (v - 1) / 2

lemma x3_two_tri (v : ℤ) : 2 * x3_tri v = v * (v - 1) := by
  have h : (2 : ℤ) ∣ v * (v - 1) := by
    rcases Int.even_or_odd v with ⟨k, hk⟩ | ⟨k, hk⟩ <;> subst hk
    · exact ⟨k * (k + k - 1), by ring⟩
    · exact ⟨(2 * k + 1) * k, by ring⟩
  exact Int.mul_ediv_cancel' h

lemma x3_tri_cast (v : ℤ) : ((x3_tri v : ℤ) : ℝ) = (v : ℝ) * ((v : ℝ) - 1) / 2 := by
  have h : ((2 * x3_tri v : ℤ) : ℝ) = ((v * (v - 1) : ℤ) : ℝ) := by rw [x3_two_tri]
  push_cast at h
  linarith

lemma x3_tri_add (u t : ℤ) : x3_tri (u + t) = x3_tri u + u * t + x3_tri t := by
  apply mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0)
  rw [mul_add, mul_add, x3_two_tri, x3_two_tri, x3_two_tri]
  ring

/-- `N_j(u) = 2A·C(u,2) − (ε + 2j)u` -/
def x3_N (A : ℤ) (d : ℕ) (j u : ℤ) : ℤ := 2 * A * x3_tri u - (x3_eps d + 2 * j) * u

/-- `h_j(u) = e(N_j(u)/(2d))` -/
noncomputable def x3_h (A : ℤ) (d : ℕ) (j u : ℤ) : ℂ := ee ((x3_N A d j u : ℝ) / (2 * d))

lemma x3_odd_A {A : ℤ} {d : ℕ} (hA : Int.gcd A d = 1) (h2 : d % 2 = 0) : ¬ (2 : ℤ) ∣ A := by
  intro h
  have hd : (2 : ℤ) ∣ (d : ℤ) := by exact_mod_cast Nat.dvd_of_mod_eq_zero h2
  have := Int.dvd_gcd h hd
  rw [hA] at this
  norm_num at this

lemma x3_N_shift {A : ℤ} {d : ℕ} (hA : Int.gcd A d = 1) (j u : ℤ) :
    ∃ q : ℤ, x3_N A d j (u + d) = x3_N A d j u + 2 * d * q := by
  have hpar : ∃ r : ℤ, A * ((d : ℤ) - 1) - x3_eps d = 2 * r := by
    unfold x3_eps
    split_ifs with h2
    · have hA2 := x3_odd_A hA h2
      obtain ⟨k, hk⟩ : (2 : ℤ) ∣ (d : ℤ) := by exact_mod_cast Nat.dvd_of_mod_eq_zero h2
      obtain ⟨a, ha⟩ : ∃ a, A = 2 * a + 1 := by
        rcases Int.even_or_odd A with ⟨a, ha⟩ | ⟨a, ha⟩
        · exact absurd ⟨a, by omega⟩ hA2
        · exact ⟨a, ha⟩
      rw [hk, ha]
      exact ⟨2 * a * k - a + k - 1, by ring⟩
    · obtain ⟨k, hk⟩ : ∃ k : ℤ, (d : ℤ) = 2 * k + 1 := ⟨(d : ℤ) / 2, by omega⟩
      rw [hk]
      exact ⟨A * k, by ring⟩
  obtain ⟨r, hr⟩ := hpar
  refine ⟨A * u - j + r, ?_⟩
  unfold x3_N
  rw [x3_tri_add]
  have h2 := x3_two_tri (d : ℤ)
  linear_combination (A : ℤ) * h2 + (d : ℤ) * hr

lemma x3_h_shift {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j u : ℤ) :
    x3_h A d j (u + d) = x3_h A d j u := by
  obtain ⟨q, hq⟩ := x3_N_shift hA j u
  unfold x3_h
  have hd' : (d : ℝ) ≠ 0 := by positivity
  rw [hq, show (((x3_N A d j u + 2 * d * q : ℤ) : ℝ) / (2 * d)) = (x3_N A d j u : ℝ) / (2 * d) + (q : ℝ) by
    push_cast; field_simp, ee_add, ee_intCast, mul_one]

lemma x3_h_per {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j u k : ℤ) :
    x3_h A d j (u + d * k) = x3_h A d j u := by
  induction k using Int.induction_on with
  | zero => rw [mul_zero, add_zero]
  | succ k ih => rw [show u + (d : ℤ) * (k + 1) = (u + d * k) + d by ring, x3_h_shift hd hA, ih]
  | pred k ih =>
    rw [← ih, show u + (d : ℤ) * (-k) = (u + d * (-k - 1)) + d by ring, x3_h_shift hd hA]

lemma x3_h_mod {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j a : ℤ) :
    x3_h A d j a = x3_h A d j (a % d) := by
  rw [← x3_h_per hd hA j (a % d) (a / d)]
  congr 1
  rw [Int.emod_def]; ring

/-! ## Sums over one period -/

/-- a `d`-periodic function has the same sum over every window of length `d` -/
lemma x3_window (p : ℤ → ℂ) {d : ℕ} (hp : ∀ a, p (a + d) = p a) (k : ℕ) :
    ∑ t ∈ range d, p ((k : ℤ) + t) = ∑ t ∈ range d, p (t : ℤ) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := sum_range_succ (fun t => p ((k : ℤ) + t)) d
    have h2 := sum_range_succ' (fun t => p ((k : ℤ) + t)) d
    beta_reduce at h1 h2
    have e : ∀ t : ℕ, p ((k : ℤ) + ((t + 1 : ℕ) : ℤ)) = p (((k + 1 : ℕ) : ℤ) + t) := by
      intro t; congr 1; push_cast; ring
    simp_rw [e] at h2
    have e2 : p ((k : ℤ) + (d : ℕ)) = p (k : ℤ) := by rw [hp]
    rw [← ih]
    have : ((0 : ℕ) : ℤ) = 0 := rfl
    simp only [Nat.cast_zero, add_zero] at h2
    linear_combination h1 - h2 + e2

/-- `Σ_{u < d} h_j(u)` has squared norm `d` -/
lemma x3_gauss {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j : ℤ) :
    ‖∑ u ∈ range d, x3_h A d j u‖ ^ 2 = d := by
  have hd0 : 0 < d := hd
  have hdR : (d : ℝ) ≠ 0 := by positivity
  have hcop : IsCoprime A (d : ℤ) := Int.isCoprime_iff_gcd_eq_one.2 hA
  apply Complex.ofReal_injective
  rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj, map_sum, sum_mul_sum]
  -- for each u', reindex the inner sum by t = u − u'
  have hinner : ∀ u' ∈ range d, ∑ u ∈ range d, x3_h A d j u * (starRingEnd ℂ) (x3_h A d j u') =
      ∑ t ∈ range d, ee ((((2 * A * x3_tri t - (x3_eps d + 2 * j) * t) : ℤ) : ℝ) / (2 * d)) *
        ee (((A * t : ℤ) : ℝ) * u' / d) := by
    intro u' _
    have hw := x3_window (fun a : ℤ => x3_h A d j a * (starRingEnd ℂ) (x3_h A d j u'))
      (fun a => by rw [x3_h_shift hd hA]) u'
    beta_reduce at hw
    rw [← hw]
    refine sum_congr rfl (fun t _ => ?_)
    unfold x3_h
    rw [ee_mul_conj, ← ee_add]
    congr 1
    unfold x3_N
    rw [x3_tri_add]
    push_cast
    field_simp
    ring
  rw [sum_comm, sum_congr rfl hinner, sum_comm]
  simp_rw [← mul_sum]
  rw [sum_eq_single 0]
  · have h0 : x3_tri 0 = 0 := by unfold x3_tri; simp
    simp only [Nat.cast_zero, mul_zero, sub_zero, h0, Int.cast_zero, zero_div, zero_mul, F12.ee_zero, one_mul]
    simp
  · intro t ht ht0
    have h := F12.sum_ee_full_period hd0 (A * t)
    have hnd : ¬ (d : ℤ) ∣ A * t := by
      intro hdv
      have := hcop.symm.dvd_of_dvd_mul_left hdv
      have ht' := mem_range.1 ht
      obtain ⟨c, hc⟩ := this
      have : (t : ℤ) < d := by exact_mod_cast ht'
      have : (0 : ℤ) < t := by exact_mod_cast Nat.pos_of_ne_zero ht0
      rcases lt_trichotomy c 0 with h' | h' | h'
      · nlinarith
      · subst h'; omega
      · nlinarith
    rw [if_neg hnd] at h
    rw [h, mul_zero]
  · intro h; exact absurd (mem_range.2 hd0) h

/-- the Fourier coefficient `ĝ_j = (1/d)·Σ_{u<d} h_j(u)` -/
noncomputable def x3_c (A : ℤ) (d : ℕ) (j : ℤ) : ℂ := (1 / (d : ℂ)) * ∑ u ∈ range d, x3_h A d j u

lemma x3_c_norm {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j : ℤ) :
    ‖x3_c A d j‖ = 1 / Real.sqrt d := by
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  have hg := x3_gauss hd hA j
  have hn : ‖∑ u ∈ range d, x3_h A d j u‖ = Real.sqrt d := by
    rw [← hg, Real.sqrt_sq (norm_nonneg _)]
  unfold x3_c
  rw [norm_mul, hn, norm_div, norm_one, Complex.norm_natCast]
  have hs : Real.sqrt d * Real.sqrt d = d := Real.mul_self_sqrt hdR.le
  have hs0 : 0 < Real.sqrt d := Real.sqrt_pos.2 hdR
  field_simp
  linarith

/-- Fourier inversion: `h_0(v) = Σ_{j<d} ĝ_j e(jv/d)` -/
lemma x3_invert {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (v : ℤ) :
    x3_h A d 0 v = ∑ j ∈ range d, x3_c A d j * ee ((j : ℝ) * v / d) := by
  have hd0 : 0 < d := hd
  have hdR : (d : ℝ) ≠ 0 := by positivity
  have hdC : (d : ℂ) ≠ 0 := by exact_mod_cast hd0.ne'
  have hterm : ∀ j u : ℕ, 1 / (d : ℂ) * x3_h A d (j : ℤ) (u : ℤ) * ee ((j : ℝ) * v / d) =
      1 / (d : ℂ) * x3_h A d 0 u * ee ((((v - u : ℤ) : ℝ)) * j / d) := by
    intro j u
    unfold x3_h x3_N
    simp only [mul_assoc, ← ee_add]
    congr 2
    push_cast
    field_simp
    ring
  calc x3_h A d 0 v
      = ∑ u ∈ range d, 1 / (d : ℂ) * x3_h A d 0 u * ∑ j ∈ range d, ee ((((v - u : ℤ) : ℝ)) * j / d) := by
        simp_rw [F12.sum_ee_full_period hd0]
        set u0 : ℕ := (v % (d : ℤ)).toNat with hu0
        have hu0z : ((u0 : ℕ) : ℤ) = v % d :=
          Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast hd0.ne'))
        have hu0r : u0 ∈ range d := by
          rw [mem_range]
          have := Int.emod_lt_of_pos v (by exact_mod_cast hd0 : (0 : ℤ) < d)
          omega
        rw [sum_eq_single u0]
        · have hdv : (d : ℤ) ∣ v - u0 := by rw [hu0z, Int.emod_def]; exact ⟨v / d, by ring⟩
          rw [if_pos hdv, x3_h_mod hd hA 0 v, ← hu0z]
          field_simp
        · intro u hu hne
          rw [if_neg, mul_zero]
          intro hdv
          apply hne
          have hu' := mem_range.1 hu
          have hdu : (d : ℤ) ∣ (u : ℤ) - u0 := by
            have : (u : ℤ) - u0 = (v - u0) - (v - u) := by ring
            rw [this]
            exact dvd_sub (by rw [hu0z, Int.emod_def]; exact ⟨v / d, by ring⟩) hdv
          obtain ⟨c, hc⟩ := hdu
          have h1 : (u : ℤ) < d := by exact_mod_cast hu'
          have h2 : (u0 : ℤ) < d := by exact_mod_cast mem_range.1 hu0r
          have : c = 0 := by
            rcases lt_trichotomy c 0 with h' | h' | h'
            · nlinarith
            · exact h'
            · nlinarith
          subst this
          omega
        · intro h; exact absurd hu0r h
    _ = ∑ j ∈ range d, ∑ u ∈ range d, 1 / (d : ℂ) * x3_h A d (j : ℤ) (u : ℤ) * ee ((j : ℝ) * v / d) := by
        rw [sum_comm]
        refine sum_congr rfl (fun u _ => ?_)
        rw [mul_sum]
        exact sum_congr rfl (fun j _ => (hterm j u).symm)
    _ = _ := by
        refine sum_congr rfl (fun j _ => ?_)
        unfold x3_c
        rw [mul_sum, sum_mul]

/-! ## The Fejér kernel and the classes -/

lemma x3_Ioo (T : ℕ) : Finset.Ioo (-(T : ℤ)) T = Icc (1 - (T : ℤ)) ((T : ℤ) - 1) := by
  ext v; simp only [mem_Ioo, mem_Icc]; omega

/-- `Σ_{|v|<T} (T − |v|)·e(θv) = |Σ_{i<T} e(θi)|²` -/
lemma x3_kernel (T : ℕ) (hT : 1 ≤ T) (θ : ℝ) :
    ∑ v ∈ Finset.Ioo (-(T : ℤ)) T, (((T : ℤ) - |v| : ℤ) : ℂ) * ee (θ * v) =
      ((‖∑ i ∈ range T, ee (θ * i)‖ ^ 2 : ℝ) : ℂ) := by
  have hT0 : (T : ℂ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
  have hid := Lumen.Fejer.tent_identity T 0 (fun z => ee (θ * z))
  unfold Lumen.Fejer.tent at hid
  rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj, map_sum, sum_mul_sum, x3_Ioo]
  have e1 : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℤ) - |v| : ℤ) : ℂ) * ee (θ * v) =
      (T : ℂ) ^ 2 * ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) * ee (θ * ((0 : ℤ) + k : ℤ)) := by
    rw [mul_sum]
    refine sum_congr rfl (fun k _ => ?_)
    have habs : ((|k| : ℤ) : ℂ) = ((|(k : ℝ)| : ℝ) : ℂ) := by rw [← Int.cast_abs, Complex.ofReal_intCast]
    rw [zero_add, Int.cast_sub, habs]
    push_cast
    field_simp
  rw [e1, hid]
  field_simp
  refine sum_congr rfl (fun i _ => sum_congr rfl (fun j _ => ?_))
  rw [ee_mul_conj]
  congr 1
  push_cast
  ring

/-- one residue class of `range T` mod `d` is an arithmetic progression -/
lemma x3_class_img (T d c : ℕ) (hd : 1 ≤ d) (hc : c < d) :
    (range T).filter (fun i => i % d = c) = (range ((T + d - 1 - c) / d)).image (fun s => c + d * s) := by
  have hd0 : 0 < d := hd
  ext i
  simp only [mem_filter, mem_range, mem_image]
  constructor
  · rintro ⟨hi, hic⟩
    refine ⟨i / d, ?_, ?_⟩
    · have hmd := Nat.mod_add_div i d
      rw [Nat.lt_iff_add_one_le, Nat.le_div_iff_mul_le hd0]
      have e : (i / d + 1) * d = d * (i / d) + d := by ring
      rw [e]; omega
    · have := Nat.mod_add_div i d; omega
  · rintro ⟨s, hs, rfl⟩
    rw [Nat.lt_iff_add_one_le, Nat.le_div_iff_mul_le hd0] at hs
    have e : (s + 1) * d = d * s + d := by ring
    rw [e] at hs
    refine ⟨by omega, ?_⟩
    rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hc]


/-- a class sum is at most `1/|sin(π dφ)|` -/
lemma x3_class_le (T d c : ℕ) (hd : 1 ≤ d) (hc : c < d) (φ : ℝ) (hs : Real.sin (π * ((d : ℝ) * φ)) ≠ 0) :
    ‖∑ i ∈ (range T).filter (fun i => i % d = c), ee (φ * i)‖ ≤ 1 / |Real.sin (π * ((d : ℝ) * φ))| := by
  have hd0 : 0 < d := hd
  rw [x3_class_img T d c hd hc, sum_image (fun a _ b _ h => by
    have : d * a = d * b := by omega
    exact Nat.eq_of_mul_eq_mul_left hd0 this)]
  have e : ∀ s : ℕ, ee (φ * ((c + d * s : ℕ) : ℝ)) = ee (φ * c) * ee ((d : ℝ) * φ) ^ s := by
    intro s
    rw [← F12.ee_nat_mul, ← ee_add]
    congr 1; push_cast; ring
  simp_rw [e]
  rw [← mul_sum, norm_mul, norm_ee, one_mul]
  set r := ee ((d : ℝ) * φ) with hr
  have h4 := F12.norm_ee_sub_one ((d : ℝ) * φ)
  have hs' : 0 < |Real.sin (π * ((d : ℝ) * φ))| := abs_pos.mpr hs
  have hr1 : r ≠ 1 := by
    intro h; rw [← hr, h, sub_self, norm_zero] at h4; linarith
  rw [geom_sum_eq hr1, norm_div]
  have hnum : ‖r ^ ((T + d - 1 - c) / d) - 1‖ ≤ 2 := by
    calc _ ≤ ‖r ^ ((T + d - 1 - c) / d)‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, hr, norm_ee, one_pow, norm_one]; norm_num
  have hden : ‖r - 1‖ = 2 * |Real.sin (π * ((d : ℝ) * φ))| := h4
  rw [hden, div_le_div_iff₀ (by linarith) hs']
  nlinarith

/-- the classes: `Σ_{j<d} |G(φ + j/d)|² ≤ d²/sin²(π dφ)` -/
lemma x3_classes (T d : ℕ) (hd : 1 ≤ d) (φ : ℝ) (hs : Real.sin (π * ((d : ℝ) * φ)) ≠ 0) :
    ∑ j ∈ range d, ‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 ≤
      (d : ℝ) ^ 2 / Real.sin (π * ((d : ℝ) * φ)) ^ 2 := by
  have hd0 : 0 < d := hd
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd0
  set Sc : ℕ → ℂ := fun c => ∑ i ∈ (range T).filter (fun i => i % d = c), ee (φ * i) with hSc
  -- the identity Σ_j |G_j|² = d·Σ_c |S_c|²
  have hid : ∑ j ∈ range d, ‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 =
      (d : ℝ) * ∑ c ∈ range d, ‖Sc c‖ ^ 2 := by
    simp_rw [← Complex.normSq_eq_norm_sq]
    apply Complex.ofReal_injective
    push_cast
    simp_rw [← Complex.mul_conj, map_sum, sum_mul_sum, ee_mul_conj]
    -- left: Σ_j Σ_i Σ_i' e((φ + j/d)(i − i'))
    have hL : ∀ i i' : ℕ, ∑ j ∈ range d, ee ((φ + (j : ℝ) / d) * i - (φ + (j : ℝ) / d) * i') =
        ee (φ * i - φ * i') * (if (d : ℤ) ∣ ((i : ℤ) - i') then (d : ℂ) else 0) := by
      intro i i'
      rw [← F12.sum_ee_full_period hd0, mul_sum]
      refine sum_congr rfl (fun j _ => ?_)
      rw [← ee_add]; congr 1; push_cast; field_simp; try ring
    rw [sum_comm]
    rw [sum_congr rfl (fun i _ => by rw [sum_comm])]
    simp_rw [hL]
    -- right: Σ_c Σ_{i,i' in class c}
    rw [mul_sum]
    have hR : ∀ c ∈ range d, (d : ℂ) * (Sc c * (starRingEnd ℂ) (Sc c)) =
        ∑ i ∈ range T, ∑ i' ∈ range T, (if i % d = c ∧ i' % d = c then (d : ℂ) else 0) * ee (φ * i - φ * i') := by
      intro c _
      simp only [hSc]
      rw [sum_filter, map_sum, sum_mul_sum, mul_sum]
      refine sum_congr rfl (fun i _ => ?_)
      rw [mul_sum]
      refine sum_congr rfl (fun i' _ => ?_)
      by_cases h1 : i % d = c <;> by_cases h2 : i' % d = c <;> simp [h1, h2, ee_mul_conj]
    rw [Finset.sum_congr (s₁ := range d) rfl hR, Finset.sum_comm (s := range d)]
    refine sum_congr rfl (fun i hi => ?_)
    rw [Finset.sum_comm (s := range d)]
    refine sum_congr rfl (fun i' hi' => ?_)
    rw [← sum_mul]
    have hiff : ((d : ℤ) ∣ ((i : ℤ) - i')) ↔ i % d = i' % d := by
      rw [show i % d = i' % d ↔ i' ≡ i [MOD d] from ⟨fun h => h.symm, fun h => h.symm⟩,
        ← Int.natCast_modEq_iff, Int.modEq_iff_dvd]
    have hcount : ∑ c ∈ range d, (if i % d = c ∧ i' % d = c then (d : ℂ) else 0) =
        if i % d = i' % d then (d : ℂ) else 0 := by
      by_cases h : i % d = i' % d
      · rw [if_pos h, sum_eq_single (i % d)]
        · rw [if_pos ⟨rfl, h.symm⟩]
        · intro c _ hc; rw [if_neg]; rintro ⟨h1, -⟩; exact hc h1.symm
        · intro hn; exact absurd (mem_range.2 (Nat.mod_lt _ hd0)) hn
      · rw [if_neg h]
        exact sum_eq_zero (fun c _ => by rw [if_neg]; rintro ⟨h1, h2⟩; exact h (h1.trans h2.symm))
    rw [hcount, mul_comm]
    simp only [hiff]
  rw [hid]
  have hb : ∀ c ∈ range d, ‖Sc c‖ ^ 2 ≤ (1 / |Real.sin (π * ((d : ℝ) * φ))|) ^ 2 := fun c hc =>
    pow_le_pow_left₀ (norm_nonneg _) (x3_class_le T d c hd (mem_range.1 hc) φ hs) 2
  have hsum := sum_le_sum hb
  rw [sum_const, card_range, nsmul_eq_mul] at hsum
  calc (d : ℝ) * ∑ c ∈ range d, ‖Sc c‖ ^ 2 ≤ (d : ℝ) * ((d : ℝ) * (1 / |Real.sin (π * ((d : ℝ) * φ))|) ^ 2) :=
        mul_le_mul_of_nonneg_left hsum hdR.le
    _ = _ := by rw [div_pow, one_pow, sq_abs]; field_simp

lemma x3_expand {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (β : ℝ) (v : ℤ) :
    ee (((A : ℝ) / d) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v) =
      ∑ j ∈ range d, x3_c A d j *
        ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * v) := by
  have hdR0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hdR : (d : ℝ) ≠ 0 := hdR0.ne'
  have h1 : ee (((A : ℝ) / d) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v) =
      x3_h A d 0 v * ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d) * v) := by
    unfold x3_h x3_N x3_eps
    rw [← ee_add]
    congr 1
    rw [Int.cast_sub, Int.cast_mul, Int.cast_mul, x3_tri_cast]
    split_ifs <;> push_cast <;> field_simp <;> ring
  rw [h1, x3_invert hd hA v, sum_mul]
  refine sum_congr rfl (fun j _ => ?_)
  rw [mul_assoc, ← ee_add]
  congr 2
  field_simp
  ring

/-! ## The cube average as a quadratic Fejér mean -/

lemma x3_eX (t : ℝ) : eX t = ee t := rfl

/-- the cube phase as a quadratic phase -/
lemma x3_phase (m x : ℕ) (hm : (m : ℝ) ≠ 0) (h : ℝ) (v : ℤ) :
    h * (Lumen.Address.phase m x v / m) = h * (x : ℝ) ^ 3 / m * ((v : ℝ) * ((v : ℝ) - 1) / 2) +
      h * (x : ℝ) ^ 3 / (m : ℝ) ^ 2 * v + h * (x : ℝ) ^ 3 / (m : ℝ) ^ 3 := by
  unfold Lumen.Address.phase
  field_simp

lemma x3_wR (T : ℕ) (κ : ℤ) (h1 : |κ| < T) : wT T κ = ((T : ℝ) - |(κ : ℝ)|) / (T : ℝ) ^ 2 := by
  have h3 : |(κ : ℝ)| < T := by exact_mod_cast h1
  unfold wT
  rw [max_eq_right (by linarith)]

lemma x3_w (T : ℕ) (κ : ℤ) (hκ : κ ∈ Finset.Ioo (-(T : ℤ)) T) :
    (wT T κ : ℂ) = (((T : ℤ) - |κ| : ℤ) : ℂ) / (T : ℂ) ^ 2 := by
  have h1 : |κ| < T := abs_lt.mpr (mem_Ioo.1 hκ)
  have e : (T : ℝ) - |(κ : ℝ)| = (((T : ℤ) - |κ| : ℤ) : ℝ) := by push_cast; ring
  rw [x3_wR T κ h1, e, Complex.ofReal_div, Complex.ofReal_intCast, Complex.ofReal_pow, Complex.ofReal_natCast]

/-- `U(h)` is Lemma C's `tent` of the quadratic phase -/
lemma x3_U_tent {m x T : ℕ} (hm : (m : ℝ) ≠ 0) (k₀ h : ℤ) :
    Ucube m x T k₀ h = Lumen.Fejer.tent T k₀ (fun v => ee (Lumen.Fejer.phase
      ((h : ℝ) * (x : ℝ) ^ 3 / m) ((h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2) ((h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 3) v)) := by
  unfold Ucube Lumen.Fejer.tent
  rw [x3_Ioo]
  refine sum_congr rfl (fun κ hκ => ?_)
  have h1 : |κ| < T := by rw [mem_Icc] at hκ; rw [abs_lt]; omega
  rw [x3_wR T κ h1, x3_eX, x3_phase m x hm]
  unfold Lumen.Fejer.phase
  rfl

/-- Lemma 7 inside `U(h)`: `U(h) = e(γ)·T⁻²·Σ_t c_t e(φ_t k₀)|G(φ_t)|²`, `φ_t = β + (t + η)/d` -/
lemma x3_U_eq {m x T : ℕ} (hT : 1 ≤ T) (hm : (m : ℝ) ≠ 0) (k₀ h : ℤ) {A : ℤ} {d : ℕ} (hd : 1 ≤ d)
    (hA : Int.gcd A d = 1) (hθ : (A : ℝ) / d = (h : ℝ) * (x : ℝ) ^ 3 / m) {β γ : ℝ}
    (hβ : β = (h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2) (hγ : γ = (h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 3) :
    Ucube m x T k₀ h = ee γ * (1 / (T : ℂ) ^ 2) *
      ∑ j ∈ range d, x3_c A d j *
        (ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * k₀) *
          ((‖∑ i ∈ range T, ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * i)‖ ^ 2 : ℝ) : ℂ)) := by
  unfold Ucube
  have hterm : ∀ κ ∈ Finset.Ioo (-(T : ℤ)) T,
      (wT T κ : ℂ) * eX ((h : ℝ) * (Lumen.Address.phase m x (k₀ + κ) / m)) =
      ee γ * (1 / (T : ℂ) ^ 2) * ∑ j ∈ range d, x3_c A d j *
        (ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * k₀) *
          ((((T : ℤ) - |κ| : ℤ) : ℂ) * ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * κ))) := by
    intro κ hκ
    have e1 : (h : ℝ) * (Lumen.Address.phase m x (k₀ + κ) / m) =
        ((A : ℝ) / d * (((k₀ + κ : ℤ) : ℝ) * (((k₀ + κ : ℤ) : ℝ) - 1) / 2) + β * ((k₀ + κ : ℤ) : ℝ)) + γ := by
      rw [hθ, hβ, hγ, x3_phase m x hm]
    have e2 : ∀ j : ℕ, ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * ((k₀ + κ : ℤ) : ℝ)) =
        ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * k₀) *
          ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * κ) := by
      intro j; rw [← ee_add]; congr 1; push_cast; ring
    rw [x3_w T κ hκ, x3_eX, e1, ee_add, x3_expand hd hA β (k₀ + κ)]
    simp_rw [e2]
    rw [Finset.sum_mul, Finset.mul_sum, Finset.mul_sum]
    refine sum_congr rfl (fun j _ => ?_)
    generalize (((T : ℤ) - |κ| : ℤ) : ℂ) = n
    ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine sum_congr rfl (fun j _ => ?_)
  rw [← Finset.mul_sum, ← Finset.mul_sum, x3_kernel T hT]

lemma x3_U_le {m x T : ℕ} (hT : 1 ≤ T) (hm : (m : ℝ) ≠ 0) (k₀ h : ℤ) {A : ℤ} {d : ℕ} (hd : 1 ≤ d)
    (hA : Int.gcd A d = 1) (hθ : (A : ℝ) / d = (h : ℝ) * (x : ℝ) ^ 3 / m) {β γ : ℝ}
    (hβ : β = (h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2) (hγ : γ = (h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 3) :
    ‖Ucube m x T k₀ h‖ ≤ 1 / (T : ℝ) ^ 2 * (1 / √(d : ℝ) *
      ∑ j ∈ range d, ‖∑ i ∈ range T, ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * i)‖ ^ 2) := by
  rw [x3_U_eq hT hm k₀ h hd hA hθ hβ hγ, norm_mul, norm_mul, norm_ee, one_mul, norm_div, norm_one, norm_pow,
    Complex.norm_natCast]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (norm_sum_le _ _).trans ?_
  rw [mul_sum]
  refine sum_le_sum (fun j _ => ?_)
  rw [norm_mul, norm_mul, norm_ee, one_mul, x3_c_norm hd hA, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (by positivity)]

lemma x3_U_one {m x T : ℕ} (hT : 1 ≤ T) (hm : (m : ℝ) ≠ 0) (k₀ h : ℤ) {A : ℤ}
    (hA : Int.gcd A (1 : ℕ) = 1) (hθ : (A : ℝ) / (1 : ℕ) = (h : ℝ) * (x : ℝ) ^ 3 / m) {β γ : ℝ}
    (hβ : β = (h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2) (hγ : γ = (h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 3) :
    ‖Ucube m x T k₀ h‖ = 1 / (T : ℝ) ^ 2 * ‖∑ i ∈ range T, ee (β * i)‖ ^ 2 := by
  rw [x3_U_eq hT hm k₀ h le_rfl hA hθ hβ hγ, sum_range_one, norm_mul, norm_mul, norm_ee, one_mul, norm_div,
    norm_one, norm_pow, Complex.norm_natCast, norm_mul, x3_c_norm le_rfl hA, norm_mul, norm_ee, one_mul,
    Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  have e : β + (if (1 : ℕ) % 2 = 0 then 1 / 2 else 0 : ℝ) / ((1 : ℕ) : ℝ) + ((0 : ℕ) : ℝ) / ((1 : ℕ) : ℝ) = β := by
    norm_num
  rw [e]
  simp

/-- the Fejér kernel: `|G(z)|²/T² = D_T(z)` -/
lemma x3_DT (T : ℕ) (hT : 1 ≤ T) (z : ℝ) : 1 / (T : ℝ) ^ 2 * ‖∑ i ∈ range T, ee (z * i)‖ ^ 2 = DT T z := by
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  unfold DT
  split_ifs with hs
  · obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp hs
    have hz : z = n := by
      have h2 : π * (z - n) = 0 := by rw [mul_sub]; linarith
      rcases mul_eq_zero.mp h2 with h3 | h3
      · exact absurd h3 Real.pi_ne_zero
      · linarith
    have e : ∀ i ∈ range T, ee (z * i) = 1 := by
      intro i _
      rw [hz, show (n : ℝ) * (i : ℝ) = ((n * i : ℤ) : ℝ) by push_cast; ring, ee_intCast]
    rw [sum_congr rfl e, sum_const, card_range, nsmul_eq_mul, mul_one, Complex.norm_natCast]
    field_simp
  · have h := F12.norm_sum_ee_range T z hs
    have e : ∑ i ∈ range T, ee (z * i) = ∑ k ∈ range T, ee (k * z) := by
      refine sum_congr rfl (fun i _ => ?_); rw [mul_comm]
    rw [e, h, div_pow, sq_abs, sq_abs, div_pow, mul_pow]
    field_simp

/-- `sin²(π‖y‖) = sin²(πy)` for any representative -/
lemma x3_sin_sq (y : ℝ) (n : ℤ) : Real.sin (π * |y - n|) ^ 2 = Real.sin (π * y) ^ 2 := by
  have h1 : Real.sin (π * |y - n|) ^ 2 = Real.sin (π * (y - n)) ^ 2 := by
    rcases abs_choice (y - n) with h | h <;> rw [h]
    rw [mul_neg, Real.sin_neg, neg_sq]
  have h2 : |Real.sin (π * (y - n))| = |Real.sin (π * y)| := by
    have e1 := F12.norm_ee_sub_one (y - n)
    have e2 := F12.norm_ee_sub_one y
    have : ee (y - n) = ee y := by
      rw [sub_eq_add_neg, ee_add, show (-(n : ℝ)) = ((-n : ℤ) : ℝ) by push_cast; ring, ee_intCast, mul_one]
    rw [this] at e1
    linarith
  rw [h1, ← sq_abs, h2, sq_abs]

lemma x3_rpow (r : ℕ) : (r : ℝ) ^ (3 / 2 : ℝ) = r * √(r : ℝ) := by
  rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add' (Nat.cast_nonneg _) (by norm_num),
    Real.rpow_one, Real.sqrt_eq_rpow]

/-- Lemma C's `rho` is at most `B_T(r)` -/
lemma x3_rho_le (T r : ℕ) (hT : 1 ≤ T) (hr : 1 ≤ r) :
    Lumen.Fejer.rho T r ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) := by
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  have hrR : (0 : ℝ) < r := by exact_mod_cast hr
  have hsq : 0 < √(r : ℝ) := Real.sqrt_pos.2 hrR
  have hs : √(r : ℝ) * √(r : ℝ) = r := Real.mul_self_sqrt hrR.le
  unfold Lumen.Fejer.rho
  split_ifs with hTr
  · rw [div_le_div_iff₀ hTR hsq, hs]
    have key : (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) * T - r = T * (1 - r / (2 * T)) ^ 2 := by
      field_simp; ring
    nlinarith [key, mul_nonneg hTR.le (sq_nonneg (1 - (r : ℝ) / (2 * T)))]
  · apply le_of_eq
    have e : (r : ℝ) * √(r : ℝ) / (4 * (T : ℝ) ^ 2) * √(r : ℝ) = (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2) := by
      rw [div_mul_eq_mul_div, mul_assoc, hs]; ring
    rw [eq_div_iff hsq.ne', add_mul, div_mul_cancel₀ _ hsq.ne', e]

/-- X3 `lemma8` (XII5 Lemmas 7, 8), as frozen -/
theorem lemma8 {m x T : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hT : 1 ≤ T) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h)
    (hh2 : h ≤ 2 * m - 1) :
    let ℓ := m / Nat.gcd m h
    let p := h / Nat.gcd m h
    let e₀ := Nat.gcd ℓ (x ^ 3)
    let r := ℓ / e₀
    let η : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + η - round ((p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + η)|
    ‖Ucube m x T k₀ h‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖Ucube m x T k₀ h‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖Ucube m x T k₀ h‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    (r = 1 → ‖Ucube m x T k₀ h‖ = DT T ((h : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2)) := by
  intro ℓ p e₀ r η θ
  have hm0 : 0 < m := by omega
  have hmR : (m : ℝ) ≠ 0 := by positivity
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  have hg0 : 0 < Nat.gcd m h := Nat.gcd_pos_of_pos_left _ hm0
  have hℓ : ℓ * Nat.gcd m h = m := Nat.div_mul_cancel (Nat.gcd_dvd_left m h)
  have hp : p * Nat.gcd m h = h := Nat.div_mul_cancel (Nat.gcd_dvd_right m h)
  have hℓ0 : 0 < ℓ := Nat.div_pos (Nat.le_of_dvd hm0 (Nat.gcd_dvd_left m h)) hg0
  have he0 : 0 < e₀ := Nat.gcd_pos_of_pos_left _ hℓ0
  have hr : r * e₀ = ℓ := Nat.div_mul_cancel (Nat.gcd_dvd_left ℓ (x ^ 3))
  have hY : (x ^ 3 / e₀) * e₀ = x ^ 3 := Nat.div_mul_cancel (Nat.gcd_dvd_right ℓ (x ^ 3))
  have hr0 : 0 < r := Nat.div_pos (Nat.le_of_dvd hℓ0 (Nat.gcd_dvd_left ℓ (x ^ 3))) he0
  have hcop1 : Nat.Coprime p ℓ := (Nat.coprime_div_gcd_div_gcd hg0).symm
  have hcop2 : Nat.Coprime r (x ^ 3 / e₀) := Nat.coprime_div_gcd_div_gcd he0
  have hcop : Nat.Coprime (p * (x ^ 3 / e₀)) r :=
    Nat.coprime_mul_iff_left.mpr ⟨hcop1.coprime_dvd_right (Dvd.intro e₀ hr), hcop2.symm⟩
  have hA : Int.gcd (((p * (x ^ 3 / e₀) : ℕ) : ℤ)) r = 1 := by
    rw [Int.gcd_natCast_natCast]; exact hcop
  have hmN : r * e₀ * Nat.gcd m h = m := by rw [hr, hℓ]
  have Em : (m : ℝ) = (r : ℝ) * e₀ * (Nat.gcd m h : ℝ) := by exact_mod_cast hmN.symm
  have Eh : (h : ℝ) = (p : ℝ) * (Nat.gcd m h : ℝ) := by exact_mod_cast hp.symm
  have EX : (x : ℝ) ^ 3 = ((x ^ 3 / e₀ : ℕ) : ℝ) * e₀ := by exact_mod_cast hY.symm
  have hgR : (0 : ℝ) < (Nat.gcd m h : ℝ) := by exact_mod_cast hg0
  have he0R : (0 : ℝ) < e₀ := by exact_mod_cast he0
  have hrR : (0 : ℝ) < r := by exact_mod_cast hr0
  have hθ : ((((p * (x ^ 3 / e₀) : ℕ) : ℤ)) : ℝ) / (r : ℕ) = (((h : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / m := by
    simp only [Nat.cast_mul, Int.cast_mul, Int.cast_natCast]
    rw [Em, Eh, EX]
    field_simp
  set β : ℝ := (((h : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2 with hβ
  set γ : ℝ := (((h : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 3 with hγ
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (i): Lemma C
    rw [x3_U_tent hmR]
    refine (Lumen.Fejer.lemmaC r T hr0 (by omega) _ (Int.isCoprime_iff_gcd_eq_one.2 hA) _ _ _
      ⟨0, by rw [hθ]; simp⟩ k₀).trans ?_
    exact x3_rho_le T r hT hr0
  · intro hTr
    rw [x3_U_tent hmR]
    refine (Lumen.Fejer.lemmaC r T hr0 (by omega) _ (Int.isCoprime_iff_gcd_eq_one.2 hA) _ _ _
      ⟨0, by rw [hθ]; simp⟩ k₀).trans ?_
    unfold Lumen.Fejer.rho
    rw [if_pos hTr]
  · intro hθ0
    set y : ℝ := (p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + η with hy
    have hθy : θ = |y - round y| := rfl
    have hry : (r : ℝ) * (β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r) = y := by
      rw [hy, hβ]
      change (r : ℝ) * ((((h : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / (m : ℝ) ^ 2 + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r) =
        (p : ℝ) * (x : ℝ) ^ 3 / ((e₀ : ℝ) * m) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ)
      push_cast
      rw [Em, Eh]
      field_simp
    have hθle : θ ≤ 1 / 2 := by rw [hθy]; exact abs_sub_round y
    have hsinθ : 0 < Real.sin (π * θ) := by
      apply Real.sin_pos_of_pos_of_lt_pi
      · exact mul_pos Real.pi_pos hθ0
      · nlinarith [Real.pi_pos]
    have hsq : Real.sin (π * θ) ^ 2 = Real.sin (π * y) ^ 2 := by rw [hθy]; exact x3_sin_sq y (round y)
    have hsy : Real.sin (π * ((r : ℝ) * (β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r))) ≠ 0 := by
      rw [hry]
      intro h0
      have : Real.sin (π * θ) ^ 2 = 0 := by rw [hsq, h0]; ring
      have := pow_pos hsinθ 2
      linarith
    have hc := x3_classes T r hr0 (β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r) hsy
    rw [hry, ← hsq] at hc
    have hU := x3_U_le hT hmR k₀ h hr0 hA hθ hβ hγ
    have hsr : 0 < √(r : ℝ) := Real.sqrt_pos.2 hrR
    have hs : √(r : ℝ) * √(r : ℝ) = r := Real.mul_self_sqrt hrR.le
    have hS : 0 < Real.sin (π * θ) ^ 2 := pow_pos hsinθ 2
    have hc' : ∑ j ∈ range r, ‖∑ i ∈ range T, ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * i)‖ ^ 2 ≤
        (r : ℝ) ^ 2 / Real.sin (π * θ) ^ 2 := by
      refine le_of_eq_of_le ?_ hc
      refine sum_congr rfl (fun j _ => ?_)
      rfl
    refine hU.trans ?_
    rw [x3_rpow]
    calc 1 / (T : ℝ) ^ 2 * (1 / √(r : ℝ) * ∑ j ∈ range r,
          ‖∑ i ∈ range T, ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * i)‖ ^ 2)
        ≤ 1 / (T : ℝ) ^ 2 * (1 / √(r : ℝ) * ((r : ℝ) ^ 2 / Real.sin (π * θ) ^ 2)) := by
          gcongr
      _ = (r : ℝ) * √(r : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2) := by
          rw [show (r : ℝ) ^ 2 = (r : ℝ) * √(r : ℝ) * √(r : ℝ) by rw [mul_assoc, hs]; ring]
          field_simp
  · intro hr1
    have hA1 : Int.gcd (((p * (x ^ 3 / e₀) : ℕ) : ℤ)) (1 : ℕ) = 1 := by have h' := hA; rwa [hr1] at h'
    have hθ1 : ((((p * (x ^ 3 / e₀) : ℕ) : ℤ)) : ℝ) / (1 : ℕ) = (((h : ℕ) : ℤ) : ℝ) * (x : ℝ) ^ 3 / m := by
      rw [← hθ, hr1]
    rw [x3_U_one hT hmR k₀ h hA1 hθ1 hβ hγ, x3_DT T hT, hβ, Int.cast_natCast]

end F12S.R10
