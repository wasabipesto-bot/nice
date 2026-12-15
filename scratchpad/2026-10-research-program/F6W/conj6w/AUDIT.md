# AUDIT of `conj6w` (library `F6W`): independent rebuild and statement audit

Auditor: one Opus agent, alone, 2026-12-15 (about 02:55–03:02 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions for `conj6w`. I did not write this package and changed nothing in it. Evidence: `audit/`.

## Verdict

**Passed.** The mirror rebuilds on a separate checkout, file by file, every exit status 0, no `sorry` anywhere.
`F6W.witness_3`, `witness_5`, `witness_6`, `witness_7`, `witness_13` (and the `Check.lean` ascriptions) each depend
on exactly `[propext, Classical.choice, Quot.sound]`. Read through the pinned definitions, each says: *at base
b = 2^k there is a root n of the square-and-cube length problem whose square and cube together use at least 3b/4
distinct digits.* My own exact Python reproduces each root, its membership in I_b and its D (6, 26, 49, 97, 6152).
The contributed files are byte-identical to the originals. The package proves five existence statements at five
bases; it does **not** prove `Niceness.conj6constructive`.

## Part 1: rebuild

**Sources** (`audit/mirror.sha256`). My checkout `eventeo:~/research/leanc/audit-conj6w/` was made by rsync from
the mirror (without `NOTES.md`); after the builds its sources still hash equal to the mirror's ("CHECKOUT=MIRROR").
I never read or touched `~/research/leanc/conj6w/`.

**Contributor files** (`audit/contrib.sha256`). `src/Witness.lean` = `~/projects/niceness-conjectures/contrib/lumen/c6-perturb/Witness.lean`
(sha256 `e43e17e3…`), `src/AtPin.lean` = `…/AtPin.lean` (`2cb3a1c1…`); both equal the hashes recorded in
`contrib-checks/pr11/CHECK.md`. That contrib directory's last commit is `277a157` (2026-12-14 22:51 UTC), clean.

**Dependencies** (`audit/eventeo-setup.txt`). Nothing downloaded; no `lake update`, no `cache get`, no dependency
build. `.lake/packages` is a real directory of ten absolute links, each the `readlink -f` of the matching link in
`~/research/pr9-11-review/.lake/packages` (they resolve into `leanc/digitsum-crude/.lake/packages/*`, and
`niceness-conjectures` into `leanc/conj10/.lake/packages/`; `NOTES.md` says `conj5f`, which is where the
pr9-11-review links point before resolution). Every clone is at the revision in `lake-manifest.json`, clean tree
(mathlib `fc4f59e5…`, batteries, aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets, Cli).
`niceness-conjectures` is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean, and its `conjectures/lean/` is
sha256-identical, file for file, to `2026-11-external/dan-1130/conjectures/lean/` (`audit/nc-reference.sha256` =
`audit/nc-eventeo.sha256`; `Basic.lean eca15a04…`, `Statements.lean 4cea6a1a…`).
`lake build --no-build NicenessConjectures.Basic` and the four Mathlib modules `Witness` imports: "All targets
up-to-date (18251 jobs)", exit 0 (`audit/logs/nobuild-deps.log`).

**Builds** (Lean v4.36.0; `audit/build-helper.sh` = the mirror's `build.sh` with the directory changed to my
checkout: `lake env` + `LEAN_PATH` extended by `build/`, `nice -n 10 timeout 540 lean -o …`; one Lean process at
a time, each in the foreground; eventeo at load ≈ 11 from other jobs; logs `audit/logs/<m>.log`, `summary.txt`):

| file | exit | s | | file | exit | s |
|---|---|---|---|---|---|---|
| `Witness` | 0 | 24 | | `F6W7` | 0 | 14 |
| `AtPin` | 0 | 23 | | `F6W13` | 0 | 30 |
| `F6W3` | 0 | 20 | | `Check` | 0 | 17 |
| `F6W5` | 0 | 20 | | `Audit` (mine) | 0 | 17 |
| `F6W6` | 0 | 15 | | | | |

No log mentions `sorry`. The only warning (twice) is the module-system notice on the pinned `Basic.lean`.

**Axioms.** `[propext, Classical.choice, Quot.sound]` for: `F6W.diverse{3,5,6,7,13}`, `F6W.witness_{3,5,6,7,13}`
(in their own files and again in my `Audit.lean`), the five `Check.lean` theorems, and the contributor's
`witness9`, `witness10`, `second_witness9`, `lower11`, `output512`, `output1024`, `extra512`, `partial2048`.

**Keyword scan** (`audit/keyword-hits.txt`; whole-word grep over the seven `.lean` files for `sorry admit axiom
native_decide unsafe implemented_by extern opaque partial instance notation macro syntax elab set_option local
scoped attribute @[ #eval run_cmd initialize IO ofReduceBool Classical _root_ export decide noncomputable private`):
- none of `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `instance`,
  `notation`/`macro`/`syntax`/`elab`, `local`, `scoped`, `attribute`, `@[…]`, `#eval`, `run_cmd`, `initialize`,
  `IO`, `ofReduceBool`, `noncomputable`, `private`. (`partial` occurs only inside the theorem name `partial2048`;
  `axioms` only in `#print axioms` commands, which only print.)
- `set_option`: `maxRecDepth 20000`, `maxHeartbeats 0`, `exponentiation.threshold 10000` in each `F6W<k>.lean`;
  `maxRecDepth 5000`, `maxHeartbeats 3000000`, `exponentiation.threshold 2048` in `Witness`/`AtPin`. **Harmless**:
  elaborator resource limits (and the threshold above which the elaborator declines to evaluate `^`); none
  weakens what the kernel checks. `maxHeartbeats 0` only means no elaboration timeout.
- `decide +kernel`: the concrete checks (one per `F6W<k>`, six in `Witness`), plus `by decide : 2 ≤ 2048`. The
  only other tactics on numbers are `norm_num` for `2^k = b`.

**How the concrete checks are discharged.** `certify` (proved generally, by induction lemmas `expand_eq` and
`tally_correct`) reduces `diverse b n D` to six closed goals: `2 ≤ b`, `n < b^((b−2)/5+1)`, `n² < b^j`, `n³ < b^k`,
the sum of the lengths of `expand b j (n²)` and `expand b k (n³)` being b, `tally (…) 0 0 = D`, and `3b ≤ 4D`.
`decide +kernel` proves each by building `of_decide_eq_true (Eq.refl true)` for the goal's `Decidable` instance
and having the **kernel** reduce the decision procedure to `true` (with GMP-accelerated `Nat` arithmetic), skipping
the elaborator's own evaluation. It is checked by the kernel like any other term and adds no axiom (unlike
`native_decide`, which trusts compiled code through `Lean.ofReduceBool`; that axiom is absent from every printout).
Note: the pinned `Checks.lean` proves the b = 8 and b = 32 cases with `native_decide`; this package re-proves them
without it.

