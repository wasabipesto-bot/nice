import R6IntH
import R7M3H

/-!
# R7IntH (builder F, leg F-INT7): scratch compile of round 7's integration NOW, the outstanding round-6 facts as
explicit hypotheses

The declarations of `pkg/F12S/Remaining13.lean` (structure `Remaining13`, 18 fields, verbatim; the two directions),
on builder D's scratch `Remaining12` (`R6IntH`), with `c12_63i := F12S.R7.c12_63i_M3_of69 rs hrows_ok hok hrs
R.c12_67 R.c12_68` (builder G's `R7M3H`). Outstanding, as hypotheses: the round-6 rows `rs` with `hrows_ok`
(D: `R6M3.rows69_ok`), `hok` (D: `R6.completeOK_rows69`), `hrs` (D: `R6Rows69All.rows69_survData`), and the field
`h69 : Field69` (D: `R6.c12_69_M3`). Round 7's own numeric facts are all discharged (C's `rows9_ok`, `resid9_rs9`,
`h9_rs9`; B's lines and cover). The final form is `R7IntM3` / `pkg/F12S/Remaining13.lean`.
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- the fields of `Remaining12` other than `c12_63i` (verbatim); 18 fields -/
structure Remaining13 : Prop where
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
  /-- C12.55, re-proof §5.3 (divisor-ranks §5.3 with C12.49 §§1–5 cited): at m = 7·2^i, i ≥ 41, a nice two-run
  number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs, C12.49's form);
  recorded inside C12.55 -/
  c12_55s : ∀ i n u v a c, 41 ≤ i → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < 7 * 2 ^ i + 1 → c < 7 * 2 ^ i + 1 →
    Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
    ¬ (7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) ∧ ¬ (7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7)

/-- `Remaining12` from `Remaining13` and the outstanding round-6 facts of the round-7 ledger -/
theorem remaining12_of_remaining13H (R : Remaining13) (rs : List F12S.R6.C69.Row69)
    (hrows_ok : ∀ e ∈ F12S.R6.rowsOf69 F12S.R6.C69.pp69 rs, e.1.OK e.2)
    (hok : F12S.R6.C69.completeOK rs = true)
    (hrs : rs.map F12S.R6.LC.survData = F12S.R6.LC.survData69) : Remaining12 where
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
  c12_63i := F12S.R7.c12_63i_M3_of69 rs hrows_ok hok hrs R.c12_67 R.c12_68
  c12_39 := R.c12_39
  c12_55s := R.c12_55s

/-- every field of `Remaining13` is a projection of `Remaining12`: nothing is strengthened -/
theorem remaining13_of_remaining12 (R : Remaining12) : Remaining13 where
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
  c12_55s := R.c12_55s

/-- `Niceness.conj12` from the 18 hypotheses of `Remaining13` and the outstanding round-6 facts -/
theorem conj12_of_remaining13H (R : Remaining13) (h69 : F12S.R6.Field69) (rs : List F12S.R6.C69.Row69)
    (hrows_ok : ∀ e ∈ F12S.R6.rowsOf69 F12S.R6.C69.pp69 rs, e.1.OK e.2)
    (hok : F12S.R6.C69.completeOK rs = true)
    (hrs : rs.map F12S.R6.LC.survData = F12S.R6.LC.survData69) : Niceness.conj12 :=
  conj12_of_remaining12 (remaining12_of_remaining13H R rs hrows_ok hok hrs) h69

end F12S

#print axioms F12S.conj12_of_remaining13H
#print axioms F12S.remaining13_of_remaining12
