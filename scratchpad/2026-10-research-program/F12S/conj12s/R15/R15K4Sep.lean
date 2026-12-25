import R12K4Sep
import R15Defs

/-!
# Round 15, leg K4 (`R15K4Sep`): TD §6.3: the separation for the noncube ratios

Leg module, proved (builder 2). The statement is the frozen one of `F12S/DESIGN-ROUND15.md` Part 3, unchanged.
Model module: `R12K4Sep`. If `|v₁·w·y² − n·P| ≤ 3000` for some `1 ≤ |v₁| ≤ 3000`, then with
`ν = v₁·w·y² − n·P` and `q·ρ₀·y³ ≡ t (mod P)` (`Z = ρ₀·y³`, `P ∣ m`): `(q·ρ₀)²·ν³ ≡ w³·t²·v₁³ (mod P)`, and both
sides are below `P/2` in size (`(36² + 27·29²)·3000³ < 2^55`), so `(q·ρ₀)²·ν³ = w³·t²·v₁³`. For each pair of
`NonCube41 d` one prime `p` has `v_p((q·ρ₀)²) ≢ v_p(w³·t²) (mod 3)` (`k441_tab1`, `k441_tab8`, `k441_tab3`), which
the equation forbids (the model's `k4_val`). Helpers carry the prefix `k441_`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

lemma k441_tab1 : ∀ p ∈ NonCube41 1, ∀ x y : ℕ, y ≠ 0 → p.1 ^ 2 * 1 * x ^ 3 ≠ 1 * p.2 ^ 2 * y ^ 3 := by
  intro p hp
  have hL : NonCube41 1 = [(1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29)] := by
    decide
  rw [hL] at hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 11) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 13) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 17) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 19) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 23) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 5) (a := 0) (u := 1) (b := 4) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 29) (a := 0) (u := 1) (b := 2) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

lemma k441_tab8 : ∀ p ∈ NonCube41 8, ∀ x y : ℕ, y ≠ 0 → p.1 ^ 2 * 1 * x ^ 3 ≠ 1 * p.2 ^ 2 * y ^ 3 := by
  intro p hp
  have hL : NonCube41 8 = [(4, 20), (4, 28)] := by decide
  rw [hL] at hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl
  · exact k4_val (p := 5) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 7) (a := 0) (u := 16) (b := 2) (w := 16) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

