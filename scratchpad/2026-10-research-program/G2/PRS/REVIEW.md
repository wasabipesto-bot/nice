# Independent review of the 19 stacked branches `prs/midout-01…19` (2026-12-02)

Reviewer started 14:13:45 UTC, finished about 14:30 UTC. Read only: no branch changed, nothing pushed, nothing
built, no pull request, no production API or database. eventeo: `~/research/keep-up.review` touched 14:16 and
removed at the end; only run logs under `~/research/prs/runs/` were read there.

**Checked mechanically:** chain base `4c4432fa` → 01 → … → 19, one commit each, every parent correct;
`git diff --quiet fork/dev/mo-server fork/prs/midout-19-wide-bench` (equal). The device runs on `1f3c62d0` (05) and
`d6e36ae3` (18) have the same trees as the pushed 05 and 18. The numbers spot-checked against eventeo's logs or
the notes all match: 03 (tops 238,813 / 238,872 / 239,016), 04 (about 40 s per runtime), 05 (1,357 s / 1,270 s),
06 (−3.1 %, RTX 3080 on Vast, `G2/BUILD-NOTES.md` §13), 11 (67.93 s / 61.97 s), 17 (3.8–8.1 s against
107–120 s), 18 and 19 (98.10 s, 93.51 s, 6.2072, 5.9172, 5.0950 fs; the counts are equal across 18 and 19).

## Verdicts

| # | branch | verdict | the fix it needs |
|---|---|---|---|
| 01 | coord | ready after S1 | — |
| 02 | cpu-reference | ready after S1 | — |
| 03 | device-tops | ready after named fix | remove the forward reference at gpu.rs:98; move the Metal timeout here from 07 |
| 04 | device-slice | ready after named fix | gpu.rs:147 forward reference; move `F_PF_FIELD`/`F_CHECK_N` to 05; split out audit.rs (recommended) |
| 05 | device-field | ready after S1 | (should) move the host-tops arm to 08 |
| 06 | shared-parents | **not ready** | does not meet the PR bar on its own (−3.1 %, one card, one base): fold it into 05 or get the maintainer's explicit yes |
| 07 | kernel-lint | ready after named fix | the Metal timeout belongs with 03 |
| 08 | bench | ready after named fix | args.rs:76 names `midout_fields` (arrives at 10) |
| 09 | route-wire | ready after named fix | "proposal" in wire.rs tests and the body; route has no caller and no test until 11 |
| 10 | dev-server | ready after named fix | drop midout_audit.py's handling of an "earlier wire" and "older records"; "proposal" in the coordinator's docstring |
| 11 | client-mode | ready after named fix | changelog line for the mode; "the source" in the body |
| 12 | schema-queries | **not ready** | `submit_midout`, `get_midout_submission_by_claim`, `plan_midout_base` and `insert_midout_base_rows` have no caller and no test here |
| 13 | endpoints | ready after named fix | CHANGELOG: five lines to one; the "earlier draft" note in the body |
| 14 | jobs | ready after named fix | "(see the operator notes)" in a runtime ERROR line before the notes exist; CHANGELOG: four lines to one |
| 15 | insert-script | ready after named fix | the "68–70" doc and changelog are false at 15–17 (65 is refused too); CHANGELOG: two lines to one |
| 16 | site | ready | — |
| 17 | wide-slice | **not ready** | too large (+4,759); fault docs name the sampled check (18); split shared parents out by subtraction |
| 18 | wide-field | ready after named fix | "What a wgpu device should expect: the Vulkan row": say counts only; changelog line for base 65 |
| 19 | wide-bench | ready after named fix | drop "the tree equals the series' source" |

## Must-fixes that apply to the whole series

