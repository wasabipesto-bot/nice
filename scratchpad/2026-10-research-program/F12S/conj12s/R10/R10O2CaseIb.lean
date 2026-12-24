import R10O1Class

/-!
# Round 10, leg L13, part b: separation, `U(jP)` and the `F` sums for O2 (`R10O2CaseIb`)

Text: four-bridge (FB) §§2, 4. In case I (`qX = 2PA + τ`, `X = x³`):
* `o2_sep`: for `1 ≤ j ≤ 7`, `j ≠ 4`, `|i| ≤ 5`, no `ν ≡ (i − jP)x² (mod 4P)` has `q²|ν|³ + 5³·121² < P`
  (`q²ν³ ≡ i³τ² (mod P)` becomes an equality, then `ν ≡ i (mod 4)` by residues mod 16, but `ν ≡ i − jP (mod 4)`);
* `o2_U_big`: `|U(jP)| ≤ .708` for `j ≠ 4` (XII5 Lemma 8 (i), `r ∈ {2, 4}`);
* `o2_U_tiny`: `|U(jP)| ≤ 10⁻⁶` when `j = 4`, or `q ≥ 3` and `q ∤ j` (`θ ≥ .07`, Lemma 8 (iii));
* `o2_Fsum1`: `Σ_{j ∈ ±{1,2,3,5,6,7}} W(jP/b) ≤ 3.01`; `o2_Fsum3`: `Σ_{j ∈ ±{3,5,6,7}} W(jP/b) ≤ 1.23`.
Helpers of D's `R10O1Class` (L12, DONE) are imported, not copied.
-/

namespace F12S.R10

open Real Finset F12S WeylTop

/-! ## 1. Separation -/

lemma o2_oddsq16 (q : ℤ) (hq : q % 2 = 1) : q ^ 2 % 16 = 1 ∨ q ^ 2 % 16 = 9 := by
  have h : q ^ 2 % 16 = (q % 16) ^ 2 % 16 := ((Int.mod_modEq q 16).pow 2).symm
  have h0 : 0 ≤ q % 16 := Int.emod_nonneg _ (by norm_num)
  have h1 : q % 16 < 16 := Int.emod_lt_of_pos _ (by norm_num)
  have hodd : (q % 16) % 2 = 1 := by omega
  rw [h]
  generalize q % 16 = r at h0 h1 hodd ⊢
  interval_cases r <;> first | omega | norm_num

lemma o2_tab : ∀ a : Fin 16, ∀ k : Fin 11, ∀ B ∈ ({1, 9} : Finset ℤ), ∀ C ∈ ({1, 9} : Finset ℤ),
    B * ((a : ℕ) : ℤ) ^ 3 % 16 = (((k : ℕ) : ℤ) - 5) ^ 3 * C % 16 → ((k : ℕ) : ℤ) - 5 ≠ 0 →
      (((a : ℕ) : ℤ) - (((k : ℕ) : ℤ) - 5)) % 4 = 0 := by
  decide +kernel

