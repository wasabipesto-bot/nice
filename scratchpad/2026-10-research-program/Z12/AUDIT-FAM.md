NO VERDICT YET: STAGE 1 DONE (CHECKS C, D, H; FRESH BUILD RUNNING); STAGE 2 GIVES THE VERDICT

# FAM audit: independent audit of the generalisation to families of bases (commit 924fbbb)

Written 2026-12-27 by one agent of this program, working alone (`Z12/BRIEF-FAM-AUDIT.md`, with the rules and checks of
`Z12/BRIEF-N5-AUDIT.md` and `Z12/BRIEF-N5-AUDIT2.md`); it took no part in the work or in the earlier audits. Labels as
in `Z12/AUDIT-LEAN.md`: **[verified]**, **[read]**, **[observed]**, **[claim]**, **[judgement]**. Evidence:
`Z12/audit-fam/` and `Z12/audit-fam/eventeo-logs/`; on eventeo `~/research/nice1-fam-audit/` (sources, build, diffs)
and `~/research/nice1-fam-audit-cmp/` (empty until stage 2). All times from `date -u`.

## State and next step

- **State (2026-12-27T19:14Z): stage 1 done.** Fresh build (check A) started detached: driver `build-fam.sh`
  **PID 1972** (launcher 1971), **started 2026-12-27T19:10:33Z, due 2026-12-27T20:25:33Z** (both from `date -u` in
  the launching call; 75 min allowed for 513 modules). eventeo is on; hold file `~/research/keep-up.famaudit` exists
  and stays while the build runs.
