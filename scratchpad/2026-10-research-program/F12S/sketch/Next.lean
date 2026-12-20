import F12S.Remaining

/-!
# Skeleton for DESIGN-NEXT.md Part 1: `c12_59` and `c12_63` from their own inputs.
Statements only; `sorry` marks the legs. Compiled against the built package (`~/research/f12s-c70a/build`).
-/

namespace F12S.Next
open F12S F12S.C70 Niceness

/-! ## 1. New definitions -/

/-- `m = G·2^i` -/
def IsGPow2 (G m : ℕ) : Prop := ∃ i, m = G * 2 ^ i

/-- the six classes of C12.57 as `(g; Q; T)` -/
def Six : List (ℕ × ℕ × ℕ) := [(3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64)]

/-- the four g = 9 classes of C12.56 as `(Q, T)`; (9; 3; 27) is empty when 9 ∣ m -/
def NineCls : List (ℕ × ℕ) := [(1,27), (1,54), (2,27), (2,54)]

/-- C12.57's exception table, row by row (P prime) -/
def Exc57 (g Q T m : ℕ) : Prop :=
  ((g, Q, T) = (3,1,9) ∧ (IsGP 3 m ∨ IsGPow2 3 m)) ∨
  (((g, Q, T) = (4,1,8) ∨ (g, Q, T) = (4,2,16)) ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m)) ∨
  ((g, Q, T) = (4,1,16) ∧ IsGP 4 m) ∨
  ((g, Q, T) = (7,1,49) ∧ IsGPow2 7 m)

/-- C12.56's hypothesis on m: 9 ∣ m and m/9 composite with a prime factor other than 2 and 3 -/
def Cond56 (m : ℕ) : Prop :=
  9 ∣ m ∧ ¬ (m / 9).Prime ∧ ∃ p, p.Prime ∧ p ∣ m / 9 ∧ p ≠ 2 ∧ p ≠ 3

/-- the window of C12.56: two equal labels in every m/12 consecutive positions -/
def Window12 (m X : ℤ) : Prop :=
  ∀ a : ℤ, ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 12 * (j - a) < m ∧ lab m X i = lab m X j

/-! ## 2. The new fields -/

/-- the inputs of C12.59 that are not already fields of `Remaining` -/
structure In59 : Prop where
  /-- C12.0 / [C12] (XII2 §0; `DAN12/C12/SKETCH.md`): the reduction to the two ends; written, read many times -/
  c12_0 : ∀ b n u v a c, 3 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → Nice b n →
    u + v = Lw b ∧ JGe b c v ∧ KGe b a u
  /-- C12.56 (`contrib/lumen/nine-translates/`, `contrib-checks/pr78/`): class-conditional, collision step in Lean,
  checked twice -/
  c12_56 : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → ¬ 5 ∣ m → Cond56 m → 1 ≤ x → x < m → gN m x = 9 →
    (Q, T.natAbs) ∈ NineCls → (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + T → Window12 m ((x : ℤ) ^ 3)
  /-- C12.57 (`contrib/lumen/six-classes/`, `contrib-checks/pr80/`): class-conditional, checked twice -/
  c12_57 : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    (gN m x, Q, T.natAbs) ∈ Six → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T →
    ¬ Exc57 (gN m x) Q T.natAbs m → Window m ((x : ℤ) ^ 3)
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

/-- the inputs of C12.63 (ii) besides C12.59 and Proposition V -/
structure In63 : Prop where
  /-- C12.62 (`contrib/lumen/two-lifts/`, pr88): written with a ledger, checked twice, third reading pr88 C -/
  c12_62 : ∀ m x, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x
  /-- C12.63 (i) (`contrib/lumen/spaced-lifts/`, pr90): written with a finite calculation, checked twice -/
  c12_63i : ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT
  /-- C12.55 (`contrib/lumen/divisor-ranks/`, pr76): conditional synthesis, logic checked twice, third reading
  pr76 C; ONE field at this level -/
  c12_55 : ∀ m, 9 * 10 ^ 12 ≤ m → NoTwoRun (m + 1)

/-- the whole-base rows C12.59 uses that are already fields of `Remaining` (copied verbatim there) -/
structure Rows : Prop where
  c12_15E : ∀ P, P.Prime → 631 ≤ P → ∀ x, K3 P x →
    JLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1) ∧ KLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1)
  c12_16 : ∀ P, P.Prime → 3700000 ≤ P → HypH P → NoTwoRun (3 * P + 1)
  c12_32 : ∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1)
  c12_34 : ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)
  c12_13 : ∀ P, P.Prime → 1000000 ≤ P → NoTwoRun (9 * P + 1)
  c12_37 : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1)

/-! ## 3. The assembly lemmas of C12.59 -/

/-- [C12] gives a digit ≤ m with a long end -/
theorem long_digit (I : In59) {m n : ℕ} (hm : 16000000 < m) (hT : TwoRunNice (m + 1) n) :
    ∃ x, x ≤ m ∧ Long (m + 1) x := by
  sorry

/-- a long digit is neither 0 nor m (`endpoints`) -/
theorem long_digit_range {m x : ℕ} (hm : 16000000 < m) (hx : x ≤ m) (hL : Long (m + 1) x) :
    1 ≤ x ∧ x < m := by
  sorry

/-- (9; 3; 27) is empty when 9 ∣ m -/
theorem nine_three_empty {m x : ℕ} (A τ : ℤ) (h9 : 9 ∣ m) (hg : gN m x = 9)
    (hR : 3 * (x : ℤ) ^ 3 = 9 * m * A + τ) (hτ : τ.natAbs = 27) : False := by
  sorry

