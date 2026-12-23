import R6Split
import R6LedgerDefs

/-!
# Round 6, leg 11: the line fixed (H1 of `F12S/DESIGN-ROUND6.md` §2.2, PG §4)

H1 is proved as `fixed_line'` (added hypotheses, see `NOTES-A.md`). `master_gen` is the body of C1 `master`
(`R6Master`, copied, not imported as a lemma because `master` packages it) for a given `R`, exposing the averaged
mode sums: the vanishing test expanded in its Fourier modes and averaged with the tent weights.
-/

namespace F12S.R6

open Real Finset F12S

theorem master_gen {m x Q : ℕ} {A u : ℤ} (P : Par) (hm : 16000000 ≤ m) (hA : Adm m)
    (hx1 : 1 ≤ x) (hxm : x < m) (hL : Long (m + 1) x) (hQ : 1 ≤ Q)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u ≠ 0) (hS : SideOK (gN m x) Q u.natAbs P) (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) :
    ∃ V Y : ℝ → ℝ, HasSum (fun ij : ℤ × ℤ => ∑ v ∈ Icc (1 - (Nat.floor ((P.f : ℝ) * m) : ℤ))
        ((Nat.floor ((P.f : ℝ) * m) : ℤ) - 1),
        (((((Nat.floor ((P.f : ℝ) * m) : ℕ) : ℝ) - |(v : ℝ)|) / ((Nat.floor ((P.f : ℝ) * m) : ℕ) : ℝ) ^ 2 : ℝ) : ℂ) *
          (((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v))) 0 ∧
      ∀ ij : ℤ × ℤ, ‖∑ v ∈ Icc (1 - (Nat.floor ((P.f : ℝ) * m) : ℤ)) ((Nat.floor ((P.f : ℝ) * m) : ℤ) - 1),
        (((((Nat.floor ((P.f : ℝ) * m) : ℕ) : ℝ) - |(v : ℝ)|) / ((Nat.floor ((P.f : ℝ) * m) : ℕ) : ℝ) ^ 2 : ℝ) : ℂ) *
          (((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v))‖ ≤
        wt P ij * Lumen.Fejer.rho (Nat.floor ((P.f : ℝ) * m)) (rN (ZN m Q x) R ij.1 ij.2) := by
  have hm0 : 0 < m := by omega
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hQ0 : 0 < Q := hQ
  have hQR : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hg0 : 0 < gN m x := Nat.gcd_pos_of_pos_left _ hm0
  have hGR : (1 : ℝ) ≤ gN m x := by exact_mod_cast hg0
  -- the side conditions, over ℝ
  simp only [SideOK] at hS
  obtain ⟨s1, s2, s3, s4, s5, s6, s7, s8, s9, _, s11⟩ := hS
  have r1 := (Rat.cast_lt (K := ℝ)).mpr s1
  have r2 := (Rat.cast_lt (K := ℝ)).mpr s2
  have r3 := (Rat.cast_lt (K := ℝ)).mpr s3
  have r4 := (Rat.cast_lt (K := ℝ)).mpr s4
  have r5 := (Rat.cast_le (K := ℝ)).mpr s5
  have r6 := (Rat.cast_lt (K := ℝ)).mpr s6
  have r7 := (Rat.cast_le (K := ℝ)).mpr s7
  have r8 := (Rat.cast_lt (K := ℝ)).mpr s8
  have r9 := (Rat.cast_lt (K := ℝ)).mpr s9
  have r11 := (Rat.cast_lt (K := ℝ)).mpr s11
  push_cast at r1 r2 r3 r4 r5 r6 r7 r8 r9 r11
  have hf0 : (0 : ℝ) < P.f := by linarith
  have hTle : (Nat.floor ((P.f : ℝ) * m) : ℝ) ≤ (P.f : ℝ) * m := Nat.floor_le (by positivity)
  have hT2 : 2 ≤ Nat.floor ((P.f : ℝ) * m) := by
    apply Nat.le_floor
    push_cast
    nlinarith
  set T : ℕ := Nat.floor ((P.f : ℝ) * m) with hTdef
  have hT0 : 0 < T := by omega
  -- the window
  obtain ⟨_, ε, Aw, lo, hi, _, hlen, W⟩ := Lumen.Address.long (by omega : 440 < m) hx1 hxm hL
  have hbar1 : m ≤ 10 * bar m := by unfold bar cdiv; omega
  have hbar8 : 8 ≤ bar m := by unfold bar cdiv; omega
  obtain ⟨_, _, hWl⟩ := Lumen.Address.Window.length W hm0 hbar8 le_rfl
  have hMp : (0 : ℝ) < Lumen.Address.M m x := by exact_mod_cast Lumen.Address.M_pos hm0 x
  have hgM : ((gN m x : ℕ) : ℝ) * Lumen.Address.M m x = m := by
    exact_mod_cast Lumen.Address.gM (m := m) x
  have h5m : (5 : ℝ) / m ≤ 5 / 16000000 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hmR
  have harc : (P.w : ℝ) + P.h < ((bar m : ℝ) - 5) / Lumen.Address.M m x := by
    have : (gN m x : ℝ) * (1 / 10 - 5 / 16000000) ≤ (gN m x : ℝ) * (1 / 10 - 5 / (m : ℝ)) :=
      mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    linarith
  -- Lemma H on the trimmed window
  have hrel' : (Q : ℤ) * ((x : ℤ) ^ 3) = (gN m x : ℤ) * m * A + (gN m x : ℤ) * u := by
    rw [hrel]; ring
  have hco' : Int.gcd A Q = 1 := by rw [Int.gcd_comm]; exact hco
  have hlenR : (bar m : ℝ) - 6 ≤ (hi : ℝ) - lo + 1 := by exact_mod_cast hlen
  have hbarR : (m : ℝ) ≤ 10 * (bar m : ℝ) := by exact_mod_cast hbar1
  have hkk : (1 / 10 - 2 * (Q : ℝ) * P.f - 9 / 16000000) * m ≤
      ((hi - Q * T : ℤ) : ℝ) - ((lo + Q * T : ℤ) : ℝ) := by
    push_cast
    exact window_trim hmR hlenR hbarR hTle (Nat.cast_nonneg Q)
  have hk12 : lo + Q * T ≤ hi - Q * T := by
    have : (0 : ℝ) ≤ (1 / 10 - 2 * (Q : ℝ) * P.f - 9 / 16000000) * m := by positivity
    have h' : ((lo + Q * T : ℤ) : ℝ) ≤ ((hi - Q * T : ℤ) : ℝ) := by linarith
    exact_mod_cast h'
  obtain ⟨ks, ts, hks1, hks2, hts, hn⟩ := lemmaH (g := gN m x) (m := m) (Q := Q) (X := (x : ℤ) ^ 3) (A := A)
    (τ := (gN m x : ℤ) * u) hg0 hm0 hQ0 hrel' hco'
    ((x : ℝ) ^ 3 / (m : ℝ) ^ 2 - ε * (x : ℝ) ^ 2 / m) (lo + Q * T) (hi - Q * T) hk12
  choose n hn using hn
  -- the size of the lift
  have hτ : |(((gN m x : ℤ) * u : ℤ) : ℝ)| = (gN m x : ℝ) * (u.natAbs : ℝ) := by
    push_cast
    rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (gN m x : ℝ)), Nat.cast_natAbs, Int.cast_abs]
  rw [hτ] at hts
  have hlsize : ∀ v : ℤ, |v| ≤ (T : ℤ) - 1 →
      |ts + (((gN m x : ℤ) * u : ℤ) : ℝ) * v / m| + 2 / ((m : ℝ) + 1) ≤ 1 - P.p - P.c := by
    intro v hv
    have hvR : |(v : ℝ)| ≤ (T : ℝ) - 1 := by
      have : ((|v| : ℤ) : ℝ) ≤ (((T : ℤ) - 1 : ℤ) : ℝ) := by exact_mod_cast hv
      push_cast at this; exact this
    have e1 : |ts + (((gN m x : ℤ) * u : ℤ) : ℝ) * v / m| ≤
        |ts| + (gN m x : ℝ) * (u.natAbs : ℝ) * |(v : ℝ)| / m := by
      calc |ts + (((gN m x : ℤ) * u : ℤ) : ℝ) * v / m| ≤ |ts| + |(((gN m x : ℤ) * u : ℤ) : ℝ) * v / m| :=
            abs_add_le _ _
        _ = _ := by rw [abs_div, abs_mul, hτ, abs_of_pos hmpos]
    have := lift_bound hGR hQR hmR hf0 (Nat.cast_nonneg _) hkk hTle hvR hts r11
    linarith
  set l : ℤ → ℝ := fun v => ts + (((gN m x : ℤ) * u : ℤ) : ℝ) * v / m with hl
  have hG0 : (gN m x : ℝ) ≠ 0 := by positivity
  -- x³ = g·q
  obtain ⟨q, hq⟩ : ∃ q : ℤ, (x : ℤ) ^ 3 = (gN m x : ℤ) * q := by
    obtain ⟨y, hy⟩ := Nat.gcd_dvd_right m (x ^ 2)
    refine ⟨(x : ℤ) * y, ?_⟩
    have : (x : ℤ) ^ 2 = (gN m x : ℤ) * y := by exact_mod_cast hy
    linear_combination (x : ℤ) * this
  have hqR : (x : ℝ) ^ 3 = (gN m x : ℝ) * q := by exact_mod_cast hq
  -- the address and cell arguments along the progression
  set cA : ℝ := ((Aw : ℝ) + ((bar m : ℝ) - 5) / 2) / Lumen.Address.M m x with hcA
  set Fk : ℝ → ℝ := fun z => (x : ℝ) ^ 3 * (((ks : ℝ) + Q * z) * (((ks : ℝ) + Q * z) - 1) / 2) +
      (x : ℝ) ^ 3 * ((ks : ℝ) + Q * z) / m + (x : ℝ) ^ 3 / (m : ℝ) ^ 2 with hFk
  set lR : ℝ → ℝ := fun z => ts + (((gN m x : ℤ) * u : ℤ) : ℝ) * z / m with hlR
  set Vf : ℝ → ℝ := fun z => (R : ℝ) * (Fk z - ε * (x : ℝ) ^ 2 / m - lR z) / m - cA with hVf
  set Yf : ℝ → ℝ := fun z => Fk z / m + ε * (x : ℝ) ^ 2 / m + lR z / 2 - 1 / 2 with hYf
  have hFkv : ∀ v : ℤ, Lumen.Address.phase m x (ks + Q * v) = Fk v := by
    intro v; simp only [hFk, Lumen.Address.phase]; push_cast; ring
  -- the test vanishes on the progression
  have hzero : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), trap P.w P.h (Vf v) * trap P.p P.c (Yf v) = 0 := by
    intro v hv
    rw [mem_Icc] at hv
    have hv' : |v| ≤ (T : ℤ) - 1 := abs_le.mpr ⟨by omega, hv.2⟩
    have hpl := placement (Q := Q) (T := T) (lo := lo) (hi := hi) (ks := ks)
      (by have := hks1; push_cast at this; linarith) (by have := hks2; push_cast at this; linarith) hv'
    obtain ⟨k, hk⟩ : ∃ k : ℤ, k = ks + Q * v := ⟨_, rfl⟩
    have hkR : (k : ℝ) = ks + Q * v := by rw [hk]; push_cast; ring
    have hFkk : Lumen.Address.phase m x k = Fk v := by rw [hk]; exact hFkv v
    rw [← hk] at hpl
    have hk2 : ((k * (k - 1) / 2 : ℤ) : ℝ) = (k : ℝ) * ((k : ℝ) - 1) / 2 := by
      rw [Int.cast_div (Int.even_mul_pred_self k).two_dvd (by norm_num)]
      push_cast; ring
    have he : Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m =
        l v + gN m x * ((n v + q * (k * (k - 1) / 2) : ℤ) : ℝ) := by
      have hnv := hn v
      simp only [hl]
      unfold Lumen.Address.phase
      push_cast
      rw [hk2]
      push_cast at hnv
      linear_combination hnv + ((k : ℝ) * ((k : ℝ) - 1) / 2) * hqR + ((x : ℝ) ^ 3 / m) * hkR
    have hV := vanish W hm0 hR r4 r6 harc hpl.1 hpl.2 he (hlsize v hv')
    -- rewrite the two arguments
    have eV : (((R * (n v + q * (k * (k - 1) / 2)) : ℤ) : ℝ)) / Lumen.Address.M m x -
        ((Aw : ℝ) + ((bar m : ℝ) - 5) / 2) / Lumen.Address.M m x = Vf v := by
      simp only [hVf]
      rw [← hFkk]
      have hj : (((n v + q * (k * (k - 1) / 2)) : ℤ) : ℝ) =
          (Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m - l v) / (gN m x : ℝ) := by
        rw [he]; field_simp; ring
      have hlv : l v = lR v := by simp only [hl, hlR]
      push_cast
      push_cast at hj
      rw [hj, hlv, hcA, ← hgM]
      field_simp
    have eY : ∃ N : ℤ, Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + l v / 2 - 1 / 2 =
        Yf v + N := by
      refine ⟨-(⌊Lumen.Address.phase m x k / m⌋ +
        ⌊Int.fract (Lumen.Address.phase m x k / m) + ε * (x : ℝ) ^ 2 / m⌋), ?_⟩
      simp only [hYf, Lumen.Address.shifted]
      rw [← hFkk]
      have hlv : l v = lR v := by simp only [hl, hlR]
      rw [hlv]
      unfold Int.fract
      push_cast
      ring
    obtain ⟨N, hN⟩ := eY
    rw [eV, hN, trap_add_int] at hV
    exact hV
  -- Fourier expansion at each point of the progression, averaged with the tent weights
  set φ : ℤ → ℂ := fun v => ((((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) with hφ
  set c : ℤ × ℤ → ℝ := fun ij => coef P.p P.c ij.1 * coef P.w P.h ij.2 with hcdef
  set Φ : ℤ × ℤ → ℝ → ℝ := fun ij z => (ij.1 : ℝ) * Yf z + (ij.2 : ℝ) * Vf z with hΦ
  set F : ℤ × ℤ → ℂ := fun ij => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
      φ v * ((c ij : ℂ) * WeylTop.ee (Φ ij v)) with hF
  have hFsum : HasSum F 0 := by
    have H := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) φ
      (fun v ij => (c ij : ℂ) * WeylTop.ee (Φ ij v))
      (fun v => ((trap P.w P.h (Vf v) * trap P.p P.c (Yf v) : ℝ) : ℂ))
      (fun v _ => fourier_product r4 r5 r8 r6 r7 r9 (Vf v) (Yf v))
    have h0 : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
        φ v * (((trap P.w P.h (Vf v) * trap P.p P.c (Yf v) : ℝ)) : ℂ) = 0 := by
      apply sum_eq_zero
      intro v hv
      rw [hzero v hv]; simp
    rw [h0] at H
    exact H
  -- each mode: its average is a tent average of a quadratic phase
  have hmode : ∀ ij : ℤ × ℤ, F ij = (c ij : ℂ) * Lumen.Fejer.tent T 0 (fun z => WeylTop.ee
      (Lumen.Fejer.phase ((Q : ℝ) ^ 2 * (ij.1 + ij.2 * R) * (x : ℝ) ^ 3 / m)
        (Φ ij 1 - Φ ij 0) (Φ ij 0) z)) := by
    intro ij
    simp only [hF, Lumen.Fejer.tent, mul_sum]
    apply sum_congr rfl
    intro v _
    have hpoly : Φ ij v = Lumen.Fejer.phase ((Q : ℝ) ^ 2 * (ij.1 + ij.2 * R) * (x : ℝ) ^ 3 / m)
        (Φ ij 1 - Φ ij 0) (Φ ij 0) (0 + v) := by
      simp only [hΦ, hYf, hVf, hFk, hlR, Lumen.Fejer.phase]
      push_cast
      ring
    rw [hpoly, hφ]
    push_cast
    ring
  -- the bound per mode
  have hbound : ∀ ij : ℤ × ℤ, ‖F ij‖ ≤ wt P ij * Lumen.Fejer.rho T (rN (ZN m Q x) R ij.1 ij.2) := by
    intro ij
    rw [hmode, norm_mul, Complex.norm_real, Real.norm_eq_abs, hcdef]
    simp only
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [← den_eq m x Q hm0 hQ hx1 R ij.1 ij.2]
    obtain ⟨hr, _, _⟩ := Lumen.Projection.reduce hm0 (Lumen.Projection.numer x R Q (ij.1, ij.2))
    obtain ⟨a, ha, hθ⟩ := Lumen.Projection.reduced_phase hm0 (Lumen.Projection.numer x R Q (ij.1, ij.2))
    apply Lumen.Fejer.lemmaC _ T hr hT0 a ha
    refine ⟨0, ?_⟩
    rw [Int.cast_zero, add_zero]
    show _ = (a : ℝ) / (Lumen.Projection.red m (Lumen.Projection.numer x R Q (ij.1, ij.2)) : ℕ)
    rw [← hθ]
    simp only [Lumen.Projection.numer]
    push_cast
    ring
  refine ⟨Vf, Yf, hFsum, hbound⟩

/-! ## Helpers for H1 -/

lemma base_eq (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) (hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p)
    (S : ℝ) :
    ∑' ij : ℤ × ℤ, (if ij = 0 then 0 else S * wt P ij) =
      S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
           (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) := by
  have hsw := wt_summable P hh hc
  have h1 : ∑' ij : ℤ × ℤ, (if ij = 0 then 0 else S * wt P ij) = S * (∑' ij, wt P ij - wt P 0) := by
    have H := (hsw.hasSum.update 0 0).mul_left S
    have hfun : (fun ij : ℤ × ℤ => if ij = 0 then 0 else S * wt P ij) =
        fun ij => S * Function.update (wt P) 0 0 ij := by
      funext ij
      simp only [Function.update_apply]
      split_ifs <;> simp
    rw [hfun, H.tsum_eq]
    ring
  have hnp : Summable (fun n : ℤ => ‖|coef P.p P.c n|‖) := by simpa using coef_summable (w := (P.p : ℝ)) hc
  have hnw : Summable (fun n : ℤ => ‖|coef P.w P.h n|‖) := by simpa using coef_summable (w := (P.w : ℝ)) hh
  have h2 : ∑' ij, wt P ij = (∑' n, |coef P.p P.c n|) * (∑' n, |coef P.w P.h n|) :=
    (tsum_prod_gen (fun n => |coef P.p P.c n|) (fun n => |coef P.w P.h n|) hnp hnw).symm
  rw [h1, h2, tsum_split0 _ (coef_summable hc), tsum_split0 _ (coef_summable hh)]
  have hp' : |coef P.p P.c 0| = P.p := by simp [coef, abs_of_nonneg hp0]
  have hw' : |coef P.w P.h 0| = P.w := by simp [coef, abs_of_nonneg hw0]
  have hwt0 : wt P 0 = P.p * P.w := by
    show |coef P.p P.c 0| * |coef P.w P.h 0| = _
    rw [hp', hw']
  rw [hp', hw', hwt0]
  ring

lemma ee_integral (a : ℝ) (k : ℤ) :
    ∫ u in (0 : ℝ)..1, WeylTop.ee (a + k * u) = if k = 0 then WeylTop.ee a else 0 := by
  have e : ∀ u : ℝ, WeylTop.ee (a + k * u) = WeylTop.ee a * Complex.exp ((2 * π * Complex.I * k) * (u : ℂ)) := by
    intro u; rw [WeylTop.ee_add]; unfold WeylTop.ee; congr 2; push_cast; ring
  simp only [e]
  rw [intervalIntegral.integral_const_mul]
  split_ifs with hk
  · subst hk; simp
  · have hc : (2 * π * Complex.I * k : ℂ) ≠ 0 := by
      have : (k : ℂ) ≠ 0 := Int.cast_ne_zero.mpr hk
      have := Complex.ofReal_ne_zero.mpr pi_ne_zero
      simp [Complex.I_ne_zero, *]
    rw [integral_exp_mul_complex hc]
    have h1 : Complex.exp (2 * π * Complex.I * k * ((1 : ℝ) : ℂ)) = 1 := by
      rw [show (2 * π * Complex.I * k * ((1 : ℝ) : ℂ) : ℂ) = (k : ℂ) * (2 * π * Complex.I) by push_cast; ring]
      exact Complex.exp_int_mul_two_pi_mul_I k
    rw [h1]
    simp

/-- the sum of the modes on the line `j + N·i = 0` is the projection integral (XII15 Lemma E) -/
lemma line_hasSum {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) (N : ℕ) (V Y : ℝ) :
    HasSum (fun ij : ℤ × ℤ => if ij.2 + N * ij.1 = 0 then
        ((coef p c ij.1 * coef w h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y + (ij.2 : ℝ) * V) else 0)
      ((∫ u in (0 : ℝ)..1, trap w h (V + u) * trap p c (Y + N * u) : ℝ) : ℂ) := by
  set F : ℤ × ℤ → ℝ → ℂ := fun ij u =>
    ((coef p c ij.1 * coef w h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * (Y + N * u) + (ij.2 : ℝ) * (V + u)) with hF
  have hbs : Summable (fun ij : ℤ × ℤ => |coef p c ij.1| * |coef w h ij.2|) :=
    summable_prod_abs (coef p c) (coef w h) (coef_summable hc) (coef_summable hh)
  have hnorm : ∀ ij u, ‖F ij u‖ = |coef p c ij.1| * |coef w h ij.2| := by
    intro ij u
    simp only [hF, norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_mul]
  have H := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := MeasureTheory.volume)
    (a := 0) (b := 1) (F := F) (f := fun u => ((trap w h (V + u) * trap p c (Y + N * u) : ℝ) : ℂ))
    (fun ij _ => |coef p c ij.1| * |coef w h ij.2|)
    (fun ij => by
      apply Continuous.aestronglyMeasurable
      simp only [hF]; unfold WeylTop.ee; fun_prop)
    (fun ij => Filter.Eventually.of_forall (fun u _ => le_of_eq (hnorm ij u)))
    (Filter.Eventually.of_forall (fun u _ => hbs))
    intervalIntegrable_const
    (Filter.Eventually.of_forall (fun u _ => fourier_product hh hw h1 hc hp h2 (V + u) (Y + N * u)))
  rw [intervalIntegral.integral_ofReal] at H
  convert H using 1
  funext ij
  simp only [hF]
  rw [intervalIntegral.integral_const_mul]
  have e : ∀ u : ℝ, (ij.1 : ℝ) * (Y + N * u) + (ij.2 : ℝ) * (V + u) =
      ((ij.1 : ℝ) * Y + (ij.2 : ℝ) * V) + ((ij.2 + N * ij.1 : ℤ) : ℝ) * u := by
    intro u; push_cast; ring
  simp only [e]
  rw [ee_integral]
  split_ifs <;> simp

lemma re_le_of_hasSum {G : ℤ × ℤ → ℂ} {a : ℂ} {K : ℤ × ℤ → ℝ} (hG : HasSum G a) (hK : Summable K)
    (hle : ∀ ij, ‖G ij‖ ≤ K ij) : a.re ≤ ∑' ij, K ij := by
  have hre : HasSum (fun ij => (G ij).re) a.re := Complex.reCLM.hasSum hG
  exact hasSum_le (fun ij => (Complex.re_le_norm (G ij)).trans (hle ij)) hre hK.hasSum

lemma sqrt_add_le' {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) : Real.sqrt (x + y) ≤ Real.sqrt x + Real.sqrt y := by
  rw [Real.sqrt_le_left (by positivity)]
  nlinarith [Real.sq_sqrt hx, Real.sq_sqrt hy, mul_nonneg (Real.sqrt_nonneg x) (Real.sqrt_nonneg y)]

/-- off the line `(1, −N)`: the determinant bound (A5) -/
lemma off_alpha {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (N r : ℕ) (hr : rN Z R 1 (-(N : ℤ)) = r) {e : ℝ} (he : 0 < e)
    (hZe : 16000000 / e ≤ (Z : ℝ)) (i j : ℤ) (hoff : j + N * i ≠ 0) :
    alpha Z R (i, j) ≤ Real.sqrt (e * r * |(j : ℝ)| / 16000000) + Real.sqrt (e * r * N * |(i : ℝ)| / 16000000) := by
  have hd := det_dvd' hZ R 1 (-(N : ℤ)) i j
  rw [hr] at hd
  have hval : (r : ℤ) * rN Z R i j * (1 * j - i * -(N : ℤ)) = (r : ℤ) * rN Z R i j * (j + N * i) := by ring
  rw [hval] at hd
  have hr0 : 0 < rN Z R 1 (-(N : ℤ)) := rN_pos hZ R 1 _
  rw [hr] at hr0
  have hne : (r : ℤ) * rN Z R i j * (j + N * i) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by exact_mod_cast hr0.ne') (by exact_mod_cast (rN_pos hZ R i j).ne')) hoff
  have hle : (Z : ℤ) ≤ |(r : ℤ) * rN Z R i j * (j + N * i)| := Int.le_of_dvd (abs_pos.mpr hne) ((dvd_abs _ _).mpr hd)
  have hleR : (Z : ℝ) ≤ (r : ℝ) * rN Z R i j * (|(j : ℝ)| + N * |(i : ℝ)|) := by
    have h1 : ((|(r : ℤ) * rN Z R i j * (j + N * i)| : ℤ) : ℝ) ≤ (r : ℝ) * rN Z R i j * (|(j : ℝ)| + N * |(i : ℝ)|) := by
      push_cast
      rw [abs_mul, abs_mul, Nat.abs_cast, Nat.abs_cast]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      calc |(j : ℝ) + N * i| ≤ |(j : ℝ)| + |(N : ℝ) * i| := abs_add_le _ _
        _ = |(j : ℝ)| + N * |(i : ℝ)| := by rw [abs_mul, Nat.abs_cast]
    have h2 : (Z : ℝ) ≤ ((|(r : ℤ) * rN Z R i j * (j + N * i)| : ℤ) : ℝ) := by exact_mod_cast hle
    linarith
  have hM : (0 : ℝ) < 16000000 / e := by positivity
  have hal := alpha_le_of (r := rN Z R i j) (a := (r : ℝ) * (|(j : ℝ)| + N * |(i : ℝ)|)) hM
    (by nlinarith [hZe, hleR])
  unfold alpha; simp only
  refine hal.trans ?_
  rw [show (r : ℝ) * (|(j : ℝ)| + N * |(i : ℝ)|) / (16000000 / e) =
      e * r * |(j : ℝ)| / 16000000 + e * r * N * |(i : ℝ)| / 16000000 by field_simp]
  exact sqrt_add_le' (by positivity) (by positivity)

/-- on the line: `α(k·(1, −N)) = √(gcd(|k|, r)/r)` -/
lemma on_alpha {Z : ℕ} (hZ : 0 < Z) (R : ℤ) (N r : ℕ) (hr : rN Z R 1 (-(N : ℤ)) = r) (k : ℤ) (hk : k ≠ 0) :
    alpha Z R (k, -(N * k)) = Real.sqrt (Nat.gcd k.natAbs r / (r : ℝ)) := by
  unfold alpha; simp only
  have := rN_mul_int hZ R 1 (-(N : ℤ)) k hk
  rw [mul_one, show k * -(N : ℤ) = -(N * k) by ring, hr] at this
  rw [this]
  have hr0 : 0 < r := by rw [← hr]; exact rN_pos hZ R 1 _
  have hg0 : 0 < Nat.gcd k.natAbs r := Nat.gcd_pos_of_pos_right _ hr0
  rw [Nat.cast_div (Nat.gcd_dvd_right _ _) (by positivity), Real.sqrt_div' _ (by positivity : (0:ℝ) ≤ (Nat.gcd k.natAbs r : ℝ)),
    Real.sqrt_div' _ (by positivity : (0:ℝ) ≤ (r : ℝ))]
  have : 0 < Real.sqrt (Nat.gcd k.natAbs r : ℝ) := Real.sqrt_pos.mpr (by positivity)
  field_simp


lemma max_split_half {α a b s : ℝ} (h : α ≤ a + b) :
    max 0 (α - s) ≤ max 0 (a - s / 2) + max 0 (b - s / 2) := by
  apply max_le (by positivity)
  have := le_max_right 0 (a - s / 2)
  have := le_max_right 0 (b - s / 2)
  linarith

lemma sqrt_abs_nonneg_fun (f : ℤ → ℝ) : (0 : ℤ → ℝ) ≤ fun n : ℤ => Real.sqrt |(n : ℝ)| * |f n| :=
  fun n => mul_nonneg (Real.sqrt_nonneg _) (abs_nonneg (f n))

/-- the projection integral of T5 in the form produced by `line_hasSum` -/
lemma proj_lower {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) {N : ℕ} (hN : 1 ≤ N) (V Y : ℝ) :
    w - (1 - p) * (Nat.ceil ((N : ℝ) * (w + h)) : ℝ) / N ≤
      ∫ u in (0 : ℝ)..1, trap w h (V + u) * trap p c (Y + N * u) := by
  have hT5 := line_integral_lower hh hw h1 hc hp h2 (-(N : ℤ)) (by omega) (V + 1) (Y + 1 / 2)
  rw [Int.natAbs_neg, Int.natAbs_natCast] at hT5
  refine hT5.trans (le_of_eq ?_)
  have e := intervalIntegral.integral_comp_sub_left (fun u => trap w h (V + u) * trap p c (Y + N * u)) (1 : ℝ)
    (a := 0) (b := 1)
  simp only [sub_zero, sub_self] at e
  rw [← e]
  apply intervalIntegral.integral_congr
  intro v _
  simp only
  have e1 : V + 1 - v = V + (1 - v) := by ring
  have e2 : Y + 1 / 2 + ((-(N : ℤ) : ℤ) : ℝ) * v - 1 / 2 = (Y + N * (1 - v)) + ((-(N : ℤ) : ℤ) : ℝ) := by
    push_cast; ring
  rw [e1, e2, trap_add_int]

lemma coef_abs_le_one {w h : ℝ} (hh : 0 < h) {n : ℤ} (hn : n ≠ 0) : |coef w h n| ≤ 1 := by
  refine (coef_abs_le_inv hh hn).trans ?_
  have hpos : (0 : ℝ) < |(n : ℝ)| := by rw [abs_pos]; exact_mod_cast hn
  rw [div_le_one (by positivity)]
  have h1 : (1 : ℝ) ≤ |(n : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hn
  nlinarith [Real.pi_gt_three]

lemma line_B2_sum {Z : ℕ} (hZpos : 0 < Z) (R : ℤ) (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c)
    (N r : ℕ) (hN : 1 ≤ N) (hr : rN Z R 1 (-(N : ℤ)) = r) :
    ∑' ij : ℤ × ℤ, (if ij ≠ 0 ∧ ij.2 + (N : ℤ) * ij.1 = 0 then wt P ij * alpha Z R ij else 0) =
      2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) := by
  have hrpos : 0 < r := by rw [← hr]; exact rN_pos hZpos R 1 _
  set B2 : ℤ × ℤ → ℝ := fun ij => if ij ≠ 0 ∧ ij.2 + (N : ℤ) * ij.1 = 0 then wt P ij * alpha Z R ij else 0
    with hB2
  show ∑' ij, B2 ij = _
  set ef : ℤ → ℤ × ℤ := fun k => (k, -((N : ℤ) * k)) with hef
  have hinj : Function.Injective ef := by
    intro a b hab; simp only [hef, Prod.mk.injEq] at hab; exact hab.1
  have hsupp : Function.support B2 ⊆ Set.range ef := by
    intro ij hij
    rw [Function.mem_support] at hij
    simp only [hB2] at hij
    split_ifs at hij with h1
    · refine ⟨ij.1, ?_⟩
      simp only [hef]
      ext
      · rfl
      · simp only; linarith [h1.2]
    · exact absurd rfl hij
  rw [← hinj.tsum_eq hsupp]
  set hl : ℤ → ℝ := fun k => if k = 0 then 0 else
    |coef P.p P.c k| * |coef P.w P.h ((N : ℤ) * k)| * Real.sqrt (Nat.gcd k.natAbs r / (r : ℝ)) with hhl
  have hBe : ∀ k, B2 (ef k) = hl k := by
    intro k
    simp only [hB2, hef, hhl]
    by_cases hk : k = 0
    · subst hk; simp
    · have hc1 : (k, -((N : ℤ) * k)) ≠ 0 ∧ -((N : ℤ) * k) + (N : ℤ) * k = 0 :=
        ⟨fun h => hk (congrArg Prod.fst h), by ring⟩
      rw [if_pos hc1, if_neg hk]
      have := on_alpha hZpos R N r hr k hk
      rw [this]
      simp only [wt]
      rw [coef_neg]
  simp only [hBe]
  have hev : ∀ k, hl (-k) = hl k := by
    intro k
    simp only [hhl, neg_eq_zero, Int.natAbs_neg]
    split_ifs
    · rfl
    · rw [coef_neg, show (N : ℤ) * -k = -((N : ℤ) * k) by ring, coef_neg]
  have hterm : ∀ k : ℕ, hl ((k : ℤ) + 1) = |coef P.w P.h (((k : ℤ) + 1) * N)| * |coef P.p P.c ((k : ℤ) + 1)| *
      Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) := by
    intro k
    simp only [hhl]
    rw [if_neg (by omega)]
    have : ((k : ℤ) + 1).natAbs = k + 1 := by omega
    rw [this, mul_comm (N : ℤ)]
    ring
  have hs : Summable (fun k : ℕ => hl ((k : ℤ) + 1)) := by
    have hinj' : Function.Injective (fun k : ℕ => (k : ℤ) + 1) := by intro a b h; simp only at h; omega
    refine Summable.of_nonneg_of_le (fun k => ?_) (fun k => ?_)
      ((coef_summable (w := (P.p : ℝ)) hc).comp_injective hinj')
    · rw [hterm]; positivity
    · rw [hterm]
      simp only [Function.comp]
      have hn0 : ((k : ℤ) + 1) * N ≠ 0 := mul_ne_zero (by omega) (by exact_mod_cast (by omega : N ≠ 0))
      have hx1' := coef_abs_le_one (w := (P.w : ℝ)) hh hn0
      have hsq : Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ)) ≤ 1 := by
        rw [Real.sqrt_le_one, div_le_one (by exact_mod_cast hrpos)]
        exact_mod_cast Nat.gcd_le_right _ hrpos
      have h0 := abs_nonneg (coef P.p P.c ((k : ℤ) + 1))
      calc |coef P.w P.h (((k : ℤ) + 1) * N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) r / (r : ℝ))
          ≤ 1 * |coef P.p P.c ((k : ℤ) + 1)| * 1 :=
            mul_le_mul (mul_le_mul_of_nonneg_right hx1' h0) hsq (Real.sqrt_nonneg _) (by positivity)
        _ = |coef P.p P.c ((k : ℤ) + 1)| := by ring
  have H := hasSum_int_even (by simp [hhl]) hev hs
  rw [H.tsum_eq]
  simp only [hterm]

/-! ## H1 -/

/-- H1 (PG §4): the frozen `fixed_line` plus `u ≠ 0`, `1 ≤ l.N`, `b₀ < S` (see `NOTES-A.md`) -/
theorem fixed_line' {m x : ℕ} {A u : ℤ} (l : Line4) (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hL : Long (m + 1) x) (hg : gN m x = l.g) (hd : dN m x = l.d) (hQ : 1 ≤ l.Q)
    (hrel : (l.Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (l.Q : ℤ) A = 1)
    (ht : u.natAbs = l.t) (hS : SideOK l.g l.Q l.t l.P)
    (hconsts : Real.sqrt (16000000 / (eLo l.d l.Q l.t : ℝ)) / ((l.P.f : ℝ) * 16000000 - 1) ≤ l.S ∧
      1 / (4 * Real.sqrt ((l.P.f : ℝ) * 16000000 - 1)) ≤ l.b₀)
    (R : ℤ) (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)]) (hr : rN (ZN m l.Q x) R 1 (-(l.N : ℤ)) = l.r)
    (hu : u ≠ 0) (hN : 1 ≤ l.N) (hbS : (l.b₀ : ℝ) < l.S) :
    let P := l.P
    let s : ℝ := l.S - l.b₀
    let e : ℝ := eHi l.g l.d l.Q l.t
    max ((P.w : ℝ) * P.p - 2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * l.N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)))
        ((P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N) ≤
      l.S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
              (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) +
      ∑' ij : ℤ × ℤ, wt P ij * (max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / 16000000) - s / 2) +
                                max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / 16000000) - s / 2)) := by
  intro P s e
  have hm0 : 0 < m := by omega
  have hS' : SideOK (gN m x) l.Q u.natAbs l.P := by rw [hg, ht]; exact hS
  obtain ⟨V, Y, hF, hbd⟩ := master_gen l.P hm hA hx1 hxm hL hQ hrel hco hu hS' R hR
  have hS2 := hS
  simp only [SideOK] at hS2
  obtain ⟨s1, _, _, s4, s5, s6, s7, s8, s9, _, _⟩ := hS2
  have r1 : (2 : ℝ) < (l.P.f : ℝ) * 16000000 := by exact_mod_cast s1
  have hh : (0 : ℝ) < l.P.h := by exact_mod_cast s4
  have hhw : (l.P.h : ℝ) ≤ l.P.w := by exact_mod_cast s5
  have hc : (0 : ℝ) < l.P.c := by exact_mod_cast s6
  have hcp : (l.P.c : ℝ) ≤ l.P.p := by exact_mod_cast s7
  have h8 : (l.P.w : ℝ) + l.P.h < 1 := by exact_mod_cast s8
  have h9 : (l.P.p : ℝ) + l.P.c < 1 := by exact_mod_cast s9
  have hw0 : (0 : ℝ) ≤ l.P.w := by linarith
  have hp0 : (0 : ℝ) ≤ l.P.p := by linarith
  -- denominators
  obtain ⟨_, heLo, heHi, _⟩ := e_bounds hm0 hQ hx1 hxm hrel hco hu
  rw [hd, ht] at heLo
  rw [hg, hd, ht] at heHi
  set Z := ZN m l.Q x with hZdef
  set eN' := eN m l.Q x with hedef
  have hZe : Z * eN' = m := Z_mul_e
  have he0 : 0 < eN' := Nat.gcd_pos_of_pos_left _ hm0
  have hZpos : 0 < Z := Z_pos hm0
  have ht0 : 0 < l.t := by rw [← ht]; exact Int.natAbs_pos.mpr hu
  have hg0 : 0 < l.g := by rw [← hg]; exact Nat.gcd_pos_of_pos_left _ hm0
  have heHi0 : 0 < eHi l.g l.d l.Q l.t := by
    unfold eHi; apply Nat.gcd_pos_of_pos_right; positivity
  have hee : eN' ≤ eHi l.g l.d l.Q l.t := Nat.le_of_dvd heHi0 heHi
  have heLo0 : 0 < eLo l.d l.Q l.t := Nat.pos_of_dvd_of_pos heLo he0
  have heLoe : eLo l.d l.Q l.t ≤ eN' := Nat.le_of_dvd he0 heLo
  have hZR : (Z : ℝ) = m / eN' := by rw [← hZe]; push_cast; field_simp
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hE0 : (0 : ℝ) < e := by simp only [e]; exact_mod_cast heHi0
  have hZE : 16000000 / e ≤ (Z : ℝ) := by
    rw [hZR]
    calc 16000000 / e ≤ 16000000 / (eN' : ℝ) :=
          div_le_div_of_nonneg_left (by norm_num) (by exact_mod_cast he0) (by simp only [e]; exact_mod_cast hee)
      _ ≤ m / eN' := div_le_div_of_nonneg_right hmR (by positivity)
  have hZle : (Z : ℝ) ≤ m / eLo l.d l.Q l.t := by
    rw [hZR]
    exact div_le_div_of_nonneg_left (by positivity) (by exact_mod_cast heLo0) (by exact_mod_cast heLoe)
  set T := Nat.floor ((l.P.f : ℝ) * m) with hTdef
  have hT2 : 2 ≤ T := by apply Nat.le_floor; push_cast; nlinarith
  have hT0 : 0 < T := by omega
  obtain ⟨hSm1, hSm2⟩ := S_mono (eLo := eLo l.d l.Q l.t) (f := (l.P.f : ℝ)) hm heLo0 r1
  have hSZ : Real.sqrt Z / T ≤ l.S := by
    refine le_trans ?_ (hSm1.trans hconsts.1)
    exact div_le_div_of_nonneg_right (Real.sqrt_le_sqrt hZle) (Nat.cast_nonneg _)
  have hb : 1 / (4 * Real.sqrt T) ≤ l.b₀ := hSm2.trans hconsts.2
  have hS0 : (0 : ℝ) < l.S := lt_of_le_of_lt (le_trans (by positivity) hb) hbS
  have hs0 : 0 ≤ s := by simp only [s]; linarith
  have hrpos : 0 < l.r := by rw [← hr]; exact rN_pos hZpos R 1 _
  -- the functions
  set φ : ℤ → ℝ := fun v => ((T : ℝ) - |(v : ℝ)|) / (T : ℝ) ^ 2 with hφ
  set cc : ℤ × ℤ → ℝ := fun ij => coef P.p P.c ij.1 * coef P.w P.h ij.2 with hcc
  set F : ℤ × ℤ → ℂ := fun ij => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1),
    ((φ v : ℝ) : ℂ) * ((cc ij : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)) with hFdef
  have hFs : HasSum F 0 := hF
  have hFb : ∀ ij, ‖F ij‖ ≤ wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) := hbd
  have hφsum : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v = 1 := by
    have h := tent_one hT0
    unfold Lumen.Fejer.tent at h
    simp only [mul_one, zero_add, ← Complex.ofReal_sum] at h
    exact Complex.ofReal_eq_one.mp h
  have hφ0 : ∀ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 0 ≤ φ v := by
    intro v hv
    rw [mem_Icc] at hv
    simp only [hφ]
    apply div_nonneg _ (by positivity)
    have : |(v : ℝ)| ≤ T := by
      rw [← Int.cast_abs]
      have : |v| ≤ (T : ℤ) := abs_le.mpr ⟨by omega, by omega⟩
      exact_mod_cast this
    linarith
  have hF0 : F 0 = (((P.w : ℝ) * P.p : ℝ) : ℂ) := by
    simp only [hFdef, hcc]
    have e0 : ∀ v : ℤ, ((φ v : ℝ) : ℂ) * (((coef P.p P.c (0 : ℤ × ℤ).1 * coef P.w P.h (0 : ℤ × ℤ).2 : ℝ) : ℂ) *
        WeylTop.ee ((((0 : ℤ × ℤ).1 : ℤ) : ℝ) * Y v + (((0 : ℤ × ℤ).2 : ℤ) : ℝ) * V v)) =
        (((P.w : ℝ) * P.p : ℝ) : ℂ) * ((φ v : ℝ) : ℂ) := by
      intro v
      simp [coef, WeylTop.ee]
      ring
    rw [sum_congr rfl (fun v _ => e0 v), ← mul_sum]
    have : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ)) = 1 := by exact_mod_cast hφsum
    rw [this, mul_one]
  -- the three comparison functions
  set off : ℤ × ℤ → Prop := fun ij => ij.2 + (l.N : ℤ) * ij.1 ≠ 0 with hoff
  set B1 : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else (l.S : ℝ) * wt P ij with hB1
  set B2 : ℤ × ℤ → ℝ := fun ij => if ij ≠ 0 ∧ ij.2 + (l.N : ℤ) * ij.1 = 0 then wt P ij * alpha Z R ij else 0
    with hB2
  set B3 : ℤ × ℤ → ℝ := fun ij => wt P ij * (max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / 16000000) - s / 2) +
      max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / 16000000) - s / 2)) with hB3
  have hwt0 := wt_nonneg P
  have hal0 := alpha_nonneg Z R
  have hal1 := alpha_le_one hZpos R
  have hB10 : ∀ ij, 0 ≤ B1 ij := fun ij => by
    simp only [hB1]; split_ifs <;> [exact le_refl 0; exact mul_nonneg hS0.le (hwt0 ij)]
  have hB20 : ∀ ij, 0 ≤ B2 ij := fun ij => by
    simp only [hB2]; split_ifs <;> [exact mul_nonneg (hwt0 ij) (hal0 ij); exact le_refl 0]
  have hB30 : ∀ ij, 0 ≤ B3 ij := fun ij => mul_nonneg (hwt0 ij) (by positivity)
  have hsw := wt_summable P hh hc
  have sB1 : Summable B1 := Summable.of_nonneg_of_le hB10 (fun ij => by
      simp only [hB1]; split_ifs <;> [exact mul_nonneg hS0.le (hwt0 ij); exact le_refl _])
    (hsw.mul_left (l.S : ℝ))
  have sB2 : Summable B2 := Summable.of_nonneg_of_le hB20 (fun ij => by
      simp only [hB2]; split_ifs
      · exact mul_le_of_le_one_right (hwt0 ij) (hal1 ij)
      · exact hwt0 ij) hsw
  have sB3 : Summable B3 := by
    have sj : Summable (fun ij : ℤ × ℤ => |coef P.p P.c ij.1| * (Real.sqrt |(ij.2 : ℝ)| * |coef P.w P.h ij.2|)) :=
      summable_prod_gen (fun i => |coef P.p P.c i|) (fun j => Real.sqrt |(j : ℝ)| * |coef P.w P.h j|)
        (coef_summable hc) (sqrt_coef_summable hh) (abs_fun_nonneg (coef P.p P.c)) (sqrt_abs_nonneg_fun (coef P.w P.h))
    have si : Summable (fun ij : ℤ × ℤ => (Real.sqrt |(ij.1 : ℝ)| * |coef P.p P.c ij.1|) * |coef P.w P.h ij.2|) :=
      summable_prod_gen (fun i => Real.sqrt |(i : ℝ)| * |coef P.p P.c i|) (fun j => |coef P.w P.h j|)
        (sqrt_coef_summable hc) (coef_summable hh) (sqrt_abs_nonneg_fun (coef P.p P.c)) (abs_fun_nonneg (coef P.w P.h))
    refine Summable.of_nonneg_of_le hB30 (fun ij => ?_)
      ((sj.mul_left (Real.sqrt (e * l.r / 16000000))).add (si.mul_left (Real.sqrt (e * l.r * l.N / 16000000))))
    simp only [hB3, wt]
    have k1 : max 0 (Real.sqrt (e * l.r * |(ij.2 : ℝ)| / 16000000) - s / 2) ≤
        Real.sqrt (e * l.r / 16000000) * Real.sqrt |(ij.2 : ℝ)| := by
      rw [← Real.sqrt_mul (by positivity), show e * l.r / 16000000 * |(ij.2 : ℝ)| =
        e * l.r * |(ij.2 : ℝ)| / 16000000 by ring]
      exact max_le (Real.sqrt_nonneg _) (by linarith)
    have k2 : max 0 (Real.sqrt (e * l.r * l.N * |(ij.1 : ℝ)| / 16000000) - s / 2) ≤
        Real.sqrt (e * l.r * l.N / 16000000) * Real.sqrt |(ij.1 : ℝ)| := by
      rw [← Real.sqrt_mul (by positivity), show e * l.r * l.N / 16000000 * |(ij.1 : ℝ)| =
        e * l.r * l.N * |(ij.1 : ℝ)| / 16000000 by ring]
      exact max_le (Real.sqrt_nonneg _) (by linarith)
    have hw := mul_nonneg (abs_nonneg (coef P.p P.c ij.1)) (abs_nonneg (coef P.w P.h ij.2))
    have := mul_le_mul_of_nonneg_left (add_le_add k1 k2) hw
    nlinarith
  -- the per-mode bound
  have hrho : ∀ ij : ℤ × ℤ, Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤ l.S + max 0 (alpha Z R ij - s) := by
    intro ij
    have := rho_split hT0 (rN_pos hZpos R ij.1 ij.2) (rN_le (Z := Z) R ij.1 ij.2) hSZ hb
    unfold alpha; simp only [s]; exact this
  have hoffb : ∀ ij : ℤ × ℤ, ij.2 + (l.N : ℤ) * ij.1 ≠ 0 →
      wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) ≤ (l.S : ℝ) * wt P ij + B3 ij := by
    intro ij hij
    have hα := off_alpha hZpos R l.N l.r hr hE0 hZE ij.1 ij.2 hij
    have h1 := max_split_half (s := s) hα
    have := mul_le_mul_of_nonneg_left ((hrho ij).trans (add_le_add le_rfl h1)) (hwt0 ij)
    simp only [hB3]
    linarith
  -- lower bound 1
  set Bm : ℤ × ℤ → ℝ := fun ij => if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN Z R ij.1 ij.2) with hBm
  have hpt : ∀ ij, Bm ij ≤ B1 ij + B2 ij + B3 ij := by
    intro ij
    simp only [hBm]
    by_cases h0 : ij = 0
    · rw [if_pos h0]; linarith [hB10 ij, hB20 ij, hB30 ij]
    rw [if_neg h0]
    have hB1' : B1 ij = (l.S : ℝ) * wt P ij := by simp only [hB1, if_neg h0]
    by_cases hl : ij.2 + (l.N : ℤ) * ij.1 = 0
    · have hB2' : B2 ij = wt P ij * alpha Z R ij := by
        have hc2 : ij ≠ 0 ∧ ij.2 + (l.N : ℤ) * ij.1 = 0 := ⟨h0, hl⟩
        simp only [hB2, if_pos hc2]
      have h1 : max 0 (alpha Z R ij - s) ≤ alpha Z R ij := max_le (hal0 ij) (by linarith)
      have := mul_le_mul_of_nonneg_left ((hrho ij).trans (add_le_add le_rfl h1)) (hwt0 ij)
      rw [hB1', hB2']
      linarith [hB30 ij]
    · have := hoffb ij hl
      rw [hB1']
      linarith [hB20 ij]
  have hBm0 : ∀ ij, 0 ≤ Bm ij := fun ij => by
    simp only [hBm]; split_ifs <;> [exact le_refl 0; exact mul_nonneg (hwt0 ij) (rho_nonneg _ _)]
  have sBm : Summable Bm := Summable.of_nonneg_of_le hBm0 hpt ((sB1.add sB2).add sB3)
  have hwp : (P.w : ℝ) * P.p ≤ ∑' ij, Bm ij :=
    master_abstract hFs sBm hF0 (by simp [hBm]) (fun ij hij => by
      simp only [hBm, if_neg hij]; exact hFb ij)
  have hsum1 : ∑' ij, Bm ij ≤ ∑' ij, B1 ij + ∑' ij, B2 ij + ∑' ij, B3 ij := by
    rw [← sB1.tsum_add sB2, ← (sB1.add sB2).tsum_add sB3]
    exact sBm.tsum_le_tsum hpt ((sB1.add sB2).add sB3)
  have eB1 : ∑' ij, B1 ij = l.S * ((P.w + ∑' j : ℤ, if j = 0 then 0 else |coef P.w P.h j|) *
              (P.p + ∑' i : ℤ, if i = 0 then 0 else |coef P.p P.c i|) - P.w * P.p) :=
    base_eq P hh hc hw0 hp0 l.S
  -- the line sum
  have eB2 : ∑' ij, B2 ij = 2 * ∑' k : ℕ, |coef P.w P.h (((k : ℤ) + 1) * l.N)| * |coef P.p P.c ((k : ℤ) + 1)| *
            Real.sqrt (Nat.gcd (k + 1) l.r / (l.r : ℝ)) :=
    line_B2_sum hZpos R P hh hc l.N l.r hN hr
  -- lower bound 2
  set Iv : ℤ → ℝ := fun v => ∫ u in (0 : ℝ)..1, trap P.w P.h (V v + u) * trap P.p P.c (Y v + l.N * u) with hIv
  have hline := avg_hasSum (Icc (1 - (T : ℤ)) ((T : ℤ) - 1)) (fun v => ((φ v : ℝ) : ℂ))
    (fun v (ij : ℤ × ℤ) => if ij.2 + (l.N : ℤ) * ij.1 = 0 then
        ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v) else 0)
    (fun v => ((Iv v : ℝ) : ℂ))
    (fun v _ => line_hasSum hh hhw h8 hc hcp h9 l.N (V v) (Y v))
  have hG := hline.sub hFs
  rw [sub_zero] at hG
  have hGle : ∀ ij : ℤ × ℤ, ‖(fun ij : ℤ × ℤ => ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
      (if ij.2 + (l.N : ℤ) * ij.1 = 0 then
        ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v) else 0))
        ij - F ij‖ ≤ B1 ij + B3 ij := by
    intro ij
    simp only
    by_cases hl : ij.2 + (l.N : ℤ) * ij.1 = 0
    · have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
          (if ij.2 + (l.N : ℤ) * ij.1 = 0 then
            ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)
            else 0)) = F ij := by
        simp only [hFdef, hcc]
        apply sum_congr rfl; intro v _; rw [if_pos hl]
      rw [e1, sub_self, norm_zero]
      linarith [hB10 ij, hB30 ij]
    · have e1 : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) *
          (if ij.2 + (l.N : ℤ) * ij.1 = 0 then
            ((coef P.p P.c ij.1 * coef P.w P.h ij.2 : ℝ) : ℂ) * WeylTop.ee ((ij.1 : ℝ) * Y v + (ij.2 : ℝ) * V v)
            else 0)) = 0 := by
        apply sum_eq_zero; intro v _; rw [if_neg hl, mul_zero]
      rw [e1, zero_sub, norm_neg]
      have h0 : ij ≠ 0 := by
        intro h; apply hl; rw [h]; simp
      have hB1' : B1 ij = (l.S : ℝ) * wt P ij := by simp only [hB1, if_neg h0]
      rw [hB1']
      exact (hFb ij).trans (hoffb ij hl)
  have hre := re_le_of_hasSum hG (sB1.add sB3) hGle
  rw [sB1.tsum_add sB3] at hre
  have hsumre : (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((φ v : ℝ) : ℂ) * ((Iv v : ℝ) : ℂ)).re =
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v := by
    rw [← Complex.ofReal_re (∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v)]
    congr 1; push_cast; rfl
  rw [hsumre] at hre
  have hlow2 : (P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N ≤
      ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v * Iv v := by
    calc _ = ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), φ v *
          ((P.w : ℝ) - (1 - P.p) * (Nat.ceil ((l.N : ℝ) * (P.w + P.h)) : ℝ) / l.N) := by
            rw [← sum_mul, hφsum, one_mul]
      _ ≤ _ := by
          apply sum_le_sum
          intro v hv
          exact mul_le_mul_of_nonneg_left (proj_lower hh hhw h8 hc hcp h9 hN (V v) (Y v)) (hφ0 v hv)
  apply max_le
  · linarith
  · linarith

end F12S.R6
