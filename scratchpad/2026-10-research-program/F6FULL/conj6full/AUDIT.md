# AUDIT of `conj6full` (`Conj6Full.conj6constructive : Niceness.conj6constructive`) and of `conj6k2-27` (library `C6K2`, k = 27 and style-3 k = 21)

Auditor: one agent, alone, 2026-12-15 23:20 UTC to 2026-12-16 03:45 UTC (`date -u`). Brief: `LEANC/BRIEF-AUDIT.md`
Parts 1 and 2 with the director's substitutions for F6FULL. I did not write either package and changed nothing in
either. Evidence: `F6FULL/conj6full-audit/`. Both `NOTES.md` files were read last, after everything below was
established. Models: `F6K2/conj6k2/AUDIT.md`, `F6K2/conj6k2-26/AUDIT.md` (everything they established for files that
are byte-identical here stands), `F6P/conj6p/AUDIT.md` (the conditional theorem).

## Verdict

**PASSED.** The pinned statement `Niceness.conj6constructive` (conjectures repository rev `7eb2feab`) is proved in
Lean, unconditionally, by `Conj6Full.conj6constructive`, whose axioms are exactly `[propext, Classical.choice,
Quot.sound]`. I rebuilt the whole `C6K2` library (k = 21, 22, 23, 25, 26, 27, `Check.lean`, `Check26.lean`,
`Check27.lean`) from an empty build directory in my own checkout of the conj6k2-27 mirror (777 steps, every one exit
0, 380 `leanchecker` replays, one module per process, all exit 0), rebuilt the three small witness packages conj6w,
conj6w2, conj6k from their mirrors (every module, `Check.lean` and replay exit 0), and built the assembly against my
builds with a copy of its `build.sh` changed only in four paths: `Main` exit 0, `Check` exit 0, `leanchecker
Conj6Full.Main` exit 0. Every generated certificate, pack, root file and literal is regenerated identically (sha256);
my own GMP construction of the k = 27 root from the Lean definition of `F6A.root` equals the package's root file
byte for byte and its literal in the kernel (bit length and five residues), with D = 101,716,160 ≥ 3b/4 = 100,663,296.
The current upstream statement is unchanged since the pin.

**Quotable summary.** Lean proves `Niceness.conj6constructive` exactly as pinned in `Statements.lean` (lines 152–155)
of `danstoyell/nice_numbers_research` at rev `7eb2feab` (unchanged at the present head `2c578d2`): *there are a
program p of the pinned log-cost RAM model and naturals C, e such that for every b = 2^k with k ≥ 3 and 4 ∤ k, p
started on input [b] halts with total cost at most C·b^e and leaves in cell 0 a number n with n < b^(⌊(b−2)/5⌋+1),
ℓ_b(n²) + ℓ_b(n³) = b, and at least 3b/4 distinct digit values among the base-b digits of n² and n³.* Caveats: the
program for the 25 exponents k < 36 is a table of stored roots chosen by `Classical.choice` from existence facts (no
algorithm there, and the program cannot be printed from the proof); for k ≥ 36 it is the audited explicit program
of F6R; C = 5191, e = 3. The proof rests on the Lean 4 kernel (v4.36.0, with its GMP-accelerated `Nat` arithmetic on
numbers up to 3.76·10⁹ bits and `LEAN_NAT_MAX_SIZE=8589934592`) and on audits like this one; no human has checked it.

## Part 1: what was rebuilt

### Sources

- **(A) conj6k2-27.** The mirror `F6K2/conj6k2-27/` matches all 1,454 lines of `F6K2/conj6k2-27.MIRROR.sha256`
  (header: eventeo HEAD `72667d9`, clean) and has no file outside the list. My checkout
  `eventeo:~/research/leanc/audit-conj6k2-27/` (rsync of the mirror without `NOTES.md` and `logs/`): 395 source files,
  hash-equal to the list before and after all runs (`a-checkout-expected.sha256`, "A CHECKOUT-UNCHANGED").
- **The difference from conj6k2-26, verified** (`diff-26-27.txt`, `diff -rq` of the two mirrors): exactly the list of
  `DIFF-FROM-26.md`: changed `build.sh`, `Check.lean`, `Check26.lean`, `NOTES.md`, `gen/mkk.py`, `gen/benes.c`,
  `C6K2/Gen.lean`, `Final21.lean`, `G21_n1/pk/p/w1`, `K21_fc/fs/n1/p/w1`; new `Split3.lean`, `Final27.lean`, 91
  `K27_*`, 88 `G27_*`, `G21_g/n2/n3/o/pv/q2/q3/r/w2/w3`, `K21_fa1/fa2/fa3/g/n2/n3/o/pv/q2/q3/r/w2/w3`,
  `Check27.lean`, `DIFF-FROM-26.md`, `gen/rootgen.c`, `gen/rootcheck.py`, `gen/root21.spec`, `gen/root27.spec`, logs;
  deleted `K21_fa.lean`; `AUDIT.md` only in the old mirror. Byte-identical to the audited packages: `Core2`, `Split`,
  `Roots`, `FinSplit`, `Fields2`, `Bridge2`, `gen/pack.c`, `tools/wrap.py`, the lake files and every `*22*`, `*23*`,
  `*25*`, `*26*` module. I read every changed or new source (the 179 generated k = 27 modules and the K21 modules by
  pattern and by an exact comparison, below).
