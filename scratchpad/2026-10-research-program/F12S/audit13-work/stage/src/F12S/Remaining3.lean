import F12S.Remaining2
import F12S.Next.C0
import F12S.Next.C56
import F12S.C57.Final

/-!
# F12S.Remaining3: the theorem with the fields `c12_0`, `c12_56`, `c12_57` discharged

`Remaining3` holds 24 fields: the fields of `Remaining2` other than `c12_0`, `c12_56`, `c12_57`, copied verbatim with
their doc comments from `F12S/Remaining2.lean`. In `toRemaining2` every kept field is a bare projection, and the
three discharged fields are the proved theorems `Next.c12_0_holds` (`F12S/Next/C0.lean`), `Next.C56.c12_56_holds`
(`F12S/Next/C56.lean`) and `C57.c12_57_holds` (`F12S/C57/Final.lean`), so `Remaining3` has no field `c12_0`,
`c12_56` or `c12_57` at all. `in59` rebuilds the sub-structure `In59` field by field in the same way (every kept
field a bare projection). Nothing audited is edited.
-/

namespace F12S

open Niceness F12S.C70 F12S.Next

/-- the fields of `Remaining2` other than `c12_0`, `c12_56`, `c12_57` (verbatim) -/
structure Remaining3 : Prop where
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
  /-- C12.65 (a) (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`): written, checked twice -/
  c12_65a : ∀ m x (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → 1 ≤ |d| → |d| ≤ 5 →
    (m : ℤ) ∣ (x : ℤ) ^ 2 - d → 21 ≤ t0 m x → ¬ Long (m + 1) x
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
  /-- C12.55 (`contrib/lumen/divisor-ranks/`, pr76): conditional synthesis, logic checked twice, third reading
  pr76 C; ONE field at this level -/
  c12_55 : ∀ m, 9 * 10 ^ 12 ≤ m → NoTwoRun (m + 1)

namespace Remaining3

/-- the inputs of C12.59, field by field: `c12_0`, `c12_56`, `c12_57` the proved theorems, the rest bare
projections -/
theorem in59 (R : Remaining3) : In59 where
  c12_0 := F12S.Next.c12_0_holds
  c12_56 := F12S.Next.C56.c12_56_holds
  c12_57 := F12S.C57.c12_57_holds
  c12_41 := R.c12_41
  c12_58 := R.c12_58
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_38 := R.c12_38
  c12_46 := R.c12_46

/-- every kept field is a bare projection; `c12_0`, `c12_56`, `c12_57` are the proved theorems -/
theorem toRemaining2 (R : Remaining3) : Remaining2 where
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
  c12_65a := R.c12_65a
  c12_65b := R.c12_65b
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_69 := R.c12_69
  c12_0 := F12S.Next.c12_0_holds
  c12_56 := F12S.Next.C56.c12_56_holds
  c12_57 := F12S.C57.c12_57_holds
  c12_41 := R.c12_41
  c12_58 := R.c12_58
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_38 := R.c12_38
  c12_46 := R.c12_46
  c12_62 := R.c12_62
  c12_63i := R.c12_63i
  c12_55 := R.c12_55

end Remaining3

/-- `Niceness.conj12` from the 24 hypotheses of `Remaining3` -/
theorem conj12_of_remaining3 (R : Remaining3) : Niceness.conj12 := conj12_of_remaining2 R.toRemaining2

end F12S
