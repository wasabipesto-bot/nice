import R12Defs
import R11M2Cross
import F12S.Next.C0

/-!
# Round 12, leg L5: S2 `seg_x7` (ND §1 with XII8 §0 and Lemma 3: the segment of `X₇`, the top segment)

The segment `cut7 + 4 ≤ k ≤ 2L + v − 1` (`cut7 = max(2L, L + 2v)`, `L = u + v`) of the cube of `n = [a]^u[c]^v`,
`a = 3A`, `c = 3C`. Round 11's modules are DONE and imported (design Part 3.5):
* `R11M2Cross.l7_mid7` (from `R11M1Seg7.mid7_digit`): the cube digit at `k` is `⌊b{Fcut k/m}⌋`, a digit of `n³`
  at a position inside `n³`, so the labels are distinct for a nice `n` (`cinj`, by `Next.C0.word_inj`);
* `R11M2Cross.cross_windows`, fourth part: the high square window of `a` (length `u ≥ E`) misses them (`disjoint`);
* `Window.high` with `KGe (m + 1) a E` from `Next.c12_0_holds` (`win`);
* the rewriting into (1) is this leg's: `Fcut = Fq m X₇ c₁ (−1) c₀` with `X₇ = 3a²c − 2a³ = 27A²(3C − 2A)`
  (`R11M1Seg7.l5_expand7`), `c₁ = −Σ_{f>cut7} Y_f(f − 2)`, divisible by 27 because every `Y_f` is.
