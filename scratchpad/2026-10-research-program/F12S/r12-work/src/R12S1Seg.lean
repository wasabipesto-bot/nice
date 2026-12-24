import R12Defs
import R8SMiddle
import F12S.Next.C0

/-!
# Round 12, leg L4: S1 `seg_x1` (ND §1 with XII8 §0 and Lemma 3: the segment of `X₁`)

The first middle segment `v + 4 ≤ k ≤ v + min(u, v) − 1` of the cube of `n = [a]^u[c]^v`, `a = 3A`, `c = 3C`:
* round 8's `mid_cube_digit`: the cube digit at `k` is `⌊b{Fmid k/m}⌋`, a digit of `n³`, so the labels are distinct
  for a nice `n` (`cinj`, by `Next.C0.word_inj`);
* round 8's `middle_runs`: the high square of `a` misses them (`disjoint`);
* `Window.high` with `KGe (m + 1) a E` from `Next.c12_0_holds` (`win`);
* `Fmid` is the phase (1) with `X = Σ_{f>v} Y_f = 3ac² − 2c³ = 27C²(3A − 2C)` (`s1_X_eq`, round 8's `pair_X_eq`
  restated), `η = −1`, `c₁ = Σ_{f>v} Y_f·(2 − f)`, divisible by 27 because every `Y_f` is (`s1_coeff_dvd`).
