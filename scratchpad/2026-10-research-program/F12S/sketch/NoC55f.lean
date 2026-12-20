import F12S.Remaining7

/-!
# Round 5 sketch: `conj12` without the hypothesis `c12_55f` (a bypass, not a proof of that field)

`F12S.C55.class_digit` closes the class (4; 2; 16) with the field `c12_55f` (C12.55, re-proof §5.2). Since then
`F12S.C57.c12_57_holds` (C12.57) and `F12S.Next.C56.c12_56_holds` (C12.56) were proved in Lean for EVERY
m > 16,000,000. They give two equal cube labels in every window of 49m/500 for every class digit outside the
exception shapes 3P, 4P, 8P, 9P, 2^i, 3·2^i, 7·2^i and 9 ∣ m with m/9 a 2·3-smooth number, and each of these shapes
is closed above 9·10¹² by a whole-base row that is already a field (C12.16 with C12.15 E, C12.32, C12.34, C12.13;
m₆ = 1 by `smooth_rows`; 7·2^i by the pair statement `c12_55s`). So the level above 9·10¹² needs neither
`c12_55f` nor the two discharged fields `c12_43L0` and `c12_55n`.

Everything below is proved (no `sorry`): `c12_55_holds'` has exactly the type of the field `c12_55` of
`Remaining3`, and `conj12_of_remaining8 : Remaining8 → Niceness.conj12` where `Remaining8` is `Remaining7`
without `c12_55f` (25 fields, copied verbatim). `f62_of_units` records that the field `c12_62` follows from
`c12_64`, `c12_65b` and the proved `c12_65a` (see DESIGN-ROUND5.md Part 2 for why that removal is cosmetic), and
`c12_55f_of_shapes` that the field `c12_55f` itself is open only at the shapes 4P, 8P, 2^i, 3·2^i.

Compiled on eventeo in `~/research/f12s-design5/` against a copy of `~/research/f12s-audit7/build/`.
-/

namespace F12S.Round5

open Niceness F12S F12S.C70 F12S.Next F12S.C55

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

/-! ## 2. `Remaining8`: the fields of `Remaining7` other than `c12_55f` (verbatim) -/

