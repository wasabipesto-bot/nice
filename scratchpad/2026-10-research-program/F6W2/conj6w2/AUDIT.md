# AUDIT of `conj6w2` (library `F6W`, k = 11, 14, 15): independent rebuild and statement audit

Auditor: one Opus agent, alone, 2026-12-15 (about 04:59–05:06 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the
director's substitutions for `conj6w2`; layout and method as in `F6W/conj6w/AUDIT.md`. I did not write this
package and changed nothing in it. Evidence: `audit/`.

## Verdict

**Passed.** The mirror rebuilds on a separate checkout, file by file under the mirror's own memory cap, every exit
status 0, no `sorry` and no warning in any log. `F6W.witness_11`, `F6W.witness_14`, `F6W.witness_15` (and the
three `Check.lean` ascriptions) each depend on exactly `[propext, Classical.choice, Quot.sound]`. Read through the
pinned definitions, each says: *at base b = 2^k there is a root n of the square-and-cube length problem whose
square and cube together use at least 3b/4 distinct digits.* My own exact Python, reading the hexadecimal literal
from each `.lean` file, reproduces each root's membership in I_b and its D (1,580, 12,486, 24,913), and each
literal equals `C6T/witness_k<k>.txt`. The contributed files are byte-identical to the originals and to those of
`conj6w`. The package proves three existence statements at three bases; it does **not** prove
`Niceness.conj6constructive`.

## Part 1: rebuild

**Sources** (`audit/mirror.sha256`). My checkout `eventeo:~/research/leanc/audit-conj6w2/` was made by rsync from
the mirror (without `NOTES.md`); after the builds its sources still hash equal to the mirror's
(`audit/checkout-after.sha256`, "CHECKOUT=MIRROR"). I never read or touched `~/research/leanc/conj6w2/`.

**Contributor files** (`audit/contrib.sha256`). `src/Witness.lean` sha256 `e43e17e36a98…`, `src/AtPin.lean`
`2cb3a1c1c198…`: identical in the mirror, in `~/projects/niceness-conjectures/contrib/lumen/c6-perturb/`
(last commit `277a157`, 2026-12-14 22:51 UTC, clean) and in `F6W/conj6w/src/`.

**Dependencies** (`audit/manifest-revs.txt`, `audit/eventeo-deps.txt`, `audit/nc-reference.sha256`). Nothing
downloaded; no `lake update`, no `cache get`, no dependency build. `.lake/packages` is a real directory of ten
absolute links, each the `readlink -f` of the matching link in `~/research/leanc/audit-conj6w/.lake/packages`
(resolving into `leanc/digitsum-crude/.lake/packages/*`, and `niceness-conjectures` into
`leanc/conj10/.lake/packages/`). Every clone is at its `lake-manifest.json` revision with a clean tree (mathlib
`fc4f59e5…`, batteries, aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets, Cli).
`niceness-conjectures` is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean, and its `conjectures/lean/` is
sha256-identical, file for file (nine files), to `2026-11-external/dan-1130/conjectures/lean/` (`Basic.lean
eca15a04…`, `Statements.lean 4cea6a1a…`, `Checks.lean fd3dae77…`). `lake build --no-build
NicenessConjectures.Basic` plus the four Mathlib modules `Witness` imports: "All targets up-to-date (18251 jobs)",
exit 0 (`audit/logs/nobuild-deps.log`).

**Builds** (Lean v4.36.0; `audit/build-helper.sh` = the mirror's `build.sh` with the directory changed to my
checkout and `Audit` added: `lake env` + `LEAN_PATH` extended by `build/`; real memory capped by a systemd user
scope `MemoryMax=12G MemorySwapMax=0`, as `NOTES.md` describes, plus `nice -n 10`, `timeout 540`; peak = largest
`ru_maxrss` of the waited-for children, i.e. the `lean` process, including the mmapped Mathlib oleans). One Lean
process at a time, each in the foreground; eventeo at load ≈ 10 from other jobs. Logs `audit/logs/<m>.log`,
`summary.txt`; 05:00:53–05:02:51 UTC.

| file | exit | wall (s) | peak RSS (MiB) | formaliser's (s / MiB) |
|---|---|---:|---:|---|
| `Witness` | 0 | 9 | 1,807 | 9 / — |
| `AtPin` | 0 | 9 | 6,588 | 8 / 6,589 |
| `F6W11` | 0 | 9 | 6,610 | 9 / 6,609 |
| `F6W14` | 0 | 21 | 7,214 | 18 / 7,211 |
| `F6W15` | 0 | 33 | 8,276 | 32 / 8,274 |
| `Check` | 0 | 8 | 6,544 | 8 / 6,545 |
| `Audit` (mine) | 0 | 7 | 6,557 | — |

No log mentions `sorry`, `error` or `warning`. (`Witness`'s low peak: it imports only four Mathlib modules, not
`NicenessConjectures.Basic`.)

**Axioms.** `[propext, Classical.choice, Quot.sound]` for: `F6W.diverse{11,14,15}`, `F6W.witness_{11,14,15}` (in
their own files and again in my `Audit.lean`), the three `Check.lean` theorems, and the contributor's `witness9`,
`witness10`, `second_witness9`, `lower11`, `output512`, `output1024`, `extra512`, `partial2048`.

**Keyword scan** (`audit/keyword-hits.txt`; whole-word grep over the six package `.lean` files for `sorry admit
axiom native_decide unsafe implemented_by extern opaque partial instance notation macro syntax elab set_option
local scoped attribute @[ #eval run_cmd initialize IO ofReduceBool Classical _root_ export decide noncomputable
private`):
- none of `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`
  (as a keyword), `instance`, `notation`/`macro`/`syntax`/`elab`, `local`, `scoped`, `attribute`, `@[…]`, `#eval`,
  `run_cmd`, `initialize`, `IO`, `ofReduceBool`, `noncomputable`, `private`. (`axioms` occurs only in
  `#print axioms`, which only prints; `partial2048` is a theorem name.)
- `set_option` (every occurrence): `maxRecDepth 20000`, `maxHeartbeats 0`, `exponentiation.threshold 10000` at
  lines 12–14 of each `F6W{11,14,15}.lean`; `maxRecDepth 5000`, `maxHeartbeats 3000000`,
  `exponentiation.threshold 2048` in `Witness.lean` 69–71; `maxRecDepth 5000`, `exponentiation.threshold 2048` in
  `AtPin.lean` 8–9; none in `Check.lean`. **Harmless**: elaborator resource limits (and the size above which the
  elaborator declines to evaluate `^`); none weakens what the kernel checks. `maxHeartbeats 0` only removes the
  elaboration timeout.
- `decide +kernel`: one `certify … <;> decide +kernel` per `F6W<k>` (line 20), and the contributor's in `Witness`;
  plus `by decide : 2 ≤ 2048` there. The only other tactic on numbers in the F6W files is `norm_num` for `2^k = b`.

**How the concrete checks are discharged.** `certify` (proved generally, by the induction lemmas `expand_eq` and
`tally_correct`) reduces `diverse b n D` to seven closed goals: `2 ≤ b`, `n < b^((b−2)/5+1)`, `n² < b^j`,
`n³ < b^k`, the sum of the lengths of `expand b j (n²)` and `expand b k (n³)` being b, `tally (…) 0 0 = D`, and
`3b ≤ 4D`. `decide +kernel` proves each by `of_decide_eq_true (Eq.refl true)` for the goal's `Decidable` instance,
with the **kernel** reducing the decision procedure to `true` (GMP-accelerated `Nat` literals), skipping the
elaborator's own evaluation. It is checked by the kernel like any other term and adds no axiom (unlike
`native_decide`, which trusts compiled code through `Lean.ofReduceBool`; absent from every printout). The roots are
single hexadecimal `Nat` literals, so no numeral arithmetic beyond the kernel's is involved in forming them.

