import R7IntH
import R8SFinal
import R8SLedgerRows

/-!
# R8SIntH (builder F, leg F-INT8): scratch compile of round 8's integration NOW

`Remaining14` = `Remaining13` minus `c12_55s` (17 fields, verbatim), on round 7's scratch `Remaining13` (`R7IntH`, on
builder D's scratch `Remaining12`, `R6IntH`). `c12_55s := F12S.R8.S.c12_55s_of_ledger C55.ledger55_holds hS6 hS7 hS8`:
the ledger is DISCHARGED (builder F's `ledger55_holds : Ledger55 rows55`, kernel-checked); the three stage theorems
are hypotheses (`IntS6`, `IntS7`, `IntS8` = the exact types of D's `hS6`, `hS7`, `hS8`, copied from `R8SFinal` by
`gen/gen_int8.py`). The outstanding round-6 facts of round 7 (`h69`, `rs`, `hrows_ok`, `hok`, `hrs`) stay
hypotheses as in `R7IntH`.
-/

namespace F12S.R8.S

open F12S Niceness

/-- the type of the hypothesis `hS6` of `c12_55s_of_ledger` (`R8SFinal`, builder D): frozen `stage_pass2` -/
def IntS6 : Prop :=
  ∀ {rows : List Row55}, Ledger55 rows → ∀ {i x : ℕ}, 41 ≤ i → 1 ≤ x → x < 7 * 2 ^ i →
      gN (7 * 2 ^ i) x = 7 →
      (KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) →
      ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
        ¬ KGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) ∧ ¬ JGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i))

/-- the type of `hS7`: primed `stage_cross'` (frozen + `1 ≤ u`, `1 ≤ v`) -/
def IntS7 : Prop :=
  ∀ {rows : List Row55}, Ledger55 rows → ∀ {i n u v a c : ℕ}, 41 ≤ i →
      Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
      a ≠ c → 1 ≤ a → a < 7 * 2 ^ i → 1 ≤ c → c < 7 * 2 ^ i → 1 ≤ u → 1 ≤ v →
      ((7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) → gN (7 * 2 ^ i) c = 7) ∧
        ((7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7) → gN (7 * 2 ^ i) a = 7)

/-- the type of `hS8`: frozen `stage_pair` -/
def IntS8 : Prop :=
  ∀ {rows : List Row55}, Ledger55 rows → ∀ {i n u v a c : ℕ}, 41 ≤ i →
      Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
      a ≠ c → 1 ≤ a → a < 7 * 2 ^ i → 1 ≤ c → c < 7 * 2 ^ i →
      gN (7 * 2 ^ i) a = 7 → gN (7 * 2 ^ i) c = 7 →
      E85 (7 * 2 ^ i) ≤ u → E85 (7 * 2 ^ i) ≤ v → False

/-- the field `c12_55s` from the kernel-checked ledger `ledger55_holds` (builder F) and the three stage theorems,
still hypotheses -/
theorem c12_55s_H (hS6 : IntS6) (hS7 : IntS7) (hS8 : IntS8) : Field55s :=
  c12_55s_of_ledger C55.ledger55_holds hS6 hS7 hS8

end F12S.R8.S

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- the fields of `Remaining13` other than `c12_55s` (verbatim); 17 fields -/
structure Remaining14 : Prop where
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
  /-- C12.64 (`contrib/lumen/unit-list/`, `contrib-checks/pr92/CHECK-A.md`): written with a ledger, checked
  twice. The form recorded in EXPERIMENTS (not A's sharpening t₀ ∈ {1, 8}, gcd(H_Z, 10) = 1). -/
  c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
    (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
        (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
    (21 ≤ t0 m x →
      (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
      (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64))
  /-- C12.65 (b) for the ordinary cases only: |Z| = 1 with H ≤ 100 and |Z| = 2 with H ≤ 64; the two enlarged
  ranges are `Lumen.UnitPairs.wide`, Lean (pull request 142). The rest of the field `c12_65b` of `Remaining10`
  (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`) -/
  c12_65o : Lumen.UnitPairs.Ordinary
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
  /-- C12.41 (`contrib/lumen/three-dyadic/`, pr58): contributed proof, checked twice -/
  c12_41 : ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)
  /-- C12.35 (`contrib/lumen/ternary-ends/`, pr48): e ≥ 19 written, 16–18 computed; checked three times -/
  c12_35 : ∀ e, 16 ≤ e → NoTwoRun (3 ^ e + 1)
  /-- C12.40 (`contrib/lumen/nine-bridge/`, pr56): necessary list + finite computation; checked twice -/
  c12_40 : ∀ i, 21 ≤ i → i ≤ 57 → NoTwoRun (9 * 2 ^ i + 1)
  /-- C12.62 (`contrib/lumen/two-lifts/`, pr88): written with a ledger, checked twice, third reading pr88 C -/
  c12_62 : ∀ m x, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x
  /-- C12.39 (`contrib/lumen/nine-dyadic/`, pr54): written, checked twice + third check of its finite ingredient -/
  c12_39 : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)

/-- `Remaining13` from `Remaining14` and the three stage theorems of round 8 -/
theorem remaining13_of_remaining14H (R : Remaining14) (hS6 : F12S.R8.S.IntS6) (hS7 : F12S.R8.S.IntS7)
    (hS8 : F12S.R8.S.IntS8) : Remaining13 where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_64 := R.c12_64
  c12_65o := R.c12_65o
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_41 := R.c12_41
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_62 := R.c12_62
  c12_39 := R.c12_39
  c12_55s := F12S.R8.S.c12_55s_H hS6 hS7 hS8

/-- every field of `Remaining14` is a projection of `Remaining13`: nothing is strengthened -/
theorem remaining14_of_remaining13 (R : Remaining13) : Remaining14 where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_64 := R.c12_64
  c12_65o := R.c12_65o
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_41 := R.c12_41
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_62 := R.c12_62
  c12_39 := R.c12_39

/-- `Niceness.conj12` from the 17 hypotheses of `Remaining14`, the outstanding round-6 facts and round 8's stages -/
theorem conj12_of_remaining14H (R : Remaining14) (h69 : F12S.R6.Field69) (rs : List F12S.R6.C69.Row69)
    (hrows_ok : ∀ e ∈ F12S.R6.rowsOf69 F12S.R6.C69.pp69 rs, e.1.OK e.2)
    (hok : F12S.R6.C69.completeOK rs = true)
    (hrs : rs.map F12S.R6.LC.survData = F12S.R6.LC.survData69)
    (hS6 : F12S.R8.S.IntS6) (hS7 : F12S.R8.S.IntS7) (hS8 : F12S.R8.S.IntS8) : Niceness.conj12 :=
  conj12_of_remaining13H (remaining13_of_remaining14H R hS6 hS7 hS8) h69 rs hrows_ok hok hrs

end F12S

#print axioms F12S.conj12_of_remaining14H
#print axioms F12S.remaining14_of_remaining13
#print axioms F12S.R8.S.c12_55s_H
