# AUDIT of `conj6k` (library `C6K`, k = 17, 18, 19): independent rebuild and statement audit

Auditor: one agent, alone, 2026-12-15 (about 12:57–13:14 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the director's
substitutions for `conj6k`; form and depth as in `F6W2/conj6w2/AUDIT.md`. I did not write this package and changed
nothing in it. Evidence: `audit/`. `NOTES.md` was read last, after everything below was established.

## Verdict

**PASSED.** The mirror rebuilds from an empty build directory on a separate checkout with the package's own
`build.sh` (and its memory caps): every step exit 0, no `sorry` and no error in any log; `leanchecker` (Lean
v4.36.0's kernel replay) passes on every one of the 12 modules, one module per process. `C6K.witness_17`,
`C6K.witness_18`, `C6K.witness_19`, `C6K.ok2_sound` and the three `Check.lean` ascriptions each depend on exactly
`[propext, Classical.choice, Quot.sound]`; the kernel checks `C6K.ok17/18/19` on `[propext]`. Read through the
pinned definitions, each witness theorem says: *at base b = 2^k (k = 17, 18, 19) there is a root n of the
square-and-cube length problem whose square and cube together use at least 3b/4 distinct digit values*, the same
shape as `F6W.witness_k`. My own exact Python, building each root from its **source** definition (C6M's parameters
for 17 and 19, the contributed row for 18), gives membership in I_b and D − 3b/4 = +366, +1,091, +1,431, and the
Lean definitions `C6K.n17`, `n18`, `n19` equal those integers (bit length and residues modulo six primes, by
`#eval`). The package proves three existence statements at three bases; it does **not** prove
`Niceness.conj6constructive`.

## Part 1: rebuild

**Sources** (`audit/mirror-sources.sha256`, `audit/checkout-after.txt`). The mirror matches every line of
`F6K/MIRROR.sha256` (header: eventeo HEAD `4ac765fe…`). My checkout `eventeo:~/research/leanc/audit-conj6k/` was
made by rsync from the mirror without `NOTES.md` and `logs/`; its 22 source files hash equal to the list before and
after the builds ("CHECKOUT=MIRROR-after"). I never read or touched `~/research/leanc/conj6k/`, `scratch-6k/` or
`scratch-6k2/`.

**Dependencies** (`audit/deps.txt`, `audit/nc-reference.sha256`). Nothing downloaded; no `lake update`, no
`cache get`. `.lake/packages` is a directory of ten absolute links, each the `readlink -f` of the matching link of
`~/research/leanc/conj6w2/.lake/packages` (→ `leanc/digitsum-crude/.lake/packages/*`, `niceness-conjectures` →
`leanc/conj10/.lake/packages/`), the same targets as `audit-conj6w2`'s. Every clone is at its
`lake-manifest.json` revision with a clean tree (mathlib `fc4f59e5…`, batteries `b4b25a38…`, aesop, Qq, plausible,
LeanSearchClient, importGraph, proofwidgets, Cli: identical to `F6W2/conj6w2/audit/eventeo-deps.txt`).
`niceness-conjectures` is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean, and its `conjectures/lean/` is
sha256-identical, file for file (eight files incl. `lakefile.toml`, `lean-toolchain`), to the reference copy
`2026-11-external/dan-1130/conjectures/lean/` (`Basic.lean eca15a04…`, `Statements.lean 4cea6a1a…`) used in the
F6W2 audit.

**What `build.sh` does** (read before running). Deletes `build/`; then, sequentially, one process at a time,
`nice -n 19`, `timeout 540` per step, each step waiting (≤ 5 min) until available memory − 3 GB ≥ 8 GB:
(0) `gen/gen.py --check` (Python, `ulimit -v 2 GB`); (1) core-only modules `Core, D17, D18, D19, R13, R14, R15`
with `lean -j1 -s 65536 -o build/C6K/<m>.olean` under `ulimit -v` = available − 3 GB, `LEAN_PATH=build`;
(2) Mathlib modules `Fields, Bridge, Witness, Regression, Check` via `lake env lean` in a systemd user scope with
`MemoryMax` = available − 3 GB, `MemorySwapMax=0`; (3) `leanchecker <module>` for each of the 12 modules, one per
process, same scope. It stops on the first non-zero exit or any log line matching `sorry`/`error`, and appends the
`#print axioms` lines of `Check.log` to the summary. Each step is wrapped by `tools/wrap.py` (5 lines: runs the
command, prints wall time, `ru_maxrss` of children, exit code). It writes only inside the package directory. I ran
it unchanged in my checkout (it `cd`s to its own directory), detached with nohup (PID recorded), and polled.

**Build** (`audit/logs/build-summary.txt`, `audit/logs/<step>.log`; 12:59:47–13:03:48 UTC; eventeo load ≈ 6–7
from other jobs; available memory 13–14.7 GB at each start, caps 10.9–11.9 GB):

| step | exit | wall (s) | peak RSS (MiB) | builder's (s / MiB) |
|---|---|---:|---:|---|
| gen-check | 0 | 5.8 | 78 | 5.6 / 78 |
| Core | 0 | 1.1 | 479 | 0.9 / 479 |
| D17 | 0 | 2.5 | 1,208 | 2.1 / 1,208 |
| D18 | 0 | 5.2 | 2,280 | 4.8 / 2,280 |
| D19 | 0 | 12.4 | 4,486 | 11.2 / 4,486 |
| R13, R14, R15 | 0 | 0.9, 0.7, 1.6 | 500, 535, 601 | — |
| Fields | 0 | 21.5 | 6,669 | 14.6 / 6,666 |
| Bridge | 0 | 12.1 | 6,564 | 10.8 / 6,566 |
| Witness | 0 | 7.4 | 6,532 | 6.5 / 6,533 |
| Regression | 0 | 7.6 | 6,532 | 6.5 / 6,533 |
| Check | 0 | 9.4 | 6,525 | 7.0 / 6,525 |
| leanchecker Core, D17, D18, D19 | 0 | 8.7, 10.2, 13.0, 20.7 | 827, 1,186, 2,260, 4,467 | 8.3–19.2 / same ±1 |
| leanchecker R13, R14, R15 | 0 | 8.9, 9.0, 9.1 | 829, 829, 827 | — |
| leanchecker Fields, Bridge, Witness, Regression, Check | 0 | 19.3, 13.8, 12.3, 12.7, 12.6 | 6,078–6,088 | — |
| `Audit.lean` (mine, Mathlib scope) | 0 | 10.2 | 6,543 | — |
| `EvalTests.lean` (mine, core, scope cap 8.9 GB) | 0 | 52.9 | 491 | — |

Peak RSS of Mathlib steps includes ~6 GB of mapped Mathlib oleans. Warnings: 14 linter/deprecation warnings in
`Fields` (unused variable, unused simp args, unreachable tactic, deprecated `Set.mem_setOf_eq`) and 2 in `Bridge`
(deprecated `if_pos`, `if_neg`); none mentions `sorry`; none affects what is proved.

**Axioms** (`audit/logs/Check.log`, `Witness.log`, `D1x.log`, and again in my `audit/logs/Audit.log`):
`[propext, Classical.choice, Quot.sound]` for `witness_17/18/19` (Check), `C6K.witness_17/18/19`, `C6K.ok2_sound`;
`[propext]` for `C6K.ok17`, `C6K.ok18`, `C6K.ok19`.

**Keyword scan** (`audit/keyword-hits.txt`; whole-word grep over the 11 `C6K/*.lean` files and `Check.lean` for
`sorry admit axiom native_decide unsafe implemented_by extern opaque partial instance notation macro syntax elab
set_option local scoped attribute @[ #eval run_cmd initialize IO ofReduceBool Classical _root_ export decide
noncomputable private sorryAx Lean.`):
- none of `sorry`, `admit`, `axiom` (only `#print axioms`), `native_decide`, `unsafe`, `implemented_by`, `extern`,
  `opaque`, `partial`, `instance`, `notation`/`macro`/`syntax`/`elab`, `local`, `scoped`, `attribute`, `@[`,
  `#eval`, `run_cmd`, `initialize`, `IO`, `ofReduceBool`, `Classical`, `_root_`, `export`, `noncomputable`,
  `private`, `Lean.`.
- `set_option maxRecDepth 100000 in` before each `ok<k>` (D17:9, D18:16, D19:9, R13:9, R14:9, R15:9). **Harmless**:
  an elaborator recursion limit; it does not change what the kernel checks.
- `decide +kernel`: one per generated module (`ok17`, `ok18`, `ok19`, regression `ok13–15`). The kernel reduces the
  `Decidable` instance of `ok2 … = true` to `isTrue` itself (GMP-accelerated `Nat` literals and bit operations);
  checked like any other term, no axiom added (unlike `native_decide`/`ofReduceBool`, absent from every printout),
  and replayed by `leanchecker`. Other `decide` hits are inside proofs in `Fields.lean` (`decide (q < w)` as a Bool
  term in lemma statements) and comments.

**Name check (extra check 5).** `Core.lean` keeps the spike's unused design-1 definitions `recs`, `pack`, `word`,
`lower`, `ok`; `C6K.word : ℕ → ℕ → ℕ → ℕ → ℕ` is a different constant from `Niceness.word : ℕ → ℕ → ℕ → ℕ →
List ℕ`. With `pp.fullNames`, the types of `C6K.witness_17/18/19` and `witness_17` mention exactly `Niceness.I`,
`Niceness.distinctLetters` and core/Mathlib arithmetic (constant list printed by my `Audit.lean`); `ok2_sound`'s
type adds only `C6K.ok2`. The transitive closure of `C6K.*` constants reachable from the type and proof of each
final theorem (184–191 names, printed in `Audit.log`) contains **none** of `C6K.word`, `C6K.lower`, `C6K.ok`, `recs`,
`pack`, nor any `C6K.Regression.*`. `word2_fields` (Bridge) is stated with `Niceness.word (2 ^ k) 2 3 n`, printed
with its full name. My `Audit.lean` also retypes the three statements and `ok2_sound` against the pinned names as
`example`s closed by the package's theorems; all type-check.

## Part 2: statement audit

### The statements, as printed by Lean (`audit/logs/Audit.log`)

```
C6K.witness_k : ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n      (k = 17, 18, 19)
C6K.ok2_sound : ∀ (k l2 l3 n : ℕ), 1 ≤ k → C6K.ok2 k l2 l3 n = true →
                  n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n
```

`Check.lean`'s `witness_17/18/19` are the same three statements, verbatim, ascribed to the `C6K` theorems. The
statement shape is identical to `F6W.witness_k` in `F6W2/conj6w2/AUDIT.md`.

### The pinned definitions, literally (printed by Lean)

- `I b = lengthRoots b 2 3 = {n ∈ range (b ^ rootBound b 2 3) | len b (n^2) + len b (n^3) = b}`,
  `rootBound b 2 3 = (b − 2)/(2+3) + 1` (ℕ: truncated subtraction, floor division; not degenerate at b ≥ 2^17),
  `len b x = (Nat.digits b x).length` (number of base-b digits, no leading zeros, 0 for x = 0).
  So **n ∈ I_b ⇔ n < b^(⌊(b−2)/5⌋+1) and ℓ_b(n²) + ℓ_b(n³) = b**; n = 0 is excluded by the length condition.
- `distinctLetters b n = (Nat.digits b (n^2) ++ Nat.digits b (n^3)).toFinset.card`: **the number of distinct digit
  values occurring among the digits of n² and n³** (internal zeros count, leading zeros do not exist).
- So `witness_k` says: **at b = 2^k there is n < b^(⌊(b−2)/5⌋+1) with ℓ_b(n²) + ℓ_b(n³) = b whose square and cube
  together show at least 3b/4 distinct digit values (4·D ≥ 3·b).** 17, 18, 19 are in `powTwoFamily`
  (= {2^k : k ≥ 3, 4 ∤ k}; three `example`s in `Audit.lean`).
- Non-vacuity: the existential is witnessed by a specific, large root (below), not a degenerate value; 4D ≥ 3b is a
  real constraint (D ≤ b; random-like n give about 0.63b; the C6M family at k = 15 gives 0.57b).

### `ok2` and what it calls, in ordinary words (extra check 2)

Write b = 2^k, w = k + 1. A natural number is read as consecutive w-bit **fields** (`fld w x i = ⌊x/2^(wi)⌋ mod 2^w`).
`ok2 k l2 l3 n` is true iff all of:
1. `l2 + l3 = 2^k`;
2. `n < (2^k)^((2^k − 2)/5 + 1)` (literally the `rootBound` bound);
3. `(2^k)^(l2−1) ≤ n² < (2^k)^l2` and `(2^k)^(l3−1) ≤ n³ < (2^k)^l3`, i.e. l2, l3 are **exactly** the base-b
   lengths of n², n³ (`digits_length_of_bounds`; l = 0 is excluded inside the proof because it would force n = 0
   and then the other lower bound fails);
4. with W = n² + n³·2^(k·l2) (its 2^k k-bit blocks are the l2 digits of n² followed by the l3 digits of n³),
   y := `sortB k w k (spread k k W)`: `spread` re-spaces the k-bit blocks into w-bit fields (one clear guard bit
   each), `sortB` is a word-parallel bitonic network of k(k+1)/2 compare-exchange stages; then
   `sorted2` holds: with prev = y shifted up by one field (field −1 = 0, truncated to 2^k fields) and G = the guard
   bits, ((y | G) − prev) & G = G, i.e. every guard bit survives, i.e. y₀ ≤ y₁ ≤ … ≤ y_{2^k−1};
5. `3·2^k ≤ 4·changes2`, where `changes2` = #{i < 2^k : yᵢ ≠ yᵢ₋₁} (y₋₁ = 0): e = y xor prev is non-zero exactly
   in those fields; ((e | G) − ones) keeps the guard bit exactly there; shifted down to the field bottoms and summed
   by reduction mod 2^w − 1 (exact, since the sum ≤ 2^k < 2^w − 1).

**Why true implies the conclusion** (`ok2_sound`, proved for all k ≥ 1, l2, l3, n; the proof is Lean's, I read its
structure): items 1–3 give n ∈ I_b directly (length sum = l2 + l3 = b, the bound is the same expression). For the
count: (a) `word2_fields`: each of the 2^k fields of the spread word is a digit of n² or n³ — because l2, l3 are the
exact lengths, field i < l2 is digit i of n² and field i ≥ l2 is digit i − l2 < l3 of n³, both genuine list
elements of `Nat.digits` (no padding zero can be counted); (b) `sortB_fld`: every stage only replaces a field by its
partner field, so every output field equals some input field (the network is **not** proved to sort, and need not
be); (c) `changes2_le`: if `sorted2` passed, the number of changes in a non-decreasing sequence is at most its number
of distinct values. Hence 3b ≤ 4·changes ≤ 4·|values of y| ≤ 4·|values of word| ≤ 4·distinctLetters. If the network
failed to sort, `sorted2` would be false and the kernel check would fail; it cannot pass wrongly.

**The check is not trivially true** (`audit/EvalTests.lean`, `audit/logs/EvalTests.log`; `#eval`, i.e. compiled /
interpreted code, **untrusted evidence only**): `ok2` returns **false** on
`b^(L−1)` at k = 13 (in I_b, D = 2, true lengths); the C6M-family root at k = 15 (2^15 − 1 composite; in I_b,
D = 18,664 < 24,576, true lengths; its count is 18,663); `b^L` at k = 13 (outside I_b) with lengths summing to b and
with its true lengths; the regression root n₁₃ with (l2, l3) shifted by (+1, −1) and (−1, +1), and at the wrong k;
n17 with (l2, l3) shifted both ways; n17 + 1. It returns **true** on n₁₃ and n17 with their true lengths.
`sorted2` on the unsorted packed word of n17 is false; on the network outputs for n17, n18, n19 it is true.

### The roots, recomputed (extra checks 1 and 6; `audit/roots.py`, `audit/roots.out`)

My own script (plain Python integers on eventeo, 5.0 s, 82 MiB; it does not import the package's `gen/`) rebuilds
n₁₇, n₁₉ from C6M's parameter recipe (`PROOF.md` §1 as transcribed in `C6M/c6m_lib.py`, re-typed, giving
H, τ = 185286452602, 10179642318 at E = 26212 and 53548052343051, 184264388583 at E = 104855 — the numbers in the
Lean files) and n₁₈ from the contributed row (`contrib-checks/pr6/rows.txt` line 1, read with the display of the
contribution's `NOTES.md`: n = f p² b^(L−3) + (b^E−1)/p + A b^E + Σ_{i=1}^{s−1}((B+(i−1)Δ) mod M) b^(E−im) + C). Digits
by slicing the binary expansion into k-bit blocks.

| k | b | bits(n) | n < bound | ℓ(n²), ℓ(n³) (sum) | D | D − 3b/4 | 0 a digit | changes (sorted, from 0) | `#eval` changes2 |
|---|---:|---:|---|---|---:|---:|---|---:|---:|
| 17 | 131,072 | 445,642 | yes | 52,429, 78,643 (131,072) | 98,670 | **+366** | no | 98,670 = D | 98,670 |
| 18 | 262,144 | 943,715 | yes | 104,858, 157,286 (262,144) | 197,699 | **+1,091** | yes | 197,698 = D − 1 | 197,698 |
| 19 | 524,288 | 1,992,291 | yes | 209,715, 314,573 (524,288) | 394,647 | **+1,431** | no | 394,647 = D | 394,647 |

All three match the expected surpluses, the contribution's claimed D = 197,699 for k = 18, and C6M's D values; the
lengths equal the l2, l3 in `ok17/18/19`. For k = 18, 4·197,698 = 790,792 ≥ 786,432, so the D − 1 count still passes
(margin 1,090 in D units). **Same integers in Lean:** `#eval` of `C6K.n17/n18/n19` gives the same bit lengths and the
same residues modulo 10⁹+7, 10⁹+9, 998244353, 2⁶¹−1, 2⁸⁹−1, 2¹²⁷−1 as my Python (all 18 residues agree; also for
the regression root n₁₃). Reading the texts: `n18`'s `lsum … 395` sums i = 0..394 of ((B + iΔ) mod M)·b^(E−(i+1)m),
which is the contributed Σ_{i=1}^{395} ((B+(i−1)Δ) mod M) b^(E−im), with s − 1 = 395; `(b^E − 1)/p` is exact.
Since the theorems are existential, the identity of the roots matters for provenance, not for soundness.

### Generated files (extra check 4)

`gen/gen.py --check` (step 0 of the build, `audit/logs/gen-check.log`): all six generated modules REPRODUCED byte
for byte. Contents: `C6K/D17.lean`, `D19.lean`: one short formula `def n<k> := H * (2^k)^E + ((2^k)^E − 1)/(2^k − 1)
+ τ` and `theorem ok<k> : ok2 k l2 l3 n<k> = true := by decide +kernel`; `C6K/D18.lean`: `lsum`, the block formula
`n18` with the row's nine numbers, and `ok18`; `R13.lean` (formula), `R14.lean`, `R15.lean` (one hexadecimal literal
each, = `C6T/witness_k14.txt`, `_k15.txt`, sha256 `b45ec7ff…`, `0559b479…`, the roots of the audited F6W2 package):
regression only. `gen/c6m_lib.py` is byte-identical to `C6M/c6m_lib.py` (sha256 `a042988d…`). **No certificate data
exists to trust**: the only inputs are the roots (formulas with ≤ 14-digit parameters, or the two regression hex
roots), and the kernel recomputes n², n³, the word, the network, the order check and the count; the generator's
printed D values are comments.

### `leanchecker` over several modules in one process (extra check 3; `audit/logs/replay-together*.log`, `replay-bisect.txt`)

Reproduced: `leanchecker C6K.Core C6K.R13 C6K.R14 C6K.R15 C6K.Fields C6K.Bridge C6K.Witness C6K.Regression Check`
in one process, same scope form as `build.sh` (cap 11.2 GB), died with **SIGSEGV (exit 139) after 78.9 s, peak RSS
10.7 GB, no message**. Characterisation, one run each: with `ulimit -s unlimited`: exit 139 after 74.6 s; with
`ulimit -s 1048576` (1 GiB, so also a 1 GiB default thread stack): exit 139 after 78.5 s — so not a stack-size limit
of the main or default threads, and not the memory cap (peak < cap; a cgroup kill would be SIGKILL, 137). Bisection:
the four core-only modules together pass (exit 0, 32 s, 1.5 GB; the builder's attempt 1 also passed D17–19
together); **two Mathlib-importing modules together (`C6K.Witness Check`, both tiny) crash** (exit 139, 20.9 s,
7.4 GB). So the crash follows from giving one `leanchecker` process more than one module whose imports include
Mathlib, independent of this package's content: a defect or limitation of the tool's multi-module mode in v4.36.0,
not of the proof. It **does not bear on trust**: every module passes `leanchecker` alone, and the elaborator's own
kernel check (the normal build) passed for every module.

### What the theorems do NOT prove

- **Existence at three fixed bases** (2^17, 2^18, 2^19). Nothing about other members of `powTwoFamily` (k = 16 is
  not covered; nothing above 19).
- **Not** `Niceness.conj6constructive`: no RAM program, no running-time bound, no uniformity in b; the roots are
  formulas, not the proved output of an algorithm.
- Only the lower bound 4D ≥ 3b; the exact D values (98,670, 197,699, 394,647) are not proved in Lean (the kernel
  certifies a count ≤ D). No niceness (D = b). The provenance of the roots (C6M, the contribution) is outside the
  Lean; nothing in the proofs depends on it.
- The regression theorems `C6K.Regression.witness_13/14/15` were built and replayed but are duplicates of audited
  results and are not imported by `Check.lean`.

## What I could not check / notes

- I did not inspect the kernel's GMP-accelerated `Nat` operations themselves (standard trusted base of Lean 4), nor
  the cause inside `leanchecker` of the multi-module SIGSEGV.
- I read `ok2_sound` and the three structural lemmas' statements and the overall proof structure; the 735-line field
  calculus in `Fields.lean` is trusted to the kernel (it builds, replays, and uses no extra axiom), not re-proved by
  hand.
- I did not measure the cgroup's own memory peak (`NOTES.md` cites 4.6 GB for the builder's crash; I report
  `ru_maxrss`, which includes mapped oleans).
- `NOTES.md` (read last) agrees with everything above (statements, axioms, roots, counts, D vs D − 1, the regression
  role, the unused design-1 definitions); times within 1–7 s and peaks within 3 MiB of mine.
- To read a process list I once used `pgrep -x -n wrap.py` (read-only, not `-f`/`-P`; it matched nothing of mine).
  Nothing of mine is left running on eventeo (the only Lean process afterwards ran in `scratch-6k2`, not mine; no
  transient scope of mine remains) or on ivory. The checkout `eventeo:~/research/leanc/audit-conj6k/` (with its
  `build/`) and my Python directory `eventeo:~/research/leanc/audit-conj6k-py/` are left in place.
