import R6Enc
import R6Base

/-!
# Round 6, leg 4: soundness of the enclosures of `R6Enc` against Mathlib's real functions (`R6EncSound`)

Taken over from the evaluator pilot (`F12S/e0-work/src/`), namespace `F12S.Eval` → `F12S.R6.Enc`, re-read in
full by builder B as second reader (`NOTES-B.md`, leg 4):
- `EvalSin.lean` (sha256 03197d2de52cc6295367af64a87b3ff7cd08a495c4c1139ad65ba3114cfb2b50): operator forms, `cdiv`
  lemmas, π, the Taylor bound (upper half only: `sin_le_taylor`), the polynomials, `sinHiX_sound` (the upper half
  of the pilot's `sinX_sound`);
- `EvalAbs.lean` (sha256 f5980f507235ea6533b810f84f46d28389d4f9e07bce3895da5fc43e4856729c): `redN`, the reduction of
  `|sin|`, `xLo`/`xHi`, `absSinHiN_sound`, `absSinHi_sound`, `absSinHi_rat` (upper halves of the pilot's
  `absSinN_sound`, `absSin_sound`, `absSin_rat`);
- `EvalSum.lean` (sha256 d5a70e5422e870b7846bcd08f728b3997803f09dc7c2bb3f0529a93de3711463): loops, `coefR`,
  `coefU_le` (the pilot's `coefHi_sound`), `checkS_sound`, `checkB_sound`, `coefU_sound`;
- `EvalRoot.lean` (sha256 9db91e411f1d916bd03e9a7938dbb55a710a6952c953d00c136c4c9955a9ca74): root, square-root and
  log₂ certificate soundness, `allS_sound`.
New here: `sqrtLoQ_sound`, `sqrtHiQ_sound`, `coef_abs_le_coefU` (the bridge to `F12S.R6.coef`).
-/

namespace F12S.R6.Enc

open Real Finset Filter Topology


/-! ## Operator forms of the explicit `Nat` applications -/

theorem eA (a b : ℕ) : Nat.add a b = a + b := rfl
theorem eM (a b : ℕ) : Nat.mul a b = a * b := rfl
theorem eP (a b : ℕ) : Nat.pow a b = a ^ b := rfl
theorem eS (a b : ℕ) : Nat.sub a b = a - b := rfl
theorem eDv (a b : ℕ) : Nat.div a b = a / b := rfl
theorem eMd (a b : ℕ) : Nat.mod a b = a % b := rfl

theorem cdiv_eq (a b : ℕ) : cdiv a b = (a + b - 1) / b := rfl

/-- `a ≤ cdiv a b * b` for `b > 0`. -/
theorem le_cdiv_mul (a b : ℕ) (hb : 0 < b) : a ≤ cdiv a b * b := by
  rw [cdiv_eq]
  have h1 := Nat.div_add_mod (a + b - 1) b
  have h2 := Nat.mod_lt (a + b - 1) hb
  have : b * ((a + b - 1) / b) = (a + b - 1) / b * b := Nat.mul_comm _ _
  omega

/-- real form: `a / b ≤ cdiv a b`. -/
theorem div_le_cdiv (a b : ℕ) (hb : 0 < b) : (a : ℝ) / b ≤ cdiv a b := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [div_le_iff₀ hb']
  exact_mod_cast le_cdiv_mul a b hb

/-- real form: `⌊a / b⌋ ≤ a / b`. -/
theorem div_le_div' (a b : ℕ) : ((a / b : ℕ) : ℝ) ≤ (a : ℝ) / b := Nat.cast_div_le

/-- truncated subtraction, upper side. -/
theorem sub_le_cast_tsub (a b : ℕ) : (a : ℝ) - b ≤ ((a - b : ℕ) : ℝ) := by
  rcases le_total b a with h | h
  · rw [Nat.cast_sub h]
  · rw [Nat.sub_eq_zero_of_le h]; simp; exact_mod_cast h

/-! ## π -/

theorem D_pos : (0 : ℝ) < (D : ℝ) := by norm_num [D]

theorem pi_lo : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) < π := by
  have h := Real.pi_gt_d20
  have e : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) = (3.14159265358979323846 : ℝ) := by
    norm_num [piLoN, piDen]
  rw [e]; exact h

theorem pi_hi : π < ((piHiN : ℕ) : ℝ) / (piDen : ℕ) := by
  have h := Real.pi_lt_d20
  have e : ((piHiN : ℕ) : ℝ) / (piDen : ℕ) = (3.14159265358979323847 : ℝ) := by
    norm_num [piHiN, piDen]
  rw [e]; exact h

/-! ## Taylor bounds for sin on [0, 2] -/

/-- `S n x = Σ_{i<n} (-1)^i x^(2i+1)/(2i+1)!` -/
noncomputable def S (n : ℕ) (x : ℝ) : ℝ :=
  ∑ i ∈ range n, (-1 : ℝ) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ))