lemma o2_mod4 (i ν q τ : ℤ) (hi : |i| ≤ 5) (hq : q % 2 = 1) (hτ : τ % 2 = 1)
    (h : q ^ 2 * ν ^ 3 = i ^ 3 * τ ^ 2) : (ν - i) % 4 = 0 := by
  by_cases hi0 : i = 0
  · subst hi0
    have hq0 : q ≠ 0 := by omega
    have h' : q ^ 2 * ν ^ 3 = 0 := by rw [h]; ring
    have hν : ν ^ 3 = 0 := (mul_eq_zero.mp h').resolve_left (pow_ne_zero 2 hq0)
    have := (pow_eq_zero_iff (n := 3) (by norm_num)).mp hν
    subst this; norm_num
  · obtain ⟨hl, hu⟩ := abs_le.mp hi
    have hB := o2_oddsq16 q hq
    have hC := o2_oddsq16 τ hτ
    have hmod : q ^ 2 % 16 * (ν % 16) ^ 3 % 16 = i ^ 3 * (τ ^ 2 % 16) % 16 := by
      have e1 : q ^ 2 % 16 * (ν % 16) ^ 3 ≡ q ^ 2 * ν ^ 3 [ZMOD 16] :=
        (Int.mod_modEq _ _).mul ((Int.mod_modEq _ _).pow 3)
      have e2 : i ^ 3 * (τ ^ 2 % 16) ≡ i ^ 3 * τ ^ 2 [ZMOD 16] := (Int.ModEq.refl _).mul (Int.mod_modEq _ _)
      rw [h] at e1
      exact e1.trans e2.symm
    have h0 : 0 ≤ ν % 16 := Int.emod_nonneg _ (by norm_num)
    have h1 : ν % 16 < 16 := Int.emod_lt_of_pos _ (by norm_num)
    have hB' : q ^ 2 % 16 ∈ ({1, 9} : Finset ℤ) := by
      rcases hB with hB | hB <;> rw [hB] <;> decide
    have hC' : τ ^ 2 % 16 ∈ ({1, 9} : Finset ℤ) := by
      rcases hC with hC | hC <;> rw [hC] <;> decide
    have ht := o2_tab ⟨(ν % 16).toNat, by omega⟩ ⟨(i + 5).toNat, by omega⟩ _ hB' _ hC'
    simp only [Fin.val_mk] at ht
    rw [Int.toNat_of_nonneg h0, Int.toNat_of_nonneg (by omega : 0 ≤ i + 5), add_sub_cancel_right] at ht
    have := ht hmod hi0
    omega

/-- FB §4: no `ν ≡ (i − jP)x² (mod 4P)` is small -/
lemma o2_sep {P x : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hod : ¬ Even x) {q : ℕ} {A τ : ℤ}
    (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hτ : Odd τ) (hτ1 : |τ| ≤ 121)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ) (j : ℤ) (hj1 : 1 ≤ j) (hj7 : j ≤ 7) (hj4 : j ≠ 4)
    (i : ℤ) (hi : |i| ≤ 5) (ν : ℤ) (hν : ν ≡ (i - j * P) * (x : ℤ) ^ 2 [ZMOD (4 * P)])
    (hsmall : (q : ℤ) ^ 2 * |ν| ^ 3 + 125 * 14641 < P) : False := by
  have hνP : ν ≡ i * (x : ℤ) ^ 2 [ZMOD P] :=
    (Int.ModEq.of_mul_left 4 hν).trans (Int.modEq_iff_dvd.mpr ⟨j * (x : ℤ) ^ 2, by ring⟩)
  have h3 : (q : ℤ) * (x : ℤ) ^ 3 ≡ τ [ZMOD P] := by
    rw [hrel]; exact Int.modEq_iff_dvd.mpr ⟨-2 * A, by ring⟩
  have key : (q : ℤ) ^ 2 * ν ^ 3 ≡ i ^ 3 * τ ^ 2 [ZMOD P] := by
    have h1 : (q : ℤ) ^ 2 * ν ^ 3 ≡ (q : ℤ) ^ 2 * (i * (x : ℤ) ^ 2) ^ 3 [ZMOD P] := (hνP.pow 3).mul_left _
    rw [show (q : ℤ) ^ 2 * (i * (x : ℤ) ^ 2) ^ 3 = i ^ 3 * ((q : ℤ) * (x : ℤ) ^ 3) ^ 2 by ring] at h1
    exact h1.trans ((h3.pow 2).mul_left _)
  have heq : (q : ℤ) ^ 2 * ν ^ 3 = i ^ 3 * τ ^ 2 := by
    have hd := Int.modEq_iff_dvd.mp key
    have hi3 : |i| ^ 3 ≤ 125 := by
      calc |i| ^ 3 ≤ 5 ^ 3 := pow_le_pow_left₀ (abs_nonneg i) hi 3
        _ = 125 := by norm_num
    have hτ2 : |τ| ^ 2 ≤ 14641 := by
      calc |τ| ^ 2 ≤ 121 ^ 2 := pow_le_pow_left₀ (abs_nonneg τ) hτ1 2
        _ = 14641 := by norm_num
    have hb : |i ^ 3 * τ ^ 2 - (q : ℤ) ^ 2 * ν ^ 3| < P := by
      calc |i ^ 3 * τ ^ 2 - (q : ℤ) ^ 2 * ν ^ 3| ≤ |i ^ 3 * τ ^ 2| + |(q : ℤ) ^ 2 * ν ^ 3| := abs_sub _ _
        _ = |i| ^ 3 * |τ| ^ 2 + (q : ℤ) ^ 2 * |ν| ^ 3 := by
            rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_pow, abs_pow, abs_of_nonneg (by positivity : (0 : ℤ) ≤ q)]
        _ ≤ 125 * 14641 + (q : ℤ) ^ 2 * |ν| ^ 3 := by
            have := mul_le_mul hi3 hτ2 (by positivity) (by norm_num)
            linarith
        _ < P := by linarith
    have := Int.eq_zero_of_abs_lt_dvd hd hb
    linarith
  have hqo : (q : ℤ) % 2 = 1 := by rcases hq with h | h | h | h <;> subst h <;> norm_num
  have hτo : τ % 2 = 1 := Int.odd_iff.mp hτ
  have h4 := o2_mod4 i ν q τ hi hqo hτo heq
  have hxo : (x : ℤ) % 2 = 1 := by
    have : Odd x := Nat.not_even_iff_odd.mp hod
    exact_mod_cast Nat.odd_iff.mp this
  have hx4 : (x : ℤ) ^ 2 ≡ 1 [ZMOD 4] := by
    obtain ⟨k, hk⟩ : ∃ k, (x : ℤ) = 2 * k + 1 := ⟨(x : ℤ) / 2, by omega⟩
    rw [hk]
    exact Int.modEq_iff_dvd.mpr ⟨-(k ^ 2 + k), by ring⟩
  have hν4 : ν ≡ i - j * P [ZMOD 4] := by
    have := (Int.ModEq.of_mul_right P hν).trans ((Int.ModEq.refl (i - j * P)).mul hx4)
    rwa [mul_one] at this
  have hPo : (P : ℤ) % 2 = 1 := by
    have h2 : P ≠ 2 := by omega
    have := hP.eq_one_or_self_of_dvd 2
    have : P % 2 = 1 := Nat.odd_iff.mp (hP.odd_of_ne_two h2)
    exact_mod_cast this
  unfold Int.ModEq at hν4
  interval_cases j <;> omega

