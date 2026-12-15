# AUDIT of `conj12b` (library `F12B`): independent rebuild and statement audit

Auditor: one Opus agent, alone, 2026-12-15 (01:03–01:26 UTC; the end time was corrected by the director from the clock). Brief: `LEANC/BRIEF-AUDIT.md` with the director's
substitutions for `conj12b`. I did not write this proof and changed nothing in it. Evidence: `audit/`.

## Verdict

**Passed.** The mirror (= integration head `83a5840`, byte for byte) rebuilds on a separate checkout, module by
module, every exit status 0, no `sorry` anywhere. `conj12_large`, `conj12_above` and the eight named theorems
depend only on `[propext, Classical.choice, Quot.sound]`. Read through the pinned definitions of the conjectures
repository, the statements say what they claim. `conj12_large` is the written theorem with `a ≠ c` added. `core`
covers a = c as well, and from it I derived the full written theorem in Lean (`audit_written_theorem`).
`conj12_above` is `Niceness.conj12` with one added hypothesis, `10 ^ (10 ^ 9) + 1 ≤ b`. **The package does not
prove `Niceness.conj12`.** It reduces conj12 to the bases 2 ≤ b ≤ 10^(10⁹); I proved this reduction in Lean
(`audit_conj12_reduction`).

## Part 1: rebuild

**Sources.** `audit/mirror.sha256` (25 files of the mirror, without `NOTES.md`, `build.sh`, `AUDIT.md`, `audit/`)
= `audit/integration-head.sha256` (`git show 83a5840:<file>` in the formalisers' directory, read only; its HEAD is
`83a58408…`) = `audit/eventeo-checkout.sha256` (my checkout `eventeo:~/research/leanc/audit-conj12b/`, rsync from
the mirror).

**Dependencies** (`audit/deps.txt`). Nothing was downloaded, and no `update` or `cache get` was run.
`.lake/packages` is a real directory of ten absolute symbolic links, each the `readlink -f` of the matching entry
of `conj12b/.lake/packages`. Every linked clone is at the revision in `lake-manifest.json` with a clean tree
(mathlib `fc4f59e5…`, batteries, aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets, Cli).
- `niceness-conjectures` (→ `conj10/.lake/packages/…`) is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean.
  Its `conjectures/lean/` is sha256-identical to the reference copy `2026-11-external/dan-1130/conjectures/lean/`
  (`audit/nc-reference.sha256` = `audit/nc-eventeo.sha256`; `Statements.lean 4cea6a1a…`, `Basic.lean eca15a04…`).
- The path dependencies resolve to `~/research/leanc/weyl-top` and `~/research/leanc/conj12p`. Their `.lean`
  sources are byte-identical to the audited mirrors `LEANC/weyl-top/` and `F12/conj12p/`. The only difference is
  the earlier auditors' `audit/Audit.lean` in each mirror, which is not part of either package
  (`audit/{weyltop,conj12p}-{mirror,eventeo}.sha256`).
- Before building, `lake build --no-build WeylTop F12 Mathlib NicenessConjectures.Statements` reported "All targets
  up-to-date (18294 jobs)", exit 0 (`audit/logs/nobuild-deps.log`). Nothing in either path dependency was rebuilt.
  The job counts of the module builds stay at the package's own increments.

**Builds** (Lean v4.36.0; `nice -n 10 timeout 580 lake build <m>`, one Lean process at a time, each in the
foreground of its own call; helper `audit/logs/build-helper.sh`, logs `audit/logs/<m>.log`, `summary.txt`):

| target | exit | s | | target | exit | s |
|---|---|---|---|---|---|---|
| `F12B.Defs` | 0 | 26 | | `F12B.Freq` | 0 | 248 |
| `F12B.LumenChain` | 0 | 6 | | `F12B.Binary` | 0 | 49 |
| `F12B.LumenLift` | 0 | 4 | | `F12B.Junctions` | 0 | 33 |
| `F12B.Scale` | 0 | 28 | | `F12B.TwoRun` | 0 | 33 |
| `F12B.Fourier` | 0 | 27 | | `F12B.Blocks` | 0 | 41 |
| `F12B.Bins` | 0 | 30 | | `F12B.Decomp` | 0 | 37 |
| `F12B.Linear` | 0 | 72 | | `F12B.Short` | 0 | 37 |
| `F12B.Shift` | 0 | 29 | | `F12B.Long` | 0 | 44 |
| `F12B.Tail` | 0 | 27 | | `F12B.Main` | 0 | 25 |
| `F12B.Drift` | 0 | 28 | | `F12B` | 0 | 26 |
| `lake env lean Check.lean` | 0 | 7 | | `lake env lean Audit.lean` | 0 | 12 |

