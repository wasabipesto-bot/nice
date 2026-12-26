VERDICT PENDING (STAGE 1 OF 2): CHECKS C, D, G DONE ON COMMIT 4b7358e (TREE 8c27e8ed); FRESH BUILD RUNNING; NOTHING ACCEPTED YET

# N5 audit 2: independent audit of the port's legs 15 to 17 (commit 4b7358e, `primePowFamily`)

Written 2026-12-26 by one agent of this program, working alone (`Z12/BRIEF-N5-AUDIT2.md`, with the rules and checks of
`Z12/BRIEF-N5-AUDIT.md`); it took no part in the port or in the first audit (`Z12/AUDIT-N5.md`). Labels as in
`Z12/AUDIT-LEAN.md`: **[verified]**, **[read]**, **[observed]**, **[claim]**, **[judgement]**. Evidence:
`Z12/audit-n5b/`; on eventeo `~/research/nice1-port-audit2/` (sources, build, diffs) and
`~/research/nice1-port-audit2-cmp/` (stage 2). All times from `date -u`.

## State and next step

- **State (2026-12-26T19:23:38Z): stage 1 done; the fresh build runs.** Build driver PID 1879 (`bash build-n5b.sh`,
  child of launch subshell 1877), started 2026-12-26T19:21:00Z, **due 2026-12-26T20:30:59Z** (first audit: 54 min
  for 498 modules); end marker `~/research/nice1-port-audit2/END`. Hold file `~/research/keep-up.n5audit2` exists.
- Next (stage 2, when resumed): end marker; checks B, E, F; this report; clean-up.

## Setup **[verified]** (`audit-n5b/setup.txt`)

- `~/research/nice1-port/tree`: commit `4b7358e74c02eb6d06b12800fa6f22d7ef7c9dba`, tree
  `8c27e8edaacf1130f2b9fe9db382b3bde7634f20`; parents back to `46f45a7`: `f90998d`, `02e7abe`, `647bc47`, `b08ab0d`
  (linear; `46f45a7` is an ancestor). `git status --porcelain` empty, `git remote -v` empty, no `remote.*` configuration.
- Sources: `git archive 4b7358e` (tar sha256 `34ba500f…438e0d`) unpacked to `~/research/nice1-port-audit2/src`, made
  read-only: 498 `.lean` files, the same module set as the first audit. Per-file sha256 list before the build
  (`eventeo-logs/src-sha256.txt`).
- Order: `audit-n5/order.py` (ours, copied), exit 0, 498 modules (`eventeo-logs/order.txt`).
- Driver `audit-n5b/build-n5b.sh`: the first audit's `build-n5.sh` with only the directory changed (lock
  `~/research/pr-lean.lock`, `nice -n 10`, 12 GiB systemd cap without swap, `timeout 7200`, `lean -o`, Lean 4.36.0).
  `LEAN_PATH` = the first audit's `leanpath.txt` (nine Mathlib package directories, toolchain `lib/lean`) and my
  `build/` only: entries naming `nice1-audit` or `nice1-port`: 0. No lake command. Lock was free at start.

## C. Escape hatches **[verified]** (`audit-n5b/scan_n5.py` = the first audit's script, `audit-n5b/scan-n5b.out`)

| keyword | where | outside audited | 46f45a7 | 4b7358e |
| --- | --- | --- | --- | --- |
| sorry / admit / axiom / partial | comment | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 |
| set_option | code | 206 | 207 | 207 |
| every other keyword | anywhere | 0 | 0 | 0 |

- **Against 46f45a7: no added, changed or removed occurrence of any keyword**; on the added lines of the legs' diff
  (52 files) every keyword count is 0. So legs 15–17 add no `sorry`, axiom, `native_decide`, `set_option` or other
  escape hatch, as claimed.
- **Against the outside audited sources: one added occurrence, the same as the first audit found**: `LowBand.lean`
  line 434, `set_option exponentiation.threshold 512 in` on `span_bounds` (a limit on evaluating literal powers in
  elaboration: cannot make a false statement provable). Nothing removed.
- Not a keyword of the list, seen on the legs' diff: two added `#print axioms` lines (`Corollaries.lean`), as the log
  says; they only print.
