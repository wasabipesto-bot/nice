import R8STest

/-!
# Round 8, leg S8 part 1: the weighted core of T2 (`R8SExtractCore`), builder E

`ext_core` is builder A's `sep_core` (`R8STest`) at `q = 1`, for `g = 7` and `7 ∣ X`, with the two changes of
heavy-seven §3 "Extraction" (XII15 Proposition 1):
* the lift is the sawtooth `t(k) = 7·(f(k) − round f(k))`, `f(k) = (F(k) − εx²/m)/7`, not an affine lift;
* the tent weights are multiplied by `Λ(f(k))`, a cutoff with `Λ(y) > 0 ⇒ ‖y‖ < a₀` whose products
  `Λ(y)·e(λ(y − round y))` have Fourier series with non-negative coefficients summing to 1 (Lemma F (i), an explicit
  hypothesis `hΛF`).
The product still vanishes (`vanish_sep` where `Λ > 0`), the line part is at least `(w − p)·Λ` per point
(`proj_lower2`), and each off-line mode keeps the bound of `sep_core`: `e(j·f(k))` adds `j·(X/7)·C(k, 2)` (an integer
multiple of `C(k, 2)`) and linear terms, and Lemma C is uniform in the linear coefficient; the coefficients over `j`
sum to 1.
-/

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address

lemma ext_ee_add_int (z : ℝ) (n : ℤ) : WeylTop.ee (z + n) = WeylTop.ee z := by
  rw [WeylTop.ee_add, WeylTop.ee_intCast, mul_one]