/-! ## 2. `U(jP)` from XII5 Lemma 8 -/

lemma o2_cop (x : ℕ) (hod : ¬ Even x) (j : ℕ) : Nat.gcd (4 / Nat.gcd 4 j) (x ^ 3) = 1 := by
  have h2 : Nat.Coprime 2 (x ^ 3) := Nat.coprime_two_left.mpr (Odd.pow (Nat.not_even_iff_odd.mp hod))
  have h4 : Nat.Coprime 4 (x ^ 3) := by
    have := Nat.Coprime.pow_left 2 h2
    simpa using this
  exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 4 j)) h4

lemma o2_U_jP {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T) (k₀ : ℤ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj7 : j ≤ 7) :
    ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤
        (1 + ((4 / Nat.gcd 4 j : ℕ) : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √((4 / Nat.gcd 4 j : ℕ) : ℝ) ∧
    (0 < |((j / Nat.gcd 4 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
        (if (4 / Nat.gcd 4 j) % 2 = 0 then 1 / 2 else 0 : ℝ) -
        round (((j / Nat.gcd 4 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
        (if (4 / Nat.gcd 4 j) % 2 = 0 then 1 / 2 else 0 : ℝ))| →
      ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ ((4 / Nat.gcd 4 j : ℕ) : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 *
        Real.sin (π * |((j / Nat.gcd 4 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
        (if (4 / Nat.gcd 4 j) % 2 = 0 then 1 / 2 else 0 : ℝ) -
        round (((j / Nat.gcd 4 j : ℕ) : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
        (if (4 / Nat.gcd 4 j) % 2 = 0 then 1 / 2 else 0 : ℝ))|) ^ 2)) := by
  have hP0 := hP.pos
  have hg : Nat.gcd (4 * P) (j * P) = Nat.gcd 4 j * P := Nat.gcd_mul_right 4 P j
  have hℓ : 4 * P / Nat.gcd (4 * P) (j * P) = 4 / Nat.gcd 4 j := by rw [hg, Nat.mul_div_mul_right _ _ hP0]
  have hp : j * P / Nat.gcd (4 * P) (j * P) = j / Nat.gcd 4 j := by rw [hg, Nat.mul_div_mul_right _ _ hP0]
  have he : Nat.gcd (4 * P / Nat.gcd (4 * P) (j * P)) (x ^ 3) = 1 := by rw [hℓ]; exact o2_cop x hod j
  have hr : 4 * P / Nat.gcd (4 * P) (j * P) / Nat.gcd (4 * P / Nat.gcd (4 * P) (j * P)) (x ^ 3) =
      4 / Nat.gcd 4 j := by rw [he, Nat.div_one, hℓ]
  have hh1 : 1 ≤ j * P := Nat.one_le_iff_ne_zero.mpr (by positivity)
  have hh2 : j * P ≤ 2 * (4 * P) - 1 := by
    have : j * P ≤ 7 * P := Nat.mul_le_mul_right P hj7
    omega
  obtain ⟨L1, -, -, -⟩ := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hh1 hh2
  refine ⟨?_, ?_⟩
  · rw [hr] at L1; exact L1
  · intro hθ
    exact o1_L3 (m := 4 * P) (by omega) hx1 hT k₀ hh1 hh2 (p := j / Nat.gcd 4 j) (e₀ := 1)
      (r := 4 / Nat.gcd 4 j) hp.symm he.symm (by rw [Nat.div_one, hℓ]) hθ

lemma o2_jfacts (j : ℕ) (hj1 : 1 ≤ j) (hj7 : j ≤ 7) :
    1 ≤ 4 / Nat.gcd 4 j ∧ 4 / Nat.gcd 4 j ≤ 4 ∧ (j ≠ 4 → (4 / Nat.gcd 4 j = 2 ∨ 4 / Nat.gcd 4 j = 4)) ∧
    (j = 4 → 4 / Nat.gcd 4 j = 1 ∧ j / Nat.gcd 4 j = 1) ∧ j / Nat.gcd 4 j ∣ j ∧ j / Nat.gcd 4 j ≤ 7 := by
  interval_cases j <;> decide

lemma o2_U_big {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 100000 ≤ T) (k₀ : ℤ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj7 : j ≤ 7) (hj4 : j ≠ 4) :
    ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ 708 / 1000 := by
  obtain ⟨L1, -⟩ := o2_U_jP (T := T) hP hx1 hod (by omega) k₀ j hj1 hj7
  obtain ⟨-, -, h24, -⟩ := o2_jfacts j hj1 hj7
  have hTr : (100000 : ℝ) ≤ T := by exact_mod_cast hT
  have hT2 : (10000000000 : ℝ) ≤ (T : ℝ) ^ 2 := by nlinarith
  refine L1.trans ?_
  rcases h24 hj4 with h | h <;> rw [h]
  · have hs : (14142 / 10000 : ℝ) ≤ √((2 : ℕ) : ℝ) := by
      rw [show (14142 / 10000 : ℝ) = √((14142 / 10000) ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt (by norm_num)
    rw [div_le_iff₀ (by positivity)]
    have : ((2 : ℕ) : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2) ≤ 1 / 10000000000 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; push_cast; nlinarith
    nlinarith
  · have hs : √((4 : ℕ) : ℝ) = 2 := by
      rw [show ((4 : ℕ) : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [hs, div_le_iff₀ (by norm_num)]
    have : ((4 : ℕ) : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2) ≤ 1 / 1000000000 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; push_cast; nlinarith
    linarith

/-- `|V − round V| ≥ .07` for `V = K/(2q) + δ`, `K ∉ 2qℤ`, `|δ| ≤ 1/1000` -/
lemma o2_dist (K : ℤ) (q : ℕ) (hq1 : 1 ≤ q) (hq7 : q ≤ 7) (δ V : ℝ) (hV : V = K / (2 * q) + δ)
    (hδ : |δ| ≤ 1 / 1000) (hK : ∀ N : ℤ, K ≠ 2 * q * N) : 7 / 100 ≤ |V - round V| := by
  set N := round V
  have hne : K - 2 * q * N ≠ 0 := fun h => hK N (by linarith)
  have h1 : (1 : ℝ) ≤ |((K - 2 * q * N : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs hne
  have hq : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hq7' : (q : ℝ) ≤ 7 := by exact_mod_cast hq7
  have e : V - N = ((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ := by
    rw [hV]; push_cast; field_simp; ring
  rw [e]
  have h2 : 1 / (2 * q) ≤ |((K - 2 * q * N : ℤ) : ℝ) / (2 * q)| := by
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 * q)]
    exact div_le_div_of_nonneg_right h1 (by positivity)
  have h3 : (1 : ℝ) / 14 ≤ 1 / (2 * q) := by
    rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
  have h4 : |((K - 2 * q * N : ℤ) : ℝ) / (2 * q)| ≤ |((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ| + |δ| := by
    calc |((K - 2 * q * N : ℤ) : ℝ) / (2 * q)| = |(((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ) + (-δ)| := by
          ring_nf
      _ ≤ |((K - 2 * q * N : ℤ) : ℝ) / (2 * q) + δ| + |-δ| := abs_add_le _ _
      _ = _ := by rw [abs_neg]
  linarith

/-- `|U(jP)| ≤ 10⁻⁶` at `j = 4`, and at `q ∤ j` for `q ≥ 3` (FB §2: `θ ≥ .07`) -/
lemma o2_U_tiny {P x T q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x)
    (hod : ¬ Even x) (hT : 100000 ≤ T) (k₀ : ℤ) (hq : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7) (hA : Odd A)
    (hco : Int.gcd A q = 1) (hτ1 : |τ| ≤ 121) (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 2 * P * A + τ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj7 : j ≤ 7) (hact : j = 4 ∨ (q ≠ 1 ∧ ¬ q ∣ j)) :
    ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ 1 / 1000000 := by
  obtain ⟨-, L3⟩ := o2_U_jP (T := T) hP hx1 hod (by omega) k₀ j hj1 hj7
  obtain ⟨hr1, hr4, h24, h4, hpj, hp7⟩ := o2_jfacts j hj1 hj7
  set r := 4 / Nat.gcd 4 j with hrdef
  set p := j / Nat.gcd 4 j with hpdef
  have hq1 : 1 ≤ q := by omega
  have hq7 : q ≤ 7 := by omega
  have hqR : (0 : ℝ) < q := by exact_mod_cast (show 0 < q by omega)
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hX : (x : ℝ) ^ 3 = (2 * P * A + τ) / q := by
    have := congrArg (fun z : ℤ => (z : ℝ)) hrel
    push_cast at this
    field_simp
    linarith
  have hτR : |(τ : ℝ)| ≤ 121 := by exact_mod_cast hτ1
  have hpR : (p : ℝ) ≤ 7 := by exact_mod_cast hp7
  have hδ : ∀ c : ℝ, 0 ≤ c → c ≤ 7 → |c * τ / (4 * P * q)| ≤ 1 / 1000 := by
    intro c hc0 hc7
    rw [abs_div, abs_mul, abs_of_nonneg hc0, abs_of_pos (by positivity : (0 : ℝ) < 4 * P * q),
      div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 1 ≤ (q : ℝ) := by exact_mod_cast hq1
    nlinarith [abs_nonneg (τ : ℝ)]
  -- the lower bound on `θ`
  have hθ : 7 / 100 ≤ |(p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
      (if r % 2 = 0 then 1 / 2 else 0 : ℝ) -
      round ((p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))| := by
    by_cases hj : j = 4
    · obtain ⟨hr, hp⟩ := h4 hj
      rw [hr, hp]
      refine o2_dist A q hq1 hq7 ((1 : ℝ) * τ / (4 * P * q)) _ ?_ (hδ 1 (by norm_num) (by norm_num)) ?_
      · rw [if_neg (by norm_num), hX]; push_cast; field_simp; ring
      · intro N hN
        have h2 : (2 : ℤ) ∣ A := ⟨q * N, by rw [hN]; ring⟩
        exact (Int.not_even_iff_odd.mpr hA) (even_iff_two_dvd.mpr h2)
    · obtain ⟨hq1', hqj⟩ := hact.resolve_left hj
      have hj4 : j ≠ 4 := hj
      have hre : r % 2 = 0 := by rcases h24 hj4 with h | h <;> rw [h]
      rw [if_pos hre]
      refine o2_dist (p * A + q) q hq1 hq7 ((p : ℝ) * τ / (4 * P * q)) _ ?_ (hδ p (by positivity) hpR) ?_
      · rw [hX]; push_cast; field_simp; ring
      · intro N hN
        have hqp : (q : ℤ) ∣ p * A := ⟨2 * N - 1, by linarith⟩
        have hqprime : Nat.Prime q := by
          rcases hq with h | h | h | h
          · exact absurd h hq1'
          all_goals (subst h; norm_num)
        have hcop : IsCoprime (q : ℤ) A := by
          rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_comm]; exact_mod_cast hco
        have hqp' : (q : ℤ) ∣ p := hcop.dvd_of_dvd_mul_right hqp
        have : q ∣ p := Int.natCast_dvd_natCast.mp hqp'
        exact hqj (this.trans hpj)
  have hθ1 := abs_sub_round ((p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
      (if r % 2 = 0 then 1 / 2 else 0 : ℝ))
  set θ := |(p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) +
      (if r % 2 = 0 then 1 / 2 else 0 : ℝ) -
      round ((p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) + (if r % 2 = 0 then 1 / 2 else 0 : ℝ))|
    with hθdef
  have hU := L3 (by linarith)
  have hs : 14 / 100 ≤ Real.sin (π * θ) := by
    have := Real.mul_le_sin (x := π * θ) (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    have e : 2 / π * (π * θ) = 2 * θ := by field_simp
    linarith
  have hrr : ((r : ℕ) : ℝ) ^ (3 / 2 : ℝ) ≤ 16 := by
    have h1 : (1 : ℝ) ≤ r := by exact_mod_cast hr1
    have h4' : (r : ℝ) ≤ 4 := by exact_mod_cast hr4
    calc ((r : ℕ) : ℝ) ^ (3 / 2 : ℝ) ≤ ((r : ℕ) : ℝ) ^ (2 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le h1 (by norm_num)
      _ = ((r : ℕ) : ℝ) ^ 2 := by rw [Real.rpow_two]
      _ ≤ 16 := by nlinarith
  have hTr : (100000 : ℝ) ≤ T := by exact_mod_cast hT
  refine hU.trans ?_
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  have hs2 : (14 / 100 : ℝ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by norm_num) hs 2
  have hT2 : (10000000000 : ℝ) ≤ (T : ℝ) ^ 2 := by nlinarith
  nlinarith [mul_le_mul hT2 hs2 (by norm_num) (by positivity)]

/-! ## 3. The `F` sums over the active frequencies -/

lemma o2_c_bounds {P : ℕ} (hP4 : 4000000 ≤ P) :
    2499 / 10000 ≤ (P : ℝ) / (((4 * P : ℕ) : ℝ) + 1) ∧ 4 * ((P : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤ 1 := by
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hb : (0 : ℝ) < ((4 * P : ℕ) : ℝ) + 1 := by positivity
  constructor
  · rw [le_div_iff₀ hb]; push_cast; linarith
  · rw [← mul_div_assoc, div_le_one hb]; push_cast; linarith

lemma o2_Fsum1 {P : ℕ} (hP4 : 4000000 ≤ P) :
    ∑ j ∈ o1_J.filter (fun j => j ≠ 4 ∧ j ≠ -4), Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤
      301 / 100 := by
  have h := o1_Fsum hP4
  have e := Finset.sum_filter_add_sum_filter_not o1_J (fun j => j ≠ 4 ∧ j ≠ -4)
    (fun j : ℤ => Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)))
  have hset : o1_J.filter (fun j => ¬ (j ≠ 4 ∧ j ≠ -4)) = {-4, 4} := by decide
  rw [hset, Finset.sum_insert (by decide), Finset.sum_singleton] at e
  obtain ⟨hc0, hc1⟩ := o2_c_bounds hP4
  set c := (P : ℝ) / (((4 * P : ℕ) : ℝ) + 1) with hc
  have e4 : (((4 * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) = 4 * c := by rw [hc]; push_cast; ring
  have em4 : ((((-4) * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) = -(4 * c) := by rw [hc]; push_cast; ring
  rw [e4, em4, o1_F_even] at e
  have hF4 : 1 / 4 ≤ Fmin (4 * c) := by
    rw [o1_F_pos (by linarith) (by linarith)]
    have : 0 ≤ Real.sin (π * (4 * c)) :=
      Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    have : 0 ≤ Real.sin (π * (4 * c)) / π := div_nonneg this Real.pi_pos.le
    linarith
  linarith

def o2_J3 : Finset ℤ := {-7, -6, -5, -3, 3, 5, 6, 7}

lemma o2_Fsum3 {P : ℕ} (hP4 : 4000000 ≤ P) :
    ∑ j ∈ o2_J3, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) ≤ 123 / 100 := by
  obtain ⟨hc0, hc1⟩ := o2_c_bounds hP4
  set c := (P : ℝ) / (((4 * P : ℕ) : ℝ) + 1) with hc
  have e : ∀ j : ℤ, ((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1) = (j : ℝ) * c := by
    intro j; rw [hc]; push_cast; ring
  simp_rw [e]
  simp only [o2_J3]
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_singleton]
  simp only [Int.cast_neg, Int.cast_ofNat, neg_mul, o1_F_even]
  have hc0' : 0 ≤ c := by linarith
  rw [o1_Fk hc0' hc1 3 (by norm_num) (by norm_num), o1_Fk hc0' hc1 5 (by norm_num) (by norm_num),
    o1_Fk hc0' hc1 6 (by norm_num) (by norm_num), o1_Fk hc0' hc1 7 (by norm_num) (by norm_num)]
  have h35 := o1_pair c 3 5 (by norm_num) (by linarith)
  have hpi := Real.pi_pos
  have hpi4 := Real.pi_lt_d4
  have h7 : Real.sin (π * (7 * c)) ≤ 0 := by
    rw [show π * (7 * c) = π * (7 * c - 1) + π by ring, Real.sin_add_pi]
    have : 0 ≤ Real.sin (π * (7 * c - 1)) :=
      Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith) (by nlinarith)
    linarith
  have h6 : Real.sin (π * (6 * c)) ≤ -(98 / 100) := by
    rw [show π * (6 * c) = π * (6 * c - 1) + π by ring, Real.sin_add_pi]
    have := Real.mul_le_sin (x := π * (6 * c - 1)) (by nlinarith) (by nlinarith)
    have e2 : 2 / π * (π * (6 * c - 1)) = 2 * (6 * c - 1) := by field_simp
    linarith
  have h7' : Real.sin (π * (7 * c)) / π ≤ 0 := div_nonpos_of_nonpos_of_nonneg h7 hpi.le
  have h6' : Real.sin (π * (6 * c)) / π ≤ -(98 / 100) / (31416 / 10000) := by
    rw [div_le_div_iff₀ hpi (by norm_num)]; nlinarith
  linarith

end F12S.R10