`m ∤ X` because `X` is odd and `m` even. Helpers carry the prefix `s1_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

local notation "PC" => Polynomial.C
local notation "PX" => (Polynomial.X : Polynomial ℤ)

/-- `X = Σ_{f>v} Y_f = 3ac² − 2c³` (round 8's `pair_X_eq`, restated here) -/
theorem s1_X_eq {a c u v : ℕ} (hw : 1 ≤ min u v) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), F12S.R8.S.cubeCoef a c u v f =
      3 * (a : ℤ) * (c : ℤ) ^ 2 - 2 * (c : ℤ) ^ 3 := by
  set w := min u v with hw'
  obtain ⟨p, hp⟩ : ∃ p, v = w + p := ⟨v - w, by omega⟩
  obtain ⟨q, hq⟩ : ∃ q, u = w + q := ⟨u - w, by omega⟩
  set Pz : Polynomial ℤ := (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)) ^ 3 with hPz
  set Plow : Polynomial ℤ := PC (-(c : ℤ) ^ 3) + PC (3 * (c : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ v with hPlow
  have hsplit : Pz = Plow + PX ^ (v + w) * F12S.R8.S.midG a c w p q :=
    F12S.R8.S.mid_poly_split (a : ℤ) (c : ℤ) hp hq
  have hcoefLow : ∀ f, f ≤ v → Pz.coeff f = Plow.coeff f := by
    intro f hf
    rw [hsplit, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul', if_neg (by omega), add_zero]
  have hbase : (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)).natDegree ≤ u + v := by
    refine (Polynomial.natDegree_sub_le _ _).trans (max_le ((Polynomial.natDegree_add_le _ _).trans
      (max_le (Polynomial.natDegree_C_mul_X_pow_le _ _) ((Polynomial.natDegree_C_mul_X_pow_le _ _).trans
        (by omega)))) (by simp))
  have hdeg : Pz.natDegree < 3 * (u + v) + 1 := by
    have h3 : Pz.natDegree ≤ 3 * (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v -
        PC (c : ℤ)).natDegree := Polynomial.natDegree_pow_le
    omega
  have hdegL : Plow.natDegree < v + 1 := by
    have : Plow.natDegree ≤ v := (Polynomial.natDegree_add_le _ _).trans
      (max_le (by simp) (Polynomial.natDegree_C_mul_X_pow_le _ _))
    omega
  have hS : (Finset.range (3 * (u + v) + 1)).filter (fun f => ¬ v < f) = Finset.range (v + 1) := by
    ext f; simp only [mem_filter, mem_range]; omega
  have e1 := Polynomial.eval_eq_sum_range' hdeg (1 : ℤ)
  have e2 := Polynomial.eval_eq_sum_range' hdegL (1 : ℤ)
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.range (3 * (u + v) + 1)) (fun f => v < f), hS] at e1
  have h0 : Pz.eval 1 = 0 := by
    simp only [hPz, Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_X, one_pow]
    ring
  have hL : Plow.eval 1 = -(c : ℤ) ^ 3 + 3 * (c : ℤ) ^ 2 * ((c : ℤ) - a) := by simp [hPlow]
  have hlow : ∑ f ∈ Finset.range (v + 1), Pz.coeff f * 1 ^ f = ∑ f ∈ Finset.range (v + 1), Plow.coeff f * 1 ^ f :=
    Finset.sum_congr rfl (fun f hf => by rw [hcoefLow f (by simp at hf; omega)])
  rw [hlow, ← e2, h0, hL] at e1
  have : ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), F12S.R8.S.cubeCoef a c u v f =
      ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), Pz.coeff f * 1 ^ f := by
    apply Finset.sum_congr rfl; intro f _; rw [one_pow, mul_one]; rfl
  rw [this]
  linarith

/-- all coefficients are multiples of `27` for `a = 3A`, `c = 3C` -/
theorem s1_coeff_dvd (A C u v f : ℕ) : (27 : ℤ) ∣ F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f := by
  have e : (PC (((3 * A : ℕ)) : ℤ) * PX ^ (u + v) + PC ((((3 * C : ℕ)) : ℤ) - ((3 * A : ℕ) : ℤ)) * PX ^ v -
      PC (((3 * C : ℕ)) : ℤ)) ^ 3 =
      PC 27 * (PC (A : ℤ) * PX ^ (u + v) + PC ((C : ℤ) - A) * PX ^ v - PC (C : ℤ)) ^ 3 := by
    push_cast
    simp only [map_mul, map_sub, map_ofNat]
    ring
  unfold F12S.R8.S.cubeCoef
  rw [e, Polynomial.coeff_C_mul]
  exact ⟨_, rfl⟩

/-- `Fmid` is quadratic in `k` with binomial coefficient `X` (round 8's `pair_Fmid_quad`, restated here) -/
theorem s1_quad (m a c u v : ℕ) (k : ℤ) :
    F12S.R8.S.Fmid m a c u v k =
      (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) : ℝ) *
          ((k : ℝ) * ((k : ℝ) - 1) / 2) +
        (-(((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) :
            ℝ) / m -
          ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
            (F12S.R8.S.cubeCoef a c u v f : ℝ) * ((f : ℝ) - 2)) * (k : ℝ) +
        ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) :
            ℝ) / (m : ℝ) ^ 2 +
          ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
              (f : ℤ) * F12S.R8.S.cubeCoef a c u v f) : ℤ) : ℝ) -
            (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), F12S.R8.S.cubeCoef a c u v f) : ℤ) :
              ℝ)) / m +
          ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
            (F12S.R8.S.cubeCoef a c u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2)) := by
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f) with hfs
  have hsum : ∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ) * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2) =
      (∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ)) * ((k : ℝ) * ((k : ℝ) - 1) / 2) -
        (∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ) * ((f : ℝ) - 2)) * (k : ℝ) +
        ∑ f ∈ fs, (F12S.R8.S.cubeCoef a c u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2) := by
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl; intro f _; ring
  simp only [F12S.R8.S.Fmid]
  rw [hsum]
  push_cast
  ring

/-- `Fmid` is the phase (1) with `X = 3ac² − 2c³`, `η = −1` and an integer `c₁` divisible by 27 -/
theorem s1_form (m A C u v : ℕ) (hw : 1 ≤ min u v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧ ∀ k : ℤ,
      Fq m (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀ k =
        F12S.R8.S.Fmid m (3 * A) (3 * C) u v k := by
  refine ⟨-∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
      F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f * ((f : ℤ) - 2),
    (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
        F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f) : ℤ) : ℝ) / (m : ℝ) ^ 2 +
      ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
          (f : ℤ) * F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f) : ℤ) : ℝ) -
        (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
          F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f) : ℤ) : ℝ)) / m +
      ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
        (F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2),
    dvd_neg.mpr (Finset.dvd_sum (fun f _ => Dvd.dvd.mul_right (s1_coeff_dvd A C u v f) _)), fun k => ?_⟩
  rw [s1_quad, s1_X_eq hw]
  unfold Fq
  push_cast
  ring

/-- S1 `seg_x1` (the segment of `X₁ = 3ac² − 2c³ = 27C²(3A − 2C)` at the positions `v + 4 … v + min(u, v) − 1`,
with the high square window of `a = 3A` (`Next.c12_0_holds` and `Lumen.Address.high` for `win`); from round 8's
`mid_cube_digit`, `middle_runs`, the niceness of the word for the cube–cube distinctness, and the binomial
rewriting of `Fmid` into (1): `η = −1`, `27 | c₁`) -/
theorem seg_x1 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1
        (Fq (9 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1) := by
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi58
  have hM16 : 16000000 ≤ 9 * 2 ^ i := by norm_num at h2i; omega
  have hM2 : (2 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    exact ⟨9 * 2 ^ j, by push_cast; ring⟩
  generalize hM : 9 * 2 ^ i = m at hM16 hM2 hAm hCm hd hN hEu hEv ⊢
  have hE8 : 8 ≤ E39 m := by unfold E39 cdiv; omega
  have hA1 : 1 ≤ A := by obtain ⟨r, hr⟩ := hA; omega
  have hC1 : 1 ≤ C := by obtain ⟨r, hr⟩ := hC; omega
  have hw : 1 ≤ min u v := by have := le_min (le_trans hE8 hEu) (le_trans hE8 hEv); omega
  obtain ⟨c₁, c₀, h27, hF⟩ := s1_form m A C u v hw
  refine ⟨c₁, c₀, h27, ?_⟩
  rw [show Fq m (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀ =
    F12S.R8.S.Fmid m (3 * A) (3 * C) u v from funext hF]
  -- `m ∤ X`
  have hXo : Odd (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) := by
    obtain ⟨a', rfl⟩ := hA
    obtain ⟨c', rfl⟩ := hC
    have hA' : Odd ((2 * a' + 1 : ℕ) : ℤ) := ⟨a', by push_cast; ring⟩
    have hC' : Odd ((2 * c' + 1 : ℕ) : ℤ) := ⟨c', by push_cast; ring⟩
    exact ((show Odd (27 : ℤ) from ⟨13, by norm_num⟩).mul hC'.pow).mul
      (((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul hA').sub_even (even_two_mul _))
  have hX : ¬ (m : ℤ) ∣ ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
      F12S.R8.S.cubeCoef (3 * A) (3 * C) u v f := by
    rw [s1_X_eq hw]
    intro hdv
    have h2 : (2 : ℤ) ∣ 27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ)) := by
      have := dvd_trans hM2 hdv
      rw [show 3 * ((3 * A : ℕ) : ℤ) * ((3 * C : ℕ) : ℤ) ^ 2 - 2 * ((3 * C : ℕ) : ℤ) ^ 3 =
        27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ)) by push_cast; ring] at this
      exact this
    exact (Int.not_even_iff_odd.mpr hXo) (even_iff_two_dvd.mpr h2)
  have hac : 3 * A ≠ 3 * C := by omega
  -- `KGe (m + 1) (3A) E`
  obtain ⟨-, -, hK⟩ := Next.c12_0_holds (m + 1) n u v (3 * A) (3 * C) (by omega) (by omega) (by omega) hac
    (by omega) (by omega) (by omega) hd hN
  have hKE : KGe (m + 1) (3 * A) (E39 m) := by
    rcases hK with h | ⟨u', hu', hu'', hok⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨u', by omega, hu'', hok⟩
  refine ⟨F12S.R8.S.middle_runs hM16 hd hN hac (by omega) hAm (by omega) hCm hE8 hEu hEv hX,
    ⟨2, (E39 m : ℤ) - 5, Lumen.Address.high (by omega) (by omega) hAm hE8 hKE⟩, ?_⟩
  -- the cube labels are digits of `n³`
  intro k k' hk1 hk2 hk1' hk2' heq
  obtain ⟨kn, rfl⟩ : ∃ kn : ℕ, k = kn := ⟨k.toNat, by omega⟩
  obtain ⟨kn', rfl⟩ : ∃ kn' : ℕ, k' = kn' := ⟨k'.toNat, by omega⟩
  have e1 := F12S.R8.S.mid_cube_digit (by omega) hd (by omega) hAm (by omega) hCm
    (show v + 4 ≤ kn by omega) (show kn + 1 ≤ v + min u v by omega) hX
  have e2 := F12S.R8.S.mid_cube_digit (by omega) hd (by omega) hAm (by omega) hCm
    (show v + 4 ≤ kn' by omega) (show kn' + 1 ≤ v + min u v by omega) hX
  rw [e1, e2] at heq
  have hlen : Niceness.len (m + 1) n = u + v := by
    unfold Niceness.len; rw [hd, List.length_append, List.length_replicate, List.length_replicate]; omega
  have h1 : (m + 1) ^ (u + v - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change u + v - 1 < Niceness.len (m + 1) n
    omega
  have a3 := PropV.len_cu_ge (by omega) (by omega : 1 ≤ u + v) h1
  obtain ⟨-, i33, -⟩ := Next.C0.word_inj (by omega : 2 ≤ m + 1) hN
  have := i33 kn kn' (by omega) (by omega) (by exact_mod_cast heq)
  rw [this]

end F12S.R12
