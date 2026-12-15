# AUDIT of `conj6p` (library `F6P`): independent rebuild and statement audit

Auditor: one agent, alone, 2026-12-15, 15:27–15:40 UTC (`date -u`). Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions for `conj6p`; form and depth as in `F6R/conj6r/AUDIT.md`. I did not write this proof and
changed nothing in it. `NOTES.md` was read last. Evidence: `F6P/conj6p-audit/` (hash lists, `Audit.lean`,
`interp.py`, `ineq.py`, `compare_prog.py`, `drive.sh`, `*.out`, `logs/`; `eventeo-audit/` is the copy of my
checkout's `audit/` directory).

## Verdict

**PASSED.**

**The result is conditional. The pinned `Niceness.conj6constructive` is NOT proved.** The package proves:
*if* every member 2ᵏ of the pinned family with k < 36 (the 25 exponents 3, 5, 6, 7, 9, 10, 11, 13, 14, 15, 17,
18, 19, 21, 22, 23, 25, 26, 27, 29, 30, 31, 33, 34, 35) has a root n ∈ I(2ᵏ) with 3·2ᵏ ≤ 4·distinctLetters(2ᵏ, n),
*then* `Niceness.conj6constructive` holds (`conj6constructive_of_small`); and the same with k < 29, i.e. 19
exponents, the rest taken from the audited `F6X.conj6_constructive_29` (`conj6constructive_of_small29`). I compiled
the converse, so **given this package, `conj6constructive` is equivalent to its hypothesis** (k < 36, and also
k < 29). The hypothesis is true outside Lean (roots are known at every exponent). In Lean, with audits, it is
still open at k = 21, 22, 23, 25, 26, 27; see (6).

- **Sources and build.** The mirror is hash-identical to its list (15 files). It rebuilds on a separate checkout
  from an empty build directory, one module at a time. Every module, `Check.lean` and `leanchecker` (one module per
  process) exit 0. No log mentions `sorry`. The only F6P warning is a deprecation (`dif_pos`, `Main.lean:122`).
- **Axioms.** Both main theorems: `[propext, Classical.choice, Quot.sound]`.
- **Statements.** They are, as kernel expressions, identical to my own transcriptions. The conclusion is the
  constant `Niceness.conj6constructive` itself, and that constant unfolds to the pinned sentence by `Iff.rfl`.
- **Witnesses.** The program is `progP (storedRoot h)`: a table of 25 stored numbers in front of F6R's audited
  program, which is unchanged and relocated to offset 203. The constant is C = 5191 and the exponent is 3.
- **Dependencies unchanged.** conj6r, conj6x and conj6a were not rebuilt or edited. Their `.lean` sources are
  sha256-identical to the mirrors `F6R/conj6r/`, `F6X/conj6x/` and `F6A/conj6a/`, both before and after my runs.

## Part 1: rebuild

**The prover's own run.** Before any Lean work of mine I checked `ps -p 1165398` on eventeo. At 15:27:16 UTC it was
still running, and it had ended by 15:29:56 UTC. I then read `~/research/leanc/conj6p/logs/full.log` (my copy is
`logs/prover-full.log`). That was my only access to the prover's directory. The log shows:
- head `96963fd`, started 15:24:09Z and ended 15:28:13Z, "overall OK";
- builds of `F6P.Dispatch`, `Main`, `Small29`, `Probe` and `F6P`: exit 0 each, with peak RSS 6.54–6.61 GiB;
- `Check.lean` exit 0, with `[propext, Classical.choice, Quot.sound]` for both main theorems and for `progP_large`,
  `progP_small`, `disp_miss`, `disp_hit`, `probe_run` and `probe_post`;
- `leanchecker` for each of the four modules in its own process: exit 0, with no output, 12–14 s and 6.1 GiB each;
- forbidden-construct scan: 0 hits, exit 0;
- `Built` lines only for the five F6P targets. Everything else is "Replayed".

**The package's scripts.** I read both before running anything.
- `build.sh` deletes `.lake/build`, then builds the four modules and the root one at a time. It then compiles
  `Check.lean`, runs `leanchecker` once per module and greps for forbidden constructs.
- Each Lean step runs under `systemd-run --user --scope` with MemoryMax = (available − 3 GB), `MemorySwapMax=0`,
  `nice -n 19` and `timeout 540`. A step waits, up to 20 minutes, while that cap is below 8 GB.
  `tools/wrap.py` prints wall time, peak RSS and the exit code.
- `run.sh` runs one such capped step on request. It refuses to start when the cap is below 8 GB.
- `tools/forbidden.py` strips comments and looks for `sorry|admit|native_decide|implemented_by|extern|opaque|axiom`.
- Neither script touches anything outside the package directory, apart from replaying the dependencies.

**My checkout** is `eventeo:~/research/leanc/audit-conj6p/`, made by rsync from the mirror.
- `sha256sum -c conj6p.MIRROR.sha256` in the mirror: 15/15 OK (`mirror-check.txt`).
- The checkout still equals the mirror after all my runs ("CHECKOUT=MIRROR", `checkout-after.sha256`).
- I ran no `lake update` and no `cache get`.
- `.lake/packages` is a real directory of ten absolute links. Each link is the `readlink -f` of the matching entry
  of `~/research/leanc/conj6r/.lake/packages`, the same layout as `audit-conj6x`. Each linked clone is at its
  manifest revision with a clean tree (`deps.txt`): mathlib `fc4f59e5…`, batteries `b4b25a38…`, aesop `66ff77cf…`,
  Qq `ff055a2f…`, plausible `054b228c…`, LeanSearchClient `4fb58e74…`, importGraph `8370c640…`, proofwidgets
  `2f0f3520…`, Cli `50810f72…`.
- **Pinned conjectures repository.** It is at `7eb2feab…`, with a clean tree. All ten files of `conjectures/lean/`
  are sha256-identical to `2026-11-external/dan-1130/conjectures/lean/`, the reference copy used by the F6R audit,
  and the hash list is identical to `F6R/conj6r/audit/nc-reference.sha256`. In particular `Statements.lean`
  is `4cea6a1a…`, `Basic.lean` is `eca15a04…` and `Machine.lean` is `a1657185…`.
- **Path dependencies.** `../conj6r` is at `4fa0a79`, `../conj6x` at `ccdcdf8` and `../conj6a` at `604cf0b`. All
  three are the audited heads, with clean trees.
  - Their `.lean` sources hash equal to the mirrors (`deps-mirror.sha256` against `deps-eventeo.sha256`, and again
    against `deps-eventeo-after.sha256`). The only extra files on eventeo are two untracked `.lean` files under
    `logs/`, which are not sources.
  - Before my builds, `lake build --no-build F6R.Main F6X.Main F6A.Main NicenessConjectures.Statements Mathlib`
    printed "All targets up-to-date", exit 0.
  - Their `lakefile.toml` and `lake-manifest.json` hashes are the same before and after my runs.
  - In my logs the only `Built` lines are the five F6P targets.

**Builds.** My own driver `drive.sh` called the package's `run.sh` for each step, one Lean process at a time,
detached as PID 1171666. Before each step it logged `free -g`; available memory was 13–14 GB at every step. Load
on eventeo was 9–12 (`eventeo-audit/drive.log`).

| step | exit | wall s (Lean's own) | peak RSS |
|---|---|---|---|
| `lake build F6P.Dispatch` (empty `.lake/build`) | 0 | 47.1 (17) | 6598 MiB |
| `lake build F6P.Main` | 0 | 54.8 (13) | 6606 MiB |
| `lake build F6P.Small29` | 0 | 47.9 (7.3) | 6553 MiB |
| `lake build F6P.Probe` | 0 | 34.6 (7.1) | 6562 MiB |
| `lake build F6P` | 0 | 37.8 (6.9) | 6544 MiB |
| `lake env lean Check.lean` | 0 | 7.7 | 6545 MiB |
| `lake env lean Audit.lean` (mine) | 0 (2nd attempt) | 13.0 | 6602 MiB |
| `leanchecker F6P.Dispatch` / `Main` / `Small29` / `Probe` | 0 / 0 / 0 / 0 | 13.8 / 15.0 / 14.7 / 14.9 | 6110 / 6121 / 6109 / 6109 MiB |

The first attempt of my `Audit.lean` failed on a parse error in my own file: a docstring before
`open … in #eval`. I replaced it with a line comment (`logs/audit-attempt1.log`); the package was not involved.

**Grep** (`keyword-scan.txt`): whole words over `F6P.lean`, `F6P/*.lean` and `Check.lean`, comments included.
- **No occurrence of:** `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`,
  `opaque`, `partial`, `instance`, `notation`, `macro`, `syntax`, `elab`, `export`, `_root_`, `attribute`,
  `scoped`, `set_option`, `local`, `private`, `@[`.
- **The only option** is `autoImplicit = false` in `lakefile.toml`, which is stricter than the default.
- **Hits, each harmless:**
  - `noncomputable def storedRoot` (`Main.lean:111`). It is `if 3 ≤ k ∧ k < 36 ∧ ¬4∣k then Classical.choose (h k …)
    else 0`. It is noncomputable because `Classical.choose` has no code. Its only use is as the argument `r` of
    `progP`, and every lemma about `progP r` is proved for an arbitrary `r`.
  - `noncomputable def probeProg` (`Probe.lean:26`) is `[.const 0 (F6A.root 35), .halt]`. It is the kill test; no
    target imports `Probe`. It is marked noncomputable so that nothing compiles code for the 2.4·10¹¹-bit constant.
  - `Classical.choose` / `Classical.choose_spec` (`Main.lean:115, 122, 124`, plus a comment at line 7). This is
    the only place where choice selects anything. It picks, for each admissible k < 36, one n out of the set whose
    non-emptiness *is* the hypothesis `h k …`, and `storedRoot_spec` returns exactly that n's property. It does
    not choose a program, a constant or an exponent: those are the explicit `progP (storedRoot h)`, 5191 and 3.
  - `by decide` (`Main.lean:17`, `keys_le`: every key is ≤ 35; `Probe.lean:45`, `¬4∣35`). These are small closed
    decisions.
  - `Iff.rfl` in `Check.lean:20` checks the transcription of the pinned sentence.
- **Constants declared by F6P modules.** A kernel-side scan in `Audit.lean` §8 found 93. The only one outside
  `F6P.*` is `Niceness.lengthRoots.eq_1`, an equation lemma that the kernel derives from the existing definition
  when a proof unfolds it. It is not a new definition. No F6P module declares anything in `Niceness`.

**Axioms** (`logs/audit2.log`):

| constant | axioms |
|---|---|
| `F6P.conj6constructive_of_small`, `F6P.conj6constructive_of_small29`, `progP_large`, `progP_small`, `disp_miss`, `disp_hit`, `storedRoot_spec`, `bits_le_of_mem_I`, `probe_post`, `storedRoot` | `[propext, Classical.choice, Quot.sound]` |
| `F6P.progP` | `[propext]` |
| `F6P.keys` | none |
| reused: `F6R.main_run`, `F6A.conj6_constructive`, `F6X.conj6_constructive_29` | `[propext, Classical.choice, Quot.sound]` |
| mine: `audit_converse`, `audit_iff36`, `audit_iff29` | `[propext, Classical.choice, Quot.sound]` |

## Part 2: statement audit

### The statements in ordinary mathematics

Lean printed the two statements with `pp.fullNames` as follows:

```
F6P.conj6constructive_of_small : (∀ (k : ℕ),
    3 ≤ k → k < 36 → ¬4 ∣ k → ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) →
  Niceness.conj6constructive
F6P.conj6constructive_of_small29 : (same with k < 29) → Niceness.conj6constructive
```

Read through the pinned definitions (`Basic.lean`, `Statements.lean:152–155`, `Machine.lean`):

- **The definitions.**
  - I(b) = {n < b^((b−2)/5+1) : len_b(n²) + len_b(n³) = b}, where len is the length of `Nat.digits b`.
  - distinctLetters(b, n) is the number of distinct base-b digits in the concatenation of the digit lists of n²
    and n³.
  - ℬ = `powTwoFamily` = {2ᵏ : k ≥ 3, 4 ∤ k}.
- **The conclusion** (`conj6constructive`). There are one program p and naturals C, e such that, for every b ∈ ℬ,
  p started on input [b] halts after total log-cost c ≤ C·b^e (a real inequality). On halting, cell 0 holds some
  n ∈ I(b) with 3b ≤ 4·distinctLetters(b, n).
- **The hypothesis.** For each such b = 2ᵏ with k < 36 (respectively k < 29), *some* n ∈ I(b) with
  3b ≤ 4·distinctLetters(b, n) exists. This is the post-condition alone, with no program and no cost. The bounds
  3 ≤ k and ¬4 ∣ k are the family's own, so the hypothesis covers exactly the 25 (respectively 19) members below
  the cut.
- **Literal readings.**
  - `2 ^ k` is a natural-number power, and `3 * 2 ^ k ≤ 4 * …` is in ℕ.
  - `(b−2)/5` is natural subtraction and division; for b ≥ 8 neither truncates nor misleads.
  - The cost bound casts C and b to ℝ, exactly as in the pinned sentence.

### (1) The hypothesis is exactly what is needed, and no more

All of the following compiled in `Audit.lean`:
- **Converse.** `audit_converse : Niceness.conj6constructive → ∀ k, 3 ≤ k → k < 36 → ¬ 4 ∣ k → ∃ n, n ∈
  Niceness.I (2^k) ∧ 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`.
  - The proof takes p, C, e from the pinned statement and applies them to b = 2ᵏ ∈ ℬ. That gives a halting state
    t, and n := t.mem 0. It is three lines.
  - There is no mismatch, and the converse does not even use k < 36.
- **Equivalences.** `audit_iff36 : conj6constructive ↔ AuditHyp 36` and `audit_iff29 : conj6constructive ↔ AuditHyp
  29`, where `AuditHyp K` is my own definition of the hypothesis with cut-off K. Given this package and its audited
  dependencies, the pinned statement is therefore **equivalent** to 25 (respectively 19) finite existence facts.
- **My transcriptions.** `audit_small` and `audit_small29` (via `AuditHyp`) and `audit_small'` and `audit_small29'`
  (hypothesis written out in full) are each proved by the package theorem.
  - A `MetaM` check reports that each package type is the same kernel `Expr` as my written-out transcription:
    `Expr.eqv` true and `isDefEq` true.
  - The same check reports that the conclusion, after the binder, is literally the constant
    `Niceness.conj6constructive`.
- **Token for token.** `example : Niceness.conj6constructive ↔ ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈
  Niceness.powTwoFamily, Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k) (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b
  ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := Iff.rfl` checks. This is the text of `Statements.lean:152–155`
  with every name written in full. `#print Niceness.conj6constructive` shows the same sentence.

**Compared with the pinned statement:** each theorem is **weaker** than an unconditional proof (it carries a
hypothesis), and **equivalent** to the pinned statement modulo that hypothesis, which is itself implied by the
pinned statement.

### (2) What the program does, read against `Machine.lean`

**The machine.**
- The memory is ℕ → ℕ, and the input [b] puts b in cell 0 and 0 everywhere else.
- `const d v` sets m[d] := v at cost 1 + bits v.
- `add`, `sub` and the other arithmetic instructions set m[d] := f(m[x], m[y]). Subtraction is truncated at 0.
  The cost is 1 + bits m[x] + bits m[y] + bits(result).
- `jz x t` costs 1 + bits m[x] and jumps to t if m[x] = 0, otherwise it falls through. `jmp t` costs 1.
- `halt`, or a pc past the end of the list, stops the run at cost 0.
- bits = `Nat.size`. `RunsTo` is the inductive "halts in t at total cost c".

**The program `progP r`.** It has 476 instructions: 25·8 + 3 + 273.
1. **The table.** It has 25 units, one per key k′ ∈ {3, 5, 6, 7, 9, …, 34, 35} in increasing order. The unit at
   offset o is `const 101 2^k′; sub 102 0 101; sub 103 101 0; add 102 102 103; jz 102 (o+6); jmp (o+8);
   const 0 (r k′); halt`.
   - Because subtraction is truncated, cell 102 holds (b ∸ 2^k′) + (2^k′ ∸ b) = |b − 2^k′|.
   - If that is 0 the unit loads its stored number into cell 0 and halts. Otherwise it jumps to the next unit.
   - Only cells 0 (on a hit) and 101–103 are written.
2. **The clearing.** At offset 200: `const 101 0; const 102 0; const 103 0`. After it the memory is again exactly
   that of `initState [b]`.
3. **F6R's code.** From offset 203: `compileFrom 203 F6R.segs`. This is F6R's 273-instruction program with every
   `jz`/`jmp` target shifted by 203. It halts by running off the end of the list.

**Checked against Lean's own term.** `Audit.lean` §7 printed `F6P.progP (fun k => 1000 + k)` by `#eval`.
- Instructions 0–202 equal my own transcription of the table (`compare_prog.py`, `eventeo-audit/compare.out`).
- Instructions 203–475 equal `F6R.prog`, as extracted in the F6R audit, with jump targets +203. There are no
  differences.
- The table names only cells 0, 101, 102 and 103. F6R's code names cells ≤ 65 and never 101–103.

**In ordinary words:**
- **A small member b = 2ᵏ, k < 36.** The program compares b with 8, 32, 64, … in turn. At the unit for k it writes
  the stored number r(k) into cell 0 and halts. It computes nothing about r(k).
- **A large member b = 2ᵏ, k ≥ 36.** All 25 comparisons fail. Cells 101–103 are cleared, and F6R's audited program
  runs from exactly the initial memory. It outputs `F6A.root k`, at cost ≤ 5190·b³ for that part.
- **A non-member.**
  - **b is not 2ᵏ for any key:** for example b = 0, 1, 2, 4, 16, 2³⁶, 2⁴⁰ or 12. The table is passed over and
    F6R's code runs on b. Nothing is claimed about the result.
  - **My runs of the full program.** On b = 0, 1, 2, 4, 12, 16, 100, 256 and 4096 it halted by running off the end,
    with outputs that are not roots (`eventeo-audit/full-nonmember.out`).
  - **Halting on every non-member is neither claimed nor needed.**
- **Members 8 and 32 in the same run.** They halt at pc 7 and pc 15, with the stand-in values in cell 0.

**`Classical.choose`, plainly.**
- In the theorem the stored numbers are `storedRoot h k`, numbers *chosen* from the hypothesis. For k < 36 the
  program is therefore a table of 25 stored numbers, not a computation of them.
- `progP (storedRoot h)` exists as a mathematical object: a specific finite list of instructions, given the choice.
  It is not an executable artefact. No one can print it from this proof, and the numbers are not even known to
  Lean: the theorem quantifies over h.
- This is **within the letter of the pinned statement.** `conj6constructive` is `∃ p : RAM.Program, ∃ C k, …`, a
  plain existential over finite lists with nothing bounding the program's length or its constants. A running-time
  bound C·b^e cannot distinguish finitely many bases, and any finite set of members can be handled by a table.
- The cost of the load is charged honestly: `const 0 n` costs 1 + bits n ≤ 1 + k·2ᵏ.
- **For a reader:** the k < 36 part of the "constructive" statement carries no algorithmic content here, only
  existence. The algorithmic content is F6R's program for k ≥ 36.

### (3) My own interpreter

`interp.py` is my own code, following `Machine.lean` literally. It ran on eventeo under `nice -n 19` and `timeout`.
I applied it to my own transcription of the table.
- **The stand-in numbers.** They have the largest bit length an element of I(2ᵏ) can have,
  k·((2ᵏ−2)/5 + 1) bits (n < b^rootBound). For k ≤ 23 they are real integers 2^B − 1. For k ≥ 25 they are a
  symbolic value carrying only its bit length. Any arithmetic on a symbolic value raises an error, and none was
  raised: the table never computes with a stored number.
- **Small members** (`table.out`). For each of the 25 keys, the run on [2ᵏ] halts by `halt` at pc 8i + 7, with cell
  0 equal to the stored number and every other cell outside 101–103 equal to 0.
  - The cost minus the load (1 + bits n) is 25 at k = 3 and 6,833 at k = 35, within the package's 8,475 + 225k.
  - bits n ≤ k·2ᵏ (for example 2.405·10¹¹ against 1.203·10¹² at k = 35).
  - The total is within 8,475 + 225k + bits n and within 5191·8ᵏ: "ALL SMALL OK".
- **Large members.** For b = 2³⁷, 2³⁸, 2³⁹, 2⁴¹ and 2⁵⁰ the run reaches pc 203 with memory equal to the initial
  memory: cell 0 = b and every other cell 0. Its cost (7,277 at k = 37) is within the package's
  25·unitB(b) + 3 = 16,803. The same holds for 2¹⁰⁰ and 2¹⁰⁰⁰, which are not members since 4 ∣ k; the table
  does not care.
- **The two inequalities behind C = 5191** (`ineq.py`, exact integers).
  - Small, for every admissible k < 36: 25·(6 + 9(k + 37)) + k·2ᵏ ≤ 5191·(2ᵏ)³. The ratio is at most 3.5·10⁻³ (at k = 3)
    and 6·10⁻²⁴ at k = 35. The smallest constant that would serve here is 18.
  - Large, for every k ∈ [36, 5000): 25·(6 + 9(k + 37)) + 3 + 5190·b³ ≤ 5191·b³, with no failure. It is equivalent
    to 8,478 + 225k ≤ b³ and holds with a vast margin (16,578 against 3.2·10³² at k = 36).
  - In Lean, `progP_large` and `progP_small` prove both inequalities for all k (`nlinarith`, with k < 2ᵏ and
    2³⁶ ≤ 2ᵏ).

### (4) What is reused from F6R, F6A and F6X

`#check` printed each of these from the audited packages, unchanged:
- **Machine-level lemmas:** `F6R.main_run` (∀ k, 36 ≤ k → ¬4∣k → ∃ m' c, ProgRuns segs (initState [2^k]).mem m' c ∧
  m' 0 = F6A.root k ∧ c ≤ K0·(2^k)³), `reaches_prog` (for any offset o with `CodeAt p o (compileFrom o P)`),
  `reaches_ops`, `runsTo_of_reaches`, `step_end`, `step_jz`, `step_jmp`, `step_op`, `execOps_frame`,
  `compileFrom_length`, `Reaches.trans`, `Reaches.single`, `K0_eq : K0 = 5190` and `segs`, together with the
  definitions `Op`, `CodeAt`, `execOps`, `costOps`, `compileFrom`, `progLen`, `Mem` and `Reaches`.
- **Root properties:** `F6A.conj6_constructive` (k ≥ 36) and `F6X.conj6_constructive_29` (k ≥ 29, the same
  `F6A.root`).
- **One point beyond the F6R audit.** F6R's audited theorem used `compileFrom 0`, and here the code sits at offset
  203. That is covered by `reaches_prog`, which is stated and proved for an arbitrary offset, and by
  `compileFrom_length`. My `compare_prog.py` confirms that the relocated code is F6R's code with targets +203.
- **F6R is not modified.** The source hashes equal its mirror and git HEAD is `4fa0a79` with a clean tree.

### (5) Grep and `noncomputable`

See Part 1. There are two `noncomputable` definitions, both harmless: `storedRoot` (choice) and `probeProg` (kill
test, not imported by the targets). `Classical.choose` appears only in `storedRoot` and `storedRoot_spec`, and
selects only among objects whose existence is the hypothesis.

### (6) Non-vacuity and honesty

- **The hypothesis is satisfiable, and in fact true.** Existence facts are known in Lean at these exponents:
  - k = 3, 5, 6, 7, 13 (`F6W`, audited), 11, 14, 15 (`F6W2`, audited) and 17, 18, 19 (`F6K`, audited);
  - k = 9, 10 (contributed Lean, PR 11 `AtPin`; checked by the program, not audited in the form above);
  - every k ≥ 29 (`F6X.conj6_constructive_29`, audited).
- **The six exponents still open in Lean (audited): 21, 22, 23, 25, 26, 27.**
  - `F6K2` reports kernel-checked witnesses at 21, 22, 23 and 25 (PLAN state line 15:26 UTC), but it is **not
    audited**.
  - Outside Lean, roots are known at all six: contributed witnesses at 21, 22, 23, 25 and 26, and the written proof
    C6A.1 for every k ≥ 27.
- **So the theorems are not vacuous.** Their hypothesis is not contradictory: it is implied by the pinned statement
  and believed true. The conclusion is the pinned sentence, not a weakening.
- **Honesty.** The docstrings and `NOTES.md` say "conditional", "chosen, never computed" and "the program part".
  Nothing in the package claims the unconditional `conj6constructive`.
- **Two small points about `NOTES.md`.** Its build table and git head are placeholders, as the director said; the
  prover's log fills them as above. Its plan for the unconditional assembly names `C6K2 (21–23)` as a source of
  witnesses, but that package is not audited.

## What I did not check

- **The proofs line by line.** I read every line of `Dispatch.lean`, `Main.lean`, `Small29.lean` and `Probe.lean`,
  but I relied on the kernel for their correctness, not on a line-by-line verification.
- **The 25 real roots.** I ran no computation with any real root for k < 36. The stand-ins test the machine run and
  the cost with roots of the largest admissible bit length. The roots themselves are the hypothesis.
- **No run of the full program at any member k ≥ 36,** and no run of F6R's part at large k. For that range the
  evidence is the kernel and the F6R audit.
- **The witness packages** (F6W, F6W2, F6K, PR 11, F6K2). I did not rebuild them; their status is quoted from
  their audits and the program records.
- **The prover's git history.** I did not inspect its repository beyond the head printed in its log.

No rule was breached that I know of.
- I touched the prover's directory only by reading `logs/full.log`, after its run had ended.
- I ran no Lean process of mine while its run was going, at most one Lean process of mine at any time, and nothing
  under `/tmp` on ivory.
- I did not touch `~/research/xii6prime/` or the hold files, I pushed nothing and I sent nothing.
- My checkout `eventeo:~/research/leanc/audit-conj6p/` (sources, `Audit.lean`, `audit/`, `logs/`, `.lake/build`)
  is left in place.
- Nothing of mine is left running on ivory or eventeo: driver PID 1171666 had ended, checked with `ps` at the end.