No log mentions `sorry` (`grep -i sorry` over every log: no file). The warnings are only these kinds:
- module-system import notices;
- deprecated `if_pos`/`if_neg`;
- unused variables and unused tactics (`beta_reduce`);
- "exponent 2000000 / 8000000 / 4630 exceeds the threshold 256, exponentiation operation was not evaluated". This
  is the elaborator declining to evaluate a power, which is harmless and is what the package intends.

`Audit.lean` took three runs. The first two failed in my own lemmas, which touched the numeral directly: "maximum
recursion depth", and "the kernel refused to evaluate `Nat.pow`". I rewrote those lemmas for a variable exponent,
instantiated afterwards, as the package does. Nothing of the package was involved.

**Axioms** (`audit/logs/check.log`, `audit/logs/audit.log`). Each of the following depends on exactly
`[propext, Classical.choice, Quot.sound]`:
- the package's theorems `conj12_large`, `conj12_above`, `core`, `twoRun_of_digits`, `niceDig_of_nice`,
  `short_case`, `long_case`, `freq_lemma`, `binary_obstruction`, `nice_decomp`, `big_of_numeral`;
- the contributor's `Lumen.Chain.chain`, `obstruction`, `Lumen.Lift.binFrequency`, `Rep.triple`, `align`,
  `allFour` (printed during the build);
- all my audit lemmas.

**Step 3, by grep over the 19 modules, `F12B.lean`, `Check.lean`** (`audit/keyword-counts.txt`,
`audit/keyword-hits.txt`). None of these occur: `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`,
`implemented_by`, `extern`, `opaque`, `private`, `notation`/`macro`/`syntax`/`elab`, `attribute`, `@[…]` (so no
`@[simp]` and no `@[implemented_by]`), `instance`, `local`, `scoped`, `export`, `_root_`, `Classical`,
`ofReduceBool`. Hits:
- `decide` occurs once, in a comment (`Scale.lean:117`). `partial` occurs once, in a comment (`Defs.lean:44`).
  Both are harmless: neither is in code.
- (b) **`set_option` occurs twice**: `Linear.lean:329` `set_option maxHeartbeats 1000000 in` (before
  `linear_estimate`) and `Freq.lean:404` `set_option maxHeartbeats 1600000 in` (before `freq_lemma`). These are
  **harmless**: an elaboration time limit, which does not weaken the kernel check.
- `noncomputable def`: eight hits (`esum`, `fsum`, `binc`, `chi`, `coef`, `qsum` in `Defs`; `value`, `deriv` in
  `LumenChain`). They are **harmless**: complex exponential sums used inside proofs, and none occurs in
  `conj12_large`.
- `#print axioms`: four in `LumenLift` and two in `LumenChain`, from the contributor's files. These are commands
  that only print.
- `lakefile.toml` sets `autoImplicit = false`, which is stricter than the default.
- **Namespaces.** A kernel-side scan in `Audit.lean` covers every constant declared by an `F12B.*` module: **1030
  constants**. Of these, 1014 are in `F12B` and 16 are in `Lumen.Chain`/`Lumen.Lift` (the contributor's two files,
  `value`, `deriv`, `product`, `chain`, `obstruction`, `Rep`, `Rep.plus/unique/triple`, `binFrequency`, `align`,
  `allFour` and their equation lemmas). **None is outside `F12B` and `Lumen`.** Nothing is declared in `Niceness`,
  `Nat`, `List` or `F12`, so no symbol of the main statements is shadowed. A small inaccuracy in the blueprint
  §1: it says "nothing is defined in the namespace `Lumen`", but the two verbatim files do define `Lumen.*`.
  Nothing else uses those names; a clash with `WeylTop`/`F12` would have failed the build.

**(a) The numeral `10 ^ (10 ^ 9)`** (fixed-string grep) occurs in code only at:
- `Scale.lean:118` (`big_of_numeral`, whose proof is the term `big_of_pow (10 ^ 9) le_rfl hb`);
- `Main.lean:39` and `Main.lean:47` (the statements of `conj12_large` and `conj12_above`);
- `Main.lean:43` (`two_le_of_pow (10 ^ 9) hb`, which passes the exponent `10 ^ 9`);
- `Check.lean:4`.

