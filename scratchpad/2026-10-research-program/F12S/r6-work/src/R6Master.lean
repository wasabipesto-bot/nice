import R6Zero
import R6LayerDefs
import R6Arith

/-!
# Round 6, leg 5: the master inequality (group C of `F12S/DESIGN-ROUND6.md` §2.2)

C1 `master`, C2 `wt_summable`, statements as in the sketch `R6Layer.lean` (same names and types). The definitions
`Par`, `SideOK`, `wt` come from the shared file `R6LayerDefs`.

Route (PG §§1–2): window from `Lumen.Address.long`; progression from B1 `lemmaH` with `τ = g·u` on the window
trimmed by `Q·T` at both ends; on it the test `U(V)·P(Y)` vanishes (B3 `vanish`); expand both trapezoids (T1),
average with the Fejér (tent) weights, and bound each non-zero mode by `Lumen.Fejer.lemmaC` with the reduced
denominator (`Lumen.Projection.reduced_phase`, A3 `den_eq`).
-/

namespace F12S.R6

open Real Finset F12S

/-! ## C2 -/

/-- C2: absolute summability of the weights (needed for every `tsum` below) -/
lemma abs_fun_nonneg (f : ℤ → ℝ) : (0 : ℤ → ℝ) ≤ fun n => |f n| := fun n => abs_nonneg (f n)

lemma summable_prod_gen (f g : ℤ → ℝ) (h1 : Summable f) (h2 : Summable g) (hf : 0 ≤ f) (hg : 0 ≤ g) :
    Summable (fun ij : ℤ × ℤ => f ij.1 * g ij.2) :=
  Summable.mul_of_nonneg h1 h2 hf hg

lemma summable_prod_abs (f g : ℤ → ℝ) (h1 : Summable (fun n => |f n|)) (h2 : Summable (fun n => |g n|)) :
    Summable (fun ij : ℤ × ℤ => |f ij.1| * |g ij.2|) :=
  summable_prod_gen (fun n => |f n|) (fun n => |g n|) h1 h2 (abs_fun_nonneg f) (abs_fun_nonneg g)

/-- C2: absolute summability of the weights (needed for every `tsum` below) -/
theorem wt_summable (P : Par) (hh : (0 : ℝ) < P.h) (hc : (0 : ℝ) < P.c) : Summable (wt P) :=
  summable_prod_abs (coef P.p P.c) (coef P.w P.h) (coef_summable hc) (coef_summable hh)

lemma hasSum_mul_gen (f g : ℤ → ℂ) {a b : ℂ} (hf : HasSum f a) (hg : HasSum g b)
    (hnf : Summable (fun n => ‖f n‖)) (hng : Summable (fun n => ‖g n‖)) :
    HasSum (fun ij : ℤ × ℤ => f ij.1 * g ij.2) (a * b) :=
  hf.mul hg (summable_mul_of_summable_norm hnf hng)

lemma avg_hasSum (s : Finset ℤ) (φ : ℤ → ℂ) (Fv : ℤ → ℤ × ℤ → ℂ) (a : ℤ → ℂ)
    (h : ∀ v ∈ s, HasSum (Fv v) (a v)) :
    HasSum (fun ij => ∑ v ∈ s, φ v * Fv v ij) (∑ v ∈ s, φ v * a v) :=
  hasSum_sum (fun v hv => (h v hv).mul_left (φ v))

