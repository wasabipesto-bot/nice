ACCEPTED WITH RESERVATIONS: `Niceness.Audit.Corollaries.every_large_base_pp` AND `…many_nice_pp` COMPILE FROM COMMIT 46f45a7 (TREE cabdff51) BUILT AFRESH ON MATHLIB ALONE WITH LEAN 4.36.0 AND MATHLIB fc4f59e5 (498 MODULES, 0 FAILURES), AXIOMS [propext, Classical.choice, Quot.sound], TYPES CLOSED OVER UNCHANGED DEFINITIONS AND `ppFamily` ONLY; THE OLD `every_large_base`, `many_nice`, `eventual_bounds`, `finite_bounds`, `conjecture_one` PRINT WORD FOR WORD AS BEFORE; SECOND KERNEL (nanoda): "Checked 60072 declarations with no errors"

# N5 audit: independent audit of the Lean port of the outside conjecture-1 package to prime-power bases (commit 46f45a7)

Written 2026-12-26 by one agent of this program, working alone (`Z12/BRIEF-N5-AUDIT.md`); it took no part in the
port. Labels as in `Z12/AUDIT-LEAN.md`: **[verified]** = checked by me, with how; **[read]** = read only;
**[observed]** = seen in somebody else's record; **[claim]** = the builders' claim, unchecked; **[judgement]**.
Evidence: `Z12/audit-n5/` (scripts, check files, outputs) and `Z12/audit-n5/eventeo-logs/` (logs); on eventeo
`~/research/nice1-port-audit/` (sources, build) and `~/research/nice1-port-audit-cmp/` (checks, export, nanoda).
All times from `date -u`.

## State and next step

- **State (2026-12-26T17:06:43Z): the audit is finished.** Build driver PID 1986: started 14:59:30Z,
  `ALL-DONE 2026-12-26T15:53:41Z failures 0`. Second-kernel driver PID 16373: started 17:02:39Z, `ALL-DONE
  17:04:28Z`. Nothing of mine runs on ivory or eventeo (`ps` at 17:06:36Z); hold file `~/research/keep-up.n5audit`
  removed; `off_if_idle.sh` ran and powered eventeo off at 17:06:43Z.
- Left on eventeo: `~/research/nice1-port-audit/` (328 MB: sources, build, the diff) and
  `~/research/nice1-port-audit-cmp/` (504 MB, nearly all the export `n5.ndjson`); both can be deleted at any time.
- No next step is required by the brief.

## The theorem in one sentence

There is a threshold B such that every base b ≥ B that is a power P^a of a prime P ∉ {3, 5}, with b ≢ 3 (mod 4) and
b ≢ 1 (mod 5), has a nice number (an n whose square and cube together use each digit of base b exactly once), and
indeed at least 11/25 of the main term M(b) = |A_b|·(b−1)·b!/b^b many of them.

## Reservations

1. **The threshold is not a number [read].** Neither statement names B. The proof's B is `max D 512`
   (`Corollaries.lean` line 149), D from `many_nice_pp`, whose chain still runs through `Low.eventual_exterior`,
   whose witness is `max (2^120000) (5*K)` (`LowComplete.lean` line 192; K not traced). So B ≥ 2^120000,
   as in the audited package, and nothing follows for any base one can compute with.
2. **Which bases [verified for the examples, read for the rest].** `ppFamily` = {P^a : P prime, P ≠ 3, P ≠ 5, a ≥ 1,
   b mod 4 ≠ 3, b mod 5 ≠ 1, b ≥ 8}. Out: every base that is not a prime power (e.g. 10, 12, 14, 18, 20); every base
   ≡ 3 (mod 4) or ≡ 1 (mod 5); b < 8; all powers of 3 and of 5. Its powers of 2 are exactly `powTwoFamily`
   (2^a with a ≥ 3, 4 ∤ a).
3. **Admissible prime powers not covered [judgement, by residues].** Among prime powers b ≥ 8 with b mod 4 ≠ 3 and
   b mod 5 ≠ 1, the excluded ones are exactly: the powers 3^a with a ≡ 2 (mod 4) (9, 729, 59049, …; odd a gives
   3 mod 4, a ≡ 0 mod 4 gives 1 mod 5), and every 5^a with a ≥ 2 (25, 125, …; always 1 mod 4 and 0 mod 5).
4. **Existence only.** No n is constructed or bounded; the count is a lower bound in terms of M(b), with no explicit
   value of M at any base.
5. **Two old intermediate theorems print the same but now unfold through a changed definition [verified].**
   `eventual_bounds` and `Joint.finite_bounds` print identically (check B), but the closure of their types contains
   `Joint.fractions`, whose denominator condition changed from "odd" to "coprime to b". Both theorems are restricted
   to `powTwoFamily`, where the two conditions define the same set [read]; so their meaning is unchanged, but not by
   identity of definitions. The headline theorems `every_large_base`, `many_nice`, `conjecture_one` have type
   closures with no changed constant.
