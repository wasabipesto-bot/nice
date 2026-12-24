# Audit of the N4 Lean files (`Z12/n4-lean/N4/*.lean`) relative to the compiled outside package

## State and next step
- 07:27 UTC (`date -u`): **audit complete, phase 2 included.** FINAL VERDICT: verified relative to the package build
  accepted by `Z12/AUDIT-LEAN.md`; second kernel (nanoda) "Checked 59954 declarations with no errors" on the closure
  of the 22 N4/N4Audit roots (§9). Nothing of mine runs on eventeo or ivory; hold file `~/research/keep-up.n4-audit`
  removed (07:27Z). Left: `~/research/n4-audit/` (the export in `cmp/`, 501 MB, deletable at any time). The builder's
  hold file `~/research/keep-up.n4-lean` is not mine and was left.
- Next step: none.

Labels: **[verified]** = checked by me, with how; **[read]** = read only; **[claim]** = the builder's or the package's
claim, unchecked; **[judgement]** = mine. One auditor, alone, no subagents. Evidence: `Z12/audit-n4/` on ivory
(`batch.sh`, `wrap.py`, `N4Audit.lean`, the copied logs); `~/research/n4-audit/` on eventeo (left in place).

**Scope.** This audit is of the nine N4 files RELATIVE TO the outside package as compiled in
`~/research/nice1-audit/build` on eventeo (the other auditor's rebuild, `ALL DONE 2026-12-24T06:21:43Z`). That
package's own audit is not finished and is not part of this one. Every conclusion below reads "given the package's
compiled modules".

**VERDICT: verified, relative to the package as compiled.** The nine files compile from empty against the package
oleans of `~/research/nice1-audit/build`, with axioms exactly [propext, Classical.choice, Quot.sound], and prove
without hypothesis exactly the statements claimed:
- `N4.exterior_estimate`: the package's open `Joint.ExteriorEstimate p` for every 0 < η ≤ 1/20 (**new**: the package
  has it only as a hypothesis; its own exterior result is at relative error 1/5);
- `N4.uniform_count`: the package's `UniformCount` (**new**: hypothesis-only in the package);
- `N4.conj1_and_ratio`: pinned `conj1` (not new) and m(m−1)·Q₀/Q₁ → 4 along the family (**new**);
- `N4.count_rate`: for every family base b ≥ B (B not explicit), |#nice(b) − M_b| ≤ 4000000000012·b^(−1/9)·M_b and
  the same for 4·P_ij, all i ≠ j (**new**; M_b = |A_b|·(b−1)·b!/b^b > 0 for b ≥ 512, so not vacuous);