**Name check.** `F6W<k>.lean` opens `Lumen.Small`, which has its own `n11` (D = 1500). My `Audit.lean` prints, with
`pp.fullNames`, `F6W.diverse11 : Lumen.Small.diverse 2048 F6W.n11 1580` (likewise `F6W.n14`, `F6W.n15`): the
package's own roots are the ones certified. (It could not matter for soundness: the main statements are
existential.)

## Part 2: statement audit

### The statements, as printed by Lean (`audit/logs/Audit.log`)

```
F6W.witness_k : ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n     (k = 11, 14, 15)
```

My `Audit.lean` also retypes each statement as an `example` against the pinned names and closes it with the
package's theorem; all three type-check. They are exactly the output predicate of `Niceness.conj6constructive`
instantiated at b = 2^k, under an existential.

### The definitions, literally (pinned `Basic.lean`, printed by Lean)

- `I b = lengthRoots b 2 3 = (Finset.range (b ^ rootBound b 2 3)).filter (fun n => len b (n^2) + len b (n^3) = b)`,
  `rootBound b 2 3 = (b − 2)/(2+3) + 1` (ℕ: truncated subtraction, floor division; neither degenerates at
  b ≥ 2048), `len b x = (Nat.digits b x).length` (number of base-b digits, 0 for x = 0).
  So **n ∈ I_b ⇔ n < b^(⌊(b−2)/5⌋+1) and n² and n³ have b base-b digits in total.** n = 0 is excluded
  automatically.
