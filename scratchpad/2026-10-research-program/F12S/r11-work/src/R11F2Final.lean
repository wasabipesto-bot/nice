import R11E2Rel
import R11E4List
import R11M2Cross
import R11M3Mid
import R11A1Alg
import R11C5Spec
import R11F1Shape
import R11C4Hit
import R8SFinal

/-!
# Round 11, leg L26: F2 `pair_final` and F3 `c12_34_R11` (EB §§2–5 assembled)

The assembly is the sketch's `R11Skel.lean` (`skel_mid`, `skel_hit`, `pair_final_skel`), copied, with its nine
arithmetic sub-goals proved here:
- `gcd(h, 4) = 1 ⇒ h` odd; `4y³ = 8Ph + t`, `|t| ∈ {4, 12}` ⇒ `2y³ = 4Ph + v₀`, `v₀ = t/2 ∈ {±2, ±6}`;
- the special digit (`l26_special_x`, E8 §3.3): `y² ≡ 1 (mod P)` and `y³ = 2Ph + ε` give `y ≡ ε (mod P)`, so
  `y = jP + ε` with `j` even in `{0, 2, 4}`; `j = 0` gives `h = 0` and `j = 4` gives `h` even, so `y = 2P + ε`;
- `P ∣ ys⁶ − (t/4)²` from the cube relation of the cube digit and `C ≡ ±A (mod P)` (`l26_cube`, `l26_six`), and
  `P ∣ ys² − y²` from `C ≡ ±A` (`l26_sq`).
C4 `count_hit` (leg L23, builder 4) enters as the explicit hypothesis `l26_C4` (its frozen type) in `l26_hit`,
`l26_pair`, `l26_field`, and is discharged by the imported `count_hit` (L23 DONE) in `pair_final`; `c12_34_R11` has
no hypothesis. F3 is the sketch's proof of `c12_34_R11`. Helpers carry the prefix `l26_`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the frozen type of C4 `count_hit` (leg L23, builder 4) -/
abbrev l26_C4 : Prop := ∀ {P y ys Es Ec : ℕ} {h v₀ εs As lo hi : ℤ}, P.Prime → 2000000 ≤ P →
    Odd y → y < 4 * P → Odd ys → ys < 4 * P →
    2 * (y : ℤ) ^ 3 = 4 * P * h + v₀ → Odd h → (v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6) →
    (P : ℤ) ∣ (ys : ℤ) ^ 6 - (v₀ / 2) ^ 2 →
    ((v₀ = 2 ∨ v₀ = -2) → ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2 - 1) →
    E8 P ≤ Ec → ((lo = 2 ∧ hi = (Ec : ℤ) - 5) ∨ (lo = -(Ec : ℤ) ∧ hi = -1)) →
    ((εs = 1 ∧ As = 1) ∨ (εs = -1 ∧ As = 3)) →
    8 * P ≤ 5 * Es + min (5 * Ec) (4 * P) →
    ¬ CrossWin (8 * P) (2 * ys) Es εs As (phase (8 * P) (2 * y)) lo hi

/-- the cube relation of a digit with `Q = 4`: `A³ ≡ t/4 (mod P)` -/
theorem l26_cube {P A : ℕ} {h t : ℤ} (hr : ((4 : ℕ) : ℤ) * (A : ℤ) ^ 3 = 8 * P * h + t) :
    (P : ℤ) ∣ (A : ℤ) ^ 3 - t / 4 := by
  have ht : t = 4 * ((A : ℤ) ^ 3 - 2 * P * h) := by push_cast at hr; linarith
  have h4 : t / 4 = (A : ℤ) ^ 3 - 2 * P * h := by rw [ht]; exact Int.mul_ediv_cancel_left _ (by norm_num)
  rw [h4]
  exact ⟨2 * h, by ring⟩

/-- `X ≡ ±Y (mod P)` gives `X² ≡ Y²` -/
theorem l26_sq {P : ℕ} {X Y : ℤ} (h2 : (P : ℤ) ∣ X - Y ∨ (P : ℤ) ∣ X + Y) : (P : ℤ) ∣ X ^ 2 - Y ^ 2 := by
  have e : X ^ 2 - Y ^ 2 = (X - Y) * (X + Y) := by ring
  rw [e]
  rcases h2 with h | h
  · exact dvd_mul_of_dvd_left h _
  · exact dvd_mul_of_dvd_right h _

