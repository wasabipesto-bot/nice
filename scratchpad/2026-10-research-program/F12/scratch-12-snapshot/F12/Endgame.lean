import F12.Cert

/-!
# The endgame: numerical lemmas at `b ≥ 2^24` and the core theorem (BLUEPRINT-F12 §3.7–3.8;
XII7 §3.3, §3.4, §3.6 with the constants of the blueprint)

`core`, `core_hi`, `core_lo` are proved here from the stated lemmas (which are `sorry`): the
compositions check that the statements fit.
-/

namespace F12

open Finset WeylTop

theorem TT_bounds {b : ℕ} (hb : BB ≤ b) : 20 * TT b + 50 ≤ b ∧ b ≤ 20 * TT b + 69 := by
  unfold BB at hb
  unfold TT
  omega

/-- (K3) the non-resonant mass: `4 b √m ≤ 0.393 T²` -/
theorem rho_bound {b : ℕ} (hb : BB ≤ b) :
    4 * (b : ℝ) * Real.sqrt ((b - 1 : ℕ) : ℝ) ≤ 393 / 1000 * (TT b : ℝ) ^ 2 := by
  sorry

/-- (K4) from the certificate to `κ₀ = 0.606` -/
theorem cert_kappa {b x : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x)
    (I J : Finset ℕ) (hI : TT b ≤ 2 * I.card) (hJ : TT b ≤ 2 * J.card) (α β : ℕ → ℕ)
    (hα : ∀ i ∈ I, ∀ i' ∈ I, α i = α i' → i = i') (hα' : ∀ i ∈ I, α i < b)
    (hβ : ∀ j ∈ J, ∀ j' ∈ J, β j = β j' → j = j') (hβ' : ∀ j ∈ J, β j < b)
    (A : ℤ) (Y : ℕ → ℕ → ℕ)
    (hY : ∀ i ∈ I, ∀ j ∈ J, Y i j < b ∧ (b : ℤ) ∣ (Y i j : ℤ) - (A + α i - β j))
    (k₀ : ℤ)
    (hne : ∀ i ∈ I, ∀ j ∈ J, ∀ k' < TT b, ∀ k'' < TT b, cubeDig b x (k₀ + k' - k'') ≠ Y i j) :
    606 / 1000 * (I.card * J.card * (TT b : ℝ) ^ 2)
      ≤ ‖∑ i ∈ I, ee ((α i : ℝ) / b)‖ * ‖∑ j ∈ J, ee ((β j : ℝ) / b)‖
          * ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2 := by
  sorry

/-- (K5, K6) the Dirichlet kernel away from the seven smallest residues (XII7 Lemma D and
conditions (C1), (C2), with `|τ| ≤ 7`) -/
theorem dirichlet_big {b x : ℕ} (hb : BB ≤ b)
    (hX : ∀ τ : ℤ, |τ| ≤ 7 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ) :
    ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
      ≤ 6 / 10 * (TT b : ℝ) ^ 2 := by
  sorry

/-- (K7) a half-sample of the progression `(l + i s) mod m` on the circle `ℝ/bℤ` when neither `s`
nor `2s` has a residue of absolute value `≤ 250` (XII7 Corollary V, condition (C3)) -/
theorem half_ap_bound {b : ℕ} (hb : BB ≤ b) (l s : ℕ) {I : Finset ℕ} (hI : I ⊆ range (TT b))
    (hI2 : TT b ≤ 2 * I.card)
    (h1 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (s : ℤ) - r)
    (h2 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ 2 * (s : ℤ) - r) :
    ‖∑ i ∈ I, ee ((((l + i * s) % (b - 1) : ℕ) : ℝ) / b)‖ ≤ 77 / 100 * I.card := by
  sorry