- **(B) conj6full.** The mirror `F6FULL/conj6full/` matches all 28 lines of `F6FULL/conj6full.MIRROR.sha256`, no extra
  file. My checkout `eventeo:~/research/leanc/audit-conj6full/` (without `NOTES.md`, `logs/`): its 8 sources unchanged
  after the runs ("B CHECKOUT-UNCHANGED"); I added only `build-audit.sh` and the build products.
- **Small witness packages.** `F6W/conj6w` (12 files, `audit/mirror.sha256`), `F6W2/conj6w2` (10 files),
  `F6K/conj6k` (22 files, `F6K/MIRROR.sha256`, HEAD `4ac765fe`): mirrors OK; checkouts
  `eventeo:~/research/leanc/audit-conj6full-deps/{conj6w,conj6w2,conj6k}/`, unchanged after the runs.
- **Dependencies** (`deps.txt`). Nothing downloaded; no `lake update`, no `cache get`. Each checkout's
  `.lake/packages` is ten absolute links to `leanc/digitsum-crude/.lake/packages/*` and `leanc/conj10/.lake/packages/
  niceness-conjectures` (the layout of the earlier audits). Every clone is at its manifest revision with a clean tree
  (mathlib `fc4f59e5…`, batteries `b4b25a38…`, aesop `66ff77cf…`, Qq `ff055a2f…`, plausible `054b228c…`,
  LeanSearchClient `4fb58e74…`, importGraph `8370c640…`, proofwidgets `2f0f3520…`, Cli `50810f72…`);
  `niceness-conjectures` at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean, its ten files of
  `conjectures/lean/` sha256-identical to the reference copy `2026-11-external/dan-1130/conjectures/lean/`
  (`nc-reference.sha256`: `Basic.lean eca15a04…`, `Statements.lean 4cea6a1a…`, `Machine.lean a1657185…`).
- **Lake packages conj6a, conj6r, conj6x, conj6p** (used as built, not rebuilt). Every `.lean`, lakefile, manifest
  and toolchain file of the four mirrors is sha256-identical on eventeo (`lakedeps-*.mirror.sha256`,
  `lakedeps-check.txt`); git heads `604cf0b`, `4fa0a79`, `ccdcdf8`, `96963fd` (the audited heads), tracked trees
  clean; the only extra `.lean` files on eventeo are `conj6r/logs/Run.base.lean` and `conj6x/logs/Cert.regen.lean`,
  not modules of any library. `lake build --no-build F6P F6P.Small29 F6R F6X F6A.Main NicenessConjectures.Statements`
  in conj6p: "All targets up-to-date (18320 jobs)", exit 0; conj6r and conj6x: up to date. Note: lake reports the
  *root* module `F6A` (the file `F6A.lean`, which only imports the nine submodules) as never built; each of the nine
  `F6A.*` submodules is up to date, and no package imports the root module `F6A` (the chain uses `F6A.Main` only;
  confirmed by the module resolution below, where the root `F6A` does not occur).

### What the scripts do (read before running)

- **(A) `build.sh`** (as audited for k = 26, plus): rootgen/rootcheck steps for style-3 exponents, `benes` on the root
  file, `Split3` among the shared modules, `RESUME`, `MAXWAIT`, `PY_VMEM_KB`. **It caps every step and waits for
  memory**: `getcap` polls `free` every 15 s for up to `MAXWAIT` s until available − 3 GB ≥ `MINCAP_GB` and otherwise
  stops the build (exit 3) without starting the step; core steps run under a systemd user scope with `MemoryMax` =
  available − 3 GB, `MemorySwapMax=0` when `CORE_SCOPE=1`, Mathlib steps and every `leanchecker` likewise; nice 19;
  per-step timeout. A cap can only make a step fail. It writes only inside the package directory. Without `KEEP=1` it
  deletes `build/` and `cert/`.
- **(B) `build.sh final`**: sets `LEAN_PATH` explicitly (no lake), checks that `Witness.olean` and `AtPin.olean` are
  byte-identical in conj6w and conj6w2 (stops otherwise), makes the symlink farm `lib/`, then `lean -o … Main.lean`,
  `lean Check.lean`, `leanchecker Conj6Full.Main`, each in a capped scope (MemoryMax = available − 3 GB, waits for
  ≥ 10 GB), and a comment-stripping scan for forbidden words. **My copy `build-audit.sh` differs only in four paths**
  (`build-audit.diff`):

