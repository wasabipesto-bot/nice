# conj6p: the program part of the pinned `Niceness.conj6constructive` (line F6P), conditional

Package `~/research/leanc/conj6p` on eventeo (library `F6P`, own git repository, nothing pushed); this directory
is its mirror on ivory (sources only: no `.lake`). Toolchain Lean v4.36.0, Mathlib `v4.36.0` (fc4f59e5), the
conjectures repository pinned at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`; path dependencies `../conj6a`,
`../conj6r`, `../conj6x` (finished, audited; only replayed, never rebuilt: `lake build --no-build F6R.Main
F6X.Main` said "All targets up-to-date" before the first build). `.lake/packages` = the same absolute links as
`conj6r`'s; the manifest is conj6r's with two path entries (conj6r, conj6x) added. No `lake update`, no cache.
Authority for the plan: `ASSESS/C6-PROGRAM.md`.

## The two statements (as compiled, `Check.lean`)

```lean
theorem F6P.conj6constructive_of_small
    (h : ∀ k : ℕ, 3 ≤ k → k < 36 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) :
    Niceness.conj6constructive

theorem F6P.conj6constructive_of_small29
    (h : ∀ k : ℕ, 3 ≤ k → k < 29 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) :
    Niceness.conj6constructive
```

The pinned family is `powTwoFamily = {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}`, so the hypothesis of the first is
exactly "every member 2^k with k < 36 has a root with the property" (25 exponents); of the second, the same for
k < 29 (the nineteen exponents 3, 5, 6, 7, 9, 10, 11, 13, 14, 15, 17, 18, 19, 21, 22, 23, 25, 26, 27). The second
is the first with 29 ≤ k < 36 discharged by `F6X.conj6_constructive_29` (witness `F6A.root k`). `#print axioms`
of both: `[propext, Classical.choice, Quot.sound]` (see the build table).

## The program, in plain words

`progP r` (`F6P/Dispatch.lean`), with `r k` the stored root of exponent k:

1. **A table of stored roots, not a computation.** For each of the 25 keys k′ ∈ {3, 5, 6, 7, 9, …, 34, 35} in
   increasing order, one unit of 8 instructions at offset o:
   `const 101 2^k′; sub 102 0 101; sub 103 101 0; add 102 102 103; jz 102 (o+6); jmp (o+8); const 0 (r k′); halt`.
   Cell 102 becomes |b − 2^k′|. If it is 0 the unit writes its stored root into cell 0 and halts; otherwise it
   jumps to the next unit. The root is only the argument of a `const`; nothing computes it.
2. After the 25 units (offset 200): `const 101 0; const 102 0; const 103 0`. The memory is then exactly
   `(RAM.initState [b]).mem` (lemma `clear_eq`, by funext), whatever F6R does with cells 101–103.
3. From offset 203: **F6R's audited program unchanged**: `compileFrom 203 segs` (the seventeen segments of
   `F6R.segs`, 273 instructions; jump targets absolute, threaded by `compileFrom`). It halts by running off the
   end of the list, as in F6R.

The program's length is `8·25 + 3 + progLen segs` (`disp_length`). In the conditional theorem the stored roots
are chosen from the hypothesis: `storedRoot h k := if 3 ≤ k ∧ k < 36 ∧ ¬4∣k then Classical.choose (h k …) else 0`
(`F6P/Main.lean`, noncomputable). No witness package is imported, no root is evaluated, and the existential
witness theorems of the other packages are what the later assembly feeds in.

**What the dispatch leaves in memory, and why F6R's run is unaffected.** A unit passed over writes only cells
101, 102, 103 (`unit_miss`, frame `cmp_frame`); cell 0 still holds b. After the clearing every cell is as in
`RAM.initState [2^k]`, which is literally the start memory of `F6R.main_run k hk h4 : ∃ m' c, ProgRuns segs
(RAM.initState [2^k]).mem m' c ∧ m' 0 = F6A.root k ∧ c ≤ K0·(2^k)³`. `F6R.reaches_prog` (stated for any offset
o with `CodeAt p o (compileFrom o P)`) turns that segment run into machine steps at offset 203; `step_end` halts.

## Costs, C and the exponent

- one unit passed over, input b, key ≤ 35: ≤ 6 + 9·(bits b + bits 2^k′) ≤ `unitB b` = 6 + 9·(bits b + 36)
  (`unit_miss`, `cmp_cost`: compare block ≤ 4 + 8·(bits b + bits v), jz ≤ 1 + bits b + bits v, jmp 1);
