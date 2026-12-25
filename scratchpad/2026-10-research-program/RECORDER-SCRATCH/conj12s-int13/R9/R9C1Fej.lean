import R9Defs

/-!
# Round 9, leg L3: C1 `fej_alias` (two-lifts (8)) (`R9C1Fej`)

The centred Fejér mean of `e((A/d)·v(v−1)/2 + βv)`, `gcd(A, d) = 1`, is at most `(1/√d)·d²/(4T²δ²)`,
`δ = ‖dβ + η‖ > 0` (`η = 1/2` for even `d`, `0` for odd `d`). Text (two-lifts §3, "Distance bound"): the quadratic
part has a Fourier expansion on `(j + η)/d`, `j mod d`, with magnitudes `1/√d`; sum the nonnegative Fejér kernels at
`β + (j + η)/d`; orthogonality in `j` gives `d/T²` times the sum over the `d` residue classes of squared geometric
sums, each at most `1/(4δ²)`.

Lean route: `g(u) = e((2A·C(u,2) − εu)/(2d))` (`ε = 1` for even `d`) is `d`-periodic (`l3_h_per`); its discrete
Fourier coefficients `ĝ_j` satisfy `|ĝ_j|² = 1/d` (`l3_gauss`, the complete sum over one period squared, as in
Lemma C's `corr_bound`) and invert (`l3_invert`); the Fejér mean of `e(θv)` is `|G(θ)|²/T²` (`Lumen.Fejer.tent_identity`);
the classes (`l3_classes`) and the geometric sum bound (`four_distInt_le_norm_ee_sub_one`).
-/

namespace F12S.R9

open Real Finset F12S WeylTop

/-! ## Integer phases -/

def l3_eps (d : ℕ) : ℤ := if d % 2 = 0 then 1 else 0
def l3_tri (v : ℤ) : ℤ := v * (v - 1) / 2

lemma l3_two_tri (v : ℤ) : 2 * l3_tri v = v * (v - 1) := by
  have h : (2 : ℤ) ∣ v * (v - 1) := by
    rcases Int.even_or_odd v with ⟨k, hk⟩ | ⟨k, hk⟩ <;> subst hk
    · exact ⟨k * (k + k - 1), by ring⟩
    · exact ⟨(2 * k + 1) * k, by ring⟩
  exact Int.mul_ediv_cancel' h

lemma l3_tri_cast (v : ℤ) : ((l3_tri v : ℤ) : ℝ) = (v : ℝ) * ((v : ℝ) - 1) / 2 := by
  have h : ((2 * l3_tri v : ℤ) : ℝ) = ((v * (v - 1) : ℤ) : ℝ) := by rw [l3_two_tri]
  push_cast at h
  linarith

lemma l3_tri_add (u t : ℤ) : l3_tri (u + t) = l3_tri u + u * t + l3_tri t := by
  apply mul_left_cancel₀ (two_ne_zero : (2 : ℤ) ≠ 0)
  rw [mul_add, mul_add, l3_two_tri, l3_two_tri, l3_two_tri]
  ring

/-- `N_j(u) = 2A·C(u,2) − (ε + 2j)u` -/
def l3_N (A : ℤ) (d : ℕ) (j u : ℤ) : ℤ := 2 * A * l3_tri u - (l3_eps d + 2 * j) * u

/-- `h_j(u) = e(N_j(u)/(2d))` -/
noncomputable def l3_h (A : ℤ) (d : ℕ) (j u : ℤ) : ℂ := ee ((l3_N A d j u : ℝ) / (2 * d))

lemma l3_odd_A {A : ℤ} {d : ℕ} (hA : Int.gcd A d = 1) (h2 : d % 2 = 0) : ¬ (2 : ℤ) ∣ A := by
  intro h
  have hd : (2 : ℤ) ∣ (d : ℤ) := by exact_mod_cast Nat.dvd_of_mod_eq_zero h2
  have := Int.dvd_gcd h hd
  rw [hA] at this
  norm_num at this

lemma l3_N_shift {A : ℤ} {d : ℕ} (hA : Int.gcd A d = 1) (j u : ℤ) :
    ∃ q : ℤ, l3_N A d j (u + d) = l3_N A d j u + 2 * d * q := by
  have hpar : ∃ r : ℤ, A * ((d : ℤ) - 1) - l3_eps d = 2 * r := by
    unfold l3_eps
    split_ifs with h2
    · have hA2 := l3_odd_A hA h2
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
  unfold l3_N
  rw [l3_tri_add]
  have h2 := l3_two_tri (d : ℤ)
  linear_combination (A : ℤ) * h2 + (d : ℤ) * hr

lemma l3_h_shift {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j u : ℤ) :
    l3_h A d j (u + d) = l3_h A d j u := by
  obtain ⟨q, hq⟩ := l3_N_shift hA j u
  unfold l3_h
  have hd' : (d : ℝ) ≠ 0 := by positivity
  rw [hq, show (((l3_N A d j u + 2 * d * q : ℤ) : ℝ) / (2 * d)) = (l3_N A d j u : ℝ) / (2 * d) + (q : ℝ) by
    push_cast; field_simp, ee_add, ee_intCast, mul_one]

lemma l3_h_per {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j u k : ℤ) :
    l3_h A d j (u + d * k) = l3_h A d j u := by
  induction k using Int.induction_on with
  | zero => rw [mul_zero, add_zero]
  | succ k ih => rw [show u + (d : ℤ) * (k + 1) = (u + d * k) + d by ring, l3_h_shift hd hA, ih]
  | pred k ih =>
    rw [← ih, show u + (d : ℤ) * (-k) = (u + d * (-k - 1)) + d by ring, l3_h_shift hd hA]

lemma l3_h_mod {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j a : ℤ) :
    l3_h A d j a = l3_h A d j (a % d) := by
  rw [← l3_h_per hd hA j (a % d) (a / d)]
  congr 1
  rw [Int.emod_def]; ring

/-! ## Sums over one period -/

/-- a `d`-periodic function has the same sum over every window of length `d` -/
lemma l3_window (p : ℤ → ℂ) {d : ℕ} (hp : ∀ a, p (a + d) = p a) (k : ℕ) :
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
lemma l3_gauss {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j : ℤ) :
    ‖∑ u ∈ range d, l3_h A d j u‖ ^ 2 = d := by
  have hd0 : 0 < d := hd
  have hdR : (d : ℝ) ≠ 0 := by positivity
  have hcop : IsCoprime A (d : ℤ) := Int.isCoprime_iff_gcd_eq_one.2 hA
  apply Complex.ofReal_injective
  rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj, map_sum, sum_mul_sum]
  -- for each u', reindex the inner sum by t = u − u'
  have hinner : ∀ u' ∈ range d, ∑ u ∈ range d, l3_h A d j u * (starRingEnd ℂ) (l3_h A d j u') =
      ∑ t ∈ range d, ee ((((2 * A * l3_tri t - (l3_eps d + 2 * j) * t) : ℤ) : ℝ) / (2 * d)) *
        ee (((A * t : ℤ) : ℝ) * u' / d) := by
    intro u' _
    have hw := l3_window (fun a : ℤ => l3_h A d j a * (starRingEnd ℂ) (l3_h A d j u'))
      (fun a => by rw [l3_h_shift hd hA]) u'
    beta_reduce at hw
    rw [← hw]
    refine sum_congr rfl (fun t _ => ?_)
    unfold l3_h
    rw [ee_mul_conj, ← ee_add]
    congr 1
    unfold l3_N
    rw [l3_tri_add]
    push_cast
    field_simp
    ring
  rw [sum_comm, sum_congr rfl hinner, sum_comm]
  simp_rw [← mul_sum]
  rw [sum_eq_single 0]
  · have h0 : l3_tri 0 = 0 := by unfold l3_tri; simp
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
noncomputable def l3_c (A : ℤ) (d : ℕ) (j : ℤ) : ℂ := (1 / (d : ℂ)) * ∑ u ∈ range d, l3_h A d j u

lemma l3_c_norm {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (j : ℤ) :
    ‖l3_c A d j‖ = 1 / Real.sqrt d := by
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  have hg := l3_gauss hd hA j
  have hn : ‖∑ u ∈ range d, l3_h A d j u‖ = Real.sqrt d := by
    rw [← hg, Real.sqrt_sq (norm_nonneg _)]
  unfold l3_c
  rw [norm_mul, hn, norm_div, norm_one, Complex.norm_natCast]
  have hs : Real.sqrt d * Real.sqrt d = d := Real.mul_self_sqrt hdR.le
  have hs0 : 0 < Real.sqrt d := Real.sqrt_pos.2 hdR
  field_simp
  linarith

/-- Fourier inversion: `h_0(v) = Σ_{j<d} ĝ_j e(jv/d)` -/
lemma l3_invert {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (v : ℤ) :
    l3_h A d 0 v = ∑ j ∈ range d, l3_c A d j * ee ((j : ℝ) * v / d) := by
  have hd0 : 0 < d := hd
  have hdR : (d : ℝ) ≠ 0 := by positivity
  have hdC : (d : ℂ) ≠ 0 := by exact_mod_cast hd0.ne'
  have hterm : ∀ j u : ℕ, 1 / (d : ℂ) * l3_h A d (j : ℤ) (u : ℤ) * ee ((j : ℝ) * v / d) =
      1 / (d : ℂ) * l3_h A d 0 u * ee ((((v - u : ℤ) : ℝ)) * j / d) := by
    intro j u
    unfold l3_h l3_N
    simp only [mul_assoc, ← ee_add]
    congr 2
    push_cast
    field_simp
    ring
  calc l3_h A d 0 v
      = ∑ u ∈ range d, 1 / (d : ℂ) * l3_h A d 0 u * ∑ j ∈ range d, ee ((((v - u : ℤ) : ℝ)) * j / d) := by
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
          rw [if_pos hdv, l3_h_mod hd hA 0 v, ← hu0z]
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
    _ = ∑ j ∈ range d, ∑ u ∈ range d, 1 / (d : ℂ) * l3_h A d (j : ℤ) (u : ℤ) * ee ((j : ℝ) * v / d) := by
        rw [sum_comm]
        refine sum_congr rfl (fun u _ => ?_)
        rw [mul_sum]
        exact sum_congr rfl (fun j _ => (hterm j u).symm)
    _ = _ := by
        refine sum_congr rfl (fun j _ => ?_)
        unfold l3_c
        rw [mul_sum, sum_mul]

/-! ## The Fejér kernel and the classes -/

lemma l3_Ioo (T : ℕ) : Finset.Ioo (-(T : ℤ)) T = Icc (1 - (T : ℤ)) ((T : ℤ) - 1) := by
  ext v; simp only [mem_Ioo, mem_Icc]; omega

/-- `Σ_{|v|<T} (T − |v|)·e(θv) = |Σ_{i<T} e(θi)|²` -/
lemma l3_kernel (T : ℕ) (hT : 1 ≤ T) (θ : ℝ) :
    ∑ v ∈ Finset.Ioo (-(T : ℤ)) T, (((T : ℤ) - |v| : ℤ) : ℂ) * ee (θ * v) =
      ((‖∑ i ∈ range T, ee (θ * i)‖ ^ 2 : ℝ) : ℂ) := by
  have hT0 : (T : ℂ) ≠ 0 := by exact_mod_cast (show T ≠ 0 by omega)
  have hid := Lumen.Fejer.tent_identity T 0 (fun z => ee (θ * z))
  unfold Lumen.Fejer.tent at hid
  rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj, map_sum, sum_mul_sum, l3_Ioo]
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
lemma l3_class_img (T d c : ℕ) (hd : 1 ≤ d) (hc : c < d) :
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

/-- a class sum is at most `1/(2δ)` -/
lemma l3_class_le (T d c : ℕ) (hd : 1 ≤ d) (hc : c < d) (φ : ℝ) (hδ : 0 < distInt ((d : ℝ) * φ)) :
    ‖∑ i ∈ (range T).filter (fun i => i % d = c), ee (φ * i)‖ ≤ 1 / (2 * distInt ((d : ℝ) * φ)) := by
  have hd0 : 0 < d := hd
  rw [l3_class_img T d c hd hc, sum_image (fun a _ b _ h => by
    have : d * a = d * b := by omega
    exact Nat.eq_of_mul_eq_mul_left hd0 this)]
  have e : ∀ s : ℕ, ee (φ * ((c + d * s : ℕ) : ℝ)) = ee (φ * c) * ee ((d : ℝ) * φ) ^ s := by
    intro s
    rw [← F12.ee_nat_mul, ← ee_add]
    congr 1; push_cast; ring
  simp_rw [e]
  rw [← mul_sum, norm_mul, norm_ee, one_mul]
  set r := ee ((d : ℝ) * φ) with hr
  have h4 := four_distInt_le_norm_ee_sub_one ((d : ℝ) * φ)
  have hr1 : r ≠ 1 := by
    intro h; rw [← hr, h, sub_self, norm_zero] at h4; linarith
  rw [geom_sum_eq hr1, norm_div]
  have hnum : ‖r ^ ((T + d - 1 - c) / d) - 1‖ ≤ 2 := by
    calc _ ≤ ‖r ^ ((T + d - 1 - c) / d)‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, hr, norm_ee, one_pow, norm_one]; norm_num
  have hden : 4 * distInt ((d : ℝ) * φ) ≤ ‖r - 1‖ := h4
  rw [div_le_div_iff₀ (by linarith) (by positivity)]
  nlinarith

/-- the classes: `Σ_{j<d} |G(φ + j/d)|² ≤ d²/(4δ²)`, `δ = ‖dφ‖ > 0` -/
lemma l3_classes (T d : ℕ) (hd : 1 ≤ d) (φ : ℝ) (hδ : 0 < distInt ((d : ℝ) * φ)) :
    ∑ j ∈ range d, ‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 ≤
      (d : ℝ) ^ 2 / (4 * distInt ((d : ℝ) * φ) ^ 2) := by
  have hd0 : 0 < d := hd
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd0
  set δ := distInt ((d : ℝ) * φ) with hδdef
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
  have hb : ∀ c ∈ range d, ‖Sc c‖ ^ 2 ≤ (1 / (2 * δ)) ^ 2 := fun c hc =>
    pow_le_pow_left₀ (norm_nonneg _) (l3_class_le T d c hd (mem_range.1 hc) φ hδ) 2
  have hsum := sum_le_sum hb
  rw [sum_const, card_range, nsmul_eq_mul] at hsum
  calc (d : ℝ) * ∑ c ∈ range d, ‖Sc c‖ ^ 2 ≤ (d : ℝ) * ((d : ℝ) * (1 / (2 * δ)) ^ 2) :=
        mul_le_mul_of_nonneg_left hsum hdR.le
    _ = _ := by field_simp; ring

/-! ## C1 -/

lemma l3_exp (γ δ : ℝ) (v : ℤ) :
    Complex.exp (2 * π * Complex.I * (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + δ * v)) =
      ee (γ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + δ * v) := by
  unfold ee; push_cast; ring_nf

lemma l3_expand {A : ℤ} {d : ℕ} (hd : 1 ≤ d) (hA : Int.gcd A d = 1) (β : ℝ) (v : ℤ) :
    ee (((A : ℝ) / d) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v) =
      ∑ j ∈ range d, l3_c A d j *
        ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * v) := by
  have hdR0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hdR : (d : ℝ) ≠ 0 := hdR0.ne'
  have h1 : ee (((A : ℝ) / d) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v) =
      l3_h A d 0 v * ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d) * v) := by
    unfold l3_h l3_N l3_eps
    rw [← ee_add]
    congr 1
    rw [Int.cast_sub, Int.cast_mul, Int.cast_mul, l3_tri_cast]
    split_ifs <;> push_cast <;> field_simp <;> ring
  rw [h1, l3_invert hd hA v, sum_mul]
  refine sum_congr rfl (fun j _ => ?_)
  rw [mul_assoc, ← ee_add]
  congr 2
  field_simp
  ring