```
62c62
< w1=$R/conj6w/build; w2=$R/conj6w2/build
> w1=$R/audit-conj6full-deps/conj6w/build; w2=$R/audit-conj6full-deps/conj6w2/build
71,72c71,72
< ln -s $R/conj6k/build/C6K lib/C6K
< ln -s $R/conj6k2-27/build/C6K2 lib/C6K2
> ln -s $R/audit-conj6full-deps/conj6k/build/C6K lib/C6K
> ln -s $R/audit-conj6k2-27/build/C6K2 lib/C6K2
```

- conj6w's and conj6w2's own `build.sh` `cd` into the builders' directories, so I did not run them; my driver
  `deps-build.sh` runs their per-module command unchanged (`lake env bash -c 'LEAN_PATH=$LEAN_PATH:build lean -o
  build/<m>.olean -i build/<m>.ilean src/<m>.lean'`) in my checkouts from an empty `build/`, in import order, then
  `Check.lean`, then `leanchecker` per module, each capped as above. conj6k's `build.sh` is self-relative and was run
  unchanged.

### The runs (eventeo, load 5–8 from other jobs; 15.9 GiB machine; one Lean process of mine at a time)

| run | command | time (UTC) | result |
|---|---|---|---|
| (A) full rebuild | `LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 MAXWAIT=1800 PY_VMEM_KB=9000000 ./build.sh 21 22 23 25 26 27` (no `KEEP`: empty `build/`, `cert/`), detached, PID 1421665 | 2026-12-15 23:22:20 – 2026-12-16 03:22:17 (4 h 0 min) | **777 steps, all exit 0, no `sorry`/`error` line in any log; "=== conj6k2 build OK"**; `Check`, `Check26`, `Check27` built and replayed |
| my k = 27 / k = 21 tests | `AuditRoot27.lean` (core), `EvalTests21.lean` (core), `Audit27.lean` (Mathlib) | 03:24–03:26 | exit 0 (after one fix each in my own files, below) |
| small packages | `deps-build.sh` (conj6w, conj6w2) then conj6k's `build.sh`, PID 1560863 | 03:26:04 – 03:35:12 | every step exit 0 (7 + 5 modules, 2 `Check`, 12 replays; conj6k 25 steps incl. 12 replays) |
| (B) assembly | `./build-audit.sh final` | 03:41:57 – 03:42:33 | `Main` exit 0 (10.4 s, 10,184 MiB), `Check` exit 0 (9.7 s), `leanchecker Conj6Full.Main` exit 0 (15.5 s, 9,686 MiB), forbidden scan 0 hits |
| my assembly file | `AuditFull.lean` with the same `LEAN_PATH` | 03:42:44 | exit 0 |

(A) by exponent (sum of step walls; max peak RSS = `ru_maxrss`, Mathlib steps include ~6.5 GiB of mapped oleans):

| | k = 21 | 22 | 23 | 25 | 26 | 27 | Check ×3 | shared |
|---|---|---|---|---|---|---|---|---|
| build steps | 37, 97 s | 12, 206 s | 20, 460 s | 50, 2,157 s | 79, 1,523 s | 184, 3,568 s | 3, 54 s | 12, 48 s |
| build max RSS (MiB) | 6,748 | 6,746 | 6,794 | 6,738 | 8,544 | 9,800 (Final27); K27_n* 9,255 | **10,143** (Check) | 6,636 |
| replays | 33, 310 s | 11, 124 s | 19, 224 s | 49, 719 s | 77, 1,395 s | 180, 2,981 s | 3, 49 s | 8, 78 s |
| replay max RSS (MiB) | 6,272 | 6,267 | 6,316 | 6,269 | 8,349 | 9,261 | 9,618 | 6,080 |