/-- (K8, XII7 Lemma Z in the form used) two small residues force `s ≡ 1` -/
theorem endgame_arith {m : ℕ} (hm : m.Prime) (hm' : 16777215 ≤ m) {s : ℕ} {X τ σ : ℤ} {h : ℕ}
    (hh : h = 1 ∨ h = 2) (hsX : (m : ℤ) ∣ (s : ℤ) ^ 3 - X ^ 2) (hX : ¬ (m : ℤ) ∣ X)
    (hτ : |τ| ≤ 7) (hτ' : (m : ℤ) ∣ X - τ) (hσ : |σ| ≤ 250) (hσ' : (m : ℤ) ∣ (h : ℤ) * s - σ) :
    (m : ℤ) ∣ (s : ℤ) - 1 := by
  sorry

/-- a digit `2 ≤ x ≤ m - 2` does not have `x² ≡ 1 (mod m)`, `m` prime -/
theorem sq_ne_one {m x : ℕ} (hm : m.Prime) (hx2 : 2 ≤ x) (hxm : x + 2 ≤ m) :
    ¬ (m : ℤ) ∣ ((x ^ 2 % m : ℕ) : ℤ) - 1 := by
  sorry

theorem sq_mod_pos {m x : ℕ} (hm : m.Prime) (hx1 : 1 ≤ x) (hxm : x < m) : 0 < x ^ 2 % m := by
  sorry

/-- `s = x² mod m` and `X = x³`: `s³ ≡ X²`, and `m ∤ X` -/
theorem res_facts {m x : ℕ} (hm : m.Prime) (hx : ¬ m ∣ x) :
    (m : ℤ) ∣ ((x ^ 2 % m : ℕ) : ℤ) ^ 3 - ((x : ℤ) ^ 3) ^ 2 ∧ ¬ (m : ℤ) ∣ (x : ℤ) ^ 3 := by
  sorry

/-- the progression is injective on a window of length `≤ m` -/
theorem ap_inj {m T s : ℕ} (hm : m.Prime) (hs : ¬ m ∣ s) (hT : T ≤ m) (l : ℕ) :
    ∀ i < T, ∀ i' < T, (l + i * s) % m = (l + i' * s) % m → i = i' := by
  sorry

/-- the square position `T + i - j` on the rectangle, without wrap -/
theorem ap_rect_ge {m T s l₀ i j : ℕ} (hm : 0 < m) (hj : j < T)
    (h : (0 + j * s) % m ≤ (l₀ + T * s + i * s) % m) :
    (((l₀ + (T + i - j) * s) % m : ℕ) : ℤ)
      = (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) := by
  sorry

/-- the square position `T + i - j` on the rectangle, with wrap -/
theorem ap_rect_lt {m T s l₀ i j : ℕ} (hm : 0 < m) (hj : j < T)
    (h : (l₀ + T * s + i * s) % m < (0 + j * s) % m) :
    (((l₀ + (T + i - j) * s) % m : ℕ) : ℤ)
      = (((l₀ + T * s + i * s) % m : ℕ) : ℤ) - (((0 + j * s) % m : ℕ) : ℤ) + (m : ℤ) := by
  sorry

theorem norm_sum_ee_le (I : Finset ℕ) (f : ℕ → ℝ) : ‖∑ i ∈ I, ee (f i)‖ ≤ (I.card : ℝ) := by
  calc ‖∑ i ∈ I, ee (f i)‖ ≤ ∑ i ∈ I, ‖ee (f i)‖ := norm_sum_le _ _
    _ = (I.card : ℝ) := by simp [norm_ee]