set_option maxHeartbeats 1000000 in
/-- the weighted core of T2 (see the header) -/
theorem ext_core {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg7 : gN m x = 7)
    (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
    (h7X : (7 : ℤ) ∣ X)
    (k₀ : ℤ) {T : ℕ} (hT : 1 ≤ T)
    (hwin : CrossWin m x E ε A F (k₀ - ((T : ℤ) - 1)) (k₀ + ((T : ℤ) - 1)))
    {a₀ : ℝ} (Λ : ℝ → ℝ) (hΛ0 : ∀ y, 0 ≤ Λ y) (hΛs : ∀ y, 0 < Λ y → |y - round y| < a₀)
    (hΛF : ∀ lam : ℝ, ∃ cf : ℤ → ℝ, (∀ j, 0 ≤ cf j) ∧ HasSum cf 1 ∧
      ∀ y : ℝ, HasSum (fun j : ℤ => ((cf j : ℝ) : ℂ) * WeylTop.ee ((j : ℝ) * y))
        (((Λ y : ℝ) : ℂ) * WeylTop.ee (lam * (y - round y))))
    {w h p c : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : 7 * a₀ + 2 / ((m : ℝ) + 1) ≤ p - c)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (l₀ n₀ : ℤ) (hl₀ : l₀ ≠ 0) (hn₀ : n₀ ≠ 0) :
    ∃ G : ℤ × ℤ → ℂ, ∃ I : ℝ,
      (w - p) * ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) *
          Λ ((F (k₀ + v) - ε * (x : ℝ) ^ 2 / m) / 7) ≤ I ∧ 0 ≤ I ∧ HasSum G I ∧
      ∀ ij : ℤ × ℤ, ‖G ij‖ ≤ (if ij.2 * l₀ - ij.1 * n₀ = 0 then 0 else
        |Pt p c ij.1| * |coef w h ij.2| *
          Lumen.Fejer.rho T (Lumen.Projection.red m (((1 : ℕ) : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X))) := by
  have hm0 : 0 < m := by omega
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have hT0 : 0 < T := hT
  have hg7R : (gN m x : ℝ) = 7 := by rw [hg7]; norm_num
  have hMx : (M m x : ℝ) = m / 7 := by
    have := gM_real m x
    rw [hg7R] at this
    rw [← this]; ring
  obtain ⟨X7, hX7⟩ := h7X
  choose cf hcf0 hcf1 hcfs using hΛF
  -- the lift (functions introduced by `obtain` with their defining equations)
  obtain ⟨f, hf⟩ : ∃ f : ℤ → ℝ, ∀ k, f k = (F k - ε * (x : ℝ) ^ 2 / m) / 7 := ⟨_, fun k => rfl⟩
  obtain ⟨t, ht⟩ : ∃ t : ℤ → ℝ, ∀ k, t k = 7 * (f k - round (f k)) := ⟨_, fun k => rfl⟩
  have hsplit : ∀ k, F k - ε * (x : ℝ) ^ 2 / m = t k + (gN m x : ℝ) * ((round (f k) : ℤ) : ℝ) := by
    intro k; rw [hg7R, ht, hf]; ring
  set cA0 : ℝ := ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x with hcA0
  obtain ⟨Vk, hVk⟩ : ∃ Vk : ℤ → ℝ, ∀ k, Vk k = ((R * round (f k) : ℤ) : ℝ) / M m x -
      ((A : ℝ) + ((E : ℝ) - 5) / 2) / M m x := ⟨_, fun k => rfl⟩
  obtain ⟨Yk, hYk⟩ : ∃ Yk : ℤ → ℝ, ∀ k, Yk k = shifted m x ε (F k) + t k / 2 := ⟨_, fun k => rfl⟩
  obtain ⟨wt, hwt⟩ : ∃ wt : ℤ → ℝ, ∀ v, wt v = ((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 * Λ (f (k₀ + v)) :=
    ⟨_, fun v => rfl⟩
  have htent0 : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ ((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 := by
    intro v hv
    rw [mem_Icc] at hv
    apply div_nonneg _ (by positivity)
    have : |(v : ℝ)| ≤ T := by
      rw [← Int.cast_abs]
      have : |v| ≤ (T : ℤ) := abs_le.mpr ⟨by omega, by omega⟩
      exact_mod_cast this
    linarith
  have hwt0 : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ wt v := fun v hv => by
    rw [hwt]; exact mul_nonneg (htent0 v hv) (hΛ0 _)
  -- the weighted test vanishes at every point of the window
  have hzero : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
      wt v * (trap w h (Vk (k₀ + v)) * (1 - trap p c (Yk (k₀ + v)))) = 0 := by
    intro v hv
    rw [mem_Icc] at hv
    rcases (hΛ0 (f (k₀ + v))).lt_or_eq with hpos | h0
    · have hs := hΛs _ hpos
      have htt : |t (k₀ + v)| + 2 / ((m : ℝ) + 1) ≤ p - c := by
        have e : |t (k₀ + v)| = 7 * |f (k₀ + v) - round (f (k₀ + v))| := by
          rw [ht, abs_mul]; norm_num
        rw [e]; linarith
      have hz := vanish_sep hwin hm0 hR hh hc harc (k := k₀ + v) (j := round (f (k₀ + v))) (by omega) (by omega)
        (hsplit _) htt
      rw [hVk, hYk, hz, mul_zero]
    · rw [hwt, ← h0, mul_zero, zero_mul]
  -- expansion
  set φ : ℤ → ℂ := fun v => ((wt v : ℝ) : ℂ) with hφ
  set cc : ℤ × ℤ → ℝ := fun ij => Pt p c ij.1 * coef w h ij.2 with hcc
  set Φ : ℤ × ℤ → ℤ → ℝ := fun ij v => (ij.1 : ℝ) * Yk (k₀ + v) + (ij.2 : ℝ) * Vk (k₀ + v) with hΦ
  set F' : ℤ × ℤ → ℂ := fun ij => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
      φ v * ((cc ij : ℂ) * WeylTop.ee (Φ ij v)) with hF'
  have hFsum : HasSum F' 0 := by
    have H := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) φ
      (fun v ij => (cc ij : ℂ) * WeylTop.ee (Φ ij v))
      (fun v => ((trap w h (Vk (k₀ + v)) * (1 - trap p c (Yk (k₀ + v))) : ℝ) : ℂ))
      (fun v _ => fourier_product1 hh hhw hw1 hc hcp hp1 (Vk (k₀ + v)) (Yk (k₀ + v)))
    have h0 : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        φ v * (((trap w h (Vk (k₀ + v)) * (1 - trap p c (Yk (k₀ + v))) : ℝ)) : ℂ) = 0 := by
      apply sum_eq_zero
      intro v hv
      simp only [hφ]
      rw [← Complex.ofReal_mul, hzero v hv, Complex.ofReal_zero]
    rw [h0] at H
    exact H
  -- the line
  set Iv : ℤ → ℝ := fun v => ∫ s in (0 : ℝ)..1,
      trap w h (Vk (k₀ + v) + l₀ * s) * (1 - trap p c (Yk (k₀ + v) - n₀ * s)) with hIv
  have hline := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) φ
    (fun v (ij : ℤ × ℤ) => if ij.2 * l₀ - ij.1 * n₀ = 0 then
        ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Yk (k₀ + v) + (ij.2 : ℝ) * Vk (k₀ + v))
        else 0)
    (fun v => ((Iv v : ℝ) : ℂ))
    (fun v _ => line2_hasSum hh hhw hw1 hc hcp hp1 l₀ n₀ (Vk (k₀ + v)) (Yk (k₀ + v)))
  have hG := hline.sub hFsum
  rw [sub_zero] at hG
  set Itot : ℝ := ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), wt v * Iv v with hItot
  have hItotC : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * ((Iv v : ℝ) : ℂ)) = ((Itot : ℝ) : ℂ) := by
    simp only [hItot, hφ]; push_cast; rfl
  rw [hItotC] at hG
  -- one off-line mode
  have hmode : ∀ ij : ℤ × ℤ, ‖F' ij‖ ≤ |Pt p c ij.1| * |coef w h ij.2| *
      Lumen.Fejer.rho T (Lumen.Projection.red m (((1 : ℕ) : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X)) := by
    intro ij
    set lam : ℝ := 7 * ((ij.1 : ℝ) / 2 - (ij.2 : ℝ) * R / m) with hlam
    obtain ⟨P, hP⟩ : ∃ P : ℤ → ℝ, ∀ k, P k = ((ij.1 : ℝ) + ij.2 * R) * F k / m + ij.1 * (ε * (x : ℝ) ^ 2 / m) -
        ij.2 * R * (ε * (x : ℝ) ^ 2 / m) / m - ij.2 * cA0 := ⟨_, fun k => rfl⟩
    have hΦP : ∀ v : ℤ, ∃ N : ℤ, Φ ij v = (P (k₀ + v) + lam * (f (k₀ + v) - round (f (k₀ + v)))) + N := by
      intro v
      refine ⟨-(ij.1 * (⌊F (k₀ + v) / m⌋ + ⌊Int.fract (F (k₀ + v) / m) + ε * (x : ℝ) ^ 2 / m⌋)), ?_⟩
      simp only [hΦ]
      rw [hYk, hVk, hP, hlam, ht, hcA0, hMx]
      have hfe := hf (k₀ + v)
      have hfr : ((round (f (k₀ + v)) : ℤ) : ℝ) = f (k₀ + v) - (f (k₀ + v) - round (f (k₀ + v))) := by ring
      simp only [shifted]
      unfold Int.fract
      push_cast
      rw [hfr, hfe]
      field_simp
      ring
    have hv1 : ∀ v : ℤ, HasSum (fun j : ℤ => ((cf lam j : ℝ) : ℂ) * WeylTop.ee (P (k₀ + v) + (j : ℝ) * f (k₀ + v)))
        (((Λ (f (k₀ + v)) : ℝ) : ℂ) * WeylTop.ee (Φ ij v)) := by
      intro v
      obtain ⟨N, hN⟩ := hΦP v
      have H := (hcfs lam (f (k₀ + v))).mul_left (WeylTop.ee (P (k₀ + v)))
      rw [hN, ext_ee_add_int, WeylTop.ee_add]
      convert H using 1
      · funext j; rw [WeylTop.ee_add]; ring
      · ring
    have hsum := hasSum_sum (s := Icc (1 - (T : ℤ)) ((T : ℤ) - 1))
      (fun v _ => (hv1 v).mul_left (((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ)) : ℂ))
    have hF'eq : F' ij = (cc ij : ℂ) * ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          (((Λ (f (k₀ + v)) : ℝ) : ℂ) * WeylTop.ee (Φ ij v)) := by
      simp only [hF', hφ, mul_sum]
      apply sum_congr rfl
      intro v _
      rw [hwt]
      push_cast
      ring
    rw [hF'eq, norm_mul, Complex.norm_real, Real.norm_eq_abs, hcc]
    simp only
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    set ρ := Lumen.Fejer.rho T (Lumen.Projection.red m (((1 : ℕ) : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X)) with hρ
    have hb : ∀ j : ℤ, ‖∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          (((cf lam j : ℝ) : ℂ) * WeylTop.ee (P (k₀ + v) + (j : ℝ) * f (k₀ + v)))‖ ≤ cf lam j * ρ := by
      intro j
      set θ : ℝ := ((((1 : ℕ) : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X : ℤ) : ℝ) / m + ((j * X7 : ℤ) : ℝ) with hθdef
      obtain ⟨Q, hQ⟩ : ∃ Q : ℤ → ℝ, ∀ v, Q v = P (k₀ + v) + (j : ℝ) * f (k₀ + v) := ⟨_, fun v => rfl⟩
      have hpoly : ∀ v : ℤ, Q v = Lumen.Fejer.phase θ (Q 1 - Q 0) (Q 0) (0 + v) := by
        intro v
        simp only [hQ, hP, hf, hF, hθdef, Lumen.Fejer.phase, hX7]
        push_cast
        field_simp
        ring
      have e : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          (((cf lam j : ℝ) : ℂ) * WeylTop.ee (P (k₀ + v) + (j : ℝ) * f (k₀ + v))) =
          ((cf lam j : ℝ) : ℂ) * Lumen.Fejer.tent T 0 (fun z => WeylTop.ee (Lumen.Fejer.phase θ (Q 1 - Q 0) (Q 0) z)) := by
        simp only [Lumen.Fejer.tent, mul_sum]
        apply sum_congr rfl
        intro v _
        rw [← hpoly v, hQ]
        ring
      rw [e, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hcf0 lam j)]
      apply mul_le_mul_of_nonneg_left _ (hcf0 lam j)
      obtain ⟨hr, _, _⟩ := Lumen.Projection.reduce hm0 (((1 : ℕ) : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X)
      obtain ⟨a, ha, hθr⟩ := Lumen.Projection.reduced_phase hm0 (((1 : ℕ) : ℤ) ^ 2 * (ij.1 + ij.2 * R) * X)
      apply Lumen.Fejer.lemmaC _ T hr hT0 a ha
      refine ⟨j * X7, ?_⟩
      rw [hθdef, hθr]
    have hg1 : HasSum (fun j : ℤ => cf lam j * ρ) (1 * ρ) := (hcf1 lam).mul_right ρ
    have hsum' : HasSum (fun j : ℤ => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          (((cf lam j : ℝ) : ℂ) * WeylTop.ee (P (k₀ + v) + (j : ℝ) * f (k₀ + v))))
        (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
          (((Λ (f (k₀ + v)) : ℝ) : ℂ) * WeylTop.ee (Φ ij v))) := hsum
    have := hsum'.norm_le_of_bounded hg1 hb
    rwa [one_mul] at this
  refine ⟨_, Itot, ?_, ?_, hG, ?_⟩
  · rw [Finset.mul_sum]
    apply sum_le_sum
    intro v hv
    have h1 := mul_le_mul_of_nonneg_left (proj_lower2 hh hhw hw1 hc hcp hp1 hl₀ hn₀ (Vk (k₀ + v)) (Yk (k₀ + v)))
      (hwt0 v hv)
    have e : (w - p) * ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2) * Λ ((F (k₀ + v) - ε * (x : ℝ) ^ 2 / m) / 7)) =
        wt v * (w - p) := by
      rw [hwt, hf]; ring
    rw [e]
    exact h1
  · apply sum_nonneg
    intro v hv
    apply mul_nonneg (hwt0 v hv)
    simp only [hIv]
    apply intervalIntegral.integral_nonneg (by norm_num)
    intro s _
    exact mul_nonneg (trap_range w h _).1 (sub_nonneg.mpr (trap_range p c _).2)
  · intro ij
    by_cases hl : ij.2 * l₀ - ij.1 * n₀ = 0
    · rw [if_pos hl]
      have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          (if ij.2 * l₀ - ij.1 * n₀ = 0 then ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) *
            WeylTop.ee ((ij.1 : ℝ) * Yk (k₀ + v) + (ij.2 : ℝ) * Vk (k₀ + v)) else 0)) = F' ij := by
        simp only [hF', hcc, hΦ]
        apply sum_congr rfl; intro v _; rw [if_pos hl]
      rw [e1, sub_self, norm_zero]
    · rw [if_neg hl]
      have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          (if ij.2 * l₀ - ij.1 * n₀ = 0 then ((Pt p c ij.1 * coef w h ij.2 : ℝ) : ℂ) *
            WeylTop.ee ((ij.1 : ℝ) * Yk (k₀ + v) + (ij.2 : ℝ) * Vk (k₀ + v)) else 0)) = 0 := by
        apply sum_eq_zero; intro v _; rw [if_neg hl, mul_zero]
      rw [e1, zero_sub, norm_neg]
      exact hmode ij

end F12S.R8.S
