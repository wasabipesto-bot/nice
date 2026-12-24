import R11Defs
import R10E1Class

/-!
# Round 11, leg L16: E1 `end_ineq` (EB §2 "For the ends …"; E8 §1)

An even digit `x = 2y` of base `b = 8P + 1` (`m = 8P`) with an end `≥ E8 P` gives the windows of XII5
(`Window.high`/`low`), `T = T8 P = ⌊(E8 P − 5)/2⌋` (so `.29968P < T < P`).
- `P ∤ x` by the square period (`Window.g_bound`: `gN·(E − 4) ≤ m`).
- The certificate (1) (round 10's `cert1`) with the median weights (`median_mass`) and XII5 Lemma 8 (`lemma8`):
  at `P ∤ h` the denominator is `r = P` exactly (the factor `8/gcd(8, h)` of `ℓ` divides `x³ = 8y³`), so
  `|U(h)| ≤ √P/T` and the total cost is `≤ 2b√P/T² + 8/b³ ≤ .1269 + .0001 = .127`;
- at the thirty `h = ±jP`, `1 ≤ j ≤ 15`, `r = 1` and `|U(h)| = D_T(j y³/(8P))`, `|V| ≤ 1`, `F` even: their sum is
  at most `Σ_j 2F(jP/b)·D_T(jy³/(8P))`. This is (7) with error `.127`.
Helpers carry the prefix `l16_`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10

set_option maxRecDepth 100000

/-- `F` is even -/
theorem l16_Fmin_neg (t : ℝ) : Fmin (-t) = Fmin t := by
  unfold Fmin
  rw [abs_neg]

/-- at `P ∤ k`, for an even digit not divisible by `P`, the denominator `r` of XII5 Lemma 8 is `P`, so
`|U(k)| ≤ √P/T` -/
theorem l16_nondiv {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hev : Even x) (hPx : ¬ P ∣ x) (hT1 : 1 ≤ T)
    (hTP : T ≤ P) (k₀ : ℤ) {k : ℕ} (hk1 : 1 ≤ k) (hk2 : k ≤ 2 * (8 * P) - 1) (hPk : ¬ P ∣ k) :
    ‖Ucube (8 * P) x T k₀ k‖ ≤ √(P : ℝ) / T := by
  have hP2 := hP.two_le
  have h8 := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT1 k₀ (h := k) hk1 hk2
  dsimp only at h8
  obtain ⟨-, h2, -, -⟩ := h8
  set g := Nat.gcd (8 * P) k with hg
  set ℓ := 8 * P / g with hℓ
  set e := Nat.gcd ℓ (x ^ 3) with he
  set r := ℓ / e with hr
  have hℓg : ℓ * g = 8 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hre : r * e = ℓ := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  have hPg : ¬ P ∣ g := fun h => hPk (h.trans (Nat.gcd_dvd_right _ _))
  have hcop : Nat.Coprime g P := Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hP).2 hPg)
  have hg8 : g ∣ 8 := hcop.dvd_of_dvd_mul_right (Nat.gcd_dvd_left _ _)
  obtain ⟨d, hd⟩ := hg8
  have hℓd : ℓ = d * P := by
    apply Nat.eq_of_mul_eq_mul_left hgpos
    rw [mul_comm g ℓ, hℓg, ← mul_assoc, ← hd]
  have hdx : d ∣ x ^ 3 := by
    obtain ⟨y, hy⟩ := hev
    exact ⟨g * y ^ 3, by rw [hy]; linear_combination (y ^ 3) * hd⟩
  have hde : d ∣ e := Nat.dvd_gcd (hℓd ▸ dvd_mul_right d P) hdx
  obtain ⟨e', he'⟩ := hde
  have hd0 : 0 < d := by
    rcases Nat.eq_zero_or_pos d with h | h
    · rw [h, mul_zero] at hd; omega
    · exact h
  have hrP : r * e' = P := by
    apply Nat.eq_of_mul_eq_mul_left hd0
    rw [← hℓd, ← hre, he']
    ring
  have hrdvd : r ∣ P := ⟨e', hrP.symm⟩
  have hPe : ¬ P ∣ e := fun h => hPx (hP.dvd_of_dvd_pow (h.trans (Nat.gcd_dvd_right _ _)))
  have hPr : P ∣ r := by
    have : P ∣ r * e := hre ▸ (hℓd ▸ dvd_mul_left P d)
    rcases (Nat.Prime.dvd_mul hP).mp this with h | h
    · exact h
    · exact absurd h hPe
  have hrEq : r = P := Nat.dvd_antisymm hrdvd hPr
  have h2' := h2 (by omega)
  rw [hrEq] at h2'
  exact h2'

/-- at `k = jP`, `1 ≤ j ≤ 15`, and `x = 2y` even, `r = 1` and `|U| = D_T(j y³/(8P))` -/
theorem l16_div {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hev : Even x) (hT1 : 1 ≤ T) (k₀ : ℤ) {j : ℕ}
    (hj1 : 1 ≤ j) (hj : j ≤ 15) :
    ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ =
      DT T ((j : ℝ) * ((((x / 2 : ℕ) : ℤ) ^ 3 : ℤ) : ℝ) / (8 * (P : ℝ))) := by
  have hP2 := hP.two_le
  have hk1 : 1 ≤ j * P := by nlinarith
  have hk2 : j * P ≤ 2 * (8 * P) - 1 := by
    have : j * P ≤ 15 * P := Nat.mul_le_mul_right _ hj
    omega
  have h8 := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT1 k₀ (h := j * P) hk1 hk2
  dsimp only at h8
  obtain ⟨-, -, -, h4⟩ := h8
  have harg : ((j * P : ℕ) : ℝ) * (x : ℝ) ^ 3 / ((8 * P : ℕ) : ℝ) ^ 2 =
      (j : ℝ) * ((((x / 2 : ℕ) : ℤ) ^ 3 : ℤ) : ℝ) / (8 * (P : ℝ)) := by
    obtain ⟨y, hy⟩ := hev
    have hx2 : x / 2 = y := by omega
    have hPpos : (0 : ℝ) < P := by exact_mod_cast hP.pos
    rw [hx2, hy]
    push_cast
    field_simp
    ring
  rw [← harg]
  apply h4
  set g := Nat.gcd (8 * P) (j * P) with hg
  set ℓ := 8 * P / g with hℓ
  have hℓg : ℓ * g = 8 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hPg : P ∣ g := Nat.dvd_gcd (dvd_mul_left P 8) (dvd_mul_left P j)
  obtain ⟨c, hc⟩ := hPg
  have hℓc : ℓ * c = 8 := by
    apply Nat.eq_of_mul_eq_mul_right hP.pos
    rw [← hℓg, hc]
    ring
  have hℓpos : 0 < ℓ := by
    rcases Nat.eq_zero_or_pos ℓ with h | h
    · rw [h, zero_mul] at hℓc; omega
    · exact h
  have h8x : 8 ∣ x ^ 3 := by
    obtain ⟨y, hy⟩ := hev
    exact ⟨y ^ 3, by rw [hy]; ring⟩
  have hℓx : ℓ ∣ x ^ 3 := (Dvd.intro c hℓc).trans h8x
  rw [Nat.gcd_eq_left hℓx, Nat.div_self hℓpos]

/-- the scalar inequality `2b√P/T² ≤ .1269`, `s = √P ≥ 1414`, `T ≥ .29968·P` -/
theorem l16_numeric {s T : ℝ} (hs : 1414 ≤ s) (hT : 29968 * s ^ 2 ≤ 100000 * T) :
    (s / T) * (2 * (8 * s ^ 2 + 1) / T) ≤ 1269 / 10000 := by
  have hs0 : 0 < s := by linarith
  have hT0 : 0 < T := by nlinarith
  have hT2 : 898081024 * s ^ 4 ≤ 10000000000 * T ^ 2 := by
    have := pow_le_pow_left₀ (by positivity) hT 2
    nlinarith [this]
  have h4 : 1414 * s ^ 3 ≤ s ^ 4 := by
    have := mul_le_mul_of_nonneg_right hs (pow_nonneg hs0.le 3)
    nlinarith [this]
  have h3 : 1414 * 1414 * s ≤ s ^ 3 := by
    have h1 : 1414 * 1414 ≤ s ^ 2 := by nlinarith
    have := mul_le_mul_of_nonneg_right h1 hs0.le
    nlinarith [this]
  rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by norm_num)]
  nlinarith [hT2, h4, h3]

