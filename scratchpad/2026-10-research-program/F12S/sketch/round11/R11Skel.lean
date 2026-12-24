import R11Eight
import R8SFinal

/-!
# Round 11 design sketch, part 5: the assembly of F2 from the other frozen statements (`R11Skel`)

SKETCH FILE, an interface check and nothing else (`F12S/DESIGN-ROUND11.md` Part 3). `pair_final_skel` has the type
of F2 `pair_final` and is derived here from E4 `even_end_list`, M3 `mid_ineq`, E2 `rel_of_ineq`, A1 `pair_alg`,
M2 `cross_windows`, C4 `count_hit`, C5 `special_digits` and the package's windows `high`, `low`: every
application type-checks, so the frozen statements fit together. Every `sorry` in THIS file is an elementary
arithmetic sub-goal of leg F2 (integers modulo `P`, `4`, `8`; no analysis, no digits). They are not frozen
statements; leg F2 proves them inside its own file.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the relation of a middle segment: M3's inequality (7) with error `.095`, then E2 -/
theorem skel_mid {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ}
    (h : ¬ (P : ℤ) ∣ Z → Ineq7 P (95 / 1000) Z) : MidRel P Z := by
  by_cases hZ : (P : ℤ) ∣ Z
  · exact Or.inl hZ
  · obtain ⟨Q, h', t, hQ1, -, -, hQ7, -, ht0, ht, -, hrel⟩ := rel_of_ineq hP hP2 hZ (by norm_num) (h hZ)
    exact Or.inr ⟨Q, h', t, hQ1, hQ7 le_rfl, ht0, ht, hrel⟩

/-- one use of C4 (or C5 in the special case): the cubes of an end of the digit `xc` (multiplier `Q = 4`) against
the square window of the digit `xs`, in any of the four combinations of ends -/
theorem skel_hit {P xc xs Es Ec : ℕ} {h t εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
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
  have hh : Odd h := by sorry
  -- arithmetic of leg F2: `4y³ = 8Ph + t`, `|t| = 4, 12` is `2y³ = 4Ph + v₀`, `v₀ = t/2 = ±2, ±6`
  obtain ⟨v₀, hrel2, hv₀, hv4⟩ : ∃ v₀ : ℤ, 2 * ((xc / 2 : ℕ) : ℤ) ^ 3 = 4 * P * h + v₀ ∧
      (v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6) ∧ v₀ / 2 = t / 4 := by sorry
  by_cases hsp : (v₀ = 2 ∨ v₀ = -2) ∧ (P : ℤ) ∣ ((xs / 2 : ℕ) : ℤ) ^ 2 - 1
  · -- arithmetic of leg F2 (EB §5 with E8 §3.3): `y² ≡ ys² ≡ 1 (mod P)`, `y³ = 2Ph ± 1`, `h` odd: `y = 2P ± 1`
    have hx : xc = 4 * P + 2 ∨ xc = 4 * P - 2 := by sorry
    have h5 := special_digits hP hP2 hx
    rcases hend with h1 | h1
    · exact h5.1 h1
    · exact h5.2 h1
  · exact count_hit hP hP2 hyo (by omega) hyso (by omega) hrel2 hh hv₀ (by rw [hv4]; exact hs6)
      (fun h2 h3 => hsp ⟨h2, h3⟩) hEc hcw hsw hlen hW'

/-- F2 `pair_final`, from the other frozen statements -/
theorem pair_final_skel {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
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
  have hM7 : MidRel P (Z7 a c) := skel_mid hP hP2 hm7
  have hM1 : MidRel P (Z1 a c) := skel_mid hP hP2 hm1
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
      have hs6 : (P : ℤ) ∣ ((c / 2 : ℕ) : ℤ) ^ 6 - (tA / 4) ^ 2 := by sorry
      have hyy : (P : ℤ) ∣ ((c / 2 : ℕ) : ℤ) ^ 2 - ((a / 2 : ℕ) : ℤ) ^ 2 := by sorry
      exact skel_hit hP hP2 hae hce hAo hCo ham hcm hRA htA hs6 hyy (Or.inr hKa) hEu
        (Or.inl ⟨rfl, rfl⟩) (Or.inr ⟨rfl, rfl⟩) (by omega) hXca
    · -- the square digit is `a` itself (the package's high window)
      have hs6 : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) ^ 6 - (tA / 4) ^ 2 := by sorry
      exact skel_hit hP hP2 hae hae hAo hAo ham ham hRA htA hs6 (by simp) (Or.inr hKa) hEu
        (Or.inl ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩) (by omega) hWa
  · -- the cube digit is `c` (its low end, length `v`)
    subst hq
    have htC : |tC| = 4 ∨ |tC| = 12 := by
      rcases hsl with ⟨-, h1⟩ | ⟨-, h1⟩
      · left; rw [h1]; norm_num
      · right; rw [h1]; norm_num
    rcases Nat.lt_or_ge u v with huv | huv
    · -- the square digit is `c` itself (the package's low window)
      have hs6 : (P : ℤ) ∣ ((c / 2 : ℕ) : ℤ) ^ 6 - (tC / 4) ^ 2 := by sorry
      exact skel_hit hP hP2 hce hce hCo hCo hcm hcm hRC htC hs6 (by simp) (Or.inl hJc) hEv
        (Or.inr ⟨rfl, rfl⟩) (Or.inr ⟨rfl, rfl⟩) (by omega) hWc
    · -- the square digit is `a`, the longer end (M2, first part)
      have hs6 : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) ^ 6 - (tC / 4) ^ 2 := by sorry
      have hyy : (P : ℤ) ∣ ((a / 2 : ℕ) : ℤ) ^ 2 - ((c / 2 : ℕ) : ℤ) ^ 2 := by sorry
      exact skel_hit hP hP2 hce hae hCo hAo hcm ham hRC htC hs6 hyy (Or.inl hJc) hEv
        (Or.inr ⟨rfl, rfl⟩) (Or.inl ⟨rfl, rfl⟩) (by omega) hXac

/-- the type of `pair_final_skel` is the type of F2 `pair_final` -/
example : @pair_final_skel = @pair_final := rfl

end F12S.R11
