# Audit (knice): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-12 08:02 UTC
(build 07:41:58 to 07:44:02 UTC). Checkout: `eventeo:~/research/leanc/audit-knice/` (from the
ivory mirror `PUSH24/V/knice/` by rsync, without `NOTES.md`, `logs/`, `audit/`). The integration repository
`~/research/leanc/knice/` was only read (hashes, `git status`). Evidence: `PUSH24/V/knice/audit/`.

## Verdict

**Every claimed theorem is proved, with the standard three axioms only, through the imported, pinned
definitions `Niceness.KNice`, `KFeasible`, `word`, `len`, `conj5`. No ERROR.** Conjecture 5 is **not** proved,
and nothing in the package says or types it as proved: the only constant in the whole environment whose type
mentions `Niceness.conj5` is `conj5_of_minor`, whose one hypothesis is "`MinorArcBound b k` for all large b and
all large feasible k". `MinorArcBound` is a genuine, open, non-trivial analytic estimate (the minor-arc
L¹-bound (MIN) of PROOF §0.4, discretised to a grid and with P₀ replaced by its lower bound (kb)^−(b−1)); it does
not mention `KNice` (checked on the transitive closure of its definition), it is not trivially true (it fails at
every tiny instance I evaluated, including ones where k-nice numbers exist) and there is no reason it must fail.
`theoremV_all` (which concludes `∃ n, KNice b k n`) is vacuous: I proved in Lean that its hypothesis never holds.

GAPs of wording (the Lean statements are true as stated; the claim needs a qualifier):

- **GAP 1** (claim 2, the threshold "least b is 2^5562 for R₀ = 1, j = 0"): 2^5562 is the least **power of two**
  satisfying the hypothesis of `theoremV`, not the least b. The least b is **5567^447 ≈ 2^5561.88**
  (⌊log₂ b⌋ = 5561, G = 5567); proved in Lean that b₀ = 5567^447 satisfies it and b₀ − 1 does not
  (`audit/Audit.lean`, `hyp_b0`, `hyp_b0m`), Python that no smaller b does (`audit/thresholds_out.txt`). PROOF §0.3
  says it correctly ("holds for every b ≥ 2^L*", L* least with (L* + …)^447 ≤ 2^L*); only the "least b" wording
  is wrong. Likewise Theorem R's hypothesis (ℒ + 17)^447 ≤ b holds first at b = 5580^447 (⌊log₂ b⌋ = 5563), every
  b ≥ 2^5564 satisfies it.
- **GAP 2** (`TheoremV.lean:1095`, `theoremV`): it also assumes **R₀ ≥ 1** (natural number); j is not free but
  is #J, and J is a Finset of naturals with **J ⊆ {0, …, b − 1}**. The claim's "R₀" and "any set of j prescribed
  digits" should say so. (The hypothesis forces 225j ≤ b, see §3.2.)

REMARKs: `theoremV_all` is vacuous (above; its docstring says so); `conj5_of_minor` uses the internal threshold
2^18900 for b (harmless: conj5 asks only for "large b"); `MinorArcBound`'s right side uses (kb)^−(b−1), not P₀, so
it is stronger than the written (MIN) in that factor, and it is a grid average with an existentially chosen
modulus m, not a torus integral (§4); two auto-generated equation lemmas `Niceness.word.eq_1`
(in `KNice5.Feasible`) and `Niceness.len.eq_1` (in `KNice5.Classes`) live outside the conjectures' modules
(Lean creates them on first unfolding; they restate the imported definitions, no redefinition).

## 1. Rebuild