- **Done:** setup (`audit-fam/setup.txt`), check C, check D, check H (below).
- **Stage 2 must:** read `~/research/nice1-fam-audit/END` once; if a module failed, report it first with its error;
  else the build summary (exit codes, sorry count, axiom lines, warnings, every module compiled here); then B
  (statements, axioms, `diff` against `audit-n5b/` records, pinned files, type closures incl. the new
  `Membership ℕ BaseFamily` instance, membership examples for `FWide`, `F3`, `F16`), whether `Bucket.Plenty` and
  `UpperSlope.Retained` lie in any target's type closure, E (nanoda into `~/research/nice1-fam-audit-cmp/`), F
  (census), G (in words; the builders' claimed first plain form against what Lean prints), the verdict line, clean
  up (hold file removed, `bash -l ~/research/scripts/off_if_idle.sh`).

## Setup **[verified]** (`audit-fam/setup.txt`)

- `~/research/nice1-fam/tree`: HEAD = `main` = `924fbbb9b8a674368eb2e846c0761597a9a85ac3`, tree `6364644a…`;
  `git status --porcelain` empty, no remote, no `remote.*` configuration. Linear history of 11 commits; the root
  ("base") has tree `8c27e8ed…`, exactly the tree of `4b7358e` accepted by the second audit; ten leg commits follow
  (A1, A2, B3b, B4, B2, B1, C1, C2, C3, E1; the brief speaks of eleven legs).
- Sources by `git archive 924fbbb` (tar sha256 `ebef2178…01b18e`), read-only: 513 `.lean` files = the 498 of
  `4b7358e` + 15 new (the 7 contributed files, 8 `Fam/*` modules), none removed.
- Module order: the builders' `order.txt`, checked by our script against every project `import`: 513 distinct
  modules, the same set as the sources, 0 violations. Driver `audit-fam/build-fam.sh` = the second audit's
  `build-n5b.sh` with only the directory changed. `LEAN_PATH`: the Mathlib packages of the second audit's
  `leanpath.txt` and our `build/` only (no entry naming `nice1-audit`, `nice1-port`, `nice1-fam`).

## C. Escape hatches **[verified]** (`audit-fam/scan_n5.py` = the earlier audits' script; `scan-vs-4b7358e.out`, `scan-vs-outside.out`)

| keyword | where | outside audited | 4b7358e | 924fbbb |
| --- | --- | --- | --- | --- |
| sorry / admit / axiom / partial | comment | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 | 1 / 4 / 1 / 1 |
| set_option | code | 206 | 207 | 222 |
| every other keyword | anywhere | 0 | 0 | 0 |

- **Against `4b7358e`: 15 added `set_option`, none removed — contrary to the claim "no `set_option` added".** All
  15 only raise limits; none can make a false statement provable:
  - `exponentiation.threshold` (9): `AuxDense.lean` lines 1170, 1248, 1329, 1389, 1439 (1024) and 1507 (33000);
    `AuxSlopes.lean` 1866, 1990 (1024); `UpperSlopeEnergy.lean` 41 (2048, `in`, on `cell_energy_of`).
  - `maxRecDepth` (3): `Band.lean` 6 and `Separate.lean` 11 (6000), `Pool.lean` 23 (4096, `in`): all three inside
    contributed files, byte-identical to the public copy (check H).
  - `maxHeartbeats` (3): `MiddleEstimate.lean` 99 (1600000), `MiddleSelected.lean` 60 (1800000), `SparseAll.lean`
    120 (1000000), each `in` one theorem.
  - Scope: 6 are `… in` one declaration; 9 hold to the end of their section or file (the eight in `AuxDense`,
    `AuxSlopes` and the two contributed `maxRecDepth` lines). So 12 were added by the builders, 3 came with the
    contributed files.
- Added lines of the cumulative diff (4b7358e → 924fbbb): every keyword 0 except `set_option` 15. No `sorry`,
  `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `elab`, `macro`, `syntax`, `#eval`,
  `debug.`, `decide := true` anywhere in code, the `Fam.*` modules and the contributed files included.
- Against the outside audited sources: the same 15 plus the one the first audit found (`LowBand.lean` 434,
  `exponentiation.threshold 512 in` on `span_bounds`). Nothing removed.
- The sorry count of the compile logs: stage 2.

## D. Definitions **[verified]** (`defs_n5.py` = the earlier audits' script, `defs-vs-4b7358e.out`, `defs-vs-outside.out`; header grep of the diff's ± lines; old and new blocks read on eventeo with our `blockdiff.py`)

Two lines of the script's output are artefacts: "added instance `Corollaries.of`" is a docstring line beginning
with the word "instance"; "changed instance `Niceness.<anon>`" pairs the unchanged anonymous instance of the pinned
`Statements.lean` (line 52; file sha256 unchanged) with the new `Membership ℕ BaseFamily` instance (`Joint.lean`
152), which is in fact added. Corrected counts below; the header grep of the diff agrees.

**Since 4b7358e: 21 changed, 27 added, 0 removed.** No class, inductive, notation, macro, syntax, opaque or axiom
added, removed or changed; one instance added.

- **Changed only by the family parameter (18):** `Circle.ActualFar`, `ActualMany`, `CommonEstimate`, `FarEstimate`,
  `ManyEstimates`, `MaskEstimates`, `SparseEstimate`; `Joint.Discrepancy`, `Mixing`, `FixedError`; `Many.Covered`,
  `LocalizedStep`, `Next`, `Prior`, `Top`, `Transition`; `Audit.Remaining`; `SparseWork.BridgeInput`. Each gains a
  first parameter `Φ : BaseFamily` and reads `∀ b ∈ Φ` where it read `∀ b ∈ primePowFamily` (`Covered` only passes
  `Φ` on to `Prior`); nothing else differs.
- **`SparseWork.pack` (1):** hypothesis `b ∈ primePowFamily` → `b ∈ primePowBase` (definitionally the same
  membership); its body now calls the new `pack_of`, whose data fields (`size`, `f`, `g`, `err`) are the old ones
  and whose proof field `near` uses a lemma from a new hypothesis `Cleared`. Not "family parameter only" in form; the
  same rows in value [judgement].
- **Changed in substance (2), as the log's "Leg C3" says:**
  - `Audit.Bucket.Plenty` (`BucketColumn.lean` 32): old: for every d < R^25 with R^20 ≤ d and R ∤ d, and every
    a < R^210 with R ∤ m(a), …; new: the same with two more hypotheses, gcd(R^15, d) < R^5 after R ∤ d, and
    gcd(R^15, m(a)) < R^5 after R ∤ m(a). Fewer cases are required, so the new property is weaker.
  - structure `UpperSlope.Retained` (`UpperSlopeDelta.lean` 17): field `dyadic` (∃ p e, p prime ∧ R = p^e) removed;
    fields `mkeep` (gcd(R^15, |m|) < R^5) and `dkeep` (gcd(R^15, |d|) < R^5) added. The script also reports `dfree`
    as changed: an artefact (its field parser attaches the new docstring that follows `dfree` to it); the block
    diff shows `dfree` unchanged.
  - Whether either is reachable from a target's TYPE: stage 2 (closure check B); the builders say proofs only.
- **Added (27):** `BaseFamily` (structure: carrier, `mod_four`, `mod_five`, `eight_le`), its `Membership` instance,
  `primePowBase`, `Fam.FWide`, `Fam.F3`, `Fam.F16` (expected in target types); `Corollaries.Sites` (structure, four
  fields `bridge`, `exterior`, `band`, `upper`); `Core.BandSite`, `Low.ExteriorSite`, `Low.LowScale`,
  `Low.TransferRate`, `SparseWork.Cleared`, `ClearedCuts`, `pack_of`, `C3.ActiveCount`, `C3.mixCostOf`;
  `AuxNiceness.C3.Cost.Mid.BandAG`, `BandRatioAH`, `DataOfAH`, `SceneOfAG`, `SlopeBoxAC`, `ratio28AG`; in contributed
  files `Lumen.Band.scale`, `Lumen.Retention.keep` (with a `Decidable` instance), `cover`, `startCost`.
- **Cumulative against the outside audited sources: 31 changed, 33 added, 0 removed** (second audit 29, 6, 0): its
  29, plus `Bucket.Plenty` and `Many.Covered`; its 6 added plus the 27.

## H. The patch on ivory is the diff **[verified]** (`audit-fam/norm_patch.py`)

- On eventeo `diff -ruN -x .git` of the second audit's sources (`4b7358e`) against our `git archive` sources:
  373,497 bytes. The builders' `fam-after-legE1.patch` on ivory: 368,367 bytes, sha256 `a9d79b85…19b9ecda2` (equal to
  the copy beside the builders' tree on eventeo; the size difference is path names and timestamps).
- Normalised: both **95 files, 4,555 added and 497 removed lines, 7,374 lines, normalised sha256
  `5d368b66c7e1a323dc1cb1c463be18065e3ede9fa66d6b287826df3f530bd665`: identical**, as the builders say (95 files,
  7,374 lines). Of the 95 files, 15 are new and 80 changed.
- Outside audited sources → 924fbbb: 141 files, 6,685 added and 1,310 removed lines.
- **Contributed files**: sha256 of `Low`, `Separate`, `Band`, `Slack`, `Retention`, `Selection`, `Pool` in our
  sources equals that of the public working copy (`contrib/lumen/joint-retention/` and `band-ratio/`, clean, at
  `44591d6f`) for all seven (`d2559a5e…`, `a610e5dc…`, `b17a30be…`, `c1fd2c62…`, `de41f89a…`, `bbad50f6…`,
  `15c35055…`). `Fam/Low.lean` and `Fam/Separate.lean` are the builders' own modules, not copies.
- Pinned statement files `NicenessConjectures/{Basic,Lemmas,Machine,Statements}.lean`: sha256 equal to the outside
  audited sources (`7070df0c…`, `a7670b22…`, `a1657185…`, `4cea6a1a…`).

## Rule notes (stage 1)

- No subagents. On ivory nothing written under `/tmp` or `/dev/shm` by me; one niced, capped Python run (patch
  normalisation, load 0.94 read first). The harness itself kept the output of the launching ssh call in its own
  task folder under `/tmp` when that call outlived its 30 s timeout (the build was unaffected).
- On eventeo I wrote only in `~/research/nice1-fam-audit/`, `~/research/nice1-fam-audit-cmp/` and my hold file;
  `~/research/nice1-fam/` and `~/research/nice1-port-audit2/`, `~/research/nice1-audit/` were read only.
- Slip: after seeing the build start (19:11:07Z) I printed the first line of `build.log` once more (19:13:56Z) in a
  hash call; no progress was read.
- No source text, hunk or proof excerpt of the package is under the program directory.