## Part 2: statement audit

### The statements, as printed by Lean (`audit/logs/Audit.log`)

```
F6W.witness_k : ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n     (k = 3, 5, 6, 7, 13)
```

My `Audit.lean` also retypes each statement as an `example` against the pinned names and closes it with the
package's theorem; all five type-check. They are exactly the output predicate of `Niceness.conj6constructive`
instantiated at b = 2^k, under an existential.

### The definitions, literally (pinned `Basic.lean`, printed by Lean)

- `I b = lengthRoots b 2 3 = (Finset.range (b ^ rootBound b 2 3)).filter (fun n => len b (n^2) + len b (n^3) = b)`,
  `rootBound b 2 3 = (b − 2)/5 + 1` (ℕ: truncated subtraction and floor division; for b ≥ 8 neither degenerates),
  `len b x = (Nat.digits b x).length` (number of base-b digits, 0 for x = 0).
  So **n ∈ I_b ⇔ 0 ≤ n < b^(⌊(b−2)/5⌋+1) and n² and n³ have b base-b digits in total.** n = 0 is excluded
  automatically (0 + 0 ≠ b).
- `distinctLetters b n = (Nat.digits b (n^2) ++ Nat.digits b (n^3)).toFinset.card`: **the number of distinct digit
  values occurring in n² and n³ together** (no leading zeros, since `Nat.digits` has none).
