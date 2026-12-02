# The pull-request series, second cut: state

Relay state of the second cut; read with `BRIEF-V2.md` (what changes), `REVIEW.md` (why), `README.md` (what
"done" means) and `BRIEF-1.md` (rules). `STATE.md` is the first cut's state: its line maps, its eventeo scripts
and its traps still hold. Times UTC (`date -u`).

- **Source of truth:** fork `dev/mo-server` at **`8fa1b88d`** (= `02b1916a` + "midout: shorten the changelog; state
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

## Table of branches as runner 1 left it (ids of 04–19 SUPERSEDED: see "Current table" under Runner 2)

"Final head" is the local branch on ivory = what goes to the fork. Some runs were queued on an earlier commit with
the SAME TREE (column "runs on"): a run is valid for the final head when the trees are equal (`git rev-parse
X^{tree}`); say so in the body, as the first cut did for its 05 and 18. eventeo refs: `prs2/midout-NN-*` on
eventeo's clone point to the FIRST commits (old ids); `wip/prs2-NNb` to the final ones.

| # | branch | final head | runs on (eventeo ref, commit) | run tags (`~/research/prs/runs/`) | status 15:05 | fork |
|---|---|---|---|---|---|---|
| 01 | `prs2/midout-01-coord` | `29f3caef` (= o01's commit) | — | none needed: first cut's `b01` | verified | pushed 15:04; parity run 46910181031 |
| 02 | `prs2/midout-02-cpu-reference` | `ac4bcdb6` | `prs2/…-02` `ac4bcdb6` | `v2b02` | lint ok; tests 261 (default members); gpu lib 291 (66 ign.); builds ok | pushed 15:04; parity run 46910187559 |
| 03 | `prs2/midout-03-device-tops` | `684f01fa` | `prs2/…-03` `684f01fa` | `v2b03` (running), `v2c03` clippy both sets ok, `v2d03` tops test CUDA ok + Vulkan ok (238,813 / 238,872 / 239,016) | waiting for `v2b03` | — |
| 04 | `prs2/midout-04-device-slice` | `3db02810` | `prs2/…-04` `3db02810` | `v2b04` (queued), `v2c04` clippy ok, `v2d04` `cubecl_midout_` (2) + `gpu_slices_equal_cpu` CUDA ok + Vulkan ok | waiting for `v2b04` | — |
| 05 | `prs2/midout-05-device-field` | `d21ce2c5` | `wip/prs2-05b` `d21ce2c5` | `v2b05b` (running, verify2.sh), `v2c05b`, `v2d05b` (tbin3 then dev after `v2d16/dev.done`, ~1.5 h on the card) | queued | — |
| 06 | `prs2/midout-06-kernel-lint` | `095e31a3` | `wip/prs2-06b` `095e31a3` | `v2b06b` (verify2), `v2w06b` (wgsl, after `v2d05b`) | queued | — |
| 07 | `prs2/midout-07-bench` | `2a31b531` | `prs2/…-07` `39fe8423` (same tree) | `v2b07`, `v2c07`, `v2d07` (timing stop), `v2e07` (bench.sh + a `--host-tops` CUDA run, `done2`) | queued | — |
| 08 | `prs2/midout-08-route-wire` | `28c471df` | `prs2/…-08` `7d4d5fee` (same tree) | `v2b08`, `v2c08` | queued | — |
| 09 | `prs2/midout-09-schema-queries` | `98708528` | `prs2/…-09` `1539dd91` (same tree) | `v2b09`, `v2db09` (db.sh: `--workspace` + PostgreSQL; chain starts `e2e-pg`) | queued | — |
| 10 | `prs2/midout-10-endpoints` | `5aa4fb2a` | `prs2/…-10` `40bb28f7` (same tree) | `v2b10`, `v2db10` | queued | — |
| 11 | `prs2/midout-11-jobs` | `777c45bf` | `prs2/…-11` `06e21484` (same tree) | `v2b11`, `v2db11` (then the chain stops `e2e-pg`) | queued | — |
| 12 | `prs2/midout-12-dev-server` | `d08ab14d` | `prs2/…-12` `b829ebf7` (same tree) | `v2b12`, `v2k12` (coord.sh smoke) | queued | — |
| 13 | `prs2/midout-13-client-mode` | `2932a0e8` | `prs2/…-13` `b775650e` (same tree) | `v2b13`, `v2x13` (client tests `--features gpu`; clippy `gpu,midout-fault`; `midout` tests with `midout-fault`), `v2r13` (real2.sh: two real base-64 fields CUDA + Vulkan) | queued | — |
| 14 | `prs2/midout-14-insert-script` | `d5aae2e8` | `prs2/…-14` `ff3174ba` (same tree) | `v2b14`, `v2db14`, `v2st14` (stack.sh; chain starts/stops `e2e-pg`) | queued | — |
| 15 | `prs2/midout-15-site` | `70c95156` | — (Rust tree = 14's) | on ivory 14:58: `prettier@3.3.3 --tab-width 4 --check web/index.html` ok; `node --check` of its module ok | verified once 14 is | — |
| 16 | `prs2/midout-16-wide-slice` | `c28fd91d` | `prs2/…-16` `0d5e25f8` (same tree) | `v2b16`, `v2c16`, `v2d16` (`cubecl_midout_wide_b40_slice_equals_cpu`, `wide_slices_equal_cpu`), `v2w16` | queued | — |
| 17 | `prs2/midout-17-wide-field` | `348ef3ef` | `wip/prs2-17b` `348ef3ef` | `v2b17`, `v2c17`, `v2d17` (`cubecl_midout_wide_`, `wide_faults_are_loud`, `wide_field_parent_sharing_is_exact_and_loud`), `v2d17s` (`wide_slices_equal_cpu` with `MIDOUT_WIDE_SHARE=1`; `bin/v2d17s-*` are symlinks to `v2d17-*`), `v2r17` (real65.sh) | queued | — |
| 18 | `prs2/midout-18-wide-bench` | `052f8f06` | `prs2/…-18` `052f8f06` | `v2b18`, `v2e18` (benchw.sh) | queued | — |
| 19 | `prs2/midout-19-audit-extras` | `597579c1` | `prs2/…-19` `597579c1` | `v2b19`, `v2c19` (clippy with `cubecl-cuda,midout-box-tests`: compiles and lints the moved tests; they are not run: staged data, hours, or a filled card) | queued | — |

**Tree check done on ivory 15:04:** `git diff --quiet 8fa1b88d prs2/midout-19-audit-extras` → equal. Chain:
4c4432fa → 01 → … → 19, one commit each (`git log --oneline 4c4432fa..prs2/midout-19-audit-extras` = 19 lines).

**Superseded first commits (do not push them anywhere):** 05 `90776e23` and 06 `f252268e` fail clippy
(`unused_assignments`: `let mut host_wait = 0f64` with the host-tops arm gone; fixed in `d21ce2c5` by `let host_wait =
t0.elapsed()…` where it is set); 17 `826a6ae3` (commit message said "two fault bits"; three). Their runs `v2b05`,
`v2c05` (rc 101), `v2d05` (device tests on the bad tree, superseded by `v2d05b`), `v2b06`, `v2w06` are not evidence for
the final heads (05/06 trees differ; ignore them). I tried to kill those queued chains; the session's permission
classifier refused the kill, so they run to the end (they only cost time: `v2d05` holds the card until about
16:30). Everything after them in the queues is valid.

**Queues on eventeo** (bash PIDs, all `nohup`; each waits on a `done` file): CPU chain on worktree `prs`
(`verify.sh`, `db.sh`, `coord.sh`, `extra.sh`, `stack.sh`): 401161 (v2b03), 405222 → 405567 → 405714 → 405905 →
406521 → 409281 → 409371 → 409434 → 409564 → 409748 → 410053 → 414927 → 420317 (v2b17, v2b18, v2b19). CPU on worktree
`prs2v` (new copies `verify2.sh`, `chk23.sh`, `tbin3.sh`, target `t/prs2v`, `t/prs2v-chk`): 415389. Card and worktree
`prs-chk`: 405568 (old dev 05) → 405715 (old 06 wgsl) → 422476 (`~/research/prs/q07.sh`: 07's clippy, test binaries, timing-stop test, bench.sh, host-tops run, then `runs/v2e07/done2`; the first 07 chain died at start, re-queued 15:07) → 406522 → 409749
→ 414928 (16) → 415390 (05' device + 06' wgsl) → 420318 (17, 18, 19 checks). Expected end of everything: roughly
19:30–20:00 UTC (05' device set ~1.5 h starts after 16's device runs).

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

## What is left (in order)

1. Wait for the runs (check `rc.txt` of each tag; `test result` lines; device logs `dev_*`). A Vulkan `rc=139`
   after `test result: ok` is the known exit segfault (first cut). Recheck the tree of a run's ref against the
   final head before using it.
2. Push each branch to the fork only after its last check passed, in order (`git push fork prs2/midout-NN-…` from
   ivory's worktree; new names, never force), then `gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice
   --ref prs2/midout-NN-…` and record the run id here (cancelled macOS job = "not run").
3. Bodies: none drafted yet. Write `bodies2/prs2-midout-NN-<slug>.md` for all 19 from the first cut's `bodies/`
   plus REVIEW.md's fixes and BRIEF-V2.md's rules (see "Bodies" above); 05's body merges first-cut 05 + 06 and gives
   the sharing's −3.1 % as measured (RTX 3080, Vast, one base, one session; `G2/BUILD-NOTES.md` §13), not as a
   speed-up; 09's body: do not apply the migration on its own; 04/05 ask the maintainer for the RX 9070 XT run at
   64 lanes; 19's body: the maintainer may decline it.
4. When 19's tree is on the fork: `git fetch fork && git diff --stat fork/dev/mo-server fork/prs2/midout-19-audit-extras`
   (must be empty; show it), check `git ls-remote fork refs/heads/dev/mo-server` is still `8fa1b88d`, then
   `rm ~/research/keep-up.prs` on eventeo.

## Runner 2 (from 15:08 UTC): ADDENDUM-V2-1 (director, 15:12) and what was done on it

**The addendum, copied (it wins over the brief):** (1) one commit on `dev/mo-server` removing
`db_util::midout::get_midout_submission_by_claim` (no caller, no test) and the stale `#[allow(dead_code)] // not
every example takes --digits` on `support::args::digits` (keep the attribute only on branches where an example does
not call it; none: from 07 on every present example calls it); checked on eventeo (`just lint`, workspace tests WITH
the database tests on a database from that commit's `schema.sql`, GPU-library tests, both client builds) BEFORE a
plain fast-forward push to the fork; it becomes the source of truth. Then rebuild the affected local branches as one
new commit each, record old → new ids; checks on unchanged trees stay valid, changed trees need their checks again.
(2) **Push nothing more (03–19 stay local) and dispatch no workflow** until a fresh reviewer has read the local
series and the bodies; bodies say what ran and that the parity workflow has not run on the branch yet. (3) Do not
kill or work around the queued chains on eventeo (a kill was declined); queue behind them; one device job on the
card at a time. (4) Order: source commit checked + pushed; branches rebuilt + tree check; checks queued, bodies
drafted meanwhile; when all checks are in and all bodies written, update STATE2, leave `keep-up.prs`, hand back.

**Source commit:** `caec0a8a` "midout: drop an uncalled submission lookup and a stale dead_code allowance" on
`dev/mo-server` (local worktree `.worktrees/mo-server`, committed 15:10; 2 files, 16 deletions). Pushed to eventeo's
clone only as `wip/mo-server-caec`. **Not yet on the fork**: waits for `runs/srcA` (script `~/research/prs/src.sh`:
lint; `cargo test --workspace` with `NICE_TEST_DATABASE_URL` on `smoke-pg` 127.0.0.1:55433, db `prs_srcA`; nice_common
integration tests `--features database`; gpu lib tests; both client builds; worktree `.worktrees/mosrc`, target
`t/mosrc`; nohup PID 431799, started 15:10). Then `git -C .worktrees/mo-server push fork dev/mo-server` (fast-forward
from `8fa1b88d`; never force).

**Rebuilt local branches (15:11; old → new; 01–09 unchanged):** 10 `5aa4fb2a`→`4c5f84da`, 11 `777c45bf`→`3ded684f`,
12 `d08ab14d`→`bff1718a`, 13 `2932a0e8`→`7eb15db6`, 14 `d5aae2e8`→`8e2b143a`, 15 `70c95156`→`0f4734ba`, 16
`c28fd91d`→`a5157c42`, 17 `348ef3ef`→`fc1a1448`, 18 `052f8f06`→`9cb47c23`, 19 `597579c1`→`45e3846d`. Each differs
from its old commit only by the function's removal (10–19) and the attribute line (12–19; 07–11 never had it); 10's
commit message lost its sentence on the function. `git diff --quiet caec0a8a prs2/midout-19-audit-extras` → equal;
19 commits on `4c4432fa`. eventeo refs `wip/prs2v3-NN` = the new heads.

**Which old runs still stand for the new 10–19:** the changed lines are in `common/src/db_util/` (compiled only with
nice_common's `database` feature, which only `nice_api`/`nice_jobs` enable) and in `common/examples/support/args.rs`
(an attribute; examples only). The device test binaries (`tbin.sh`: nice_common `--lib`, features
`cubecl-<rt>,midout-box-tests`), the client binaries of `real2.sh`/`real65.sh` (nice_client, no `database`) and the
WGSL lint compile no changed file, so the device/real/wgsl runs queued on the old trees (`v2r13`, `v2d16`, `v2w16`,
`v2d17`, `v2d17s`, `v2r17`) count for the new heads by that argument (same compiled sources, not the same tree: the
bodies must say so; **director to confirm**). `v2e18` (benchw: builds the wide-bench example, which includes
args.rs) differs only by the removed attribute. Every CPU check (lint, tests, builds, database, stack, clippy) of
10–19 is re-run on the new heads by `~/research/prs/v3chain.sh` (nohup PID 438567, waits for `runs/srcA/done`; copies
`verify3.sh`, `db3.sh`, `coord3.sh` (port 18571), `extra3.sh`, `stack3.sh` (API ports 18691/18692), `chk3.sh` on
worktrees `mosrc`/`mosrc-chk`, targets `t/mosrc`/`t/mosrc-chk`, PostgreSQL `smoke-pg` :55433, which it starts and
stops): tags `v3b10 v3db10 v3b11 v3db11 v3b12 v3k12 v3e12 v3b13 v3x13 v3b14 v3db14 v3st14 v3b16 v3c16 v3b17 v3c17
v3b18 v3e18 v3b19 v3c19`, then `runs/v3chain.done`. `v3e12`/`v3e18` = clippy of nice_common's examples with
`cubecl,midout-bench` (no `-D warnings`; read for dead-code warnings: the args.rs change). 15: Rust tree = 14's, web
unchanged from old 15 → the ivory prettier/node check stands. The old-tree CPU runs `v2b10…v2b19`, `v2db10/11/14`,
`v2k12`, `v2x13`, `v2st14`, `v2c16/17/19` are NOT evidence for the new heads (they run anyway, wasted, as accepted).

**Mistake, 15:12–15:13:** creating my copies with a loop I overwrote the first runner's `~/research/prs/chk23.sh`
(an input of the queued chain 415389, not yet reached: it runs `chk23.sh wip/prs2-05b v2c05b` after `v2b05b`). I
restored it at 15:13 from `chk2.sh` by the same substitution its sibling `tbin3.sh` shows (worktree `prs2v`, target
`t/prs2v-chk`); the content is reconstructed (840 bytes against the original 799: the header comment differs), the
commands are the intended ones. My copy is `chk3.sh`. Check `v2c05b`'s `rc.txt` head line when it runs.

**Second rebuild, 15:16 (04 fixed; 05–19 re-parented with unchanged trees):** the cut left 04's `gpu.rs` with
`#[cfg(test)]` twice before `mod tests` (the `mod audit;` it carried at the source moved to 05). Removed one line on
04 only. New ids: 04 `3db02810`→`17185eb8`, 05 →`550634ea`, 06 →`5ff5e091`, 07 →`5b79ad2b`, 08 →`81c39174`, 09
→`848c7448`, 10 →`bd133db1`, 11 →`a64dd08c`, 12 →`52c94276`, 13 →`4c65d17a`, 14 →`7677ab5e`, 15 →`9c9fd54f`, 16
→`93970b3f`, 17 →`6c4fedce`, 18 →`8d61829a`, 19 →`f29da539`. Trees of 05–19 identical to the 15:11 ones (so eventeo's
`wip/prs2v3-NN` for 10–19 still carry the right trees under old ids); 19's tree = `caec0a8a`. 04's CPU checks
(`v3b04`, `v3c04`) are queued by `v3chain04.sh` (PID 444151, after `runs/v3chain.done`; ref `wip/prs2v3-04`).
04's device runs `v2d04` (on `3db02810`) stand by the same argument as above (a duplicate attribute removed;
nothing compiled differs). **Flag for the director:** the source itself has `#[cfg(test)]` twice before
`#[path = "audit.rs"] mod audit;` in `gpu.rs` (05 onward carry it, as the tree must equal the source); a one-line
fix on `dev/mo-server` if wanted.

### Current table (runner 2; local branches on ivory `.worktrees/prs2`; source of truth `caec0a8a`)

"Valid runs" = runs whose tree equals the head, or (marked †) whose compiled sources equal it (only
`common/src/db_util/midout.rs` under feature `database`, `common/examples/support/args.rs`'s attribute, or 04's
duplicate `#[cfg(test)]` differ). Body column: `bodies2/` drafted; ⟨…⟩ placeholders and a PENDING line mark what
must be filled from the named runs.

| # | head | valid runs done | runs still to come (tag) | body |
|---|---|---|---|---|
| 01 | `29f3caef` | `b01` (first cut); on fork, parity 46910181031 | — | drafted, final |
| 02 | `ac4bcdb6` | `v2b02`; on fork, parity 46910187559 | — | drafted, final |
| 03 | `684f01fa` | `v2b03` (all ok: lint; 261; gpu 293/67 ign.; builds), `v2c03`, `v2d03` | — | drafted, final |
| 04 | `17185eb8` | `v2d04`† (device, CUDA + Vulkan ok) | `v3b04`, `v3c04` (v3chain04, last) | drafted, ⟨v3b04⟩ |
| 05 | `550634ea` | — | `v2b05b` (running), `v2c05b`, `v2d05b` (card, after `v2d16`) | drafted, PENDING device + ⟨v2b05b⟩ |
| 06 | `5ff5e091` | — | `v2b06b`, `v2w06b` (card chain) | drafted, ⟨v2b06b⟩ ⟨v2w06b⟩ |
| 07 | `5b79ad2b` | — | `v2b07`, `v2c07`, `v2d07`, `v2e07` (q07.sh) | drafted, PENDING |
| 08 | `81c39174` | — | `v2b08`, `v2c08` | drafted, ⟨v2b08⟩ |
| 09 | `848c7448` | — | `v2b09`, `v2db09` | drafted, PENDING |
| 10 | `bd133db1` | — | `v3b10`, `v3db10` | drafted, PENDING |
| 11 | `a64dd08c` | — | `v3b11`, `v3db11` | drafted, PENDING |
| 12 | `52c94276` | — | `v3b12`, `v3k12`, `v3e12` | drafted, PENDING |
| 13 | `4c65d17a` | — | `v3b13`, `v3x13`; `v2r13`† (card) | drafted, PENDING |
| 14 | `7677ab5e` | — | `v3b14`, `v3db14`, `v3st14` | drafted, PENDING |
| 15 | `9c9fd54f` | ivory prettier + `node --check` (web unchanged); Rust = 14's | (14's) | drafted, final once 14 is |
| 16 | `93970b3f` | — | `v3b16`, `v3c16`; `v2d16`†, `v2w16`† (card) | drafted, PENDING |
| 17 | `6c4fedce` | — | `v3b17`, `v3c17`; `v2d17`†, `v2d17s`†, `v2r17`† (card) | drafted, PENDING |
| 18 | `8d61829a` | — | `v3b18`, `v3e18`; `v2e18`† (card) | drafted, PENDING |
| 19 | `f29da539` | — | `v3b19`, `v3c19` | drafted, PENDING |

Bodies, beyond the review's points: 05 merges first-cut 05 + 06 (sharing's −3.1 % given as measured: RTX 3080,
Vast, one session, base 64; `G2/BUILD-NOTES.md` §13.3), 09 says not to apply the migration alone, 04 and 05 ask the
maintainer for the RX 9070 XT run with the exact command, 19 says it can be declined and where the staged data
comes from. Each says the parity workflow has not run on the branch yet (01, 02: dispatched, not finished).
**Open, not fixed (for the director):** `scripts/midout_audit.py` still handles records of earlier formats (lines
~66–67 "a record without its field's value (trusted by index)" and ~127–184 "accepted records without a status
(POST /submit), read as canons"): the review asked to remove that code; the source only reworded it. 16 is still
large (+4,382 against the review's +4,759).

## Log (newest first)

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
