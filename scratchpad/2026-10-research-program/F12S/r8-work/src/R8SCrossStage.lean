import R8SPair
import R8SCross
import R8SDefs2

/-!
# Round 8, leg S10: S7 `stage_cross` (heavy-seven §4 "Force the second seven") (`R8SCrossStage`)

If the long run (length `≥ m/10`) has a digit with `g = 7`, S6 bounds that run below `⌈.115m⌉`, so the other run is
at least `⌈.085m⌉` (C12.0's `u + v = ⌈b/5⌉`). The other digit's square window then gives `g ≤ 11`
(`Window.g_bound`). Since `m = 7·2^i`, `g ∈ {1, 4, 7}`. If `g ∈ {1, 4}`, compare that square (window `⌈.085m⌉`) with
the long digit's cube labels (window `⌈m/10⌉`, W1 `cross_runs`) along `k ≡ k₀ (mod 8)`. There the residue of
`F(k) − εx²/m` modulo `g` moves by `±392/m` per step (because `C(k + 8, 2) − C(k, 2) ≡ 0 (mod 4)` and `y³ = 7mA ± 49`).
A centre with a small lift exists (heavy-seven (2)), and T1 with row 5 gives the contradiction.

T1 and S6 are explicit hypotheses (rule 3): `hT1` has the form of builder A's announced `test_sep'`, `hS6` the
frozen S6 type.
-/

set_option linter.unusedVariables false

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness F12S.Next.C0

/-- `E85` and `E115` unfold to their `cdiv` (for the assembly) -/
theorem E85_eq (m : ℕ) : E85 m = cdiv (85 * m) 1000 := rfl
theorem E115_eq (m : ℕ) : E115 m = cdiv (115 * m) 1000 := rfl

/-- `gcd(y³, m) = 7` for a digit with `g = 7` -/
theorem cross_gcd_cube {i y : ℕ} (hi : 2 ≤ i) (hg : gN (7 * 2 ^ i) y = 7) :
    Int.gcd ((y : ℤ) ^ 3) ((7 * 2 ^ i : ℕ) : ℤ) = 7 := by
  obtain ⟨a7, ha7⟩ := pair_seven_dvd hg
  have hodd := pair_odd hi hg
  have ha7odd : Odd (a7 : ℤ) := by
    rcases Int.even_or_odd (a7 : ℤ) with h | h
    · exfalso
      obtain ⟨k, hk⟩ := h
      obtain ⟨l, hl⟩ := hodd
      have : (y : ℤ) = 2 * l + 1 := by exact_mod_cast hl
      have h2 : (y : ℤ) = 7 * a7 := by exact_mod_cast ha7
      omega
    · exact h
  have hw : Odd (49 * (a7 : ℤ) ^ 3) := (by decide : Odd (49 : ℤ)).mul (ha7odd.pow)
  have e1 : (y : ℤ) ^ 3 = 7 * (49 * (a7 : ℤ) ^ 3) := by
    have h2 : (y : ℤ) = 7 * a7 := by exact_mod_cast ha7
    rw [h2]; ring
  have hcop : Int.gcd (49 * (a7 : ℤ) ^ 3) (2 ^ i) = 1 :=
    Int.isCoprime_iff_gcd_eq_one.mp (pair_coprime_odd i hw).symm
  push_cast
  rw [e1, Int.gcd_mul_left, hcop]; rfl

/-- a square digit with `g ≤ 11`, `g ≠ 7`, `m = 7·2^i` has `g ∈ {1, 4}` -/
theorem cross_g_cases {i x : ℕ} (hi : 4 ≤ i) (h11 : gN (7 * 2 ^ i) x ≤ 11) (h7 : gN (7 * 2 ^ i) x ≠ 7) :
    gN (7 * 2 ^ i) x = 1 ∨ gN (7 * 2 ^ i) x = 4 := by
  have hdm : gN (7 * 2 ^ i) x ∣ 7 * 2 ^ i := Nat.gcd_dvd_left _ _
  have hdx : gN (7 * 2 ^ i) x ∣ x ^ 2 := Nat.gcd_dvd_right _ _
  have h16 : 16 ∣ 7 * 2 ^ i := by
    have : 16 ∣ 2 ^ i := by
      have := pow_dvd_pow 2 hi
      simpa using this
    exact Dvd.dvd.mul_left this 7
  obtain ⟨y, z, hy, hz, hyz⟩ := Nat.dvd_mul.mp hdm
  obtain ⟨f, hf, rfl⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hz
  have hf3 : f ≤ 3 := by
    by_contra h
    have : 2 ^ 4 ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) (by omega)
    have hy1 : 1 ≤ y := Nat.pos_of_dvd_of_pos hy (by norm_num)
    have : 2 ^ f ≤ y * 2 ^ f := Nat.le_mul_of_pos_left _ hy1
    omega
  rcases (Nat.dvd_prime Nat.prime_seven).mp hy with rfl | rfl
  · -- g = 2^f
    have hg : gN (7 * 2 ^ i) x = 2 ^ f := by rw [← hyz]; ring
    interval_cases f
    · left; simpa using hg
    · exfalso
      rw [hg] at hdx
      have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (by simpa using hdx)
      have h4 : 4 ∣ x ^ 2 := by obtain ⟨k, rfl⟩ := h2x; exact ⟨k ^ 2, by ring⟩
      have := Nat.dvd_gcd ((by norm_num : (4 : ℕ) ∣ 16).trans h16) h4
      unfold gN at hg; rw [hg] at this; norm_num at this
    · right; simpa using hg
    · exfalso
      rw [hg] at hdx
      have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow ((Dvd.intro_left _ rfl : 2 ∣ 2 ^ 3).trans hdx)
      obtain ⟨k, rfl⟩ := h2x
      have h2k : 2 ∣ k := by
        have : 8 ∣ 4 * k ^ 2 := by simpa [mul_pow] using hdx
        have : 2 ∣ k ^ 2 := by omega
        exact Nat.prime_two.dvd_of_dvd_pow this
      obtain ⟨l, rfl⟩ := h2k
      have h16x : 16 ∣ (2 * (2 * l)) ^ 2 := ⟨l ^ 2, by ring⟩
      have := Nat.dvd_gcd h16 h16x
      unfold gN at hg; rw [hg] at this; norm_num at this
  · -- g = 7·2^f
    have hg : gN (7 * 2 ^ i) x = 7 * 2 ^ f := by rw [← hyz]
    interval_cases f <;> simp_all

set_option maxHeartbeats 1000000 in
/-- the cross contradiction: a square window of a digit `x` with `g ∈ {1, 4}` that misses the cube labels of a digit
`y` with `y³ = 7mA ± 49` over a cube window `[lo, hi]` of length about `m/10`, against row 5 -/
theorem cross_contra
    (hT1 : ∀ {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
      (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
      (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
      (hX : Int.gcd X m = 7)
      {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
      (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
      (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
      (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
      {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
      (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
      (hf : 0 < f) (hfT : f * m - 1 ≤ T) (hfM : 2 < f * M55),
      ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
        u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧
        b1 ≤ b1U p c ∧ w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1)
    {rows : List Row55} (hL : Ledger55 rows) {m x y E : ℕ} {ε A lo hi s A0 : ℤ}
    (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : gN m x = 1 ∨ gN m x = 4)
    (hε : ε = 1 ∨ ε = -1) (hE8 : 8 ≤ E) (hEm : E ≤ m) (hE85 : 85 * m ≤ 1000 * E)
    (hX : Int.gcd ((y : ℤ) ^ 3) m = 7) (hs : s = 1 ∨ s = -1) (hy3 : (y : ℤ) ^ 3 = 7 * m * A0 + 49 * s)
    (hwin : CrossWin m x E ε A (phase m y) lo hi) (hroom : (m : ℤ) ≤ 10 * (hi - lo) + 70) : False := by
  have hmR : (9000000000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  -- row 5
  obtain ⟨r, hr, htag, hQp, hfr, hwr, hhr, hpr, hcr, hlhs⟩ :=
    hL.complete (5, 8, 2 / 100000, 6 / 100, 24 / 1000, 3 / 100, 2 / 100) (by simp [table55])
  simp only at htag hQp hfr hwr hhr hpr hcr hlhs
  rw [if_neg (by norm_num)] at hlhs
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, hRow⟩ := hL.rows_ok r hr
  have hfR : (r.f : ℝ) = 2 / 100000 := by rw [hfr]; push_cast; norm_num
  have hwR : (r.w : ℝ) = 6 / 100 := by rw [hwr]; push_cast; norm_num
  have hhR : (r.h : ℝ) = 24 / 1000 := by rw [hhr]; push_cast; norm_num
  have hpR : (r.p : ℝ) = 3 / 100 := by rw [hpr]; push_cast; norm_num
  have hcR : (r.c : ℝ) = 2 / 100 := by rw [hcr]; push_cast; norm_num
  -- the modulus `g` divides `4`
  set g := gN m x with hgdef
  obtain ⟨e, he⟩ : ∃ e : ℤ, (4 : ℤ) = g * e := by
    rcases hg with h | h <;> rw [h]
    · exact ⟨4, by norm_num⟩
    · exact ⟨1, by norm_num⟩
  have hgR1 : (1 : ℝ) ≤ g := by rcases hg with h | h <;> rw [h] <;> norm_num
  have hgR4 : (g : ℝ) ≤ 4 := by rcases hg with h | h <;> rw [h] <;> norm_num
  -- the progression
  set T : ℕ := Nat.ceil ((r.f : ℝ) * m) with hTdef
  have hT1' : (r.f : ℝ) * m ≤ T := Nat.le_ceil _
  have hT2' : (T : ℝ) < (r.f : ℝ) * m + 1 := Nat.ceil_lt_add_one (by rw [hfR]; positivity)
  have hTpos : 1 ≤ T := by
    have : (1 : ℝ) ≤ T := by rw [hfR] at hT1'; nlinarith
    exact_mod_cast this
  set δ : ℝ := 392 / m with hδ
  have hδpos : 0 < δ := by positivity
  set klo : ℤ := lo + 8 * T with hklo
  set φ : ℤ → ℝ := fun J => (y : ℝ) ^ 3 * ((klo : ℝ) * ((klo : ℝ) - 1) / 2) + 7 * A0 * klo +
      49 * s * ((klo : ℝ) + 8 * J) / m + (y : ℝ) ^ 3 / (m : ℝ) ^ 2 - ε * (x : ℝ) ^ 2 / m with hφ
  have hy3R : (y : ℝ) ^ 3 = 7 * m * A0 + 49 * s := by exact_mod_cast hy3
  have hkey : ∀ J : ℤ, phase m y (klo + 8 * J) - ε * (x : ℝ) ^ 2 / m - φ J =
      4 * (((y : ℤ) ^ 3 * (2 * J * klo + J * (8 * J - 1)) + 14 * A0 * J : ℤ) : ℝ) := by
    intro J
    have e1 : phase m y (klo + 8 * J) - ε * (x : ℝ) ^ 2 / m - φ J -
        4 * (((y : ℤ) ^ 3 * (2 * J * klo + J * (8 * J - 1)) + 14 * A0 * J : ℤ) : ℝ) =
        ((y : ℝ) ^ 3 - (7 * m * A0 + 49 * s)) * ((klo : ℝ) + 8 * J) / m := by
      simp only [phase, hφ]
      push_cast
      field_simp
      ring
    rw [hy3R, sub_self, zero_mul, zero_div] at e1
    linarith
  have hφlin : ∀ J : ℤ, φ J = φ 0 + s * δ * J := by
    intro J; simp only [hφ, hδ]; push_cast; field_simp; ring
  obtain ⟨N, r0, hr00, hr0g, hNr⟩ : ∃ (N : ℤ) (r0 : ℝ), 0 ≤ r0 ∧ r0 ≤ g ∧ φ 0 - g * N = -(s * r0) := by
    have hg0 : (0 : ℝ) < g := by linarith
    rcases hs with rfl | rfl
    · refine ⟨⌈φ 0 / g⌉, g * ⌈φ 0 / g⌉ - φ 0, ?_, ?_, by push_cast; ring⟩
      · have := Int.le_ceil (φ 0 / g)
        have : φ 0 ≤ g * ⌈φ 0 / g⌉ := by rw [div_le_iff₀ hg0] at this; linarith
        linarith
      · have := Int.ceil_lt_add_one (φ 0 / g)
        have h' : (g : ℝ) * ⌈φ 0 / g⌉ < g * (φ 0 / g + 1) := mul_lt_mul_of_pos_left this hg0
        have : g * ⌈φ 0 / g⌉ < φ 0 + g := by rw [mul_add, mul_div_cancel₀ _ hg0.ne'] at h'; linarith
        linarith
    · refine ⟨⌊φ 0 / g⌋, φ 0 - g * ⌊φ 0 / g⌋, ?_, ?_, by push_cast; ring⟩
      · have := Int.floor_le (φ 0 / g)
        have : g * ⌊φ 0 / g⌋ ≤ φ 0 := by rw [le_div_iff₀ hg0] at this; linarith
        linarith
      · have := Int.lt_floor_add_one (φ 0 / g)
        have : φ 0 < g * ⌊φ 0 / g⌋ + g := by rw [div_lt_iff₀ hg0] at this; linarith
        linarith
  set jst : ℕ := Nat.floor (r0 / δ) with hjst
  have hj1 : (jst : ℝ) ≤ r0 / δ := Nat.floor_le (by positivity)
  have hj2 : r0 / δ < (jst : ℝ) + 1 := Nat.lt_floor_add_one _
  have hj1' : δ * jst ≤ r0 := by rw [le_div_iff₀ hδpos] at hj1; linarith
  have hj2' : r0 < δ * ((jst : ℝ) + 1) := by rw [div_lt_iff₀ hδpos] at hj2; linarith
  have hjm : (jst : ℝ) ≤ m / 98 := by
    have h1 : r0 / δ ≤ 4 / δ := div_le_div_of_nonneg_right (by linarith) hδpos.le
    have e : 4 / δ = m / 98 := by rw [hδ]; field_simp; ring
    linarith
  set k₀ : ℤ := klo + 8 * jst with hk₀
  set κ₀ : ℝ := -(s * (r0 - δ * jst)) with hκ₀
  set κ₁ : ℝ := s * δ with hκ₁
  set d₀ : ℝ := δ * T with hd₀
  have hsR : (s : ℝ) = 1 ∨ (s : ℝ) = -1 := by rcases hs with rfl | rfl <;> norm_num
  have habs_s : |(s : ℝ)| = 1 := by rcases hsR with h | h <;> rw [h] <;> norm_num
  have hlift : ∀ j : ℤ, φ (jst + j) - g * N = κ₀ + κ₁ * j := by
    intro j
    rw [hφlin, hκ₀, hκ₁]
    have : φ 0 = g * N - s * r0 := by linarith
    rw [this]; push_cast; ring
  have htd : ∀ j : ℤ, |j| < T → |κ₀ + κ₁ * j| ≤ d₀ := by
    intro j hj
    have hjT : |(j : ℝ)| ≤ (T : ℝ) - 1 := by
      have : |j| ≤ (T : ℤ) - 1 := by omega
      have : ((|j| : ℤ) : ℝ) ≤ (((T : ℤ) - 1 : ℤ) : ℝ) := by exact_mod_cast this
      push_cast at this; exact this
    have habs0 : |κ₀| ≤ δ := by
      rw [hκ₀, abs_neg, abs_mul, habs_s, one_mul, abs_le]; constructor <;> linarith
    have habs1 : |κ₁ * j| ≤ δ * ((T : ℝ) - 1) := by
      rw [hκ₁, abs_mul, abs_mul, habs_s, one_mul, abs_of_pos hδpos]
      exact mul_le_mul_of_nonneg_left hjT hδpos.le
    calc |κ₀ + κ₁ * j| ≤ |κ₀| + |κ₁ * j| := abs_add_le _ _
      _ ≤ δ + δ * ((T : ℝ) - 1) := add_le_add habs0 habs1
      _ = d₀ := by rw [hd₀]; ring
  have hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ,
      phase m y (k₀ + ((8 : ℕ) : ℤ) * j) - ε * (x : ℝ) ^ 2 / m - (κ₀ + κ₁ * j) = (g : ℝ) * J := by
    intro j _
    refine ⟨e * ((y : ℤ) ^ 3 * (2 * (jst + j) * klo + (jst + j) * (8 * (jst + j) - 1)) + 14 * A0 * (jst + j)) + N,
      ?_⟩
    have h1 := hkey (jst + j)
    have h2 := hlift j
    have heR : (4 : ℝ) = g * e := by exact_mod_cast he
    have hk : k₀ + ((8 : ℕ) : ℤ) * j = klo + 8 * ((jst : ℤ) + j) := by rw [hk₀]; push_cast; ring
    rw [hk]
    rw [heR] at h1
    push_cast at h1 ⊢
    linear_combination h1 + h2
  -- the window
  have hjE : (16 * T + 8 * jst : ℤ) ≤ hi - lo + 8 := by
    have hroomR : (m : ℝ) ≤ 10 * ((hi : ℝ) - lo) + 70 := by exact_mod_cast hroom
    have : ((16 * T + 8 * jst : ℤ) : ℝ) ≤ ((hi - lo + 8 : ℤ) : ℝ) := by
      push_cast
      rw [hfR] at hT2'
      linarith only [hjm, hT2', hroomR, hmR]
    exact_mod_cast this
  have hwin' : CrossWin m x E ε A (phase m y) (k₀ - ((8 : ℕ) : ℤ) * ((T : ℤ) - 1))
      (k₀ + ((8 : ℕ) : ℤ) * ((T : ℤ) - 1)) := by
    intro j k hj1 hj2 hk1 hk2
    exact hwin j k hj1 hj2 (by push_cast at hk1; omega) (by push_cast at hk2; omega)
  -- T1 and row 5
  have hER : (85 : ℝ) * m ≤ 1000 * E := by exact_mod_cast hE85
  have hE8R : (8 : ℝ) ≤ E := by exact_mod_cast hE8
  have harc : (r.w : ℝ) + r.h ≤ ((E : ℝ) - 5) * g / m := by
    rw [hwR, hhR, le_div_iff₀ hmpos]
    have h1 : ((E : ℝ) - 5) * 1 ≤ ((E : ℝ) - 5) * g := mul_le_mul_of_nonneg_left hgR1 (by linarith)
    linarith only [h1, hER, hmR]
  have hplat : d₀ + 2 * g / M55 ≤ (r.p : ℝ) - r.c := by
    rw [hpR, hcR, hd₀, hδ, M55]
    rw [hfR] at hT2'
    have z1 : 392 / (m : ℝ) * T ≤ 392 / m * (2 / 100000 * m + 1) :=
      mul_le_mul_of_nonneg_left hT2'.le (by positivity)
    have z2 : 392 / (m : ℝ) * (2 / 100000 * m + 1) = 392 * 2 / 100000 + 392 / m := by field_simp
    have z3 : 392 / (m : ℝ) ≤ 392 / 9000000000000 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hmR
    have z4 : 2 * (g : ℝ) / (9 * 10 ^ 12) ≤ 8 / (9 * 10 ^ 12) := by
      apply div_le_div_of_nonneg_right _ (by norm_num); linarith
    linarith only [z1, z2, z3, z4]
  have hF : ∀ k : ℤ, phase m y k = (((y : ℤ) ^ 3 : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
      ((y : ℝ) ^ 3 / m) * k + (y : ℝ) ^ 3 / (m : ℝ) ^ 2 := by
    intro k; simp only [phase]; push_cast; ring
  have hgcases : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7 := by rcases hg with h | h <;> omega
  obtain ⟨u', u1, v', v1, C, b0, b1, p1, p2, p3, p4, p5, p6, p7, q1, q2, q3, q4, q5, q6, q7, hle⟩ :=
    hT1 (m := m) (x := x) (E := E) (ε := ε) (A := A) hm hx1 hxm hgcases hε hE8 hEm
      (phase m y) ((y : ℤ) ^ 3) _ _ hF hX (q := 8) (Qp := r.Qp) (T := T)
      (by norm_num) (by rw [hQp]) (by rw [hQp]; norm_num) k₀ hTpos (fun j => κ₀ + κ₁ * j) κ₀ κ₁ d₀
      (fun j => rfl) htd hcong hwin'
      (w := r.w) (h := r.h) (p := r.p) (c := r.c) (f := r.f)
      (by exact_mod_cast o1) (by exact_mod_cast o2) (by exact_mod_cast o3) (by exact_mod_cast o4)
      (by exact_mod_cast o5) (by exact_mod_cast o6) harc hplat (by exact_mod_cast o7) (by linarith)
      (by rw [M55]; exact_mod_cast o8)
  have hlt := hRow u' u1 v' v1 C b0 b1 p1 p2 p3 p4 p5 p6 p7 q1 q2 q3 q4 q5 q6 q7
  rw [hlhs] at hlt
  push_cast at hlt
  linarith

set_option maxHeartbeats 1000000 in
/-- S7 with T1 (builder A's `test_sep'`) and S6 (frozen) as explicit hypotheses -/
theorem stage_cross_H
    (hT1 : ∀ {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
      (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
      (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
      (hX : Int.gcd X m = 7)
      {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
      (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
      (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
      (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
      {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
      (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
      (hf : 0 < f) (hfT : f * m - 1 ≤ T) (hfM : 2 < f * M55),
      ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
        u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧
        b1 ≤ b1U p c ∧ w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1)
    (hS6 : ∀ {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ} (hi : 41 ≤ i)
      (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
      (hend : KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨
        JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))),
      ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
        ¬ KGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) ∧
        ¬ JGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)))

    {rows : List Row55} (hL : Ledger55 rows) {i n u v a c : ℕ} (hi : 41 ≤ i)
    (hd : Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (7 * 2 ^ i + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < 7 * 2 ^ i) (hc1 : 1 ≤ c) (hcm : c < 7 * 2 ^ i)
    (hu1 : 1 ≤ u) (hv1 : 1 ≤ v) :
    ((7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) → gN (7 * 2 ^ i) c = 7) ∧
      ((7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7) → gN (7 * 2 ^ i) a = 7) := by
  have h2i : (2 : ℕ) ^ 41 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  set m := 7 * 2 ^ i with hmdef
  have hmbig : 9000000000000 ≤ m := by rw [hmdef]; omega
  have hm0 : 0 < m := by omega
  have hE1 : 85 * m ≤ 1000 * E85 m := by unfold E85 cdiv; omega
  have hE2 : 1000 * E85 m ≤ 85 * m + 999 := by unfold E85 cdiv; omega
  have hF1 : 115 * m ≤ 1000 * E115 m := by unfold E115 cdiv; omega
  have hF2 : 1000 * E115 m ≤ 115 * m + 999 := by unfold E115 cdiv; omega
  have hB1 : m ≤ 10 * bar m := by unfold bar cdiv; omega
  have hB2 : 10 * bar m ≤ m + 9 := by unfold bar cdiv; omega
  obtain ⟨hLw, hJ, hK⟩ := Next.c12_0_holds (m + 1) n u v a c (by omega) (by omega) (by omega) hac (by omega)
    (by omega) (by omega) hd hN
  have hLw1 : 5 * (u + v) ≥ m + 1 := by rw [hLw]; unfold Lw cdiv; omega
  have hmZ : ((7 * 2 ^ i : ℕ) : ℤ) = (m : ℤ) := by rw [hmdef]
  have hsix : ∀ y : ℕ, (7 * 7 * 2 ^ i : ℤ) ∣ (y : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (y : ℤ) ^ 3 + 49 →
      ∃ s A0 : ℤ, (s = 1 ∨ s = -1) ∧ (y : ℤ) ^ 3 = 7 * m * A0 + 49 * s := by
    intro y h
    have e : (7 * 7 * 2 ^ i : ℤ) = 7 * m := by rw [hmdef]; push_cast; ring
    rw [e] at h
    rcases h with ⟨A0, hA0⟩ | ⟨A0, hA0⟩
    · exact ⟨1, A0, Or.inl rfl, by linear_combination hA0⟩
    · exact ⟨-1, A0, Or.inr rfl, by linear_combination hA0⟩
  refine ⟨?_, ?_⟩
  · -- the high run of `a` is long
    rintro ⟨hu10, hga⟩
    by_contra hgc
    have hKa : KGe (m + 1) a (E85 m) := by
      rcases hK with h | ⟨u', hu', h2, h3⟩
      · left; omega
      · right; exact ⟨u', by omega, h2, h3⟩
    obtain ⟨hA, hnK, _⟩ := hS6 hL hi ha1 ham hga (Or.inl hKa)
    rw [← hmdef] at hnK
    have hu115 : u < E115 m := by
      by_contra h
      apply hnK
      rcases hK with h' | ⟨u', hu', h2, h3⟩
      · left; omega
      · right; exact ⟨u', by omega, h2, h3⟩
    have hv85 : E85 m ≤ v := by omega
    have hJc : JGe (m + 1) c (E85 m) := by
      obtain ⟨v', hv', h2, h3⟩ := hJ
      exact ⟨v', by omega, h2, h3⟩
    have hWc := Lumen.Address.low (by omega) hc1 hcm hJc
    have hgb := hWc.g_bound hm0
    have h11 : gN m c ≤ 11 := by
      by_contra h
      have : 12 * (E85 m - 4) ≤ gN m c * (E85 m - 4) := Nat.mul_le_mul_right _ (by omega)
      omega
    have hg14 := cross_g_cases (by omega) h11 hgc
    obtain ⟨s, A0, hs, hy3⟩ := hsix a hA
    have hW := (cross_runs (by omega) hd hN hac ha1 ham hc1 hcm (E := bar m) (E' := E85 m)
      (by omega) (by omega) (by omega) hv85).2
    exact cross_contra hT1 hL hmbig hc1 hcm hg14 (Or.inr rfl) (by omega) (by omega) hE1
      (by rw [← hmZ]; exact cross_gcd_cube (by omega) hga) hs hy3 hW
      (by push_cast; have : (m : ℤ) ≤ 10 * (bar m : ℤ) := by exact_mod_cast hB1
          linarith)
  · -- the low run of `c` is long
    rintro ⟨hv10, hgc⟩
    by_contra hga
    have hJc : JGe (m + 1) c (E85 m) := by
      obtain ⟨v', hv', h2, h3⟩ := hJ
      exact ⟨v', by omega, h2, h3⟩
    obtain ⟨hC, _, hnJ⟩ := hS6 hL hi hc1 hcm hgc (Or.inr hJc)
    rw [← hmdef] at hnJ
    have hv115 : v < E115 m := by
      by_contra h
      apply hnJ
      obtain ⟨v', hv', h2, h3⟩ := hJ
      exact ⟨v', by omega, h2, h3⟩
    have hu85 : E85 m ≤ u := by omega
    have hKa : KGe (m + 1) a (E85 m) := by
      rcases hK with h | ⟨u', hu', h2, h3⟩
      · left; omega
      · right; exact ⟨u', by omega, h2, h3⟩
    have hWa := Lumen.Address.high (by omega) ha1 ham (by omega) hKa
    have hgb := hWa.g_bound hm0
    have h11 : gN m a ≤ 11 := by
      by_contra h
      have : 12 * (E85 m - 4) ≤ gN m a * (E85 m - 4) := Nat.mul_le_mul_right _ (by omega)
      omega
    have hg14 := cross_g_cases (by omega) h11 hga
    obtain ⟨s, A0, hs, hy3⟩ := hsix c hC
    have hW := (cross_runs (by omega) hd hN hac ha1 ham hc1 hcm (E := E85 m) (E' := bar m)
      (by omega) (by omega) hu85 (by omega)).1
    exact cross_contra hT1 hL hmbig ha1 ham hg14 (Or.inl rfl) (by omega) (by omega) hE1
      (by rw [← hmZ]; exact cross_gcd_cube (by omega) hgc) hs hy3 hW
      (by push_cast; have : (m : ℤ) ≤ 10 * (bar m : ℤ) := by exact_mod_cast hB1
          linarith)

end F12S.R8.S