lemma k441_tab3 : ∀ p ∈ NonCube41 3, ∀ x y : ℕ, y ≠ 0 → p.1 ^ 2 * 81 * x ^ 3 ≠ 27 * p.2 ^ 2 * y ^ 3 := by
  intro p hp
  have hL : NonCube41 3 = [(1, 3), (3, 3)] := by decide
  rw [hL] at hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl
  · exact k4_val (p := 3) (a := 4) (u := 1) (b := 5) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact k4_val (p := 3) (a := 6) (u := 1) (b := 5) (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

lemma k441_bounds : ∀ d ∈ [1, 8, 3], ∀ p ∈ NonCube41 d, p.1 ≤ 4 ∧ 1 ≤ p.2 ∧ p.2 ≤ 29 := by decide

/-- the congruence of TD §6.3 becomes an equality: `(q·ρ)²·ν³ = w³·v₁³·t²` -/
lemma k441_core {P m H t ρ wZ v₁ n : ℤ} {q y : ℕ} (hP : (2 : ℤ) ^ 55 ≤ P) (hρ : ρ = 1 ∨ ρ = 9)
    (hwZ : wZ = 1 ∨ wZ = 3) (hq4 : q ≤ 4)
    (ht : |t| ≤ 29) (hPm : P ∣ m) (hrel : (q : ℤ) * (ρ * (y : ℤ) ^ 3) = m * H + t) (hv : |v₁| ≤ 3000)
    (hle : |v₁ * (wZ * (y : ℤ) ^ 2) - n * P| ≤ 3000) :
    ((q : ℤ) * ρ) ^ 2 * (v₁ * (wZ * (y : ℤ) ^ 2) - n * P) ^ 3 = wZ ^ 3 * t ^ 2 * v₁ ^ 3 := by
  obtain ⟨ν, hν⟩ : ∃ ν : ℤ, ν = v₁ * (wZ * (y : ℤ) ^ 2) - n * P := ⟨_, rfl⟩
  rw [← hν] at hle ⊢
  have h1 : t ≡ (q : ℤ) * ρ * (y : ℤ) ^ 3 [ZMOD P] := by
    apply Int.modEq_iff_dvd.mpr
    obtain ⟨c, hc⟩ := hPm
    exact ⟨c * H, by linear_combination hrel + H * hc⟩
  have h2 : v₁ * (wZ * (y : ℤ) ^ 2) ≡ ν [ZMOD P] := Int.modEq_iff_dvd.mpr ⟨-n, by rw [hν]; ring⟩
  have h3 : ((q : ℤ) * ρ) ^ 2 * (v₁ * (wZ * (y : ℤ) ^ 2)) ^ 3 ≡ ((q : ℤ) * ρ) ^ 2 * ν ^ 3 [ZMOD P] :=
    (h2.pow 3).mul_left _
  have h4 : wZ ^ 3 * v₁ ^ 3 * t ^ 2 ≡ wZ ^ 3 * v₁ ^ 3 * ((q : ℤ) * ρ * (y : ℤ) ^ 3) ^ 2 [ZMOD P] :=
    (h1.pow 2).mul_left _
  have h5 : wZ ^ 3 * v₁ ^ 3 * ((q : ℤ) * ρ * (y : ℤ) ^ 3) ^ 2 =
      ((q : ℤ) * ρ) ^ 2 * (v₁ * (wZ * (y : ℤ) ^ 2)) ^ 3 := by ring
  have hcong : wZ ^ 3 * v₁ ^ 3 * t ^ 2 ≡ ((q : ℤ) * ρ) ^ 2 * ν ^ 3 [ZMOD P] := h4.trans (by rw [h5]; exact h3)
  have hdvd := Int.ModEq.dvd hcong
  have hqρ0 : 0 ≤ (q : ℤ) * ρ := by rcases hρ with rfl | rfl <;> positivity
  have hqρ1 : (q : ℤ) * ρ ≤ 36 := by rcases hρ with rfl | rfl <;> omega
  have hqρ2 : ((q : ℤ) * ρ) ^ 2 ≤ 1296 := by nlinarith
  have hw3 : |wZ| ^ 3 ≤ 27 := by rcases hwZ with rfl | rfl <;> norm_num
  have hν3 : |ν| ^ 3 ≤ 27000000000 := by
    calc |ν| ^ 3 ≤ 3000 ^ 3 := pow_le_pow_left₀ (abs_nonneg ν) hle 3
      _ = 27000000000 := by norm_num
  have hv3 : |v₁| ^ 3 ≤ 27000000000 := by
    calc |v₁| ^ 3 ≤ 3000 ^ 3 := pow_le_pow_left₀ (abs_nonneg v₁) hv 3
      _ = 27000000000 := by norm_num
  have ht2 : |t| ^ 2 ≤ 841 := by
    calc |t| ^ 2 ≤ 29 ^ 2 := pow_le_pow_left₀ (abs_nonneg t) ht 2
      _ = 841 := by norm_num
  have hA : |((q : ℤ) * ρ) ^ 2 * ν ^ 3| ≤ 1296 * 27000000000 := by
    rw [abs_mul, abs_pow, abs_pow, abs_of_nonneg hqρ0]
    exact mul_le_mul (by nlinarith) hν3 (by positivity) (by norm_num)
  have hB : |wZ ^ 3 * v₁ ^ 3 * t ^ 2| ≤ 27 * 27000000000 * 841 := by
    rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_pow]
    exact mul_le_mul (mul_le_mul hw3 hv3 (by positivity) (by norm_num)) ht2 (by positivity) (by norm_num)
  have hX : |((q : ℤ) * ρ) ^ 2 * ν ^ 3 - wZ ^ 3 * v₁ ^ 3 * t ^ 2| < P := by
    have := abs_sub (((q : ℤ) * ρ) ^ 2 * ν ^ 3) (wZ ^ 3 * v₁ ^ 3 * t ^ 2)
    have h55 : (2 : ℤ) ^ 55 = 36028797018963968 := by norm_num
    linarith
  have := Int.eq_zero_of_abs_lt_dvd hdvd hX
  linear_combination this

