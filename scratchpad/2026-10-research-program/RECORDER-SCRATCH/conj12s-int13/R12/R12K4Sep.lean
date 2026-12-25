import R12Defs

/-!
# Round 12, leg L19 (K4 `sep_noncube`): the separation of ND §4.3, second paragraph

If `|v₁·y² − n·P| ≤ 200` for some `1 ≤ |v₁| ≤ 200`, then with `ν = v₁·y² − n·P` and `q·ρ₀·y³ ≡ t (mod P)`
(`Z = ρ₀·y³`, `P ∣ m`): `(q·ρ₀)²·ν³ ≡ t²·v₁³ (mod P)`, and both sides are below `P/2` in size
(`(32²·9 + 71²)·200³ < 2^55`), so `(q·ρ₀)²·ν³ = t²·v₁³`. For each pair of `NonCube d` one prime `p` has
`v_p((q·ρ₀)²) ≢ v_p(t²) (mod 3)` (`k4_tab1`, `k4_tab8`, `k4_tab9`), which the equation forbids (`k4_val`): this is
ND's "prime valuations would make `|t|/(qρ₀)` a rational cube", checked pair by pair. Helpers carry the prefix
`k4_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- a prime whose valuations of `c₁`, `c₂` differ modulo three forbids `c₁·x³ = c₂·y³` -/
lemma k4_val {c₁ c₂ p a b u w : ℕ} (hp : p.Prime) (h1 : c₁ = p ^ a * u) (h2 : c₂ = p ^ b * w)
    (hu : ¬ p ∣ u) (hw : ¬ p ∣ w) (hab : a % 3 ≠ b % 3) :
    ∀ x y : ℕ, y ≠ 0 → c₁ * x ^ 3 ≠ c₂ * y ^ 3 := by
  intro x y hy h
  haveI := Fact.mk hp
  have hu0 : u ≠ 0 := fun h0 => hu (h0 ▸ dvd_zero p)
  have hw0 : w ≠ 0 := fun h0 => hw (h0 ▸ dvd_zero p)
  have hc2 : c₂ * y ^ 3 ≠ 0 := by
    rw [h2]; exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hp.ne_zero) hw0) (pow_ne_zero 3 hy)
  have hx : x ≠ 0 := by
    rintro rfl
    rw [zero_pow (by norm_num), mul_zero] at h
    exact hc2 h.symm
  have e : (c₁ * x ^ 3).factorization p = (c₂ * y ^ 3).factorization p := by rw [h]
  rw [h1, h2, Nat.factorization_mul (mul_ne_zero (pow_ne_zero _ hp.ne_zero) hu0) (pow_ne_zero 3 hx),
    Nat.factorization_mul (mul_ne_zero (pow_ne_zero _ hp.ne_zero) hw0) (pow_ne_zero 3 hy),
    Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hu0, Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hw0,
    Nat.factorization_pow, Nat.factorization_pow, Nat.factorization_pow, Nat.factorization_pow] at e
  simp only [Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self,
    Nat.factorization_eq_zero_of_not_dvd hu, Nat.factorization_eq_zero_of_not_dvd hw] at e
  omega

lemma k4_tab1 : ∀ p ∈ NonCube 1, ∀ x y : ℕ, y ≠ 0 → p.1 ^ 2 * 1 * x ^ 3 ≠ p.2 ^ 2 * y ^ 3 := by
  intro p hp
  have hL : NonCube 1 = [(1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29), (1, 31), (1, 35), (1, 37), (1, 41), (1, 43), (1, 47), (1, 49), (1, 53), (1, 55), (1, 59), (1, 61), (1, 65), (1, 67), (1, 71), (4, 20), (4, 28), (4, 44)] := by decide
  rw [hL] at hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 11) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 13) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 17) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 19) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 23) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 4) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 29) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 31) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 2) (w := 49) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 37) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 41) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 43) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 47) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 1) (b := 4) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 53) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 2) (w := 121) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 59) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 61) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 2) (w := 169) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 67) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 71) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 11) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

lemma k4_tab8 : ∀ p ∈ NonCube 8, ∀ x y : ℕ, y ≠ 0 → p.1 ^ 2 * 1 * x ^ 3 ≠ p.2 ^ 2 * y ^ 3 := by
  intro p hp
  have hL : NonCube 8 = [(4, 20), (4, 28), (4, 44), (4, 52), (4, 68), (8, 40), (8, 56), (20, 4), (20, 28), (20, 44), (20, 52), (28, 4), (28, 20), (28, 44), (28, 52)] := by decide
  rw [hL] at hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact k4_val (p := 5) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 11) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 13) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 17) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 64) (b := 2) (w := 64) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 64) (b := 2) (w := 64) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 2) (u := 16) (b := 0) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 2) (u := 16) (b := 0) (w := 784) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 2) (u := 16) (b := 0) (w := 1936) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 2) (u := 16) (b := 0) (w := 2704) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 2) (u := 16) (b := 0) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 784) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 2) (u := 16) (b := 0) (w := 1936) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 2) (u := 16) (b := 0) (w := 2704) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

lemma k4_tab9 : ∀ p ∈ NonCube 9, ∀ x y : ℕ, y ≠ 0 → p.1 ^ 2 * 9 * x ^ 3 ≠ p.2 ^ 2 * y ^ 3 := by
  intro p hp
  have hL : NonCube 9 = [(5, 3), (5, 9)] := by decide
  rw [hL] at hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl
  · exact k4_val (p := 5) (a := 2) (u := 9) (b := 0) (w := 9) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 3) (a := 2) (u := 25) (b := 4) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

lemma k4_bounds : ∀ d ∈ [1, 8, 9], ∀ p ∈ NonCube d, p.1 ≤ 32 ∧ 1 ≤ p.2 ∧ p.2 ≤ 71 := by decide

/-- the congruence of ND §4.3 becomes an equality: `(q·ρ)²·ν³ = v₁³·t²` -/
lemma k4_core {P m H t ρ v₁ n : ℤ} {q y : ℕ} (hP : (2 : ℤ) ^ 55 ≤ P) (hρ : ρ = 1 ∨ ρ = 3) (hq32 : q ≤ 32)
    (ht : |t| ≤ 71) (hPm : P ∣ m) (hrel : (q : ℤ) * (ρ * (y : ℤ) ^ 3) = m * H + t) (hv200 : |v₁| ≤ 200)
    (hle : |v₁ * (y : ℤ) ^ 2 - n * P| ≤ 200) :
    ((q : ℤ) * ρ) ^ 2 * (v₁ * (y : ℤ) ^ 2 - n * P) ^ 3 = v₁ ^ 3 * t ^ 2 := by
  obtain ⟨ν, hν⟩ : ∃ ν : ℤ, ν = v₁ * (y : ℤ) ^ 2 - n * P := ⟨_, rfl⟩
  rw [← hν] at hle ⊢
  have h1 : t ≡ (q : ℤ) * ρ * (y : ℤ) ^ 3 [ZMOD P] := by
    apply Int.modEq_iff_dvd.mpr
    obtain ⟨c, hc⟩ := hPm
    exact ⟨c * H, by linear_combination hrel + H * hc⟩
  have h2 : v₁ * (y : ℤ) ^ 2 ≡ ν [ZMOD P] := Int.modEq_iff_dvd.mpr ⟨-n, by rw [hν]; ring⟩
  have h3 : ((q : ℤ) * ρ) ^ 2 * (v₁ * (y : ℤ) ^ 2) ^ 3 ≡ ((q : ℤ) * ρ) ^ 2 * ν ^ 3 [ZMOD P] :=
    (h2.pow 3).mul_left _
  have h4 : v₁ ^ 3 * t ^ 2 ≡ v₁ ^ 3 * ((q : ℤ) * ρ * (y : ℤ) ^ 3) ^ 2 [ZMOD P] := (h1.pow 2).mul_left _
  have h5 : v₁ ^ 3 * ((q : ℤ) * ρ * (y : ℤ) ^ 3) ^ 2 = ((q : ℤ) * ρ) ^ 2 * (v₁ * (y : ℤ) ^ 2) ^ 3 := by ring
  have hcong : v₁ ^ 3 * t ^ 2 ≡ ((q : ℤ) * ρ) ^ 2 * ν ^ 3 [ZMOD P] := h4.trans (by rw [h5]; exact h3)
  have hdvd := Int.ModEq.dvd hcong
  have hqρ0 : 0 ≤ (q : ℤ) * ρ := by rcases hρ with rfl | rfl <;> positivity
  have hqρ1 : (q : ℤ) * ρ ≤ 96 := by rcases hρ with rfl | rfl <;> omega
  have hqρ2 : ((q : ℤ) * ρ) ^ 2 ≤ 9216 := by nlinarith
  have hν3 : |ν| ^ 3 ≤ 8000000 := by
    calc |ν| ^ 3 ≤ 200 ^ 3 := pow_le_pow_left₀ (abs_nonneg ν) hle 3
      _ = 8000000 := by norm_num
  have hv3 : |v₁| ^ 3 ≤ 8000000 := by
    calc |v₁| ^ 3 ≤ 200 ^ 3 := pow_le_pow_left₀ (abs_nonneg v₁) hv200 3
      _ = 8000000 := by norm_num
  have ht2 : |t| ^ 2 ≤ 5041 := by
    calc |t| ^ 2 ≤ 71 ^ 2 := pow_le_pow_left₀ (abs_nonneg t) ht 2
      _ = 5041 := by norm_num
  have hA : |((q : ℤ) * ρ) ^ 2 * ν ^ 3| ≤ 9216 * 8000000 := by
    rw [abs_mul, abs_pow, abs_pow, abs_of_nonneg hqρ0]
    exact mul_le_mul (by nlinarith) hν3 (by positivity) (by norm_num)
  have hB : |v₁ ^ 3 * t ^ 2| ≤ 8000000 * 5041 := by
    rw [abs_mul, abs_pow, abs_pow]
    exact mul_le_mul hv3 ht2 (by positivity) (by norm_num)
  have hX : |((q : ℤ) * ρ) ^ 2 * ν ^ 3 - v₁ ^ 3 * t ^ 2| < P := by
    have := abs_sub (((q : ℤ) * ρ) ^ 2 * ν ^ 3) (v₁ ^ 3 * t ^ 2)
    have h55 : (2 : ℤ) ^ 55 = 36028797018963968 := by norm_num
    linarith
  have := Int.eq_zero_of_abs_lt_dvd hdvd hX
  linarith

set_option maxHeartbeats 400000 in
/-- K4 `sep_noncube` (ND §4.3, second paragraph): for a pair with `|t|/(ρ₀q)` not a rational cube, `v₁·y²` stays
farther than `200` from the multiples of `P` for `1 ≤ |v₁| ≤ 200` -/
theorem sep_noncube {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 9) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt d i| := by
  intro v₁ n hv0 hv200
  by_contra hle
  push Not at hle
  obtain ⟨hq32, ht1, ht71⟩ := k4_bounds d (by rcases hd with rfl | rfl | rfl <;> simp) _ hmem
  simp only at hq32 ht1 ht71
  have ht : |t| ≤ 71 := by rw [← Int.natCast_natAbs]; exact_mod_cast ht71
  have hk : 55 ≤ kcnt d i := by unfold kcnt; split <;> omega
  have hki : kcnt d i ≤ i := by unfold kcnt; split <;> omega
  have hP : (2 : ℤ) ^ 55 ≤ 2 ^ kcnt d i := pow_le_pow_right₀ (by norm_num) hk
  have hPm : (2 : ℤ) ^ kcnt d i ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
    push_cast; exact Dvd.dvd.mul_left (pow_dvd_pow 2 hki) 9
  have hv1 : v₁.natAbs ≠ 0 := Int.natAbs_ne_zero.mpr hv0
  rcases hd with rfl | rfl | rfl
  · have hrel' : (q : ℤ) * (1 * (y : ℤ) ^ 3) = ((9 * 2 ^ i : ℕ) : ℤ) * H + t := by
      rw [← hrel]; simp [Zrow]
    have heq := k4_core hP (Or.inl rfl) hq32 ht hPm hrel' hv200 hle
    have hn := congrArg Int.natAbs heq
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast, Int.natAbs_one, mul_one] at hn
    exact k4_tab1 _ hmem (v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt 1 i).natAbs v₁.natAbs hv1 (by dsimp only; linarith)
  · have hrel' : (q : ℤ) * (1 * (y : ℤ) ^ 3) = ((9 * 2 ^ i : ℕ) : ℤ) * H + t := by
      rw [← hrel]; simp [Zrow]
    have heq := k4_core hP (Or.inl rfl) hq32 ht hPm hrel' hv200 hle
    have hn := congrArg Int.natAbs heq
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast, Int.natAbs_one, mul_one] at hn
    exact k4_tab8 _ hmem (v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt 8 i).natAbs v₁.natAbs hv1 (by dsimp only; linarith)
  · have hrel' : (q : ℤ) * (3 * (y : ℤ) ^ 3) = ((9 * 2 ^ i : ℕ) : ℤ) * H + t := by
      rw [← hrel]; simp [Zrow]
    have heq := k4_core hP (Or.inr rfl) hq32 ht hPm hrel' hv200 hle
    have hn := congrArg Int.natAbs heq
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast] at hn
    norm_num at hn
    exact k4_tab9 _ hmem (v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt 9 i).natAbs v₁.natAbs hv1 (by dsimp only; linarith)

end F12S.R12

#print axioms F12S.R12.sep_noncube