- Compile-log count of "declaration uses 'sorry'": stage 2.

## D. Definitions **[verified]** (`audit-n5b/defs_n5.py` = first audit's, `defs-n5b.out`; `defs_subst.py`, `defs-subst.out`)

**Since 46f45a7: 18 changed, 1 added, 0 removed; no structure, field, class, instance, inductive, notation, macro,
syntax, opaque or axiom added, removed or changed.**

- **Added (1):** `Niceness.primePowFamily` (`Joint.lean` 137), the set of b with ∃ P a, P prime, 1 ≤ a, b = P^a,
  b mod 4 ≠ 3, b mod 5 ≠ 1, 8 ≤ b: the brief's text. It is in the type of both new theorems [read; closure: stage 2].
- **Changed (18), family name only:** each block becomes character-for-character identical to its 46f45a7 form when
  the word `primePowFamily` is replaced by `ppFamily` (one occurrence each): `Circle.ActualFar`, `ActualMany`,
  `CommonEstimate`, `FarEstimate`, `ManyEstimates`, `MaskEstimates`, `SparseEstimate`; `Joint.Discrepancy`,
  `Mixing`, `FixedError`; `Many.LocalizedStep`, `Next`, `Prior`, `Top`, `Transition`; `Audit.Remaining`;
  `SparseWork.BridgeInput`, `SparseWork.pack`. All 18 were in proofs only at 46f45a7 (first audit, check B)
  [observed]; whether they stay out of the new types' closures: stage 2.
- **`ppFamily`, `powTwoFamily` and every other definition: unchanged** (identical blocks).
- The claim "the 16 definitions of the audit's section D and the three split by target" = 19: the first audit's list
  under "family replaced (16)" in fact names 15 (and its "other generalisations (10)" names 11; total 29 either way).
  So 15 + 3 = 18, which is what I find: the claim is right in substance, the number inherited a miscount.
- Theorem and lemma names (a grep of headers, `theorem-names-diff.out`): 6 added, 0 removed:
  `Corollaries.every_large_base_primePow`, `Corollaries.many_nice_primePow`, `Joint.pp_mem_primePow`,
  `LowFourier.three_mode_block`, `LowFourier.three_primitive_modes`, `LowSieve.band_zero` (as the log of legs 15–17 says).
- **Cumulative against the outside audited sources: 29 changed, 6 added, 0 removed** (first audit: 29, 5, 0). The 29
  changed names are the first audit's 29; the added are its 5 and `primePowFamily`.

## G. The patch on ivory is the diff **[verified]** (`audit-n5/norm_patch.py`)

- On eventeo `diff -ruN -x .git nice1-audit/tree nice1-port-audit2/src`: 383,605 bytes. The builders'
  `port-after-leg17.patch`: 382,225 bytes, sha256 `221ebdc5…3e121e2d`.
- Normalised: both **115 files, 2,411 added and 1,094 removed lines, normalised sha256
  `5145890c7f0ed5f8f3b13fa3b338a859f6133db0f736f0077bc2deee1a339d32`: identical.**
- The legs' own diff (46f45a7 → 4b7358e, my two archives): 52 files, 384 added and 207 removed lines.

## Pinned statement files **[verified]** (`audit-n5b/pinned-sha.out`)

`NicenessConjectures/{Basic,Lemmas,Machine,Statements}.lean`: sha256 equal in my sources and the outside audited
sources (`7070df0c…`, `a7670b22…`, `a1657185…`, `4cea6a1a…`, as in the first audit).

## A, B, E, F

Stage 2.

## Rule notes (stage 1)

- No subagents. On ivory nothing under `/tmp` or `/dev/shm`, no Lean or lake; one niced, capped Python run
  (patch normalisation), load read first (0.15). On eventeo I wrote only in `~/research/nice1-port-audit2/`,
  `~/research/nice1-port-audit2-cmp/` (empty) and my hold file; `~/research/nice1-port/` was read (`git archive`,
  `rev-parse`, `log`, `status`, `remote`, `config`); `~/research/nice1-port-audit/` and `~/research/nice1-audit/` were
  read only (copied `leanpath.txt`, `wrap.py`, `order.py`, `norm_patch.py`; their sources diffed and scanned).
- No source text of the package under the program directory.