theorem sin_le_taylor {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) : sin x ≤ S 11 x := by
  have hs : Tendsto (fun n => ∑ i ∈ range n,
      (-1 : ℝ) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ))) atTop (𝓝 (sin x)) := by
    have := (Real.hasSum_sin x).tendsto_sum_nat
    simpa only [mul_div_assoc] using this
  have anti : Antitone (fun i : ℕ => x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ)) := by
    refine antitone_nat_of_succ_le fun i => ?_
    have hf : ((2 * (i + 1) + 1).factorial : ℝ) =
        ((2 * i + 1).factorial : ℝ) * ((2 * i + 2) * (2 * i + 3)) := by
      rw [show 2 * (i + 1) + 1 = (2 * i + 1) + 1 + 1 by ring, Nat.factorial_succ,
        Nat.factorial_succ]
      push_cast; ring
    have hp : x ^ (2 * (i + 1) + 1) = x ^ (2 * i + 1) * x ^ 2 := by ring
    rw [hf, hp, mul_div_mul_comm]
    have hx2 : x ^ 2 ≤ (2 * (i : ℝ) + 2) * (2 * i + 3) := by
      have : (0 : ℝ) ≤ i := Nat.cast_nonneg i
      nlinarith
    have h1 : x ^ 2 / ((2 * (i : ℝ) + 2) * (2 * i + 3)) ≤ 1 := by
      rw [div_le_one (by positivity)]; exact hx2
    have h0' : 0 ≤ x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ) := by positivity
    calc _ ≤ x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ) * 1 := by gcongr
      _ = _ := mul_one _
  exact Antitone.tendsto_le_alternating_series hs anti 5

/-! ## The integer polynomials -/

/-- real forms of `pe8`, `po` with the grid `d` -/
def PE8r (d y : ℝ) : ℝ :=
  51090942171709440000 * d ^ 20 * y + 425757851430912000 * d ^ 16 * y ^ 5 +
    140792940288000 * d ^ 12 * y ^ 9 + 8204716800 * d ^ 8 * y ^ 13 + 143640 * d ^ 4 * y ^ 17
def POr (d y : ℝ) : ℝ :=
  8515157028618240000 * d ^ 18 * y ^ 3 + 10137091700736000 * d ^ 14 * y ^ 7 +
    1279935820800 * d ^ 10 * y ^ 11 + 39070080 * d ^ 6 * y ^ 15 + 420 * d ^ 2 * y ^ 19

theorem S11_eq (d y : ℝ) (hd : d ≠ 0) :
    51090942171709440000 * d ^ 21 * S 11 (y / d) = PE8r d y + y ^ 21 - POr d y := by
  simp only [S, Finset.sum_range_succ, Finset.sum_range_zero, PE8r, POr]
  norm_num [Nat.factorial]
  field_simp
  ring

theorem PE8r_mono {d y y' : ℝ} (_hd : 0 ≤ d) (hy : 0 ≤ y) (h : y ≤ y') : PE8r d y ≤ PE8r d y' := by
  unfold PE8r; gcongr

theorem POr_mono {d y y' : ℝ} (_hd : 0 ≤ d) (hy : 0 ≤ y) (h : y ≤ y') : POr d y ≤ POr d y' := by
  unfold POr; gcongr

theorem pe8_cast (n : ℕ) : ((pe8 n : ℕ) : ℝ) = PE8r (D : ℕ) n := by
  simp only [pe8, eA, eM, eP, PE8r]; push_cast; ring

theorem pe10_cast (n : ℕ) : ((pe10 n : ℕ) : ℝ) = PE8r (D : ℕ) n + (n : ℝ) ^ 21 := by
  simp only [pe10, eA, eP]; push_cast; rw [pe8_cast]

theorem po_cast (n : ℕ) : ((po n : ℕ) : ℝ) = POr (D : ℕ) n := by
  simp only [po, eA, eM, eP, POr]; push_cast; ring