- So `witness_k` says: **there is n with n < b^(⌊(b−2)/5⌋+1), ℓ_b(n²) + ℓ_b(n³) = b, and at least 3b/4 of the b
  digit values 0…b−1 appear among the digits of n² and n³ (4·D ≥ 3·b), at b = 2^k.**
- Non-vacuity: the existential is witnessed by a concrete root (below), not a degenerate value; I_b is non-empty
  at these bases; 4D ≥ 3b is a real constraint (D ≤ b always; a nice number would have D = b).
- All five bases are in `powTwoFamily = {2^k : k ≥ 3, 4 ∤ k}` (3, 5, 6, 7, 13; two checked in `Audit.lean`).

### The roots, recomputed (`audit/roots.py`, `audit/roots.out`; exact Python integers on ivory, 1 s)

I evaluated each Lean numeral expression with ℕ semantics (every subtraction asserted non-truncating; every
division's remainder printed: all 0), then counted digits by plain divmod:

| k | b | root (Lean expression) | digits of n = rootBound | ℓ(n²), ℓ(n³) | D | 4D vs 3b | j, k bounds |
|---|---:|---|---|---|---:|---|---|
| 3 | 8 | `20` | 2 = 2 | 3, 5 | 6 | 24 ≥ 24 (equality) | n² < 8³, n³ < 8⁵ ✓ |
| 5 | 32 | `2162580180` | 7 = 7 | 13, 19 | 26 | 104 ≥ 96 | ✓ |
| 6 | 64 | `13 * ((64^13 - 1) / 63) + 19` | 13 = 13 | 26, 38 | 49 | 196 ≥ 192 | ✓ |
| 7 | 128 | `7 * ((128^26 - 1) / 127) - 100` | 26 = 26 | 51, 77 | 97 | 388 ≥ 384 | ✓ |
| 13 | 8192 | `425491602 * 8192^1636 + (8192^1636 - 1) / 8191 + 24794972` | 1639 = 1639 | 3277, 4915 | 6152 | 24608 ≥ 24576 | ✓ |

Every root is in I_b (n < b^rootBound, lengths sum to b) with the expected D and 4D ≥ 3b. The `j`, `k` passed to
`certify` are exactly ℓ(n²), ℓ(n³). (k = 3 by hand: 20² = 620₈, 20³ = 17500₈, digits {0,1,2,5,6,7}, D = 6.) The
k = 5 root is the one in the pinned `Checks.lean` (`diverse_32`).

### What the five theorems do NOT prove

- They are **existence statements at five fixed bases** (8, 32, 64, 128, 8192). They say nothing about other
  members of `powTwoFamily` (k = 9, 10 are the contributor's `output512`/`output1024`; k = 11 has only the lower
  bound D = 1500 < 1536; k = 14, 15, 17, … are untouched here).
- They are **not** `Niceness.conj6constructive`, which asks for one RAM program `p` and constants C, k such that
  for **every** b ∈ `powTwoFamily`, `p` on input [b] halts within C·b^k steps with output in I_b and 4D ≥ 3b.
  No program, no runtime bound, no uniformity in b appears in this package. The witnesses are numerals, not the
  output of an algorithm whose cost is proved.
- No niceness (D = b) is claimed; no statement about A_b (digit-sum sieve).
- The provenance of the roots (family E of `DAN12/C6C`, n₁₃ of `C6M/PROOF.md`) is in `NOTES.md` only; I did not
  check those documents, and nothing in the Lean depends on them.

## What I could not check / notes

- I did not inspect the kernel's `Nat` GMP acceleration itself (standard trusted base of Lean 4).
- `NOTES.md`'s statement that the links go to `conj5f` is true one level up; resolved, they point to
  `digitsum-crude` and `conj10`. All at manifest revisions, so this is cosmetic.
- Nothing of mine is left running on eventeo (every Lean run was in the foreground and exited) or on ivory.
