import F12S.C55.Assembly
import F12S.Next.C56
import F12S.C57.Final
import F12S.Next.Assembly59

/-!
# F12S.C55.Assembly2: C12.55's statement without the field `c12_55f` (DESIGN-ROUND5.md §3.1, blueprint B0)

A bypass, not a proof of the field `c12_55f`. `F12S.C55.class_digit` closes the class (4; 2; 16) with `c12_55f`
(C12.55, re-proof §5.2). Since then `F12S.C57.c12_57_holds` (C12.57) and `F12S.Next.C56.c12_56_holds` (C12.56)
were proved in Lean for every m > 16,000,000: they give two equal cube labels in every window of 49m/500 for every
class digit outside the exception shapes 3P, 4P, 8P, 9P, 2^i, 3·2^i, 7·2^i and 9 ∣ m with m/9 a 2·3-smooth number,
and each of these shapes is closed above 9·10¹² by a whole-base row that is already a field (C12.16 with C12.15 E,
C12.32, C12.34, C12.13; m₆ = 1 by `smooth_rows'`; 7·2^i by the pair statement `c12_55s`). So `c12_55_holds'` has
exactly the type of the field `c12_55` of `Remaining3` and uses neither `In55` nor `c12_55f`, `c12_43L0`,
`c12_55n`.

Statements and proofs copied unchanged from the compiled sketch `F12S/sketch/NoC55f.lean` §1; only the namespace
differs (`F12S.C55` here, `F12S.Round5` there). The fourth import (`F12S.Next.Assembly59`, for `eleven_split`,
`nine_three_empty`, `window_of_window12`) is not in the blueprint's list: the sketch had it through `F12S.Remaining7`.
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-! ## 1. The level above 9·10¹² without `In55` -/

/-- the type of the field `c12_39` -/
abbrev F39 : Prop := ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)
/-- the type of the field `c12_45` -/
abbrev F45 : Prop := ∀ i j, 3 ≤ i → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)
/-- the type of the field `c12_55s` -/
abbrev F55s : Prop := ∀ i n u v a c, 41 ≤ i → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < 7 * 2 ^ i + 1 →
    c < 7 * 2 ^ i + 1 →
    Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
    ¬ (7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) ∧ ¬ (7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7)

/-- `F12S.C55.smooth_rows` with the two fields of `In55` it uses given explicitly (same proof) -/
theorem smooth_rows' (W : Rows) (I : In59) (c39 : F39) (c45 : F45) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m)
    (hA : Adm m) (h : m6 m = 1) : NoTwoRun (m + 1) := by
  obtain ⟨i, j, rfl⟩ := m6_one (by omega) h
  have h16 : 16000000 < 2 ^ i * 3 ^ j := by omega
  rcases Nat.lt_or_ge i 3 with hi | hi
  · interval_cases i
    · simp only [pow_zero, one_mul] at h16 ⊢
      exact shape_pow3 I h16
    · exact (shape_2pow3 (k := j) (by simpa using hA)).elim
    · rw [show (2 : ℕ) ^ 2 = 4 by norm_num] at h16 ⊢
      exact shape_4pow3 I h16
  · rcases Nat.lt_or_ge j 3 with hj | hj
    · interval_cases j
      · simp only [pow_zero, mul_one] at h16 ⊢
        exact shape_pow2 W h16 ⟨i, rfl⟩
      · rw [pow_one, mul_comm] at h16 ⊢
        exact shape_3pow2 I h16 ⟨i, rfl⟩
      · rw [show 2 ^ i * 3 ^ 2 = 9 * 2 ^ i by ring] at h16 ⊢
        have h20 : 20 < i := exp_gt (c := 9) (b := 2) (by norm_num) h16 (by norm_num)
        rcases Nat.lt_or_ge i 58 with h58 | h58
        · exact I.c12_40 i (by omega) (by omega)
        · exact c39 i h58
    · rcases Nat.lt_or_ge (2 ^ i * 3 ^ j) (10 ^ 16) with hb | hb
      · exact I.c12_46 i j hi hj h16 hb
      · exact c45 i j hi hj hb