/-- the parts of `P ∣ h` in the certificate: the multiples `±jP` of `P` in `(−2m, 2m)`, `m = 8P` -/
theorem l16_sub {P : ℕ} (hP : 0 < P) :
    ((Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0)).filter
        (fun h => (P : ℤ) ∣ h) ⊆
      (Finset.Icc (1 : ℕ) 15).image (fun j : ℕ => ((j * P : ℕ) : ℤ)) ∪
        (Finset.Icc (1 : ℕ) 15).image (fun j : ℕ => -((j * P : ℕ) : ℤ)) := by
  intro h hh
  rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_Ioo] at hh
  obtain ⟨⟨⟨hh1, hh2⟩, hh0⟩, ⟨c, hc⟩⟩ := hh
  have hPpos : (0 : ℤ) < P := by exact_mod_cast hP
  push_cast at hh1 hh2
  have hc1 : c ≤ 15 := by
    by_contra hcon
    push Not at hcon
    have : (P : ℤ) * 16 ≤ (P : ℤ) * c := mul_le_mul_of_nonneg_left (by omega) hPpos.le
    omega
  have hc2 : -15 ≤ c := by
    by_contra hcon
    push Not at hcon
    have : (P : ℤ) * c ≤ (P : ℤ) * (-16) := mul_le_mul_of_nonneg_left (by omega) hPpos.le
    omega
  have hc0 : c ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hc
    exact hh0 hc
  rw [Finset.mem_union, Finset.mem_image, Finset.mem_image]
  rcases lt_or_gt_of_ne hc0 with hneg | hpos
  · right
    refine ⟨(-c).toNat, ?_, ?_⟩
    · rw [Finset.mem_Icc]; omega
    · push_cast
      rw [Int.toNat_of_nonneg (by omega), hc]
      ring
  · left
    refine ⟨c.toNat, ?_, ?_⟩
    · rw [Finset.mem_Icc]; omega
    · push_cast
      rw [Int.toNat_of_nonneg (by omega), hc]
      ring

