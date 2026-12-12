diff --git a/conjectures/README.md b/conjectures/README.md
index 0d4bc65..8755162 100644
--- a/conjectures/README.md
+++ b/conjectures/README.md
@@ -16,6 +16,9 @@ reasons ([PROGRESS.md](../PROGRESS.md)):
 
 Each problem below isolates one piece of that picture.
 
+**Settled so far.** Conjectures 7 and 11, both proved by zeolite on
+2 December 2026 and checked in Lean (see each one's status). The rest are open.
+
 ## Notation
 
 - **Base and digits.** b is the base, and ℓ(x) is the number of base-b digits
@@ -197,7 +200,28 @@ event for squares and cubes in a growing base.
   M ≤ b² and M = b+1 ([H3](../attack/h3-covering/REPORT.md)).
 - It supplies the pandigital half of any circle-method attack on existence.
 
-**Status and proof sketch.**
+**Status: proved** by zeolite, 2 December 2026
+([zeolite311/Nice7-proof](https://github.com/zeolite311/Nice7-proof)), with
+c₀ = 8 and C = 240.
+- **Checked in Lean.** `Nice7.conjecture7_proved : Niceness.conj7` compiles
+  against the unmodified statement files (Lean 4.37.0-rc1, Mathlib
+  v4.37.0-rc1); `#print axioms` lists only `propext`, `Classical.choice` and
+  `Quot.sound`.
+- **Method.** The swap-averaging sketch below, completed: pair positions whose
+  phases are at least 2/b apart; each such pair shrinks |F| by the factor
+  67/72, including when the zero digit sits in a pair. A large |F| leaves room
+  for only a few far-apart pairs, so almost every phase lies in one short arc.
+- **What it does not give.** The consequence bullet is false as written: with
+  s = 1 and M = b² + 1, X is a single digit and reaches only b − 1 residues
+  mod M. And for M = bᵏ ± 1 every phase bᵖ/M lies within about 1/b of 0, so
+  the theorem is silent at the frequency 1/M; these are the casting-out moduli
+  behind the classical congruence arguments. Reaching the consequence, and the
+  first "why it matters" point, needs a separate argument for every modulus
+  whose phases cluster like this.
+- It concerns pandigital words, not actual pairs (n², n³): the pandigital half
+  of a circle-method attack, with the half about squares and cubes still open.
+
+**History and the original sketch.**
 - At b = 10, over all 2,903,040 splits, |F| = 1 exactly on the digit-sum
   characters (j/9, j/9), is ≤ 0.0035 at 300 random points, and stays ≤ 0.11
   on b-adic frequencies ([script](first-pass/pandigital_fourier.py)).
@@ -208,7 +232,7 @@ event for squares and cubes in a growing base.
   uniformly random set of unused values. So each pair whose phases differ by
   at least c₀/b costs a constant factor.
 - **Matching.** Spread-out phases admit many such pairs.
-- The sketch is not yet checked in detail.
+- The sketch was completed and checked by the proof above.
 
 ### 8. The last two labels for (n, n²)
 
@@ -259,6 +283,9 @@ factor m(m−1) that item 1 relies on.
   - Base 26 gives 369 against 384.3.
 - Settling the statement needs integer arithmetic beyond 128 bits and a few
   days of computation.
+- D. Zelenskii (2 December 2026) gives the exact values β(27) = 35/39,
+  β(28) = 2117/2184 and β(30) = 7827/8120, which fix the prediction at
+  E₃(27) + E₃(28) + E₃(30) = 2,338.157.
 
 ### 10. Exact balance between the two alphabet halves
 
@@ -292,7 +319,28 @@ have exactly b/2 output digits below b/2, for an absolute c > 0.
   random digits to first exponential order.
 - That would fix the size of the bottom lists in the search cost models.
 
-**Status.**
+**Status: proved** by zeolite, 2 December 2026
+([zeolite311/Nice11-proof](https://github.com/zeolite311/Nice11-proof)).
+- **Checked in Lean.** `Nice11.conjecture11` proves a restatement equivalent to
+  `conj11`, with the same sample space, digit condition and falling factorial
+  (Lean 4.37.0-rc1, Mathlib v4.37.0-rc1); `#print axioms` lists only
+  `propext`, `Classical.choice` and `Quot.sound`.
+- **Method.** The affine tie y ≡ 3x + κ below is handled head on. The upper
+  bound regularizes the unused-digit set along each path with a bounded
+  Fourier partition and counts paths with weights; the lower bound follows a
+  greedy path through successful extensions and shows, by a fourth-moment
+  martingale argument, that its unused set stays Fourier-uniform.
+- **What it gives.** Both P_p and the model are e^{−0.0935p + o(p)}; the union
+  bound alone only places the exponent between −0.1195p and 0. The proof
+  needs no condition on p mod 20 and holds uniformly for k ≤ p/5 (the upper
+  bound for k ≤ p/4).
+- **What it does not give.** Only the exponential order: e^{o(p)} may still be
+  large at a given p, so finite list sizes are not settled. And only prime
+  bases: the argument runs in the field 𝔽_p, so it does not carry over as it
+  stands to the power-of-two bases of ℬ, where search-cost estimates still rest
+  on the random-digit heuristic.
+
+**Earlier observations.**
 - Each power alone has uniform digits, because r ↦ r² and r ↦ r³ are
   bijections on the class r ≡ 2 (mod p). So everything rests on the joint
   law.
@@ -321,6 +369,12 @@ have exactly b/2 output digits below b/2, for an absolute c > 0.
   ([search](../research/two-digit-roots.md)).
 - Long runs should yield to the repdigit carry-period method; short runs are
   the real work.
+- D. Zelenskii (1 December 2026) reports a brute-force search finding no nice
+  root of this form in any base up to 256, nor in base 512.
+- D. Zelenskii (3 December 2026), with Gemini: two quick filters on the final
+  digit c. The square and cube must end in different digits, so b ∤ c²(c−1).
+  And if v ≥ 2 and c² = qb + r with q + r = b, the square ends in two equal
+  digits.
 
 ## Data
 
diff --git a/conjectures/lean/README.md b/conjectures/lean/README.md
index b59b3e1..646e07b 100644
--- a/conjectures/lean/README.md
+++ b/conjectures/lean/README.md
@@ -2,8 +2,9 @@
 
 All twelve conjectures of [../README.md](../README.md) stated in Lean 4 with
 Mathlib. Each is a `Prop`-valued definition `Niceness.conjN`, so settling
-conjecture N means proving `conjN` or `¬ conjN`. Nothing is proved about the
-conjectures themselves, and there is no `sorry` anywhere.
+conjecture N means proving `conjN` or `¬ conjN`. There is no `sorry` anywhere.
+Two have since been proved elsewhere and checked against these unmodified
+files: `conj7` and `conj11`, by zeolite on 2 December 2026 (see the table).
 
 ## Build
 
@@ -36,11 +37,11 @@ Pinned to Lean v4.36.0 and Mathlib v4.36.0. This is separate from
 | 4 | Subquadratic join | `conj4` | Uses the cost model; `JoinPasses`, `JoinInput` |
 | 5 | k-nice numbers in a fixed base | `conj5` | `KNice`, `KFeasible` |
 | 6 | Atypically diverse roots | `conj6`, `conj6constructive` | |
-| 7 | Pandigital Fourier structure | `conj7` | `splits`, `splitFourier`, `phasesOutside` |
+| 7 | Pandigital Fourier structure | `conj7` | `splits`, `splitFourier`, `phasesOutside`. **Proved**: [zeolite311/Nice7-proof](https://github.com/zeolite311/Nice7-proof) |
 | 8 | Last two labels for (n, n²) | `conj8` | The same `Q` with exponents (1, 2) |
 | 9 | Pandigital cube counts | `conj9` | E₃ as an exact rational |
 | 10 | Balance of the alphabet halves | `conj10` | |
-| 11 | Collision-free endings | `conj11` | exp(o(p)) as ε-bounds on both sides |
+| 11 | Collision-free endings | `conj11` | exp(o(p)) as ε-bounds on both sides. **Proved**: [zeolite311/Nice11-proof](https://github.com/zeolite311/Nice11-proof) |
 | 12 | Two constant runs | `conj12` | |
 
 ## What the definitions are checked against