/-- the numeric core of the size of the lift (PG (3)) -/
lemma lift_bound {G Q m f tR α D T ts v p c : ℝ} (hG : 1 ≤ G) (hQ : 1 ≤ Q) (hm : 16000000 ≤ m)
    (hf : 0 < f) (ht : 0 ≤ tR) (hα : α * m ≤ D) (hT : T ≤ f * m) (hv : |v| ≤ T - 1)
    (hts : |ts| ≤ (1 / 2) * max 0 (G / Q - G * tR * D / (Q * m)) + G * tR / (2 * m))
    (h11 : G * (max 0 (1 - α * tR) / (2 * Q) + tR / (2 * 16000000) + tR * f) + 2 * G / 16000000 < 1 - p - c) :
    |ts| + G * tR * |v| / m + 2 / (m + 1) ≤ 1 - p - c := by
  have hmp : 0 < m := by linarith
  have hq : 0 < Q := by linarith
  have hGQ : 0 ≤ G / Q := by positivity
  have hD : α ≤ D / m := by rw [le_div_iff₀ hmp]; exact hα
  have key : G / Q - G * tR * D / (Q * m) ≤ G / Q * max 0 (1 - α * tR) := by
    have e : G / Q - G * tR * D / (Q * m) = G / Q * (1 - tR * (D / m)) := by field_simp
    rw [e]
    apply mul_le_mul_of_nonneg_left _ hGQ
    apply le_trans _ (le_max_right _ _)
    have := mul_le_mul_of_nonneg_left hD ht
    linarith
  have hmx : max 0 (G / Q - G * tR * D / (Q * m)) ≤ G / Q * max 0 (1 - α * tR) :=
    max_le (mul_nonneg hGQ (le_max_left _ _)) key
  have e2 : G * (max 0 (1 - α * tR) / (2 * Q)) = (1 / 2) * (G / Q * max 0 (1 - α * tR)) := by
    field_simp
  have t2 : G * tR / (2 * m) ≤ G * (tR / (2 * 16000000)) := by
    rw [mul_div_assoc]
    apply mul_le_mul_of_nonneg_left _ (by linarith)
    exact div_le_div_of_nonneg_left ht (by norm_num) (by linarith)
  have t3 : G * tR * |v| / m ≤ G * (tR * f) := by
    rw [div_le_iff₀ hmp]
    have : |v| ≤ f * m := by linarith
    have hGt : 0 ≤ G * tR := by positivity
    have := mul_le_mul_of_nonneg_left this hGt
    linarith
  have t4 : 2 / (m + 1) ≤ 2 * G / 16000000 := by
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]
    nlinarith
  have hmul : G * (max 0 (1 - α * tR) / (2 * Q) + tR / (2 * 16000000) + tR * f) =
      G * (max 0 (1 - α * tR) / (2 * Q)) + G * (tR / (2 * 16000000)) + G * (tR * f) := by ring
  rw [hmul] at h11
  linarith

/-- the trimmed window is long enough -/
lemma window_trim {m bar hi lo Q T f : ℝ} (hm : 16000000 ≤ m) (hlen : bar - 6 ≤ hi - lo + 1)
    (hbar : m ≤ 10 * bar) (hT : T ≤ f * m) (hQ : 0 ≤ Q) :
    (1 / 10 - 2 * Q * f - 9 / 16000000) * m ≤ (hi - Q * T) - (lo + Q * T) := by
  have := mul_le_mul_of_nonneg_left hT hQ
  nlinarith

/-! ## Helpers -/