Beyond these it appears only in comments in `Defs`, `Scale` and `Main`. That matches what was expected.
`Big b := 3 * 10 ^ 9 ≤ LL (b - 1) ∧ Tsc (b - 1) ^ 2000000 ≤ b - 1`, with `LL m = Nat.log 2 m + 1` and
`Tsc m = LL m ^ 4`. Every fact about powers of ten is proved for a variable exponent: `LL_large_gen e`,
`big_of_pow e`, `two_le_of_pow e`. Nothing evaluates the big power. There is no `decide`, `native_decide` or
`implemented_by` anywhere, and `norm_num` appears only on small numerals (`10 ^ 36 ≤ (3·10⁹)⁴`, `2³¹ ≤ 3·10⁹`,
exponent comparisons such as `4699 ≤ 2000000`). The kernel would in any case refuse to evaluate `10 ^ (10 ^ 9)`
(I hit that refusal myself).

**(d) The contributor's files.** `diff ~/.cache/nc-steward/pr9/contrib/lumen/c12-effective/Chain.lean
F12B/LumenChain.lean` and the same for `Lift.lean` (`audit/diff-LumenChain.txt`, `audit/diff-LumenLift.txt`)
each show **one added line, a credit comment at the top, and nothing else**. The namespaces (`Lumen.Chain`,
`Lumen.Lift`), the imports (individual Mathlib files) and the `#print axioms` lines are unchanged. Neither file
imports anything of the package.

## Part 2: statement audit

### The statements, as printed by Lean (`audit/logs/audit.log`)

```
F12B.conj12_large : ∀ (b n u v a c : ℕ), 10 ^ 10 ^ 9 + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
  b.digits n = List.replicate v c ++ List.replicate u a → ¬Niceness.Nice b n
F12B.conj12_above : ∀ (b n u v a c : ℕ), 2 ≤ b → 10 ^ 10 ^ 9 + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b →
  c < b → b.digits n = List.replicate v c ++ List.replicate u a → Niceness.Nice b n → b = 10 ∧ n = 69
F12B.core : Big b → 1 ≤ u → 1 ≤ v → a < b → c < b → TwoRun b n u v a c → NiceDig b n → False
F12B.twoRun_of_digits : 2 ≤ b → 1 ≤ u → b.digits n = replicate v c ++ replicate u a → TwoRun b n u v a c
F12B.niceDig_of_nice : 2 ≤ b → Niceness.Nice b n → NiceDig b n
F12B.short_case / long_case : (hypotheses of core) → min u v * Tsc (b-1) ^ 37 ≤ b - 1  /  b - 1 < min u v * Tsc (b-1) ^ 37 → False
```
`Niceness.conj12` (pinned `Statements.lean`, printed by Lean):
`∀ b n u v a c, 2 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b → b.digits n = replicate v c ++ replicate u a
→ Nice b n → b = 10 ∧ n = 69`.
The full printouts of `freq_lemma`, `binary_obstruction`, `nice_decomp` and the `Scale` lemmas are in the log.

### His definitions, literally (pinned `Basic.lean`)
- `Nice b n := (Nat.digits b (n²) ++ Nat.digits b (n³)).Perm (List.range b)`: n² and n³ together use every digit
  0…b−1 exactly once. `Nat.digits` is little-endian with no leading zeros.
- `len b x = (Nat.digits b x).length` and `dig b x i = x / b^i % b`, used only in the package's `NiceDig`.
- **The words.** `Nat.digits b n = replicate v c ++ replicate u a` puts c at positions 0…v−1 (the low end) and a at
  positions v…v+u−1 (the top). So n is **u copies of a on top of v copies of c**, written [a]^u[c]^v. Because
  `Nat.digits` has no leading zeros (for b ≥ 2), the equation forces a ≠ 0 when u ≥ 1, so the hypothesis
  `a ≠ 0` is redundant in both his statement and the package's. Conversely, every n whose base-b representation is
  [a]^u[c]^v with a ≠ 0 satisfies the equation.
- **The package's propositions** (`Defs.lean`, read literally):
  - `TwoRun b n u v a c :≡ (b−1)·n = a·b^(u+v) − (a−c)·b^v − c` in ℤ (all casts explicit; no truncation), together
    with `b^(u+v−1) ≤ n < b^(u+v)` in ℕ, where u + v − 1 is honest because u ≥ 1.
    I checked: (b−1)·Σ = c(b^v − 1) + a·b^v(b^u − 1), which is the right side.
  - `NiceDig b n :≡ len(n²) + len(n³) = b`, and no digit value repeats across n² and n³, within n², or within n³.
    This is implied by `Nice` (proved from the audited `F12` bridge).

### (i) Against `Niceness.conj12`, clause by clause

