# PR 140 (`four-three`), referee A: before the proof

(Honest note: I had read the NOTES.md proof sketch and the Lean files once, while locating the statement and
the imports, before writing this. What follows is my own statement and plan.)

## Statement, every quantifier

Let G be the conjunction of the six `Remaining10` fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`,
`c12_63i`, each exactly as typed in `F12S/Remaining10.lean`. Claim: G implies

  for every natural j ≥ 14, with m = 4·3^j and b = m + 1: there is no n such that the base-b digits of n are
  two runs (v copies of c then u copies of a, a ≠ c, a ≠ 0, u, v ≥ 1) and n is nice in base b
  (`NoTwoRun (4*3^j+1)`, the field `c12_38`).

Via the package's `long_digit`, this reduces to: for all j ≥ 14 and all x ≤ m, ¬ `Long (m+1) x` (no digit has
an end of length ≥ ⌈m/10⌉ at either end).

## What would refute it

- In Lean terms nothing can "refute" it if it compiles: the risks are (a) the theorem's type is not exactly
  the field's type (wrong base, j range, quantifier), (b) a hypothesis stronger than the six fields leaks in
  (an axiom, `sorry`, a use of `c12_38` itself, of PR 138's conclusions or of `c12_70_holds`), (c) a field
  used in a stronger form than recorded (impossible inside Lean if the types match syntactically),
  (d) the build is not against our package (a narrowed copy of definitions that differs).
- Mathematically: a digit x of base 4·3^j + 1, j ≥ 14, with an end ≥ ⌈m/10⌉. If the six fields hold, the list
  x = (m/6)r + d, d ∈ {±2, ±3}, must contain every such x; a long end at one of these would refute it.

## Small exact cases

- j = 14 … 20: for each of the 24 in-range candidates and both ends, find by exact digits two equal labels
  inside the end window (cube–cube at gap m/18 or m/36, or square–cube), independently of the contribution.
- The six d = ±3, r odd digits: my own affine witnesses (square address / cube position / label as
  functions of t, m = 972(2t+1)), validated against big-integer labels at many t, then proved in Lean.

## Where a proof of this shape is weakest

- The reduction to the 24 candidates: does it use only what the six fields give at m = 4·3^j (5 ∤ m,
  m ≡ 0 mod 4 so `Adm`), and the C12.69 / C12.63 (i) split at 10⁹ (j ≤ 16 below, j ≥ 17 above)?
- Uniformity in j: the six odd-r digits need a certificate for every j; a generated file (`OddCert.lean`,
  produced by a contributed script, not in the directory) carries that part. That file must be produced by
  my own code, or this part is not compiled.
- Rotation-argument size inequalities near the bottom (m = 19,131,876 vs the 19,000,000 used).