/-- the product of the two Fourier series, as one absolutely convergent series over modes `(i, j)` -/
lemma fourier_product {w h p c : ℝ} (hh : 0 < h) (hw : h ≤ w) (h1 : w + h < 1) (hc : 0 < c) (hp : c ≤ p)
    (h2 : p + c < 1) (V Y : ℝ) :
    HasSum (fun ij : ℤ × ℤ => ((coef p c ij.1 * coef w h ij.2 : ℝ) : ℂ) *
        WeylTop.ee ((ij.1 : ℝ) * Y + (ij.2 : ℝ) * V))
      ((trap w h V * trap p c Y : ℝ) : ℂ) := by
  have HP := trap_hasSum hc hp h2 Y
  have HW := trap_hasSum hh hw h1 V
  have hnP : Summable (fun n : ℤ => ‖((coef p c n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * Y)‖) :=
    (coef_summable hc).congr (fun n => by rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real,
      Real.norm_eq_abs])
  have hnW : Summable (fun n : ℤ => ‖((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * V)‖) :=
    (coef_summable hh).congr (fun n => by rw [norm_mul, WeylTop.norm_ee, mul_one, Complex.norm_real,
      Real.norm_eq_abs])
  have H := hasSum_mul_gen (fun n : ℤ => ((coef p c n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * Y))
    (fun n : ℤ => ((coef w h n : ℝ) : ℂ) * WeylTop.ee ((n : ℝ) * V)) HP HW hnP hnW
  convert H using 1
  · funext ij
    rw [WeylTop.ee_add]
    push_cast
    ring
  · push_cast; ring

lemma tent_one {T : ℕ} (hT : 0 < T) : Lumen.Fejer.tent T 0 (fun _ => 1) = 1 := by
  rw [Lumen.Fejer.tent_identity]
  simp only [sum_const, card_range, nsmul_eq_mul, mul_one]
  have : (T : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hT.ne'
  field_simp

/-- the abstract last step: a series of complex numbers summing to 0 whose mode 0 is the real `a` -/
lemma master_abstract {F : ℤ × ℤ → ℂ} {B : ℤ × ℤ → ℝ} {a : ℝ} (hF : HasSum F 0) (hB : Summable B)
    (h0 : F 0 = (a : ℂ)) (hB0 : B 0 = 0) (hle : ∀ ij, ij ≠ 0 → ‖F ij‖ ≤ B ij) : a ≤ ∑' ij, B ij := by
  have hre : HasSum (fun ij => (F ij).re) 0 := by
    have := Complex.reCLM.hasSum hF
    simpa using this
  have hsum := hre.add hB.hasSum
  have hle0 := le_hasSum hsum 0 (fun ij hij => by
    have := Complex.abs_re_le_norm (F ij)
    have := hle ij hij
    have := neg_abs_le (F ij).re
    linarith)
  simp only [h0, Complex.ofReal_re, hB0, add_zero, zero_add] at hle0
  exact hle0

lemma rho_nonneg (T r : ℕ) : 0 ≤ Lumen.Fejer.rho T r := by
  unfold Lumen.Fejer.rho; split_ifs <;> positivity

/-! ## C1 -/

/-- C1 (the master inequality, PG §§1–2): for a long non-unit end with relation (1) and admissible
parameters, the constant mode `w·p` is at most the Lemma-C-weighted sum of the other modes, with the exact
denominators `r(i,j) = Z/gcd(Z, i + jR)` and `T = ⌊f·m⌋` -/
theorem master {m x Q : ℕ} {A u : ℤ} (P : Par) (hm : 16000000 ≤ m) (hA : Adm m)
    (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x) (hL : Long (m + 1) x) (hQ : 1 ≤ Q)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u ≠ 0) (hS : SideOK (gN m x) Q u.natAbs P) :
    ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)] ∧
      ((P.w : ℝ) * P.p ≤ ∑' ij : ℤ × ℤ,
        if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho (Nat.floor ((P.f : ℝ) * m)) (rN (ZN m Q x) R ij.1 ij.2)) := by
  obtain ⟨R, hR⟩ := Lumen.Address.inverse m x
  refine ⟨R, hR, ?_⟩
  have hm0 : 0 < m := by omega
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hQ0 : 0 < Q := hQ
  have hQR : (1 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hg0 : 0 < gN m x := by omega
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
  -- mode 0
  have hF0 : F 0 = (((P.w : ℝ) * P.p : ℝ) : ℂ) := by
    rw [hmode]
    have e : (fun z : ℤ => WeylTop.ee (Lumen.Fejer.phase ((Q : ℝ) ^ 2 * (((0 : ℤ × ℤ).1 : ℤ) +
        ((0 : ℤ × ℤ).2 : ℤ) * R) * (x : ℝ) ^ 3 / m) (Φ 0 1 - Φ 0 0) (Φ 0 0) z)) = fun _ => 1 := by
      funext z
      simp [hΦ, Lumen.Fejer.phase, WeylTop.ee]
    rw [e, tent_one hT0, hcdef]
    simp [coef]
    ring
  -- summability of the bound
  set B : ℤ × ℤ → ℝ := fun ij =>
    if ij = 0 then 0 else wt P ij * Lumen.Fejer.rho T (rN (ZN m Q x) R ij.1 ij.2) with hB
  have hBs : Summable B := by
    refine Summable.of_nonneg_of_le (fun ij => ?_) (fun ij => ?_)
      ((wt_summable P r4 r6).mul_right (1 + Real.sqrt m / T))
    · simp only [hB]; split_ifs
      · exact le_refl 0
      · exact mul_nonneg (by unfold wt; positivity) (rho_nonneg _ _)
    · simp only [hB]; split_ifs
      · unfold wt; positivity
      · apply mul_le_mul_of_nonneg_left _ (by unfold wt; positivity)
        rw [← den_eq m x Q hm0 hQ hx1 R ij.1 ij.2]
        obtain ⟨hr, hrm, _⟩ := Lumen.Projection.reduce hm0 (Lumen.Projection.numer x R Q (ij.1, ij.2))
        unfold Lumen.Projection.den
        refine (Lumen.Fejer.rho_le T _ hT0 hr).trans (add_le_add ?_ ?_)
        · have : (1 : ℝ) ≤ Real.sqrt (Lumen.Projection.red m (Lumen.Projection.numer x R Q (ij.1, ij.2))) := by
            rw [Real.one_le_sqrt]; exact_mod_cast hr
          rw [div_le_one (by linarith)]; exact this
        · apply div_le_div_of_nonneg_right _ (by positivity)
          exact Real.sqrt_le_sqrt (by exact_mod_cast hrm)
  exact master_abstract hFsum hBs hF0 (by simp [hB]) (fun ij hij => by
    simp only [hB, if_neg hij]; exact hbound ij)

end F12S.R6