| clause | `Niceness.conj12` | `conj12_above` | `conj12_large` |
|---|---|---|---|
| bases | 2 ≤ b | 2 ≤ b **and 10^(10⁹) + 1 ≤ b** | 10^(10⁹) + 1 ≤ b (implies 2 ≤ b) |
| run lengths | 1 ≤ u, 1 ≤ v | same | same |
| digits | a ≠ c, a ≠ 0, a < b, c < b | same | same |
| word | `digits = replicate v c ++ replicate u a` | same text | same text |
| conclusion | Nice → b = 10 ∧ n = 69 | same | ¬ Nice |

- **`conj12_above` is his text verbatim plus one hypothesis.** My transcription `audit_conj12_tail` type-checks
  against it. It is **weaker** than conj12: `audit_conj12_implies` proves conj12 ⇒ it, and the converse fails
  because it says nothing for b ≤ 10^(10⁹).
- **`conj12_large` ⇔ `conj12_above`.** Both directions hold because b ≥ 10^(10⁹) + 1 > 10 (`audit_ten_below`), so
  the conclusion "b = 10 ∧ n = 69" can never hold there, and "Nice → (b = 10 ∧ …)" is the same as "¬ Nice".
- **The exceptional root.** 69 = [6][9] in base 10 (a = 6, c = 9, u = v = 1; 69² = 4761, 69³ = 328509, which
  together use the digits 0–9 once each; `audit/scale_check.out`). This is consistent with the package: base 10 is
  below the threshold, so the exception is not in range. `conj12_above` reaches its conclusion only by `absurd`.
- **The same exclusions as his.** a = c, a = 0, u = 0 and v = 0 are all excluded, and c = 0 is allowed, exactly as
  in his statement.
- **Conclusion: `Niceness.conj12` is NOT proved.** The package proves it for every b ≥ 10^(10⁹) + 1 only.
  `audit_conj12_reduction` (Lean, standard axioms) states:
  `(conj12's statement restricted to 2 ≤ b ≤ 10^(10⁹)) → Niceness.conj12`.

### (ii) Against the written theorem (PROOF.md: no nice two-run word [a]^u[c]^v, 1 ≤ a ≤ m, 0 ≤ c ≤ m, u, v ≥ 1, when b − 1 ≥ 10^(10⁹))

- **Threshold:** b − 1 ≥ 10^(10⁹) ⇔ 10^(10⁹) + 1 ≤ b. **Equivalent.**
- **Digit ranges:** 1 ≤ a ≤ b − 1 and 0 ≤ c ≤ b − 1 ⇔ a ≠ 0, a < b, c < b. **Equivalent.**
- **Word orientation:** [a]^u on top of [c]^v, as above. **Equivalent.**
- **a = c:** the written theorem allows it (§5.2: "equal nondegenerate digits still permit the formal junctions"),
  but `conj12_large` assumes a ≠ c. On this clause the main statement is **weaker**. However, `core` has no
  hypothesis a ≠ c, and neither does `twoRun_of_digits`. My `audit_written_theorem`, which is the written theorem
  in Lean with a = c allowed, is proved from `core` in five lines with standard axioms. So **the package proves the
  written theorem in full**.
- **Internal threshold:** `core` needs only `Big b`. I proved in Lean that `Big b ⇔ 3·10⁹ ≤ Λ(b − 1)`
  (`audit_big_iff`), that is, b − 1 ≥ 2^(3·10⁹ − 1) ≈ 10^(9.03·10⁸). So `core` covers a range somewhat below
  10^(10⁹) (a by-product, consistent with blueprint §0.1, not claimed in the main statements).
- **Departures D-1…D-9** (blueprint §7) change only the proof: representations, constants, cut-offs and the case
  split. The final statements are exactly those of blueprint §1. `conj12_large` is also exactly the target ascribed
  in `Check.lean`, which compiles.

### (c) Vacuity

- **The hypotheses of `conj12_large` are satisfiable.** Take b = 10^(10⁹) + 1, n = 2 + b, u = v = 1, a = 1, c = 2.
  Then `Nat.digits b n = [2, 1] = replicate 1 2 ++ replicate 1 1`; `audit_digits_sat` proves this for every b ≥ 3.
  `audit_instance` applies `conj12_large` to exactly these values in Lean. The conclusion is not trivial, since
  `Nice` is satisfiable (`Nice 10 69`).