theorem sden_cast : ((sden : ℕ) : ℝ) = 51090942171709440000 * ((D : ℕ) : ℝ) ^ 20 := by
  simp only [sden, eM, eP]; push_cast; ring

theorem sden_pos : 0 < sden := by
  simp only [sden, eM, eP]; norm_num [D]

/-! ## The grid sine -/

/-- **Soundness of the grid sine (upper bound).** If `0 ≤ x ≤ 2` and `l/D ≤ x ≤ h/D` then
`sin x ≤ sinHiX l h / D` (stated multiplied by `D`). -/
theorem sinHiX_sound {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) {l h : ℕ}
    (hl : (l : ℝ) ≤ x * (D : ℕ)) (hh : x * (D : ℕ) ≤ h) :
    (D : ℕ) * sin x ≤ ((sinHiX l h : ℕ) : ℝ) := by
  set d : ℝ := ((D : ℕ) : ℝ) with hd
  have dpos : 0 < d := D_pos
  set y := x * d with hy
  have hyx : y / d = x := by rw [hy]; field_simp
  have y0 : 0 ≤ y := by positivity
  have K0 : (0 : ℝ) < 51090942171709440000 * d ^ 20 := by positivity
  have hsd : ((sden : ℕ) : ℝ) = 51090942171709440000 * d ^ 20 := sden_cast
  have hsdp : (0 : ℝ) < (sden : ℕ) := by rw [hsd]; exact K0
  have thi := sin_le_taylor h0 h2
  have e11 := S11_eq d y dpos.ne'
  rw [hyx] at e11
  have key : (sden : ℕ) * (d * sin x) ≤ (((pe10 h - po l : ℕ)) : ℝ) := by
    refine le_trans ?_ (sub_le_cast_tsub _ _)
    rw [pe10_cast, po_cast, hsd]
    have m1 : PE8r d y ≤ PE8r d h := PE8r_mono dpos.le y0 hh
    have m1' : y ^ 21 ≤ (h : ℝ) ^ 21 := by gcongr
    have m2 : POr d l ≤ POr d y := POr_mono dpos.le (Nat.cast_nonneg _) hl
    have : 51090942171709440000 * d ^ 21 * sin x ≤ 51090942171709440000 * d ^ 21 * S 11 x := by
      gcongr
    nlinarith
  have h1 : (((pe10 h - po l : ℕ)) : ℝ) ≤ ((sinHiX l h : ℕ) : ℝ) * (sden : ℕ) := by
    unfold sinHiX; rw [eS]; exact_mod_cast le_cdiv_mul _ _ sden_pos
  have := key.trans h1
  rw [mul_comm ((sden : ℕ) : ℝ)] at this
  exact le_of_mul_le_mul_right (by linarith) hsdp



/-- `redN` as an `if`. -/
theorem redN_eq (r b : ℕ) : redN r b = if b < 2 * r then b - r else r := by
  unfold redN
  rw [eM, eS]
  cases h : Nat.blt b (2 * r)
  · have : ¬ b < 2 * r := by
      intro hlt
      have h2 : Nat.blt b (2 * r) = true := by rw [Nat.blt_eq]; exact hlt
      rw [h] at h2; exact Bool.false_ne_true h2
    simp only [Bool.cond_false, this, ite_false]
  · have : b < 2 * r := by rw [← Nat.blt_eq]; exact h
    simp only [Bool.cond_true, this, ite_true]

theorem redN_le (r b : ℕ) (hr : r < b) : 2 * redN r b ≤ b := by
  rw [redN_eq]; split_ifs with h <;> omega