/-- C1 `fej_alias` (two-lifts (8)), as frozen -/
theorem fej_alias {T d : ℕ} (hT : 1 ≤ T) (hd : 1 ≤ d) {A : ℤ} (hA : Int.gcd A d = 1) (β : ℝ)
    (hδ : 0 < |(d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0) - round ((d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0))|) :
    fejQ T ((A : ℝ) / d) β ≤
      (1 / √(d : ℝ)) * (d : ℝ) ^ 2 /
        (4 * (T : ℝ) ^ 2 * |(d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0) -
          round ((d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0))| ^ 2) := by
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT
  set η : ℝ := if d % 2 = 0 then 1 / 2 else 0 with hη
  set φ : ℝ := β + η / d with hφ
  have hdφ : (d : ℝ) * φ = (d : ℝ) * β + η := by rw [hφ]; field_simp
  have hδ' : 0 < distInt ((d : ℝ) * φ) := by rw [hdφ]; exact hδ
  have hδe : distInt ((d : ℝ) * φ) = |(d : ℝ) * β + η - round ((d : ℝ) * β + η)| := by rw [hdφ]; rfl
  -- the sum, rewritten through the expansion
  have hsum : ∑ v ∈ Finset.Ioo (-(T : ℤ)) T, (((T : ℤ) - |v| : ℤ) : ℂ) *
      ee (((A : ℝ) / d) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v) =
      ∑ j ∈ range d, l3_c A d j *
        ((‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 : ℝ) : ℂ) := by
    simp_rw [l3_expand hd hA β, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl (fun j _ => ?_)
    rw [← l3_kernel T hT (φ + (j : ℝ) / d), mul_sum]
    refine sum_congr rfl (fun v _ => ?_)
    rw [hφ]; ring
  unfold fejQ
  simp only [l3_exp]
  rw [hsum, norm_mul, norm_div, norm_one, norm_pow, Complex.norm_natCast]
  have hb : ‖∑ j ∈ range d, l3_c A d j * ((‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 : ℝ) : ℂ)‖ ≤
      (1 / Real.sqrt d) * ∑ j ∈ range d, ‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 := by
    refine (norm_sum_le _ _).trans ?_
    rw [mul_sum]
    refine sum_le_sum (fun j _ => ?_)
    rw [norm_mul, l3_c_norm hd hA, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  have hc := l3_classes T d hd φ hδ'
  have hs0 : 0 < 1 / Real.sqrt d := by have := Real.sqrt_pos.2 hdR; positivity
  rw [← hδe]
  calc 1 / (T : ℝ) ^ 2 * ‖∑ j ∈ range d, l3_c A d j * ((‖∑ i ∈ range T, ee ((φ + (j : ℝ) / d) * i)‖ ^ 2 : ℝ) : ℂ)‖
      ≤ 1 / (T : ℝ) ^ 2 * ((1 / Real.sqrt d) * ((d : ℝ) ^ 2 / (4 * distInt ((d : ℝ) * φ) ^ 2))) :=
        mul_le_mul_of_nonneg_left (hb.trans (mul_le_mul_of_nonneg_left hc hs0.le)) (by positivity)
    _ = _ := by field_simp

end F12S.R9