- **`core`'s hypotheses are not contradictory pairwise:**
  - `TwoRun` and `NiceDig` hold together at b = 10, n = 69, u = v = 1, a = 6, c = 9 (`audit_tworun_69`,
    `audit_nicedig_69`, proved in Lean).
  - `Big` holds at b = 10^(10⁹) + 1 (`big_of_numeral`).
  - `Big` and `TwoRun` hold together at the instance above (`twoRun_of_digits` + `audit_digits_sat`).
  
  So `core`'s False comes from the triple, which is the theorem's content. The definitions `TwoRun`, `NiceDig`,
  `Big`, `LL` and `Tsc` are plain propositions and functions with no hidden obligations.
- **`short_case` and `long_case`** add `w·T³⁷ ≤ m` and `m < w·T³⁷` respectively, which are complementary and both
  satisfiable.
- **The case split in `Main`** (`rcases Nat.lt_or_ge (b - 1) (min u v * Tsc (b - 1) ^ 37)`) is exhaustive. Its two
  branches are literally the `hw` hypotheses of `long_case` and `short_case`.
- **`BinData`** (`Binary.lean:18`) is the only structure that carries hypotheses. It is a `Prop` with 13 fields,
  and `binary_obstruction : BinData … → False` states that **no instance exists**. That is the lemma (PROOF §4),
  not a defect.
  - No field contradicts another by inspection:
    - hm, hH and hHm hold for m ≥ H^401 with H = 1536·Λ(m), for m large.
    - hSf and hmean hold for Sf an interval of half the alphabet.
    - hW holds for an interval, whose ℓ¹ Fourier norm is O(m log m) ≤ H·(m + 1).
    - hR and hRc hold for R = ∅.
    - hQ, hN, hG and hrel hold for Q = ∅.
  - Only hdec ties them together. That is the obstruction itself.
  - `BinData` is used only inside `short_case` and `long_case`, as the configuration produced from a nice word.
  - The main theorems' non-vacuity does not depend on it.

### (e) Exponent facts, recomputed independently (`audit/scale_check.py` → `audit/scale_check.out`, stdlib, ivory, < 1 s; the big power never evaluated)

- **log₂ 10.** 2^33219 ≤ 10^10000 < 2^33220 gives log₂ 10 ∈ [3.3219, 3.3220). So b − 1 ≥ 10^(10⁹) gives
  Λ(b − 1) ≥ 3,321,900,001 ≥ 3·10⁹. The package uses the cruder 8^e ≤ 10^e, so Λ ≥ 3e (`LL_large_gen`).
- **`dyadic_aux`.** (j + 1)·8·10⁶ < 2^j at j = 31 (2.56·10⁸ < 2.147·10⁹), checked up to j < 200, plus the
  doubling step.
- **`dyadic_pow`.** Nat.log₂(3·10⁹) = 31. Also 8·10⁶·32 ≤ 3·10⁹ − 1, so Λ^(8·10⁶) ≤ 2^(Λ−1) ≤ m at the smallest
  admissible Λ. This gives the second clause of `Big`: `Tsc^(2·10⁶) = Λ^(8·10⁶) ≤ m`.
- **`Big.T_large`.** T = Λ⁴ ≥ (3·10⁹)⁴ = 8.1·10³⁷ ≥ 10³⁶, and 400000·Λ³ ≤ Λ⁴ because Λ ≥ 4·10⁵.
  **`Big.large`.** 10³⁶ ≤ T ≤ T^(2·10⁶) ≤ b − 1. **`Big.pow_le`.** T^k ≤ T^(2·10⁶) ≤ m for k ≤ 2·10⁶ (T ≥ 1).
- **The largest power used.** H^401 with H = T^4630 gives T^1,856,630 ≤ T^(2·10⁶). The largest literal exponent
  passed to `pow_le` in `Long` is 4699. The kernel checks these uses in any case.
- **The threshold where `Big` starts.** b − 1 ≥ 2^(3·10⁹−1), that is 10^(9.0307·10⁸ … 9.0310·10⁸), which is
  below 10^(10⁹) as claimed above.

## What I could not check

- I did not read the roughly 6,000 lines of proofs. The kernel, the build and the axiom lists are the evidence for
  them; the referee's paper check (`F12B/REFEREE.md`) covers their statements.
- `BinData`'s fields were checked for compatibility on paper only. No instance is constructible, by the theorem.
- The written proof's own correctness beyond what Lean checks is out of scope: the Lean proof follows the
  blueprint's departures, not the text line by line.

Nothing of mine is left running on ivory or eventeo (checked with `ps` at the end). `keep-up.w51` and the long run
on eventeo are untouched. My checkout `eventeo:~/research/leanc/audit-conj12b/` remains (sources, `Audit.lean`,
`logs/`).