**Peak memory** of any step of mine: 10,184 MiB (assembly `Main`); every step ran under a cap of 11.3–12.0 GiB.
**Disk:** 80 GB free on eventeo `/` before (23:21 UTC), 28 GB after; my (A) checkout holds `build/` 52,633,465,344
bytes and `cert/` 3,098,751,795 bytes (both equal to the byte to the builder's unified build), the others under
10 MB. `LEAN_NAT_MAX_SIZE=8589934592` was set for every step of (A) (each log header), for my tests and for (B); not
for the small packages (as they were built). Warnings: linter/deprecation only, in `Fields2`, `Bridge2`, `Gen`
(unused simp argument, deprecated `Lean.levelZero`, `Set.mem_setOf_eq`, `if_pos`…), as in the earlier audits; none
in `Split3`, `Final21`, `Final27`, `Check*`; none mentions `sorry`.

## Part 2: the checks

### 1. The statement, and the comparison with the current upstream text

- `#guard_expr type_of% Conj6Full.conj6constructive =ₛ Niceness.conj6constructive` passes in `Check.lean` (syntactic
  equality); `#check` prints `Conj6Full.conj6constructive : Niceness.conj6constructive`. In my `AuditFull.lean`
  (`logs-mine/AuditFull.log`) `#print Niceness.conj6constructive` prints `∃ p C k, ∀ b ∈ Niceness.powTwoFamily,
  Niceness.RAM.RunsWithin p [b] (↑C * ↑b ^ k) fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 *
  Niceness.distinctLetters b (t.mem 0)`, and my own transcription of `Statements.lean` 152–155 is accepted by
  `Iff.rfl`. The pinned files of rev `7eb2feab` in the resolved package are hash-identical to the reference copy
  (Sources, above).
- **In ordinary mathematics** (pinned `Basic.lean`, `Machine.lean`, as read in the conj6p audit and unchanged):
  there exist a program p of the pinned RAM model (memory ℕ → ℕ, input [b] in cell 0, instructions const/arith/
  load/store/jz/jmp/halt, each charged 1 plus the bit sizes of its operands and result) and naturals C, e such that
  for every b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k}, the run of p on [b] reaches a halting state t with total cost c ≤ C·b^e
  (a real inequality), and n := t.mem 0 satisfies n < b^(⌊(b−2)/5⌋+1), ℓ_b(n²) + ℓ_b(n³) = b (ℓ_b = number of
  base-b digits) and 3b ≤ 4·D, where D is the number of distinct values among the base-b digits of n² and n³.
- **Upstream now** (`upstream-compare.txt`, `upstream-2c578d2/`, `upstream-basic.diff`; read-only `gh api` from
  ivory at 23:25 UTC): the default branch `main` of `danstoyell/nice_numbers_research` is at `2c578d29…`
  (2026-12-13 23:23:46Z), 18 commits ahead of `7eb2feab` and 0 behind. Under `conjectures/lean/` only two files
  changed: `README.md` and `NicenessConjectures/Basic.lean`, where the one changed line is the doc comment of `I`
  (`/-- I_b: roots of the square-and-cube problem with the right total length. -/` → `/-- I_b: roots whose square and
  cube have \`b\` digits in total, \`ℓ(n²) + ℓ(n³) = b\`. -/`). `Statements.lean` (4cea6a1a…), `Machine.lean`
  (a1657185…), `Lemmas.lean`, `Checks.lean`, `NicenessConjectures.lean`, lakefile, manifest and toolchain are
  byte-identical to the pin. **The statement of `conj6constructive` and every definition it uses (the machine model,
  `I`, `lengthRoots`, `rootBound`, `len`, `distinctLetters`, `word`, `powTwoFamily`) are unchanged since the pin**; the
  only change is a comment, which does not change any Lean term.

### 2. Axioms

