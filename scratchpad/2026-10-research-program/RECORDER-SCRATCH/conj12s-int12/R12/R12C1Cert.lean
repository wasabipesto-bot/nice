import R12Defs
import R10X2Median
import R11Y1Cert

/-!
# Round 12, leg L8: C1 `seg_cert` (ND (3); XII5 Lemmas 3–6 for an arbitrary cube phase, folded to `h ≥ 1`)
(`R12C1Cert`)

Round 10's `median_mass` on the window `win` of the `Seg` (centre `a₀ = A + T − 1`, which fits since
`2T + 5 ≤ E`), then round 11's `cert_cross` (DONE: `F12S/r11-work/NOTES-3.md`, leg L3; `build/R11Y1Cert.olean` on
eventeo; source sha256 `517bd55d…c519a7`) with `CrossWin = Seg.disjoint` and `Ugen = Ucub` (same body). The
folding R-7 (design Part 3.3): `Fmin` is even, `|U(−h)| = |U(h)|` (`U(−h)` is the conjugate of `U(h)`), and the
sum over `0 < |h| < 2m` is the sum over `h = 1 … 2m − 1` of the two signs (`c1_fold`); the weights are
`w(h) = (|V(h)| + |V(−h)|)/2 ∈ [0, 1]`, and the mass side is a finite part of the median's series of nonnegative
terms. Helpers carry the prefix `c1_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10 ComplexConjugate

lemma c1_Fmin_neg (t : ℝ) : Fmin (-t) = Fmin t := by
  unfold Fmin; rw [abs_neg]

lemma c1_Fmin_zero {t : ℝ} (ht : 2 < |t|) : Fmin t = 0 := by
  unfold Fmin; rw [if_neg (by linarith)]

/-- `|U(−h)| = |U(h)|`: the weights are real, so `U(−h)` is the conjugate of `U(h)` -/
lemma c1_U_neg (m : ℕ) (F : ℤ → ℝ) (T : ℕ) (k₀ : ℤ) (h : ℤ) :
    ‖Ucub m F T k₀ (-h)‖ = ‖Ucub m F T k₀ h‖ := by
  have e : Ucub m F T k₀ (-h) = conj (Ucub m F T k₀ h) := by
    unfold Ucub
    rw [map_sum]
    refine sum_congr rfl (fun κ _ => ?_)
    rw [map_mul, Complex.conj_ofReal, x2_eX_conj]
    congr 2
    push_cast
    ring
  rw [e, Complex.norm_conj]

/-- `|V(h)| ≤ 1` for a probability weight -/
lemma c1_V_le {m x : ℕ} {ε : ℤ} (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a) (h1 : ∑ a ∈ S, v a = 1)
    (h : ℤ) : ‖Vsq m x ε S v h‖ ≤ 1 := by
  unfold Vsq
  refine (norm_sum_le _ _).trans (le_of_eq ?_)
  rw [← h1]
  refine sum_congr rfl (fun a _ => ?_)
  rw [norm_mul, x2_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hv a)]

/-- the sum over `0 < |h| < 2m` is the sum over `h = 1 … 2m − 1` of both signs -/
lemma c1_fold (m : ℕ) (f : ℤ → ℝ) :
    ∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0), f h =
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), (f (h : ℤ) + f (-(h : ℤ))) := by
  have hs : (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0) =
      (Finset.Icc 1 (2 * m - 1)).image (fun h : ℕ => (h : ℤ)) ∪
        (Finset.Icc 1 (2 * m - 1)).image (fun h : ℕ => -(h : ℤ)) := by
    ext z
    simp only [mem_filter, mem_Ioo, mem_union, mem_image, mem_Icc]
    constructor
    · rintro ⟨⟨h1, h2⟩, h0⟩
      rcases lt_or_gt_of_ne h0 with hn | hp
      · exact Or.inr ⟨(-z).toNat, ⟨by omega, by omega⟩, by omega⟩
      · exact Or.inl ⟨z.toNat, ⟨by omega, by omega⟩, by omega⟩
    · rintro (⟨a, ⟨ha1, ha2⟩, rfl⟩ | ⟨a, ⟨ha1, ha2⟩, rfl⟩) <;> exact ⟨⟨by omega, by omega⟩, by omega⟩
  have hdisj : Disjoint ((Finset.Icc 1 (2 * m - 1)).image (fun h : ℕ => (h : ℤ)))
      ((Finset.Icc 1 (2 * m - 1)).image (fun h : ℕ => -(h : ℤ))) := by
    rw [Finset.disjoint_left]
    intro z hz1 hz2
    simp only [mem_image, mem_Icc] at hz1 hz2
    obtain ⟨a, ⟨ha1, -⟩, rfl⟩ := hz1
    obtain ⟨b, ⟨hb1, -⟩, hb⟩ := hz2
    omega
  rw [hs, sum_union hdisj,
    sum_image (fun a _ b _ h => by have h' : ((a : ℕ) : ℤ) = (b : ℤ) := h; omega),
    sum_image (fun a _ b _ h => by have h' : -((a : ℕ) : ℤ) = -(b : ℤ) := h; omega), sum_add_distrib]

/-- C1 `seg_cert` (ND (3); XII5 Lemmas 3–6 for an arbitrary cube phase, folded to `h ≥ 1`): weights
`w h = (|V(h)| + |V(−h)|)/2 ∈ [0, 1]` of the median square average with `Σ 2f(h/b)·w h ≤ 2b/T` and
`1/2 ≤ Σ 2f(h/b)·|U(h)|·w h + 8/b³`. Only `disjoint` and `win` of the `Seg` are used: `median_mass` (round 10)
on the window of `win`, the certificate `cert1` for an arbitrary phase (round 11's `cert_cross`, `Ugen = Ucub`
by `rfl`), `|U(−h)| = |U(h)|` and the finite support of `Fmin` -/
theorem seg_cert {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 := by
  obtain ⟨lo', hi', hW⟩ := hS.win
  obtain ⟨S, v, hSr, hv, hv1, hmed⟩ :=
    median_mass hm hx1 hxm hε hW hT (a₀ := A + T - 1) (by omega) (by omega)
  have hcert := F12S.R11.cert_cross (m := m) (x := x) (E := E) (ε := ε) (A := A) (lo := lo) (hi := hi)
    (F := F) hm hS.disjoint hT hlo hhi S
    (fun a ha => ⟨by have := hSr a ha; omega, by have := hSr a ha; omega⟩) v hv (le_of_eq hv1)
  have hbpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  -- the mass side: a finite part of the median's series
  have hfs : Summable (fun z : ℤ => Fmin ((z : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v z‖) := by
    apply summable_of_ne_finset_zero (s := Finset.Icc (-(3 * (m : ℤ))) (3 * m))
    intro z hz
    rw [Finset.mem_Icc] at hz
    have hh : 3 * (m : ℤ) + 1 ≤ |z| := by
      rw [le_abs]
      by_contra hc
      push Not at hc
      omega
    have hh' : 3 * (m : ℝ) + 1 ≤ |(z : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hh
    have h2 : 2 < |(z : ℝ) / ((m : ℝ) + 1)| := by
      rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos]
      have : (2 : ℝ) ≤ m := by exact_mod_cast hm
      linarith
    simp only [c1_Fmin_zero h2, zero_mul]
  have key1 : ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) =
      ∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v h‖ := by
    rw [c1_fold m (fun z : ℤ => Fmin ((z : ℝ) / ((m : ℝ) + 1)) * ‖Vsq m x ε S v z‖)]
    refine sum_congr rfl (fun h _ => ?_)
    have e1 : (((-(h : ℤ)) : ℤ) : ℝ) / ((m : ℝ) + 1) = -((h : ℝ) / ((m : ℝ) + 1)) := by push_cast; ring
    simp only [e1, c1_Fmin_neg, Int.cast_natCast]
    ring
  have key2 : ∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖F12S.R11.Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖ =
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) := by
    rw [c1_fold m (fun z : ℤ => Fmin ((z : ℝ) / ((m : ℝ) + 1)) * ‖F12S.R11.Ugen m F T k₀ z‖ *
      ‖Vsq m x ε S v z‖)]
    refine sum_congr rfl (fun h _ => ?_)
    have e1 : (((-(h : ℤ)) : ℤ) : ℝ) / ((m : ℝ) + 1) = -((h : ℝ) / ((m : ℝ) + 1)) := by push_cast; ring
    have e2 : ‖F12S.R11.Ugen m F T k₀ (-(h : ℤ))‖ = ‖Ucub m F T k₀ h‖ := c1_U_neg m F T k₀ h
    have e3 : ‖F12S.R11.Ugen m F T k₀ (h : ℤ)‖ = ‖Ucub m F T k₀ h‖ := rfl
    simp only [e1, e2, e3, c1_Fmin_neg, Int.cast_natCast]
    ring
  have c1 : ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) ≤ 2 * ((m : ℝ) + 1) / T := by
    rw [key1]
    exact (hfs.sum_le_tsum _ (fun z _ => mul_nonneg (x2_Fmin_nonneg _) (norm_nonneg _))).trans hmed
  have c2 : (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) *
        ‖Ucub m F T k₀ h‖ * ((‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2) +
        8 / ((m : ℝ) + 1) ^ 3 := by
    rw [← key2]
    have h1 : (∑ a ∈ S, v a) / 2 = 1 / 2 := by rw [hv1]
    linarith [hcert]
  refine ⟨fun h => (‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2, fun h => ⟨?_, ?_⟩, c1, c2⟩
  · show 0 ≤ (‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2
    positivity
  · have h1 := c1_V_le (m := m) (x := x) (ε := ε) S v hv hv1 (h : ℤ)
    have h2 := c1_V_le (m := m) (x := x) (ε := ε) S v hv hv1 (-(h : ℤ))
    show (‖Vsq m x ε S v (h : ℤ)‖ + ‖Vsq m x ε S v (-(h : ℤ))‖) / 2 ≤ 1
    linarith

end F12S.R12