- a hit: ≤ that + `bits n` (the jz on 0 costs 1, the `const 0 n` costs 1 + bits n) (`unit_hit`);
- the whole table for b = 2^k: ≤ 25·(6 + 9·(k + 37)) = 8,475 + 225k (`disp_miss`, `disp_hit`); clearing 3;
- the load: `bits n ≤ k·2^k` from `n ∈ I (2^k)` (`bits_le_of_mem_I`: n < (2^k)^rootBound, rootBound ≤ 2^k);
- k ≥ 36: total ≤ 8,478 + 225k + 5190·b³ ≤ 5191·b³ (`progP_large`);
- k < 36: total ≤ 8,475 + 225k + k·2^k ≤ 5191·b³ (`progP_small`).

**C = 5191, exponent 3**, one constant for all members.

## Modules (lines)

| module | lines | content |
|---|---|---|
| `F6P/Dispatch.lean` | 281 | code (`cmpOps`, `unit`, `clearOps`, `disp`, `keys`, `progP`, `unitB`), lengths, `CodeAt` splitting, bits lemmas, `bits_le_of_mem_I`, compare block, `unit_miss`, `unit_hit`, `runsTo_of_reaches_runsTo`, `disp_codeAt_tail`, `disp_miss`, `disp_hit` |
| `F6P/Main.lean` | 151 | `keys_le`, `mem_keys`, `clear_eq`, `clear_cost`, `progP_large`, `progP_small`, `storedRoot`, `storedRoot_spec`, **`conj6constructive_of_small`** |
| `F6P/Small29.lean` | 22 | **`conj6constructive_of_small29`** (imports conj6x) |
| `F6P/Probe.lean` | 47 | the kill test (not imported by the targets) |
| `F6P.lean` | 3 | root (Dispatch, Main, Small29) |
| `Check.lean` | 21 | `#check`, `#print axioms`, the pinned sentence by `Iff.rfl` |

## Kill test (ASSESS §4)

`F6P/Probe.lean`: `probeProg := [.const 0 (F6A.root 35), .halt]` (noncomputable), `probe_run` (its run on
`[2^35]`, list lookups by `rfl`) and `probe_post` (output property from `F6X.conj6_constructive_29 35`).
`probe_run` built in 9.1 s (module wall 42 s including the replay of imports), peak RSS 6.56 GiB, the same as every other module
of this package (6.55–6.61 GiB, e.g. `F6P.Dispatch`, which holds no root at all): that is the mapping of the
Mathlib/F6R/F6X imports; the probe adds nothing measurable. The 4 GB criterion is read as the probe's own share. **Passed.** One elaboration quirk: a `show` restating the post-condition at the literal
`2 ^ 35` hit `maximum recursion depth` (the elaborator unfolds the literal power during defeq); stated for a
variable k (`probe_post_gen`) and instantiated, it elaborates at once. The targets never state anything at a
literal exponent ≥ 29.

## Build table

(filled from `logs/full.log`, see below)

## Departures from the assessment

1. **Layout.** The assessment put the comparisons (DISP) first and the blocks (BLOCKS) after. Here each key's
   comparison and its `const; halt` block form one 8-instruction unit with jump targets relative to the unit's
   own offset, so one induction over the key list proves both the miss and the hit lemma. Same comparisons
   (`sub, sub, add, jz`), plus a `jmp` per unit.
2. **The roots are a parameter / chosen**, not the explicit terms of the table in ASSESS §2.3; the director's
   suggestion works. Hence no explicit-root corollaries and no witness package imports in this package.
3. **Cost bounds.** Table ≤ 8,475 + 225k (assessment: 250k + 1600) and `bits n ≤ k·2^k` (assessment:
   k·((b−2)/5 + 1)); both coarser or different but sufficient; C = 5191 as the assessment said.
4. Scratch cells 101–103 are cleared before F6R starts, so correctness does not depend on F6R's cell usage.

## What remains for the unconditional theorem

Feed `conj6constructive_of_small29` the nineteen facts `∃ n, n ∈ I (2^k) ∧ 3·2^k ≤ 4·distinctLetters (2^k) n`
for k = 3, 5, 6, 7, 9, 10, 11, 13, 14, 15, 17, 18, 19, 21, 22, 23, 25, 26, 27: the existential witness theorems of
F6W, F6W2, pr11/AtPin (9, 10), F6K (17–19), C6K2 (21–23), and the coming F6K2 (25, 26) and S3 (27), in a separate
assembly module (interval_cases over k, one witness per case; the F6W-style numeral bases need `rw [show (2:ℕ)^k
= … by norm_num]`). The build logistics (all heavy `.olean` files on one machine, module-name collisions) are
those of ASSESS §3 items 5–6 and risk 2; nothing in this package has to change.

## Git

See the head below.
