import F12S.Remaining15
import R9Follow65o

/-!
# F12S.Remaining15n: `Remaining15` with `c12_65o` NARROWED to `m < 10⁹` (DRAFT, builder N, round-9 follow-on)

NOT COMPILED: waits for `Remaining15` (builder B's draft, itself waiting for `R9M3`). A proposal for the
integration after round 9's audit; nothing in `F12S/conj12s/` is changed.
`Remaining15n` holds the 16 fields of `Remaining15`, verbatim and in the same order, except that `c12_65o :
Lumen.UnitPairs.Ordinary` is replaced in place by `c12_65oS : F12S.R9.Field65oSmall` (the same statement for
`16·10⁶ ≤ m < 10⁹`). `c12_65o` is rebuilt by `F12S.R9.c12_65o_of_small` from `F12S.R9.c12_62_M3` and `c12_65oS`
(`r9-work/src/R9Follow65o.lean`). The hypothesis is narrowed, not discharged. The package remains a Lean check
of the assembly of conjecture 12, not a Lean proof of conjecture 12.
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- the fields of `Remaining15` (verbatim), with `c12_65o` narrowed to `c12_65oS` (below 10⁹); 16 fields -/
structure Remaining15n : Prop where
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
  /-- C12.65 (b) for the ordinary cases only, and only for m < 10⁹ (from 10⁹ on it is an instance of `c12_62`): |Z| = 1 with H ≤ 100 and |Z| = 2 with H ≤ 64; the two enlarged
  ranges are `Lumen.UnitPairs.wide`, Lean (pull request 142). The rest of the field `c12_65b` of `Remaining10`
  (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`) -/
  c12_65oS : F12S.R9.Field65oSmall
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
  /-- C12.39 (`contrib/lumen/nine-dyadic/`, pr54): written, checked twice + third check of its finite ingredient -/
  c12_39 : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)

/-- every field of `Remaining15` is a bare projection of `Remaining15n`, except `c12_65o`, which is rebuilt from
`c12_62_M3` (round 9) and the narrowed `c12_65oS` -/
theorem remaining15_of_remaining15n (R : Remaining15n) : Remaining15 where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_64 := R.c12_64
  c12_65o := F12S.R9.c12_65o_of_small F12S.R9.c12_62_M3 R.c12_65oS
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_41 := R.c12_41
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_39 := R.c12_39

/-- `Remaining15n` from `Remaining15`: nothing is strengthened -/
theorem remaining15n_of_remaining15 (R : Remaining15) : Remaining15n where
  c12_1 := R.c12_1
  c12_9 := R.c12_9
  c12_44 := R.c12_44
  c12_15E := R.c12_15E
  c12_16 := R.c12_16
  c12_32 := R.c12_32
  c12_34 := R.c12_34
  c12_13 := R.c12_13
  c12_64 := R.c12_64
  c12_65oS := F12S.R9.small_of_c12_65o R.c12_65o
  c12_67 := R.c12_67
  c12_68 := R.c12_68
  c12_41 := R.c12_41
  c12_35 := R.c12_35
  c12_40 := R.c12_40
  c12_39 := R.c12_39

/-- `Niceness.conj12` from the 16 hypotheses of `Remaining15n` alone -/
theorem conj12_of_remaining15n (R : Remaining15n) : Niceness.conj12 :=
  conj12_of_remaining15 (remaining15_of_remaining15n R)

end F12S

#print axioms F12S.conj12_of_remaining15n
#print axioms F12S.remaining15n_of_remaining15