/-- the fields of `Remaining7` other than `c12_55f` (verbatim; 25 fields) -/
structure Remaining8 : Prop where
  /-- C12.1 (`DAN12/C12/`): exact computation, two programs (C12.1, C12.7), b % 5 ≠ 1 as run -/
  c12_1 : ∀ b n, 2 ≤ b → b ≤ 100000 → b % 5 ≠ 1 → TwoRunNice b n → b = 10 ∧ n = 69
  /-- C12.9 (`PUSH24/XII6/run1e6/`): exact computation, one program; 5,309 bases re-run by C12.27 -/
  c12_9 : ∀ b, 100001 ≤ b → b ≤ 1000000 → b % 5 ≠ 1 → NoTwoRun b
  /-- C12.44 (`PUSH24/XII6/anvil/RESULT.md`): exact computation, one cluster run; partial re-runs -/
  c12_44 : ∀ b, 1000001 ≤ b → b ≤ 16000000 → b % 5 ≠ 1 → NoTwoRun b
  /-- C12.15 Theorem E (`PUSH24/XII12/`): written with a computation (136,035,453 witnesses), checked twice +
  third reading -/
  c12_15E : ∀ P, P.Prime → 631 ≤ P → ∀ x, K3 P x →
    JLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1) ∧ KLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1)
  /-- C12.16 (`PUSH24/XII13/`): written with computations (range A, bridge, X, X₂), checked three times;
  conditional on (H) -/
  c12_16 : ∀ P, P.Prime → 3700000 ≤ P → HypH P → NoTwoRun (3 * P + 1)
  /-- C12.32 (`contrib/lumen/four-bridge/`): contributed, written, checked twice -/
  c12_32 : ∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1)
  /-- C12.34 (`contrib/lumen/eight-bridge/`): contributed, written, checked twice (pairs form) -/
  c12_34 : ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)
  /-- C12.13 (`PUSH24/XII10/`, XII9 Cor. 5 below 1,777,778): written with computations, checked three times -/
  c12_13 : ∀ P, P.Prime → 1000000 ≤ P → NoTwoRun (9 * P + 1)
  /-- C12.37 (`contrib/lumen/smooth-ends/`): e ≥ 30 written, 24 ≤ e ≤ 29 exhaustive computation re-run;
  checked three times -/
  c12_37 : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1)
  /-- C12.64 (`contrib/lumen/unit-list/`, `contrib-checks/pr92/CHECK-A.md`): written with a ledger, checked
  twice. The form recorded in EXPERIMENTS (not A's sharpening t₀ ∈ {1, 8}, gcd(H_Z, 10) = 1). -/
  c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
    (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
        (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
    (21 ≤ t0 m x →
      (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
      (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64))
  /-- C12.65 (b) (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`): written with an exact
  certificate (68,027,880 rows) run twice; inside: Lemma T, C12.60, C12.62 -/
  c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
     (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
    ¬ Long (m + 1) x
  /-- C12.67 (`contrib/lumen/phase-box/`, `contrib-checks/pr98/CHECK-A.md`): written with a ledger, checked
  twice; uses C12.66 inside -/
  c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
      (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ)
  /-- C12.68 (`contrib/lumen/box-descent/`, `contrib-checks/pr100/CHECK-A.md`): written with a calculation,
  checked twice -/
  c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
    Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
    InTable (gN m x) (dN m x) Q u.natAbs
  /-- C12.69 (`contrib/lumen/progression-grid/`, `contrib-checks/pr102/CHECK-A.md` §Statement): written, ledger
  + certificate, checked twice; not in Lean -/
  c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU
  /-- C12.41 (`contrib/lumen/three-dyadic/`, pr58): contributed proof, checked twice -/
  c12_41 : ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)
  /-- C12.58 (`contrib/lumen/seven-dyadic/`, pr82): proof with a finite computation re-run here, checked twice -/
  c12_58 : ∀ i, 22 ≤ i → i ≤ 43 → NoTwoRun (7 * 2 ^ i + 1)
  /-- C12.35 (`contrib/lumen/ternary-ends/`, pr48): e ≥ 19 written, 16–18 computed; checked three times -/
  c12_35 : ∀ e, 16 ≤ e → NoTwoRun (3 ^ e + 1)
  /-- C12.40 (`contrib/lumen/nine-bridge/`, pr56): necessary list + finite computation; checked twice -/
  c12_40 : ∀ i, 21 ≤ i → i ≤ 57 → NoTwoRun (9 * 2 ^ i + 1)
  /-- C12.38 (`contrib/lumen/mixed-bridge/`, pr52): written + end enumeration j = 14…18; checked twice -/
  c12_38 : ∀ j, 14 ≤ j → NoTwoRun (4 * 3 ^ j + 1)
  /-- C12.46 (`contrib/lumen/smooth-bridge/`, pr62): proof with a finite computation re-run in full; checked twice -/
  c12_46 : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 →
    NoTwoRun (2 ^ i * 3 ^ j + 1)
  /-- C12.62 (`contrib/lumen/two-lifts/`, pr88): written with a ledger, checked twice, third reading pr88 C -/
  c12_62 : ∀ m x, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x
  /-- C12.63 (i) (`contrib/lumen/spaced-lifts/`, pr90): written with a finite calculation, checked twice -/
  c12_63i : ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT
  /-- C12.39 (`contrib/lumen/nine-dyadic/`, pr54): written, checked twice + third check of its finite ingredient -/
  c12_39 : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)
  /-- C12.45 (`contrib/lumen/smooth-interior/`, pr60): written, checked three times -/
  c12_45 : ∀ i j, 3 ≤ i → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)
  /-- C12.55, re-proof §5.3 (divisor-ranks §5.3 with C12.49 §§1–5 cited): at m = 7·2^i, i ≥ 41, a nice two-run
  number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs, C12.49's form);
  recorded inside C12.55 -/
  c12_55s : ∀ i n u v a c, 41 ≤ i → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < 7 * 2 ^ i + 1 → c < 7 * 2 ^ i + 1 →
    Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
    ¬ (7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) ∧ ¬ (7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7)

namespace Remaining8

theorem rows (R : Remaining8) : Rows where
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_37 := R.c12_37

theorem in59 (R : Remaining8) : In59 where
  c12_0 := F12S.Next.c12_0_holds
  c12_56 := F12S.Next.C56.c12_56_holds
  c12_57 := F12S.C57.c12_57_holds
  c12_41 := R.c12_41
  c12_58 := R.c12_58
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_38 := R.c12_38
  c12_46 := R.c12_46

/-- `Remaining3` from `Remaining8`: 22 bare projections, `c12_65a` the proved theorem, `c12_55` by
`c12_55_holds'` -/
theorem toRemaining3 (R : Remaining8) : Remaining3 where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_37 := R.c12_37
  c12_64 := R.c12_64
  c12_65a := c12_65a_holds
  c12_65b := R.c12_65b
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_69 := R.c12_69
  c12_41 := R.c12_41
  c12_58 := R.c12_58
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_38 := R.c12_38
  c12_46 := R.c12_46
  c12_62 := R.c12_62
  c12_63i := R.c12_63i
  c12_55 := c12_55_holds' R.rows R.in59 R.c12_62 R.c12_63i R.c12_39 R.c12_45 R.c12_55s

end Remaining8

/-- `Niceness.conj12` from the 25 hypotheses of `Remaining8` (`Remaining7` without `c12_55f`) -/
theorem conj12_of_remaining8 (R : Remaining8) : Niceness.conj12 := conj12_of_remaining3 R.toRemaining3

/-- every hypothesis of `Remaining8` is a hypothesis of `Remaining7`: nothing is added -/
theorem remaining8_of_remaining7 (R : Remaining7) : Remaining8 where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_37 := R.c12_37
  c12_64 := R.c12_64
  c12_65b := R.c12_65b
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_69 := R.c12_69
  c12_41 := R.c12_41
  c12_58 := R.c12_58
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_38 := R.c12_38
  c12_46 := R.c12_46
  c12_62 := R.c12_62
  c12_63i := R.c12_63i
  c12_39 := R.c12_39
  c12_45 := R.c12_45
  c12_55s := R.c12_55s

/-! ## 3. A remark in Lean: the field `c12_62` follows from `c12_64`, `c12_65b` and the proved `c12_65a` -/

/-- the units from 10⁹ (the type of `c12_62`) from the unit list and the cube residuals from 16,000,000:
the argument of `F12S.unit_not_long` with its three inputs explicit -/
theorem f62_of_units (R : Remaining8) : F62 := by
  intro m x hm9 hx1 hxm hc hL
  have hm : 16000000 ≤ m := by norm_num at hm9; omega
  obtain ⟨hsmall, hbig⟩ := R.c12_64 m x hm hx1 hxm hc hL
  by_cases ht : t0 m x ≤ 20
  · obtain ⟨Z, hZ, hdvd, h1, h2⟩ := hsmall ht
    refine R.c12_65b m x Z hm hx1 hxm hc hZ ?_ hL
    have hZ' : Z = 1 ∨ Z = -1 ∨ Z = 2 ∨ Z = -2 := by simpa using hZ
    rcases hZ' with rfl | rfl | rfl | rfl
    · exact Or.inr (Or.inl ⟨rfl, h1 rfl, hdvd⟩)
    · exact Or.inr (Or.inl ⟨rfl, h1 rfl, hdvd⟩)
    · exact Or.inr (Or.inr (Or.inr ⟨rfl, h2 rfl, hdvd⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨rfl, h2 rfl, hdvd⟩))
  · have ht' : 21 ≤ t0 m x := by omega
    rcases hbig ht' with ⟨N, hN1, hN5, hd | hd⟩ | ⟨Z, hZ, hH⟩ | ⟨Z, hZ, hH⟩
    · have hab : |N| = N := abs_of_pos (by omega)
      exact c12_65a_holds m x N hm hx1 hxm hc (by rw [hab]; exact hN1) (by rw [hab]; exact hN5) hd ht' hL
    · have hab : |(-N)| = N := by rw [abs_neg]; exact abs_of_pos (by omega)
      exact c12_65a_holds m x (-N) hm hx1 hxm hc (by rw [hab]; exact hN1) (by rw [hab]; exact hN5)
        (by rwa [sub_neg_eq_add]) ht' hL
    · have hZ' : Z = 1 ∨ Z = -1 := by simpa using hZ
      rcases hZ' with rfl | rfl
      · exact R.c12_65b m x 1 hm hx1 hxm hc (by simp) (Or.inl ⟨rfl, hH⟩) hL
      · exact R.c12_65b m x (-1) hm hx1 hxm hc (by simp) (Or.inl ⟨rfl, hH⟩) hL
    · have hZ' : Z = 2 ∨ Z = -2 := by simpa using hZ
      rcases hZ' with rfl | rfl
      · exact R.c12_65b m x 2 hm hx1 hxm hc (by simp) (Or.inr (Or.inr (Or.inl ⟨rfl, hH⟩))) hL
      · exact R.c12_65b m x (-2) hm hx1 hxm hc (by simp) (Or.inr (Or.inr (Or.inl ⟨rfl, hH⟩))) hL

/-! ## 4. A remark in Lean: what is left of the field `c12_55f` itself after C12.57 -/

/-- the statement of the field `c12_55f` holds as soon as it holds at the four shapes m = 4P, 8P, 2^i, 3·2^i:
everywhere else it is `F12S.C57.c12_57_holds` (two equal cube labels in every window of 49m/500) -/
theorem c12_55f_of_shapes
    (h : ∀ m x (A τ : ℤ), 9 * 10 ^ 12 ≤ m → Adm m → 1 ≤ x → x < m → gN m x = 4 → Rel m x 4 2 A τ →
      τ.natAbs = 16 → Int.gcd 2 A = 1 → (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m) →
      ¬ Long (m + 1) x) :
    ∀ m x (A τ : ℤ), 9 * 10 ^ 12 ≤ m → Adm m → 1 ≤ x → x < m → gN m x = 4 →
      Rel m x 4 2 A τ → τ.natAbs = 16 → Int.gcd 2 A = 1 → ¬ Long (m + 1) x := by
  intro m x A τ hm hA h1 hx hg hR hτ hA2
  have hm12 : (9 : ℕ) * 10 ^ 12 = 9000000000000 := by norm_num
  have hm0 : 16000000 < m := by omega
  have hR' : Rel m x (gN m x) 2 A τ := by rw [hg]; exact hR
  by_cases hE : Exc57 (gN m x) 2 τ.natAbs m
  · rw [hg, hτ] at hE
    rcases hE with ⟨hc, _⟩ | ⟨_, hs⟩ | ⟨hc, _⟩ | ⟨hc, _⟩
    · exact absurd hc (by decide)
    · exact h m x A τ hm hA h1 hx hg hR hτ hA2 hs
    · exact absurd hc (by decide)
    · exact absurd hc (by decide)
  · have h6 : (gN m x, 2, τ.natAbs) ∈ Six := by rw [hg, hτ]; decide
    exact not_long_of_window m x hm0 h1 hx (F12S.C57.c12_57_holds m x 2 A τ hm0 hA h1 hx h6 hR' hE)

end F12S.Round5

#print axioms F12S.Round5.c12_55_holds'
#print axioms F12S.Round5.conj12_of_remaining8
#print axioms F12S.Round5.f62_of_units
#print axioms F12S.Round5.c12_55f_of_shapes