- `N4.exterior_rate`, `exterior_rate_base` (the exterior count at relative error ≤ 10^12·etaR(s) ≤ 3.7·10^12·b^(−1/9),
  explicit thresholds s ≥ 120000, guard ≥ 3840), `N4.actual_many` (not new: the author's `Corollaries.actual_many`).

**Verified [by my own rebuild and check file]:** sources = manifest (9/9 sha256, ivory and eventeo); ten compiles
from an empty build directory, one at a time under the shared lock, exit 0, no error, warning or `sorry` in any log;
my own `N4Audit.lean` (statements typed by me from the definitions, with full names) closed by the builder's
theorems; the folded statements are alpha-equal to the builder's types (8 of 8 checked by an Expr comparison), the
unfolded ones (definitions written out) are accepted by the kernel up to unfolding; the 21 axiom lines of
`N4.Check` are identical to the manifest's; my 22 axiom lines all read [propext, Classical.choice, Quot.sound]; my
nine oleans are byte-identical to the builder's (sha256). **Observed:** the package's sources contain no term of
`ExteriorEstimate`, `UniformCount`, `MainEvaluation` or the ratio limit (grep over the whole clone; §2).
**Judgement:** the written Theorem N4 and `exterior_rate` are the same statement with a constant about 18× larger
(§5); the claim in the brief is accurate as stated, with the reservations of §7 (above all: everything is relative to
an outside package whose own audit is not finished, and the threshold is non-explicit and at least 2^120000).

## 1. The final statements, read from the definitions [read; types confirmed by my check file, §3]

Definitions as read in the clone (`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/Niceness-1-Lean-494/`):

- Pinned (the conjectures' author's text, `NicenessConjectures/Basic.lean`, `Statements.lean`, inside the package):
  `powTwoFamily = {2^k : k ≥ 3, 4 ∤ k}`; `rootLen b = ⌊(b+3)/5⌋`; `A b = sieveRoots b 2 3` = the n < b^(⌊(b−2)/5⌋+1)
  with len(n²) + len(n³) = b and n² + n³ ≡ ⌊b(b−1)/2⌋ (mod b−1); `niceList b` = the elements of `I b` (same range,
  length condition only) that are `Nice`, sorted; `Q b 2 3 j` = roots of `A b` that are pair-balanced at level j;
  `conj1 = ∃ B, ∀ b ∈ family, B ≤ b → Q b 2 3 1 ≤ (b/2)·(b/2 − 1)·Q b 2 3 0` (natural numbers).
  `mem_niceList : 2 ≤ b → (n ∈ niceList b ↔ Nice b n)` (author's `Lemmas.lean`), so `(niceList b).length` is the
  number of nice numbers of base b [read; restated and compiled in my check file].
- The package's own (not pinned): `mainTerm b = |A_b|·((b−1)·b!/b^b)` (`Estimate.lean`); `swaps b` = ordered pairs
  (i, j), i ≠ j, i, j < b/2 (`Levels.lean`); `profileCount b i j` = roots of `A b` whose word has pair i doubling
  its even label, pair j doubling its odd label, all other labels once (`Levels.lean`); `observedRatio b =
  |swaps b|·Q₀/Q₁` (real division, 0 if Q₁ = 0; `Ratio.lean`); `UniformCount` (`Consequences.lean`); `Params`
  (two reals C₀, η), `guard p b = ⌊3η·rootLen b⌋₊`, `Target b = Option {q // q ∈ swaps b}` (`Joint.lean`);
  `exteriorSize = 4·guard`, `assignments p b n t = ∏_d (ν_t(d))_(h_n(d))` with h_n the label counts of the g lowest
  and g highest digits of n² and of n³, `expectedInjections b r = |A_b|·(b)_r/b^r`, `ExteriorEstimate`
  (`Assembly.lean`); `ActualMany` (`PermActual.lean`).

**`N4.exterior_estimate : ∀ {p}, 0 < p.η → p.η ≤ 1/20 → Joint.ExteriorEstimate p`.** For every guard density
0 < η ≤ 1/20 (and any C₀): for every δ > 0 there is B such that for every family base b ≥ B, 4g ≤ b (g = ⌊3η·L⌋),
and for every target t (the pandigital inventory and each of the m(m−1) one-swap inventories)
|Σ_(n∈A_b) Z_t(n) − |A_b|·(b)_(4g)/b^(4g)| ≤ δ·|A_b|·(b)_(4g)/b^(4g). Quantifiers: δ first, then B, then b, then t,
so the estimate is uniform in t. The objects are the package's (`assignments`, `expectedInjections`, `guard`); A_b is
the pinned one. **This is exactly the package's open hypothesis**, with no extra hypothesis (my check file restates
it folded and fully unfolded; §3).

**`N4.uniform_count : Niceness.Audit.UniformCount`.** For every ε > 0 there is B such that for every family base
b ≥ B: |#nice(b) − M_b| ≤ ε·M_b and, for every ordered pair i ≠ j < b/2, |4·P_ij(b) − M_b| ≤ ε·M_b, with
M_b = `mainTerm b` = |A_b|·(b−1)·b!/b^b and P_ij = `profileCount b i j`. `#nice(b)` is the pinned `niceList`'s
length, the number of nice numbers of base b. Not vacuous: M_b > 0 for every family base b ≥ 512 (my compiled
`N4Audit.mainTerm_pos`, from the package's `Low.full_sieve`, |A_b| ≥ b^(L−2)), so it says #nice(b) = (1 + o(1))·M_b
and 4P_ij = (1 + o(1))·M_b uniformly in (i, j).

**`N4.conj1_and_ratio : Niceness.conj1 ∧ Tendsto observedRatio (atTop ⊓ 𝓟 powTwoFamily) (𝓝 4)`.** The first
component is the pinned `conj1` (the package already proves it: `Niceness.conjecture_one`). The second: along the
family, m(m−1)·Q₀(b)/Q₁(b) → 4 (real division; the limit forces Q₁(b) > 0 eventually, since the ratio is 0 where
Q₁ = 0). The filter is not trivial (the family is infinite). `observedRatio` is the package's; my check file states it
also with the quotient written out.

**`N4.count_rate`.** ∃ B, ∀ b ∈ family, B ≤ b → ∃ ε > 0 with ε⁹·b ≤ 262144 = 4⁹ and
|#nice(b) − M_b| ≤ 1000000000003·ε·M_b and |4·P_ij − M_b| ≤ 1000000000003·ε·M_b for all (i, j) ∈ swaps b. Since
ε > 0 and ε⁹ ≤ 4⁹/b is the same as ε ≤ 4·b^(−1/9), and M_b ≥ 0, the statement is equivalent to: **for every family
base b ≥ B, |#nice(b) − M_b| ≤ C·b^(−1/9)·M_b and |4P_ij − M_b| ≤ C·b^(−1/9)·M_b for all i ≠ j, with
C = 4·1000000000003 = 4000000000012 ≈ 4·10^12**, that is #nice(b) = (1 + O(b^(−1/9)))·M_b with an explicit constant
and a non-explicit threshold. The ε is forced small (≤ 4·b^(−1/9)); the statement is not vacuous (M_b > 0 as above).
Inside the proof ε = `etaR s` = 2^(−(⌊s/9⌋−1)) ≤ 2^(17/9)·b^(−1/9) ≈ 3.70·b^(−1/9), so the proof actually gives
C ≈ 3.70·10^12; the statement claims 4·10^12 [read in `Rate.lean`, `ExteriorLimit.lean`].
Constant against the text: §4.2 of `N4-EXTERIOR.md` writes 2.2·10^11; the Lean constant is about 18× larger, as
the builder says.

**`N4.exterior_rate`** (hypotheses 0 ≤ η ≤ 1/20, b ∈ family, s ≥ 120000, b = 2^s, guard ≥ 3840; for every target t):
|Σ_(n∈A_b) Z_t(n) − E_b| ≤ 10^12·etaR(s)·E_b with E_b = `expectedInjections b (4g)`. Explicit thresholds; the only
definition of the nine files in any final statement is here: `N4.etaR s = 1/2^(s/9 − 1)` (natural division and
truncated subtraction; my check file proves `etaR_def` by `rfl`). **`N4.etaR_pow_nine`**: b = 2^s → etaR(s)⁹·b ≤
262144 (true; in fact ≤ 2^17). **`N4.exterior_rate_base`**: the same as `exterior_rate` with the hypothesis
2^120000 ≤ b instead of s, and with ∃ ε > 0, ε⁹·b ≤ 262144 in place of etaR: written in the package's constants only.

**`N4.actual_many : Niceness.Audit.Circle.ActualMany`.** The package's many-small product statement, assembled from
the package's own theorems exactly as the author's `Corollaries.actual_many` does (same term up to namespace). Not
new (see §2).

**Definitions of the nine files in final statements [verified by reading the statements and by my check file,
which types every final statement with package names only except `exterior_rate`]:** `N4.Kr` and `N4.HighLawR` occur
in no final statement; `N4.etaR` occurs only in `exterior_rate` (and in `etaR_pow_nine`, which is about it). The
builder's statement is correct.

## 2. What is new relative to the package [read + search, verified by grep over the whole clone]

**What the package has [read; grep over the whole clone `Z12/src-df752ab`, all files, for `ExteriorEstimate`,
`UniformCount`, `observedRatio`, `MainEvaluation`].**
- `ExteriorEstimate p` occurs only as a definition (`Assembly.lean:89`), as a HYPOTHESIS (`Assembly.main_of_parts`,
  `Assembly.lean:131`, `TokenKernel.from_tokens`, `Bands.from_three_estimates`) and in `Audit.lean` (`#print`). No
  term of that type exists in the package. The package's note `notes/exterior.md` says so in words: "The stronger
  vanishing relative error of `Joint.ExteriorEstimate` is outside the claim here."
- What the package proves about the exterior is FIXED accuracy: `Low.exterior_bound` and `Low.eventual_exterior`
  (`LowComplete.lean:175`): ∃ B, ∀ family b ≥ B, ∀ t, 5·|Σ assignments − expectedInjections| ≤ expectedInjections
  (relative error 1/5).
- `UniformCount` occurs only as a definition and as a hypothesis (`Consequences.aggregate_error`,
  `growth_of_uniform`, `consequences`, `Ratio.ratio_relative_error`, `ratio_counts_pos`, `ratio_four`,
  `ratio_tendsto_four`, `ratio_tendsto_four_on_family`); its only producer, `Joint.uniform_of_projection`, takes
  `MainEvaluation p`, whose only producer, `Assembly.main_of_parts`, takes `ExteriorEstimate p`.
- The limit 4 of `observedRatio` occurs only under `UniformCount` (`ratio_tendsto_four_on_family`, `Joint.reduction`,
  `from_tokens`, `from_three_estimates`, `Assembly.lean:131`).
- The package's own route to `conj1` is fixed accuracy: `Joint.Bounds` (three inequalities at relative error 1/5),
  `finite_bounds` (11·M ≤ 25·observed ≤ 41·M for each target, i.e. 0.44 to 1.64 times the main term),
  `fixed_accuracy`, `Niceness.conjecture_one` (`Joined.lean:935`). The author's corollaries
  (`corollaries/Corollaries.lean`: `actual_many`, `eventual_bounds`, `many_nice` = 11·M ≤ 25·#nice, `growth`,
  `not_conj2`, `nice_numbers_unbounded`, `exists_other_nice`, `every_large_base`) are all fixed-accuracy or
  existence statements; none mentions `ExteriorEstimate`, `UniformCount` or the ratio.

**What the nine files add [verified that they compile from empty against that package, §3; read].**
- A term of `ExteriorEstimate p` for every 0 < η ≤ 1/20: new.
- Hence `UniformCount` and the limit 4 of the ratio without hypothesis: new, obtained by feeding the new term into
  the package's existing reductions (`from_three_estimates`, `uniform_of_projection`, `main_of_parts`,
  `pointwise_of_tokens`) together with the package's own `Discrepancy` (from `Core.actual_far` and the many-small
  statement, as in `of_original_products`) and `Mixing` (`mixing_exponential`).