6. **Checked by machine only**, as in the earlier audit: the 2,227 added proof lines were not read; Mathlib's compiled
   files were taken as built (the earlier audit's `leanpath.txt`, not rebuilt).

## Setup **[verified]** (`audit-n5/setup.txt`)

- `~/research/nice1-port/tree`: commit `46f45a7a12893a9d676eae803bc1b9b8b72ad611`, tree
  `cabdff51159fcf837bf2a5af514f06a1e628194a`, `git status --porcelain` empty, `git remote -v` empty, no `remote.*`
  configuration.
- Sources: `git archive 46f45a7` (tar sha256 `1fb9a0a2…2b738`) unpacked to `~/research/nice1-port-audit/src`, made
  read-only: 498 `.lean` files, the same module set as the audited tree. Per-file sha256 list written before the build
  (`eventeo-logs/src-sha256.txt`); a re-hash after the build is identical for all 498.
- Order: `audit-n5/order.py` (ours), from the `import` lines alone (no foreign import, no cycle).
- Driver `audit-n5/build-n5.sh` (ours, modelled on the earlier `build-nice1.sh`/`batch.sh`): one compile at a time,
  each under `flock ~/research/pr-lean.lock`, `nice -n 10`, 12 GiB systemd cap without swap, `timeout 7200`,
  `lean -o`; Lean 4.36.0 (611c117b). `LEAN_PATH` = the nine Mathlib package directories of the earlier audit's
  `leanpath.txt`, the toolchain's `lib/lean`, and my `build/` only (entries naming `nice1-audit` or `nice1-port`: 0).
  No lake command.

## A. The fresh build **[verified]** (`eventeo-logs/build.log`, `END`)

- Started 2026-12-26T14:59:30Z (PID 1986), `ALL-DONE 2026-12-26T15:53:41Z failures 0`: 54 min wall, 3,238 s of
  compile time; `AuxNice3` 184 s, `AssembleCut` 98 s, `LowHead` 78 s; peak memory 7.20 GiB.
- 498 module lines, each module once, in `order.txt`'s order; **every exit code 0**.
- **"declaration uses 'sorry'": 0 logs.** The word "error" occurs twice, both inside declaration names in
  `depends on axioms` lines (`projection_error`, `conj1_of_uniform_relative_error`).
- 19 warning lines in 13 modules, all linter remarks (unused section variables 7, unreferenced variables 3 plus 3
  follow-up lines, `<;>` 4, unused simp arguments 2).
- All 222 `depends on axioms` lines list exactly `[propext, Classical.choice, Quot.sound]`; none says "does not
  depend on any axioms".
- 498 `.olean` files in `build/`; none of the 498 module names exists as a compiled file in any `LEAN_PATH`
  library directory, so every module was compiled here.

## B. The statements **[verified]**

Check files (ours): `audit-n5/AuditN5.lean` (fresh build), `audit-n5/StmtN5.lean` (both builds),
`audit-n5/ClosureN5.lean` (both builds), `audit-n5/compare_closure.py`; driver `audit-n5/lean-check.sh` (lock,
nice 10, 12 GiB, 560 s). Logs in `eventeo-logs/`.

- **The two new theorems** (`AuditN5.log`; written out as `example`s with the brief's types, which compile):
  - `Niceness.Audit.Corollaries.every_large_base_pp : ∃ B, ∀ b ∈ ppFamily, B ≤ b → ∃ n, Nice b n`
  - `Niceness.Audit.Corollaries.many_nice_pp : ∃ B, ∀ b ∈ ppFamily, B ≤ b → 11 * Audit.mainTerm b ≤ 25 *
    ↑(niceList b).length`
  - also as an `example` in the digit form `(Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b)`.
  - Axioms of both, and of `Niceness.Audit.Joint.powTwo_mem_pp`: `[propext, Classical.choice, Quot.sound]`.
- **`ppFamily`** (`Joint.lean` line 132, `#print`): `{b | ∃ P a, Nat.Prime P ∧ P ≠ 3 ∧ P ≠ 5 ∧ 1 ≤ a ∧ b = P ^ a ∧
  b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}`; an `example` proves membership equivalent to the brief's text by `Iff.rfl`.
- **`powTwo_mem_pp`**: `∀ {b : ℕ}, b ∈ powTwoFamily → b ∈ ppFamily`; `example : powTwoFamily ⊆ ppFamily` compiles.
- **Membership, without `native_decide`** (all compile): 8, 13, 17, 32, 169 ∈ `ppFamily` (explicit witnesses,
  `decide`/`norm_num`); 7, 27 ∉ (mod 4), 11, 16 ∉ (mod 5), 9, 25 ∉ (the only prime dividing them is 3 or 5; own
  lemma `n5_prime_of_pow`).
- **The old five, against the audited build** (`StmtN5-audited.log` vs `StmtN5-fresh.log`, `diff` apart from the
  timing line: **identical**): `#check` of `every_large_base`, `many_nice`, `eventual_bounds`, `Joint.finite_bounds`,
  `conjecture_one`; `#print` of `conj1`, `powTwoFamily`, `Nice`, `Pandigital`, `niceList`, `mainTerm`; axioms of all
  five `[propext, Classical.choice, Quot.sound]` in both. These agree with §§2 and 7 of `AUDIT-LEAN.md`.
- **Pinned statement files**: `NicenessConjectures/{Basic,Lemmas,Machine,Statements}.lean` have the same sha256 in
  my sources and in the audited sources (`7070df0c…`, `a7670b22…`, `a1657185…`, `4cea6a1a…`).
- **Closure of the TYPES** (`ClosureN5.lean`: from the constants of the type, transitively through types, through
  the values of definitions, constructors and recursors, not through proofs; then each project constant's hash of
  level parameters, type and value compared with the constant of the same name in the audited build;
  `compare.out`):

| root | project constants in the type closure | unchanged | new or changed |
| --- | --- | --- | --- |
| `every_large_base_pp` | 4 | 3 | `ppFamily` (new) |
| `many_nice_pp` | 18 | 17 | `ppFamily` (new) |
| `every_large_base` | 4 | 4 | none |
| `many_nice` | 18 | 18 | none |
| `conjecture_one` | 19 | 19 | none |
| `eventual_bounds` | 64 | 63 | `Joint.fractions` (changed; reservation 5) |
| `Joint.finite_bounds` | 72 | 71 | `Joint.fractions` (changed; reservation 5) |

  The unchanged ones are the statement-file definitions (`Nice`, `Pandigital`, `word`, `niceList`, `I`, `A`,
  `sieveRoots`, `lengthRoots`, `rootBound`, `len`, `DigitSumOK` and their decidability instances) and `mainTerm`.

## C. Escape hatches **[verified]** (`audit-n5/scan_n5.py`, `audit-n5/scan-n5.out`)

Keywords as in the brief, scanned in the audited tree, the fresh tree, and the diff's added lines; split into
code and comment.

| keyword | where | audited tree | fresh tree |
| --- | --- | --- | --- |
| sorry / admit / axiom / partial | comment | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 |
| set_option | code | 206 | 207 |
| every other keyword | anywhere | 0 | 0 |

- **The only added or changed occurrence:** `LowBand.lean` line 434, `set_option exponentiation.threshold 512 in`,
  scoped to theorem `span_bounds`. It raises a limit on evaluating literal powers during elaboration; it cannot make
  a false statement provable. Matches the claim (leg 11). No occurrence was removed.
- Compile logs: 0 "declaration uses 'sorry'" (§A).

## D. What the patch changes in definitions **[verified]** (`audit-n5/defs_n5.py`, `audit-n5/defs-n5.out`)

Blocks of every `def`, `abbrev`, `structure`, `class`, `instance`, `inductive`, `notation`, `macro`, `opaque`,
`axiom`, `syntax`, `elab`, `macro_rules`, compared by qualified name; cross-checked with a grep of declaration
headers on the diff's ± lines. **29 changed, 5 added, 0 removed; no class, instance, inductive, notation, macro,
syntax, opaque or axiom added, removed or changed.** Closure status from check B: **only `ppFamily` is in the closure
of a new theorem's type; `Joint.fractions` is in the type closure of the old `eventual_bounds` and `finite_bounds`;
the other 32 are in proofs only.**

**Added (5).** `Niceness.ppFamily` (`Joint.lean` 132; the family; in both new types). `C3.rootBlock`
(`LowBand.lean` 41): the largest i ≤ b^h with (2bi)^6 ≤ b^h. `C3.PPScale` (`LowArithmetic.lean` 487): a Prop bundle
(p prime, p ≠ 2, 1 ≤ j, 3j ≤ a+2, 3j ≤ a+1 if p = 3). `C3.ppClean` (`LowArithmetic.lean` 718): x regular for q and its
bottom digits distinct and outside F. `UpperSlope.PScale` (`UpperSlopePowers.lean` 12): "n is a power of p". The
brief's summary names only `rootBlock`; the other three are in the builders' log (legs 11–12).

**Changed: family replaced (16).** "∀ b ∈ powTwoFamily" → "∀ b ∈ ppFamily", nothing else: `Circle.ActualFar`,
`ActualMany`, `CommonEstimate`, `FarEstimate`, `ManyEstimates`, `MaskEstimates`, `SparseEstimate`,
`Many.LocalizedStep`, `Next`, `Prior`, `Top`, `Transition`, `Audit.Remaining`, `SparseWork.BridgeInput` (Prop-valued
estimate statements), and `SparseWork.pack`, which also takes `b ≤ 2^s` in place of `b = 2^s`.

**Changed: split by target (3).** `Joint.Discrepancy`, `Joint.Mixing`, `Joint.FixedError`: family replaced, and the
quantifier over targets t gains the guard "t = none ∨ Even b", as claimed.

**Changed: other generalisations (10).** `Joint.fractions`: denominator "odd" → "coprime to b".
`UpperSlope.Dyadic`: "∃ j, n = 2^j" → `PScale 2 n`. `C3.mixCost`: new first parameter p, the term 2/2^a → 2/p^a.
Structure fields: `Mid.BaseAG.dy`, `Mid.BoxAC.powers`, `UpperSlope.Retained.dyadic` ("a power of 2" → "a power of
some prime"); `Mid.DataAH` (new parameter p₀, new field `prime`, `dw`/`dl` powers of p₀). `Circle.compress`, `mix`,
`net`, `allNet`: index `I × J` → dependent sum `Σ i, J i`, weight `card (J i)` in `compress`.

## E. Second kernel **[verified]** (`audit-n5/run-cmp-n5.sh`, logs `eventeo-logs/{cmp,export,nanoda}.log`)

- Tools read-only from `~/research/cmp/` (lean4export cd26dd8c, nanoda_lib 0.4.33 at 7aa17cf6); nothing installed.
- **Export** from the FRESH build, module `Corollaries`, roots `every_large_base_pp`, `many_nice_pp`,
  `every_large_base`, `many_nice`, `conjecture_one`, Mathlib and core included: 525,429,185 bytes, 9,909,485 lines,
  sha256 `e9e394b2a99b5d8ac1b354ab6a61192ff7b1317f4a8007320a0d171398985f62`; 48 s under the lock, peak 6.8 GiB
  (cap 11 GiB).
- **nanoda**, permitted axioms exactly {propext, Classical.choice, Quot.sound}, any other a hard error:
  **"Checked 60072 declarations with no errors"**, exit 0, 59 s, peak 0.6 GiB. Admitted axioms: the three only.
- Printed: the five theorems with the types of check B (in fully explicit form), `conj1` (the pinned inequality),
  `ppFamily` (the same eight conjuncts), `powTwoFamily`, `Nice`, `Pandigital`.

## F. The theorem in words and its limits **[read, judgement]**

The sentence and the limits are at the top (reservations 1 to 4). In addition: the old `every_large_base` is now
proved from `every_large_base_pp` through `powTwo_mem_pp` (its own B becomes `max D 512` instead of `max D 2^7`,
which does not change the statement). `SievePos.A_pos_pp` (positivity of |A_b| for b ∈ `ppFamily`, b ≥ 512) is new
in the author's corollary file `SievePos.lean`, which the patch changes; the old `A_pos` remains.

## G. The patch on ivory is the diff **[verified]** (`audit-n5/norm_patch.py`)

- On eventeo `diff -ruN -x .git nice1-audit/tree nice1-port-audit/src`: 374,192 bytes. The builders'
  `port-after-leg14.patch`: 373,042 bytes, sha256 `3a06a5c2…a095935` (the difference is path names and timestamps).
- After normalising path prefixes and dropping timestamps: both **115 files, 2,227 added and 1,087 removed lines,
  normalised sha256 `4aa08940e2015508842605072169a6355dff5df0c273d045dcb228a40265b91c`: identical.**

## Not covered

- The proofs were not read; Mathlib was not rebuilt; `leanchecker --fresh` was not run.
- The 60,072 nanoda declarations were not itemised against my closure counts.
- Reservation 5's equivalence ("odd" = "coprime to 2^k") was read, not proved in Lean.

## Rule notes

- No subagents. Nothing written under `/tmp` or `/dev/shm` on ivory; no Lean or lake on ivory; on ivory only short
  Python text scripts, niced and capped, load read first.
- On eventeo I wrote only in `~/research/nice1-port-audit/`, `~/research/nice1-port-audit-cmp/` and the hold file
  (now removed). `~/research/nice1-port/` was read (`git archive`, `log`, `status`, `remote`, `config`, greps).
  `~/research/nice1-audit/` was read only: its `leanpath.txt` and `tools/wrap.py` were copied, and its `build/` was on
  `LEAN_PATH` for the two comparison compiles of `StmtN5.lean` and `ClosureN5.lean` (no `-o`; output only in my
  directory), never for the fresh build.
- My Lean processes after the build held the lock for about 80 s (export 48 s, five check compiles of 5 to 8 s).
- One failed call: the first closure compile was given a relative log path and did not start (no Lean ran).
- No source text, hunk or proof excerpt of the package is under the program directory.