/-- the eleven split into the six of C12.57, the four of C12.56 and (9; 3; 27) -/
theorem eleven_split (g Q T : ℕ) (h : (g, Q, T) ∈ ElevenT) :
    (g, Q, T) ∈ Six ∨ (g = 9 ∧ (Q, T) ∈ NineCls) ∨ (g, Q, T) = (9, 3, 27) := by
  simp only [ElevenT, List.mem_cons, List.mem_nil_iff, Prod.mk.injEq, or_false] at h
  rcases h with h | h | h | h | h | h | h | h | h | h | h <;> obtain ⟨rfl, rfl, rfl⟩ := h <;> decide

theorem window_of_window12 {m X : ℤ} (hm : 0 < m) (h : Window12 m X) : Window m X := by
  intro a
  obtain ⟨i, j, h1, h2, h3, h4⟩ := h a
  exact ⟨i, j, h1, h2, by omega, h4⟩

/-- n has no prime factor other than 2 and 3 → n = 2^i·3^j -/
theorem smooth23 {n : ℕ} (hn : 0 < n) (h : ∀ p, p.Prime → p ∣ n → p = 2 ∨ p = 3) :
    ∃ i j, n = 2 ^ i * 3 ^ j := by
  sorry

/-- C12.57's exception shapes are closed by the whole-base rows in 16·10⁶ < m < 9·10¹² -/
theorem exc57_closed (W : Rows) (I : In59) {g Q T m : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12)
    (hA : Adm m) (h : Exc57 g Q T m) : NoTwoRun (m + 1) := by
  sorry

/-- C12.56's excluded shapes (9 ∣ m, m/9 prime or 2^i·3^j) are closed by the whole-base rows -/
theorem exc56_closed (W : Rows) (I : In59) {m : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12)
    (hA : Adm m) (h9 : 9 ∣ m) (h : ¬ Cond56 m) : NoTwoRun (m + 1) := by
  sorry

/-- a class digit has no long end unless the base is closed by a row -/
theorem class_digit_short (W : Rows) (I : In59) {m x : ℕ} (hm : 16000000 < m) (hm' : m < 9 * 10 ^ 12)
    (hA : Adm m) (h1 : 1 ≤ x) (hx : x < m) (hC : InClasses m x) :
    ¬ Long (m + 1) x ∨ NoTwoRun (m + 1) := by
  sorry

/-- **C12.59 from its own inputs**: exactly the field's type -/
theorem c12_59_holds (W : Rows) (I : In59) : ∀ m, 16000000 < m → m < 9 * 10 ^ 12 → Adm m →
    (∀ x, x ≤ m → Long (m + 1) x → InClasses m x) → NoTwoRun (m + 1) := by
  intro m hm hm' hA hcls n hT
  obtain ⟨x, hxm, hL⟩ := long_digit I hm hT
  obtain ⟨h1, hx⟩ := long_digit_range hm hxm hL
  rcases class_digit_short W I hm hm' hA h1 hx (hcls x hxm hL) with h | h
  · exact h hL
  · exact h n hT

/-! ## 4. C12.63 (ii) from its own inputs -/

theorem c12_63_holds (W : Rows) (I : In59) (J : In63) : ∀ m, 10 ^ 9 ≤ m → NoTwoRun (m + 1) := by
  intro m hm
  by_cases h9 : 9 * 10 ^ 12 ≤ m
  · exact J.c12_55 m h9
  by_cases hA : Adm m
  · refine c12_59_holds W I m (by omega) (by omega) hA ?_
    intro x hxm hL
    obtain ⟨h1, hx⟩ := long_digit_range (by omega) hxm hL
    by_cases hc : Nat.Coprime x m
    · exact absurd hL (J.c12_62 m x hm h1 hx hc)
    · obtain ⟨Q, A, τ, hR, hg, hmem⟩ :=
        J.c12_63i m x hm hA h1 hx (g_gt_one (by omega) hc) hL
      sorry -- Q ≥ 1 from the list, gcd symmetry: `InClasses`
  · intro n ⟨u, v, a, c, _, _, _, _, _, _, _, hN⟩
    exact propV_holds (m + 1) n (by omega)
      (by simp only [Adm, not_and_or, not_not] at hA; rcases hA with h | h <;> simp_all) hN

/-! ## 5. The next `Remaining` -/

/-- `Remaining` without `c12_59`, `c12_63`, with the twelve primitive inputs (here as two sub-structures) -/
structure Remaining2 : Prop where
  base : Remaining   -- stands for the 15 kept fields, copied verbatim in the package
  in59 : In59
  in63 : In63

/-- the rows, by bare projection (never from `c12_59` or `c12_63`) -/
theorem rows (R : Remaining2) : Rows :=
  ⟨R.base.c12_15E, R.base.c12_16, R.base.c12_32, R.base.c12_34, R.base.c12_13, R.base.c12_37⟩

/-- in the package: a structure of 15 + 12 fields; `toRemaining` assigns each kept field by bare projection and
`c12_59 := c12_59_holds …`, `c12_63 := c12_63_holds …` -/
theorem conj12_of_remaining2 (R : Remaining2) : Niceness.conj12 :=
  conj12_of_remaining { R.base with
    c12_59 := c12_59_holds (rows R) R.in59
    c12_63 := c12_63_holds (rows R) R.in59 R.in63 }

end F12S.Next