/-- the sum over the multiples of `P`, folded onto `j = 1, …, 15` -/
theorem l16_fold {P : ℕ} (hP : 0 < P) (ψ : ℤ → ℝ) (hψ0 : ∀ h, 0 ≤ ψ h) (hψ : ∀ h, ψ (-h) = ψ h) :
    ∑ h ∈ ((Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0)).filter
        (fun h => (P : ℤ) ∣ h), ψ h ≤
      ∑ j ∈ Finset.Icc (1 : ℕ) 15, 2 * ψ ((j * P : ℕ) : ℤ) := by
  set A := (Finset.Icc (1 : ℕ) 15).image (fun j : ℕ => ((j * P : ℕ) : ℤ)) with hA
  set B := (Finset.Icc (1 : ℕ) 15).image (fun j : ℕ => -((j * P : ℕ) : ℤ)) with hB
  have h1 := Finset.sum_le_sum_of_subset_of_nonneg (f := ψ) (l16_sub hP) (fun i _ _ => hψ0 i)
  have h2 := Finset.sum_union_inter (s₁ := A) (s₂ := B) (f := ψ)
  have h3 : 0 ≤ ∑ i ∈ A ∩ B, ψ i := Finset.sum_nonneg (fun i _ => hψ0 i)
  have hinj : ∀ j₁ ∈ Finset.Icc (1 : ℕ) 15, ∀ j₂ ∈ Finset.Icc (1 : ℕ) 15,
      ((j₁ * P : ℕ) : ℤ) = ((j₂ * P : ℕ) : ℤ) → j₁ = j₂ := by
    intro j₁ _ j₂ _ he
    have : j₁ * P = j₂ * P := by exact_mod_cast he
    exact Nat.eq_of_mul_eq_mul_right hP this
  have hinj' : ∀ j₁ ∈ Finset.Icc (1 : ℕ) 15, ∀ j₂ ∈ Finset.Icc (1 : ℕ) 15,
      -((j₁ * P : ℕ) : ℤ) = -((j₂ * P : ℕ) : ℤ) → j₁ = j₂ := by
    intro j₁ h₁ j₂ h₂ he
    exact hinj j₁ h₁ j₂ h₂ (neg_inj.mp he)
  have hAs : ∑ i ∈ A, ψ i = ∑ j ∈ Finset.Icc (1 : ℕ) 15, ψ ((j * P : ℕ) : ℤ) :=
    Finset.sum_image hinj
  have hBs : ∑ i ∈ B, ψ i = ∑ j ∈ Finset.Icc (1 : ℕ) 15, ψ ((j * P : ℕ) : ℤ) := by
    rw [hB, Finset.sum_image hinj']
    exact Finset.sum_congr rfl (fun j _ => hψ _)
  have h4 : ∑ j ∈ Finset.Icc (1 : ℕ) 15, 2 * ψ ((j * P : ℕ) : ℤ) =
      ∑ j ∈ Finset.Icc (1 : ℕ) 15, ψ ((j * P : ℕ) : ℤ) + ∑ j ∈ Finset.Icc (1 : ℕ) 15, ψ ((j * P : ℕ) : ℤ) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun j _ => by ring)
  linarith

