# The pull-request series, second cut: state

Relay state of the second cut; read with `BRIEF-V2.md` (what changes), `REVIEW.md` (why), `README.md` (what
"done" means) and `BRIEF-1.md` (rules). `STATE.md` is the first cut's state: its line maps, its eventeo scripts
and its traps still hold. Times UTC (`date -u`).

- **(History; runner 3's section below is current.)** Source of truth for prs2 was fork `dev/mo-server` at **`8fa1b88d`** (= `02b1916a` + "midout: shorten the changelog; state
  facts in comments, test names and script docs"; checked 14:41). That commit changes only comments, two test
  names (`wire.rs` `example_claim_and_submission_read`, `validate.rs` `example_submission_parses`), script docs
  and `CHANGELOG.md` (13 server lines → 6 lines, each ending `(#NNN)`). No compiled device code differs from
  `02b1916a`.
- **Base:** `origin/main` `4c4432fa` (unchanged at 14:41).
- **Names:** `prs2/midout-NN-<slug>` on `fork`; bodies `G2/PRS/bodies2/prs2-midout-NN-<slug>.md`. First-cut
  branches `prs/midout-*` are left as they are (written `oNN` below; new ones `nNN`).
- **Worktrees:** ivory `~/projects/nice/.worktrees/prs2` (git surgery only, no builds). eventeo: the first cut's
  scripts in `~/research/prs/` unchanged (worktrees `prs`, `prs-chk`; targets `t/prs`, `t/prs-chk`); second-cut
  run tags are prefixed `v2` (`runs/v2b03`, `runs/v2d04`, …). Hold file `~/research/keep-up.prs` (touched 14:44).
- **How a branch is verified:** as `STATE.md` "How each branch was verified": push the branch to eventeo's clone
  (`git push ssh://claude@eventeo/home/claude/projects/nice prs2/…:refs/heads/prs2/…`; never force: a retry gets a
  new ref name `wip/prs2-NNb`), then on eventeo `verify.sh REF v2bNN` (lint; `cargo test --release` = DEFAULT
  MEMBERS `nice_client` + `nice_common` only; gpu lib tests; the two client builds), and per kind of branch
  `chk2.sh`/`tbin.sh`/`dev.sh` (device), `wgsl.sh` (lint lines), `bench.sh`/`benchw.sh`, `db.sh` (`--workspace`
  with PostgreSQL: needs `e2e-pg` started, stop it again after), `stack.sh`, `coord.sh`, `real2.sh`/`real65.sh`.
  Push to the fork only after the last check finished. Then dispatch the parity workflow on the branch:
  `gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref prs2/…` and record the run id (macOS jobs are
  being cancelled in GitHub's queue today: a cancelled macOS job is "not run").

## FINAL (runner 6, 2026-12-03 08:43 UTC): the series as handed back — this table replaces every earlier table

**Source of truth:** fork `dev/mo-server` = **`dd8d9188`** (tree `e6fd4dc6`; "client: end a stopped midout client by
the signal, not exit()"; pushed 08:41:12 UTC, fast-forward from `f5a82640`, after `srcP6`, `srcP6db`, `p6s`,
`p6s2`, `p6v`). **Base** `origin/main` `4c4432fa`. **Series** `prs3/midout-01…20`: 01–12 on the fork (pushed by the
director 07:13, untouched here); **13–20 local only** (ivory, and eventeo's clone as `prs3/*` + `wip/p6-NN`), NOT
pushed, no workflow dispatched by runner 6, no PR. `git diff --quiet dd8d9188 prs3/midout-20-audit-extras` → equal.

Run ids: eventeo `~/research/prs3/runs/` (M4: `~/claude/runs/` on mayalaran). b6 = lint + default-member tests +
both client builds on this commit (+ `nice_client --features gpu,midout-fault` tests at 13 and 18); stands = run on
the same tree of the directories it builds from (table below), made under the earlier commit named in runner 5's
history table. Every run passed (rc=0) except: Vulkan device-test binaries 139 after "test result: ok" (known);
Vulkan client 139 after recording at a normal end in `p6r13` (driver exit crash, `../BUILD/NOTES-EXIT139.md`).

| # | branch | commit | tree | title | files, lines | checks |
|---|---|---|---|---|---|---|
| 01–12 | as runner 5's FINAL (history below) | unchanged | unchanged | | | runner 5's `p5…` runs stand (same commits) |
| 13 | `prs3/midout-13-client-mode` | `4954442a` | `d69b00c9` | client: the midout mode (base 64) | 17, +2628 −31 | b6 `p6b13`; r `p6r13` (14's insertion); M4 2 fields `p6c13` + API `p6a13`; stop table `p6s`/`p6s2` (on `dd8d9188`, same `midout_route.rs`); stands: gpu lib `p3b13`, db `p3db13b` |
| 14 | `prs3/midout-14-insert-script` | `e7c1d43f` | `240c2897` | midout: the insertion script and the operator's notes | 11, +2585 −3 | b6 `p6b14`; r `p6r14` (base-64 insertion); stands: gpu lib `p3b14`, db `p3db14b` |
| 15 | `prs3/midout-15-site` | `1c3f8298` | `5de3f8c5` | web: middle-out progress and credit on the site | 2, +70 −29 | b6 `p6b15`; stands: gpu lib `p3b15`, db `p3db15b`, prettier/node (web blob `7ba059a9`) |
| 16 | `prs3/midout-16-wide-slice` | `e1ddddc9` | `ed308e23` | midout: the wide device path, one slice | 5, +4305 −25 | b6 `p6b16`; stands: gpu lib + clippy `p3b16b`, d `p3d16b` |
| 17 | `prs3/midout-17-wide-lint` | `b8a2d4d6` | `6a04e196` | midout: lint the wide kernels' WGSL in CI | 2, +70 −4 | b6 `p6b17`; stands: gpu lib + clippy `p3b17`, w `p3w17b`, d `p3d17` |
| 18 | `prs3/midout-18-wide-field` | `11f2a5c2` | `cfbc8313` | midout: wide fields, and base 65 in the client | 10, +1991 −104 | b6 `p6b18`; r `p6r18` (base-65 insertion); M4 1 b65 field `p6c18` + API `p6a18`; stands: gpu lib + clippy `p3b18`, d `p3d18b` |
| 19 | `prs3/midout-19-wide-bench` | `330cb38b` | `b9df3c83` | midout: the wide bench | 7, +344 −10 | b6 `p6b19`; stands: gpu lib + clippy + examples clippy `p3b19`, d `p3d19`, e `p3e19` (incl. `--narrow`) |
| 20 | `prs3/midout-20-audit-extras` | `b226f8d7` | `e6fd4dc6` | midout: the long audits, and compile them in just lint | 5, +488 −23 | b6 `p6b20`; stands: gpu lib + clippy + examples clippy `p3b20`, d `p3d20`, M4 tests `p3m20c` |

Directory trees, old commit → new (`git rev-parse <commit>:<dir>`): **`common/`, `api/`, `jobs/`, `schema/`, `web/`,
`scripts/` identical at every one of 13–20**; only `client/` (and the root `Cargo.lock`, one line: `"libc"` in
`nice_client`'s list) changed.

| # | common | api | jobs | schema | web | scripts | client (old → new) |
|---|---|---|---|---|---|---|---|
| 13 | `3b10b932` | `97f2b474` | `7d88eeef` | `d0440210` | `87c7de09` | `86bf113c` | `b8114449` → `8633ef40` |
| 14 | `c1442add` | `97f2b474` | `80973ee1` | `1a2aed44` | `87c7de09` | `89d16e2f` | `570bd1c0` → `a25fc75f` |
| 15 | `c1442add` | `97f2b474` | `80973ee1` | `1a2aed44` | `dcf9e1a6` | `89d16e2f` | `570bd1c0` → `a25fc75f` |
| 16 | `20ad9bee` | `97f2b474` | `80973ee1` | `1a2aed44` | `dcf9e1a6` | `89d16e2f` | `570bd1c0` → `a25fc75f` |
| 17 | `6cf670c9` | `97f2b474` | `80973ee1` | `1a2aed44` | `dcf9e1a6` | `89d16e2f` | `570bd1c0` → `a25fc75f` |
| 18 | `5a96018c` | `97f2b474` | `80973ee1` | `9fbac904` | `dcf9e1a6` | `89d16e2f` | `315a7b87` → `ac24c507` |
| 19 | `d370b7bd` | `97f2b474` | `80973ee1` | `9fbac904` | `dcf9e1a6` | `89d16e2f` | `315a7b87` → `ac24c507` |
| 20 | `685d38ea` | `97f2b474` | `80973ee1` | `9fbac904` | `dcf9e1a6` | `89d16e2f` | `315a7b87` → `ac24c507` |

Descriptions (`bodies2/`): 13 (stop path + stop table + driver sentence; p6 runs), 14 (p6r14, p6b14, 139 sentence
shorter), 18 (p6r18, p6c18/p6a18, p6b18), 15–20 CPU bullets → `p6bNN` with the `common/`-only parts cited as "on the
same `common/`"; device/WGSL/bench/M4/db citations reworded "on the same `common/`" (or `api/ jobs/ common/
schema/`); overview: one line on stops (400 words). No branch's own commit id in any body; `grep -c '⟨'` 0.

## RUNNER 6 (ADDENDUM-V2-5): notes (the FINAL table above is current)

**Source fix (Job 1):** `dd8d9188` "client: end a stopped midout client by the signal, not exit()" on
`.worktrees/mo-server` (pushed to the fork 08:41:12 UTC as a fast-forward from `f5a82640`, after every check below).
Way chosen: restore `SIG_DFL` and `raise(sig)` (the process dies by the signal: shell 143/130, supervisor
"terminated by SIGTERM"), `_exit(128+sig)` only as fallback if the raised signal is blocked; log + stdout/stderr
flushed first. `libc` optional direct dep of the client (unix target, enabled by `cubecl` with
`signal-hook-registry`); `Cargo.lock` changes only by `"libc"` in `nice_client`'s list. 3 files, +36 −6.
Checks (eventeo `~/research/prs3/runs/`): `srcP6` (cpu.sh lint/test/gputest/build/clippy/benchclippy + client tests
`gpu,midout-fault` and `gpu,cubecl-spirv`; `chain6_src.sh`), then `srcP6db` (db.sh); `p6s` (`stop6.sh` +
`runone.py`: 10 SIGTERM + 3 SIGINT + 2 `--repeat`/SIGTERM-at-95 s per runtime, 10 Vulkan normal ends; server counts
per run; own container p6-pg 127.0.0.1:55440, API 18696). Push `dd8d9188` only after all three are green.

**Re-cut (Job 2):** 13–20 rebuilt by replacing the three blobs (`client/Cargo.toml`, `client/src/midout_route.rs`,
`Cargo.lock`; identical in 13–20 before) with `dd8d9188`'s, `git commit-tree` on the new 12 (`73d0255a`), same
messages/authors/dates except 13's message (one sentence on the way a stop ends). New ids (local refs
`refs/p6/NN` on ivory, removed at the end; eventeo `wip/p6-NN`; local `prs3/*` moved 08:41 on ivory and eventeo):

| # | old commit → new | old tree → new tree |
|---|---|---|
| 13 | `40404a07` → `4954442a` | `dcf0714b` → `d69b00c9` |
| 14 | `b12a94ad` → `e7c1d43f` | `b3d240da` → `240c2897` |
| 15 | `14550de6` → `1c3f8298` | `3ef3d797` → `5de3f8c5` |
| 16 | `31785a0f` → `e1ddddc9` | `4b41190f` → `ed308e23` |
| 17 | `495e65fd` → `b8a2d4d6` | `1cfebe40` → `6a04e196` |
| 18 | `0463fd80` → `11f2a5c2` | `fb4c7532` → `cfbc8313` |
| 19 | `35b557d5` → `330cb38b` | `5dffbde1` → `b9df3c83` |
| 20 | `56b2fc87` → `b226f8d7` | `33a99604` → `e6fd4dc6` (= `dd8d9188`'s tree) |

Verified: each new branch differs from its old one only in those 3 files; 14–20's own diffs have the same patch-id
as before; `git diff --quiet b226f8d7 dd8d9188`; trees of `common/ api/ jobs/ schema/ web/ scripts/` unchanged at
every one of 13–20 (`client/` changed at all). Director's scan (every removed line ≥10 chars of
`git diff 02b1916a dd8d9188` not in the final tree's series files, looked for in all 20 branches): 30 hits, all the
same two lines of `common/src/midout/mod.rs` at 05–19 (`MIDOUT_*` and `AUDIT_*` …; example `MIDOUT_CUDA=1` …):
re-wraps of identical words (whitespace-normalised they are in the final text), in the tier-(c) paragraph that by
design changes only at 20; not touched by this round. No hit at 13–20 in `client/`.
Queued: `chain6_cpu.sh` (p6b13–20: lint, default-member tests, both client builds; + `nice_client --features
gpu,midout-fault` tests at 13, 18) after srcP6's CPU part; `chain6_real.sh` (p6r13 with 14's insertion, p6r14,
p6r18 base 65; `realapi.sh`) after p6s. M4: `p6c13`, `p6c18` client builds (bundle `xfer/prs3v6.bundle`, branches
`p6-13`, `p6-18`), started 07:20; then API on eventeo via `m4api2.sh` + forwards, 2 b64 fields at 13, 1 b65 at 18.

**Log (runner 6):**
- 07:40 `srcP6` green (dd8d9188): lint ok; default members 306/0/9 in 8; gpu lib 314/0/77; both client builds; clippy
  both device sets + examples; client tests `gpu,midout-fault` 50/0/0 (25 `midout_route` tests); lock unchanged.
- 07:40 `p6s`: CUDA rows valid (10 TERM → died by SIGTERM, 3 INT → died by SIGINT, `--repeat` TERM at 95 s → by
  SIGTERM with 1 submission recorded). **Vulkan rows void**: my script's `DiscreteGpu(1)` was unquoted inside
  `bash -c` (exit 2 in 0.0 s, the client never started). Fixed as `stop6b.sh` (3rd arg = runtimes); I first
  overwrote `stop6.sh` in place while p6s ran it, restored the original bytes 20 s later (before its loop ended),
  killed my own waiting `chain6_s2.sh` (PID 1412949) and queued `chain6_s2b.sh` (PID 1413305): after p6s →
  `stop6b.sh wip/mo-server-p6 p6s2 vulkan` (Vulkan stops + 10 normal ends).

- 08:02 `p6s2` (Vulkan, `stop6b.sh`): 10 SIGTERM, 3 SIGINT, 2 `--repeat` → all died by the signal, 0 cores, stop
  lines last, claims left without submission (repeat: first field recorded canon). 10 Vulkan normal ends: **10 × SIGSEGV**
  after recording (machine busy with p6b/p6r/m4api builds; load 4.7/4.6/5.9 at 08:02:50). gdb: same site as runner 5's.
- 07:54 `srcP6db` green: `--workspace` with PostgreSQL 365/0/52 in 12; nice_common database 5/0; schema 0 errors;
  migration on main's schema ok; dumps equal. `srcP6` client tests `gpu,cubecl-spirv`: 50/0/0 (25 `midout_route`), rc 0; Cargo.lock unchanged after the builds.
- 07:53 M4 `p6c13` + API `p6a13` (eventeo, 14's insertion: 262,144 fields, second refused): t0 242.22 s
  47956803400/1376600006, t1 234.68 s 48153982105/1382847834, both canon, both rc=0. 08:00 `p6c18` + `p6a18` (b65,
  274,625 fields, second refused): t0 310.25 s 69504455263/2219452781 slices 4225; first reply timed out (5 s), retry
  answered already_recorded; one submission (canon). Forwards (ivory PIDs 2963043 -L, 2963057 -R) closed 08:03.
- 08:19 `p6r13` (CUDA t0 67.24 s, Vulkan t1 61.47 s, counts = M4; CUDA rc 0, Vulkan rc 139 after recording; jobs 0),
  `p6r14` (65.99 / 60.83 s, same counts, both rc 0), `p6r18` (b65: CUDA t0 102.00 s 69504455263/2219452781, Vulkan
  t1 96.01 s 69609136709/2222831066, both rc 0, jobs as p3r18). `p6b13`–`p6b20` all green (lint; 301/0/9 at 13, 306/0/9
  in 8 at 14–20; builds; client tests `gpu,midout-fault` 47/0 at 13, 50/0 at 18; Cargo.lock unchanged by builds).
- 08:41 `p6v` (interleaved Vulkan normal ends, pre-fix `bin/p5x/series_client` vs fixed `bin/p6s/nice_client`, 10
  each, load 1.1–5.5): **pre-fix 2/10 SIGSEGV, fixed 1/10**, 20 fields recorded; cores at the driver's sites. →
  normal-end crash unchanged by the fix. Written up in `../BUILD/NOTES-EXIT139.md` "After the fix".
- 08:41:12 **`dd8d9188` pushed** to fork `dev/mo-server` (fast-forward; ls-remote before `f5a82640`, after `dd8d9188`).
  Local `prs3/midout-13…20` moved to the new commits (ivory + eventeo clone). Bodies 13, 14, 18, 15–20 CPU bullets,
  overview updated. Cores kept: `p6s2/vulkan_normal_1`, `p6v/old_6`, `p6v/new_10` (others deleted).
- 08:43 FINAL table written (top).
- 08:44 cleanup: runner 5's three cores in `runs/p5x` deleted (addendum allows); ivory temp refs `refs/p6/*` removed;
  nothing of mine running on eventeo or the M4; no container of mine left (p6-pg, p3-pg, p3r-pg, p3m-pg removed by
  their scripts). Leftovers: eventeo scripts `~/research/prs3/{stop6,stop6b,cmp6,chain6_src,chain6_cpu,chain6_real,
  chain6_s2,chain6_s2b}.sh`, `runone.py`; worktree `.worktrees/p6s`, target `t/p6s`; dir `prs3/ins6`; refs
  `wip/mo-server-p6`, `wip/p6-NN`; 3 cores (~1.4 GB: `p6s2/vulkan_normal_1`, `p6v/old_6`, `p6v/new_10`), deletable.
  M4: `xfer/prs3v6.bundle`, branches `p6-13`, `p6-18`, worktrees `src/p6c13`, `src/p6c18`, targets `t/p6c13`,
  `t/p6c18`. `keep-up.prs` left. **Next (director): verify; push `prs3/midout-13…20`; dispatch the parity workflow;
  the bodies' parity sentence then gets its run id.**

## History: runner 5's FINAL table (2026-12-03 07:11 UTC), superseded by runner 6's FINAL above (13–20 ids are pre-08:41)

**Source of truth:** fork `dev/mo-server` = **`f5a82640`** (tree `33a99604`; pushed 2026-12-02 21:26:48 UTC; checks
`srcP3`, `srcP3db`, `srcP3dev`, see runner 4's history below). **Base** `origin/main` `4c4432fa`. **Series**
`prs3/midout-01…20`, local on ivory and on eventeo's clone (there as `wip/p3v5-NN` + local branch refs); NOT on the
fork; no workflow dispatched; no PR. `git diff --quiet f5a82640 prs3/midout-20-audit-extras` → equal. Commits are the
director's of 2026-12-03 04:21 (one doc line of `K9` in `coord.rs` fixed in 01–12; 13–20 re-parented on unchanged
trees: verified by runner 5, the tree hashes of 13–20 equal those of runner 4's commits named in the last column).

Run ids are directories under eventeo `~/research/prs3/runs/` (M4: `~/claude/runs/` on mayalaran). **01–12: every
check repeated by runner 5 on the commit in the table** (p5…); **13–20: runner 4's runs stand: they were made on the
same tree under the earlier commit id named in the last column** (the runs are by tree; only the commit object
differs). Every run passed: rc=0 everywhere except Vulkan device-test binaries that exit 139 after "test result: ok"
(p5d05 ×3; earlier p3d18b ×1) and p3r14's Vulkan client (139 after recording its field) — classified in
`../BUILD/NOTES-EXIT139.md` (driver exit handler; `main` shows it too). b = lint + default-member tests + gpu lib
tests + both client builds (+ clippy both device sets at 03–07, 16–20; + bench example clippy at 07, 19, 20); db =
`--workspace` with PostgreSQL + nice_common database tests + schema/migration/dump checks; d = device tests CUDA +
Vulkan on the RTX 3060; w = the workflow's WGSL lint step; e = the bench; r = real API + DB + real clients
CUDA/Vulkan on real fields; M4 = Apple M4 macOS 27.2 Metal/WGSL.

| # | branch | commit | tree | title | files, lines | checks (all passed) | runs made on |
|---|---|---|---|---|---|---|---|
| 01 | `prs3/midout-01-coord` | `e336a1cb` | `716c1522` | midout: the field coordinate | 3, +664 | b `p5b01` | this round (runner 5) on this commit |
| 02 | `prs3/midout-02-cpu-reference` | `fcb1ee47` | `349c8f9f` | midout: the exact CPU reference of the join | 5, +1842 −2 | b `p5b02` | this round (runner 5) on this commit |
| 03 | `prs3/midout-03-device-tops` | `9198fda7` | `1899986d` | midout: base 64 on the device, the tops of a slice | 3, +1210 −5 | b `p5b03`; d `p5d03` | this round (runner 5) on this commit |
| 04 | `prs3/midout-04-device-slice` | `0179e8db` | `16b2ec59` | midout: base 64 on the device, one slice | 3, +2861 −137 | b `p5b04`; d `p5d04` | this round (runner 5) on this commit |
| 05 | `prs3/midout-05-device-field` | `f2a2eaa9` | `0671ef72` | midout: base 64 on the device, whole fields | 5, +2026 −62 | b `p5b05`; d `p5d05` (incl. group128) | this round (runner 5) on this commit |
| 06 | `prs3/midout-06-kernel-lint` | `90294af1` | `64e8b1e9` | midout: lint the base-64 kernels' WGSL in CI | 3, +140 −26 | b `p5b06`; w `p5w06`; d `p5d06` | this round (runner 5) on this commit |
| 07 | `prs3/midout-07-bench` | `cfa452c1` | `376bd850` | midout: the base-64 bench | 6, +849 −131 | b `p5b07`; d `p5d07`; e `p5e07`; M4 tests `p5m07` | this round (runner 5) on this commit |
| 08 | `prs3/midout-08-wire` | `99a2a5b9` | `c4be29c1` | midout: the wire of the mode's endpoints (library side) | 2, +491 −2 | b `p5b08` | this round (runner 5) on this commit |
| 09 | `prs3/midout-09-schema-queries` | `77cbd0ad` | `bc6f7f78` | midout: the server's tables and queries | 6, +1048 | b `p5b09`; db `p5db09` | this round (runner 5) on this commit |
| 10 | `prs3/midout-10-endpoints` | `c5e49c06` | `39840d3b` | api: GET /claim/midout and POST /submit/midout | 11, +2555 −6 | b `p5b10`; db `p5db10` | this round (runner 5) on this commit |
| 11 | `prs3/midout-11-jobs` | `2b29d703` | `cf1bc8df` | jobs: the middle-out pass | 9, +1460 −16 | b `p5b11`; db `p5db11` | this round (runner 5) on this commit |
| 12 | `prs3/midout-12-dev-server` | `73d0255a` | `2e7261de` | midout: a development server for the mode's two endpoints | 6, +895 −7 | b `p5b12`; db `p5db12` | this round (runner 5) on this commit |
| 13 | `prs3/midout-13-client-mode` | `40404a07` | `dcf0714b` | client: the midout mode (base 64) | 17, +2598 −31 | b `p3b13`; db `p3db13b`; r `p3r13b`; M4 2 fields `p3c13b` + API `p3a13b` | runs on the same tree under the earlier commit `3c8ca797` |
| 14 | `prs3/midout-14-insert-script` | `b12a94ad` | `b3d240da` | midout: the insertion script and the operator's notes | 11, +2585 −3 | b `p3b14`; db `p3db14b`; r `p3r14` (base-64 insertion) | runs on the same tree under the earlier commit `393d2951` |
| 15 | `prs3/midout-15-site` | `14550de6` | `3ef3d797` | web: middle-out progress and credit on the site | 2, +70 −29 | b `p3b15`; db `p3db15b`; prettier + node --check (blob `7ba059a9`) | runs on the same tree under the earlier commit `1ab92c21` |
| 16 | `prs3/midout-16-wide-slice` | `31785a0f` | `4b41190f` | midout: the wide device path, one slice | 5, +4305 −25 | b `p3b16b`; d `p3d16b` | runs on the same tree under the earlier commit `1cc22145` |
| 17 | `prs3/midout-17-wide-lint` | `495e65fd` | `1cfebe40` | midout: lint the wide kernels' WGSL in CI | 2, +70 −4 | b `p3b17`; w `p3w17b`; d `p3d17` | runs on the same tree under the earlier commit `76724dd8` |
| 18 | `prs3/midout-18-wide-field` | `0463fd80` | `fb4c7532` | midout: wide fields, and base 65 in the client | 10, +1991 −104 | b `p3b18`; d `p3d18b`; r `p3r18`; M4 1 field `p3c18c` + API `p3a18c` | runs on the same tree under the earlier commit `856a4dc6` |
| 19 | `prs3/midout-19-wide-bench` | `35b557d5` | `5dffbde1` | midout: the wide bench | 7, +344 −10 | b `p3b19`; d `p3d19`; e `p3e19` (incl. `--narrow`) | runs on the same tree under the earlier commit `b6e39193` |
| 20 | `prs3/midout-20-audit-extras` | `56b2fc87` | `33a99604` | midout: the long audits, and compile them in just lint | 5, +488 −23 | b `p3b20`; d `p3d20`; M4 tests `p3m20c` | runs on the same tree under the earlier commit `1b97bc7f` |

Descriptions (`bodies2/`): each branch's own commit id removed and replaced by "on this branch" (runner 5); 01–12's
run ids and numbers are this round's (p5…). `grep -c '⟨'` 0 in every file.

## RUNNER 5 (ADDENDUM-V2-4): notes (the FINAL table above is current)

Runner 5's timed log lines are at the very end of this file (after the director's section).

Started 04:22 UTC. Jobs: (A) checks of 01–12 again on the director's new commits; (B) commit + tree per branch,
13–20's runs stand for their trees, own commit ids out of the descriptions; (C) the Vulkan client's exit 139 →
`../BUILD/NOTES-EXIT139.md`. eventeo's clone: new commits pushed as `wip/p3v5-NN` (04:23), then local
`git branch -f prs3/…` there (no push to the fork). Job A chains (eventeo `~/research/prs3/`, started 04:24):
`chain5_cpu.sh` (p5b01–p5b12), `chain5_db.sh` (p5db09–p5db12), `chain5_dev.sh` (p5d03, p5d04, p5d05, p5w06, p5d06,
p5d07, p5e07; each waits for the card). M4: `p5m07` (branch fetched from bundle `xfer/prs3v5.bundle` as local
`p5-07` = cfa452c1; `scripts/p3_metal.sh p5-07 p5m07`, started 04:24). Job C: `jobc.sh p5x 10` (started 04:27;
builds at once, card runs after `chain5_dev.done`). Bodies: own commit ids replaced by "on this branch" in all 20
(04:26; originals in ivory session scratchpad `p5/bodies.orig/`); 01–12's run tags and numbers still the old
round's until p5 runs are in.

## History: runner 4's final table (2026-12-03 04:19 UTC), superseded by the FINAL table above (its commit ids are the pre-04:21 ones)

**Source of truth:** fork `dev/mo-server` = **`f5a82640`** (pushed 2026-12-02 21:26:48 UTC as a fast-forward from
`caec0a8a`, after `srcP3` (lint, default members 306/0/9, gpu lib 314/77 ign., both client builds, clippy both
device sets + examples), `srcP3db` (`--workspace` with PostgreSQL 365 passed / 0 failed / 52 ignored in 12
binaries; nice_common `--features database` 5 passed; schema 0 errors; migration on main's schema ok; dumps equal)
and `srcP3dev` (every middle-out device test of the tree through CUDA and Vulkan on the RTX 3060, all "test result:
ok") had passed). **Base** `origin/main` `4c4432fa` (unchanged, ls-remote 04:10). **Series** `prs3/midout-01…20`,
local on ivory (`.worktrees/prs3`) and on eventeo's clone; NOT on the fork; no workflow dispatched; no PR.
`git diff --quiet f5a82640 prs3/midout-20-audit-extras` → equal. `cargo fmt --all --check` clean on all 20 (ivory);
attribute scan (doubled/orphaned) on every branch's changed `.rs` files: 0. All 21 descriptions in `bodies2/`
complete: `grep -c '⟨'` 0 in every file; overview 397 words.

Run ids are directories under eventeo `~/research/prs3/runs/` (M4: `~/claude/runs/` on mayalaran). Every run below
is on the commit in the table and passed: rc=0 everywhere except Vulkan device-test binaries that exit 139 after
"test result: ok" (p3d03, p3d05 ×2, p3d18b ×1; the known exit segfault) — and p3r14's Vulkan *client* exited 139
after recording its field (said in body 14). b = lint + default-member tests + gpu lib tests + both client builds
(+ clippy both device sets at 03–07, 16–20; + bench example clippy at 07, 19, 20); db = `--workspace` with
PostgreSQL + nice_common database tests + schema/migration/dump checks; d = device tests CUDA + Vulkan on the RTX
3060; w = the workflow's WGSL lint step; e = the bench; r = real API + DB + real clients CUDA/Vulkan on real
fields; M4 = Apple M4 macOS 27.2 Metal/WGSL.

| # | branch | commit | title | files, lines | checks (all passed) |
|---|---|---|---|---|---|
| 01 | `prs3/midout-01-coord` | `b07b8fd3` | midout: the field coordinate | 3, +664 | b `p3b01` |
| 02 | `prs3/midout-02-cpu-reference` | `35510114` | midout: the exact CPU reference of the join | 5, +1842 −2 | b `p3b02` |
| 03 | `prs3/midout-03-device-tops` | `d700baf9` | midout: base 64 on the device, the tops of a slice | 3, +1210 −5 | b `p3b03`; d `p3d03` |
| 04 | `prs3/midout-04-device-slice` | `7715e797` | midout: base 64 on the device, one slice | 3, +2861 −137 | b `p3b04`; d `p3d04` |
| 05 | `prs3/midout-05-device-field` | `b2bafb7a` | midout: base 64 on the device, whole fields | 5, +2026 −62 | b `p3b05`; d `p3d05` (incl. group128) |
| 06 | `prs3/midout-06-kernel-lint` | `709aa867` | midout: lint the base-64 kernels' WGSL in CI | 3, +140 −26 | b `p3b06`; w `p3w06`; d `p3d06` |
| 07 | `prs3/midout-07-bench` | `c6449451` | midout: the base-64 bench | 6, +849 −131 | b `p3b07`; d `p3d07`; e `p3e07`; M4 tests `p3m07` |
| 08 | `prs3/midout-08-wire` | `ff0e3dd0` | midout: the wire of the mode's endpoints (library side) | 2, +491 −2 | b `p3b08` |
| 09 | `prs3/midout-09-schema-queries` | `f506df64` | midout: the server's tables and queries | 6, +1048 | b `p3b09b`; db `p3db09b` |
| 10 | `prs3/midout-10-endpoints` | `1ac82fdc` | api: GET /claim/midout and POST /submit/midout | 11, +2555 −6 | b `p3b10`; db `p3db10b` |
| 11 | `prs3/midout-11-jobs` | `aa2ca265` | jobs: the middle-out pass | 9, +1460 −16 | b `p3b11`; db `p3db11b` |
| 12 | `prs3/midout-12-dev-server` | `1c55ad70` | midout: a development server for the mode's two endpoints | 6, +895 −7 | b `p3b12`; db `p3db12b` |
| 13 | `prs3/midout-13-client-mode` | `3c8ca797` | client: the midout mode (base 64) | 17, +2599 −32 | b `p3b13`; db `p3db13b`; r `p3r13b`; M4 2 fields `p3c13b` + API `p3a13b` |
| 14 | `prs3/midout-14-insert-script` | `393d2951` | midout: the insertion script and the operator's notes | 11, +2585 −3 | b `p3b14`; db `p3db14b`; r `p3r14` (base-64 insertion) |
| 15 | `prs3/midout-15-site` | `1ab92c21` | web: middle-out progress and credit on the site | 2, +70 −29 | b `p3b15`; db `p3db15b`; prettier + node --check on ivory (blob `7ba059a9`) |
| 16 | `prs3/midout-16-wide-slice` | `1cc22145` | midout: the wide device path, one slice | 5, +4305 −25 | b `p3b16b`; d `p3d16b` |
| 17 | `prs3/midout-17-wide-lint` | `76724dd8` | midout: lint the wide kernels' WGSL in CI | 2, +70 −4 | b `p3b17`; w `p3w17b`; d `p3d17` |
| 18 | `prs3/midout-18-wide-field` | `856a4dc6` | midout: wide fields, and base 65 in the client | 10, +1991 −104 | b `p3b18`; d `p3d18b`; r `p3r18` (base-65 insertion); M4 1 field `p3c18c` + API `p3a18c` |
| 19 | `prs3/midout-19-wide-bench` | `b6e39193` | midout: the wide bench | 7, +344 −10 | b `p3b19`; d `p3d19`; e `p3e19` (incl. `--narrow`) |
| 20 | `prs3/midout-20-audit-extras` | `1b97bc7f` | midout: the long audits, and compile them in just lint | 5, +488 −23 | b `p3b20`; d `p3d20`; M4 tests `p3m20c` |

Superseded runs (on commit ids that changed; do not cite): p3b09, p3db09–15, p3r13 (void, nothing inserted),
p3b16, p3d16, p3w17, p3d18, p3c13/p3a13, p3c18/p3a18, p3c18b/p3a18b, p3m20, p3m20b. Fixes this round: 09 (blank
line, cargo fmt) and 16/17 (`queue_batch` signature, cargo fmt); later branches re-parented on unchanged trees.
Field equality across devices: base-64 t0/t1 (CUDA, Vulkan on the 3060 in p3r13b and p3r14; Metal in p3c13b) and
base-65 t0 (CUDA p3r18; Metal p3c18c) give identical survivors and checked.

**Still running / left:** nothing of the series. eventeo stays on; `~/research/keep-up.prs` left in place. My
eventeo helpers: `m4api.sh`, `m4api2.sh`, `m4ins.sh`, `m4api_stop.sh`, `chain_fix*.sh`; worktrees `p3m4`, `p3m4i`,
`p3ins`; targets `t/p3m4`, `t/p3m4ins`. No container of mine left running (p3m-pg removed). Next (director): read,
then push `prs3/*` and dispatch the parity workflow per branch; the bodies' parity sentence then gets its run id.

## RUNNER 3 (final round, ADDENDUM-V2-2): history — the FINAL section above is current

The older sections below are history. Runner 2's table heads and "(same tree)" notes are stale; there is no
"Current table" for prs2 (the review was right). Every prs2 check is superseded: every branch's tree changes in
this round, and only this round's runs (`~/research/prs3/runs/` on eventeo) may be quoted.

**Decisions in force (ADDENDUM-V2-2):** one source commit on `dev/mo-server`; recut as `prs3/midout-01…20` in
`~/projects/nice/.worktrees/prs3` (prs/prs2 untouched; the two prs2 branches on the fork are just superseded); NOTHING
from the series is pushed, no workflow dispatched, no PR; the source commit alone is pushed (plain fast-forward)
after its checks incl. device tests. Old chains on eventeo: never kill, never edit, wait for the card.

**Source commit:** `f5a82640` (local in `.worktrees/mo-server`, and on eventeo's clone as `wip/mo-server-p3a`; NOT yet
on the fork). Contents: A1 (doubled `#[cfg(test)]`), A2 (`midout_audit.py` reads only what the dev server writes),
A3 (`mod.rs` top), A4 (the (4, 9, 6) coordinate is `K9`: const, tests `b64_k9_*`, prose; one sentence why 64/65
accept two: "Which digits a field fixes is not settled yet"; base-65 sentence true at the final tree), A5
(`client/src/main.rs` ClientMode doc), A6, A7 (both staged tests removed + mentions in `mod.rs`, `Cargo.toml`), A8
(fault setters/consts: "tests and the `midout-fault` build"), A9 (comments: the wide bench's `--pf-digits`), A10
(`expansion_bits_profile` removed), A11 (`insert_midout_field_rows` private; doc links → backticks), A12
(`--legacy-path` → `--n-range-paths`), A14, A15, A17 (`mod.rs:12`; workflow comment 16.4–29.4 min measured, ~33
estimated, with every middle-out device test), answer 10.2 (operator notes + migration header: section "Running the
tests that need a database"), answer 10.3 (`justfile` lint: `cargo check -p nice_common --tests --features
gpu,cubecl-spirv,midout-box-tests`; `Cargo.toml`/`mod.rs` tier-(c) text "CI compiles them in `just lint` and never
runs them"; in the series this goes in the LAST branch only, earlier branches keep "so CI never builds them").
**Not done:** A13 (`ClientMode::search()`'s `unreachable!`): ~20 callers of `search()` in `main.rs`/`bench.rs`
expect a `SearchMode`; removing it means an `Option` or a split type through them: more than 30 lines, so left (doc
says why it cannot be reached). A16: left; main's kernel modules carry the same style of list (`cubecl_join.rs`
kernel module ~20 allows, `cubecl_backend.rs` module-level list).

**eventeo, round 3:** scripts in `~/research/prs3/` (`cpu.sh`, `db.sh` (own container `p3-pg` 127.0.0.1:55436,
created/removed per run), `dev.sh` (+`cardwait.sh`: waits for old card chains PIDs 415390 420318 638495 638497 to
exit, no keep-up.smoke/prep/w4, no compute app on the 3060, then `flock card.lock`)); worktrees `p3cpu`, `p3db`,
`p3dev`; targets `t/p3cpu`, `t/p3db`, `t/p3dev`; logs `~/research/prs3/runs/TAG/rc.txt`.

**prs3 series (local only; also on eventeo's clone; M4 has 07 and 20 via a bundle)**, cut 18:00 by
`scratchpad` scripts (merge of each prs2 tree with the source change caec0a8a→f5a82640, conflicts → the branch's
side, then per-branch rules; the builder and rules are in ivory's session scratchpad
`/tmp/claude-1000/-home-claude/324735b8-5439-5545-8cc9-5971228cc742/scratchpad/p3/{build.py,fix.py}`, not kept).
`git diff --quiet f5a82640 prs3/midout-20-audit-extras` → equal (18:00). Attribute scan (doubled / orphaned): clean.

(Runner 3's table of prs3 ids removed: superseded by the FINAL table above.)

Commit messages: `scratchpad/.../p3/msg3/NN.txt` (all lines ≤ 72; 08, 13, 16, 17, 20 rewritten for B1/B3/A7/10.3).
Author stays `Claude <claude@example.com>` (C6 nice; a squash merge replaces it).

**Checks queued 18:00 on eventeo** (all `~/research/prs3/runs/<tag>/rc.txt`):
- `srcP3` → `srcP3db` (source f5a82640: lint, default-member tests, gpu lib tests, both client builds, clippy both
  device sets, bench examples clippy; then `--workspace` with PostgreSQL + nice_common integration) — PID 680573.
- `srcP3dev` (source device set CUDA + Vulkan, waits for the card) — PID 681389.
- `chain_cpu.sh` (PID 696124, after srcP3db): `p3bNN` for 01–20 = lint, test, gputest, build; + clippy (03–07,
  16–20); + benchclippy (07, 19, 20).
- `chain_db.sh` (PID 696126, after srcP3db): `p3dbNN` for 09–15 (own container `p3-pg`).
- `chain_dev.sh` (PID 696130, after srcP3dev; every job waits for the card): p3d03, p3d04, p3d05 (v2d05b's set incl.
  group128), p3w06 (CI's WGSL lint step on the 3060 via Vulkan), p3d07, p3e07 (bench: part field 77777 128 slices
  CUDA, Vulkan, `--host-tops` CUDA), p3r13 (real API + DB, base 64 inserted with 14's insertion script, real client
  CUDA + Vulkan one field each, jobs), p3r14 (same with 14's own script: the base-64 insertion check), p3d16, p3w17,
  p3d18, p3r18 (base 65 insertion + real client), p3e19 (wide bench: b65 field 13731 CUDA/Vulkan with --cpu-check,
  MIDOUT_STOP=3, `--base 64 --narrow`, `--pf-digits`), p3d19, p3d20.
- **M4** (`ssh justin@mayalaran`, `~/claude/scripts/p3_metal.sh`, logs `~/claude/runs/p3m07`, `p3m20`; bash PID
  15070 started 18:02): the parity workflow's first macOS step (`cargo test --release --features cubecl -p
  nice_common -- --ignored --nocapture`, wgpu→Metal) on 07 (c6449451) and 20 (2767802a). MSL step not run.
  The client on Metal (C8) is NOT run: the code's sentence ("checked only on an Apple M4 under macOS 27.2, through
  WGSL (the device tests and whole base-64 fields)") rests on older runs (NOTES-S3B); decide in the description
  (cite it as an earlier run, with its commit) or change the sentence — open.
- `--narrow` exists only in `midout_wide_bench` (no client option): run in p3e19.

**Bodies (`bodies2/prs3-midout-NN-<slug>.md`, 20 files + `bodies2/00-series-overview.md`, 397 words):** drafted
18:10 from prs2's bodies. Every "How it was tested" section is a stub naming its runs (`p3bNN`, `p3dNN`, `p3dbNN`,
`p3wNN`, `p3eNN`, `p3rNN`, `p3mNN`) with ⟨…⟩ to fill and a "⟨FILL … Then delete this line.⟩" first line.
Done in the drafts: B1 (08 "the wire" only; 13 describes `route` and the base-65 refusal), B3 (16 without the
lint; 17 new), B2 sentence + the review's reading map in 16 (line ranges checked on prs3-16: same up to 4278,
file 4281 lines), K9 sentence in 01, `--n-range-paths` in 12, C7 (10: "n-range `/submit`"; 15: a ⟨…⟩ asks for
the blob id of `web/index.html`), C9 (03: 16.4–29.4 min with the series' device tests, 52+41 tests from 11-29,
41+32 on 11-25), 20 rewritten (no staged tests; `just lint` compile). Still to do in bodies: C1 fill from runs;
C8 (13: the code says the join was checked on an M4 under 27.2 "through WGSL (the device tests and whole
base-64 fields)": cite p3m07/p3m20 for the device tests and say whole fields on Metal were not run this round,
or run two real fields on the M4 with an ssh forward to a local API); C10 (05 long: move its fault-test list
into a `<details>` block); 18's text on `client_bases`/the client test now that 65 is accepted (it replaces the
refusal asserts of 13–17); overview's ⟨…⟩. Earlier evidence that may be cited: fork parity run 46924834356 at
`caec0a8a` — Linux lavapipe job **success** (16:22–17:09 UTC), macOS job cancelled ("not run") — as "the final
code before the last cleanup commit" (that commit's files: see the source commit's list above); 05's sharing
numbers (RTX 3080, Vast, as its body says).

### What is left (runner 3, updated 19:01; in order) — see the Log's 19:01 entry for where the runs stand

1. Watch `srcP3` / `srcP3db` / `srcP3dev` (eventeo `~/research/prs3/runs/`). If any fails: fix in
   `.worktrees/mo-server` (amend is fine: `f5a82640` is not pushed), rebuild the series with the scratchpad
   `build.py` (or by hand: the per-branch rules are in the table above), kill ONLY my own chains (PIDs 696124
   696126 696130 on eventeo, 15070 on the M4 — check the PIDs first, never `pkill -f`) and re-queue.
2. When all three source runs pass: `git -C ~/projects/nice/.worktrees/mo-server push fork dev/mo-server`
   (plain fast-forward from `caec0a8a`; check `git ls-remote fork refs/heads/dev/mo-server` first); record the
   time here. Nothing else is pushed; no workflow dispatched.
3. Collect `p3b01…20`, `p3db09…15`, `p3d03…`, `p3w06/17`, `p3e07/19`, `p3r13/14/18`, `p3m07/20`; a failed check
   → fix the branch (new commit; re-parent later ones keeping their trees; tree of 20 must stay = source),
   re-run that branch's checks and every later branch whose commit id changed.
4. Fill every body from those runs (C1–C5, C8, C10), delete the ⟨FILL⟩ lines, check no ⟨ remains
   (`grep -c '⟨' bodies2/prs3-*.md bodies2/00-*.md`).
5. Replace this section's tables with the final one (branch, commit, title, lines added, each check with its run
   id), leave `~/research/keep-up.prs`, hand back.

## Design of the second cut

The method is the first cut's (each shared file = the source's file minus later branches' whole items; docs
naming a later thing trimmed and restored by the branch that adds it; the last branch touching a file makes it
byte-equal to the source). Practical shortcut: most new branches are an old branch's files plus the listed
changes, so start each file from `git show fork/prs/midout-<old>:<file>`, apply the source's wording commit
(`git diff 02b1916a 8fa1b88d -- <file>`) where its lines exist on that branch, then the changes below; check with
`git diff <new branch> 8fa1b88d -- <file>`, which must show only later branches' items.

| new | branch | from (old) | changes against the old branch(es) |
|---|---|---|---|
| 01 | `prs2/midout-01-coord` | o01 | none: tree = o01's (`29f3caef` reused as is; no new run needed; verified `runs/b01`) |
| 02 | `prs2/midout-02-cpu-reference` | o02 | `cpu.rs` test `b64_slice_vs_staged` removed (→ 19) |
| 03 | `prs2/midout-03-device-tops` | o03 | `gpu.rs` `MAXPOP` doc: "(the wide path must redo it)" cut (restored at 16); `gpu-parity.yml` Metal job's `timeout-minutes: 45` with its comment (the hunk o07 had) |
| 04 | `prs2/midout-04-device-slice` | o04 | `MAXPOP` doc cut as 03; `F_CHECK_N`, `F_PF_FIELD` and their arms (the `^ F_CHECK_N` term in the `toprec2` launch, the `field` parameter of `queue_batch` and its `F_PF_FIELD` arm) → 05; the source's wording at `gpu.rs` ~694 (`mod kernels` comment); `audit.rs` without `audit_sweep`, `audit_tops_scan` (and items only they use: `Ref`, `reference`, the `Write` import, doc lines naming the sweep/`AUDIT_OUT`) → 19; `mod.rs` tier-(c) text trimmed of "sweep", "out-of-memory", "the staged-reference tests" (restored at 19) |
| 05 | `prs2/midout-05-device-field` | o05 + o06 | one commit = o06's tree with: `F_CHECK_N`/`F_PF_FIELD` + arms (from 04); WITHOUT the host-tops arm of `field_run` (`GpuOptions::device_tops`, `queue`, the `else` arm; `device_tops: true` dropped from the tests' literals) → 07; `audit_oom_is_loud` → 19; body: what sharing is for, −3.1 % as measured (RTX 3080, Vast, one base, one session; `G2/BUILD-NOTES.md` §13), not called a speed-up |
| 06 | `prs2/midout-06-kernel-lint` | o07 | without the Metal timeout hunk (now in 03) |
| 07 | `prs2/midout-07-bench` | o08 | + the host-tops arm (`device_tops`, `queue`, `with_host_tops`); `examples/support/args.rs`: line ~76 comment naming `midout_fields` and line ~138 "not every example takes --digits" trimmed to the state at 07 (restored at 12) |
| 08 | `prs2/midout-08-route-wire` | o09 | `wire.rs` tests with the source's names (`EXAMPLE_CLAIM`, `example_claim_and_submission_read`) |
| 09 | `prs2/midout-09-schema-queries` | o12's diff, on n08 | `db_util/midout.rs` WITHOUT `submit_midout`, `MidoutSubmitted`, `MidoutSubmitError`, `internal`, `get_midout_submission_by_claim` and what only they use (→ 10), WITHOUT `plan_midout_base`, `insert_midout_base_rows`, `MidoutBasePlan`, `MidoutChunkPlan`, `MidoutBaseInserted`, `MIDOUT_TARGET_CHUNKS` (→ 14); `validate.rs` → 10 (its only caller is `submit_midout`); `mod.rs`/`coord.rs`/`wire.rs` docs as they read without the dev server and the client mode (n08's + the `midout_bases`/`midout_fields` table paragraph of `coord.rs`); NO CHANGELOG line; migration without the notes header (as o12); body: do not apply the migration yet |
| 10 | `prs2/midout-10-endpoints` | o13's diff | + `validate.rs`, `submit_midout` and its items; CHANGELOG: the API line; `mod.rs` top doc "n. The API stores its fields … [`validate`]." (no client-mode clause yet); `wire.rs` top doc with the API sentence and no `nice_client midout`, no coordinator line yet. `get_midout_submission_by_claim` has no caller anywhere in the source (not even at `8fa1b88d`): it comes here, and the body/hand-back flags it |
| 11 | `prs2/midout-11-jobs` | o14's diff | CHANGELOG: the jobs line; `midout_jobs.rs:446` ERROR line WITHOUT "(see the operator notes)" and `jobs/tests/midout_pass.rs:463` to match (both restored at 14) |
| 12 | `prs2/midout-12-dev-server` | o10's diff | coordinator and audit script with the source's wording; `args.rs` comment lines restored as o10; `mod.rs`, `wire.rs` coordinator lines |
| 13 | `prs2/midout-13-client-mode` | o11's diff | CHANGELOG: the client-mode line (first line under Unreleased); `mod.rs`/`wire.rs` client clauses as the source |
| 14 | `prs2/midout-14-insert-script` | o15's diff | + `plan_midout_base`, `insert_midout_base_rows` and their items; ERROR pointer restored; CHANGELOG: insert line; `coord.rs` `is_searched_by_clients` doc WITHOUT the sentence "Bases 68–70 have a default coordinate but no client searches them." (false while `CLIENT_BASES = [64]`; restored at 17) |
| 15 | `prs2/midout-15-site` | o16 | CHANGELOG: site line (same as o16's except the wording) |
| 16 | `prs2/midout-16-wide-slice` | o17 | WITHOUT shared parents (`wanc_kernel`, `WAnc`, `ANC_LISTS`, `anc_cap`, `build_anc`, `anc_for`, the `shared` argument of `queue_prep` and its arm, `F_SKIP_ANC`, `F_ANC_DROP`, `F_ANC_SPLIT`, the shared cases of the slice tests, `MIDOUT_WIDE_SHARE`) → 17, by the subtraction o04–o06 used (unshared arm only); `F_CHECK_N`, `F_PF_FIELD` + arms → 17; fault docs of `F_PF_DROP`, `F_BAD_PARENT` trimmed of "only the sampled check sees it" / "the field run's slices" (restored at 17); `wide_slice_vs_staged` → 19; the source's wording in `gpu_wide.rs` (module table line, `set_prefilter_b2` doc: that one is at 17 if `set_prefilter_b2` is) ; `MAXPOP` "(the wide path must redo it)" restored here |
| 17 | `prs2/midout-17-wide-field` | o18 | + shared parents and the F_ items from 16; CHANGELOG: base-65 line; `coord.rs` sentence restored; body: "What a wgpu device should expect: the Vulkan row's counts" |
| 18 | `prs2/midout-18-wide-bench` | o19 | `midout_wide_bench.rs` with the source's wording |
| 19 | `prs2/midout-19-audit-extras` | — | the tests the plan kept out of the series: `audit_sweep`, `audit_tops_scan` (+ `Ref`, `reference`, docs), `audit_oom_is_loud`, `b64_slice_vs_staged`, `wide_slice_vs_staged`, and the doc words trimmed for them; all test-only (`midout-box-tests`), no new code; the maintainer can decline it. **After 19 the tree must equal `8fa1b88d`.** |

**CHANGELOG** (source order under `## Unreleased`, each line inserted at its place so that the end state is the
source's): client mode (13), API (10), jobs (11), insert script (14), site (15), base 65 (17). No line on 01–09, 12,
16, 18, 19.

**Decided here (not in the brief):**
- `audit.rs` stays whole in 04/05 (the review recommended a branch of its own; the brief's order has none). Its
  sweeps go to 19.
- `client/src/midout_route/tests/local_api.rs` stays with the insertion script (14), as in the first cut.
- "Sweeps" for 19 = `audit_sweep` and `audit_tops_scan` (the two that write `AUDIT_OUT`); the other tier-(c) audits
  (partition, key and group independence, group vs single, `audit_faults`) stay with the device path.
- `route.rs` stays at 08 (the brief's order); its body says it has no caller until the client mode and no test
  of its own.

**Verification needed per new branch** (a branch whose tree equals a verified first-cut tree needs no run):
01 none (= o01). 02 CPU (`verify.sh`). 03 CPU + clippy (`chk2.sh`) + `tbin.sh` + `dev.sh` tops test (cheap;
device code differs from o03 only by a comment, run anyway). 04 CPU + clippy + device (o04's `d04` set). 05 CPU +
clippy + device (o05's `d05` set and o06's `d06` set). 06 CPU + `wgsl.sh`. 07 CPU + clippy + `bench.sh` + `dev.sh
cubecl_midout_timing_stop_is_refused` (+ a host-tops field case if one exists in the tests). 08 CPU + clippy.
09–11 CPU + `db.sh` (`--workspace`, PostgreSQL). 12 CPU + `coord.sh`. 13 CPU + client tests + `real2.sh`. 14 CPU +
`db.sh` + `stack.sh`. 15 prettier/`node --check` on ivory (Rust tree = 14's). 16 CPU + clippy + `wgsl.sh` + device
(o17's `d17b` set, unshared only). 17 CPU + clippy + device (o18's `d18` set + `wide_slices_equal_cpu` with
`MIDOUT_WIDE_SHARE=1`) + `real65.sh`. 18 CPU + `benchw.sh`. 19 CPU + clippy with `midout-box-tests` (its tests need
staged data, hours, or fill the card: compiled and linted, not run; say so).

**Bodies (`bodies2/`):** from the first cut's `bodies/` plus every fix of `REVIEW.md` and `BRIEF-V2.md`: tests named
exactly ("`cargo test --release` (default members: `nice_client`, `nice_common`)"; `--workspace` only on 09–11
and 14); the fork's parity workflow runs the ignored device tests on lavapipe and on Metal, with this branch's
run id and result (cancelled macOS = "not run"); server branches: CI has no database and never runs `nice_api`'s
or `nice_jobs`' tests, plus the exact command that ran them; device branches: "Not yet run at 64 lanes." and the
request for the RX 9070 XT run (04, 05); no process words ("proposal", "earlier draft", "the source", plans,
stages, reviews) and no later branch.

## Table of branches as runner 1 left it

Removed (prs2 ids, superseded): the FINAL table at the top is the only table.

## Decisions taken while cutting (beyond the design above)

- `audit.rs` moves whole from 04 to 05: once the sweep and the tops scan go to 19, nothing of it is left at 04
  but the coordinate-partition tests, which go with it to 05. 04's fault-bit comments "set by the audit's tests only
  (…`AUDIT_FAULTS`)" are cut to `#[allow(dead_code)]` (no test sets a fault bit at 04); 05 restores them. At 05,
  `audit.rs` has the source's module doc cut to "fault injection…", `audit_slices` is
  `cfg(all(cubecl-cuda, midout-box-tests))` (its tier-c CPU-only user went to 19), and the `AUDIT_THREADS`/`AUDIT_OUT`
  doc goes with the sweep; 19 restores all of it.
- Host-tops arm of `field_run` moved from 05 to 07 (`GpuOptions::host_threads`, `device_tops`, `queue`, the `else` arm,
  the `AtomicUsize`/`mpsc` imports; the device arm is de-indented at 05/06 and re-indented at 07; the tests' literals
  lose `host_threads: 1, device_tops: true,` at 05/06). 07's `gpu.rs` = the source's except `MAXPOP`'s "(the wide path
  must redo it)", restored at 16.
- Wide memory tests (`wide_oom_is_loud`, `wide_field_oom_is_loud`) go to 19 with `audit_oom_is_loud` ("the memory
  test"). 16 keeps `run_slice_with`'s `probe` argument (the sampled check's device half; no caller passes it until 17;
  removing it would change the signature): its doc no longer names the sampled check, but one runtime error string
  in that block still says "sampled check of slice" (left; flag it in 16's body if asked).
- `mod.rs` "# Tests" bullets: every branch's text is rewrapped to 78 columns (join each bullet, drop the 19-only
  phrases, `textwrap` at 72 after the 6-column prefix; the helper scripts were in ivory's session scratchpad and are
  not kept); 19 puts back the source's wrapping.
- `examples/support/args.rs`: 07 drops both `#[allow(dead_code)]` lines (only `midout_bench`, which uses `flag` and
  `digits`); 12 restores both. **Flag for the director:** the source's `#[allow(dead_code)] // not every example
  takes --digits` is stale (all three examples take `--digits`).
- **Flag for the director:** `db_util::midout::get_midout_submission_by_claim` has no caller and no test anywhere at
  `8fa1b88d`; it rides with the endpoints (10), whose commit message names it.
- `coord.rs` sentence "Bases 68–70 have a default coordinate but no client searches them." is absent at 14–16 and
  restored at 17; the 09 paragraph on `midout_bases`/`midout_fields` (tables) arrives at 09 without "a submission's
  nice numbers are checked with `Coord::field_contains`" (restored at 10).
- `midout_jobs.rs` ERROR line and `jobs/tests/midout_pass.rs:463` lack "(see the operator notes)" at 11–13; 14
  restores both.
- Left as is (judged not a forward reference): `common/tests/midout_queries.rs` "as the API's bound statement runs"
  at 09 (the API crate exists on main).

## What is left (in order; runner 2's version, 17:28 — supersedes runner 1's list)

1. Wait for the runs in the table's "still to come" column (eventeo `~/research/prs/runs/<tag>/rc.txt`; device logs
   `dev_*`; Vulkan `rc=139` after `test result: ok` = known exit segfault). Card order: `v2d05b` (running) →
   `v2w06b` → 17's chain (`v2c17`, `v2d17`, `v2d17s`, `v2r17`) → `v2e18` → `v2c19` → `v3d16`, `v3w16`. CPU: old chain
   (`v2b08`, `v2b09`+`v2db09`, then wasted old-tree runs …); v3chain (`v3b13`, `v3x13`, `v3b14`, `v3db14`, `v3st14`,
   [`v3b16`, `v3c16` void], `v3b17`, `v3c17`, `v3b18`, `v3e18`, `v3b19`, `v3c19`) then v3chain04 (`v3b04`,
   `v3c04`); v3chain16 CPU (`v3c16b`, `v3b16b`) now. Estimated end of everything: about 21:30–22:30 UTC (the
   machine runs 3–4 cargo jobs at once; `group128` took 2,895 s CUDA / 2,048 s Vulkan in the old `v2d05`).
2. Fill each body's ⟨…⟩ and remove its PENDING line from those runs (numbers exactly; for † runs keep the
   sentence that names the commit and what differs). 05: device lines from `v2d05b` (also `group128` times). 16:
   device lines from `v3d16` (the body's numbers are the first cut's; check them). 17/18: replace the table times
   and sampled slices with `v2r17`/`v2e18`'s.
3. If a check fails: fix the branch locally (new commit; re-parent the later ones keeping their trees, as
   `fix04.py`/`fix16.py` in runner 2's scratchpad did: read-tree, hash-object, commit-tree, update-ref), re-check,
   keep 19's tree = `caec0a8a`.
4. Do NOT push 03–19 and dispatch no workflow (ADDENDUM-V2-1 §2): when all checks are in and all bodies final,
   update this file, leave `~/research/keep-up.prs`, hand back. The director then has a reviewer read the local
   branches; pushes and parity runs come after.
5. After the reviewed push of 19: `git fetch fork && git diff --stat fork/dev/mo-server fork/prs2/midout-19-audit-extras`
   (empty), `git ls-remote fork refs/heads/dev/mo-server` = `caec0a8a`, then `rm ~/research/keep-up.prs`.

## Log (newest first)

- 17:30 runner 2: `v3c16b` — clippy `-D warnings` clean on the fixed 16 with `cubecl-cuda,midout-box-tests` and
  `cubecl-spirv`. Runner 2 hands back here (context); the successor continues from "What is left".

- 17:28 runner 2: 16 found broken and fixed (`8098ad53`), 17–19 re-parented; v3chain16.sh queued (PID 638495).
  Bodies final: 01, 02, 03, 07, 10, 11, 12 (15 once 14 is). eventeo on, `keep-up.prs` kept, nothing pushed but
  `dev/mo-server` `caec0a8a`, no workflow dispatched, no pull request.

- 16:58 runner 2: results in. `v2b04` (old 04 tree): lint, 261, gpu 293/68 ign., builds ok. `v2b05b` (05's tree): lint,
  261, gpu 294/70 ign., builds ok; `v2c05b` clippy both ok (the restored `chk23.sh` worked, head `d21ce2c5`);
  `v2d05b` test binaries built (device run still queued). `v2b06b` (06's tree): lint, 261, gpu 294/71 ign., builds
  ok. `v3b10` + `v3db10` (10's tree): lint, 278, gpu 311/72 ign., builds; `--workspace` with PostgreSQL 334 passed /
  47 ign., integration 4, migration and dump equal: **10 fully checked**. 07: `v2c07` clippy ok, `v2d07`
  timing-stop test CUDA + Vulkan ok, `v2e07` bench clippy/builds/--help ok and part field 77777 (128 slices)
  CUDA, Vulkan and `--host-tops` CUDA all survivors 1,507,255,587 / checked 43,284,600. **Every line of `v2c07`,
  `v2d07`, `v2e07` is doubled: two `q07.sh` chains ran at once (runner 1 thought the first had died), so two
  device jobs shared the card 16:44–16:53.** Counts are unaffected; the times are not usable (body 07 quotes none).
  `v2c08` clippy ok. `v2r13` (real2) running from 16:57. Old `v2d05` (superseded tree) finished its device set.

- 16:19 runner 2: **`dev/mo-server` = `caec0a8a` on the fork** (fast-forward from `8fa1b88d`, pushed 16:19 after its
  checks): `srcA` (lint ok; gpu lib 314 passed / 77 ignored; both client builds ok; its database steps void, see
  15:43) and `srcB` (`cargo test --release --workspace` with PostgreSQL: 365 passed, 0 failed, 52 ignored, 12
  binaries, no skips; nice_common `--features database` integration: 5 passed). This is the new source of truth.

- 15:43 runner 2: `srcA`'s database tests did not run against a database: my `src.sh` created `prs_srcA` unquoted
  (PostgreSQL made `prs_srca`) and pointed the tests at `prs_srcA` (`dbtest` rc=101, 8 failed, all "database does
  not exist"). Not a code result. `srcA` continues (gputest, builds valid). Re-run of the database part:
  `~/research/prs/srcdb.sh wip/mo-server-caec srcB` (PID 493716; own container `src-pg` on 127.0.0.1:55434,
  created and removed by the script; db `prs_srcb`; worktree `mosrc-db`, target `t/mosrc-db`). The `v3` scripts'
  tags are lowercase, so they are not affected. Push of `caec0a8a` waits for `srcA` (lint ok, gputest, builds) and
  `srcB`.

- 15:21 runner 2: 04 fixed (duplicate attribute), 05–19 re-parented; all 19 bodies drafted in `bodies2/` with ⟨…⟩/PENDING markers; `srcA` lint ok 15:17, tests running.

- 15:14 runner 2: source commit `caec0a8a` made (local + eventeo only); 10–19 rebuilt; checks `srcA` then `v3chain` queued (CPU, own worktree/target/PostgreSQL, parallel to the old chains at nice 12, 3 jobs). Nothing pushed to the fork, no workflow dispatched.

- 15:07 runner 1 hands over (context). Source `dev/mo-server` still `8fa1b88d`, `origin/main` still `4c4432fa`
  (`git ls-remote` 14:41; recheck). `v2b03` at 15:04: lint ok, tests 261 (default members), gputest and builds still
  running; when they pass, 03 can be pushed (its clippy and device runs passed). eventeo left on, `keep-up.prs` kept,
  my queued chains running (PIDs above). No pull request opened; nothing force-pushed; `origin` untouched.
- 15:05 runner 1: all 19 cut on ivory; 19's tree = `8fa1b88d`. 01, 02 pushed to the fork (parity runs
  46910181031, 46910187559 queued). Runs queued on eventeo as above. `e2e-pg` is stopped now; the CPU chain starts
  it before `v2db09` and before `v2db14` and stops it after `v2db11` and after `v2st14`. Bodies not started.
- 14:41 runner 1 of the second cut started; source `8fa1b88d`, main `4c4432fa`; eventeo up, `keep-up.prs`
  touched 14:44 (`keep-up.director` exists, not mine), RTX 3060 idle. STATE2 design written before any cut.

- 18:09 runner 3: **p3m07 done** (M4, macOS 27.2, `c6449451`): build 126 s; `cargo test --release --features cubecl
  -p nice_common -- --ignored --nocapture` rc=0, 234 s, 47 passed / 0 failed in 5 binaries (6 of them `midout`
  tests), device "Apple M4 (Metal, wgpu<wgsl>)". p3m20 runs next on the M4.
- 18:14 runner 3: **p3m20 done** (M4, `2767802a`): same command, rc=0, 52 passed / 0 failed in 7 binaries.
  `srcP3` lint rc=0 (1049 s, includes the new `cargo check ... midout-box-tests` step) at 18:09.
- 19:01 runner 3: **srcP3 (f5a82640) all green**: lint rc=0 (1049 s; includes the new box-tests `cargo check`);
  default members 306 passed / 0 failed / 9 ignored (8 binaries); gpu lib 314 passed / 77 ignored; client builds
  gpu and gpu,cubecl-spirv ok; clippy -D warnings cubecl-cuda,midout-box-tests ok, cubecl-spirv ok, examples
  cubecl,midout-bench ok. **srcP3db** started 18:59: schema.sql 0 errors, migration on main's schema rc=0, dumps
  equal (0 lines); `--workspace` tests running. **srcP3dev**: both test binaries built (cuda 18:12, spirv 18:20);
  waits for the card (old chains: v2d05b group128 Vulkan, then v2w06b, the 17 card chain, v3d16 — expected free
  ~21:30–22:30). The chains chain_cpu/db start after srcP3db; chain_dev after srcP3dev.
  Runner 3 hands back here (context). `f5a82640` NOT pushed: it waits for srcP3db and srcP3dev (ADDENDUM-V2-2 §1).
  No prs3 branch pushed, no workflow dispatched, no PR; nothing killed; keep-up.prs in place.
- 19:04 runner 4 started (ADDENDUM-V2-3 in force). srcP3 green (above); srcP3db `--workspace` running; srcP3dev
  waits for the card. C8 run started (ADDENDUM-V2-3 §1): the M4 builds the client at 13 (`61f5d109`;
  `~/claude/scripts/p3_client.sh 61f5d109 p3c13`, M4 PID 18425, logs `~/claude/runs/p3c13`). The API for it
  runs on **eventeo, not ivory** (reading the credentials of ivory's `midout-dev-pg` was refused by the harness;
  so the NOTES-S3B pattern): `~/research/prs3/m4api.sh prs3/midout-13-client-mode p3a13
  prs3/midout-14-insert-script` (PID 791546; CPU only, nice 15, 2 jobs; worktree `p3m4`, targets `t/p3m4`,
  `t/p3m4ins`; own container `p3m-pg` 127.0.0.1:55438; nice_api 13 on 127.0.0.1:18692, PID in
  `runs/p3a13/api.pid`; stop + record with `m4api_stop.sh p3a13`). Forwards from ivory (as NOTES-S3B):
  ivory 127.0.0.1:18625 → eventeo 127.0.0.1:18692 (-L), mayalaran 127.0.0.1:18605 → ivory 127.0.0.1:18625 (-R).
  Fresh database: the claim order is `(base_id, id)`, so the M4 gets fields 1 and 2, the same two that p3r13's
  CUDA and Vulkan clients get on their fresh database: that is the comparison.
- 19:26 runner 4: **defect in runner 3's `realapi.sh` found and fixed before it ran**: for p3r13 (REF 13, INSREF
  14) it built 14's insertion script against 13's `nice_common`, which lacks `plan_midout_base`,
  `insert_midout_base_rows`, `OPERATOR_NOTES`, `Coord::is_searched_by_clients` (found by my `m4api.sh`, same
  construction: `runs/p3a13/ins_build.txt`, rc=101). `realapi.sh` now builds the script against INSREF's own tree
  (worktree `p3ins`); file edited 19:26 while no `realapi.sh` ran (chain_dev still waits for srcP3dev), original
  kept in ivory scratchpad `p4/realapi.orig.sh`. p3r14/p3r18 unaffected (INSREF = REF). For p3a13 the script is
  built by `m4ins.sh` (worktree `p3m4i`). site check on ivory 19:06: `web/index.html` blob `7ba059a9` at 15 (= at
  20): prettier 3.3.3 --check ok, `node --check` module ok. M4 client at 13 built 19:05 (122 s, sha256 431b3d1e…).
  nice_api 13 built on eventeo (890 s), running PID 824746 on 127.0.0.1:18692. C10 done in body 05.
- 19:38 runner 4: **srcP3db (f5a82640) green**: schema.sql 0 ERROR; migration on main's schema rc=0; dumps equal
  (0 lines); `cargo test --release --workspace` with PostgreSQL rc=0 1926 s: 365 passed / 0 failed / 52 ignored in
  12 binaries, no skips; nice_common `--features database --test '*'`: 5 passed / 0 failed. p3-pg removed 19:36.
  chain_cpu / chain_db start now. `f5a82640` still waits for srcP3dev (card). p3a13: insertion (14's script, own
  nice_common) 19:32: 262,144 fields / 100 chunks / `midout:4,8,5`, second insertion refused rc=1. Forwards opened
  from ivory 19:32 (ssh PIDs 2694464 -L, 2694465 -R; pids in ivory scratchpad `p4/tun*.pid`). M4 runs 2 fields
  from 19:32 (`~/claude/scripts/p3_real.sh p3c13 2`). NOTE: `ssh justin@mayalaran 'cmd'` returns exit 0 whatever
  cmd returns: test remote state by output, not by exit code.
- 19:42 runner 4: **C8 base 64 done on the M4** (`p3c13`, client `61f5d109` `--features cubecl`, Metal/WGSL,
  macOS 27.2; API `p3a13` nice_api 13 on eventeo): run 1 rc=0 field t0 claim …000 242.24 s survivors 47956803400
  checked 1376600006 slices 4096 nice [] → submission 1 canon; run 2 rc=0 field t1 claim …001 234.82 s survivors
  48153982105 checked 1382847834 → submission 2 canon. DB: check_level 1 ×2, 0 ×262142. API stopped 19:42 (by
  PID), p3m-pg removed. To compare with p3r13 (CUDA t0, Vulkan t1). Body 13 has the bullet (one ⟨⟩ for the
  comparison). Next: `m4api2.sh prs3/midout-18-wide-field p3a18 prs3/midout-18-wide-field 65` (PID 844129,
  same port 18692; forwards left open), then the M4 client at 18 (`bin/p3c18`, built by the queued
  `p3_client.sh d0672576 p3c18`) one base-65 field (an M4 b65 field took ~309 s on 11-27, under 30 min).
- 19:52 runner 4: **C8 base 65 done on the M4** (`p3c18`, client `d0672576` cubecl, 133 s build; API `p3a18`
  nice_api 18 + 18's insertion script, base 65: 274,625 fields / 100 chunks): run rc=0 313 s, field t0 claim …000
  311.76 s survivors 69504455263 checked 2219452781 slices 4225 nice [] → submission 1 canon. API stopped by PID,
  p3m-pg removed, ivory forwards closed by PID 19:52. Compare with p3r18's CUDA field (t0). Body 18 bullet added
  (one ⟨⟩); its "not run against a database" sentence replaced.
- 21:26 runner 4: **srcP3dev (f5a82640) green** on the RTX 3060 (card free 20:07, done 21:19): CUDA and Vulkan each
  pass `cubecl_midout_` (9), gpu_slices_equal_cpu, field_parent_sharing (2), field_only_defect (2),
  check_input_defect (2), transpose_bit (2), counter_wrap (2), accounts_faults (1), field_485_equals_496 (2),
  wide_slices_equal_cpu, wide_faults, wide_field_parent_sharing, wide_field_only_defect, wide_check_input_defect,
  wide_transpose_bit, wide_counter_wrap, wide_field_485_equals_496 (1 each): every line "test result: ok", 0
  failed. Three Vulkan rows rc=139 after "test result: ok" (field_485, wide_check_input, wide_field_485): the
  known exit segfault of the Vulkan test binary (AUD2/NOTES-NOTES.md:54). **`dev/mo-server` = `f5a82640` on the
  fork, pushed 21:26:48 as a fast-forward from `caec0a8a`** (ls-remote checked before and after). chain_dev starts.
- 21:28 runner 4: bodies filled so far from this round's runs: 01 (`p3b01`), 02 (`p3b02`), 03 (`p3b03`, `p3d03`):
  no ⟨ left in them. 15's site line filled (blob `7ba059a9`). Fill helpers in ivory scratchpad
  `p4/fill.py NN…` (CPU + database bullets from `p3bNN`/`p3dbNN`, refuses on any rc≠0 or skip) and
  `p4/devsum.sh TAG` (device rows + test names). p3db09–15 all finished by 21:26 (to check per body).
- 22:24 runner 4: p3b01–08, p3d03, p3d04, p3db09–15 all done and green (rc=0; Vulkan 139 after ok only). Bodies complete (no ⟨): 01, 02, 03, 04. CPU bullets filled: 05–08. p3d05 running on the card.
- 22:26 runner 4: **p3b09 lint FAILED** (`cargo fmt --check`: a blank line after `impl MidoutFieldRecord {` in
  `common/src/db_util/midout.rs`, only in 09's tree; 10–20 do not have it). Fixed: **09 = `f506df64`** (the line
  removed, same message), 10–20 re-parented with `git commit-tree` on their unchanged trees (each
  `git diff --quiet old new` empty; 20 still equals `f5a82640`). Old → new: 09 25c88d0f→f506df64, 10
  b7eeceb7→1ac82fdc, 11 0f2cd4d2→aa2ca265, 12 738ede34→1c55ad70, 13 61f5d109→3c8ca797, 14 d52bcd02→393d2951, 15
  03746fce→1ab92c21, 16 33d13726→c6f66fdd, 17 83a9508c→09c1ddba, 18 d0672576→40ca588c, 19 ea5fa378→bffa7f8f, 20
  2767802a→8d9062e2 (list: ivory scratchpad `p4/recut.txt`, also eventeo `~/research/prs3/recut.txt`). Local refs
  moved (ivory); eventeo's clone: new commits pushed as `wip/p3fix-NN`, then `git branch -f` there (no
  force-push anywhere). chain_cpu and chain_dev resolve branches by name, so p3b10–20 and every device run from
  here use the new commits. Re-runs queued (`chain_fix.sh`, PID 1031281): p3db09b…p3db15b now (the old p3db09–15
  were on old commit ids), then p3b09b after chain_cpu. Old p3db09–15, p3c13/p3a13, p3c18/p3a18, p3m20: superseded
  by id (same trees except 09). Redone: API `p3a13b` (m4api2.sh fixed to build the script against its own tree, and
  to try a second insertion), M4 `p3c13b`, `p3c18b` (client builds) and `p3m20b` (Metal tests at 8d9062e2).
  Bodies: old ids replaced by new ones.
- 22:55 runner 4: M4 redone on the new ids. `p3m20b` (8d9062e2, Metal/WGSL, macOS 27.2): build 140 s, `cargo test
  --release --features cubecl -p nice_common -- --ignored --nocapture` rc=0 199 s, 52 passed / 0 failed in 7
  binaries (device "Apple M4 (Metal, wgpu<wgsl>)"). `p3c13b` (3c8ca797, 123 s build) + API `p3a13b` (nice_api
  3c8ca797, insertion 393d2951 against its own tree: 262,144 fields, second insertion refused rc=1): field t0
  242.21 s survivors 47956803400 checked 1376600006; t1 234.55 s survivors 48153982105 checked 1382847834; both
  canon (submissions 1, 2). `p3c18b` (40ca588c, 133 s) + `p3a18b` (base 65, 274,625 fields, second insertion
  refused): b65 field t0 310.25 s survivors 69504455263 checked 2219452781 slices 4225 canon. APIs stopped by PID,
  p3m-pg removed, ivory forwards closed by PID. Counts equal the first M4 runs (p3c13/p3c18) exactly. Bodies 13
  and 18 cite p3c13b/p3a13b and p3c18b/p3a18b, each with one ⟨⟩ left for the comparison with p3r13 / p3r18.
- 22:56 runner 4: bodies complete (no ⟨): 01–07 except 06 (one ⟨ for p3d06). **06 had no device run in chain_dev**; queued `chain_fix2.sh` (eventeo PID 1066312): after chain_dev.done, `dev.sh 06 p3d06 cubecl_midout_ gpu_slices_equal_cpu`. p3d05, p3w06, p3d07, p3e07 green (Vulkan 139 after ok only: p3d05 field_only, check_input). p3r13 running.
- 23:27 runner 4: **CORRECTION to my 19:26 entry: the `realapi.sh` fix was NOT uploaded then** (my command's
  `grep -c` returned 1 on a zero count and the `&&` chain stopped before `scp`). So **p3r13 is void**: 14's script
  failed to build against 13's tree (rc=101), nothing inserted, both clients found nothing to claim (rc=0 in 1 s
  and 0 s, no submission). The fix is uploaded now (23:27, `grep -c WI/common` = 1; no realapi.sh was running).
  Re-run queued: `chain_fix3.sh` (PID in `runs/chain_fix3.nohup`): after chain_fix2 → `realapi.sh 13 p3r13b 64 14`.
  **p3r14 (393d2951) done**: insertion 262,144 fields / 100 chunks, second refused rc=1; CUDA client rc=0 69 s,
  field t0 68.87 s survivors 47956803400 checked 1376600006 (= M4 p3c13b t0); Vulkan client field t1 61.06 s
  survivors 48153982105 checked 1382847834 (= M4 t1), recorded canon, then **the Vulkan client process exited
  rc=139** after "1 field(s) searched and recorded" (the exit segfault NOTES-S3C item 4 recorded for the Vulkan
  client; a user sees a non-zero exit). jobs rc=0. Bodies must say so.
- 23:28 runner 4: bodies 10, 11 complete (p3b10/11 + p3db10b/11b, new commits). Filler now uses p3b09b for 09 and p3dbNNb for 09–15. Expected ends: chain_cpu ~03:00, chain_dev ~02:00, then p3d06, p3r13b, p3b09b (~03:30).
- 00:15 runner 4: **p3b16 lint FAILED** (`cargo fmt --check`: `gpu_wide.rs:3387`, `queue_batch`'s signature fits on
  one line after the subtraction; 16 and 17 only). `cargo fmt --all --check` run on ivory on all 20 branches
  (no build): only 16 and 17 differed. Fixed by `cargo fmt` (1+/7−, that hunk only): **16 = `1cc22145`**, **17 =
  `76724dd8`**; 18–20 re-parented on unchanged trees: 18 `40ca588c`→`856a4dc6`, 19 `bffa7f8f`→`b6e39193`, 20
  `8d9062e2`→`1b97bc7f` (20 still = `f5a82640`; list `p4/recut2.txt`, eventeo `recut2.txt`). Refs moved on ivory
  and on eventeo (wip/p3fix2-NN + `git branch -f`). chain_cpu/chain_dev from here use the new ids (p3r18, p3e19,
  p3d19, p3d20, p3b17–20). Superseded by id: p3d16, p3w17, p3d18 (old 18 id, same tree), p3b16 — re-runs queued:
  `chain_fix4.sh` (PID 1143866; after chain_fix3: p3d16b, p3w17b, p3d18b), `chain_fix5.sh` (PID 1143867; after
  chain_fix: p3b16b). M4 runs at 18 (p3c18b/p3a18b) and 20 (p3m20b) are on old ids again: redo once 16–20's
  CPU checks are green (p3c18c/p3a18c, p3m20c). Bodies' ids replaced.
- 01:25 runner 4: chain_cpu done: p3b17–20 green on the new ids (76724dd8, 856a4dc6, b6e39193, 1b97bc7f); bodies'
  CPU bullets 12–15, 17–20 filled. p3b09b, p3b16b pending. **17 had no device run queued**: `chain_fix6.sh`
  (PID 1195845; after chain_fix4: `dev.sh 17 p3d17 cubecl_midout_ wide_slices_equal_cpu`). M4 redone on the new
  ids: `p3m20c` (1b97bc7f): build 140 s, 52 passed / 0 failed in 7 binaries, 174 s (body 20 filled); `p3c18c`
  (856a4dc6, 132 s, binary sha256 identical to p3c18b's) + API `p3a18c` (base 65, second insertion refused):
  field run started 01:24 (forwards PIDs in `p4/tun*.pid`).
- 01:30 runner 4: `p3c18c`/`p3a18c` (856a4dc6): b65 field t0 311.57 s survivors 69504455263 checked 2219452781 slices 4225, canon; API stopped by PID, p3m-pg removed, forwards closed by PID. Body 18 cites p3c18c/p3a18c/p3m20c. M4 work for this round is complete.
- 02:31 runner 4: green: p3b09b (f506df64: lint, 267/0/9 in 7, gpu 300/72 ign., builds), p3b16b (1cc22145: lint,
  306/0/9 in 8, gpu 314/73 ign., builds, clippy both), p3r18 (856a4dc6: base 65 inserted, second refused; CUDA
  t0 104.18 s survivors 69504455263 checked 2219452781 = M4 p3c18c; Vulkan t1 98.05 s 69609136709/2222831066;
  both canon, both clients exit 0; jobs ok), p3e19 (b6e39193: all steps rc=0; b65 13731 CUDA/Vulkan/--pf-digits
  same counts, sampled check equal; MIDOUT_STOP=3 ok; --narrow wide = narrow counts), p3d19 (9 tests both
  runtimes). Bodies complete: 09, 10, 11, 12, 14, 15, 19; 18 waits for p3d18b; 13 for p3r13b; 06 for p3d06; 16
  for p3d16b; 17 for p3w17b, p3d17; 20 for p3d20.
- 03:32 runner 4: green: p3d20 (1b97bc7f, 9 tests both runtimes), p3d06 (709aa867, 4 cubecl_midout_ + gpu_slices both runtimes), **p3r13b** (3c8ca797, 14's script against its own tree: 262,144 fields, second refused; CUDA t0 65.22 s 47956803400/1376600006, Vulkan t1 60.34 s 48153982105/1382847834 = M4 p3c13b; both canon; both clients rc=0; jobs ok). Bodies complete: 01–15, 19, 20 and the overview (397 words). Left: 16 (p3d16b), 17 (p3w17b, p3d17), 18 (p3d18b).
- 04:19 runner 4: p3d18b (856a4dc6, all 11 filters both runtimes; Vulkan 139 after ok once) and p3d17 (76724dd8) green; bodies 16, 17, 18, 08 completed; no ⟨ left in any body. FINAL table written at the top. Runner 4 hands back.

## DIRECTOR, 2026-12-03 04:21 UTC: one doc line fixed in 01–12; all twenty commit ids changed

My scan of the finished series (every line the last source commit removed or reworded, looked for in every
branch) found one leftover: `common/src/midout/coord.rs`, the doc comment of `K9`, read "The first coordinate,
`(4, 9, 6)` …" in branches 01–12 and was corrected only at 13. I replaced that one line in 01–12 by the final
wording ("`K9`, the coordinate `(4, 9, 6)` …") and re-parented 13–20 on their unchanged trees (git
commit-tree, same messages and dates; verified: 01–12 differ from their predecessors by exactly that line,
13–20 have identical trees, the tree of 20 equals `f5a82640`). The local branches `prs3/*` now point to the new
commits. **Checks of 01–12 must be repeated on the new commits; 13–20's runs stand for their trees, to be
recorded by tree hash.** Old → new:

```
prs3/midout-01-coord b07b8fd3 -> e336a1cb tree changed (one line)
prs3/midout-02-cpu-reference 35510114 -> fcb1ee47 tree changed (one line)
prs3/midout-03-device-tops d700baf9 -> 9198fda7 tree changed (one line)
prs3/midout-04-device-slice 7715e797 -> 0179e8db tree changed (one line)
prs3/midout-05-device-field b2bafb7a -> f2a2eaa9 tree changed (one line)
prs3/midout-06-kernel-lint 709aa867 -> 90294af1 tree changed (one line)
prs3/midout-07-bench c6449451 -> cfa452c1 tree changed (one line)
prs3/midout-08-wire ff0e3dd0 -> 99a2a5b9 tree changed (one line)
prs3/midout-09-schema-queries f506df64 -> 77cbd0ad tree changed (one line)
prs3/midout-10-endpoints 1ac82fdc -> c5e49c06 tree changed (one line)
prs3/midout-11-jobs aa2ca265 -> 2b29d703 tree changed (one line)
prs3/midout-12-dev-server 1c55ad70 -> 73d0255a tree changed (one line)
prs3/midout-13-client-mode 3c8ca797 -> 40404a07 same tree
prs3/midout-14-insert-script 393d2951 -> b12a94ad same tree
prs3/midout-15-site 1ab92c21 -> 14550de6 same tree
prs3/midout-16-wide-slice 1cc22145 -> 31785a0f same tree
prs3/midout-17-wide-lint 76724dd8 -> 495e65fd same tree
prs3/midout-18-wide-field 856a4dc6 -> 0463fd80 same tree
prs3/midout-19-wide-bench b6e39193 -> 35b557d5 same tree
prs3/midout-20-audit-extras 1b97bc7f -> 56b2fc87 same tree
```
- 04:30 runner 5: **p5m07 green** (M4, macOS 27.2, cfa452c1 = 07's new commit, tree 376bd850): build 124 s; `cargo test --release --features cubecl -p nice_common -- --ignored --nocapture` rc=0 150 s, 47 passed / 0 failed in 5 binaries; device "Apple M4 (Metal, wgpu<wgsl>)".
- 05:08 runner 5: green on the new commits: p5b01 (e336a1cb: lint, 241/0/9 in 6, gpu 271/66 ign., builds), p5b02
  (fcb1ee47: 261/0/9, gpu 291/66), p5d03 (9198fda7: tops test CUDA 4 s / Vulkan 3 s, both binaries rc 0), p5d04
  (0179e8db: 2 cubecl_midout_ + gpu_slices_equal_cpu both runtimes, counts = CPU), p5db09–11 done. p5d05 running
  (one Vulkan binary rc=139 after "test result: ok", field_only_defect). Bodies 01–04 refilled from p5 runs
  (helper ivory session scratchpad `p5/fill5.py NN…` for CPU + database bullets; device bullets by hand).
- 06:04 runner 5: **device chain done, all green**: p5d05 (f2a2eaa9: all 11 filters both runtimes; Vulkan binaries
  rc=139 after "test result: ok" ×3: field_only, check_input, accounts_faults), p5w06 (90294af1: 2 dumps ok, 41
  shaders, 0 flagged, rc 0), p5d06 (4 + gpu_slices both runtimes), p5d07 (cfa452c1: 5 both runtimes), p5e07 (clippy +
  builds both, --help, field 77777 128 slices CUDA 10.80 s / Vulkan 10.32 s / --host-tops 17.66 s, same counts as
  p3e07). p5b03–05 green. Bodies 03–07 device/bench bullets refilled. Job C (`p5x`) on the card from 06:03.
- 06:12 runner 5: Job C first data. Series client (56b2fc87, tree 33a99604 = f5a82640), Vulkan, normal end: run 7 of
  8 so far rc=139 after "1 field(s) searched and recorded". Core dumped (`runs/p5x/series_vulkan_normal_7/core.*`;
  core_uses_pid=1). gdb (unpacked without root from `apt-get download gdb` into `~/research/dbg/root`): the SIGSEGV
  is in a thread of `libnvidia-eglcore.so.550.163.01`; the main thread is in libc `exit()` → an exit handler of
  `libEGL_nvidia.so.0` (the hand-unpacked copy `env_vulkan.sh` points glvnd at) → `dlclose` → ld.so; cubecl-wgpu's
  poll thread is parked (no device call in flight). Main's client comparison still to run.
- 06:37 runner 5: Job C series rows done: Vulkan normal 2/10 rc=139 (runs 7, 10), Vulkan SIGTERM 10/10 rc=139;
  CUDA normal 10/10 rc=0, CUDA SIGTERM 10/10 rc=143. SIGTERM core (`series_vulkan_term_1`): the exiting thread is a
  tokio worker in `stop_on_signal`'s task → `std::process::exit` → libc `exit` → `libEGL_nvidia.so.0`'s exit handler
  (munmap/dlclose of the driver); the crashing thread is CubeCL's device thread inside `Queue::submit` →
  `get_fence_value` in `libnvidia-eglcore`. Main's client rows running.
- 06:58 runner 5: **Job C done** (`runs/p5x`, card 06:03:47–06:57:00): series Vulkan normal 2/10 rc=139, SIGTERM 10/10
  rc=139; series CUDA 10×0 / 10×143; main's client (`4c4432fa`, `niceonly --benchmark`, offline) Vulkan normal 1/10
  rc=139, SIGTERM 10×143; main CUDA 10×0 / 10×143. Same crash address in libnvidia-eglcore for main and series →
  **not the series' defect** (driver's exit handler); the series' SIGTERM handler (`process::exit` while a device call
  is in flight) makes it certain on Vulkan stops. Written up: `../BUILD/NOTES-EXIT139.md` (no diff proposed; one
  option described for the director). 3 cores kept, 10 deleted. Bodies 13/14/18 not changed (notes say what they
  should say). Bodies 08–10 refilled from p5b/p5db.
- 07:11 runner 5: p5b11 (2b29d703: lint, 278/0/9 in 7, gpu 311/72 ign., builds) and p5b12 (73d0255a: same counts)
  green; chain5_cpu/db/dev all done; no rc≠0 in any p5b/p5db run. Bodies 01–12 carry only p5 run ids (checked by
  grep); no branch's own commit id in any body; no ⟨ anywhere. **FINAL table rewritten at the top** (commit + tree per
  branch; 13–20 marked as runs on the same tree under the earlier commit). Runner 5 leftovers on eventeo: scripts
  `~/research/prs3/{chain5_cpu,chain5_db,chain5_dev,jobc}.sh`, worktrees `.worktrees/p5c` (series 20), `.worktrees/p5m`
  (main), targets `t/p5c`, `t/p5m`, `t/p5ins`, dir `prs3/ins5`, gdb at `~/research/dbg` (unpacked .deb), 3 cores in
  `runs/p5x` (~1.4 GB; delete when the director is done with them), refs `wip/p3v5-NN`; container p5c-pg removed;
  nothing of mine running. M4: `~/claude/xfer/prs3v5.bundle`, branch `p5-07`, worktree `src/p5m07`, target `t/p5m07`.
  keep-up.prs left in place. Next (director): decide on NOTES-EXIT139's SIGTERM option and the wording for 13/14/18;
  then push `prs3/*` and dispatch the parity workflow per branch.

## DIRECTOR, 2026-12-03 08:31 UTC: parity workflow on the pushed device branches

Dispatched by me two at a time on the fork after the push of 01–12 (07:13 UTC). Both jobs (lavapipe on Linux,
Metal on macOS) passed on every one; GitHub's macOS runners were available this time:

| branch | commit | run | result |
|---|---|---|---|
| prs3/midout-03-device-tops | 9198fda7 | 47056228964 | success (lavapipe, Metal) |
| prs3/midout-04-device-slice | 0179e8db | 47056233172 | success (lavapipe, Metal) |
| prs3/midout-05-device-field | f2a2eaa9 | 47060158129 | success (lavapipe, Metal) |
| prs3/midout-06-kernel-lint | 90294af1 | 47060183640 | success (lavapipe, Metal) |
| prs3/midout-07-bench | cfa452c1 | 47064194883 | success (lavapipe, Metal) |

The five descriptions carry the run ids.

## DIRECTOR, 2026-12-03 11:20 UTC: branches 13–20 pushed; parity on the wide branches; CI on the final head

Pushed by me at 08:45 UTC after verification (chain; tree of 20 equal to `dd8d9188`; 13–20 differ from their
predecessors by exactly the fix's three files; scan clean). Parity workflow dispatched two at a time; each macOS
job that never got a runner was rerun once.

| branch | commit | run | lavapipe | Metal |
|---|---|---|---|---|
| prs3/midout-16-wide-slice | e1ddddc9 | 47069569566 | passed | passed (second attempt) |
| prs3/midout-17-wide-lint | b8a2d4d6 | 47069597063 | passed | passed |
| prs3/midout-18-wide-field | 11f2a5c2 | 47074882445 | passed | passed (second attempt) |
| prs3/midout-19-wide-bench | 330cb38b | 47074911559 | passed | no macOS runner in two attempts |
| prs3/midout-20-audit-extras | b226f8d7 | 47082509332 | passed (21 min) | passed (31 min) |
| dev/mo-server | dd8d9188 | 47069528470 | passed | no macOS runner in two attempts (same tree as branch 20) |

Cross-platform workflow on `dd8d9188` (47069532984): every job passed except `Build macOS-x86_64` (no runner in
two attempts; it passed at `f5a82640`; `Build macOS-aarch64` passed at `dd8d9188`). The descriptions of 16–20
carry these results; the ten non-device descriptions now say the parity workflow was not dispatched on them.
