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

## Table of branches

| # | branch | head | parent | runs (eventeo `~/research/prs/runs/`) | fork push | parity run | body |
|---|---|---|---|---|---|---|---|
| (none cut yet) | | | | | | | |

## What is left

Everything from 01. Next: create `.worktrees/prs2` on ivory, then 01.

## Log (newest first)

- 14:41 runner 1 of the second cut started; source `8fa1b88d`, main `4c4432fa`; eventeo up, `keep-up.prs`
  touched 14:44 (`keep-up.director` exists, not mine), RTX 3060 idle. STATE2 design written before any cut.