- `Conj6Full.conj6constructive`, `Conj6Full.small29`, `Conj6Full.witness_9`, `Conj6Full.witness_10`,
  `F6P.conj6constructive_of_small29`, `F6W.witness_3/5/6/7/11/13/14/15`, `Lumen.Small.output512/1024`,
  `C6K.witness_17/18/19`, `C6K2.witness_21/22/23/25/26/27`: each exactly **`[propext, Classical.choice, Quot.sound]`**
  (`logs-mine/AuditFull.log`; the build's `Check.log`). `C6K2.root_spec_21…27`, `chain_sound`, `chain_sound'`: the
  same; `pre_of_parts`: no axioms; `finA_of_parts`, `sorted2_of_parts`, `changes2_of_parts`, `fin_of_parts`:
  `[propext]`; every k = 21 and 27 kernel equation printed: `[propext]` or none (`logs-a/Check.log`, `Check27.log`,
  `logs-mine/Audit27.log`). Reachability (my `#audit_reach`): 19,642 constants are reachable from type and value of
  `Conj6Full.conj6constructive`; `sorryAx` is not among them.
- **Keyword scan** (Part 1 step 3; `keyword-counts.txt`, `keyword-hits-A.txt`) over the 218 differing `.lean` files of
  (A) and all `.lean` files of (B), whole words: no `sorry`, `admit`, `axiom` (only `#print axioms`), `native_decide`,
  `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `instance`, `notation`, `macro`, `syntax`, `local`,
  `scoped`, `attribute`, `@[`, `#eval`, `run_cmd`, `initialize`, `ofReduceBool`, `Classical`, `_root_`, `export`,
  `noncomputable`, `private`, `sorryAx`, `debug`, `skipKernelTC`. Hits, all in (A), each harmless: `elab` 11, `IO` 8,
  `addDecl` 1, `evalConst` 1 (a comment), `import Lean`/`open Lean Elab Command`: all in `Gen.lean`, the literal
  builder commands (below); `set_option` 109 = `maxRecDepth 100000` once in each of the 91 K27 and 18 K21 modules (an
  elaborator limit); `decide` 111 = the one `by decide +kernel` of each K module plus two comment lines. (B): zero
  hits for every word; its own scan (`tools/forbidden.py`) 0.

### 3. `Conj6Full/Main.lean`, the search path and the symlink farm

- `small29` (`∀ k, 3 ≤ k → k < 29 → ¬4 ∣ k → ∃ n, n ∈ I (2^k) ∧ 3·2^k ≤ 4·distinctLetters (2^k) n`, exactly the
  hypothesis of `F6P.conj6constructive_of_small29`, whose printed type I compared) is closed by `interval_cases k`
  and 26 bullets for k = 3, …, 28 in order: **k = 4, 8, 12, 16, 20, 24, 28 by `(h4 (by norm_num)).elim`** (the
  family's condition 4 ∤ k), and the nineteen others by `exact` of: 3, 5, 6, 7, 13 `F6W.witness_k` (conj6w); 11, 14, 15
  `F6W.witness_k` (conj6w2); 9, 10 `Conj6Full.witness_9/10`; 17, 18, 19 `C6K.witness_k` (conj6k); 21, 22, 23, 25, 26, 27
  `C6K2.witness_k` (conj6k2-27). Each bullet names the theorem of its own exponent; my `AuditFull.lean` retypes all
  nineteen statements at their exponents (`∃ n ∈ Niceness.I (2^k), …`) and closes each with that theorem. No case uses
  a hypothesis other than `h4`; `small29` has no hypotheses; `conj6constructive := F6P.conj6constructive_of_small29
  small29`. `Milestone.lean` (four facts as hypotheses) is not imported by `Main` and not on the final path. No
  `sorry`.
- **k = 9, 10.** `rw [show (2:ℕ)^9 = 512 by norm_num]` rewrites every `2^9` of the goal by a proved equation (an
  `Eq.mpr` the kernel checks), and `⟨Lumen.Small.n9, Lumen.Small.output512⟩` has type `n9 ∈ Niceness.I 512 ∧ 3 * 512
  ≤ 4 * Niceness.distinctLetters 512 n9` (printed with full names: the pinned `I` and `distinctLetters`, no local
  shadow). Sound; the same for 1024. The goal is stated in `Main` with `2^9`, and my retyped example confirms it.
- **Search path** (`logs-b/summary.txt`, `searchpath-toplevel.txt`, `logs-mine/mods-resolved.txt`). I listed every
  imported non-library module of the final environment (430) and resolved each over the `LEAN_PATH` in order: every
  module is found in **exactly one** directory of the path (no shadowing anywhere), and they resolve to: 377 `C6K2.*`
  → my `audit-conj6k2-27/build/C6K2`; `C6K.Core/Fields/Bridge/D17/D18/D19/Witness` → my conj6k build; `Witness`,
  `AtPin`, `F6W3/5/6/7/13` → my conj6w build; `F6W11/14/15` → my conj6w2 build; `F6A.*` (nine submodules), `F6R.*`
  (8), `F6X.*` (6), `F6P.Dispatch/Main/Small29` → the lake builds of conj6a/r/x/p; `NicenessConjectures.Basic/
  Machine/Statements` → the pinned clone; `Conj6Full.Main` → my build; six `Lake.*` modules → the toolchain. Nothing
  resolves into the builders' directories `conj6k2-27/`, `conj6full/`, `conj6w/`, `conj6w2/`, `conj6k/`. The top-level
  directories of the lake builds hold only `Batteries, Qq, Aesop, ProofWidgets, ImportGraph, LeanSearchClient,
  Plausible, Cache, Mathlib, NicenessConjectures, F6A, F6R, F6X, F6P`, so no `Witness`, `AtPin`, `F6W*`, `C6K*`,
  `Check` can be taken from them.
- **Same-named modules.** `Witness` and `AtPin` exist in conj6w and conj6w2: sources byte-identical (`e43e17e3…`,
  `2cb3a1c1…`), and my two rebuilds give byte-identical oleans (`6c8c6f9d…`, `1bc80b2a…`; `build.sh`'s own clash
  check passed; these are also the hashes the builder recorded). The three conj6k2 clones share `C6K2.*` names; only
  my rebuild is on the path. No `Check` module is on the path.

### 4. `Split3.lean` and the k = 27 kernel statements

- **`finA1/2/3` are the conjuncts of the audited `finA` verbatim**: `finA1` = `l2 + l3 == 2^k && n < 1 <<< (k *
  ((2^k - 2) / 5 + 1))`, `finA2` = `1 <<< (k * (l2 - 1)) ≤ n * n && n * n < 1 <<< (k * l2)`, `finA3` = `1 <<< (k * (l3
  - 1)) ≤ n * n * n && n * n * n < 1 <<< (k * l3)`, character for character the six conjuncts of `FinSplit.finA`
  (= the first six of `Core2.fin`); the `#print`s agree term for term (`Audit27.log`), and my lemma `finA k l2 l3 n =
  ((finA1 … && finA2 …) && finA3 …)` for all inputs is proved (`EvalTests21.lean`, by `simp only [Bool.and_assoc]`).
- **Each glue lemma is proved for all inputs and evaluates nothing**: `pre_of_parts` (`subst` twice and `exact`: `pre k
  l2 n` is by definition `n*n + ((n*n*n) <<< (k*l2))`), `finA_of_parts` (`Bool.and_eq_true`, `rw`, `rfl`),
  `sorted2_of_parts`, `changes2_of_parts` (`subst` of `ones k w = o`, `o <<< k = g`, `prev2 k w y = pv`, then the
  definition, whose `let`s are exactly these three values: `sorted2` = `((y ||| g) - prev2) &&& g == g`, `changes2` =
  `((((y ^^^ prev2) ||| g) - ones) &&& g) >>> k % ((1 <<< w) - 1)`). No literal occurs in any of them; their
  statements are universally quantified over k, l2, l3, n, w, y, o, g, pv, q2, q3, d (printed in `Audit27.log`).
- **The k = 27 kernel statements match the glue.** I wrote my own list of the 91 expected statements from `Final27`'s
  glue term and the definitions (`k27_expected.py`) and compared it with the theorem lines of the 91 `K27_*` files:
  **EQUAL** (`hq2: root27 * root27 == q2`; `hq3: q2 * root27 == q3`; `hp: q2 + (q3 <<< (27 * 53687091)) == d0`;
  `hw_i: spreadD 27 (27−i) 1 d_{i−1} == d_i`, i = 1…27; `hs_i: runL 27 c_i_L c_{i−1} == c_i` with c₀ = d27, i = 1…53;
  `ho: ones 27 (27+1) == o`; `hg: o <<< 27 == g`; `hpv: prev2 27 (27+1) c53 == pv`; `hfa1: finA1 27 53687091
  80530637 root27`; `hfa2: finA2 27 53687091 root27`; `hfa3: finA3 27 80530637 root27`; `hfs` and `hfc` the two
  expressions above with y = c53). `Final27` applies `chain_sound' 27 53687091 80530637 root27 (c1_L ++ … ++ c53_L)
  d27 c53` with `word2_chain (pre_of_parts hq2 hq3 hp)` and the 27 `spread_chunk`s (26+1 = 27, …, 0+1 = 1, then
  `spread_zero`), the 53 `runL_chunk`s, and `fin_of_parts (finA_of_parts hfa1 hfa2 hfa3) (sorted2_of_parts (k := 27)
  (w := 27+1) ho hg hpv hfs) (changes2_of_parts … hfc)`: the same k, l2 = 53,687,091, l3 = 80,530,637 (the exact
  lengths in my computation, below), n = `root27`, y = `c53`, checkpoints `o`, `g`, `pv`; a mismatched literal would
  be a type error, and `Final27` elaborates and replays. Every K module is only imports, one comment, the
  `set_option` and one `theorem … := by decide +kernel` (pattern over all 109 K21/K27 files).
- **k = 21 in style 3.** The 18 K21 statements have the same shapes (word [1, 1, 19]: `spreadD 21 20 1`, `spreadD 21 19
  1`, `spreadD 21 0 19`; chunks [1, 1, 39]); `K21_r` proves `(C6K2.root21 == C6K2.L21.rootL) = true`, and `Final21`
  rewrites by it, so `root_spec_21` stays about the formula `root21 = rowRoot …` (the audited PR 6 row). Reachable
  from `witness_21`: `C6K2.Roots` (the formula) and the K21/G21 modules; from `witness_27`: no `Roots`, no `Gen`
  constant (`Audit27.log`).
- **`Gen.lean`'s new commands** (`#c6rootf`, `#c6mul`, `#c6pre3`, `#c6ones`, `#c6shl`, `#c6prev2`) each compute a
  number in the interpreter and add it with the unchanged `addLit` (`addDecl` of a `Declaration.defnDecl`, safety
  `.safe`, type `Nat`, value a raw literal), which the kernel type-checks like any definition; they add no axiom,
  theorem, attribute or compiled code, and no theorem refers to a `C6K2.Gen.*` constant. **`root27` is a literal:** the
  statement `witness_27` is existential and `root_spec_27` is about whatever number `root27` is; the kernel checks its
  property through the chain above, so the literal needs no trust (I confirm this reading). It is nevertheless the
  intended number (5).

### 5. The k = 27 root, by my own computation

My own Python (`root_params.py`, written from the Lean text of `F6A/Defs.lean` lines 16–73: natural subtraction
truncated, `Int` `/` and `%` as floor division for the positive divisor p, `Nat.findGreatest` by bisection) and C
program on the system libgmp (`root_digits.c`, prototypes by hand), on eventeo, nice 19, `ulimit -v` 4 GB, one
process; not the builder's `rootgen.c`/`rootcheck.py` or the F6A audit's script. Controls: my `F6A.root` equals the
F6A audit's evaluated Lean values at k = 5, 6, 7 exactly, and my parameters equal its table at k = 14, 15, 18, 19,
22, 23 (`root-params-controls.out`).

At k = 27 (`params27.txt`, `root27.out`, `root27-filecmp.out`): j = 8, m = 1,280, s = 20,234, E = 25,899,520,
L = 26,843,546, c* = 1,782, 20,235 block terms; (b^E − 1)/p exact (remainder 0).

| quantity | mine | package |
|---|---|---|
| bit length of n | **724,775,726** | 724,775,726 (`[root]` line) |
| n mod 2⁶¹−1 / 10⁹+7 / 998244353 | 2238697619046053000 / 146634533 / 689073428 | the same (`rootgen`/`rootcheck` lines) |
| n mod 10⁹+9 / 2⁶⁴−59 | 366500763 / 15348550780137516447 | — |
| n < b^(⌊(b−2)/5⌋+1) | yes (724,775,726 ≤ 724,775,742 bits) | `K27_fa1` (kernel) |
| ℓ(n²), ℓ(n³), sum | 53,687,091, 80,530,637, 134,217,728 = b | l2, l3 of `K27_fa2/fa3`, `Final27` |
| D (distinct digits of n², n³) | **101,716,160** (0 is a digit) | benes D = 101,716,160 |
| D − 3b/4 | **+1,052,864** (3b/4 = 100,663,296) | kernel-certified count D − 1, margin 1,052,863 |
| equality with `cert/root27.bin` | **EQUAL** (my n against my rebuild's file, byte for byte as an integer) | sha256 `059f6f0c…` |

**In the kernel** (`AuditRoot27.lean`, `decide +kernel`, exit 0): `root27 >>> 724775725 == 1` (exact bit length), and
`root27` mod 2⁶¹−1, 10⁹+7, 10⁹+9, 998244353, 2⁶⁴−59 equal my values; a wrong residue (146634534) is rejected.

### 6. Non-triviality on the newest code paths (k = 21; `EvalTests21.lean`, kernel, exit 0)

Each new kind of kernel check is false when one input is corrupted: `root21 + 1 == rootL`, `root21 == rootL + 2^1000`
(K21_r); `rootL*rootL == q2 ^^^ 1`, `(rootL+1)*(rootL+1) == q2`, `q2*rootL == q3 ^^^ 2^5000`, `q2 + (q3 <<< (21·838860))
== d0`, `… == d0 ^^^ 1` (pre in three); `finA1` with l2 + 1, and with n equal to the bound; `finA2` with l2 ± 1 and with
`rootL <<< 21`; `finA3` with l3 ± 1; `ones 21 22 == o ^^^ 1`, `o <<< 20 == g`, `prev2 21 22 c2 == pv`; the sorted
expression on the unsorted input word d3 and on the intermediate c2 (each with its own prev), and with `pv` whose field
1 is set to 2²¹ − 1; the count expression on y = 0 and on the upper half of c3: each `= false` / `¬ …`, checked by the
kernel. The true parts hold (`sorted2 21 22 c3 = true`, `changes2 21 22 c3 = 1622547` = D − 1). One note from my
first attempt: a one-bit change at the bottom of a field of `pv` is *not* caught by the sorted expression (a previous
value lowered by one keeps the order); this is no gap, since `pv` is tied to `c3` by the kernel equation `K21_pv`
(`K27_pv` at k = 27).

### 7. Generated data, regenerated

My `data-<k>.txt` against the builder's (`logs-a/` vs the mirror's `logs/21`, `logs/21-22-23`, `logs/25`, `logs/26`,
`logs/27`): **identical** at every k — the sha256 and size of `cert/m<k>.bin`, the pack files `p<k>_*.bin`, the root
files `root21.bin` (`cab662e5…`) and `root27.bin` (`059f6f0c…`), the specs, every `[lit]` and `[root]` line (bit length
and residue mod 2⁶¹−1 of every literal: 89 at k = 27), the rootgen/rootcheck lines, the benes summary lines (except
the time field), and even the sha256 of every literal olean (k = 27: 88). (`logs/27/data-27.txt` of the builder holds
its step-4 record twice, from its stopped and resumed runs; as sets they are equal.) `build/` and `cert/` totals equal
the builder's unified build to the byte. **None of it needs trust** (from the sources): the masks occur only as the
list argument L of `runL`, over which `chain_sound` is proved for every list; every checkpoint literal occurs only on
the right of a kernel-checked `==` whose left side is the defined function of the previous one, and in the glue as an
argument of lemmas proved for all values; the root literal is the existential witness itself. `gen/rootgen.c`,
`gen/benes.c`, `gen/pack.c`, `gen/rootcheck.py`, `gen/mkk.py` and the `Gen.lean` commands are producers only; wrong
output can only make a kernel check fail.

### 8. What the result does and does not say

- It proves the pinned **constructive** statement for the family b = 2^k, k ≥ 3, **4 ∤ k only** (`powTwoFamily`), with
  the lower bound 3b ≤ 4D, not D = b (no niceness), and with **C = 5191, exponent 3** (conj6p audit).
- **For k < 36 the program is a table of 25 stored roots** chosen by `Classical.choose` from existence facts: for
  3 ≤ k < 29 the nineteen facts of this assembly, for 29 ≤ k ≤ 35 (six exponents) the audited
  `F6X.conj6_constructive_29`. There is
  no algorithm there; the stored numbers are not computable from the proof, and the program cannot be printed from it
  (it exists as a mathematical object, given choice). This is within the letter of the pinned statement (an
  existential over finite programs; a polynomial bound cannot see finitely many bases). **For k ≥ 36** the program
  is the audited explicit program of F6R (output `F6A.root k`).
- It is checked by the Lean 4 kernel and by audits like this one, **by no human**. The roots' provenance (contributed
  rows, the C6A construction) is outside the Lean; nothing in the proofs depends on it.

## What I did NOT check

- The kernel's GMP-accelerated `Nat` operations (the standard trusted base; here on numbers up to 3,758,096,384 bits)
  and the meaning of `LEAN_NAT_MAX_SIZE` beyond the conj6k2-26 audit's probe (a refusal, not a different answer); I did
  not try a k = 27 step without it.
- `leanchecker Conj6Full.Main` replays only the assembly's own declarations; the imported modules were replayed in my
  own runs for C6K2, conj6w, conj6w2, conj6k, but **conj6a, conj6r, conj6x, conj6p and the conjectures library were
  not rebuilt or replayed by me**: their oleans were used as built, after the source-hash and up-to-date checks above
  (they were replayed in their own audits).
- The contributed files `Witness.lean`/`AtPin.lean` (k = 9, 10): rebuilt and replayed by me, their statements read and
  retyped, but their certificate method is relied on from the conj6w/conj6w2 audits and the kernel, not re-derived.
- The field calculus `Fields2.lean` and `chain_sound` (unchanged, audited in `F6K2/conj6k2/AUDIT.md`) were not re-read
  line by line; the proofs of the conj6p/F6R/F6A/F6X theorems likewise rest on their audits and the kernel.
- I recomputed D exactly only at k = 27 (the other exponents: the earlier audits).
- The prover's git histories (beyond heads) and the upstream repository's history before the pin.

## Notes and rule record

- `NOTES.md` of both packages (read last) agree with everything above, including the statements, the axioms, the
  table of nineteen exponents, the search path and the clash checks, and the root values. They still describe k = 27
  and the style-3 k = 21 as "not yet audited"; this audit covers them. conj6k2-27's `NOTES.md` says k = 27 was "not
  tried without" `LEAN_NAT_MAX_SIZE`; I did not try either.
- My own files failed first and were fixed: `EvalTests21.lean` (the one-bit `pv` corruption above, replaced), and
  `Audit27.lean` (two API names in my reachability command). The packages were not involved.
- Rule notes. Two of my commands were declined by the harness and did not run: a scratch redirect to `/dev/shm` on
  ivory inside a grep command (nothing written; the command was then run without it), and an `ls` that included the
  builder's `conj6k2-27/.lake/packages` (not retried; I never read or wrote `~/research/leanc/conj6k2-27/` or
  `~/research/leanc/conj6full/`). On ivory I ran only hashing, `diff`, `grep`, `rsync`/`scp`, `gh api` (the read-only
  upstream fetch), two short `python3 -I` runs under the prescribed wrapper (statement list comparison, root-parameter
  controls) and one unwrapped `python3 -I gen/mkk.py modules 21` query (a text listing, under a second). On eventeo
  my GMP root runs (two, ~7 min each, ~1.1 GB) ran while the (A) build was running; they are not Lean processes,
  and only one Lean process of mine ran at any time. I ran `lake build --no-build` (no build) in the conj6a/r/x/p
  directories as the brief asks. I created and at the end removed my own hold file `~/research/keep-up.f6full-audit`;
  I did not touch `~/research/xii6prime/` or `keep-up.w51`; no `pkill`/`pgrep -f/-P`; every PID I waited on was
  recorded (`logs-mine/*.pid`) and ended on its own. Nothing was pushed or sent.
- Left in place on eventeo: `~/research/leanc/audit-conj6k2-27/` (52 GiB: `build/`, `cert/`, my `audit/`), which my
  assembly build links to, and `audit-conj6full/`, `audit-conj6full-deps/`, `audit-conj6full-aux/` (together about
  11 MB). eventeo had 28 GB free at the end; the 52 GiB can be deleted when the space is needed.