/-- `|sin (π a / b)| = |sin (π (a mod b) / b)|` -/
theorem abs_sin_mod (a b : ℕ) (hb : 0 < b) :
    |sin (π * ((a : ℝ) / b))| = |sin (π * (((a % b : ℕ) : ℝ) / b))| := by
  have hb' : (b : ℝ) ≠ 0 := by exact_mod_cast hb.ne'
  have e : π * ((a : ℝ) / b) = π * (((a % b : ℕ) : ℝ) / b) + ((a / b : ℕ) : ℝ) * π := by
    have h := Nat.div_add_mod a b
    have h' : (a : ℝ) = b * ((a / b : ℕ) : ℝ) + ((a % b : ℕ) : ℝ) := by exact_mod_cast h.symm
    rw [h']; field_simp; ring
  rw [e, sin_add_nat_mul_pi, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]

/-- `|sin (π r / b)| = sin (π (redN r b) / b)` for `r < b` -/
theorem abs_sin_red (r b : ℕ) (hr : r < b) :
    |sin (π * ((r : ℝ) / b))| = sin (π * ((redN r b : ℕ) / b)) := by
  have hb : 0 < b := by omega
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hnn : 0 ≤ sin (π * ((redN r b : ℕ) / b)) := by
    apply sin_nonneg_of_nonneg_of_le_pi (by positivity)
    have : ((redN r b : ℕ) : ℝ) / b ≤ 1 := by
      rw [div_le_one hb']; exact_mod_cast (by have := redN_le r b hr; omega : redN r b ≤ b)
    nlinarith [pi_pos]
  rw [← abs_of_nonneg hnn]
  rw [redN_eq]
  split_ifs with h
  · have hle : r ≤ b := hr.le
    rw [Nat.cast_sub hle, show π * (((b : ℝ) - r) / b) = π - π * ((r : ℝ) / b) by
      field_simp, sin_pi_sub]
  · rfl

/-- `xLo`, `xHi` enclose `π m / b · D`. -/
theorem xLo_le (m b : ℕ) (hb : 0 < b) : ((xLo m b : ℕ) : ℝ) ≤ π * ((m : ℝ) / b) * (D : ℕ) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  unfold xLo; rw [eDv, eM, eM, eM]
  refine (div_le_div' _ _).trans ?_
  push_cast
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have := pi_lo
  rw [div_lt_iff₀ hpd] at this
  have hm : (0 : ℝ) ≤ (m : ℝ) * (D : ℕ) := by positivity
  rw [div_le_iff₀ (by positivity)]
  have : π * ((m : ℝ) / b) * (D : ℕ) * ((piDen : ℕ) * b) = (π * (piDen : ℕ)) * ((m : ℝ) * (D : ℕ)) := by
    field_simp
  rw [this]
  nlinarith

theorem le_xHi (m b : ℕ) (hb : 0 < b) : π * ((m : ℝ) / b) * (D : ℕ) ≤ ((xHi m b : ℕ) : ℝ) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have hpdN : 0 < piDen * b := Nat.mul_pos (by norm_num [piDen]) hb
  unfold xHi; rw [eM, eM, eM]
  refine le_trans ?_ (div_le_cdiv _ _ hpdN)
  push_cast
  have := pi_hi
  rw [lt_div_iff₀ hpd] at this
  have hm : (0 : ℝ) ≤ (m : ℝ) * (D : ℕ) := by positivity
  rw [le_div_iff₀ (by positivity)]
  have : π * ((m : ℝ) / b) * (D : ℕ) * ((piDen : ℕ) * b) = (π * (piDen : ℕ)) * ((m : ℝ) * (D : ℕ)) := by
    field_simp
  rw [this]
  nlinarith

/-- **Soundness of `absSinHiN`.** -/
theorem absSinHiN_sound (a b : ℕ) (hb : 0 < b) :
    |sin (π * ((a : ℝ) / b))| ≤ ((absSinHiN a b : ℕ) : ℝ) / (D : ℕ) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have dpos := D_pos
  have hrb : a % b < b := Nat.mod_lt _ hb
  have hm2 : 2 * redN (a % b) b ≤ b := redN_le (a % b) b hrb
  have heq : |sin (π * ((a : ℝ) / b))| = sin (π * ((redN (a % b) b : ℕ) / b)) := by
    rw [abs_sin_mod a b hb, abs_sin_red (a % b) b hrb]
  unfold absSinHiN
  rw [eMd]
  generalize redN (a % b) b = m at hm2 heq ⊢
  set x := π * ((m : ℝ) / b) with hx
  have x0 : 0 ≤ x := by positivity
  have x2 : x ≤ 2 := by
    have : (m : ℝ) / b ≤ 1 / 2 := by
      rw [div_le_iff₀ hb']; have : (2 * m : ℝ) ≤ b := by exact_mod_cast hm2
      linarith
    nlinarith [pi_lt_four, pi_pos]
  have hl := xLo_le m b hb
  have hh := le_xHi m b hb
  have s2 := sinHiX_sound x0 x2 hl hh
  rw [heq, le_div_iff₀ dpos]; linarith

/-- Integer numerators. -/
theorem absSinHi_sound (a : ℤ) (b : ℕ) (hb : 0 < b) :
    |sin (π * ((a : ℝ) / b))| ≤ ((absSinHi a b : ℕ) : ℝ) / (D : ℕ) := by
  have h := absSinHiN_sound a.natAbs b hb
  have e : |sin (π * ((a : ℝ) / b))| = |sin (π * (((a.natAbs : ℕ) : ℝ) / b))| := by
    rcases Int.natAbs_eq a with h | h
    · conv_lhs => rw [h]
      rw [Int.cast_natCast]
    · conv_lhs => rw [h]
      rw [Int.cast_neg, Int.cast_natCast, neg_div, mul_neg, sin_neg, abs_neg]
  unfold absSinHi
  rw [e]; exact h

/-- **Rational arguments:** `|sin (π q)| ≤ absSinHi q.num q.den / D`. -/
theorem absSinHi_rat (q : ℚ) : |sin (π * q)| ≤ ((absSinHi q.num q.den : ℕ) : ℝ) / (D : ℕ) := by
  have h := absSinHi_sound q.num q.den q.den_pos
  rwa [show ((q : ℝ)) = (q.num : ℝ) / (q.den : ℝ) from Rat.cast_def q]



/-! ## Loops -/

theorem sumS_eq (f : ℕ → ℕ) (n : ℕ) : sumS f n = ∑ j ∈ Icc 1 n, f j := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumS, eA, ih, Finset.sum_Icc_succ_top (by omega)]

theorem sumB_eq (f : ℕ → ℕ) (lo d : ℕ) : sumB f lo d = ∑ j ∈ Ico lo (lo + 2 ^ d), f j := by
  induction d generalizing lo with
  | zero => simp [sumB]
  | succ d ih =>
    have e : lo + 2 ^ (d + 1) = lo + 2 ^ d + 2 ^ d := by rw [pow_succ]; ring
    rw [sumB, eA, eA, eP, ih, ih, e, Finset.sum_Ico_consecutive _ (Nat.le_add_right _ _) (Nat.le_add_right _ _)]

/-! ## The coefficient -/

/-- the real coefficient `|sin(π w j)| |sin(π h j)| / (π² h j²)` -/
noncomputable def coefR (w h : ℝ) (j : ℕ) : ℝ :=
  |sin (π * w * j)| * |sin (π * h * j)| / (π ^ 2 * h * (j : ℝ) ^ 2)

theorem coefU_le (wn wd hn hd j : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (hj : 0 < j) :
    coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ ((coefU wn wd hn hd j : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  have dpos := D_pos
  set d : ℝ := ((D : ℕ) : ℝ)
  have hj' : (0 : ℝ) < j := by exact_mod_cast hj
  have hhd' : (0 : ℝ) < hd := by exact_mod_cast hhd
  have hhn' : (0 : ℝ) < hn := by exact_mod_cast hhn
  have hwd' : (0 : ℝ) < wd := by exact_mod_cast hwd
  have hpd : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have hpl : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  set S1 := absSinHiN (wn * j) wd
  set S2 := absSinHiN (hn * j) hd
  have hA := absSinHiN_sound (wn * j) wd hwd
  have hB := absSinHiN_sound (hn * j) hd hhd
  have eA' : π * ((wn : ℝ) / wd) * j = π * (((wn * j : ℕ) : ℝ) / wd) := by push_cast; ring
  have eB' : π * ((hn : ℝ) / hd) * j = π * (((hn * j : ℕ) : ℝ) / hd) := by push_cast; ring
  unfold coefR
  rw [eA', eB']
  set A := |sin (π * (((wn * j : ℕ) : ℝ) / wd))|
  set B := |sin (π * (((hn * j : ℕ) : ℝ) / hd))|
  have A0 : 0 ≤ A := abs_nonneg _
  have B0 : 0 ≤ B := abs_nonneg _
  set pL : ℝ := ((piLoN : ℕ) : ℝ) / (piDen : ℕ)
  have pL0 : 0 < pL := by positivity
  have pLpi : pL ≤ π := pi_lo.le
  have step1 : A * B / (π ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2) ≤
      ((S1 : ℕ) / d) * ((S2 : ℕ) / d) / (pL ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2) := by
    gcongr
  have hY : 0 < piLoN * piLoN * hn * (j * j) := by
    have : 0 < piLoN := by norm_num [piLoN]
    positivity
  have hc := div_le_cdiv (S1 * S2 * hd * (piDen * piDen)) (piLoN * piLoN * hn * (j * j)) hY
  have e : coefU wn wd hn hd j =
      cdiv (S1 * S2 * hd * (piDen * piDen)) (piLoN * piLoN * hn * (j * j)) := by
    simp only [coefU, eM]; rfl
  calc A * B / (π ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2)
      ≤ ((S1 : ℕ) / d) * ((S2 : ℕ) / d) / (pL ^ 2 * ((hn : ℝ) / hd) * (j : ℝ) ^ 2) := step1
    _ = (((S1 * S2 * hd * (piDen * piDen) : ℕ) : ℝ) /
          ((piLoN * piLoN * hn * (j * j) : ℕ) : ℝ)) / d ^ 2 := by
        simp only [pL]; push_cast; field_simp
    _ ≤ ((coefU wn wd hn hd j : ℕ) : ℝ) / d ^ 2 := by
        rw [e]; gcongr

/-! ## Rows -/

/-- **Soundness of the row check (structural loop).** -/
theorem checkS_sound (N wn wd hn hd cn cd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    (hcd : 0 < cd) (h : checkS N wn wd hn hd cn cd = true) :
    ∑ j ∈ Icc 1 N, coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ (cn : ℝ) / cd := by
  have dpos := D_pos
  have hcd' : (0 : ℝ) < cd := by exact_mod_cast hcd
  unfold checkS at h
  rw [Nat.ble_eq, eM, eM, eM] at h
  have h' : (cd : ℝ) * (sumS (coefU wn wd hn hd) N : ℕ) ≤ cn * (((D : ℕ) : ℝ) * ((D : ℕ) : ℝ)) := by
    exact_mod_cast h
  set d : ℝ := ((D : ℕ) : ℝ)
  rw [sumS_eq] at h'
  push_cast at h'
  calc ∑ j ∈ Icc 1 N, coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j
      ≤ ∑ j ∈ Icc 1 N, ((coefU wn wd hn hd j : ℕ) : ℝ) / d ^ 2 := by
        apply Finset.sum_le_sum
        intro j hj
        have : 0 < j := by simp at hj; omega
        exact coefU_le wn wd hn hd j hwd hhn hhd this
    _ = (∑ j ∈ Icc 1 N, ((coefU wn wd hn hd j : ℕ) : ℝ)) / d ^ 2 := by simp only [div_eq_mul_inv]; rw [Finset.sum_mul]
    _ ≤ (cn : ℝ) / cd := by
        rw [div_le_div_iff₀ (by positivity) hcd']
        nlinarith

/-- **Soundness of the row check (binary loop)**, `j ∈ [lo, lo + 2^k)`, `lo ≥ 1`. -/
theorem checkB_sound (lo k wn wd hn hd cn cd : ℕ) (hlo : 0 < lo) (hwd : 0 < wd) (hhn : 0 < hn)
    (hhd : 0 < hd) (hcd : 0 < cd) (h : checkB lo k wn wd hn hd cn cd = true) :
    ∑ j ∈ Ico lo (lo + 2 ^ k), coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ (cn : ℝ) / cd := by
  have dpos := D_pos
  have hcd' : (0 : ℝ) < cd := by exact_mod_cast hcd
  unfold checkB at h
  rw [Nat.ble_eq, eM, eM, eM] at h
  have h' : (cd : ℝ) * (sumB (coefU wn wd hn hd) lo k : ℕ) ≤ cn * (((D : ℕ) : ℝ) * ((D : ℕ) : ℝ)) := by
    exact_mod_cast h
  set d : ℝ := ((D : ℕ) : ℝ)
  rw [sumB_eq] at h'
  push_cast at h'
  calc ∑ j ∈ Ico lo (lo + 2 ^ k), coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j
      ≤ ∑ j ∈ Ico lo (lo + 2 ^ k), ((coefU wn wd hn hd j : ℕ) : ℝ) / d ^ 2 := by
        apply Finset.sum_le_sum
        intro j hj
        have : 0 < j := by simp at hj; omega
        exact coefU_le wn wd hn hd j hwd hhn hhd this
    _ = (∑ j ∈ Ico lo (lo + 2 ^ k), ((coefU wn wd hn hd j : ℕ) : ℝ)) / d ^ 2 := by
        simp only [div_eq_mul_inv]; rw [Finset.sum_mul]
    _ ≤ (cn : ℝ) / cd := by
        rw [div_le_div_iff₀ (by positivity) hcd']
        nlinarith

/-- **Bridge to the round-6 `coef`** (`coef w h n` unfolds to this for `n ≠ 0`): for an integer
`n ≠ 0`, `|sin(πwn) sin(πhn)/(π²hn²)| ≤ coefU wn wd hn hd |n| / D²`. -/
theorem coefU_sound (wn wd hn hd : ℕ) (n : ℤ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    (hn0 : n ≠ 0) :
    |Real.sin (π * ((wn : ℝ) / wd) * n) * Real.sin (π * ((hn : ℝ) / hd) * n) /
        (π ^ 2 * ((hn : ℝ) / hd) * (n : ℝ) ^ 2)| ≤
      ((coefU wn wd hn hd n.natAbs : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  have hj : 0 < n.natAbs := Int.natAbs_pos.mpr hn0
  have h := coefU_le wn wd hn hd n.natAbs hwd hhn hhd hj
  have hpos : (0 : ℝ) < π ^ 2 * ((hn : ℝ) / hd) * (n : ℝ) ^ 2 := by
    have : (n : ℝ) ≠ 0 := by exact_mod_cast hn0
    have : (0 : ℝ) < hn := by exact_mod_cast hhn
    have : (0 : ℝ) < hd := by exact_mod_cast hhd
    positivity
  rw [abs_div, abs_mul, abs_of_pos hpos]
  unfold coefR at h
  have e : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by rw [Nat.cast_natAbs, Int.cast_abs]
  rw [e, sq_abs] at h
  rcases abs_choice (n : ℝ) with hn | hn
  · rwa [hn] at h
  · rw [hn] at h
    simpa [mul_neg, Real.sin_neg, abs_neg] using h



theorem rootLoOK_sound (k p q r : ℕ) (hk : 0 < k) (hq : 0 < q) (h : rootLoOK k p q r = true) :
    (r : ℝ) / (D : ℕ) ≤ ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) := by
  have dpos := D_pos
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  unfold rootLoOK at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (r : ℝ) ^ k * q ≤ p * ((D : ℕ) : ℝ) ^ k := by exact_mod_cast h
  rw [le_rpow_inv_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ (by positivity) hq']
  linarith

theorem rootHiOK_sound (k p q R : ℕ) (hk : 0 < k) (hq : 0 < q) (h : rootHiOK k p q R = true) :
    ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) ≤ (R : ℝ) / (D : ℕ) := by
  have dpos := D_pos
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  unfold rootHiOK at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (p : ℝ) * ((D : ℕ) : ℝ) ^ k ≤ (R : ℝ) ^ k * q := by exact_mod_cast h
  rw [rpow_inv_le_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ hq' (by positivity)]
  linarith

/-- square roots, in `Real.sqrt` form -/
theorem sqrtLo_sound (p q r : ℕ) (hq : 0 < q) (h : rootLoOK 2 p q r = true) :
    (r : ℝ) / (D : ℕ) ≤ Real.sqrt ((p : ℝ) / q) := by
  rw [Real.sqrt_eq_rpow, show (1 : ℝ) / 2 = ((2 : ℕ) : ℝ)⁻¹ by norm_num]
  exact rootLoOK_sound 2 p q r (by norm_num) hq h

theorem sqrtHi_sound (p q R : ℕ) (hq : 0 < q) (h : rootHiOK 2 p q R = true) :
    Real.sqrt ((p : ℝ) / q) ≤ (R : ℝ) / (D : ℕ) := by
  rw [Real.sqrt_eq_rpow, show (1 : ℝ) / 2 = ((2 : ℕ) : ℝ)⁻¹ by norm_num]
  exact rootHiOK_sound 2 p q R (by norm_num) hq h

theorem allS_sound (f : ℕ → Bool) (n : ℕ) (h : allS f n = true) : ∀ j, 1 ≤ j → j ≤ n → f j = true := by
  induction n with
  | zero => intro j h1 h2; omega
  | succ n ih =>
    intro j h1 h2
    simp only [allS, Bool.and_eq_true] at h
    rcases Nat.lt_or_ge j (n + 1) with hj | hj
    · exact ih h.2 j h1 (by omega)
    · rw [show j = n + 1 by omega]; exact h.1

/-! ## Roots with a rational certificate `u / v` (from a generator) -/

theorem rootLoOKQ_sound (k p q u v : ℕ) (hk : 0 < k) (hq : 0 < q) (hv : 0 < v)
    (h : rootLoOKQ k p q u v = true) : (u : ℝ) / v ≤ ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hv' : (0 : ℝ) < v := by exact_mod_cast hv
  unfold rootLoOKQ at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (u : ℝ) ^ k * q ≤ p * (v : ℝ) ^ k := by exact_mod_cast h
  rw [le_rpow_inv_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ (by positivity) hq']
  linarith

theorem rootHiOKQ_sound (k p q u v : ℕ) (hk : 0 < k) (hq : 0 < q) (hv : 0 < v)
    (h : rootHiOKQ k p q u v = true) : ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) ≤ (u : ℝ) / v := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hv' : (0 : ℝ) < v := by exact_mod_cast hv
  unfold rootHiOKQ at h
  rw [Nat.ble_eq, eM, eM, eP, eP] at h
  have h' : (p : ℝ) * (v : ℝ) ^ k ≤ (u : ℝ) ^ k * q := by exact_mod_cast h
  rw [rpow_inv_le_iff_of_pos (by positivity) (by positivity) (by exact_mod_cast hk),
    Real.rpow_natCast, div_pow, div_le_div_iff₀ hq' (by positivity)]
  linarith

/-! ## log₂ by certificates `a / m` -/

theorem logUpOK_sound (m p q a : ℕ) (hm : 0 < m) (hp : 0 < p) (hq : 0 < q)
    (h : logUpOK m p q a = true) : Real.logb 2 ((p : ℝ) / q) ≤ (a : ℝ) / m := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hp' : (0 : ℝ) < p := by exact_mod_cast hp
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  unfold logUpOK at h
  rw [Nat.ble_eq, eM, eP, eP, eP] at h
  have h' : (p : ℝ) ^ m ≤ (2 : ℝ) ^ a * (q : ℝ) ^ m := by exact_mod_cast h
  have hx : ((p : ℝ) / q) ^ m ≤ (2 : ℝ) ^ a := by
    rw [div_pow, div_le_iff₀ (by positivity)]; exact h'
  have := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hx
  rw [Real.logb_pow, Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at this
  rw [le_div_iff₀ hm']; linarith

theorem logLoOK_sound (m p q a : ℕ) (hm : 0 < m) (hq : 0 < q)
    (h : logLoOK m p q a = true) : (a : ℝ) / m ≤ Real.logb 2 ((p : ℝ) / q) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  unfold logLoOK at h
  rw [Nat.ble_eq, eM, eP, eP, eP] at h
  have h' : (2 : ℝ) ^ a * (q : ℝ) ^ m ≤ (p : ℝ) ^ m := by exact_mod_cast h
  have hx : (2 : ℝ) ^ a ≤ ((p : ℝ) / q) ^ m := by
    rw [div_pow, le_div_iff₀ (by positivity)]; exact h'
  have := Real.logb_le_logb_of_le (b := 2) (by norm_num) (by positivity) hx
  rw [Real.logb_pow, Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at this
  rw [div_le_iff₀ hm']; linarith


/-- square roots with a rational certificate, in `Real.sqrt` form -/
theorem sqrtLoQ_sound (p q u v : ℕ) (hq : 0 < q) (hv : 0 < v) (h : rootLoOKQ 2 p q u v = true) :
    (u : ℝ) / v ≤ Real.sqrt ((p : ℝ) / q) := by
  rw [Real.sqrt_eq_rpow, show (1 : ℝ) / 2 = ((2 : ℕ) : ℝ)⁻¹ by norm_num]
  exact rootLoOKQ_sound 2 p q u v (by norm_num) hq hv h

theorem sqrtHiQ_sound (p q u v : ℕ) (hq : 0 < q) (hv : 0 < v) (h : rootHiOKQ 2 p q u v = true) :
    Real.sqrt ((p : ℝ) / q) ≤ (u : ℝ) / v := by
  rw [Real.sqrt_eq_rpow, show (1 : ℝ) / 2 = ((2 : ℕ) : ℝ)⁻¹ by norm_num]
  exact rootHiOKQ_sound 2 p q u v (by norm_num) hq hv h

/-- **Bridge to the round-6 `coef`** (`F12S.R6.coef`, `R6Base`): for `n ≠ 0`,
`|coef (wn/wd) (hn/hd) n| ≤ coefU wn wd hn hd |n| / D²`. -/
theorem coef_abs_le_coefU (wn wd hn hd : ℕ) (n : ℤ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd)
    (hn0 : n ≠ 0) :
    |coef ((wn : ℝ) / wd) ((hn : ℝ) / hd) n| ≤ ((coefU wn wd hn hd n.natAbs : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 := by
  simp only [coef, hn0, ite_false]
  exact coefU_sound wn wd hn hd n hwd hhn hhd hn0

end F12S.R6.Enc
