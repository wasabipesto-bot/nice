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

## RUNNER 3 (final round, ADDENDUM-V2-2): read this section first; it supersedes the rest of this file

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

| # | branch | commit | from prs2 | what changed against prs2 besides the source commit's items |
|---|---|---|---|---|
| 01 | `prs3/midout-01-coord` | `b07b8fd3` | 01 | coord.rs interim base-65 sentence ("no client searches them"), no wide path named |
| 02 | `prs3/midout-02-cpu-reference` | `35510114` | 02 | |
| 03 | `prs3/midout-03-device-tops` | `d700baf9` | 03 | |
| 04 | `prs3/midout-04-device-slice` | `7715e797` | 04 | `expansion_bits_profile` removed; "the profiles" out of tier (c) (04–19) |
| 05 | `prs3/midout-05-device-field` | `b2bafb7a` | 05 | fault comments say "tests only" at 05–12 (no `midout-fault` caller before 13) |
| 06 | `prs3/midout-06-kernel-lint` | `709aa867` | 06 | |
| 07 | `prs3/midout-07-bench` | `c6449451` | 07 | |
| 08 | `prs3/midout-08-wire` | `ff0e3dd0` | 08 | B1: `route.rs` and its `mod.rs` lines removed (08–12); title/message "the wire" |
| 09 | `prs3/midout-09-schema-queries` | `25c88d0f` | 09 | |
| 10 | `prs3/midout-10-endpoints` | `b7eeceb7` | 10 | |
| 11 | `prs3/midout-11-jobs` | `0f2cd4d2` | 11 | |
| 12 | `prs3/midout-12-dev-server` | `738ede34` | 12 | |
| 13 | `prs3/midout-13-client-mode` | `61f5d109` | 13 | B1: route arrives; B5: client test `claims_are_checked_before_work` asserts a base-65 claim is refused (13–17) |
| 14 | `prs3/midout-14-insert-script` | `d52bcd02` | 14 | B5: coord `client_bases` asserts 65 is known but not searched (14–17); notes section on database tests |
| 15 | `prs3/midout-15-site` | `03746fce` | 15 | |
| 16 | `prs3/midout-16-wide-slice` | `33d13726` | 16 | B3: no wide WGSL dump test, workflow as 15's; `pf_w` comments without the bench (16–18) |
| 17 | `prs3/midout-17-wide-lint` | `83a9508c` | 16 | NEW: the wide WGSL dump test + the workflow's wide `--require` lines |
| 18 | `prs3/midout-18-wide-field` | `d0672576` | 17 | final coord.rs wording (clients search 65; 68–70 for the wide path's measurements) |
| 19 | `prs3/midout-19-wide-bench` | `ea5fa378` | 18 | `pf_w` comments name the bench's `--pf-digits` |
| 20 | `prs3/midout-20-audit-extras` | `2767802a` | 19 | staged tests gone (A7); `just lint` compiles `midout-box-tests`; tier (c) text "CI compiles them" |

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
