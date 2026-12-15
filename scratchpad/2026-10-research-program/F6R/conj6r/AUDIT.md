# AUDIT of `conj6r` (library `F6R`): independent rebuild and statement audit

Auditor: one Opus agent, working alone, 2026-12-15, 05:40–06:05 UTC. Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions for `conj6r`. Models: `F6A/conj6a/AUDIT.md` and `F12C/conj12c/AUDIT.md`. I did not write
this proof and changed nothing in it. I did not read `F6R/referee/` or `F6R/REFEREE.md`. Evidence is in `audit/`:
hash lists, `deps.txt`, `keyword-scan.txt`, `Audit.lean`, `Extract.lean`, `prog.txt`, `run_prog.py`, `run-*.out`,
`s0check.*` and `logs/`.

## Verdict

**Passed.**

- **Sources and build.** The mirror is byte for byte the integration head `4fa0a79`. It rebuilds on a separate
  checkout, module by module. Every exit status is 0 and no log mentions `sorry`.
- **Axioms.** `conj6constructive_from36` and every named theorem depend only on
  `[propext, Classical.choice, Quot.sound]` or a subset of it. `F6R.prog` depends on no axioms.
- **What the theorem says.** It is the pinned `Niceness.conj6constructive` token for token, with one change:
  `powTwoFamily` becomes `F6R.powTwoFamilyFrom 36` = {2ᵏ : k ≥ 36, 4 ∤ k}. Every other constant in it is the pinned
  package's own.
- **Witnesses.** The program is `F6R.prog`, a closed list of 273 instructions. The constant is C = 5190 and the
  exponent is 3.
- **Independent run.** My own interpreter of the pinned machine ran the extracted program. At k = 14, 15, 18 and 19
  the output equals my own evaluation of `F6A.root`. The cost is far below 5190·b³.
- **The pinned `conj6constructive` is NOT proved.** The theorem is the pinned statement over a smaller set of bases,
  and I compiled the proof that the pinned statement implies it. It says nothing about the members 2ᵏ of ℬ with
  k < 36.

## Part 1: rebuild

**Sources.** Three hash lists agree, over the 14 files (`NOTES.md`, `build.sh`, `AUDIT.md` and `audit/` left out):
- `audit/mirror.sha256`: the mirror `F6R/conj6r/`.
- `audit/integration-head.sha256`: `git show 4fa0a79:<file>` in `~/research/leanc/conj6r`, read only. HEAD there is
  `4fa0a793…`. The tree at that commit also holds `build.sh`, which I left out as instructed.
- `audit/eventeo-checkout.sha256`: my checkout `eventeo:~/research/leanc/audit-conj6r/`, copied by rsync from the
  mirror.

**Dependencies** (`audit/deps.txt`). I ran no `lake update` and no `cache get`, and downloaded nothing.
- **Package links.** `.lake/packages` in my checkout is a real directory of ten absolute links. Each link is the
  `readlink -f` of the matching entry of `~/research/leanc/conj6r/.lake/packages`: nine into
  `digitsum-crude/.lake/packages`, plus `niceness-conjectures` into `conj10/.lake/packages`.
- **Revisions.** Each one is at its manifest revision with a clean tree. That includes mathlib `fc4f59e5…`,
  batteries `b4b25a38…`, aesop `66ff77cf…`, Qq `ff055a2f…`, plausible `054b228c…`, LeanSearchClient `4fb58e74…`,
  importGraph `8370c640…`, proofwidgets `2f0f3520…` and Cli `50810f72…`.
- **The conjectures repository.** It is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, with a clean tree. All ten
  files of `conjectures/lean/` are sha256-identical to `2026-11-external/dan-1130/conjectures/lean/`
  (`audit/nc-{reference,eventeo}.sha256`). In particular:
  - `Statements.lean 4cea6a1a…`
  - `Basic.lean eca15a04…`
  - `Machine.lean a1657185…`
- **Path dependency `../conj6a`.** It resolves to `~/research/leanc/conj6a`, which is at HEAD `604cf0b`, the
  audited head, with a clean tree. Its eleven `.lean` sources are byte-identical to the audited mirror `F6A/conj6a/`
  (`audit/conj6a-{mirror.sha256,eventeo.txt}`).