- Mirror vs integration head: integration repository at `81d175f15674742b74b2738cffbaa2c837b11f99` (the head
  named in the brief), `git status --short` empty; all 18 tracked files (`.gitignore`, `Check.lean`,
  `KNice5.lean`, the twelve `KNice5/*.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`) have
  **identical sha256** in my copy of the mirror (`audit/deps.txt` lists the mirror's hashes). The mirror's extra
  `NOTES.md`, `logs/` are untracked hand-over notes.
- Dependencies as `lakefile.toml` names them: Mathlib `v4.36.0` (manifest rev `fc4f59e5…`);
  `niceness-conjectures` git `https://github.com/danstoyell/nice_numbers_research` rev
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `subDir = "conjectures/lean"` (manifest: `type git`, same rev and
  inputRev); path `../weyl-top` (HEAD `4b8af12`), `../digitsum-crude` (`f92b3c0`), `../conj10` (`ce2c67e`),
  `../ladder` (`563008a`), each `git status` clean. `.lake/packages` set up as the package does: a real directory
  of ten absolute links, one per entry of `ladder/.lake/packages`, resolved with `readlink -f` (Mathlib and
  friends → `digitsum-crude/.lake/packages/*`, Mathlib HEAD `fc4f59e5…`, clean; `niceness-conjectures` →
  `conj10/.lake/packages/niceness-conjectures`: HEAD **`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`**,
  `git status` clean, remote his URL). No `lake update`, no cache download, no network.
- Pinned dependency untouched: after the build, `find -L … -newer <stamp>` over `weyl-top`, `digitsum-crude`,
  `conj10`, `ladder` and the conjectures' clone finds **no source or build file**; the only hits are the `.git`
  directories themselves, with mtimes 07:45:44–46 UTC, i.e. after the build ended, from my own `git status`
  (index refresh), not from Lake.
- `nice -n 10 lake build` (Lake's default job count): **exit 0**, "Build completed successfully (18353 jobs)"
  (`audit/build.log`). Built: the twelve `KNice5` modules and the root `KNice5`; everything else replayed (no
  Mathlib or dependency file compiled). **`grep -ci sorry build.log` = 0.** Warnings (105 lines): deprecations
  (`if_pos`, `if_neg`, `if_true`, `dif_pos`, …), "exponent … exceeds the threshold 256" (Kernel, Arcs, TheoremR,
  ParamsV, TheoremV and ladder's ParamsJ), "imports `Mathlib` … module system", one unused simp argument. Last lines:

```
warning: KNice5/TheoremV.lean:816:12: `if_neg` has been deprecated: Use `ite_eq_right` instead

Hint: Replace the deprecated name:
  i̵f̵_̵n̵e̵g̵i̲t̲e̲_̲e̲q̲_̲r̲i̲g̲h̲t̲
✔ [18351/18353] Built KNice5 (4.5s)
Build completed successfully (18353 jobs).
EXIT=0
```

- `lake env lean Check.lean` (`audit/check-out.txt`): 53 lines, every one a subset of
  `[propext, Classical.choice, Quot.sound]` (`mV_add`, `tri_le`: `[propext, Quot.sound]`).
- My file `audit/Audit.lean` (run as `lake env lean audit/Audit.lean` in the checkout, exit 0, 30 s; output
  `audit/audit-out.txt`).

## 2. Axioms (verbatim) and forbidden constructs

```
'KNice5.feasible_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.feasible_iff_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.knice_feasible' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.len_sum_mod5' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.theoremV' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.theoremV_all' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.theoremV_class' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.reductionR' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.conj5_of_minor' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.kernel_compare' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.model_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.grid_decomp' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.loc_F' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.compare_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.inversionR' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.major0_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.hypR_of_large' depends on axioms: [propext, Classical.choice, Quot.sound]
'KNice5.Ak_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'theoremV_inst' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Search by `grep -nw` over `KNice5.lean`, `Check.lean`, `KNice5/*.lean`:

- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`,
  `notation`, `infix`, `prefix`, `postfix`, `macro`, `macro_rules`, `syntax`, `elab`, `scoped`, `attribute`,
  `local`, `@[`, `open Classical`, `namespace Niceness`, `open Niceness`: **no hit**.
- `set_option`: `linter.unusedVariables false` once per module (12×); `maxRecDepth 20000 in` at
  `TheoremR.lean:83` (`hypR_of_large`). Both allowed. No `exponentiation.threshold`, no `maxHeartbeats`.
- `irreducible_def`: one, `ParamsV.lean:31`, `DV b k := DJ b (mV b k) 446` (the edge size; made irreducible to
  avoid recursion-depth trouble, pitfall 1 of NOTES). It produces an opaque constant with a body plus the
  equation `DV_def`; `#print axioms` above shows no extra axiom. `DV` occurs in no main statement.
- `decide`: one, `LocF.lean:139` (`| base => decide`, the base case 4·8·2⁸ ≤ 8! of
  `four_mul_two_pow_le_factorial`), small. No `decide +kernel` in the package.
- `instance`: four. `CompareV.lean:148` (`DecidablePred (CongR b N₁ r)`, `inferInstanceAs`), `Arcs.lean:46`
  (`DecidablePred (fun n => KNice b k n)`, `inferInstanceAs` of the bounded-∀ instance), `Arcs.lean:49, 51, 388`
  (`Classical.decPred` for `Major0`, `Minor`, `PJ`). Harmless: decidability instances of the package's own
  predicates (any two `Decidable` instances are equal, so the filtered finsets do not depend on them); none
  changes a standard symbol.
- `Niceness`: no local definition in that namespace. In Lean: 193 constants `Niceness.*`, 2 declared outside a
  `NicenessConjectures.*` module, both auto-generated equation lemmas (`Niceness.word.eq_1` in `KNice5.Feasible`,
  `Niceness.len.eq_1` in `KNice5.Classes`); **0** names containing `.Niceness.`. Every main statement uses
  `Niceness.KFeasible`, `KNice`, `conj5` from `NicenessConjectures.Statements` and `len`, `word` from
  `NicenessConjectures.Basic` (printed in `audit-out.txt`).
- Every constant in the environment whose type mentions `Niceness.conj5`: **only `KNice5.conj5_of_minor`**
  (1 binder, the hypothesis). There is no theorem of type `Niceness.conj5`.

## 3. The statements, in plain mathematics

Imported definitions (`#print`, `audit-out.txt`): for a base b, ℓ(x) = length of `Nat.digits b x` (no leading
zeros, ℓ(0) = 0); word(n) = digits(n²) ++ digits(n³); N_c(n) = number of occurrences of c in word(n);
`KNice b k n` ⟺ N_d(n) = k for every d < b; `KFeasible b k` ⟺ ∃ n: ℓ(n²) + ℓ(n³) = kb and
n² + n³ ≡ k·⌊b(b − 1)/2⌋ (mod b − 1) (natural subtraction and division; b(b − 1) is even so the division is exact);
`conj5` ⟺ ∃ b₀ ∀ b ≥ b₀ ∃ K ∀ k ≥ K: `KFeasible b k` → ∃ n `KNice b k n`. Local: `cnt b n c` = N_c(n) (literally
`(word b 2 3 n).count c`); `GV b R₀ j = ⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉` (`Nat.log 2`, `Real.sqrt`, `Nat.ceil`);
`DeltaT b R₀ = 46(b − 1)/R₀` (real); `distInt x = |x − round x|` (= distance to the nearest integer, also at
half-integers); `ee x = exp(2πix)`.

### 3.1 Claim 1, Theorem F

- **`feasible_iff`**: for all naturals b, k with b ≥ 64: `KFeasible b k` ⟺ (kb mod 5 ≠ 1 and not (b mod 4 = 3 and
  k odd)). Every k, including k = 0 (both sides true). **`feasible_iff_six`**: the same for every b ≥ 6. Through
  the imported `KFeasible`. Stronger than PROOF §0.2 (c) (b ≥ 4096, k ≥ 1, kb ≥ 7).
- **`knice_feasible`**: for all b ≥ 2, k, n: `KNice b k n` → `KFeasible b k` (n is its own witness).
- **`len_sum_mod5`**: for all b ≥ 2 and all n (n = 0 included, total 0): (ℓ(n²) + ℓ(n³)) mod 5 ≠ 1. (b ≥ 2 is
  needed: in base 1, ℓ(x) = x and n = 3 gives 36 ≡ 1.)
- **Independent test** (`audit/feasible.py`, `audit/feasible_out.txt`): `KFeasible` re-implemented from the
  imported text (the roots of total length w = kb are the union over a + c = w of the intervals
  [max(⌈√(b^{a−1})⌉, ⌈∛(b^{c−1})⌉), min(⌈√(b^a)⌉, ⌈∛(b^c)⌉)); exact integers; the residue tested on all of ℤ/(b − 1)
  when an interval is that long, else root by root; the interval method cross-checked against brute force
  on the 118 pairs with b ≤ 40 whose roots lie below 2·10⁴, and the interval end points verified digit by digit
  for b ≤ 40, k ≤ 10), for b = 2…200 and k = 0…30 (6169 pairs, 23 s). The criterion is false at **exactly five
  pairs, (b, k) = (2, 2), (2, 4), (2, 5), (4, 2), (5, 1)** (no root of that total length has the residue; the
  criterion says feasible), the same five the written proof's checker found. All have b ≤ 5, so both Lean
  statements (b ≥ 64, b ≥ 6) exclude them; everywhere else in the range the criterion agrees with `KFeasible`.

### 3.2 Claim 2, Theorem V

**`theoremV`.** For all naturals b, R₀, j, k with **R₀ ≥ 1**, (⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉)^447 ≤ b, every finite set
J of naturals with **J ⊆ {0, …, b − 1}** and #J = j, b⁴ ≤ k and `KFeasible b k`: there is n with
(1) ℓ(n²) + ℓ(n³) = kb, (2) n² + n³ ≡ k·b(b − 1)/2 (mod b − 1), (3) N_c(n) = k for every c ∈ J, (4)
Σ_{c ∈ {0..b−1} \ J} (N_c(n) − k)² < (46(b − 1)/R₀)² (real arithmetic). Stated through the imported `len`, `word`
and `List.count`, not through local copies. Matches PROOF §0.3 clause by clause (**GAP 2** for the qualifiers).

- *Non-trivial bound.* Given (1) and (3), Σ_{c∉J} N_c = k(b − j), so the trivial bound on the defect is its
  maximum k²(b − j)(b − j − 1) (all letters on one digit), ≥ b⁸·(b − j)(b − j − 1) for k ≥ b⁴; the theorem's
  bound is (46(b − 1))² ≤ 2116b². For a typical root the defect is of order k(b − 1) ≥ b⁵ (multinomial variance).
  So (4) is far from trivial: every |N_c − k| < 46b while k ≥ b⁴.
- *Satisfiable* (Lean, `Audit.lean` §8): at b = 2^5562, R₀ = 1, j = 0 (`hyp_5562`, `decide +kernel` on
  5568^447 ≤ 2^5562), k = 2b⁴ is feasible (`feas_5562`, via `feasible_iff`), and `theoremV_inst` is the
  instance of `theoremV` there with J = ∅: a genuine statement about his `word`. In general, by `feasible_iff`
  every b ≥ 64 has feasible k ≥ b⁴ (e.g. k even with kb ≢ 1 mod 5), so the statement is never vacuous once the
  b-hypothesis holds. Least b: **GAP 1**. Python (`audit/thresholds_out.txt`): least b = 5567^447 (R₀, j) =
  (1, 0); 5584^447 (1, 1); 5601^447 (1, 4); 5737^447 (1, 100); 5568^447 (2, 0); the hypothesis forces
  225j ≤ b (inside `theoremV_class`'s proof) and R₀ ≤ b^{1/447}.
- *J = all digits.* `theoremV_all` (b, R₀, k with R₀ ≥ 1, `GV b R₀ b ^ 447 ≤ b`, b⁴ ≤ k, `KFeasible b k` →
  ∃ n `KNice b k n`) is **vacuous**: `theoremV_all_hyp_false` (Lean, `Audit.lean` §7) proves ¬ (GV b R₀ b)^447 ≤ b
  for every b, R₀ (b ≤ ⌈√b⌉² < (15⌈√b⌉ + 5)² ≤ G^447). The docstring says "vacuous"; nothing claims more.

`theoremV_class` (the same in the package's class coordinates, `BigClass`, `CongR`, J ⊆ Fin b) is the
intermediate form; `theoremV` is derived from it with no change of content.

### 3.3 Claim 3, the reduction

**`reductionR`.** For all naturals b, k with (⌊log₂ b⌋ + 17)^447 ≤ b, b⁴ ≤ k, `KFeasible b k` and
`MinorArcBound b k`: ∃ n `KNice b k n`. (= PROOF §0.4 with R₀ = 12, j = 0, G = ℒ + 17.)

**`conj5_of_minor`.** If ∃ b₀ ∀ b ≥ b₀ ∃ K ∀ k ≥ K (`KFeasible b k` → `MinorArcBound b k`), then `Niceness.conj5`.
The hypothesis has exactly the quantifier prefix of `conj5` with "∃ n, KNice b k n" replaced by
"MinorArcBound b k" (`Audit.lean` §10 restates `conj5` by `Iff.rfl` in that shape); the proof takes
b₀' = max(b₀, 2^18900) (`hypR_of_large`) and K' = max(K, b⁴). Correct order; nothing stronger is assumed.

The supporting identities, read literally: `inversionR` (b ≥ 2, kb < m): #{n ∈ A : `KNice b k n`} =
m^−(b−1) Σ_{a ∈ grid} F(a) (exact, in ℂ); `grid_decomp` (b ≥ 18, (b − 1) | m, m > 0): Σ_grid F = (b − 1)·Σ_{Major0} F
+ Σ_{Minor} F; `major0_lower` (hypotheses of `reductionR`, (b − 1) | m, m > 2kb): |A|/(4(kb)^{b−1}) ≤
Re m^−(b−1) Σ_{Major0} F. With these, `reductionR` is two lines of real arithmetic. The inversion identity was
also confirmed numerically on tiny instances (§4).

## 4. Audit of `MinorArcBound`

**Definition (`TheoremR.lean:18`), in plain mathematics.** Fix b, k. Let

- A = A_k = {n : ℓ(n²) + ℓ(n³) = kb and n² + n³ ≡ k·b(b − 1)/2 (mod b − 1)} (the Lean set filters
  n < b^{kb}, which loses no such n), i.e. the candidates that satisfy both necessary conditions;
- N(n) = (N_0(n), …, N_{b−1}(n)), the digit counts of word(n);
- the grid: vectors a = (a_0, …, a_{b−2}, 0) with 0 ≤ a_c < m (so m^{b−1} points; the last coordinate is 0 since
  Σ_c N_c = kb is fixed);
- χ(a) = Σ_{n∈A} e(Σ_c a_c N_c(n)/m);
- a is **minor** iff for every J ∈ {0, …, b − 2}: Σ_{c=0}^{b−1} ‖a_c/m − Jc/(b − 1)‖² > 1/16 (‖·‖ = distance to
  ℤ), i.e. θ = a/m is at torus ℓ²-distance > 1/4 from each of the b − 1 points P_J = (Jc/(b − 1))_c (the
  coordinate c = b − 1 contributes ‖−J‖ = 0).

`MinorArcBound b k` ⟺ **there is a natural m with (b − 1) | m and m > 2kb such that**

  m^−(b−1) · Σ_{a ∈ grid, a minor} |χ(a)|  <  (b − 1)·|A| / (4·(kb)^{b−1}).

**Judgement: a genuine open estimate, neither trivially true, nor trivially false, nor containing the conclusion.**

- *Not containing the conclusion.* The transitive closure of constants in its definition (restricted to the
  project namespaces; `audit-out.txt` §5) is `Ak`, `Minor`, `gridR`, `chiA`, `cnt`, `Niceness.len`,
  `Niceness.word`, `distInt`, `ee` and the `Classical.decPred` instance for `Minor`: **`Niceness.KNice` does not
  occur**, nor does any count of k-nice roots. It is a statement about the distribution of the count vector
  N(n) over the whole candidate set A.
- *Not trivially true.* The trivial bound |χ| ≤ |A| gives left side ≤ |A|·(fraction of minor points), and the
  minor points are most of the grid (60–80 % in the toys below; in dimension b − 1 the b − 1 balls of radius
  1/4 have total volume → 0), while the right side is |A| times (b − 1)/(4(kb)^{b−1}), astronomically small. What it
  asks is that the character sum over A cancel, on average over the minor grid, to below |A|·(kb)^{−(b−1)}: an
  equidistribution of the full digit-count vector of (n², n³) at scale 1, of the strength of a local limit
  theorem. Combined with the proved `inversionR`, `grid_decomp`, `major0_lower` it gives a k-nice number, so it is
  at least as strong as conj5's inner statement at (b, k) (for b in the range of `reductionR`). PROOF §0.5
  (Proposition G) explains why the program's L¹ method cannot give it; I did not check G.
- *Tiny analogues* (`audit/minor_toy.py`, `minor_toy_out.txt`; definitions re-implemented literally, b = 3, 4,
  k ≤ 8, the two least admissible m): the inversion identity holds to 10⁻⁶ in every case (e.g. b = 4, k = 5:
  |A| = 63, four 5-nice numbers, inversion gives 4.000000); `MinorArcBound` **fails** in every case, with
  left/right between 66 and 930 (e.g. b = 4, k = 5, m = 42: left 5.49, right 0.0059), including cases where
  k-nice numbers exist; where A = ∅ the right side is 0 and it fails trivially (`minor_card_pos` in Lean: the
  bound implies |A| > 0). So it is strictly stronger than existence at small (b, k); it is designed for k → ∞,
  where |A| ≈ b^{kb/5}/(b − 1) grows much faster than (kb)^{b−1}, so square-root cancellation
  (left side ≈ |A|^{1/2}) would satisfy it. This is heuristic only.
- *Not trivially false.* I found no term that is always present and exceeds the right side: the only exact
  identity for χ on the grid is Parseval (Σ_grid |χ|² = m^{b−1} Σ_v r(v)², r(v) = #{n ∈ A : N(n) = v}), which bounds
  Σ_minor |χ| from below only by (Σ_minor |χ|²)/|A|, of order 1 relative to the normalisation, far below the
  right side for large k. The b − 1 points P_J are exactly the frequencies forced by the congruence of A
  (Σ_c c·N_c ≡ n² + n³ mod b − 1); I know of no other digit-multiset invariant of n² + n³ that would put a large
  value of χ on the minor set. So the reduction is not vacuous for any reason I can see, but this is not a proof.
- *Relation to the written (MIN)* (REMARK). PROOF §0.4 (MIN) is ∫_𝔪 |χ(θ)| dθ < (b − 1)|A|P₀/4 on the torus.
  The Lean hypothesis (i) is a grid average (for m → ∞ it is a Riemann sum of the torus integral), with m chosen
  existentially among multiples of b − 1 above 2kb, and (ii) has (kb)^{−(b−1)} ≤ P₀ in place of P₀ (so it is
  stronger than (MIN) in that factor, i.e. the Lean reduction is slightly weaker than the written Theorem R). The
  claim states the Lean form; no ERROR.
- *Naming/documentation.* `TheoremR.lean` module docstring: "This is a reduction, not a proof of conjecture 5";
  `Check.lean` header and `NOTES.md` say the same. `theoremV_all`'s name and conclusion (`∃ n, KNice b k n`)
  could be misread; its docstring says it is vacuous, and it is (§3.2).

## 5. Non-vacuity instances (Lean, `audit/Audit.lean`, all checked by the kernel)

- `hyp_5562`: GV(2^5562, 1, 0)^447 ≤ 2^5562; `hyp_b0`, `hyp_b0m`: b₀ = 5567^447 satisfies the hypothesis
  (R₀ = 1, j = 0), b₀ − 1 does not; `b0_lt`: 5567^447 < 2^5562.
- `feas_5562`: `KFeasible (2^5562) (2·(2^5562)^4)`; `theoremV_inst`: `theoremV` instantiated there (J = ∅).
- `theoremV_all_hyp_false`: the hypothesis of `theoremV_all` never holds.
- `minor_card_pos`: `MinorArcBound b k` → |A_k| > 0.
- Toy semantics: `word 10 2 3 21 = [1,4,4,1,6,2,9]` (441, 9261), `cnt 10 21 4 = 2` (`decide`).

## 6. What I did not check

- The mathematics of the 5768 lines beyond what the kernel checks (relied on the build and `#print axioms`);
  PROOF.md, CHECK.md and the blueprint were read only for the intended statements, not verified; Proposition G
  not checked.
- Whether `MinorArcBound` is true for any (b, k) in the range of `reductionR` (it is an open problem; my toys
  are at b ≤ 4, far outside it) and whether it can fail for a structural reason I did not think of.
- A fresh clone of the conjectures' repository: I used the shared pinned clone (HEAD and clean status only).
  Upstream changes since the pin (not fetched; no network contact).
- That Lean's kernel and Mathlib are sound (standard trust base).

Cleanup: my checkout `~/research/leanc/audit-knice/` is left in place (built; `audit/` inside it holds the logs).