`m ∤ X₇` because `X₇` is odd and `m` even. Helpers carry the prefix `s2_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

local notation "PC" => Polynomial.C
local notation "PX" => (Polynomial.X : Polynomial ℤ)

/-- all coefficients are multiples of `27` for `a = 3A`, `c = 3C` -/
theorem s2_coeff_dvd (A C u v f : ℕ) : (27 : ℤ) ∣ F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f := by
  have e : (PC (((3 * A : ℕ)) : ℤ) * PX ^ (u + v) + PC ((((3 * C : ℕ)) : ℤ) - ((3 * A : ℕ) : ℤ)) * PX ^ v -
      PC (((3 * C : ℕ)) : ℤ)) ^ 3 =
      PC 27 * (PC (A : ℤ) * PX ^ (u + v) + PC ((C : ℤ) - A) * PX ^ v - PC (C : ℤ)) ^ 3 := by
    push_cast
    simp only [map_mul, map_sub, map_ofNat]
    ring
  unfold F12S.R8.S.cubeCoef
  rw [e, Polynomial.coeff_C_mul]
  exact ⟨_, rfl⟩

/-- `X₇ = Σ_{f>cut7} Y_f = 3a²c − 2a³` -/
theorem s2_X_eq (a c u v : ℕ) (hu : 1 ≤ u) (hv : 1 ≤ v) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => F12S.R11.cut7 u v < f), F12S.R8.S.cubeCoef a c u v f =
      3 * (a : ℤ) ^ 2 * (c : ℤ) - 2 * (a : ℤ) ^ 3 := by
  have h := F12S.R11.l5_expand7 a c u v hu hv (fun _ => 1)
  simp only [mul_one] at h
  rw [h]
  ring

/-- `Fcut` is quadratic in `k` with binomial coefficient `X` (any cut) -/
theorem s2_quad (m a c u v cut : ℕ) (k : ℤ) :
    F12S.R11.Fcut m a c u v cut k =
      (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) : ℝ) *
          ((k : ℝ) * ((k : ℝ) - 1) / 2) +
        (-(((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) :
            ℝ) / m -
          ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f),
            (F12S.R8.S.cubeCoef a c u v f : ℝ) * ((f : ℝ) - 2)) * (k : ℝ) +
        ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) :
            ℝ) / (m : ℝ) ^ 2 +
          ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f),
              (f : ℤ) * F12S.R8.S.cubeCoef a c u v f) : ℤ) : ℝ) -
            (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) :
              ℝ)) / m +
          ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f),
            (F12S.R8.S.cubeCoef a c u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2)) := by
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => cut < f) with hfs
  have hsum : ∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ) * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2) =
      (∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ)) * ((k : ℝ) * ((k : ℝ) - 1) / 2) -
        (∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ) * ((f : ℝ) - 2)) * (k : ℝ) +
        ∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2) := by
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl; intro f _; ring
  simp only [F12S.R11.Fcut]
  rw [hsum]
  push_cast
  ring

/-- `Fcut … cut7` is the phase (1) with `X = 27A²(3C − 2A)`, `η = −1` and an integer `c₁` divisible by 27 -/
theorem s2_form (m A C u v : ℕ) (hu : 1 ≤ u) (hv : 1 ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧ ∀ k : ℤ,
      Fq m (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀ k =
        F12S.R11.Fcut m (3 * A) (3 * C) u v (F12S.R11.cut7 u v) k := by
  refine ⟨-∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => F12S.R11.cut7 u v < f),
      F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f * ((f : ℤ) - 2),
    (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => F12S.R11.cut7 u v < f),
        F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f) : ℤ) : ℝ) / (m : ℝ) ^ 2 +
      ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => F12S.R11.cut7 u v < f),
          (f : ℤ) * F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f) : ℤ) : ℝ) -
        (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => F12S.R11.cut7 u v < f),
          F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f) : ℤ) : ℝ)) / m +
      ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => F12S.R11.cut7 u v < f),
        (F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2),
    dvd_neg.mpr (Finset.dvd_sum (fun f _ => Dvd.dvd.mul_right (s2_coeff_dvd A C u v f) _)), fun k => ?_⟩
  rw [s2_quad, s2_X_eq _ _ _ _ hu hv]
  unfold Fq
  push_cast
  ring

/-- S2 `seg_x7` (the segment of `X₇ = 3a²c − 2a³ = 27A²(3C − 2A)` at the positions
`max(2L, L + 2v) + 4 … 2L + v − 1`, `L = u + v`; XII8 Lemma 3 for the exponents above `max(2L, L + 2v)`:
round 11's `mid7_digit` and `cross_windows` if built, else on the model of round 8's `mid_cube_digit`) -/
theorem seg_x7 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1
        (Fq (9 * 2 ^ i) (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀)
        (((u + v + v + max u v : ℕ) : ℤ) + 4) (((2 * (u + v) + v : ℕ) : ℤ) - 1) := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hM16 : 16000000 ≤ 9 * 2 ^ i := by norm_num at h2i; omega
  have hM2 : (2 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    exact ⟨9 * 2 ^ j, by push_cast; ring⟩
  generalize hM : 9 * 2 ^ i = m at hM16 hM2 hAm hCm hd hN hEu hEv ⊢
  have hE8 : 8 ≤ E39 m := by unfold E39 cdiv; omega
  have hA1 : 1 ≤ A := by obtain ⟨r, hr⟩ := hA; omega
  have hC1 : 1 ≤ C := by obtain ⟨r, hr⟩ := hC; omega
  obtain ⟨c₁, c₀, h27, hF⟩ := s2_form m A C u v (by omega) (by omega)
  refine ⟨c₁, c₀, h27, ?_⟩
  rw [show Fq m (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀ =
    F12S.R11.Fcut m (3 * A) (3 * C) u v (F12S.R11.cut7 u v) from funext hF]
  -- `m ∤ X₇`
  have hXo : Odd (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) := by
    obtain ⟨a', rfl⟩ := hA
    obtain ⟨c', rfl⟩ := hC
    have hA' : Odd ((2 * a' + 1 : ℕ) : ℤ) := ⟨a', by push_cast; ring⟩
    have hC' : Odd ((2 * c' + 1 : ℕ) : ℤ) := ⟨c', by push_cast; ring⟩
    exact ((show Odd (27 : ℤ) from ⟨13, by norm_num⟩).mul hA'.pow).mul
      (((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul hC').sub_even (even_two_mul _))
  have hX : ¬ (m : ℤ) ∣ F12S.R11.X7 (3 * A) (3 * C) := by
    intro hdv
    have h2 : (2 : ℤ) ∣ 27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ)) := by
      have := dvd_trans hM2 hdv
      rw [show F12S.R11.X7 (3 * A) (3 * C) = 27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ)) by
        unfold F12S.R11.X7; push_cast; ring] at this
      exact this
    exact (Int.not_even_iff_odd.mpr hXo) (even_iff_two_dvd.mpr h2)
  have hac : 3 * A ≠ 3 * C := by omega
  have hu8 : 8 ≤ u := le_trans hE8 hEu
  have hv8 : 8 ≤ v := le_trans hE8 hEv
  -- `KGe (m + 1) (3A) E`
  obtain ⟨-, -, hK⟩ := Next.c12_0_holds (m + 1) n u v (3 * A) (3 * C) (by omega) (by omega) (by omega) hac
    (by omega) (by omega) (by omega) hd hN
  have hKE : KGe (m + 1) (3 * A) (E39 m) := by
    rcases hK with h | ⟨u', hu', hu'', hok⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨u', by omega, hu'', hok⟩
  have hcross := ((F12S.R11.cross_windows hM16 hd hN hac (by omega) hAm (by omega) hCm hu8 hv8).2.2.2 hX).1
  have h7 : F12S.R11.cut7 u v = u + v + v + max u v := rfl
  refine ⟨?_, ⟨2, (E39 m : ℤ) - 5, Lumen.Address.high (by omega) (by omega) hAm hE8 hKE⟩, ?_⟩
  · intro a k ha1 ha2 hk1 hk2
    exact hcross a k ha1 (by omega) (by rw [h7]; push_cast; omega) (by rw [h7]; push_cast; omega)
  -- the cube labels are digits of `n³`
  intro k k' hk1 hk2 hk1' hk2' heq
  obtain ⟨e1, l1⟩ := F12S.R11.l7_mid7 (by omega) hd (by omega) hAm (by omega) hCm hu8 hv8 hX k
    (by rw [h7]; push_cast at hk1 ⊢; omega) (by rw [h7]; push_cast at hk2 ⊢; omega)
  obtain ⟨e2, l2⟩ := F12S.R11.l7_mid7 (by omega) hd (by omega) hAm (by omega) hCm hu8 hv8 hX k'
    (by rw [h7]; push_cast at hk1' ⊢; omega) (by rw [h7]; push_cast at hk2' ⊢; omega)
  rw [e1, e2] at heq
  obtain ⟨-, i33, -⟩ := Next.C0.word_inj (by omega : 2 ≤ m + 1) hN
  have := i33 _ _ l1 l2 (by exact_mod_cast heq)
  have hk0 : 0 ≤ k := by push_cast at hk1; omega
  have hk0' : 0 ≤ k' := by push_cast at hk1'; omega
  omega

end F12S.R12