- `count_rate` and `exterior_rate`: rates (relative error O(b^(−1/9))) that the package does not state anywhere;
  new as stated theorems. `count_rate` re-runs, at one base with the accuracies as variables, the bodies of the
  package's `mixing_exponential`, `pointwise_of_tokens`, `main_of_parts` and `uniform_of_projection`
  (`N4/Rate.lean`; I read it: it uses the package's `permutation_l1`, `error_by_fourier`, `order_card`,
  `token_formula`, `local_tokens`, `product_formula`, `error_scale`, `discrepancy_eq`, `observed_ordinary`,
  `observed_swap`, all compiled package theorems).
- `conj1` itself and `actual_many` are NOT new (package `conjecture_one`; author's `Corollaries.actual_many`).
- The mathematical novelty is the parametrised replacement of the package's fixed numerals in its exterior chain
  (`ready` with η = 10^(−13) → `ready_rate` with η = etaR(s); `bad_heads`, `head_initial`, `head_band`,
  `class_estimate`, `high_law`, `inventory_start`, `low_first`, `independent_bound`, `decouple_relative`,
  `exterior` → the `_rate` versions). The two transfers (`Low.transfer`/`high_first` and
  `LegalBand.leading_transfer`) and `Progression.head_start` are the package's, used unchanged [read].

## 3. My rebuild on eventeo [verified]

- **Tree.** eventeo `~/research/n4-audit/` (new, created 06:41Z; `src/`, `build/`, `logs/` empty before the batch).
  Hold file `~/research/keep-up.n4-audit` created 06:41:07Z, removed 07:20Z.
- **Sources.** The nine `Z12/n4-lean/N4/*.lean` copied by scp; sha256 on ivory and on eventeo equal to
  `MANIFEST.txt` §1, 9 of 9 (`audit-n4/eventeo-sha.txt`, `manifest-sha.txt`). `batch.sh` recorded the sha256 of each
  file again at queue time (`run.log`), equal to the manifest.
- **The builder's `compile.sh`, read line by line before writing mine:** it compiles one module under
  `flock ~/research/pr-lean.lock`, `nice -n 19`, `timeout 1500 lean -o build/<M>.olean <M>.lean`, LEAN_PATH =
  the leanpath of `~/research/nice1-audit/leanpath.txt` : `~/research/nice1-audit/build` : its own build; writes only
  under `~/research/n4-lean`; removes a failed olean. Nothing objectionable; I used none of it.
- **My scripts** (`Z12/audit-n4/batch.sh`, sha256 8a7211ed…; `wrap.py` ba5c9253…): the same LEAN_PATH with
  `~/research/n4-audit/build` last (the package oleans read only; I wrote nothing outside `~/research/n4-audit`);
  each module under `flock ~/research/pr-lean.lock`, `nice -n 19`, a systemd scope with MemoryMax 10G and no swap,
  `timeout 1500 lean -o`; one module at a time; stop at the first failure. Detached (PID 57213); I blocked on my own
  batch lock four times (each call under 600 s) and did not poll otherwise.
  Before the start I checked that no `N4/` directory or `N4Audit.olean` exists in any LEAN_PATH entry or in the
  package build, so no import could pick up a foreign file.
- **Results** (UTC; lock waits of 2–4.5 min each from other jobs on the lock):

  | module | locked | wall s | peak RSS MB | exit |
  |---|---|---|---|---|
  | N4.ReadyRate | 06:48:05 | 9.3 | 6649 | 0 |
  | N4.HighRate | 06:52:45 | 9.6 | 6650 | 0 |
  | N4.ExteriorRate | 06:56:35 | 7.0 | 6622 | 0 |
  | N4.ExteriorLimit | 07:00:23 | 6.2 | 6599 | 0 |
  | N4.Main | 07:03:36 | 4.8 | 6595 | 0 |
  | N4.Rate | 07:07:12 | 7.3 | 6645 | 0 |
  | N4.OfStrips | 07:09:19 | 4.9 | 6763 | 0 |
  | N4.Final | 07:12:35 | 4.8 | 6762 | 0 |
  | N4.Check (builder's) | 07:16:43 | 4.9 | 6765 | 0 |
  | N4Audit (mine) | 07:19:39 | 5.4 | 6792 | 0 |

  (Exact lines in `audit-n4/eventeo-logs/run.log`.)
  No log contains "error", "warning" or "sorry" (grep, case-insensitive). Every `#print axioms` line in the nine
  module logs (38 lines) lists exactly [propext, Classical.choice, Quot.sound].
- **Identical output.** My nine oleans have the same sha256 as the builder's in `~/research/n4-lean/build/N4/`
  (read only), all nine (`audit-n4/olean-compare.txt`); the 21 axiom lines of `N4/Check.log` are identical to the
  manifest's (`audit-n4/check-axioms.txt`, diff empty).
- **My check file `Z12/audit-n4/N4Audit.lean`** (sha256 93f1a2d0…; imports `N4.Final` and `LowSieve`; no `open`).
  Statements typed by me from the definitions read in the clone, not copied from `Check.lean`: `exterior_estimate`
  (folded; and unfolded with `exteriorSize`, `guard`, `expectedInjections`, `Target` written out),
  `uniform_count` (folded; unfolded; and with `mainTerm` and `swaps` written out), `conj1_and_ratio` (folded; and
  with `conj1` and `observedRatio` written out), `count_rate`, `etaR_def` (by `rfl`), `etaR_pow_nine`,
  `exterior_rate`, `exterior_rate_base`, `actual_many`, each closed by the builder's theorem; plus two of my own:
  `mainTerm_pos` (0 < mainTerm b for b ∈ family, b ≥ 512, from the package's `Low.full_sieve`) and `niceList_iff`
  (= the author's `mem_niceList`). An Expr comparison (`#eval` in MetaM, my file only) printed:

      TYPECMP N4Audit.exterior_estimate vs N4.exterior_estimate: alpha-equal true
      TYPECMP N4Audit.exterior_estimate_unfolded vs N4.exterior_estimate: alpha-equal false
      TYPECMP N4Audit.uniform_count vs N4.uniform_count: alpha-equal true
      TYPECMP N4Audit.uniform_count_unfolded vs N4.uniform_count: alpha-equal false
      TYPECMP N4Audit.uniform_count_elementary vs N4.uniform_count: alpha-equal false
      TYPECMP N4Audit.conj1_and_ratio vs N4.conj1_and_ratio: alpha-equal true
      TYPECMP N4Audit.conj1_and_ratio_unfolded vs N4.conj1_and_ratio: alpha-equal false
      TYPECMP N4Audit.count_rate vs N4.count_rate: alpha-equal true
      TYPECMP N4Audit.etaR_pow_nine vs N4.etaR_pow_nine: alpha-equal true
      TYPECMP N4Audit.exterior_rate vs N4.exterior_rate: alpha-equal true
      TYPECMP N4Audit.exterior_rate_base vs N4.exterior_rate_base: alpha-equal true
      TYPECMP N4Audit.actual_many vs N4.actual_many: alpha-equal true

  "false" is expected for the unfolded forms (they are different terms, equal after unfolding definitions); the
  kernel accepted them, which is the check that matters for them.
- **Axioms, verbatim from `audit-n4/eventeo-logs/logs/N4Audit.log`:**

      'N4Audit.exterior_estimate' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.exterior_estimate_unfolded' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.uniform_count' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.uniform_count_unfolded' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.uniform_count_elementary' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.conj1_and_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.conj1_and_ratio_unfolded' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.count_rate' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.etaR_def' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.etaR_pow_nine' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.exterior_rate' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.exterior_rate_base' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.actual_many' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.mainTerm_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4Audit.niceList_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.exterior_estimate' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.uniform_count' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.conj1_and_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.count_rate' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.exterior_rate' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.exterior_rate_base' depends on axioms: [propext, Classical.choice, Quot.sound]
      'N4.actual_many' depends on axioms: [propext, Classical.choice, Quot.sound]

  The `#print` output of the definitions in the same log (`etaR`, `niceList`, `conj1`, `powTwoFamily`, `mainTerm`,
  `UniformCount`, `observedRatio`, `ExteriorEstimate`, `guard`, `exteriorSize`, `expectedInjections`, `assignments`)
  matches my reading in §1.

## 4. Text search of the nine sources [verified, grep on ivory]

grep over `Z12/n4-lean/N4/*.lean` (1,485 lines), the builder's `Check.lean` included:
| pattern | hits |
| --- | --- |
| `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`, `opaque`, `elab`, `macro`, `syntax`, `notation`, `run_cmd`, `#eval`, `set_option`, `instance`, `attribute`, `@[`, `deriving`, `csimp`, `ofReduceBool`, `trustCompiler`, `initialize`, `#exit`, `open … in` | 0 |
| `axiom` | 18, all `#print axioms` lines or the word in a comment; no `axiom` declaration |
| `local` | 6, all inside identifiers (`localValue`, `actual_many_localized`) |
| `private` | 11, all in comments (the restated lemmas are public `theorem`s of namespace `N4`) |
| zero-width / bidirectional Unicode | 0 |
| `open scoped Classical` | 2 (`ReadyRate`, `HighRate`): decidability instances inside proofs; no final statement is elaborated under it (`Final.lean` does not open it). Harmless. |

**Every `decide` (7):** `1 < 2` (ExteriorLimit 26), `0 < 2+3` twice (HighRate 216, 223), `0 < 2`, `3 ≠ 0`, `2 ≠ 0`,
`2*3 = 6` (ReadyRate 71, 79, 80, 81): closed numeral facts on ℕ, checked by the kernel. Harmless.

**Declarations.** 70 top-level declarations, all `theorem`s with proofs except three `def`s: `Kr`, `etaR`
(`ReadyRate`), `HighLawR` (`HighRate`), and the `example`s of `OfStrips` and `Check`. All in namespace `N4`; nothing
is declared in a package namespace, so nothing of the package can be shadowed or redefined. `variable (strips …)`
with `include strips` in `OfStrips` only (the hypothesis is discharged in `Final` by the package's
`StripLayout.strips`).

**The restated package lemmas are theorems with proofs, not assumptions [read]:** `short_mass` (HighRate 25–48,
induction), `len_range` (175–190), `same_lengths` (193–198), `band_lengths` (201–207), `band_roots` (210–237),
`exponent_cutoff` (ExteriorLimit 24–26). Each is a `theorem … := by …` whose proof uses only public package
lemmas (`mass_add`, `mass_pos`, `lt_pow_len`, `len_eq_log`, `Joint.legal_bands`, `mem_sieveRoots`, `fitsPowers`,
…) and Mathlib. If one of them stated something different from the package's private version, nothing would be lost:
they are used only as proved lemmas inside the N4 proofs, and the kernel checked them.

## 5. Written Theorem N4 against the compiled `exterior_rate` [read + arithmetic]

| | written Theorem N4 (§3, l. 148–161) | compiled `exterior_rate` |
| --- | --- | --- |
| η | 0 < η ≤ 1/20 | 0 ≤ η ≤ 1/20 (weaker; η = 0 makes `guard ≥ 3840` false, so nothing is added) |
| base | b = 2^s in the family, s ≥ 120000 | the same (`b ∈ powTwoFamily`, `b = 2^s`, `120000 ≤ s`) |
| guard | g = ⌊3ηL⌋ ≥ 3840 | `3840 ≤ Joint.guard p b`, the same g |
| targets | every t | `∀ t : Joint.Target b` |
| conclusion | 4g ≤ b AND the bound | the bound only; 4g ≤ b is not in `exterior_rate` (it is in `exterior_estimate`, proved there from the package's `guard_room`) |
| error | ε(b) ≤ 2.1·10^11·b^(−1/9), η_b = 2^(1/3)·b^(−1/9) | 10^12·etaR(s), etaR(s) ≤ 2^(17/9)·b^(−1/9) ≈ 3.70·b^(−1/9): ≤ 3.70·10^12·b^(−1/9) |

So: the same statement with a constant about 18× larger and one conjunct (4g ≤ b) moved to `exterior_estimate`;
no hypothesis added; one weakened (η ≥ 0). The builder's description ("Theorem N4 with larger constants and a rounded
parameter") is correct [judgement, from reading both]. The written consequence `ExteriorEstimate p` with
B(δ) = max(2^120000, 5K, ⌈(2.1·10^11/δ)^9⌉) appears in Lean (`exterior_estimate`) with
B = max(2^120000, 5K, 2^(9(n+1))), K > 3840/(3η), n > 10^12/δ: a much larger but valid threshold [read].
The private lemma at fixed depth 1152: `inventory_start_rate` has the depth as a variable T ≤ 1152 and is called at
T = 1152 (`independent_bound_rate`, l. 114–115); that is the lemma the chain needs (§8.6 item "failed compile") [read;
the compile of `exterior_rate` confirms the types fit].

## 6. Phase 2: the plan (run, see §9)

Not run (the director's instruction: eventeo's memory is shared with other heavy jobs). What a replay needs, with the
program's tools as recorded in `~/research/cmp/TOOLS.txt` (lean4export cd26dd8c, nanoda_lib 0.4.33 at 7aa17cf6, both
built with Lean 4.36.0), following `Z3/audit-lean/recheck-nanoda.sh`:
1. `LEAN_PATH` = the leanpath of `~/research/nice1-audit/leanpath.txt` : `~/research/nice1-audit/build` :
   `~/research/n4-audit/build` (my from-empty oleans of the nine modules and `N4Audit`).
2. Under the lock: `lean4export N4Audit -- N4Audit.count_rate N4Audit.uniform_count_unfolded
   N4Audit.conj1_and_ratio_unfolded N4Audit.exterior_estimate_unfolded N4Audit.exterior_rate N4.count_rate
   N4.uniform_count N4.conj1_and_ratio N4.exterior_estimate` into `~/research/n4-audit/cmp/n4.ndjson` (the closure is
   Mathlib plus 489 package modules plus the nine: expect several hundred MB and well over the 28,909 declarations
   of Z3; memory and time not measured here).
3. nanoda with `permitted_axioms` exactly [propext, Classical.choice, Quot.sound], `unpermitted_axiom_hard_error`
   true, `pp_declars` the five `N4Audit` names above, `proofs: false`.
4. Accept if "Checked … declarations with no errors", exit 0, and the printed statements equal §1.
The other auditor's package replay (`~/research/nice1-audit-cmp`, seen running at 06:41) would cover the 489 package
modules; a replay of the N4 closure re-checks those again unless the tool can start from a checked environment.

## 7. Reservations

1. **The imported oleans are audited, their non-pinned meanings are not.** `Z12/AUDIT-LEAN.md` (ACCEPTED, 06:58 UTC)
   covers exactly the build I imported, `~/research/nice1-audit/build`: all 498 modules compiled from empty from the
   unmodified published sources (sha256 checked before and after the build, no foreign olean on the path), standard
   axioms, `conj1` identical to the pinned text, and a second kernel on the closures of eleven roots
   (`conjecture_one` and the author's corollaries); it does not cover package declarations outside those closures that
   the N4 proofs use (these are replayed by my phase 2, §9), nor whether the package's own definitions (`mainTerm`,
   `profileCount`, `observedRatio`, `UniformCount`, `ExteriorEstimate`) express the conjecture's prediction.
2. **Non-explicit threshold B** in `uniform_count`, `conj1_and_ratio`, `count_rate` (and in `exterior_estimate`,
   where it is explicit in the proof but not in the statement). In `count_rate` it is
   max(2^120000, 5K, T, D) with T from the package's `permutation_l1` and D from its `Discrepancy`, both by
   existence only, and η the package's own existential constant from `mixing_exponential` [read in `Rate.lean`].
3. **"Large" hides at least b ≥ 2^120000** (a number of 36,124 decimal digits) in every proof here; nothing is said
   about any base below that, and nothing numeric was checked.
4. **The constant.** `count_rate`'s relative error is ≤ 4000000000012·b^(−1/9); it beats 1 only for b above about
   (4·10^12)^9 ≈ 2.6·10^113, irrelevant next to 2^120000, but it means the rate is a statement about astronomically
   large bases only.
5. **Only the family** b = 2^k, k ≥ 3, 4 ∤ k. Nothing for other bases, nothing for levels j ≥ 2.
6. **One builder, one build before mine.** My rebuild (§3) is the second, on the same machine, the same toolchain and
   the same package oleans; not an independent environment. Second kernel run in phase 2 (§9).
7. **`mainTerm`, `swaps`, `profileCount`, `observedRatio`, `UniformCount` are the package's definitions, not the
   pinned text's.** I read them (§1) and they mean what the claim says; whether the conjecture's author would phrase
   "the predicted constant" through them is outside this audit. `niceList` and `conj1` are the pinned ones.
8. **Readings, not proofs.** "The restated private lemmas are the package's" and "the `_rate` lemmas follow the
   package's chain line by line" are the builder's claims; I sampled them. Nothing depends on them: the final types
   are fixed and kernel-checked.

## 8. Not covered; rule notes

- **Not covered:** the audit of the outside package itself (other auditor); a second kernel (phase 2, §6); a
  line-by-line reading of every proof body (I read all nine files, the statements and the chain in full and the
  proofs in part; the kernel checked them); whether the oleans in `~/research/nice1-audit/build` are the package's
  sources compiled (the other auditor's hash lists); an elaboration with `autoImplicit false` (the final types are
  closed and match my own typed statements, so an auto-bound name cannot hide in them); numerics of any kind.
- **Rules.** No subagents. Nothing under `/tmp` or `/dev/shm`. On ivory: reading, editing, grep, sha256sum, scp,
  ssh and two text-splicing `python3 -I` runs of well under a second (no load reading before them: a slip, though
  they compute nothing); no lean, lake, cargo, npm. On eventeo: only `~/research/n4-audit/` and my hold file were
  written; `~/research/nice1-audit/` and `~/research/n4-lean/` were read only; no lake command; one Lean process at a
  time, each under the shared lock. No sleep, no wait loop; four single blocking `flock -w 570` calls on my own batch
  lock and one status read before them. Killed nothing. Nothing pushed, posted or sent. `ps` at the end: nothing of
  mine running on ivory or eventeo.
- **Slips:** (1) the report's state block was overwritten once by a template write at about 06:54 and restored within a minute;
  (2) the two short python text splices on ivory were run without reading the load first.

## 9. Phase 2: second kernel [verified]

Run on the coordinator's order after the first hand-back. Driver `Z12/audit-n4/run-cmp.sh` (sha256 bb2fcecb…), eventeo
PID 64540, started 07:22:46Z, end marker `ALL DONE 2026-12-24T07:26:36Z`; logs copied to `Z12/audit-n4/eventeo-logs/cmp/`.
Tools read-only: lean4export cd26dd8c, nanoda_lib 0.4.33 at 7aa17cf6 (`~/research/cmp/TOOLS.txt`).
- **Export** (under `flock ~/research/pr-lean.lock`, locked 07:24:22Z after a 1.5 min wait; 52 s; peak 7.0 GiB; cap
  11 GiB, no swap): from module `N4Audit`, LEAN_PATH = leanpath : `~/research/nice1-audit/build` :
  `~/research/n4-audit/build`; the dependency closure of 22 roots: `N4.exterior_estimate`, `N4.uniform_count`,
  `N4.conj1_and_ratio`, `N4.count_rate`, `N4.exterior_rate`, `N4.exterior_rate_base`, `N4.actual_many` and the 15
  `N4Audit` theorems of my check file (all typed statements, `mainTerm_pos`, `niceList_iff`), Mathlib and core
  included. 524,796,537 bytes, 9,893,474 lines, sha256 538c58b2452950ba.
- **nanoda** (outside the lock, nice 19, cap 1500 MB, no swap, 2 threads; 79.5 s, peak 608 MiB): permitted axioms
  exactly {propext, Classical.choice, Quot.sound}, any other a hard error. Last line: **"Checked 59954 declarations
  with no errors"**, exit 0. It printed the seven N4 theorems, my unfolded statements and `mainTerm_pos` with the
  types of §1/§3 (proofs suppressed), the definitions `N4.etaR`, `ExteriorEstimate`, `UniformCount`, `conj1`, and
  admitted only the three permitted axioms.
- **What was replayed:** everything the 22 roots depend on, so every package declaration the N4 proofs use (the
  kernel cannot accept a term naming a constant it was not given). This closes the gap of reservation 1 for the
  package declarations outside the eleven roots of `AUDIT-LEAN.md` §8.
- **Not replayed:** N4 declarations outside these closures (e.g. the `example`s of `N4.Check` and `N4.OfStrips`,
  which are `example`s and leave no constant), and the package declarations that no root uses. The two kernels
  (Lean's and nanoda) ran on the same machine from the same oleans.
