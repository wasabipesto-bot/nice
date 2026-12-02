# The pull-request series: state of the cut

Relay state; read with `README.md` (what "done" means) and `BRIEF-1.md`. Times UTC.

- **Source of truth:** fork `dev/mo-server` at **`02b1916a`** (checked 08:57 and again at hand-over, see the log).
- **Base:** `origin/main` at **`4c4432fa`** (merge base of the source; unchanged at 08:57).
- **Worktrees:** ivory `~/projects/nice/.worktrees/prs` (git surgery only, no builds); eventeo
  `~/projects/nice/.worktrees/prs` (builds), target `~/research/t/prs`, hold file `~/research/keep-up.prs`.
- **eventeo scripts:** `~/research/prs/verify.sh REF TAG [STEPS]` (CPU verification: `lint` = `just lint`;
  `test` = workspace `cargo test --locked --release --no-fail-fast`; `gputest` = `cargo test --locked --release -p
  nice_common --features gpu --lib` (CI's CUDA host-test job); `build` = `nice_client` with `gpu` and with
  `gpu,cubecl-spirv`). Logs and `rc.txt` per run in `~/research/prs/runs/TAG/`. Release builds there run with LTO
  off and 16 codegen units (as every earlier device run on that box): same code, faster build; CI's own LTO build
  is not reproduced. Not run on eventeo: CI's `cubecl-metal` build (macOS only) and the cross targets.
  Added by runner 2: `chk2.sh`/`tbin.sh`/`dev.sh` as below (`dev.sh` now also waits for `keep-up.prep` and
  `keep-up.w4`); `wgsl.sh REF TAG` (CI's Apple-division lint step: `--features cubecl` test binary, the
  `wgsl_dump_for_lint` tests the REF's workflow names, run on the RTX 3060 through Vulkan (not lavapipe), then the
  REF's own `wgsl-lint.py` command read out of `gpu-parity.yml`); `bench.sh REF TAG` (`midout_bench` clippy and
  release build with `cubecl-cuda,midout-bench` and `cubecl-spirv,midout-bench`, `--help`, one part field 77777
  × 128 slices through CUDA and Vulkan). `chk2`, `tbin`, `wgsl`, `bench` share worktree `prs-chk`: queue them.
  Added by runner 3 (worktree `prs` unless said): `coord.sh TAG` (dev-server smoke on the checked-out tree);
  `extra.sh REF TAG "cmd"…` (any commands, logged `xN.txt`); `real.sh REF TAG` / `real2.sh` (same, worktree
  `prs-chk`, target `t/prs-chk`, port 18482): release `nice_client` (gpu, gpu+spirv) copied to `bin/TAG-*`, two
  base-64 fields (t 77777, 77778) through the real client against the dev server, CUDA then Vulkan on the 3060,
  then an empty run, then the audit; `db.sh REF TAG` (PostgreSQL: starts nothing; needs `e2e-pg` running; makes
  databases `prs_TAG`, `prs_TAG_mig` (its own; drops and re-makes them), loads `schema.sql`, loads base schema +
  migration with ON_ERROR_STOP, compares `pg_dump -s`, then `cargo test --workspace` with `NICE_TEST_DATABASE_URL`
  and `-p nice_common --features database --test '*'`); `stack.sh REF TAG` (release api+jobs, the insertion
  script built as a package in `~/research/prs/ins` (target `t/prs-ins`), inserts and refusals, `nice_api` on
  :18591 by PID, the client's `local_api` tests with `NICE_TEST_MIDOUT_*`, restart test on :18592). `psql` and
  `pg_dump` 17 (no sudo there): unpacked from the Debian packages in `~/research/prs/pgclient`, linked in
  `~/research/prs/pgbin`. **Two traps found:** the workspace's `default-members` are `client` and `common`, so a
  plain `cargo test` (as verify.sh's `test` step and CI's test job) never runs `nice_api`'s or `nice_jobs`'
  tests: server branches need `--workspace`; and `nice_common`'s integration tests compile to nothing without the
  `database` feature (unified in by `--workspace`).

## Table of branches

| # | branch | head | parent | files | +/− lines | run on it, where | body |
|---|---|---|---|---|---|---|---|
| — | base `origin/main` | `4c4432fa` | — | — | — | eventeo `runs/base`: lint ok; workspace tests 233 pass; gpu lib 263 pass (66 ignored); builds ok | — |
| 01 | `prs/midout-01-coord` | `29f3caef` | base | lib.rs, midout/mod.rs, coord.rs | +666 | eventeo `runs/b01` 09:24–09:34: lint ok; workspace 241 pass; gpu lib 271 pass; builds `gpu`, `gpu,cubecl-spirv` ok | drafted |
| 02 | `prs/midout-02-cpu-reference` | `c2f9de82` | 01 | Cargo.toml, mod.rs, arith.rs, mask.rs, cpu.rs | +1887/−2 | eventeo `runs/b02` 09:34–09:45: lint ok; workspace 261; gpu lib 291; builds ok | drafted |
| 03 | `prs/midout-03-device-tops` | `240e7c5f` | 02 | mod.rs, gpu.rs (1,192 lines) | +1202/−1 | eventeo `runs/b03` 09:46–09:55: lint ok; workspace 261; gpu lib 293 (67 ign.); builds ok. `runs/c03c`: clippy -D warnings lib+tests with `cubecl-cuda,midout-box-tests` and `cubecl-spirv` ok. `runs/d03` 09:29: `cubecl_midout_device_tops_equal_host` on the RTX 3060, CUDA ok and Vulkan/SPIR-V ok (3 slices, 238,813 / 238,872 / 239,016 tops). Not run: lavapipe, Metal | drafted |

| 04 | `prs/midout-04-device-slice` | `d4958a43` | 03 | cubecl_join.rs, mod.rs, cpu.rs, gpu.rs, audit.rs (new) | +3457/−137 | eventeo `runs/b04` 10:07–10:20: lint ok; workspace 261; gpu lib 294 (68 ign.); builds ok. `runs/c04e` 10:21: clippy both device feature sets ok. `runs/d04` 10:11–10:15 on the RTX 3060, CUDA and Vulkan/SPIR-V: `cubecl_midout_slice_part_equals_cpu` + `cubecl_midout_check_rebuilds_the_survivors` ok (Vulkan rc 139 = the known exit segfault after `test result: ok`), `gpu_slices_equal_cpu` (whole slice 712012851, every count = CPU) ok. Not run: lavapipe, Metal, a 64-lane card | drafted |
| 05 | `prs/midout-05-device-field` | `3b4d47ad` | 04 | mod.rs, cpu.rs, gpu.rs, audit.rs | +1568/−42 | eventeo (runs on `1f3c62d0`, same tree `812e0750`; message reflowed after): `b05` 10:20–10:35 lint ok, workspace 261, gpu lib 294 (69 ign.), builds ok; `c05a` clippy both sets ok (same tree); `d05` 10:20–11:19 RTX 3060 CUDA + Vulkan all pass: `cubecl_midout_` (3), `field_only_defect_is_loud`, `check_input_defect_is_loud`, `transpose_bit_defect_is_loud`, `counter_wrap_is_loud_for_survivors_only`, `accounts_faults_are_loud`, `field_485_equals_496_slice_by_slice`, `group128_equals_group1_and_cpu` (1,357 s / 1,270 s) | drafted |
| 06 | `prs/midout-06-shared-parents` | `1335f35f` | 05 | mod.rs, gpu.rs | +406/−26 | `b06` 10:35–10:48 lint ok, 261, gpu lib 294 (70 ign.), builds ok; `c06a` clippy ok; `d06` 11:19–11:25 CUDA + Vulkan pass: `cubecl_midout_` (4), `field_parent_sharing_is_exact_and_loud`, `gpu_slices_equal_cpu` | drafted |
| 07 | `prs/midout-07-kernel-lint` | `9520c662` | 06 | gpu-parity.yml, wgsl-lint.py, gpu.rs (test) | +147/−30 | `b07` 10:48–11:00 lint ok, 261, gpu lib 294 (71 ign.), builds ok; `w07` 10:28 (wgsl.sh): WGSL build ok, both dump tests ok on the 3060 via Vulkan, the workflow's lint command rc 0 (41 shaders, every require found, 0 flagged). Not run: lavapipe; the Metal limit | drafted |
| 08 | `prs/midout-08-bench` | `0d992089` | 07 | Cargo.toml, gpu.rs, audit.rs, mod.rs, examples/midout_bench.rs, examples/support/args.rs | +730/−97 | `b08` 11:00–11:13 lint ok, 261, gpu lib 294 (72 ign.), builds ok; `c08` clippy ok; `e08` (bench.sh) example clippy + release build both sets ok, `--help` ok, part field 77777×128 CUDA and Vulkan ok, equal counts; `d08` `cubecl_midout_timing_stop_is_refused` CUDA + Vulkan ok | drafted |
| 09 | `prs/midout-09-route-wire` | `893405bf` | 08 | midout/mod.rs, route.rs (base-64 arm, no `set_test_fault`), wire.rs (docs trimmed) | +631/−3 | `b09` 11:28–11:38 lint ok, workspace 267, gpu lib 300 (72 ign.), builds ok; `c09` clippy both device sets ok. No device test of its own (route runs on the card at 11) | drafted |
| 10 | `prs/midout-10-dev-server` | `8187d960` | 09 | scripts/midout_coordinator.py, midout_audit.py, examples/midout_fields.rs, support/args.rs (doc), mod.rs, wire.rs (docs) | | `b10` 11:38–11:48 lint ok, 267, gpu lib 300, builds ok; `k10` (coord.sh) 11:48 smoke: work list, claim 200, canon, already_recorded, 204, niceonly 404, /status, audit rc 0 | drafted |
| 11 | `prs/midout-11-client-mode` | `caeb1910` | 10 | client/src/midout_route.rs, midout_route/tests.rs (no base 65, no `mod local_api`), main.rs, bench.rs, client/Cargo.toml, Cargo.lock, common/Cargo.toml (`midout-fault`), client_api_async.rs, README.md (base 64), route.rs (`set_test_fault` narrow), coord.rs (`CLIENT_BASES = [64]`), wire.rs, mod.rs, coordinator/midout_fields docs | | `b11` 11:49–12:00 lint ok, 290 (incl. 4 e2e vs dev server), gpu lib 300, builds ok; `x11` client tests `--features gpu` 47, clippy `gpu,midout-fault` ok, `midout` tests with `gpu,midout-fault` 22; `r11` (real2.sh) 12:05–12:17 real client, release: field t=77777 CUDA 67.93 s, t=77778 Vulkan 61.97 s, both sampled checks equal, canon; empty run rc 0; audit ok | drafted |
| 12 | `prs/midout-12-schema-queries` | `a70dc543` | 11 | schema/schema.sql, migration (no notes header; "see below" dropped), db_util/midout.rs, db_util/mod.rs (`midout`, `PgConnection`), midout/validate.rs, tests/midout_queries.rs (sentence naming the API dropped), mod.rs, coord.rs (doc paragraph), CHANGELOG line 1 | | `b12` 12:05–12:14 lint ok, gpu lib 311 (72 ign.), builds ok; `db12` schema loads, migration rc 0, dumps equal, but its tests ran WITHOUT the DB tests (see traps); `db12b` 13:00–13:07 schema/migration/dump ok; `--workspace` with DB 352 pass (47 ign., 10 binaries; midout_queries, claim_queries, search_caches, field_queue against PostgreSQL ran); common integration 4 | drafted |
| 13 | `prs/midout-13-endpoints` | `e57d33a7` | 12 | api/src/midout.rs, main.rs, helpers.rs, field_queue.rs, CHANGELOG lines 2, 7–10, wire.rs/mod.rs/midout_queries.rs docs restored | | `b13` 12:19–12:24 lint ok, gpu lib 311, builds ok; `db13` (no --workspace; superseded); `db13b` 13:07–13:13 schema/migration/dump ok; `--workspace` with DB 357 pass (API `midout_endpoints_against_postgres` ran); common integration 4 | drafted |
| 14 | `prs/midout-14-jobs` | `58c0090e` | 13 | db_util/midout_jobs.rs, cache.rs, job_state.rs, db_util/mod.rs, jobs/src/main.rs, jobs/Cargo.toml, Cargo.lock (`diesel`), jobs/tests/midout_pass.rs, CHANGELOG 3, 11–13 | | `b14` 12:30–12:35 lint ok, gpu lib 311, builds ok; `db14` superseded; `db14b` 13:13–13:20 schema/migration/dump ok; `--workspace` with DB 358 pass (11 binaries; `midout_pass_of_the_jobs_binary` ran); common integration 4 | drafted |
| 15 | `prs/midout-15-insert-script` | `161bfa22` | 14 | scripts/insert_midout_fields.rs, tests/midout_insert_and_jobs.rs, client tests/local_api.rs (+`mod local_api`), mod.rs (`OPERATOR_NOTES` with "(64)", its test), migration notes header "(64)", coord.rs (`is_searched_by_clients`, `client_bases` test for [64]), CHANGELOG 4–5 | | `b15` 12:40–12:46 lint ok, gpu lib 313, builds ok; `db15` 12:46–12:55 `--workspace` with DB 364 pass (47 ign., 12 binaries; API, jobs, queries, insert tests ran), common integration 5; `st15` 12:55–13:00 insert script build, --help, inserts 10/12/13, refusals (overlap rc 1, base 68 rc 101), base 64 262,144 fields/100 chunks 11.7 s, local_api 3 pass with the stack | drafted |
| 16 | `prs/midout-16-site` | `3626ce19` | 15 | web/index.html (= source), CHANGELOG 6 | | Rust tree = 15's. On ivory: prettier 3.3.3 --check ok (also main's), `node --check` of the module ok. The file is byte-equal to the source's, which S2 (harness) and S3A (Chromium + PostgREST screenshots) checked | drafted |
| 17 | `prs/midout-17-wide-slice` | `1d855e8f` | 16 | gpu_wide.rs (slice path, 4,707 lines), mod.rs, coord.rs/cpu.rs/mask.rs/gpu.rs docs restored, gpu-parity.yml (wide lint) | | runner 4, eventeo: `b17b` 13:26–13:42 lint ok, 306, gpu lib 314 (74 ign.), builds ok; `c17b` clippy both sets ok; `w17b` 13:32 3 dump tests ok on the 3060 via Vulkan, wgsl-lint 64 shaders 0 flagged; `d17b`/`d17s` (2nd with `MIDOUT_WIDE_SHARE=1`) 13:33–13:43 CUDA + Vulkan pass: `cubecl_midout_wide_b40_slice_equals_cpu`, `wide_slices_equal_cpu` (b65 slice 717171717 = CPU, 527,041 checked). (First cut `80948e3f` failed lint, never on the fork.) | drafted |
| 18 | `prs/midout-18-wide-field` | `22b61a13` | 17 | gpu_wide.rs (all but `stop_set`, `time_field_wide`), route.rs, coord.rs, client tests.rs, README, main.rs, mod.rs (operator notes), migration header | | runs on `d6e36ae3` (same tree; message reworded): `b18` 13:43–13:57 lint ok, 306, gpu lib 314 (77 ign.), builds ok; `c18` clippy ok; `d18` 13:43–13:49 CUDA + Vulkan pass: b40 faults, b10 sampled nice, timing stop refused, b40 slice, `wide_faults_are_loud`, `wide_field_parent_sharing_is_exact_and_loud`; `r18` (real65.sh) real client 2 base-65 fields: CUDA 98.4 s, Vulkan 91.0 s, sampled checks equal, canon, empty run ok, audit OK | drafted |
| 19 | `prs/midout-19-wide-bench` | `9ddba238` | 18 | Cargo.toml, midout_wide_bench.rs, args.rs, midout_bench.rs, README, mod.rs, gpu_wide.rs (`stop_set`, `time_field_wide`) | | `b19` 13:59–14:10 lint ok, 306, gpu lib 314, builds ok; `e19` (benchw.sh) clippy of both examples both sets ok, builds, --help, b65 t 13731: CUDA 6.2072 fs, Vulkan 5.9172 fs, sampled equal; MIDOUT_STOP=3 ok. **Tree = `02b1916a`** | drafted |

01–19 are pushed to `fork` (17–19 by runner 4, 13:43–14:10; 09–16 by runner 3, 11:39–13:20, each after its last check; chain 08→16 checked with `merge-base --is-ancestor`, one commit each). 01–08 are pushed to `fork` (new names; nothing force-pushed; 04 was pushed at 10:20:5x, about 30 s before its
re-run of clippy `c04e` reported ok: its tree differs from the clippy-checked `8fb8d022` by doc lines only).
Each branch is one fresh commit.

**How each branch was verified (repeat for the next ones):** on ivory, commit; `git push
ssh://claude@eventeo/home/claude/projects/nice <branch>:refs/heads/<branch>` (eventeo's clone; it fetches the fork
over https and cannot see unpushed work); on eventeo `cd ~/research/prs && nohup ./verify.sh <branch> bNN &` (CPU,
about 10–25 min; the worktree `.worktrees/prs` serves one run at a time, so queue with `until [ -e runs/bPREV/done
]`). For device branches also `./chk2.sh <ref> cNN` (clippy of the device features, worktree `prs-chk`, target
`t/prs-chk`), `./tbin.sh <ref> dNN` (test binaries `bin/dNN-{cuda,spirv}/t_box`) and `./dev.sh dNN <test path or
filter>…` (waits for `keep-up.smoke` to go, runs each on the RTX 3060 through CUDA and through Vulkan). Push to the
fork only after every run passes. **Do not force-push anywhere** (the harness refuses it even towards eventeo's
clone): for a retry, push under a new ref name (`wip/prs-03b`, …). On eventeo, `wip/prs-03`, `-03b` and `-03c` are
leftover refs from my compile rounds and can be ignored.

## Design of the cut

Every file of `git diff --stat 4c4432fa 02b1916a` (50 files, +28,201/−101) is assigned below. Each branch adds one
discrete change, in the order of `G2/PR-PLAN-2.md` (its two open questions taken at their defaults: four stacked
device pieces; base 65 after base 64), with the server as the pieces README item 1 names.

**Rules applied to every branch** (so that "nothing refers to a later branch" holds):
1. A file shared by several branches is written at each branch as the source's file **minus** the parts of later
   branches: whole items (functions, kernels, constants, tests, struct fields) are removed, never rewritten. The
   last branch that touches a file makes it byte-equal to the source.
2. Docs and comments that name a later branch's module, feature, endpoint or base are trimmed at the earlier
   branch (the sentence is dropped or cut short) and restored by the branch that adds the thing named.
3. Values that depend on a later branch take their value at that point: `coord::CLIENT_BASES` is `[64]` until
   series B's field branch makes it `[64, 65]`; `route.rs` has no base-65 arm until then.
4. `Cargo.toml` features and `[[example]]` entries arrive with their first user; `Cargo.lock` lines with their
   dependency (`signal-hook-registry` with the client mode; `diesel` dev-dependency of `nice_jobs` with the jobs).
5. CHANGELOG lines: the source has lines only for the server (13 lines); each goes to the branch that makes the
   change it describes. No line is invented for a branch whose change has none in the source.

**Order deviation from PR-PLAN-2 (decided here):** the development server (plan's A11) comes **before** the client
mode (A10), because the client mode's tests run against it (`client/src/midout_route/tests.rs` starts
`scripts/midout_coordinator.py`); A10 before A11 would refer forward. Everything else is the plan's order.

### Series A (base 64)

| # | branch | change | files and parts |
|---|---|---|---|
| 01 | `prs/midout-01-coord` | the field coordinate (no row, no wire) | `common/src/midout/coord.rs` (whole; `CLIENT_BASES = [64]`, docs trimmed of server/wire), `midout/mod.rs` (module docs reduced to `coord`; tier (a) only), `common/src/lib.rs` (`pub mod midout`) |
| 02 | `prs/midout-02-cpu-reference` | the exact CPU reference, against brute force | `midout/arith.rs`, `mask.rs`, `cpu.rs` (whole; docs naming `gpu`/`gpu_wide` trimmed), `mod.rs` (+`arith`, `cpu`, `mask`, re-exports, tier (c) paragraph as far as it concerns the CPU), `common/Cargo.toml` (feature `midout-box-tests`, used by `cpu.rs`'s long tests) |
| 03 | `prs/midout-03-device-tops` | base 64 on the device: tops | `midout/gpu.rs` part: module `dtops`, the host tops (`mul_wide`…`slice_tops`, `SliceTops`, `top_cert_b64*`), what of `GpuJoin` runs the tops stage alone, tests `top_cert_b64_equals_the_reference`, `slice_tops_equal_the_reference_units` and a device test of tops against the CPU; `mod.rs` (+`gpu`) |
| 04 | `prs/midout-04-device-slice` | one slice: parents, main kernel, expansion, check, accounts, per-lane counts, faults | `gpu.rs` modules `kernels`, `prep` (without `anc8_kernel`), `post`; `GpuJoin` slice path (`run_slice_dev*`, `queue_*`, `finish_group`, `check_slice`, `nice`, `run_slice`), `Caps`, `DevCounts`, `PrefilterForm`; fault bits; tests on slices and faults; `midout/audit.rs` (whole: fault tests, parity sweep; tier (c) parts behind `midout-box-tests`); `common/src/cubecl_join.rs` (`CHECK_CUBES`, `RAN_WORDS` `pub(crate)`) |
| 05 | `prs/midout-05-device-field` | a whole field: groups of 128 slices, the sampled CPU check | `gpu.rs`: `GpuOptions`, `sample_threads`, `SAMPLE_THREADS_MAX`, `gated_words`, `gated_list`, `cpu_slice`, `sample_compare`, `search_field`, `search_field_groups`, `field_run`, `FieldTiming`; field tests (`group128_equals_group1_and_cpu`, `field_only_defect_is_loud`, `check_input_defect_is_loud`, `field_485_equals_496_slice_by_slice`, `counter_wrap…`, `transpose_bit…` where they need a field) |
| 06 | `prs/midout-06-shared-parents` | parents shared across digit 8 | `gpu.rs`: `anc8_kernel`, `AncLists`, `ANC_*`, `build_anc`, `set_parent_sharing`, `parent_sharing_last`, `anc_for`, the shared arm of `queue_dev_prep`; tests `field_parent_sharing_is_exact_and_loud`, `cubecl_midout_shared_parents_slice_part_equals_cpu` |
| 07 | `prs/midout-07-kernel-lint` | lint and CI steps for the narrow kernels | `.github/workflows/gpu-parity.yml` (narrow `--require`s, the second `wgsl_dump_for_lint`, the Metal job's 45 min), `scripts/wgsl-lint.py` (whole), `gpu.rs` test `wgsl_dump_for_lint` |
| 08 | `prs/midout-08-bench` | the bench examples | `common/examples/midout_bench.rs`, `midout_fields.rs`, `support/args.rs` (base-64 parts if it serves the wide bench too); `Cargo.toml` feature `midout-bench`, `[[example]] midout_bench`; `gpu.rs` items behind `midout-bench` (`search_field_part`, `time_field_part`, `time_field`, timing stop) |
| 09 | `prs/midout-09-route-wire` | route and wire (library side of the mode) | `midout/route.rs` (base-64 arm only), `midout/wire.rs` (docs trimmed of the API and the server); `mod.rs` (+`route`, `wire`) |
| 10 | `prs/midout-10-dev-server` | the development server and its audit (plan's A11) | `scripts/midout_coordinator.py`, `scripts/midout_audit.py` (base 65 parts as the source has them if they are data-only; else trimmed) |
| 11 | `prs/midout-11-client-mode` | the client mode `nice_client midout` (plan's A10) | `client/src/midout_route.rs`, `midout_route/tests.rs` (without `mod local_api` and base-65 cases), `client/src/main.rs`, `bench.rs`, `client/Cargo.toml`, `Cargo.lock` (`signal-hook-registry`), `common/Cargo.toml` feature `midout-fault`, `common/src/client_api_async.rs`, `README.md` (base 64 wording) |
| 12 | `prs/midout-12-schema-queries` | server: tables and queries | `schema/migrations/2026-12-02_midout.sql` (without the operator-notes header), `schema/schema.sql`, `common/src/db_util/midout.rs`, `db_util/mod.rs` (`midout`, `PgConnection`), `midout/validate.rs`, `common/tests/midout_queries.rs`, `mod.rs` (+`validate`); CHANGELOG line 1 |
| 13 | `prs/midout-13-endpoints` | server: `GET /claim/midout`, `POST /submit/midout` | `api/src/midout.rs`, `api/src/main.rs`, `helpers.rs`, `field_queue.rs`; CHANGELOG lines 2, 7–10; `wire.rs` docs naming the API restored |
| 14 | `prs/midout-14-jobs` | server: the jobs' skip and midout pass | `common/src/db_util/midout_jobs.rs`, `cache.rs`, `job_state.rs`, `db_util/mod.rs` (`midout_jobs`), `jobs/src/main.rs`, `jobs/Cargo.toml`, `Cargo.lock` (`diesel`), `jobs/tests/midout_pass.rs`; CHANGELOG lines 3, 11–13 |
| 15 | `prs/midout-15-insert-script` | server: insertion script, operator notes, the client loop against a local stack | `scripts/insert_midout_fields.rs`, `common/tests/midout_insert_and_jobs.rs`, `mod.rs` (`OPERATOR_NOTES` and its test), the migration's notes header, `client/src/midout_route/tests/local_api.rs` (+`mod local_api`); CHANGELOG lines 4–5 |
| 16 | `prs/midout-16-site` | the site | `web/index.html`; CHANGELOG line 6 |

### Series B (base 65)

| # | branch | change | files and parts |
|---|---|---|---|
| 17 | `prs/midout-17-wide-slice` | the wide device path, one slice, its own check kernel | `midout/gpu_wide.rs` part (modules `wk`, `wp`, `WideJoin` slice path, slice and fault tests); `mod.rs` (+`gpu_wide`) |
| 18 | `prs/midout-18-wide-field` | wide fields and base 65 in the mode | rest of `gpu_wide.rs` (fields, accounts, sampled check, shared parents, compact tops); `route.rs` base-65 arm; `CLIENT_BASES = [64, 65]`; base-65 tests and docs restored everywhere (client tests, README, coordinator if trimmed); wide lint lines of `gpu-parity.yml` and the third `wgsl_dump_for_lint` |
| 19 | `prs/midout-19-wide-bench` | the wide bench | `common/examples/midout_wide_bench.rs`, `[[example]] midout_wide_bench`; after this branch the tree must equal `dev/mo-server` |

### `gpu.rs` in detail (source line numbers at `02b1916a`; a copy is easy: `git show 02b1916a:common/src/midout/gpu.rs`)

| source lines | item | branch |
|---|---|---|
| 1–72 | module docs | 03 writes a tops-only version (tops row of the table, Top and top-record layouts, account); 04 restores the source's (all rows, every layout) |
| 73–112 | `#![allow(…)]` | 03, whole |
| 114–127 | imports | each branch the subset it uses (03: `key_digits`, `TOP_REC_WORDS`, `Result/anyhow/ensure`, `Handle`, `Mutex`) |
| 128–131, 133, 138–147, 166–176 (`A_T*`), 195, 201–202 | `M`, `NROOT`, `ROOTS`, `MASK60`, `NT`, `MAXPOP`, tops account words, `ACC_WORDS`, `TOPS_CUBES` | 03 |
| 134–137, 148–165, 177–194, 196–200, 203–206 | `FILL`, `PMAX`, `SLAB`, `SLW`, counters `C_*`, the other `A_*`, `STAT_WORDS`, `EXPAND_CUBES`, `NICE_*` | 04 |
| 207–920 | `mod kernels` (`g2_kernel`) | 04 |
| 921–1448 | `mod prep` | 04, except `anc8_kernel` (998–1087) → 06 |
| 1449–1920 | `mod post` (expansion, prefilter, `done_kernel`, `toprec_kernel`) | 04 |
| 1921–2306 | `mod dtops` | 03, whole |
| 2307–2546 | host tops (`mul_wide` … `slice_tops`, `SliceTops`, `depth4_roots`) | 03, whole |
| 2548–2611 | `Caps`, `PrefilterForm` | 03, whole (deliberate: the capacity struct arrives whole with the driver; its prefilter field is read from 04 on) |
| 2612–2648 | `DevCounts` | 04 |
| 2650–2706 | `SliceBufs`, `Ticket`, `SliceHead`, `DevPrep` | 03: `SliceBufs`, `DevPrep` without `h2n`; 04 the rest (+`h2n`) |
| 2697–2709 | `AncLists`, `ANC_LISTS`, `ANC_CAP` | 06 |
| 2711–2778 | `struct GpuJoin` | 03: `client, caps, g_tdig, histh, lcnt, top_rec, tm, thm, tv, l5, l5cur`; 04: all but `watch` (05), `stop` (08), `share8`, `anc` (06) |
| 2780–2842 | fault bits `F_*` | 04 (`F_SKIP_ANC`, `F_ANC_SPLIT` → 06; `F_PF_FIELD`, `F_CHECK_N`? → check which test uses each) |
| 2899–3007 | `new`, `with_width` | 03: `new` = `with_width(None)` minus everything but the plane-width check and the tops buffers; 04: the source's |
| 3008–3020 | `set_timing_stop` (cfg `midout-bench`) | 08 |
| 3021–3120 | `set_parent_sharing`, `build_anc`, `parent_sharing_last`, `anc_for` | 06 |
| 3126–3128 `upto`, every `self.stop` condition | timing stops | 08 (until then launches are unconditional) |
| 3194–3354 | `queue_dev`, `queue_dev_prep` | 03: `queue_dev_prep(pip)` = tops part only, no stop conditions, `0u32` for `self.fault`, `(pip >> 6) as u32` without `F_CHECK_N`; 04: + parents (unshared), faults; 06: the `shared` argument |
| 3356–3499 | `run_slice_dev`, `run_slice_dev_with` | 04 (`shared` argument → 06) |
| 3500–4118 | `queue_prep`, `queue_parents`, `queue_batch`, `queue_check`, `finish_group`, `check_slice`, `nice`, `run_slice` | 04 (`watch` parts of `finish_group` → 05) |
| 4120–4482 | `GpuOptions`, sampled check, `search_field*` | 05 (`search_field_part`, `time_field*` → 08) |
| 4484–4725 | `field_run`, `FieldTiming` | 05 (sharing arm → 06; stop arms → 08) |
| 4727–4730 | `mod audit` (`audit.rs`) | 04 |
| tests | `top_cert_b64_equals_the_reference`, `slice_tops_equal_the_reference_units` | 03 |
| tests | `cubecl_midout_check_rebuilds_the_survivors`, `expansion_bits_profile`, `slices_equal_cpu`, `cubecl_midout_slice_part_equals_cpu`, `gpu_slices_equal_cpu`, `transpose_bit…`, `counter_wrap…` | 04 (unless they need `search_field`: then 05) |
| tests | `group128_equals_group1_and_cpu`, `field_only_defect_is_loud`, `check_input_defect_is_loud`, `field_485_equals_496_slice_by_slice` | 05 |
| tests | `field_parent_sharing_is_exact_and_loud`, `cubecl_midout_shared_parents_slice_part_equals_cpu` | 06 |
| tests | `wgsl_dump_for_lint` | 07 |

**`audit.rs` is split too** (its tests: `audit_slices`, `cuda_client`, `audit_sweep`, `audit_tops_scan`,
`audit_faults`, `cubecl_midout_timing_stop_is_refused`, `cubecl_midout_faults_are_loud`, `accounts_faults_are_loud`,
`coord_slices_partition_sampled`, `audit_coord_slices_partition`, `audit_key_and_group_independence`,
`audit_oom_is_loud`, `audit_group_vs_single`): to 04 whatever runs on `run_slice*`; to 05 whatever needs
`search_field`/groups (`audit_group_vs_single`, `audit_key_and_group_independence`, probably `audit_oom_is_loud`);
`cubecl_midout_timing_stop_is_refused` to 08. Check each by what it calls. Fault bits used only by field tests
(`F_CHECK_N`, `F_PF_FIELD`, `F_CNT_WRAP`?) go with them; check with `grep -n F_X gpu.rs audit.rs`.

**Glue that exists only on branch 03** (not in the source; 04 deletes it, its test being replaced by the source's
`slices_equal_cpu`, which asserts device tops = host tops on every slice it runs): `GpuJoin::run_tops_dev` (tops,
prefilter masks and segment bounds read back after the account check), `GpuJoin::check_tops` (the tops block of
`check_slice`), test `cubecl_midout_device_tops_equal_host` (tier (b): slices 712012851, 712012850 (same 64-slice
group), 712012915 (next group); tops, masks, prefilter masks and `tseg` equal to `slice_tops`).

**Docs trimmed on an early branch, to restore later** (rule 2): `coord.rs` (01: "The device paths still search
it."; the last module-doc paragraph on `midout_bases`/`midout_fields` → 12; `CLIENT_BASES` and
`is_searched_by_clients` + test `client_bases` → 11 adds `CLIENT_BASES = [64]`, 15 adds `is_searched_by_clients`
and its test with `[64]`, 18 makes both `[64, 65]`); `cpu.rs` (02: line 3 "(the device paths, `gpu` and
`gpu_wide`)" → 17; `Counts` doc "(`gpu::audit`) compare a device's" → 04; box test doc "The sampled check's CPU
slice" → 05); `mask.rs` (02: the two-word sentence naming `gpu_wide` → 17); `mod.rs` (grows per branch to the
source's).

## Runner 2's changes to the design (apply them)

- **04/05 boundary:** 04 is one slice only. `queue`, `queue_dev`, `group_counters`, `F_CNT_WRAP`,
  `CNT_WRAP_PRELOAD`, `DevCounts::add`, the `watch` field and its `finish_group` block, the probe/gated part of
  `run_slice_dev_with` (05 has `run_slice_dev_with(pip, rank, max_batches, probe)`; 04 has only `run_slice_dev`)
  and in `audit.rs` the group path (`group`, `audit_faults`, `on_device!`, `faults_are_loud` and its two tests,
  `audit_key_and_group_independence`, `audit_oom_is_loud`, `audit_group_vs_single`) all went to 05: they have no
  caller in 04 (dead code under `-D warnings`). 04 keeps `nice()` under `#[cfg(test)]` (05 removes the cfg), the
  `F_CHECK_N`/`F_PF_FIELD`/`F_T2_ONE` constants and the `field` argument of `queue_batch` (used in its body);
  `cuda_client` in 04 is `cfg(all(cubecl-cuda, midout-box-tests))`. 04's `gpu.rs` imports `Coord` and `Shape`
  under `#[cfg(test)]`; `audit.rs` imports `AtomicUsize`/`mpsc`/`Instant` itself under the box-test cfgs.
- **06:** `queue_parents` takes `src` again; 04/05 have it without `src`. 05 keeps the host-tops arm of `field_run`
  (and `queue`), reachable only from 08's `with_host_tops`.
- **`midout_fields.rs` goes to 10** (the dev server's work list), not 08; 08 has `midout_bench.rs` and
  `support/args.rs` (doc trimmed to `midout_bench`), `[[example]] midout_bench`, feature `midout-bench`.
- **Known defect, left:** 03 and 04 still carry "(the wide path must redo it)" on `MAXPOP`'s doc (a forward
  reference to 17); 05–08 drop it; 17 must restore it. 04's `mod.rs` has one over-long doc line in the tier list
  (05 reflows it). Both cosmetic; not worth redoing pushed branches.
- The scripts used to cut 04–08 (whole items deleted from the source's file, each text edit asserted to match
  once) are in ivory's session scratchpad, not kept; the method is: start from `git show 02b1916a:<file>`, delete
  later branches' items, then `git diff <branch> 02b1916a -- <file>` must show only later branches' items.

## What is left

**Nothing: the series is complete (runner 4, 14:11).** `git diff --stat fork/dev/mo-server
fork/prs/midout-19-wide-bench` is empty; chain base→01→…→19 checked with `merge-base --is-ancestor`, one commit
each. All 19 bodies drafted. What remains is the maintainer's word to open them (Commands below).

**Runner 4's design changes for series B:** shared parents (`wanc_kernel`, `build_anc`, `anc_for`, the `shared`
argument) stay in 17, because they are threaded through `queue_prep` and the slice tests run them; 17 has
`build_anc` and `ANC_LISTS` under `#[cfg(test)]` and `anc_cap` with `cfg_attr(not(test), allow(dead_code))`, and
lacks `share`/`set_parent_sharing` (18 adds them with the field). The compact tops list is the wide path's only tops
pipeline: whole in 17. The wide fault tests (`wide_faults`, `cubecl_midout_wide_b40_faults_are_loud`) need the group
path and the sampled check: 18. The wide WGSL lint (yml lines, `gpu_wide` `wgsl_dump_for_lint`) needs no field
item: 17. `stop_set`, `time_field_wide`: 19. No CHANGELOG line in series B (the source has none); 18's body offers
one. Not run: lavapipe, Metal, 64 lanes, the long box tests listed in 18's body; DB tests not rerun in series B
(no server code change).

(Older notes follow.)

**Next: 17 (`prs/midout-17-wide-slice`)**, from `prs/midout-16-site` (`3626ce19`), then 18 and 19: see "Runner
3's notes for series B" below for the remaining diff (only series-B items are left after 16) and where the
`gpu_wide.rs` seams are. 17–18 change device code: device tests on the RTX 3060 through CUDA and Vulkan (dev.sh,
tbin.sh, chk2.sh as for 04–08; wgsl.sh for the wide lint lines; bench.sh-like for 19). After 18, re-run real.sh
(or a base-65 variant: `midout_fields --base 65`) for the client on base 65, and db.sh/stack.sh are not needed
(no server change in series B; the `OPERATOR_NOTES` "(64, then 65)" change at 18 must keep the migration header
equal: run `cargo test -p nice_common --lib midout::tests`). At 19 the tree must equal `02b1916a`.

Runner 1's notes on 04 (old, for reference): start from `prs/midout-03-device-tops`; add the source's `kernels`,
`prep`, `post`, the slice path; delete 03's glue; device tests on CUDA and Vulkan; **A4 also needs the RX 9070 XT
at 64 lanes** (only the maintainer can grant demoux): recorded as not run.

## Runner 3's notes for series B (17–19), not yet cut

`gpu_wide.rs` (6,379 lines; `git show 02b1916a:common/src/midout/gpu_wide.rs`) is woven like `gpu.rs` was: the
shared parents (`WAnc`, `ANC_LISTS`, `build_anc` 3301, `anc_for` 3405, `set_parent_sharing` 3286, `wanc_kernel`
1483, `F_SKIP_ANC`/`F_ANC_DROP`/`F_ANC_SPLIT`) are called from `queue_prep` (3487, `shared` argument) and from the
test helper `wide_slices_equal` (4871, which calls `build_anc` at 4896). The field path is a clean block:
`wide_cpu_slice` 4391, `wide_sample_compare` 4427, `WideOptions` 4461, `search_field_wide` 4481,
`search_field_wide_groups` 4502 (box tests), `time_field_wide` 4522 (`midout-bench` → 19), `run_field_wide` 4537;
`group_counters` 3460 and `F_CNT_WRAP` are used only by `run_field_wide`; `F_CHECK_N` (3861) and `F_PF_FIELD`
(3791) sit in `queue_check`/`queue_batch` bodies (keep the constants at 17, as 04 did). Timing stops
(`stop`, `upto` 3271, `set_timing_stop` 3424, `stop_set` 3430) → 19 or keep `upto` unconditional as 04–07 did.
Tier (b) tests usable at 17: `cubecl_midout_wide_b40_slice_equals_cpu` (5030), `cubecl_midout_wide_b40_faults_are_loud`
(5459; check `wide_faults` 5342 for `search_field_wide` use), `cubecl_midout_wide_b10_sampled_nice_reported_once`
(5469: field path → 18). Everything else after `wide_slices_equal` is box tests; most call `search_field_wide`
(field → 18). `wgsl_dump_for_lint` (6329) and the wide lines of `gpu-parity.yml` → 18 (or 17 if the dump needs no
field item). 18 also: `route.rs` base-65 arm (as the source), `set_test_fault`'s `(narrow, wide)` form,
`CLIENT_BASES = [64, 65]` and `client_bases` test as the source, `claims_are_checked_before_work`'s base-65 lines
(`client/src/midout_route/tests.rs`), README "(bases 64 and 65)" ×2, `main.rs` `ClientMode::Midout` doc, the
operator notes' "(64, then 65)" in BOTH `mod.rs` `OPERATOR_NOTES` and the migration header (a test keeps them
equal), `mod.rs` docs (gpu_wide line, tier texts as the source). 17 also restores `coord.rs` "The device paths
still search it." (01 trimmed it), `cpu.rs` line 3 "(the device paths, `gpu` and `gpu_wide`)", `mask.rs`'s
`gpu_wide` sentence, and `gpu.rs` `MAXPOP`'s "(the wide path must redo it)". 19: `midout_wide_bench.rs`,
`[[example]] midout_wide_bench`, `args.rs` doc and `midout_bench.rs` doc lines as the source. After 16 the
remaining `git diff prs/midout-16-site 02b1916a` is exactly these (checked 11:40).

**Open question for 17/18:** PR-PLAN-2's B2 lists "compact tops list" with the field work. The wide tops pipeline
(`wtops5` → `wtops1` (compact records `tc`) → `wscan` → `wtops2` (`tps`) → `wtdigz`) looks like one path with no
non-compact alternative in the source, so it probably cannot move to 18 by subtraction: read `queue_prep` (3487–3707)
before deciding, and keep it whole in 17 if so (say so in 17's body). Shared parents (`wanc`) are likewise threaded
through `queue_prep`; 04–06 show how to strip such a path (unshared arm only, `shared` argument added back later).

**Cosmetic defect, left:** 11 and 12 carry one over-long doc line at the top of `wire.rs` ("…(`nice_client
midout`): two endpoints of their own, beside" = 92 columns); 13 restores the source's wrapping.

## Commands

Verify item 1 (on ivory, after `git fetch fork`): `git diff --quiet fork/dev/mo-server fork/prs/midout-19-wide-bench
&& echo equal`, and the chain: for each branch, `git merge-base --is-ancestor` of its parent.

Open the series (only on the maintainer's word; each against the one before, the first against `main`):
`gh pr create -R wasabipesto/nice --head wasabipesto-bot:prs/midout-NN-… --base <parent> --title … --body-file
bodies/prs-midout-NN-….md` (stacked PRs upstream need the parent branch upstream; until then open each against
`main` in order and rebase by merge as each merges).

## Log (newest first)

- 14:11 runner 4 hands over: series COMPLETE. Source `dev/mo-server` still `02b1916a`, `origin/main` still
  `4c4432fa` (`git ls-remote` 14:10). 17–19 cut, verified on eventeo, pushed to the fork (17 13:43, 18 13:58, 19
  14:10), bodies drafted. New eventeo scripts: `real65.sh` (real2.sh on base-65 fields t 13731/13732, port 18483),
  `benchw.sh` (wide bench). eventeo left on; `keep-up.prs` removed; no process of mine running.
- 13:35 runner 4 (interim): started 13:21 from 16 (source `02b1916a`, main `4c4432fa` unchanged). 17–19 cut on
  ivory (17 `1d855e8f`, 18 `d6e36ae3`, 19 `6adbef17`; 19's tree = `02b1916a`), NOT yet on the fork; on eventeo as
  `wip/prs-17b`, `wip/prs-18b`, `wip/prs-19b` (the first 17, `80948e3f`, failed lint: `anc_cap` never read; refs
  `prs/midout-17…19` on eventeo's clone are those stale first cuts, ignore them). Cut script: ivory session
  scratchpad `cut.py` (not kept). Design change: shared parents stay in 17 (see 17's row when written).
- 13:21 runner 3 hands over. Source `dev/mo-server` still `02b1916a`, `origin/main` still `4c4432fa` (`git
  ls-remote` 13:20). 09–16 cut, verified, pushed, bodies drafted; chain 08→16 checked. eventeo left on,
  `keep-up.prs` kept (series not complete), no process of mine running; `e2e-pg` stopped again (I started it
  12:14 for db.sh/stack.sh); my databases `prs_*` dropped, `nice_e2e`/`nice_known` never touched. `keep-up.director`
  (not mine) exists there. On 09–11, `nice_api`/`nice_jobs` tests were not run (default-members trap; their code
  is unchanged there and is linted); 12–15 ran them with `--workspace`.
- 11:40 runner 3 (interim note): 09 verified and pushed to the fork; 10–16 cut locally (ivory worktree, branches
  `prs/midout-10…16`, pushed to eventeo's clone only), their runs queued on eventeo (`runs/q12.out`, `r11.out`).
- 11:26 runner 3 started from 08. Source `dev/mo-server` still `02b1916a`, `origin/main` still `4c4432fa`.

- 11:26 runner 2 hands over. Source `dev/mo-server` still `02b1916a`, `origin/main` still `4c4432fa`
  (`git ls-remote` 11:25). 04–08 cut, verified, pushed, bodies drafted; chain 01→08 checked with
  `merge-base --is-ancestor`. eventeo left on, `keep-up.prs` kept, no process of mine running there.
- 09:57 runner 2 started from 03.

- 09:56 runner 1 hands over. Source `dev/mo-server` still `02b1916a` (`git ls-remote` 09:56); `origin/main`
  still `4c4432fa`. 01–03 cut, verified and pushed. eventeo left on, `keep-up.prs` kept for the successor, no
  process of mine running there. Smoke hold `keep-up.smoke` was removed by its owner by 09:28.
- 08:57 started; source `02b1916a`, base `4c4432fa`; worktrees made; eventeo hold file touched; baseline
  verification of `4c4432fa` started on eventeo 08:59 (`runs/base`).
