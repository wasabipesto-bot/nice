# The bridge and X₂ of C12.16, a full second run by an independent program (2026-12-19)

**Recorded by the director from the verifier's returned text** (the harness declined the verifier's own write of
this file; the wording below is the verifier's, lightly arranged; the programs, comparison files and outputs in
this directory are the verifier's own). Time of recording: 2026-12-19 13:11 UTC.

## Verdict

The finite statements are enough, and the verifier's own program reproduced both computations in full. Every
recorded total matches exactly, and so does the X₂ digit-list hash. Nothing is undecided; no difference found.

## The reasoning

Write b = 3M + 1, m = 3M, E = ⌈7m/100⌉, for prime M with 10,819,336 ≤ M < 44,184,955. Two statements must hold:

- **(BR)** Every x with 0 < x < m, 3 ∤ x, x ∉ {1, 2, m − 1, m − 2} and x³ ≡ ±τ (mod m), for some τ among the 15
  values whose threshold exceeds M, has J(x) ≤ E − 1 and K(x) ≤ E − 1.
- **(X2)** Every such x in the 49 classes listed at 7,875,024 that violates P* has the same two bounds.

Why that suffices: Proposition A at 7,875,024 handles digits outside the classes, and Theorem A3 handles 3 | x.
Theorem B(a) covers |τ(x)| ≥ 23, which needs M ≥ 10,819,336, exactly where the range starts. Theorems A1 and B(b)
cover small τ above its threshold. Lemma E covers 1, 2, m − 1 and m − 2. Then the argument of §10 of
`PUSH24/XII13/PROOF.md` finishes, as in range A.

X₂ is complete because M divides the nonzero integer q⁰²ν³ − r³τ₀². That integer is below 10,819,336², so it has
at most one prime factor that large.

**It rests on inputs not re-proved here:** (H); Proposition A; Theorems A1, A3 and B, **with floating-point
thresholds whose relative margins go down to about 10⁻⁹**; Lemma E and Theorem D; [C12] and [X8.2c]; Theorem C
and Computation X, for M ≥ 44,184,955. The 49-class list was recomputed: the same list.

## The run

The whole bridge range, 13:04:52–13:05:37 UTC on 2026-12-19, plus X₂ in full. Program `bridge2.c`; the version
that ran is saved as `bridge2_run.c`.

| | second run = recorded run |
|---|---|
| Bridge primes / digits / primes with no digit | 1,956,491 / 24,414,730 / 70,978 |
| Bridge cube digits computed | 708,605,213 |
| X₂ integers / zeros / triples | 1,226,274 / 84 / 150,224 |
| X₂ primes / digits | 126,026 / 262,254 |
| X₂ smallest / largest M | 10,819,643 / 36,203,714,791 |
| X₂ digit-list hash (FNV) | 21e01181e2069c6d |
| X₂ cube digits computed | 7,824,782 |
| Undecided digit-ends | 0 |

The bridge can be compared by totals only: the recorded run keeps just a hash of its per-base lines, and that
hash includes its own probe counts.

## Validation of the second program

- X₂ was re-derived by direct enumeration at every prime of the range, without factoring: identical (45,645
  primes, 96,528 digits; `cmpx2_range.txt`). At 7,123 primes above the range it also agrees (`cmpx2_above.txt`).
- A big-integer checker built from the definitions re-derived all 524,508 X₂ witnesses and 115,216 bridge
  witnesses at 3,895 primes, including both ends and every threshold: none wrong (`bwit.check`).
- Bridge lists matched brute force at 250 primes (`bbrute.out`).
- 3,400 digit queries up to M = 3.6·10¹⁰: no mismatch (`digcmp.out`).

## Not checked

The proofs of the inputs named above, Computation X, and bridge witnesses outside the sample.

## Housekeeping

Run on the M4; raw outputs (21 MB compressed) stay there in `~/claude/bridge2-1219/`. Nothing left running. No
rule breach reported.