set_option maxHeartbeats 400000 in
/-- K4 `sep_noncube41` (TD §6.3, second paragraph): for a pair with `|t|/(ρ₀q)` not a rational cube,
`v₁·w·y²` stays farther than `3000` from the multiples of `P` for `1 ≤ |v₁| ≤ 3000`. Round 12's `sep_noncube`
with the step `w·y²` (`w = 3` for `d = 3`) and `3000` -/
theorem sep_noncube41 {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 3) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 →
      3000 < |v₁ * ((wrow d : ℤ) * (y : ℤ) ^ 2) - n * 2 ^ kcnt d i| := by
  intro v₁ n hv0 hv200
  by_contra hle
  push Not at hle
  obtain ⟨hq4, ht1, ht29⟩ := k441_bounds d (by rcases hd with rfl | rfl | rfl <;> simp) _ hmem
  simp only at hq4 ht1 ht29
  have ht : |t| ≤ 29 := by rw [← Int.natCast_natAbs]; exact_mod_cast ht29
  have hk : 55 ≤ kcnt d i := by unfold kcnt; split <;> omega
  have hki : kcnt d i ≤ i := by unfold kcnt; split <;> omega
  have hP : (2 : ℤ) ^ 55 ≤ 2 ^ kcnt d i := pow_le_pow_right₀ (by norm_num) hk
  have hPm : (2 : ℤ) ^ kcnt d i ∣ ((3 * 2 ^ i : ℕ) : ℤ) := by
    push_cast; exact Dvd.dvd.mul_left (pow_dvd_pow 2 hki) 3
  have hv1 : v₁.natAbs ≠ 0 := Int.natAbs_ne_zero.mpr hv0
  rcases hd with rfl | rfl | rfl
  · have hrel' : (q : ℤ) * (1 * (y : ℤ) ^ 3) = ((3 * 2 ^ i : ℕ) : ℤ) * H + t := by
      rw [← hrel]; simp [Zrow41]
    have hw : ((wrow 1 : ℕ) : ℤ) = 1 := by simp [wrow]
    rw [hw] at hle
    have heq := k441_core hP (Or.inl rfl) (Or.inl rfl) hq4 ht hPm hrel' hv200 hle
    generalize hνd : v₁ * (1 * (y : ℤ) ^ 2) - n * 2 ^ kcnt 1 i = ν at heq
    have hn := congrArg Int.natAbs heq
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast, Int.natAbs_one, mul_one, one_pow,
      one_mul] at hn
    exact k441_tab1 _ hmem ν.natAbs v₁.natAbs hv1
      (by dsimp only; linarith)
  · have hrel' : (q : ℤ) * (1 * (y : ℤ) ^ 3) = ((3 * 2 ^ i : ℕ) : ℤ) * H + t := by
      rw [← hrel]; simp [Zrow41]
    have hw : ((wrow 8 : ℕ) : ℤ) = 1 := by simp [wrow]
    rw [hw] at hle
    have heq := k441_core hP (Or.inl rfl) (Or.inl rfl) hq4 ht hPm hrel' hv200 hle
    generalize hνd : v₁ * (1 * (y : ℤ) ^ 2) - n * 2 ^ kcnt 8 i = ν at heq
    have hn := congrArg Int.natAbs heq
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast, Int.natAbs_one, mul_one, one_pow,
      one_mul] at hn
    exact k441_tab8 _ hmem ν.natAbs v₁.natAbs hv1
      (by dsimp only; linarith)
  · have hrel' : (q : ℤ) * (9 * (y : ℤ) ^ 3) = ((3 * 2 ^ i : ℕ) : ℤ) * H + t := by
      rw [← hrel]; simp [Zrow41]
    have hw : ((wrow 3 : ℕ) : ℤ) = 3 := by simp [wrow]
    rw [hw] at hle
    have heq := k441_core hP (Or.inr rfl) (Or.inr rfl) hq4 ht hPm hrel' hv200 hle
    generalize hνd : v₁ * (3 * (y : ℤ) ^ 2) - n * 2 ^ kcnt 3 i = ν at heq
    have hn := congrArg Int.natAbs heq
    simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast] at hn
    norm_num at hn
    exact k441_tab3 _ hmem ν.natAbs v₁.natAbs hv1
      (by dsimp only; linarith)

end F12S.R15