- **S1. "over the workspace" is untrue** in bodies 01–11 (and implied in 17–19's bare `cargo test --release`).
  `Cargo.toml` has `default-members = ["client", "common"]`, so `nice_api` and `nice_jobs` tests did not run on
  01–11 or 16–19 (STATE's own "two traps"). Write "`cargo test --release` (default members: `nice_client`,
  `nice_common`)". Only 12–15 ran `--workspace`.
- **S2. CHANGELOG.** The source has 13 server lines (12: 1, 13: 5, 14: 4, 15: 2, 16: 1), with no `#NNN`. Several
  describe changes against drafts that never shipped: "instead of answering 503 and having the client retry",
  "Answer 409, not 503", "instead of stopping", "Make … refuse". Bodies 13 and 15 then explain this in a
  parenthetical about "an earlier draft", which is a reference to how the work was produced. The client mode (11)
  and base 65 (18), the two changes a user actually sees, have no line. Fix: one short sentence with `(#NNN)` on
  11, 13, 14 (operator-visible), 15, 16 and 18; none on 12. This changes the trees of 12–16, so it is a fix on
  `dev/mo-server` and a re-cut of 12–19, or one amended commit per branch. The user has cut long entries before
  (#178, #154).
- **S3. Process references.** Code: `wire.rs:311–322` (09; "The proposal's claim example",
  `the_proposal_examples_read`), `validate.rs:444–446` (12), `scripts/midout_coordinator.py:4, 23` (10; "the server
  proposal", "the proposal's eight"). The proposal is not in the repository. Bodies: 09 ("endpoint proposal"), 11
  ("the source has…"), 13 and 15 ("earlier draft"), 18 ("none in the source"), 19 ("the series' source").
- **S4. Lavapipe and Metal.** Bodies 03–08 and 17–18 say "Not run: lavapipe, Metal" without saying that CI runs
  them. `gpu-parity.yml` runs every ignored `cubecl` test on both (`cargo test --release --features cubecl -p
  nice_common -- --ignored`), so every tier-(b) test runs on lavapipe and Metal on each pull request. At the
  final tree, fork run 46845340475 (`02b1916a`) passed both: lavapipe 44 min, Metal 23 min. Say so in 19, and
  in 03 say that CI's Metal job runs the new test (not only lavapipe). Per-branch CI: five GPU-parity and three
  build runs on `prs/*` were dispatched at 14:12 (not by me) and were still queued at 14:20.

## Findings per branch

**01** clean. The body is accurate (S1 aside). Base 65 appears only as coordinate data and a padding test.

**02** `cpu.rs:1611–1619` `b64_slice_vs_staged` needs `MIDOUT_SU_DIR`, staged data from "an independent
implementation" that is not in the repository. A maintainer will ask where that data comes from; nothing says.
(PR-PLAN-2 said the staged-prototype tests would stay out of the series; see series point 4.)

**03** `gpu.rs:98` "(the wide path must redo it)" is the known forward reference (17). `run_tops_dev`,
`check_tops` and `cubecl_midout_device_tops_equal_host` exist only on this branch, and 04 deletes them. The body
says so, but a maintainer will still ask why they are reviewing code that the next PR removes.
`toprec2_kernel` writes top records that nothing reads and no test checks (only its row count) until 04. First
question: "is this worth merging alone?" The body answers only partly.

**04** `gpu.rs:147`: the same forward reference. `gpu.rs:2686–2689`: `F_CHECK_N` and `F_PF_FIELD` ("on the field
run's slices only, not on the sampled slice's rerun") are documented in terms of 05's field run and sampled check.
No test at 04 can set them, so these are dead fault flags kept because `queue_batch` tests them (STATE). Move them,
with their arms, to 05. Size +3,457: `audit.rs` (480 lines, test-only behind `#[cfg(test)]`, the tier-(c) sweep
and the tops scan) can be a branch of its own after 06 without new code. First question: "has this run at 64
lanes?" The body says no but asks no one. PR-PLAN-2 said A4 needs the RX 9070 XT, so ask the maintainer for that
run explicitly.

**05** The host-tops arm of `field_run` is reachable only from 08's `with_host_tops` (the body admits it). Move it
to 08. The commit message has one line over 72 columns (also in 04). Cosmetic.

**06** It adds a kernel, 64 lists of up to 3.4 M roots (about 870 MB of card memory, per the notes) and a
capacity error, for −3.1 % measured on one RTX 3080, at one base, in one session. The PR bar is ×1.05 for a simple
change, and the user distrusts one-card, one-base gains (#255). The body neither states the bar nor argues for
the change. Fold it into 05 (as part of the field path, which the whole series' ×4 carries) or put the decision
to the maintainer in the body.

**07** The Metal `timeout-minutes` 30→45 is not "lint the kernels". The need it answers starts at 03, the first
branch that adds tests CI's Metal job runs. Move it to 03 (or make it its own small change before 03).

**08** `examples/support/args.rs:76` has `#[allow(dead_code)] // midout_fields has no switch`, which names the
example that 10 adds (also on 09). Line 138 has `// not every example takes --digits` while only one example
exists. Trim both to the state at 08.

**09** Nothing calls `wire` or `route` until 10 or 11, and `route` has no test (the body says so). That is
exactly "unused at this point". Either add a tier-(b) test of `FieldJoin::search` on a small part of a field, or
move `route.rs` into 11. S3 applies to wire.rs:311–322.

**10** `scripts/midout_audit.py:66–67` ("an older record without its field's value (trusted by index)") and `:184`
("accepted records of the earlier wire (POST /submit, no status)") handle formats from the development history.
They are dead in a first release and point at that history: remove them. S3 applies to the docstring (lines 4,
23). The smoke test was traced (k10).

**11** `detailed`/`niceonly` changes are stated: claim bytes go through `refuse_coordinate_space`, and `cli.mode`
becomes `ClientMode`. `ClientMode::search()` has an `unreachable!` for `Midout`, called from about 15 n-range
sites. It is correct while `main` dispatches midout first, but a maintainer will ask: return `Option` or match
once. `signal-hook-registry` now comes with every `gpu` client build (`cubecl`), which the body states. There is
no changelog line (S2). First question: "what does a user see if this is released before 13?" Answer: a mode that
only stops with 404. The body says this, but the order could avoid it (series point 1).

**12** `common/src/db_util/midout.rs`: `submit_midout` (:842, the heart of the server) and
`get_midout_submission_by_claim` have no caller and no test here (body: "exercised through the endpoint, in the
next pull request"). `plan_midout_base` (:535) and `insert_midout_base_rows` (:602) first get a caller or test at
15, three branches later. Move them to 13 and 15. The `midout_job_state` table is unused until 14, which is
acceptable inside one migration and stated. S3 applies to validate.rs:444.

**13** The diff is what the title says. The `detailed`/`niceonly` changes are the 404 text and a test mutex in
`field_queue.rs`, both stated. S2: five changelog lines plus a parenthetical about an earlier draft.

**14** `db_util/midout_jobs.rs:446` prints "reset them (see the operator notes)" and `jobs/tests/midout_pass.rs:463`
asserts it, but the notes arrive at 15. The n-range changes not in the body: the final "Done in …" line changes
format on every run, and until the migration is applied every jobs run prints the WARN line. S2: four lines,
one of them "instead of stopping".

**15** `coord.rs:192–193`: "Bases 68–70 have a default coordinate but no client searches them" is false at 15–17,
where `CLIENT_BASES = [64]`, so 65 is also known and unsearched. The CHANGELOG line "(68–70)" is false there too.
The `client_bases` test asserts 68–70 and never 65, the one base whose status matters at that point. Size +2,368:
`client/src/midout_route/tests/local_api.rs` (911 lines, needs a stack) can be its own branch. S2.

**16** Only the site and one changelog line. With no middle-out rows the page is unchanged (stated). I did not
re-check the Node/Chromium evidence. "Earlier, on the same file" is acceptable.

**17** +4,759, of which about 390 are tests: too large to review cold. The fault docs at
`gpu_wide.rs` (17's lines about 2970–3025: `F_PF_DROP`, `F_BAD_PARENT`, `F_ANC_DROP`, `F_PF_FIELD`) say "only the
sampled check sees it" or "the field run's slices". The sampled check and field arrive at 18, so no test at 17 can
see those faults. Shared parents are in production code reachable only from tests (`build_anc` `#[cfg(test)]`,
`anc_cap` `cfg_attr(not(test), allow(dead_code))`). Split: take `wanc_kernel`, `build_anc`, `anc_for` and the
`shared` argument out by the subtraction used for 04–06 (unshared arm only), and add them in 18. That needs no new
code and removes the test-only production path. First question: "where is the design of a 6,400-line second path?"
Answer: the module table only (series point 3).

**18** "What a wgpu device should expect: the Vulkan row above" reads as if the times carry over; say "its counts".
`insert_midout_fields.rs` now accepts base 65 with no database run (stated). No changelog line, though base 65 in
the client is user-visible (S2).

**19** "After this pull request the tree equals the series' source" (S3). The rest checks against e19.

**Commit messages:** plain and technical, with no process references. Small points: over-long lines in 04 and 05;
author `Claude <claude@example.com>` (a squash merge replaces it).

## Series level

1. **Order.** Each branch builds on its parent as stacked. The server (12–14) depends only on 01, 02 (`Shape`) and
   09 (`wire`), not on the device path or the client, and 16 depends only on 12 and 14. A merge order 01–09, 12–14,
   10–11, 15–16 would mean no client release ever ships a mode whose server does not exist. 15 must follow 11
   (`local_api.rs` lives in the client's tests). The Metal timeout (07) must precede 03. Series B after A is right.
2. **Too large:** 17 (+4,759), 04 (+3,457), 11 (+2,447), 15 (+2,368), 12 (+2,270). Splits without new code: 17 as
   above; 04 → audit.rs; 15 → local_api.rs; 12 → `validate.rs` and `submit_midout` into 13. 11's 1,220 test lines
   are hard to move without the mode itself.
3. **Missing, promised by the development notes:**
   - The design document (`2026-11-midout-design/DESIGN.md`) is nowhere in the series. The only design
     description a maintainer gets is the module docs of `gpu.rs`/`gpu_wide.rs`. A `docs/midout.md` (in 01, or
     with 03) would carry it.
   - The operator notes are present (15, `OPERATOR_NOTES` = the migration header, `--help`). The migration lands
     at 12 without them, so say in 12 not to apply it before 15.
   - Database tests run only by hand. CI's test job runs `cargo test` on default members only (pre-existing on
     main; `rust-build-test.yml:40` claims "the full workspace (api, jobs, ...) is tested"). So
     `api/src/midout.rs` (including its no-database 503 tests) and `jobs/tests/midout_pass.rs` never run in CI,
     and every PostgreSQL test skips without `NICE_TEST_DATABASE_URL`. Bodies 12–15 do not say this. Say it there,
     and offer the `--workspace` change as a separate defect fix.
   - `midout-box-tests` (tier c) is compiled by no CI job, so clippy rot is possible. The bodies say CI never
     builds it, but do not say it is never linted.
4. **Deviation from PR-PLAN-2 that STATE does not record:** the plan kept "the audit harness beyond the fault test
   (sweeps, the memory-hog test), the tests against the staged prototype" out of the series. The series carries
   `audit_sweep`, `audit_oom_is_loud`, `b64_slice_vs_staged` and `wide_slice_vs_staged`, because the tree must
   equal the source. Either remove them from the source or say why in 02, 04 and 17.
5. **64 lanes:** nothing ran at 64 lanes. The bodies say so, but no body asks the maintainer for the 9070 XT run
   that PR-PLAN-2 ties to 04.

## Not read

I did not review the kernels or the host code of `gpu.rs` (5,726) and `gpu_wide.rs` (6,379) for correctness line by
line, nor all of `cpu.rs`, `api/src/midout.rs`, `db_util/midout*.rs`, `midout_route.rs` or its tests. I checked
them by targeted diff and grep: forward references, dead code, callers, `detailed`/`niceonly` changes, grants and
IP storage. I did not read `EXPERIMENTS.md`, `AUD2/` or `BRIEF-1/2.md` in full. I did not verify the site evidence
(S2/S3A) or every count in every body; the spot checks are listed at the top. I did not run anything.