- **F6A was not rebuilt.**
  - Before the builds, `lake build --no-build F6A.Main Mathlib NicenessConjectures.Statements` reported "All targets
    up-to-date", exit 0.
  - The aggregate target `F6A` (conj6a's root file `F6A.lean`) has no build there: `--no-build F6A` reports it
    out of date. Nothing in F6R imports it (`Spec.lean` imports `F6A.Main`), and I never asked for it.
  - In every build log the only `Built` lines are the nine `F6R*` targets. The F6A modules and his modules appear
    only as "Replayed".
  - `lakefile.toml` and `lake-manifest.json` have the same hashes after the builds as before.

**Builds** (Lean v4.36.0; `nice -n 10 timeout 580 lake build <m>`; one Lean process at a time, each in the
foreground of its own call; `logs/summary.txt`). Eventeo's load was 9–19 throughout.

| target | exit | wall s (Lean's own) | | target | exit | wall s (Lean's own) |
|---|---|---|---|---|---|---|
| `F6R.Machine` | 0 | 39 (9.8) | | `F6R.Run` | 0 | 226 (200) |
| `F6R.Prog` | 0 | 39 (9.1) | | `F6R.Main` | 0 | 30 (6.1) |
| `F6R.Width` | 0 | 36 (10) | | `F6R` | 0 | 29 (5.7) |
| `F6R.Spec` | 0 | 50 (23) | | `lake env lean Check.lean` | 0 | 7 |
| `F6R.Arith` | 0 | 48 (22) | | `lake env lean Audit.lean` | 0 (2nd attempt) | 12 |
| `F6R.Blocks` | 0 | 45 (19) | | `lake env lean Extract.lean` | 0 (2nd attempt) | 41 |

**No build log mentions `sorry`** (`grep -ic sorry`: 0 in every log). The warnings are of these kinds only:
- deprecated `if_pos`, `if_neg` and `if_true`;
- unused simp arguments, unused variable names and one unused `push_cast`;
- "imports `Mathlib` … module system" notices.

**Two of my own files failed on a first attempt.** The package was not involved in either failure.
- `Audit.lean` failed once on a `rw` in my own lemma `audit_witnesses`, because the goal was a β-redex. I fixed it
  with `show`; the first log is `logs/audit-attempt1.log`.
- My first `Extract.lean` also evaluated `F6A.root k` for k ≤ 19 by `#eval`. It was killed with exit 137 (SIGKILL)
  after 89 s. I removed that line and computed the root in my own Python instead (Part 2 (d)).

**Axioms** (`logs/audit.log`, `logs/check.log`):

| constant | axioms |
|---|---|
| `F6R.conj6constructive_from36`, `F6R.main_run`, `F6R.compile_sound`, `F6R.prog_runs`, `F6R.cost_sum`, `F6R.loop_cost`, `F6R.segOK_loop`, `F6R.ops4`, `F6R.horner_iter`, `F6A.conj6_constructive` | `[propext, Classical.choice, Quot.sound]` |
| `F6R.prog_checks`, `F6R.powTwoFamilyFrom_sub` | `[propext]` |
| `F6R.prog` | none |
| my `audit_restatement`, `audit_pinned_implies`, `audit_witnesses`, `audit_infinite` | `[propext, Classical.choice, Quot.sound]` |

## Part 2: statement audit

### (a) The theorem against the pinned statement

Lean printed both, with full names (`set_option pp.fullNames true`):

```
F6R.conj6constructive_from36 : ∃ (p : Niceness.RAM.Program) (C : ℕ) (k : ℕ),
  ∀ b ∈ F6R.powTwoFamilyFrom 36,
    Niceness.RAM.RunsWithin p [b] (↑C * ↑b ^ k) fun (t : Niceness.RAM.State) =>
      t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)

def Niceness.conj6constructive : Prop :=
∃ p C k,
  ∀ b ∈ Niceness.powTwoFamily,
    Niceness.RAM.RunsWithin p [b] (↑C * ↑b ^ k) fun t =>
      t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)
```

**Token for token.** The two are identical except `Niceness.powTwoFamily` ↦ `F6R.powTwoFamilyFrom 36`. The source
text in `Main.lean` is the text of `Statements.lean:152–155` with that one change. My own transcription
(`audit_restatement`), copied from `Statements.lean` with only the set replaced and every name written out in full,
type-checks against `F6R.conj6constructive_from36`.

**The constants are the pinned package's own.** Lean located each one with `Environment.getModuleIdxFor?`:
- `Niceness.conj6constructive` is in `NicenessConjectures.Statements`.
- `Niceness.RAM.Program`, `RAM.State`, `RAM.RunsWithin`, `RAM.RunsTo`, `RAM.step` and `RAM.initState` are in
  `NicenessConjectures.Machine`.
- `Niceness.I`, `lengthRoots`, `distinctLetters`, `word` and `powTwoFamily` are in `NicenessConjectures.Basic`.

**Nothing shadows or redefines them.**
- Every F6R module is `namespace F6R` and has `open Niceness`. No module declares anything in `Niceness`.
- There is no `notation`, `local notation`, `instance`, `export` or `_root_` in the package.
- A kernel-side scan (`Audit.lean`) lists every constant declared by an F6R module: 986 in all. The only ones
  outside `F6R.*` / `_private.F6R.*` are 13 auto-generated equation lemmas (`.eq_1`) of existing foreign
  definitions, realised when a proof unfolds them:
  - `F6A.ss`, `F6A.VV`, `F6A.mm`, `F6A.v2`, `F6A.LL`, `F6A.hh`, `F6A.DD`, `F6A.HH`, `F6A.pp`;
  - `Niceness.RAM.arith`, `RAM.step`, `RAM.bits`, `RAM.initState`.

  These are **harmless**: they are theorems that the kernel derives from the definitions, not new definitions.

**The restricted family, literally.** `F6R.powTwoFamilyFrom K := {b | ∃ k, K ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}`.
- `audit_family_def` proves by `rfl` that `powTwoFamilyFrom 36 = {b | ∃ k, 36 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}`, i.e. exactly
  {2ᵏ : k ≥ 36, 4 ∤ k}.
- The pinned family is `powTwoFamily = {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}`.
- The inclusion `powTwoFamilyFrom_sub : 3 ≤ K → powTwoFamilyFrom K ⊆ powTwoFamily` is proved, with axioms
  `[propext]`. Its proof reuses the same k and lowers the bound from K to 3.

**The relation to the pinned statement.** I compiled `audit_pinned_implies : Niceness.conj6constructive →
(the type of conj6constructive_from36)`. So the theorem is **weaker** than the pinned statement: it is the same
sentence quantified over a subset of the bases.
- **The pinned `conj6constructive` is NOT proved.** The members 2ᵏ of ℬ with k ∈ {3, 5, 6, 7, 9, …, 34, 35} (4 ∤ k)
  are not covered.
- For several of them no 3b/4 root is known at all (see the F6A audit and PROOF §8), so the clause is open even
  outside Lean.
- `Main.lean` also contains `example : conj6constructive ↔ (the same sentence over powTwoFamily) := Iff.rfl`. It only
  checks the transcription; it is not a proof of either side.

### (b) `RunsWithin` read literally, and the witnesses

**What `RunsWithin` requires** (`Machine.lean`):
`RunsWithin p input T post := ∃ t c, RunsTo p (initState input) t c ∧ post t ∧ (c : ℝ) ≤ T`.
- **Start.** `initState [b]` has pc 0, cell 0 = b and every other cell 0.
- **Halting.** `RunsTo` is inductive. Its only base case `done` needs `step p s = none`, which means the pc is past
  the end of the list or at a `halt`. A `RunsTo` derivation is therefore a finite halting run.
- **Cost.** `c` is the sum of the step costs: 1 + bit lengths of the operands and the result for arithmetic,
  1 + bits v for `const`, 1 + bits m[x] for `jz`, 1 for `jmp`. Halting itself costs nothing.
- **Bound.** The bound is a real number, `(c : ℝ) ≤ C · b^k` with C, k ∈ ℕ cast to ℝ.
- **Post-condition.** The final state must satisfy `t.mem 0 ∈ I b ∧ 3b ≤ 4·distinctLetters b (t.mem 0)`.

**How the theorem supplies each part.**
- `prog_runs k` gives `RunsTo prog (initState [2^k]) t c`, `t.mem 0 = F6A.root k` and `c ≤ K0·(2^k)³`.
- It gets the run from `compile_sound`, which turns a run of the segment list into a halting `RunsTo` ending at
  pc = `progLen segs` with the same cost, and from `main_run`.
- `F6A.conj6_constructive` (the audited package) supplies `root k ∈ I (2^k) ∧ 3·2^k ≤ 4·D`.
- The cast of the bound is `exact_mod_cast`.

**The witnesses.**
- **The program:** `F6R.prog := F6R.compile F6R.segs`, a closed term with no free variables and no hypotheses.
  - `#print axioms F6R.prog`: it depends on no axioms. So `Classical.choice` is not involved.
  - `example : F6R.prog.length = 273 := by decide +kernel` checks, and `#eval F6R.prog.length` prints `273`.
  - `#eval` printed the whole list (`audit/prog.txt`), so the term is computable. The list has 83 `add`, 15 `const`,
    22 `div`, 37 `mod`, 59 `mul`, 41 `sub`, 8 `jz` and 8 `jmp`, with no `load`, `store` or `halt`. The largest
    cell any instruction names is 65.
  - `Prog.lean` contains no `sorry`, `opaque`, `noncomputable`, `Classical`, `partial` or `axiom`. Its only
    attribute is `@[reducible]` on the 66 register numbers and on `cp`.
- **The constant:** C = `K0` = 5190 (`K0_eq : K0 = 5190 := by decide +kernel`).
  - `K0` is the sum of the 17 per-segment coefficients `kap i` (82, 22, 174, 26, 1841, 21, 92, 134, 16, 27, 13, 18,
    8, 15, 1427, 242, 1015; sum 5173), plus 17.
  - `cost_sum` bounds `Σ (kap i·(2^k·k·2^k) + 1)` by `5190·(2^k)³`, using `k ≤ 2^k`.
- **The exponent:** 3.

My compiled `audit_witnesses` states the theorem with these explicit witnesses: `∀ b ∈ powTwoFamilyFrom 36,
RunsWithin F6R.prog [b] (5190 * b^3) post`. It checks, with axioms `[propext, Classical.choice, Quot.sound]`.

### (c) Vacuity

- **The family is nonempty and infinite.** `2^37`, `2^38` and `2^39` are members, and `2^36` is not; each is checked
  in `Audit.lean`. `audit_infinite : (powTwoFamilyFrom 36).Infinite` is proved, with witnesses 2^(4n+37).
- **The theorem has no hypotheses.** It is a closed existential, so nothing in it is proved from a contradictory
  assumption.
- **`main_run` and `prog_runs` take exactly `36 ≤ k` and `¬ 4 ∣ k`, and nothing else.** The same is true of the
  segment theorems `seg0…seg16`, `ops4` and `horner_iter`. `cost_sum` needs only `1 ≤ k`.
- **The post-condition is not trivially true.** Below, the program's outputs lie in I_b with D far below 3b/4.
- **The cost bound is not degenerate.** C = 5190 and the exponent 3 are fixed numbers, not quantities chosen
  per base.

### (d) Independent run of the program

**Method.**
- I extracted the instruction list from `F6R.prog` by `#eval` in my own `Extract.lean` (not part of any proof), as
  `audit/prog.txt`. Nothing was transcribed by hand.
- I wrote my own interpreter `audit/run_prog.py`, which follows `Machine.lean` literally:
  - truncated subtraction, x/0 = 0, x % 0 = x;
  - the cost of each instruction as defined there, `bits = bit_length`;
  - halting when the pc leaves the list.
- In the same file I wrote my own transcription of `F6A.root` from `F6A/conj6a/F6A/Defs.lean`:
  - Int `/` and `%` taken as Euclidean (p > 0);
  - `cstar` as `min(2^k, ⌊2^(k·t)^{1/5}⌋)`, which equals `Nat.findGreatest` here because the predicate is downward
    closed;
  - the root by Horner.

  It reproduces the Lean values recorded in the F6A audit: root 5 = 2015363186, root 6 = 54911345421414907772929,
  and root 7 in full.
- The check of the post-condition follows `Basic.lean`: n < b^((b−2)/5+1), and len(n²) + len(n³) = b with
  `Nat.digits` base 2ᵏ. D is the number of distinct digits of n² and n³.
- **Where it ran.** On eventeo, one niced foreground process per call, about 2.5 CPU-minutes in all
  (`audit/run-{small,mid,21}.out`).

| k | k mod 4 | s | output = root k | in I_b | D/b | 4D ≥ 3b | cost | 5190·b³ |
|---|---|---|---|---|---|---|---|---|
| 14 | 2 | 13 | **yes** (≡ 956918827 mod 10⁹+7, = F6A audit's Lean value) | yes | 0.236 | no | 1.51·10⁸ | 2.3·10¹⁶ |
| 15 | 3 | 35 | **yes** (808459940, = Lean) | yes | 0.374 | no | 6.50·10⁸ | 1.8·10¹⁷ |
| 18 | 2 | 218 | **yes** (704632316, = Lean) | yes | 0.258 | no | 4.96·10¹⁰ | 9.3·10¹⁹ |
| 19 | 3 | 573 | **yes** (666547007, = Lean) | yes | 0.402 | no | 2.10·10¹¹ | 7.5·10²⁰ |
| 13 | 1 | 0 | no | yes | 0.011 | no | 3.50·10⁷ | 2.9·10¹⁵ |
| 17 | 1 | 0 | no | yes | 0.0007 | no | 1.17·10¹⁰ | 1.2·10¹⁹ |
| 21 | 1 | 0 | no | yes | 0.00004 | no | 3.69·10¹² | 4.8·10²² |
| 3, 5, 6, 7, 9, 10, 11 | – | 0 | no | k ≥ 7 only | ≤ 0.69 | no | ≤ 1.9·10⁶ | – |

**Reading the table.**
- **Halting.** Every run halts by leaving the list at pc = 273.
- **The root.** At every exponent where the root has more than one middle term (s ≥ 1), the output equals my
  independently computed `F6A.root k`, and equals the residues Lean computed in the F6A audit.
- **Where it differs, the reason is s = 0.** At every k where s = 0 (all k ≤ 13 and k = 17, 21: for k ≡ 1 (mod 4)
  below 25, F = 0), the program evaluates a two-term Horner sum, not the root. `audit/s0check.out` confirms this:
  - The first Horner block sets S = h + pT₀. The middle loop runs s − 1 = 0 times (truncated subtraction). The last
    block then adds the T_s term again.
  - So the output is head + (b^E−1)/p + (h+pT₀)·b^m + (z+pT_last), exactly; I checked this at all nine s = 0 exponents.
  - This is consistent with `root_eq_hsum` needing `1 ≤ ss k`. In the F6A package, `Side.s2 : 2 ≤ ss k` holds for
    every admissible k ≥ 36, so it is irrelevant to the theorem.
  - The requested k ≡ 1 (mod 4) exponents (13, 17, and 21 as well) therefore test only the machine run and the cost,
    not the root.
- **Admissible k with s ≥ 1.** The smallest k ≡ 1 (mod 4) with s ≥ 1 is 25, which is too large to run here. k = 22
  and 23 would take more than ten minutes per call on this interpreter.
- **The 3/4 property.** 4D ≥ 3b fails at every exponent I ran; D/b is at most 0.40. This does not contradict the
  theorem, which claims 4D ≥ 3b only for k ≥ 36. Below 27 the written proof expects no 3/4 root from this
  construction (PROOF §8). Membership in I_b held at every k ≥ 7 that I ran.
- **Cost.** The cost is at most 3.81·b³, at k = 3. For k ≥ 9 it is below 10⁻³·b³; the measured cost grows like
  k·b² (k = 19: 2.1·10¹¹ against b³ = 1.4·10¹⁷). So C = 5190 is generous, as the per-segment bound
  kap·(2^k·k·2^k) suggests.

### (e) Keyword scan (`audit/keyword-scan.txt`; every `.lean` file of the package, `F6R.lean` and `Check.lean`)

**No occurrence of:** `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`,
`partial`, `noncomputable`, `Classical`, `instance`, `notation`, `syntax`, `elab`, `export`, `_root_`, `attribute`,
`scoped`, `set_option`. The only option is `autoImplicit = false` in `lakefile.toml`, which is stricter than the
default.

**Hits, each harmless:**
- `@[reducible] def` in `Prog.lean:16–92`: the register numbers `R.*` (cells 0–66) and `cp d x := add d x R.zero`.
  They are constants of the program text; nothing in a statement depends on how they reduce.
- `local macro "re_mem" : tactic` in `Run.lean:292`. It expands to a `simp [re_L8, …, facts, fBasic, fConsts]` call
  used inside proofs of membership in a fact list. It is a tactic abbreviation local to the file and changes no
  symbol.
- `private def re_P0…re_P8`, `re_L1…re_L9` and `private theorem re_*` in `Run.lean`, and `private theorem ra_*` in
  `Width.lean` and `Spec.lean`. These are proof bookkeeping for the `bParams` block and the width lemmas. `re_split`
  proves by `decide +kernel` that `bParams` is exactly their concatenation.
- `by decide` (without `+kernel`) on small inequalities between register numbers, e.g. `R.i ≠ R.c1`.

**Every `decide +kernel`** (44 in the package, 42 in `Run.lean` and 2 in `Spec.lean`, plus one in `Check.lean`; each decides a closed Boolean or a numeral
equation, evaluated by the kernel):
- `Spec.lean:111` `prog_checks : progChecks = true`. These are the syntactic side conditions of the width analysis
  for all 17 segments:
  - every destination is below `R.top` = 66;
  - for loops: the width map is stable under the body outside the accumulators, each accumulator gets one unit, and
    the map does not shrink outside the accumulators.
- `Spec.lean:113` `wAt_length : ∀ i ≤ 17, (wAt i).length = 66`.
- `Run.lean:946` `K0_eq : K0 = 5190`, and `Run.lean:949–965` `kap_i = …` for i = 0…16. These evaluate the
  coefficients of the cost bound from the program text and the width maps.
- `Run.lean:212` `re_split`: `bParams` is the concatenation of its nine sub-blocks.
- `Run.lean:83, 99, 146, 240, 265, 298, 316, 332, 354, 383, 413, 434, 479, 498, 526, 542, 566, 580, 606, 621, 649,
  668, 778` (23 sites). These are the closed frame side conditions of `holds_frame'` and `rc_holds_keep`: "no cell of
  this fact list is written by this block" / "lies in this exclusion list", as `List.all … = true` over concrete
  cell numbers.
- `Check.lean:11` `prog.length = 273`.

## What I could not check

- **The root at large admissible exponents.** I could not run the program at any admissible k with s ≥ 1 other than
  14, 15, 18 and 19. k = 22 and 23 are beyond ten minutes per call, and the smallest k ≡ 1 (mod 4) with s ≥ 1 is 25.
  At k = 13, 17 and 21 the root is not what the program computes (s = 0, above), so those runs test only the machine
  run and the cost.
- **No run at k ≥ 36, where the theorem applies.** For that range the kernel and the axiom lists are the evidence.
- **The proofs themselves.** I did not read the 2,800 lines of proof line by line. I read in full the statements,
  `Machine.lean`, `Prog.lean`, `Main.lean`, the definitions in `Spec.lean`, and the `main_run`/`cost_sum` part of
  `Run.lean`.
- **My own Lean evaluation of the root.** My `#eval F6A.root k` for k ≤ 19 was killed (exit 137). The comparison with
  Lean's values therefore uses the residues recorded in the F6A audit, together with my own Python root.

Nothing of mine is left running on ivory or eventeo (checked with `ps` at the end). The hold files and everything
else under `~/research` are untouched apart from my checkout `~/research/leanc/audit-conj6r/`.