/-- `Y³ ≡ s` and `X ≡ ±Y (mod P)` give `X⁶ ≡ s²` -/
theorem l26_six {P : ℕ} {X Y s : ℤ} (h1 : (P : ℤ) ∣ Y ^ 3 - s) (h2 : (P : ℤ) ∣ X - Y ∨ (P : ℤ) ∣ X + Y) :
    (P : ℤ) ∣ X ^ 6 - s ^ 2 := by
  have e : X ^ 6 - s ^ 2 = (X ^ 2 - Y ^ 2) * (X ^ 4 + X ^ 2 * Y ^ 2 + Y ^ 4) + (Y ^ 3 - s) * (Y ^ 3 + s) := by ring
  rw [e]
  exact dvd_add (dvd_mul_of_dvd_left (l26_sq h2) _) (dvd_mul_of_dvd_left h1 _)

/-- `ys² ≡ 1` and `ys² ≡ y²` give `y² ≡ 1` -/
theorem l26_y2 {P : ℕ} {Y S : ℤ} (h1 : (P : ℤ) ∣ S ^ 2 - 1) (h2 : (P : ℤ) ∣ S ^ 2 - Y ^ 2) :
    (P : ℤ) ∣ Y ^ 2 - 1 := by
  have e : Y ^ 2 - 1 = (S ^ 2 - 1) - (S ^ 2 - Y ^ 2) := by ring
  rw [e]
  exact dvd_sub h1 h2

