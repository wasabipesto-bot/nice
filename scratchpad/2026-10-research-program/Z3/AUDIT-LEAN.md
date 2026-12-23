ACCEPTED: `conjectureThree : Niceness.conj3` COMPILES FROM THE UNMODIFIED SOURCES AT 389b0ab WITH LEAN 4.36.0 AND MATHLIB fc4f59e5, AXIOMS [propext, Classical.choice, Quot.sound], STATEMENT IDENTICAL TO DAN'S PINNED TEXT

# Z-A: Lean audit of the outside proof of conjecture 3 (zeolite311/Nice3-proof, commit 389b0ab)

Written 2026-12-23 03:53 UTC (all times from `date -u`; eventeo's file timestamps are in its local time, UTC−5).
Labels: **[verified]** = checked by me, with how; **[read]** = read only; **[claim]** = the source's claim, unchecked;
**[judgement]** = my judgement. Files: `Z3/audit-lean/` on ivory; `~/research/nice3-audit/` on eventeo (left in place).

**The theorem in one sentence.** For every b = 2^k with k ≥ 3 and 4 ∤ k beyond some threshold, at least e^(−0.85b)·|A_b| of
the roots n in A_b have pairwise distinct digits in n² and the outer two thirds of n³, and no digit in the middle
third of n³ (positions L to 2L−1, L = ⌊(b+3)/5⌋) appears among those outer digits. A_b is the set of roots with
ℓ(n²) + ℓ(n³) = b and n² + n³ ≡ b(b−1)/2 (mod b−1).

**Threshold [read].** The threshold is explicit but very large. B = max 100 (2^(S+j)) (`Inclusion.lean` 1213), with
S ≥ 10^15 from `middleAU` (`Conjecture3.lean` 186–197). So the theorem covers b = 2^s only for s beyond about 10^15.
Conjecture 3 is asymptotic and asks for nothing more.

**Reservations.**
1. The proof was checked only by machine: by Lean's kernel and again by nanoda, a second, independently written kernel.
   No person has read the 57,000 lines. This does not limit the verdict, because the statement is fixed and the
   axioms are standard.
2. Nothing beyond conjecture 3 for powers of two is formalised: no prime powers, no constant better than 0.85, and none
   of the companion's results. Those are written claims only (Z-B1/Z-B2).
3. A positive count for large b, and so the existence of roots with the property, follows from the theorem together
   with A_b ≠ ∅. A_b ≠ ∅ is elementary but is not itself proved in Lean. This is my judgement; see section 4.

## 1. The build **[verified]**

- **Setup.** The 43 modules and `Check.lean` were copied unmodified to `~/research/nice3-audit/src/` as read-only
  copies. Lean 4.36.0 (commit 611c117b) was used.
  - The pre-built Mathlib comes from `~/research/leanc/digitsum-crude`. Its Mathlib is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, and
    its other 8 package revisions are identical to the source's manifest.
  - No lake command was run (no update, no cache get, no build), and Mathlib was not rebuilt.
- **Method.** The script is `audit-lean/build-nice3.sh`, run detached as PID 2113.
  - The imports form one chain: Nice3 → Parameters → … → EndAverage → Conjecture3.
  - Modules were compiled one at a time in that order. Each ran under `flock ~/research/pr-lean.lock nice -n 10`, a
    12 GiB systemd memory cap without swap, and `timeout 14400`, as `lean -o build/<M>.olean src/<M>.lean`.
  - After the 43 modules came the source's `Check.lean`, then our `AuditZA.lean`.
- **Result.** The build started at 03:37:32Z and ended at 03:50:22Z with `ALL DONE`: 45 compiles, every one exit 0.
  - No log has a warning or a `sorry`.
  - All 2,464 `#print axioms` lines in the logs (2,461 from the source and 3 of ours) list a subset of
    [propext, Classical.choice, Quot.sound]: 2,368 the full set, 66 [propext, Quot.sound], 30 [propext].
  - An earlier start at 03:37:21Z failed in 0 s: elan found no toolchain file. It was fixed by putting the toolchain's
    `bin` on PATH, and its log is kept as `build.log.failed-toolchain`.
- **Full log table.** The table is `audit-lean/build-table.txt`, with module, exit, seconds, peak RSS and sha256 prefix
  for every module. Per-module logs are in `audit-lean/eventeo-logs/logs/`.
  - Nice3 (566 KB) took 201 s at a peak of 4.12 GiB.
  - Every other module took 2–32 s at a peak of 2.5–2.8 GiB.
  - AuditZA took 25 s at a peak of 6.40 GiB, because it imports all of Mathlib.
- **What was compiled is what is published.** For all 44 files, the sha256 prefix of the source file compiled equals
  the sha256 of the blob at commit `389b0ab` (`git show 389b0ab:lean/<F>`) in the clone on ivory. The clone's HEAD is
  389b0ab with a clean worktree. Files: `audit-lean/sha-389b0ab.txt` and `sha-compiled.txt`; result: 44 same, 0 different.
- **Provenance of the .olean files.**
  - `build/` was deleted before the build started (03:37:32Z).
  - Every `build/*.olean` has an mtime inside the run (22:40:52–22:50:22 local), in compile order.
  - The copied tree (`src/`, `tools/`, `audit/`) contains no `.olean` or `.ilean`.
  - `LEAN_PATH` held only the 9 built package directories of digitsum-crude (Cli, batteries, Qq, aesop, proofwidgets,
    importGraph, LeanSearchClient, plausible, mathlib), the toolchain's `lib/lean` and `build/`. It did not include
    Dan's package or any other directory.
  - None of the 45 module names exists as a top-level `.olean` in any earlier `LEAN_PATH` entry, so an import could not
    have picked up a foreign file. I checked this with a loop over every entry and every module.
- **Short compile times: not a concern.** The late modules are small: 5–12 KB of source for Reassembly, EndAverage
  and Conjecture3. The proofs are terse term-mode, `linarith`/`omega` steps over lemmas proved earlier, and they emit
  oleans of 0.4–1 MB. The independent kernel (section 6) re-checked all 28,909 declarations of the closure.

## 2. Scan of all 43 modules and Check.lean (57,034 lines) **[verified]**

The scan was done with grep over the clone; the raw hits are in `audit-lean/scan-raw.txt`.

| construct | hits |
| --- | --- |
| `sorry`, `admit` (tactic), `axiom` (declaration), `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial` | 0. The one `admit` match is a word in a comment; all `axiom` matches are `#print axioms` lines. |
| `#eval`, `run_cmd`, `run_elab`, `run_meta`, `initialize`, `IO`, `elab`, `macro`, `syntax`, `infix`/`prefix`/`postfix` notation, `open private`, `private`, `#exit`, `Lean.`/`Meta.`/`Elab.` meta code, `@[csimp]`, `termination_by` | 0. The `prefix` matches are identifiers. |
| zero-width or bidirectional Unicode | 0 |
| `instance` | 5, all in `Nice3.lean`. Four are the `Decidable` instances of Dan's text and one is `Decidable (edge P R x)`, all `inferInstanceAs`. Harmless: Decidable is a subsingleton. |
| `local notation` | `cj`/`cc` ⇒ `starRingEnd ℂ` (conjugation) and `κ₀` ⇒ `10000000000000`. None appears in the statement block. Harmless. |
| `attribute [local irreducible]`, `@[irreducible]` | 9 and 1. They only restrict unfolding. Harmless. |
| `set_option` | `maxHeartbeats` up to 1.6M, `maxRecDepth` up to 8192, `exponentiation.threshold`, and `linter.constructorNameAsVariable false`. None weakens the kernel check. Harmless. |

**No name used by the statement is redefined anywhere.**
- No module defines `conj3`, `A`, `I`, `sieveRoots`, `lengthRoots`, `DigitSumOK`, `rootBound`, `rootLen`, `len`, `dig`,
  `powTwoFamily`, `cubeMiddle`, `cubeExterior` or `MiddleUsesLeftover` a second time.
- No declaration or namespace in the source is named `Real`, `Finset`, `Nat`, `List`, `Set`, `LE` or `Coe`, so nothing
  can shadow a standard name.
- The statement block (lines 1–102 of `Nice3.lean`) is elaborated before any other declaration of the package, and
  after Mathlib imports only. No proof module can have changed what its text means.

## 3. The statement against Dan's text **[verified]**

- **Dan's files.** I fetched `conjectures/lean/NicenessConjectures/{Basic,Statements}.lean` with `gh api` into
  `audit-lean/dan/`, at three revisions.
  - `e0974924…` is the commit the README cites, and it is Dan's current head (2026-12-22T06:35:19Z).
  - `7eb2feab…` is the revision our packages pin. Its sha256 equals the copy inside our built package on eventeo.
  - Head and 7eb2feab differ only in the doc comment on `abbrev I`.
- **Text comparison.** I compared lines 7–102 of `Nice3.lean` with Dan's `Basic.lean` lines 15–85 followed by
  `Statements.lean` lines 36–59.
  - With comments kept, the block is byte-identical to 7eb2feab. Against e0974924/head it differs only in that doc
    comment, as the README says.
  - With comments stripped, the code is identical, 39 lines, at all three revisions (`compare_defs.py`,
    `compare-defs.out`).
- **Our audit file, `audit-lean/AuditZA.lean`.** It is fresh and is compiled last in the same build.
  - It imports only `Mathlib` (all of it, as Dan does) and `Conjecture3`, and opens no namespace.
  - It re-elaborates Dan's head text verbatim in a new namespace `DanZA`.
  - It proves `theorem za_same_statement : Niceness.conj3 ↔ DanZA.conj3 := Iff.rfl` and
    `theorem za_dan_conj3 : DanZA.conj3`, derived from the source's theorem.
  - **Both compiled with exit 0.** The `Iff.rfl` identification holds definitionally, as the kernel checked.
  - The `#print` output of every definition in its log names only the standard constants: `Real.exp`, `Finset.card`,
    `Finset.filter`, `Nat.digits`, `Nat.ModEq`, `List.range`, `Nat.cast`.

## 4. What `conj3` says **[verified by reading the definitions literally]**

There is a natural number B with the following property. For every b = 2^k with k ≥ 3, 4 ∤ k and b ≥ B, take:
- L = ⌊(b+3)/5⌋;
- A_b = { n < b^(⌊(b−2)/5⌋+1) : ℓ_b(n²) + ℓ_b(n³) = b and n² + n³ ≡ ⌊b(b−1)/2⌋ (mod b−1) }, where ℓ_b(0) = 0. For even b
  the congruence is n² + n³ ≡ 0 (mod b−1).

Then e^(−0.85b)·|A_b| (an inequality of reals) is at most the number of n ∈ A_b for which:
- (i) the exterior digits are pairwise distinct. The exterior is all digits of n² plus the digits of n³ at positions
  i < ℓ_b(n³) with i < L or i ≥ 2L, counting from the units digit;
- (ii) no digit of n³ at positions L to 2L−1 (zero-padded) occurs among the exterior digits.

Repeated digits inside the middle are allowed.

This matches the README's statement clause by clause. The README does not mention the range cut on n. That cut loses
no root (Dan's `Lemmas.lean`, **[read]**), and the object is in any case Dan's own.

**The statement has content.**
- At b = 8: A_8 = {20, 21}, neither root has the property, and e^(−6.8)·2 ≈ 0.0022 > 0. The inequality is false there
  (`small_b8.py`, `small_b8.out`), so the threshold matters **[verified]**.
- For large b in the family, |A_b| is about b^L/b, far above e^(0.85b), so the statement demands exponentially many
  roots **[judgement]**.
- The constant 0.85 sits just above the heuristic exponent 0.8 of b!·L^L/(L!·b^b). The source's `Niceness.C3.rate`
  proves e^(−0.85b) ≤ benchmark/4 for b ≥ 100 **[read]**.

## 5. Axioms printed by our own file **[verified]** (`audit-lean/eventeo-logs/logs/AuditZA.log`)

```
Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3
'Niceness.C3.Cost.Mid.conjectureThree' depends on axioms: [propext, Classical.choice, Quot.sound]
'za_same_statement' depends on axioms: [propext, Classical.choice, Quot.sound]
'za_dan_conj3' depends on axioms: [propext, Classical.choice, Quot.sound]
```
The source's `Check.lean` printed the same line for `conjectureThree`, and its expanded `example` compiled. The source's
own recorded logs (`statement.log`, `replay.log`) say the same **[claim]**, but I did not rely on them.

## 6. Independent kernel re-check **[verified]**

I used the program's existing tools on eventeo, read-only: the lean4export binary at cd26dd8c and nanoda_lib 0.4.33 at
7aa17cf6, as recorded in `~/research/cmp/TOOLS.txt`. Nothing was installed. The script is `audit-lean/recheck-nanoda.sh`;
its output is in `~/research/nice3-audit/cmp/` and copied to `audit-lean/eventeo-logs/{export,nanoda}.log`.

- **Export.** It covers the closure of `za_dan_conj3` and `conjectureThree` from our build, Mathlib included: 273 MB,
  sha256 6fe697acb022aa7b, 27 s.
- **nanoda.** It ran with the permitted axioms set to exactly {propext, Classical.choice, Quot.sound}, with any other
  axiom a hard error.
  - Result: "Checked 28909 declarations with no errors", exit 0, 37.5 s.
  - It printed `theorem za_dan_conj3 : DanZA.conj3` and `theorem Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3`.
  - It printed the body of `DanZA.conj3` (the ∃ B ∀ b ∈ powTwoFamily … statement above).
  - The only axioms it admitted were the three permitted ones.

## 7. Rule notes

- No subagents were used.
- Nothing was written under `/tmp` or `/dev/shm`.
- No lake, lean or compiler ran on ivory. The only computing there was three Python scripts of under a second each,
  niced and run under `ulimit -v` and `timeout`.
- None of the source's Python scripts was run, and nothing was written into the clone.
- Nothing was pushed, posted or sent.
- `~/research/keep-up.*` was not touched, and `~/research/cmp/` was used read-only.
- Nothing of mine is left running on ivory or eventeo.
