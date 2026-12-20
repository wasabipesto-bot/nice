import F12S.Next.Defs

/-!
# F12S.Next.Fields: the twelve new fields (`In59`, `In63`) and the kept rows (`Rows`), DESIGN-NEXT.md §1.2
(split from `F12S/sketch/Next.lean`, unchanged)
-/

namespace F12S.Next
open F12S F12S.C70 Niceness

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

end F12S.Next