/-- a long class digit above 9·10¹² at m₆ ≠ 1: impossible, or the base is closed by a row. By C12.57 and
C12.56 (proved for every m > 16,000,000); the pair case g = 7 at 7·2^i is excluded by hypothesis. -/
theorem class_digit' (W : Rows) {m x Q : ℕ} {A τ : ℤ}
    (hm : 9 * 10 ^ 12 ≤ m) (hA : Adm m) (h6 : m6 m ≠ 1) (h1 : 1 ≤ x) (hx : x < m) (hL : Long (m + 1) x)
    (hR : Rel m x (gN m x) Q A τ) (hE : (gN m x, Q, τ.natAbs) ∈ ElevenT)
    (hpair : gN m x = 7 → IsGPow2 7 m → False) : NoTwoRun (m + 1) := by
  have hm12 : (9 : ℕ) * 10 ^ 12 = 9000000000000 := by norm_num
  have hm0 : 16000000 < m := by omega
  have h7 : 7 ≤ m6 m := m6_ge7 (by omega) hA h6
  rcases eleven_split _ _ _ hE with h6c | ⟨hg9, h9c⟩ | h93
  · -- the six classes of C12.57
    by_cases hE57 : Exc57 (gN m x) Q τ.natAbs m
    · rcases hE57 with ⟨_, h | h⟩ | ⟨_, h | h | h | h⟩ | ⟨_, h⟩ | ⟨hc, h⟩
      · exact shape_3P W hm0 h
      · have := m6_3pow2 h; omega
      · exact shape_4P W hm0 h
      · exact shape_8P W hm0 h
      · have := m6_pow2 h; omega
      · have := m6_3pow2 h; omega
      · exact shape_4P W hm0 h
      · simp only [Prod.mk.injEq] at hc
        exact (hpair hc.1 h).elim
    · exact absurd hL (not_long_of_window m x hm0 h1 hx
        (F12S.C57.c12_57_holds m x Q A τ hm0 hA h1 hx h6c hR hE57))
  · -- the four g = 9 classes of C12.56
    have h9 : 9 ∣ m := hg9 ▸ Nat.gcd_dvd_left m (x ^ 2)
    by_cases hc : Cond56 m
    · have hR9 : (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + τ := by
        have := hR; unfold Rel at this; rw [hg9] at this; exact_mod_cast this
      exact absurd hL (not_long_of_window m x hm0 h1 hx (window_of_window12 (by omega)
        (F12S.Next.C56.c12_56_holds m x Q A τ hm0 hA.1 hc h1 hx hg9 h9c hR9)))
    · -- m/9 prime: the row 9P; m/9 a 2·3-smooth number: m₆ = 1
      obtain ⟨r, rfl⟩ := h9
      have hr : (9 * r) / 9 = r := by omega
      simp only [Cond56, hr, not_and, not_exists] at hc
      by_cases hP : r.Prime
      · exact shape_9P W hm0 ⟨r, hP, rfl⟩
      have hs : ∀ p, p.Prime → p ∣ r → p = 2 ∨ p = 3 := by
        intro p pp pr
        by_contra hne
        exact hc (Dvd.intro r rfl) hP p pp pr (by omega) (by omega)
      obtain ⟨i, j, rfl⟩ := smooth23 (by omega) hs
      have := m6_le_of (m := 9 * (2 ^ i * 3 ^ j)) i (j + 2) 1 one_pos (by ring)
      omega
  · -- (9; 3; 27) is empty when 9 ∣ m
    simp only [Prod.mk.injEq] at h93
    obtain ⟨hg9, rfl, hτ⟩ := h93
    have h9 : 9 ∣ m := hg9 ▸ Nat.gcd_dvd_left m (x ^ 2)
    have hR9 : 3 * (x : ℤ) ^ 3 = 9 * m * A + τ := by
      have := hR; unfold Rel at this; rw [hg9] at this; exact_mod_cast this
    exact (nine_three_empty A τ h9 hg9 hR9 hτ).elim

/-- **C12.55's statement without `c12_55f`, `c12_43L0`, `c12_55n`**: exactly the type of the field `c12_55` -/
theorem c12_55_holds' (W : Rows) (I : In59) (c62 : F62) (c63i : F63i) (c39 : F39) (c45 : F45)
    (c55s : F55s) : ∀ m, 9 * 10 ^ 12 ≤ m → NoTwoRun (m + 1) := by
  intro m hm n ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩
  by_cases hA : Adm m
  swap
  · exact propV_holds (m + 1) n (by omega)
      (by simp only [Adm, not_and_or, not_not] at hA; rcases hA with h | h <;> simp_all) hN
  by_cases h6 : m6 m = 1
  · exact smooth_rows' W I c39 c45 hm hA h6 n ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩
  have hT : TwoRunNice (m + 1) n := ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩
  rcases long_run I (by omega) hu hv hac ha0 ha hc hd hN with ⟨hlen, hL, h1, hx⟩ | ⟨hlen, hL, h1, hx⟩
  · by_cases hcop : Nat.Coprime a m
    · exact absurd hL (c62 m a (by omega) h1 hx hcop)
    · obtain ⟨Q, A, τ, hR, -, hE⟩ := c63i m a (by omega) hA h1 hx (g_gt_one (by omega) hcop) hL
      by_cases h7 : gN m a = 7 ∧ IsGPow2 7 m
      · obtain ⟨i, hi⟩ := h7.2
        have h7a := h7.1
        subst hi
        exact absurd ⟨by omega, h7a⟩ (c55s i n u v a c (seven_range hm) hu hv hac ha0 ha hc hd hN).1
      · exact class_digit' W hm hA h6 h1 hx hL hR hE (fun p q => h7 ⟨p, q⟩) n hT
  · by_cases hcop : Nat.Coprime c m
    · exact absurd hL (c62 m c (by omega) h1 hx hcop)
    · obtain ⟨Q, A, τ, hR, -, hE⟩ := c63i m c (by omega) hA h1 hx (g_gt_one (by omega) hcop) hL
      by_cases h7 : gN m c = 7 ∧ IsGPow2 7 m
      · obtain ⟨i, hi⟩ := h7.2
        have h7c := h7.1
        subst hi
        exact absurd ⟨by omega, h7c⟩ (c55s i n u v a c (seven_range hm) hu hv hac ha0 ha hc hd hN).2
      · exact class_digit' W hm hA h6 h1 hx hL hR hE (fun p q => h7 ⟨p, q⟩) n hT

end F12S.C55