/-- E8 §3.3: the special digit. `y² ≡ 1 (mod P)`, `2y³ = 4Ph ± 2`, `h`, `y` odd, `0 < y < 4P` give `y = 2P ± 1` -/
theorem l26_special_x {P xc : ℕ} {h v₀ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hxc : Even xc)
    (hxc8 : xc < 8 * P) (hyo : Odd (xc / 2)) (hh : Odd h)
    (hrel : 2 * ((xc / 2 : ℕ) : ℤ) ^ 3 = 4 * P * h + v₀) (hv : v₀ = 2 ∨ v₀ = -2)
    (hy2 : (P : ℤ) ∣ ((xc / 2 : ℕ) : ℤ) ^ 2 - 1) : xc = 4 * P + 2 ∨ xc = 4 * P - 2 := by
  have hPo : P % 2 = 1 := Nat.odd_iff.1 (hP.odd_of_ne_two (by omega))
  have hPpos : (0 : ℤ) < P := by exact_mod_cast hP.pos
  have h2y : 2 * (xc / 2) = xc := by obtain ⟨r, hr⟩ := hxc; omega
  have hy1 : 1 ≤ xc / 2 := by obtain ⟨r, hr⟩ := hyo; omega
  have hy4 : xc / 2 < 4 * P := by omega
  obtain ⟨Y, hY⟩ : ∃ Y : ℤ, Y = ((xc / 2 : ℕ) : ℤ) := ⟨_, rfl⟩
  rw [← hY] at hrel hy2
  have hY1 : 1 ≤ Y := by rw [hY]; exact_mod_cast hy1
  have hY4 : Y < 4 * P := by rw [hY]; exact_mod_cast hy4
  have hYo : Odd Y := by rw [hY]; exact (Int.odd_coe_nat _).mpr hyo
  obtain ⟨ε, hε, hvε⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ v₀ = 2 * ε := by
    rcases hv with rfl | rfl
    · exact ⟨1, Or.inl rfl, by norm_num⟩
    · exact ⟨-1, Or.inr rfl, by norm_num⟩
  have hY3 : Y ^ 3 = 2 * P * h + ε := by rw [hvε] at hrel; linarith
  -- `y ≡ ε (mod P)`
  have hYε : (P : ℤ) ∣ Y - ε := by
    have e : Y - ε = (Y ^ 3 - ε) - Y * (Y ^ 2 - 1) := by ring
    rw [e]
    exact dvd_sub ⟨2 * h, by rw [hY3]; ring⟩ (dvd_mul_of_dvd_right hy2 _)
  obtain ⟨j, hj⟩ := hYε
  have hε1 : -1 ≤ ε ∧ ε ≤ 1 := by rcases hε with rfl | rfl <;> norm_num
  have hj0 : 0 ≤ j := by
    by_contra hc
    push Not at hc
    have : (P : ℤ) * j ≤ P * (-1) := mul_le_mul_of_nonneg_left (by omega) hPpos.le
    linarith
  have hj4 : j ≤ 4 := by
    by_contra hc
    push Not at hc
    have : (P : ℤ) * 5 ≤ P * j := mul_le_mul_of_nonneg_left (by omega) hPpos.le
    linarith
  -- `j` is even
  have hje : Even j := by
    have hev : Even ((P : ℤ) * j) := by
      rw [← hj]
      have hεo : Odd ε := by rcases hε with rfl | rfl <;> decide
      exact hYo.sub_odd hεo
    rcases Int.even_mul.mp hev with hPe | hje
    · exfalso
      obtain ⟨r, hr⟩ := hPe
      omega
    · exact hje
  have hj024 : j = 0 ∨ j = 2 ∨ j = 4 := by
    obtain ⟨r, hr⟩ := hje
    omega
  rcases hj024 with rfl | rfl | rfl
  · -- `y = ε = 1`, then `P·h = 0`
    exfalso
    have hYe : Y = ε := by linarith
    have hε' : ε = 1 := by rcases hε with h' | h' <;> [exact h'; (rw [h'] at hYe; linarith)]
    rw [hYe, hε'] at hY3
    have hPh : (P : ℤ) * h = 0 := by linarith
    rcases mul_eq_zero.mp hPh with h0 | h0
    · linarith
    · rw [h0] at hh
      exact (Int.not_odd_iff_even.mpr ⟨0, by norm_num⟩) hh
  · -- `y = 2P + ε`
    have hYv : Y = 2 * P + ε := by linarith
    rcases hε with rfl | rfl
    · left
      have : ((xc / 2 : ℕ) : ℤ) = 2 * P + 1 := by rw [← hY, hYv]
      omega
    · right
      have : ((xc / 2 : ℕ) : ℤ) = 2 * P - 1 := by rw [← hY, hYv]; ring
      omega
  · -- `y = 4P − 1`, then `h` is even
    exfalso
    have hYv : Y = 4 * P + ε := by linarith
    have hε' : ε = -1 := by rcases hε with h' | h' <;> [(rw [h'] at hYv; linarith); exact h']
    rw [hYv, hε'] at hY3
    have hPh : (P : ℤ) * h = P * (32 * P ^ 2 - 24 * P + 6) := by linarith
    have hh' : h = 32 * P ^ 2 - 24 * P + 6 := mul_left_cancel₀ hPpos.ne' hPh
    rw [hh'] at hh
    exact (Int.not_odd_iff_even.mpr ⟨16 * P ^ 2 - 12 * P + 3, by ring⟩) hh

/-- the relation of a middle segment: M3's inequality (7) with error `.095`, then E2 -/
theorem l26_mid {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ}
    (h : ¬ (P : ℤ) ∣ Z → Ineq7 P (95 / 1000) Z) : MidRel P Z := by
  by_cases hZ : (P : ℤ) ∣ Z
  · exact Or.inl hZ
  · obtain ⟨Q, h', t, hQ1, -, -, hQ7, -, ht0, ht, -, hrel⟩ := rel_of_ineq hP hP2 hZ (by norm_num) (h hZ)
    exact Or.inr ⟨Q, h', t, hQ1, hQ7 le_rfl, ht0, ht, hrel⟩

/-- one use of C4 (or C5 in the special case): the cubes of an end of the digit `xc` (multiplier `Q = 4`) against
the square window of the digit `xs`, in any of the four combinations of ends -/
theorem l26_hit (hC4 : l26_C4) {P xc xs Es Ec : ℕ} {h t εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hxc : Even xc) (hxs : Even xs) (hyo : Odd (xc / 2)) (hyso : Odd (xs / 2))
    (hxc8 : xc < 8 * P) (hxs8 : xs < 8 * P)
    (hrel : EndRel P (xc / 2) 4 h t) (ht : |t| = 4 ∨ |t| = 12)
    (hs6 : (P : ℤ) ∣ ((xs / 2 : ℕ) : ℤ) ^ 6 - (t / 4) ^ 2)
    (hyy : (P : ℤ) ∣ ((xs / 2 : ℕ) : ℤ) ^ 2 - ((xc / 2 : ℕ) : ℤ) ^ 2)
    (hend : JGe (8 * P + 1) xc (E8 P) ∨ KGe (8 * P + 1) xc (E8 P))
    (hEc : E8 P ≤ Ec) (hcw : (lo = 2 ∧ hi = (Ec : ℤ) - 5) ∨ (lo = -(Ec : ℤ) ∧ hi = -1))
    (hsw : (εs = 1 ∧ As = 1) ∨ (εs = -1 ∧ As = 3))
    (hlen : 8 * P ≤ 5 * Es + min (5 * Ec) (4 * P))
    (hW : CrossWin (8 * P) xs Es εs As (phase (8 * P) xc) lo hi) : False := by
  obtain ⟨hr, hco, -⟩ := hrel
  have h2c : 2 * (xc / 2) = xc := by obtain ⟨r, hr'⟩ := hxc; omega
  have h2s : 2 * (xs / 2) = xs := by obtain ⟨r, hr'⟩ := hxs; omega
  have hW' : CrossWin (8 * P) (2 * (xs / 2)) Es εs As (phase (8 * P) (2 * (xc / 2))) lo hi := by
    rw [h2c, h2s]; exact hW
  -- arithmetic of leg F2: `gcd(h, 4) = 1` gives `h` odd
  have hh : Odd h := by
    by_contra hne
    rw [Int.not_odd_iff_even] at hne
    obtain ⟨k, hk⟩ := hne
    obtain ⟨u', v', huv⟩ := Int.isCoprime_iff_gcd_eq_one.mpr hco
    rw [hk] at huv
    push_cast at huv
    have h21 : (2 : ℤ) ∣ 1 := ⟨u' * k + 2 * v', by linarith⟩
    norm_num at h21
  -- arithmetic of leg F2: `4y³ = 8Ph + t`, `|t| = 4, 12` is `2y³ = 4Ph + v₀`, `v₀ = t/2 = ±2, ±6`
  obtain ⟨v₀, hrel2, hv₀, hv4⟩ : ∃ v₀ : ℤ, 2 * ((xc / 2 : ℕ) : ℤ) ^ 3 = 4 * P * h + v₀ ∧
      (v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6) ∧ v₀ / 2 = t / 4 := by
    obtain ⟨Y, hY⟩ : ∃ Y : ℤ, Y = ((xc / 2 : ℕ) : ℤ) ^ 3 := ⟨_, rfl⟩
    rw [← hY] at hr ⊢
    have hr' : 4 * Y = 8 * ((P : ℤ) * h) + t := by push_cast at hr; linarith
    have ht' : t = 4 ∨ t = -4 ∨ t = 12 ∨ t = -12 := by
      rcases ht with h' | h'
      · rcases (abs_eq (by norm_num)).mp h' with e | e <;> omega
      · rcases (abs_eq (by norm_num)).mp h' with e | e <;> omega
    have key : 2 * Y = 4 * ((P : ℤ) * h) + t / 2 ∧ (t / 2 = 2 ∨ t / 2 = -2 ∨ t / 2 = 6 ∨ t / 2 = -6) ∧
        t / 2 / 2 = t / 4 := by
      generalize (P : ℤ) * h = w at hr'
      omega
    exact ⟨t / 2, by linarith [key.1], key.2.1, key.2.2⟩
  by_cases hsp : (v₀ = 2 ∨ v₀ = -2) ∧ (P : ℤ) ∣ ((xs / 2 : ℕ) : ℤ) ^ 2 - 1
  · -- arithmetic of leg F2 (EB §5 with E8 §3.3): `y² ≡ ys² ≡ 1 (mod P)`, `y³ = 2Ph ± 1`, `h` odd: `y = 2P ± 1`
    have hx : xc = 4 * P + 2 ∨ xc = 4 * P - 2 :=
      l26_special_x hP hP2 hxc hxc8 hyo hh hrel2 hsp.1 (l26_y2 hsp.2 hyy)
    have h5 := special_digits hP hP2 hx
    rcases hend with h1 | h1
    · exact h5.1 h1
    · exact h5.2 h1
  · exact hC4 hP hP2 hyo (by omega) hyso (by omega) hrel2 hh hv₀ (by rw [hv4]; exact hs6)
      (fun h2 h3 => hsp ⟨h2, h3⟩) hEc hcw hsw hlen hW'

/-- F2 against the frozen type of C4 -/
theorem l26_pair (hC4 : l26_C4) {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) : False := by
  have hS' := hS
  obtain ⟨ha1, ham, hc1, hcm, hac, hae, hce, hL, hEu, hEv, hu, hv, h4, hJ, hK⟩ := hS'
  have hE8 : 1198800 ≤ E8 P := by unfold E8 cdiv; omega
  have hKa : KGe (8 * P + 1) a (E8 P) := KGe_mono hK hEu
  have hJc : JGe (8 * P + 1) c (E8 P) := JGe_mono hJ hEv
  -- E4: the two end relations
  obtain ⟨QA, hA, tA, hRA⟩ := even_end_list hP hP2 ha1 ham hae (Or.inr hKa)
  obtain ⟨QC, hC, tC, hRC⟩ := even_end_list hP hP2 hc1 hcm hce (Or.inl hJc)
  -- M3 with E2: the two middle relations
  obtain ⟨hm7, hm1⟩ := mid_ineq hP hP2 hd hN hS
  have hM7 : MidRel P (Z7 a c) := l26_mid hP hP2 hm7
  have hM1 : MidRel P (Z1 a c) := l26_mid hP hP2 hm1
  -- A1, for `A = a/2`, `C = c/2`
  have ha2 : 2 * (a / 2) = a := by obtain ⟨r, hr⟩ := hae; omega
  have hc2 : 2 * (c / 2) = c := by obtain ⟨r, hr⟩ := hce; omega
  have hpar : ¬ (Even (a / 2) ∧ Even (c / 2)) := by
    rintro ⟨⟨r, hr⟩, ⟨s, hs⟩⟩
    exact h4 ⟨⟨r, by omega⟩, ⟨s, by omega⟩⟩
  obtain ⟨hAo, hCo, hQ4, hQA, hQC, hsl, hmod⟩ :=
    pair_alg hP hP2 (by omega : 1 ≤ a / 2) (by omega : a / 2 < 4 * P) (by omega : 1 ≤ c / 2)
      (by omega : c / 2 < 4 * P) (by omega : a / 2 ≠ c / 2) hpar hRA hRC hM7 hM1
  -- M2: the squares of one end against the cubes of the other; the package: the windows of each digit
  obtain ⟨hXac, hXca, -, -⟩ := cross_windows (m := 8 * P) (by omega) hd hN hac ha1 ham hc1 hcm
    (by omega : 8 ≤ u) (by omega : 8 ≤ v)
  have hWa : CrossWin (8 * P) a u 1 1 (phase (8 * P) a) 2 ((u : ℤ) - 5) :=
    (Lumen.Address.high (m := 8 * P) (by omega) ha1 ham (by omega : 8 ≤ u) hK).disjoint
  have hWc : CrossWin (8 * P) c v (-1) 3 (phase (8 * P) c) (-(v : ℤ)) (-1) :=
    (Lumen.Address.low (m := 8 * P) (by omega) hc1 hcm hJ).disjoint
  have hLv : 8 * P + 1 ≤ 5 * (u + v) := by rw [hL]; unfold Lw cdiv; omega
  rcases hQ4 with hq | hq
  · -- the cube digit is `a` (its high end, length `u`)
    subst hq
    have htA : |tA| = 4 ∨ |tA| = 12 := by
      rcases hsl with ⟨h1, -⟩ | ⟨h1, -⟩
      · left; rw [h1]; norm_num
      · right; rw [h1]; norm_num
    rcases Nat.lt_or_ge u v with huv | huv
    · -- the square digit is `c`, the longer end (M2, second part)
      -- arithmetic of leg F2: the slopes of A1 give `C⁶ ≡ (t_A/4)²`, and `C ≡ ±A` gives `C² ≡ A²`
      have hs6 : (P : ℤ) ∣ ((c / 2 : ℕ) : ℤ) ^ 6 - (tA / 4) ^ 2 := l26_six (l26_cube hRA.1) hmod
      have hyy : (P : ℤ) ∣ ((c / 2 : ℕ) : ℤ) ^ 2 - ((a / 2 : ℕ) : ℤ) ^ 2 := l26_sq hmod
      exact l26_hit hC4 hP hP2 hae hce hAo hCo ham hcm hRA htA hs6 hyy (Or.inr hKa) hEu
        (Or.inl ⟨rfl, rfl⟩) (Or.inr ⟨rfl, rfl⟩) (by omega) hXca
    · -- the square digit is `a` itself (the package's high window)
      have hs6 : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) ^ 6 - (tA / 4) ^ 2 :=
        l26_six (l26_cube hRA.1) (Or.inl (by simp))
      exact l26_hit hC4 hP hP2 hae hae hAo hAo ham ham hRA htA hs6 (by simp) (Or.inr hKa) hEu
        (Or.inl ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩) (by omega) hWa
  · -- the cube digit is `c` (its low end, length `v`)
    subst hq
    have htC : |tC| = 4 ∨ |tC| = 12 := by
      rcases hsl with ⟨-, h1⟩ | ⟨-, h1⟩
      · left; rw [h1]; norm_num
      · right; rw [h1]; norm_num
    rcases Nat.lt_or_ge u v with huv | huv
    · -- the square digit is `c` itself (the package's low window)
      have hs6 : (P : ℤ) ∣ ((c / 2 : ℕ) : ℤ) ^ 6 - (tC / 4) ^ 2 :=
        l26_six (l26_cube hRC.1) (Or.inl (by simp))
      exact l26_hit hC4 hP hP2 hce hce hCo hCo hcm hcm hRC htC hs6 (by simp) (Or.inl hJc) hEv
        (Or.inr ⟨rfl, rfl⟩) (Or.inr ⟨rfl, rfl⟩) (by omega) hWc
    · -- the square digit is `a`, the longer end (M2, first part)
      have hmod' : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) - ((c / 2 : ℕ) : ℤ) ∨
          (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) + ((c / 2 : ℕ) : ℤ) := by
        rcases hmod with h' | h'
        · left; rw [← neg_sub]; exact (dvd_neg).mpr h'
        · right; rw [add_comm]; exact h'
      have hs6 : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) ^ 6 - (tC / 4) ^ 2 := l26_six (l26_cube hRC.1) hmod'
      have hyy : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) ^ 2 - ((c / 2 : ℕ) : ℤ) ^ 2 := l26_sq hmod'
      exact l26_hit hC4 hP hP2 hce hae hCo hAo hcm ham hRC htC hs6 hyy (Or.inl hJc) hEv
        (Or.inr ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩) (by omega) hXac

/-- F3 against the frozen type of C4 (F1 `pair_shape` is DONE) -/
theorem l26_field (hC4 : l26_C4) : Field34 := by
  intro P hP hP2 n htr
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩ := htr
  exact l26_pair hC4 hP hP2 hd hN (pair_shape hP hP2 hu hv hac ha0 ha hc hd hN)

/-- F2 `pair_final` (EB §§2–5 assembled): no nice two-run word has the shape left by the reduction -/
theorem pair_final {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) : False :=
  l26_pair count_hit hP hP2 hd hN hS

/-- F3: the field, proved here from F1 and F2 -/
theorem c12_34_R11 : Field34 := by
  intro P hP hP2 n htr
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩ := htr
  exact pair_final hP hP2 hd hN (pair_shape hP hP2 hu hv hac ha0 ha hc hd hN)

end F12S.R11