/-- E1 for a window with its cube interval -/
theorem l16_core {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hev : Even x)
    {ε A lo hi k₀ : ℤ} (hε : ε = 1 ∨ ε = -1) (hW : Window (8 * P) x (E8 P) ε A lo hi)
    (hlo : lo ≤ k₀ - T8 P + 1) (hhi : k₀ + T8 P - 1 ≤ hi) :
    ¬ P ∣ x ∧ Ineq7 P (127 / 1000) (((x / 2 : ℕ) : ℤ) ^ 3) := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  set T := T8 P with hTdef'
  have hTdef : T = (E8 P - 5) / 2 := rfl
  have hT1 : 1 ≤ T := by omega
  have hTP : T ≤ P := by omega
  have hT29 : 29968 * P ≤ 100000 * T := by omega
  -- `P ∤ x` by the square period
  have hPx : ¬ P ∣ x := by
    intro hd
    have hg := hW.g_bound (by omega : 0 < 8 * P)
    have h1 : P ∣ gN (8 * P) x := by
      unfold gN
      exact Nat.dvd_gcd (dvd_mul_left P 8) (dvd_pow hd two_ne_zero)
    have h2 : 0 < gN (8 * P) x := by
      unfold gN
      exact Nat.gcd_pos_of_pos_left _ (by omega)
    have h3 := Nat.le_of_dvd h2 h1
    have h5 : 9 ≤ E8 P - 4 := by omega
    have h6 : P * 9 ≤ gN (8 * P) x * (E8 P - 4) := Nat.mul_le_mul h3 h5
    omega
  refine ⟨hPx, ?_⟩
  -- the median weights and the certificate
  have hA : A ≤ (A + T - 1) - T + 1 := by omega
  have hA' : (A + T - 1) + T - 1 ≤ A + (E8 P : ℤ) - 5 := by omega
  obtain ⟨S, v, hSr, hv, hsum, hmed⟩ := median_mass (by omega : 2 ≤ 8 * P) hx1 hxm hε hW hT1 hA hA'
  have hcert := cert1 (by omega : 2 ≤ 8 * P) hW hT1 hlo hhi S
    (fun a ha => ⟨by have := (hSr a ha).1; omega, by have := (hSr a ha).2; omega⟩) v hv hsum.le
  rw [hsum] at hcert
  set m : ℕ := 8 * P with hm
  set b : ℝ := (m : ℝ) + 1 with hb
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hbP : b = 8 * (P : ℝ) + 1 := by rw [hb, hm]; push_cast; ring
  have hbpos : 0 < b := by rw [hbP]; linarith
  have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
  set s : ℝ := √(P : ℝ) with hs
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = P := Real.sq_sqrt (by linarith)
  set f : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ with hf
  have hf0 : ∀ h, 0 ≤ f h := fun h => mul_nonneg (e1_Fmin_nonneg _) (norm_nonneg _)
  set ψ : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ with hψ
  have hψ0 : ∀ h, 0 ≤ ψ h := fun h => mul_nonneg (e1_Fmin_nonneg _) (norm_nonneg _)
  have hψneg : ∀ h, ψ (-h) = ψ h := by
    intro h
    simp only [hψ]
    rw [e1_U_neg, Int.cast_neg, neg_div, l16_Fmin_neg]
  set Hs : Finset ℤ := (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0) with hHs
  -- termwise bound
  have hterm : ∀ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
      (s / T) * f h + (if (P : ℤ) ∣ h then ψ h else 0) := by
    intro h hh
    rw [hHs, Finset.mem_filter, Finset.mem_Ioo] at hh
    obtain ⟨⟨hh1, hh2⟩, hh0⟩ := hh
    set k := h.natAbs with hk
    have hke := Int.natAbs_eq h
    rw [← hk] at hke
    have hUk : ‖Ucube m x T k₀ h‖ = ‖Ucube m x T k₀ k‖ := by
      rcases hke with e | e
      · rw [← e]
      · rw [e, e1_U_neg]
    have hk1 : 1 ≤ k := by rcases hke with e | e <;> omega
    have hk2 : k ≤ 2 * (8 * P) - 1 := by rcases hke with e | e <;> omega
    have hdvd : (P : ℤ) ∣ h ↔ P ∣ k := by
      rw [hk]
      first | exact Int.natCast_dvd | exact Int.ofNat_dvd_left
    have hF0 := e1_Fmin_nonneg ((h : ℝ) / b)
    have hV0 := norm_nonneg (Vsq m x ε S v h)
    have hfh : f h = Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ := rfl
    by_cases hPh : (P : ℤ) ∣ h
    · rw [if_pos hPh]
      have hV1 : ‖Vsq m x ε S v h‖ ≤ 1 := (e1_V_le m x ε S v hv h).trans (le_of_eq hsum)
      have hprod : Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤ ψ h * 1 :=
        mul_le_mul (le_refl _) hV1 hV0 (hψ0 h)
      have : 0 ≤ (s / T) * f h := mul_nonneg (div_nonneg hs0 hT0.le) (hf0 h)
      linarith
    · rw [if_neg hPh, add_zero]
      have hU : ‖Ucube m x T k₀ h‖ ≤ s / T := by
        rw [hUk]
        exact l16_nondiv hP hx1 hev hPx hT1 hTP k₀ hk1 hk2 (fun hd => hPh (hdvd.mpr hd))
      rw [hfh]
      have h1 := mul_le_mul_of_nonneg_left hU hF0
      have h2 := mul_le_mul_of_nonneg_right h1 hV0
      linarith [show Fmin ((h : ℝ) / b) * (s / T) * ‖Vsq m x ε S v h‖ =
        s / T * (Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖) by ring]
  -- summability of `f` (finite support) and the median mass
  have hfs : Summable f := by
    apply summable_of_ne_finset_zero (s := Finset.Icc (-(3 * (m : ℤ))) (3 * m))
    intro h hns
    rw [Finset.mem_Icc] at hns
    have hh : (3 * (m : ℤ) + 1) ≤ |h| := by
      rw [le_abs]
      by_contra hc
      push Not at hc
      omega
    have hh' : (3 * (m : ℝ) + 1) ≤ |(h : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hh
    have : 2 < |(h : ℝ) / b| := by
      rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos, hb]
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg _
      linarith
    simp only [hf, e1_Fmin_zero this, zero_mul]
  have hsumf : ∑ h ∈ Hs, f h ≤ 2 * b / T := by
    have h1 : ∑ h ∈ Hs, f h ≤ ∑' h, f h := by
      first
        | exact hfs.sum_le_tsum Hs (fun h _ => hf0 h)
        | exact sum_le_tsum Hs (fun h _ => hf0 h) hfs
    exact h1.trans hmed
  -- the multiples of `P`
  have hfold := l16_fold hP.pos ψ hψ0 hψneg
  have hψj : ∀ j ∈ Finset.Icc (1 : ℕ) 15, 2 * ψ ((j * P : ℕ) : ℤ) =
      2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) *
        DT T ((j : ℝ) * ((((x / 2 : ℕ) : ℤ) ^ 3 : ℤ) : ℝ) / (8 * (P : ℝ))) := by
    intro j hj
    rw [Finset.mem_Icc] at hj
    simp only [hψ]
    rw [l16_div hP hx1 hev hT1 k₀ hj.1 hj.2, hbP]
    push_cast
    ring
  rw [Finset.sum_congr rfl hψj] at hfold
  -- assemble
  have hS1 : ∑ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
      (s / T) * (2 * b / T) + ∑ j ∈ Finset.Icc (1 : ℕ) 15, 2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) *
        DT T ((j : ℝ) * ((((x / 2 : ℕ) : ℤ) ^ 3 : ℤ) : ℝ) / (8 * (P : ℝ))) := by
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_filter]
    have h1 := mul_le_mul_of_nonneg_left hsumf (div_nonneg hs0 hT0.le)
    linarith
  -- the scalar inequality `2b√P/T² + 8/b³ ≤ .127`
  have hs1414 : 1414 ≤ s := by
    by_contra hc
    push Not at hc
    have : s ^ 2 < 1414 ^ 2 := pow_lt_pow_left₀ hc hs0 two_ne_zero
    linarith
  have hTR : 29968 * s ^ 2 ≤ 100000 * (T : ℝ) := by
    rw [hs2]; exact_mod_cast hT29
  have hmain : (s / T) * (2 * b / T) ≤ 1269 / 10000 := by
    rw [hbP, ← hs2]
    exact l16_numeric hs1414 hTR
  have hb3 : 8 / b ^ 3 ≤ 1 / 10000 := by
    have h20 : (200 : ℝ) ≤ b := by rw [hbP]; linarith
    have : (200 : ℝ) ^ 3 ≤ b ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  unfold Ineq7
  have hb' : ((m : ℝ) + 1) = b := rfl
  rw [hb'] at hcert
  linarith

/-- **E1** `end_ineq` (EB §2, "the median end inequality E8 §1 with r = 1 at jP", error `< .127`; E8 §1 "P ∤ x"): an
even digit `x = 2y` with an end `≥ E8 P` is not divisible by `P` and satisfies (7) for `Z = y³` -/
theorem end_ineq {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hev : Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ¬ P ∣ x ∧ Ineq7 P (127 / 1000) (((x / 2 : ℕ) : ℤ) ^ 3) := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  have hTdef : T8 P = (E8 P - 5) / 2 := rfl
  rcases hend with hJ | hK
  · have hW := Lumen.Address.low (by omega : 2 ≤ 8 * P) hx1 hxm hJ
    exact l16_core hP hP2 hx1 hxm hev (k₀ := -(T8 P : ℤ)) (Or.inr rfl) hW (by omega) (by omega)
  · have hW := Lumen.Address.high (by omega : 2 ≤ 8 * P) hx1 hxm (by omega) hK
    exact l16_core hP hP2 hx1 hxm hev (k₀ := (T8 P : ℤ) + 1) (Or.inl rfl) hW (by omega) (by omega)

end F12S.R11