/-- **The core theorem.** Square digits `y p`, `1 ≤ p < 2T`, in arithmetic progression modulo `m`
with step `x² mod m`, and the cube digits of `x` on any window `k₀ + k' - k''`, `k', k'' < T`,
have a common value. -/
theorem core {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b)
    (A : ℤ) (l₀ : ℕ) (y : ℕ → ℕ) (k₀ : ℤ)
    (hy : ∀ p, 1 ≤ p → p < 2 * TT b → y p < b ∧
      (b : ℤ) ∣ (y p : ℤ) - (A + (((l₀ + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ))) :
    ∃ p k' k'', 1 ≤ p ∧ p < 2 * TT b ∧ k' < TT b ∧ k'' < TT b ∧
      cubeDig b x (k₀ + k' - k'') = y p := by
  by_contra hcon
  have hb' : 16777216 ≤ b := hb
  obtain ⟨hT1, hT2⟩ := TT_bounds hb
  have hm0 : 0 < b - 1 := by omega
  have hxm' : ¬ (b - 1) ∣ x := fun h => by
    have := Nat.le_of_dvd (by omega) h
    omega
  have hs0 : 0 < x ^ 2 % (b - 1) := sq_mod_pos hp (by omega) (by omega)
  have hslt : x ^ 2 % (b - 1) < b - 1 := Nat.mod_lt _ hm0
  have hsm : ¬ (b - 1) ∣ x ^ 2 % (b - 1) := fun h => by
    have := Nat.le_of_dvd hs0 h
    omega
  obtain ⟨I, J, hI, hJ, hI2, hJ2, halt⟩ := median_split (TT b)
    (fun i => (l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1))
    (fun j => (0 + j * (x ^ 2 % (b - 1))) % (b - 1))
  have hIT : ∀ i ∈ I, i < TT b := fun i hi => Finset.mem_range.1 (hI hi)
  have hJT : ∀ j ∈ J, j < TT b := fun j hj => Finset.mem_range.1 (hJ hj)
  -- the constant of the rectangle
  obtain ⟨A', hA'⟩ : ∃ A' : ℤ, ∀ i ∈ I, ∀ j ∈ J,
      (b : ℤ) ∣ (y (TT b + i - j) : ℤ) - (A'
        + (((l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ)
        - (((0 + j * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℤ)) := by
    rcases halt with h0 | h1
    · refine ⟨A, fun i hi j hj => ?_⟩
      have hjT := hJT j hj
      obtain ⟨z, hz⟩ := (hy (TT b + i - j) (by omega) (by have := hIT i hi; omega)).2
      rw [ap_rect_ge hm0 hjT (h0 i hi j hj)] at hz
      exact ⟨z, by rw [← hz]; ring⟩
    · refine ⟨A + ((b - 1 : ℕ) : ℤ), fun i hi j hj => ?_⟩
      have hjT := hJT j hj
      obtain ⟨z, hz⟩ := (hy (TT b + i - j) (by omega) (by have := hIT i hi; omega)).2
      rw [ap_rect_lt hm0 hjT (h1 i hi j hj)] at hz
      exact ⟨z, by rw [← hz]; ring⟩
  have hκ := cert_kappa hb hp hxm' I J hI2 hJ2
    (fun i => (l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1))
    (fun j => (0 + j * (x ^ 2 % (b - 1))) % (b - 1))
    (fun i hi i' hi' h => ap_inj hp hsm (by omega) _ i (hIT i hi) i' (hIT i' hi') h)
    (fun i _ => by have := Nat.mod_lt (l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) hm0; omega)
    (fun j hj j' hj' h => ap_inj hp hsm (by omega) _ j (hJT j hj) j' (hJT j' hj') h)
    (fun j _ => by have := Nat.mod_lt (0 + j * (x ^ 2 % (b - 1))) hm0; omega)
    A' (fun i j => y (TT b + i - j))
    (fun i hi j hj => ⟨(hy (TT b + i - j) (by have := hJT j hj; omega)
      (by have := hIT i hi; have := hJT j hj; omega)).1, hA' i hi j hj⟩)
    k₀
    (fun i hi j hj k' hk' k'' hk'' h => hcon ⟨TT b + i - j, k', k'', by have := hJT j hj; omega,
      by have := hIT i hi; have := hJT j hj; omega, hk', hk'', h⟩)
  -- sizes
  have hTpos : (0 : ℝ) < (TT b : ℝ) := by exact_mod_cast (by omega : 0 < TT b)
  have hIpos : (0 : ℝ) < (I.card : ℝ) := by exact_mod_cast (by omega : 0 < I.card)
  have hJpos : (0 : ℝ) < (J.card : ℝ) := by exact_mod_cast (by omega : 0 < J.card)
  have hpos : (0 : ℝ) < (I.card : ℝ) * J.card * (TT b : ℝ) ^ 2 := by positivity
  have hSI := norm_sum_ee_le I
    (fun i => (((l₀ + TT b * (x ^ 2 % (b - 1)) + i * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℝ) / b)
  have hSJ := norm_sum_ee_le J (fun j => (((0 + j * (x ^ 2 % (b - 1))) % (b - 1) : ℕ) : ℝ) / b)
  have hD : ‖∑ k ∈ range (TT b), ee ((k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))‖ ^ 2
      ≤ (TT b : ℝ) ^ 2 := by
    have h := norm_sum_ee_le (range (TT b)) (fun k => (k : ℝ) * ((x : ℝ) ^ 3 / ((b - 1 : ℕ) : ℝ)))
    rw [Finset.card_range] at h
    exact pow_le_pow_left₀ (norm_nonneg _) h 2
  -- the cube residue is small
  have hτ : ∃ τ : ℤ, |τ| ≤ 7 ∧ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ := by
    by_contra hno
    have hno' : ∀ τ : ℤ, |τ| ≤ 7 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ (x : ℤ) ^ 3 - τ :=
      fun τ hτ hdvd => hno ⟨τ, hτ, hdvd⟩
    have hbig := dirichlet_big hb hno'
    have h1 := mul_le_mul hSI hSJ (norm_nonneg _) hIpos.le
    have h2 := mul_le_mul h1 hbig (by positivity) (by positivity)
    beta_reduce at hκ h2
    nlinarith [hκ, h2, hpos]
  -- the square residue, or its double, is small
  have hσ : ∃ h : ℕ, (h = 1 ∨ h = 2) ∧ ∃ σ : ℤ, |σ| ≤ 250 ∧
      (((b - 1 : ℕ) : ℤ)) ∣ (h : ℤ) * ((x ^ 2 % (b - 1) : ℕ) : ℤ) - σ := by
    by_contra hno
    have h1 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ ((x ^ 2 % (b - 1) : ℕ) : ℤ) - r :=
      fun r hr hdvd => hno ⟨1, Or.inl rfl, r, hr, by simpa using hdvd⟩
    have h2 : ∀ r : ℤ, |r| ≤ 250 → ¬ (((b - 1 : ℕ) : ℤ)) ∣ 2 * ((x ^ 2 % (b - 1) : ℕ) : ℤ) - r :=
      fun r hr hdvd => hno ⟨2, Or.inr rfl, r, hr, by simpa using hdvd⟩
    have hPI := half_ap_bound hb (l₀ + TT b * (x ^ 2 % (b - 1))) (x ^ 2 % (b - 1)) hI hI2 h1 h2
    have hPJ := half_ap_bound hb 0 (x ^ 2 % (b - 1)) hJ hJ2 h1 h2
    have h3 := mul_le_mul hPI hPJ (norm_nonneg _) (by positivity)
    have h4 := mul_le_mul h3 hD (by positivity) (by positivity)
    beta_reduce at hκ h4
    nlinarith [hκ, h4, hpos]
  obtain ⟨τ, hτ1, hτ2⟩ := hτ
  obtain ⟨h, hh, σ, hσ1, hσ2⟩ := hσ
  obtain ⟨hsX, hX⟩ := res_facts hp hxm'
  exact sq_ne_one hp hx2 (by omega) (endgame_arith hp (by omega) hh hsX hX hτ1 hτ2 hσ1 hσ2)

/-- high end: a square digit `k_s + 1 ∈ [2, 2T]` and a cube digit `k_c + 1 ∈ [3, 2T + 1]` after the
point coincide -/
theorem core_hi {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ p k : ℕ, 1 ≤ p ∧ p < 2 * TT b ∧ 2 ≤ k ∧ k ≤ 2 * TT b ∧ sqHi b x p = cubeDig b x k := by
  have hb' : 16777216 ≤ b := hb
  have hs : 0 < x ^ 2 % (b - 1) := sq_mod_pos hp (by omega) (by omega)
  obtain ⟨p, k', k'', hp1, hp2, hk', hk'', h⟩ :=
    core hb hp hx2 hxm (-((x ^ 2 % (b - 1) : ℕ) : ℤ)) (x ^ 2 / (b - 1) + x ^ 2 % (b - 1))
      (fun p => sqHi b x p) ((TT b : ℤ) + 1)
      (fun p _ _ => ⟨sqHi_lt (by omega), sqHi_ap (by omega) (by omega) hs⟩)
  have h' : cubeDig b x ((TT b : ℤ) + 1 + k' - k'') = sqHi b x p := h
  have e : ((TT b + 1 + k' - k'' : ℕ) : ℤ) = (TT b : ℤ) + 1 + k' - k'' := by omega
  exact ⟨p, TT b + 1 + k' - k'', hp1, hp2, by omega, by omega, by rw [e, h']⟩

/-- low end: a square digit at position `i ∈ [2, 2T]` and a cube digit at position
`i' ∈ [3, 2T + 1]` coincide -/
theorem core_lo {b : ℕ} (hb : BB ≤ b) (hp : (b - 1).Prime) {x : ℕ} (hx2 : 2 ≤ x) (hxm : x + 3 ≤ b) :
    ∃ i i' : ℕ, 2 ≤ i ∧ i ≤ 2 * TT b ∧ 3 ≤ i' ∧ i' ≤ 2 * TT b + 1 ∧
      sqLo b x i = cubeDig b x (-(i' : ℤ) - 1) := by
  have hb' : 16777216 ≤ b := hb
  have hs : 0 < x ^ 2 % (b - 1) := sq_mod_pos hp (by omega) (by omega)
  obtain ⟨p, k', k'', hp1, hp2, hk', hk'', h⟩ :=
    core hb hp hx2 hxm (((x ^ 2 % (b - 1) : ℕ) : ℤ) + 1)
      (x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1)))
      (fun p => sqLo b x (p + 1)) (-(TT b : ℤ) - 3)
      (fun p _ _ => ⟨sqLo_lt (by omega), sqLo_ap (by omega) (by omega) hs⟩)
  have h' : cubeDig b x (-(TT b : ℤ) - 3 + k' - k'') = sqLo b x (p + 1) := h
  have e : -((TT b + 2 + k'' - k' : ℕ) : ℤ) - 1 = -(TT b : ℤ) - 3 + k' - k'' := by omega
  exact ⟨p + 1, TT b + 2 + k'' - k', by omega, by omega, by omega, by omega, by rw [e, h']⟩

end F12