- `distinctLetters b n = (Nat.digits b (n^2) ++ Nat.digits b (n^3)).toFinset.card`: **the number of distinct
  digit values occurring in n² and n³ together** (`Nat.digits` has no leading zeros).
- So `witness_k` says: **there is n with n < b^(⌊(b−2)/5⌋+1), ℓ_b(n²) + ℓ_b(n³) = b, and at least 3b/4 of the b
  digit values appear among the digits of n² and n³ (4·D ≥ 3·b), at b = 2^k.**
- Non-vacuity: the existential is witnessed by a concrete root (below), not a degenerate value; 4D ≥ 3b is a real
  constraint (D ≤ b always; a nice number would have D = b).
- All three bases are in `powTwoFamily = {2^k : k ≥ 3, 4 ∤ k}` (checked in `Audit.lean` for 11, 14, 15).

### The roots, recomputed (`audit/roots.py`, `audit/roots.out`; exact Python integers on ivory, 0.9 s)

The script extracts the single `0x…` literal of `def n<k>` from each `.lean` file (one hexadecimal literal per
file), evaluates it, applies the literal test of `I_b`, counts digits by plain `divmod`, and compares with
`C6T/witness_k<k>.txt`:

| k | b | hex digits | digits of n = rootBound | ℓ(n²), ℓ(n³) = j, k of `certify` | D | 4D vs 3b | = C6T |
|---|---:|---:|---|---|---:|---|---|
| 11 | 2048 | 1,126 | 410 = 410 | 819, 1229 | 1,580 | 6,320 ≥ 6,144 | yes |
| 14 | 16384 | 11,469 | 3,277 = 3,277 | 6554, 9830 | 12,486 | 49,944 ≥ 49,152 | yes |
| 15 | 32768 | 24,576 | 6,554 = 6,554 | 13107, 19661 | 24,913 | 99,652 ≥ 98,304 | yes |

Every root is in I_b (n < b^rootBound, lengths sum to b) with the stated D and 4D ≥ 3b; n² < b^j and n³ < b^k hold
with j, k the exact lengths.

### What the three theorems do NOT prove

- They are **existence statements at three fixed bases** (2048, 16384, 32768). Nothing about other members of
  `powTwoFamily` (k = 3, 5, 6, 7, 13 are `conj6w`; 9, 10 the contributor's; 17, 18, … untouched).
- They are **not** `Niceness.conj6constructive`, which asks for one RAM program `p` and constants C, k such that
  for **every** b ∈ `powTwoFamily`, `p` on input [b] halts within C·b^k steps with output in I_b and 4D ≥ 3b. No
  program, no runtime bound, no uniformity in b appears here; the witnesses are numerals, not the proved output of
  an algorithm.
- No niceness (D = b), no statement about A_b. The provenance of the roots (`C6T/`) is outside the Lean; nothing
  in the proofs depends on how they were found.

## What I could not check / notes

- I did not inspect the kernel's `Nat` GMP acceleration itself (standard trusted base of Lean 4).
- I could not confirm from inside the run that the systemd scope's `MemoryMax` was the binding limit (it never
  bound: peak 8.3 GB < 12 GB); `systemd-run` accepted the scope (exit 0 every time).
- `NOTES.md` (read last) agrees with everything above; its times and peaks match mine within 3 s and 3 MiB.
- Nothing of mine is left running on eventeo (every Lean run was in the foreground and exited; no transient
  scope remains) or on ivory. The checkout `eventeo:~/research/leanc/audit-conj6w2/` is left in place.
