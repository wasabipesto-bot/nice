# Independent review of the second cut, `prs2/midout-01…19` (2026-12-02)

Reviewer started 17:31:50 UTC, finished 17:41 UTC. Read only: no branch changed, nothing pushed, nothing built,
no workflow dispatched, no pull request, nothing run on eventeo. Line numbers are in the final tree
(`fork/dev/mo-server` = `caec0a8a`) unless a branch is named.

**Checked mechanically.** Chain `4c4432fa` → 01 → … → 19, one commit each, every parent correct;
`git diff --quiet fork/dev/mo-server prs2/midout-19-audit-extras` (equal); 01 and 02 on the fork at the local ids.
Trees of the run commits against the branch heads (`git diff --stat`): 05 `d21ce2c5`, 06 `095e31a3`, 07 `39fe8423`
and `2a31b531`, 08 `7d4d5fee`, 09 `1539dd91` are the same trees. 04 `3db02810`: one doubled `#[cfg(test)]` before
`mod tests`. 10 `40bb28f7`, 11 `06e21484`: `get_midout_submission_by_claim` only. 12 `b829ebf7`, 13 `b775650e`,
14 `ff3174ba`, 17 `348ef3ef`, 18 `052f8f06`, 19 `597579c1`: that query and the `digits` attribute in
`examples/support/args.rs`. **16 `0d5e25f8`: also `gpu_wide.rs:3851` (`rank_of` calls `queue_prep` with a third
argument the function no longer takes)**, i.e. compiled device code, not only the two files its body names.
Numbers traced: 05's sharing numbers (`BUILD-NOTES.md` §13.3, lines 1061–1071), 03's Metal times
(`BUILD/NOTES-S5CI.md`), the M4 claim in the client (`BUILD/NOTES-S3B.md`: 5 fields on an M4, macOS 27.2).
13's real-field times (70.11 s, 63.69 s, slices 676066378/910947514) are in no file on ivory: they can only be
eventeo's `runs/v2r13`, which I did not read.

## Verdicts

| # | branch | verdict | the fix it needs (ids below) |
|---|---|---|---|
| 01 | coord | ready after named fix | A3, A4 (its own `mod.rs`/`coord.rs` wording; forward reference to the wide path). Already on the fork: see note D1 |
| 02 | cpu-reference | ready after named fix | A4 (`cpu.rs:72`); on the fork: D1 |
| 03 | device-tops | ready after named fix | inherits A3/A4; C9 nice |
| 04 | device-slice | ready after named fix | C1 (fill PENDING; the Q9 sentence as given) |
| 05 | device-field | ready after named fix | A1 (doubled attribute), C1 |
| 06 | kernel-lint | ready after named fix | A1, C1 |
| 07 | bench | ready after named fix | A1 |
| 08 | route-wire | ready after named fix | B1 (move `route.rs` to 13) |
| 09 | schema-queries | ready after named fix | C1 |
| 10 | endpoints | ready | — (A-items change its tree by nothing it compiles) |
| 11 | jobs | ready after named fix | C3 (its database numbers came from a tree that is not this one; say so) |
| 12 | dev-server | ready after named fix | A2 (`midout_audit.py`), C3 |
| 13 | client-mode | ready after named fix | A5 (`client/src/main.rs:234-238`), B1, C1; C8 nice |
| 14 | insert-script | ready after named fix | C1; B5 nice |
| 15 | site | ready | — |
| 16 | wide-slice | **not ready** | C2: the body's PENDING sentence is false and its device evidence (`v2d16`) is not for this tree; device lines must come from `v3d16`. B2/B3 nice |
| 17 | wide-field | ready after named fix | A4 (`coord.rs:40-42` becomes false here), C1 |
| 18 | wide-bench | ready after named fix | C1 |
| 19 | audit-extras | ready after named fix | A6 (`audit.rs:797` "Finding 1.1"), A7 (staged tests), C4 |

## Consolidated fix list, in the order to apply it

### (a) The one source commit on `dev/mo-server` — MUST

- **A1** `common/src/midout/gpu.rs:4727-4728`: `#[cfg(test)]` twice before `#[path = "audit.rs"] mod audit;`.
  **Confirmed.** Remove one. Touches 05–19 (at 05/06 it is `gpu.rs:4507-4508`). No other doubled attribute in any
  branch (scanned every changed `.rs` file of every branch).
- **A2** `scripts/midout_audit.py`: **confirmed**, the first review's item 10 was reworded, not resolved. The
  development server always writes `status` on an accepted record (`midout_coordinator.py:555-561`) and `work` on
  every claim (`:496`), and refuses at start a record without `work` (`:326-334`). Remove the readers of formats it
  never writes: docstring `:10-11` ("or in a record without `status`, the route's telemetry `pipeline.field`") and
  `:14-15` ("Records without `status` (POST /submit …) are read as canons"); `:66-67` (claim "without its field's
  value (trusted by index)"); `describes()` `:88-97` (the `telemetry.pipeline.field` branch); `numbers()` `:100-107`
  (`{"number": n}` objects); `:127`, `:142-145`, `:183-184` (the `older` counter and note). Touches 12–19.
- **A3** `common/src/midout/mod.rs:1` "(development; a working name)" and `:9-10` "This is the only part that would
  ever touch the server" (false: `wire`, `validate`, `db_util::midout` all serve the server). Drop the
  parenthesis; say what `coord` is. Touches 01–19 (01's `mod.rs:1`, `:7-8`).
- **A4** The `(4, 9, 6)` coordinate is described by its history: `coord.rs:31` "the first coordinate", `:35` "The
  device paths still search it", `:103`/`:183-185`/`:656` "the older", `:110-112` `const OLDER` documented as "The
  first coordinate", tests `:608-612` `b64_older_is_the_bit_renumbering`, `:631-634`
  `b64_older_quantum_fixes_digits_6_to_8`; `cpu.rs:72` "the older". Name it by what it is (e.g. `K9`, "the (4, 9, 6)
  coordinate, which fixes digits 6–8") and say why 64/65 accept two coordinates. Also **`coord.rs:40-42`** "Bases 65
  … and 68–70 … have padded coordinates for the wide device path's measurements; no field of them exists or is
  planned" and `:101-102` "(the wide device path's measurements)": false from 17 on (`CLIENT_BASES = [64, 65]`,
  the notes insert 65) and a forward reference to the wide path at 01–15. Touches 01–19 (`cpu.rs`: 02–19).
- **A5** `client/src/main.rs:234-238`: "`midout` is the client's alone for now … Once the server stores
  middle-out work, this type and `SearchMode` can become one." The server stores it from 09. State the fact (the
  mode has its own endpoints and no `SearchMode`). Touches 13–19.
- **A6** `common/src/midout/audit.rs:797-799`: "Finding 1.1: … the production group path must now fail loudly"
  (a reference to a review's numbering, and "now"; lowercase sentence start). Touches 19.
- **A7** `cpu.rs:1611-1619` `b64_slice_vs_staged`, `gpu_wide.rs:6247-6253` `wide_slice_vs_staged`: they need data
  "from an independent implementation" that is in no repository; nobody but the author can run them. Remove them
  (and `mod.rs:50` "No staged data", `:59` "the staged-reference tests", `common/Cargo.toml:45` "staged data"), or
  publish the data and say where. Touches 19 only (both live there).

### (a') Same commit — nice to have

- **A8** `gpu.rs:2866`, `:2892` `#[allow(dead_code)] // the audit's tests only` on `set_fault` /
  `set_split_emulation`, and `gpu.rs:2781-2802` "set by the audit's tests only" on `F_PF_DROP`: `route.rs:158-167`
  also calls `set_fault(F_PF_DROP / F_SKIP_MAIN)` under `midout-fault`, and `gpu.rs`'s own tests call it. Same at
  `gpu_wide.rs:3437`, `:3449`. Say "tests and the `midout-fault` build".
- **A9** `gpu_wide.rs:3275-3279` `set_prefilter_b2` and the digit-by-digit `pf_w` ("kept for A/B timing",
  `:77`, `:1101`): only `midout_wide_bench --pf-digits` uses it. Drop it, or gate it behind `midout-bench`.
- **A10** `gpu.rs:5389-5397` `expansion_bits_profile`: a test that asserts nothing and measures forms the kernel
  does not use ("two-loop", "four records per lane"). Drop it or move it to 19's set.
- **A11** `db_util/midout.rs:692` `get_midout_field_by_id`: no caller but `common/tests/midout_queries.rs:111,115`
  (the same criterion that removed `get_midout_submission_by_claim`); `:390` `insert_midout_field_rows` is `pub`
  with only in-module callers.
- **A12** `scripts/midout_coordinator.py:19,56,213,397,511` `--legacy-path`: the n-range paths are not legacy;
  `--also-ordinary-paths` or similar.
- **A13** `client/src/main.rs:255-266` `ClientMode::search()`'s `unreachable!` (first review, 11): unchanged.
- **A14** `client/src/midout_route.rs:741-745` "fixed by 26.7.2 and 27.2": the evidence is an M5 clean on 26.7.2
  and an M4 clean on 27.2; say that. The line is not wrapped like its neighbours.
- **A15** `client/src/midout_route/tests.rs:862-864`, `:974-976`: `#[cfg(unix)]` before the doc comment.
- **A16** `gpu.rs:73-112`, `gpu_wide.rs:85-124`: 36 module-wide clippy allows each; prune to those needed.
- **A17** `mod.rs:12` "the oracle for the device path" (two paths from 16); `.github/workflows/gpu-parity.yml:179`
  "16-33 minutes": 16.4–29.4 measured on success, ~33 an estimate, all with the full series' device tests.

### (b) Per-branch placement (not in the source)

- **B1 (must)** `common/src/midout/route.rs` and its `mod.rs` lines: from 08 to 13. Nothing calls it and nothing
  tests it at 08–12 (its body says so); it is pure subtraction (08 becomes "the wire"). Adjust 08's and 13's titles,
  commit messages and bodies.
- **B2 (nice)** 16: `run_slice_with`'s `probe` arm (`gpu_wide.rs` at 16 `:3913-3995`, every caller passes `None`)
  and `set_timing_stop` (`:3126`, no caller until 17) → 17; `set_prefilter_b2`/`pf_w` → 18 (if A9 keeps them). If
  not moved, 16's body must say these have no caller until 17/18.
- **B3 (nice)** 16: the WGSL lint hunk (`gpu-parity.yml` +21 and `gpu_wide` `wgsl_dump_for_lint`) can be its own
  small branch after 16, as 06 is for base 64.
- **B4 (nice)** 03: `run_tops_dev`, `check_tops` and their test exist only to be deleted by 04 (first review,
  unchanged). Acceptable with the body's argument; folding 03 into 04 is the alternative.
- **B5 (nice)** 14–16: `coord.rs` test `client_bases` never asserts that base 65 is refused while
  `CLIENT_BASES = [64]` (first review, 15). One assert at 14, replaced at 17.

### (c) Descriptions and commit messages

- **C1 (must)** Fill every ⟨…⟩ and remove every PENDING line from the named runs: 04, 05, 06, 08, 09, 13, 14,
  16–19. Each placeholder names its run, as required.
- **C2 (must)** 16: the PENDING sentence says `0d5e25f8` differs "only in `db_util/midout.rs` and an attribute in
  `args.rs`". It also differs in `gpu_wide.rs` (`rank_of`, compiled into every `cubecl` build), and STATE2 records
  16 as "found broken and fixed (`8098ad53`)". `v2d16`/`v2w16` are not evidence for 16; use `v3d16`/`v3w16`, and
  re-check the quoted numbers (they are the first cut's). Also "The docs of … `coord.rs` mention the wide path" —
  `coord.rs` names it from 01 until A4 is applied.
- **C3 (must)** 11 and 12 quote runs (`v2db11`, `v2b11`, `v2b12`, `v2k12`) made on `06e21484`/`b829ebf7`, which are
  no longer these trees (STATE2's "(same tree)" predates `caec0a8a`). Add the sentence of Q9 case 2 or quote v3 runs.
- **C4 (must)** 19: run 46845340475 was on `02b1916a`, which also differs in `common/examples/support/args.rs` (one
  attribute) — the sentence lists the others but not that one.
- **C5 (must)** After A1–A7, B1: re-cut 01–19, re-fill the bodies' commit ids, and add the Q9 sentences below.
- **C6 (nice)** Commit messages: lines over 72 columns in 01 (73), 02 (73, 73), 03 (74, 73). Author is
  `Claude <claude@example.com>` (a squash merge replaces it).
- **C7 (nice)** 10: "the old `/submit`" (twice) → "the n-range `/submit`". 15: "written in one commit and not
  changed since" → give the blob id the checks ran on.
- **C8 (nice)** 13: the code (`midout_route.rs:26-30`, README) says the join was checked on an Apple M4 under
  macOS 27.2; the body says Metal was not run. Cite that run (NOTES-S3B's M4 client, its commit and what differs) or
  drop the claim from the code.
- **C9 (nice)** 03: say that the 16–33 minutes were measured with the whole series' device tests in the job.
- **C10 (nice)** 05 (1,259 words) and 17 (992) are long; 05's fault-test list can move to a collapsed block.
- **D1 (decision, not a fix)** A3/A4 change 01's and 02's trees, which are already on the fork. The rules forbid a
  force-push; either the director allows one for these two unreferenced branches, or the series gets new names.

## Findings per branch (beyond the list)

- **01** Body accurate; it calls `(4, 9, 6)` "the older" coordinate (A4).
- **02** Clean; the staged test is gone (to 19).
- **03** Metal hunk is here, with a correct reason. Device-tops test is the only device content.
- **04** Fault constants are present with no test that sets them (stated). No forward reference left (checked for
  `sampled`, `field run`, `F_PF_FIELD`, `F_CHECK_N`, `host_tops` arm).
- **05** Sharing body does what the brief asked: measured, attributed (RTX 3080, Vast, one session), not called a
  speed-up; 64-lane request present.
- **06/07** Clean. 07's `args.rs` trimmed to `midout_bench`; 12 restores the `flag` allow.
- **08** `wire` is used from 09; `route` not until 13 (B1).
- **09** Only items with a caller or a test (checked every `pub fn` of `db_util/midout.rs` at 09–14 for a caller);
  "do not apply the migration" present.
- **10** `validate` and `submit_midout` arrive with their only caller. Runs on the new tree (`v3db10`).
- **11** ERROR line without the operator pointer at 11–13; restored at 14 with its test. n-range changes stated.
- **12** A2. Smoke run described precisely.
- **13** Order now right (server before client). `signal-hook-registry` stated. A5.
- **14** The pointer, `plan_midout_base`, `insert_midout_base_rows` arrive with their caller.
- **15** Only the page and one line.
- **16** C2, B2, B3; the runtime string "sampled check of slice" at 16 is inside the unused `probe` arm.
- **17** Shared parents, `F_PF_FIELD`, `F_CHECK_N` here; "Vulkan row's counts" fixed; changelog present. A4.
- **18** Clean. **19** A6, A7, C4.

## First review, item by item (Q6)

S1 workspace wording: **resolved** (every body names default members; `--workspace` only on 09–11, 14).
S2 changelog: **resolved** (six lines, each `(#NNN)`, on 10, 11, 13, 14, 15, 17; no "instead of"/"earlier").
S3 process references: **resolved** in code named there and in bodies; **new ones found**: A3, A4, A6, A2.
S4 lavapipe/Metal: **resolved** (every device body says the parity workflow runs them; 19 cites 46845340475).
o01 **resolved**. o02 staged test: **resolved differently** (to 19). o03 forward ref and Metal limit: **resolved**;
tops-only glue: **not resolved** (B4, argued in the body). o04 forward ref, `F_PF_FIELD`/`F_CHECK_N`: **resolved**;
`audit.rs` split: **resolved differently** (whole to 05, sweeps to 19); long commit lines: moved to 01–03 (C6).
o05 host-tops arm: **resolved** (to 07). o06 bar: **resolved** (folded into 05, measured effect stated).
o07 Metal: **resolved** (03). o08 `args.rs`: **resolved**. o09 "proposal": **resolved**; route uncalled:
**not resolved** (B1). o10 `midout_audit.py` old formats: **not resolved** (A2); docstring: resolved.
o11 changelog, "the source": **resolved**; `unreachable!`: **not resolved** (A13). o12 uncalled queries:
**resolved** (moved; by-claim query removed from source). o13, o14 changelog and pointer: **resolved**.
o15 68–70 sentence: **resolved** (cut at 14–16); 65 not asserted: **not resolved** (B5); `local_api.rs` split: kept
(decided). o16 —. o17 size: **partly** (4,759 → 4,382; shared parents out; test-only production path gone:
`build_anc`, `anc_cap` no longer `cfg(test)`); fault docs: **resolved**. o18 **resolved**. o19 **resolved**.
Series 1 order **resolved**; 2 sizes partly; 3 design doc **not resolved**, migration warning **resolved**, CI/db
statement **resolved in bodies**, `rust-build-test.yml:40` comment still false (pre-existing); 4 deviation
**resolved differently** (19); 5 64-lane request **resolved** (04, 05).

## Answers 7–10

**7. Order and size.** Nothing in 03–19 builds without its parent except: `wire` (08) needs only 01; the server
(09–11) needs only 01, 02 and `wire`; 15 needs only 09 and 11. So 08-wire, 09–11 and 15 could merge before the
device path, but there is no reason to. The server arrives before the client (13) and the dev server (12): right.
**16 cannot be split into independently tested parts without new code**: its kernels (`gpu_wide.rs` at 16 `:205-2613`)
have no caller without the host (`:2614-4038`), and a tops-only stage would need a new driver like 03's. What can
leave by subtraction is small: the lint (B3, ~65 lines), the unused `probe` arm, `set_timing_stop`,
`set_prefilter_b2`/`pf_w` (B2, ~150 lines). Give the body a reading map instead: main kernel `:297-971`;
preparation, tops, expansion, check `:972-2613`; host `:2614-4038`; tests `:4039-4334`; with the module table.
Other large ones: 04 (+2,956), 14 (+2,556, of which 1,974 tests), 10 (+2,554, `api/src/midout.rs` mostly tests),
13 (+2,453, 1,198 tests), 05 (+2,033). None splits cleanly further.

**8. The source.** List (a)/(a') above; A1 and A2 confirmed.

**9. Evidence across a no-op change.** I would accept, as the maintainer:
1. *A doubled attribute* (04 now; 05–19 after A1). `#[cfg(test)]` twice is the same as once; the binary is the same.
   Wording: "The device runs ran on commit X, whose tree differs from this one only by a second, identical
   `#[cfg(test)]` line before `mod tests`; the compiled code is the same."
2. *The removed query and the examples' attribute* (11–14, 17–19). `db_util` is behind `database`, which neither
   the client nor `nice_common`'s device tests enable; `args.rs` is compiled only into examples. Wording: "…ran on
   commit X, whose tree differs from this one only by an uncalled database query (`get_midout_submission_by_claim`,
   feature `database`) and one `#[allow(dead_code)]` in `common/examples/support/args.rs`; neither is compiled into
   the device tests or the client." For `--workspace` database runs the query *is* compiled (uncalled): still
   acceptable, worded "compiled but never called".
3. *Not acceptable*: 16's `0d5e25f8` (compiled device code differs; the tree did not build) — repeat (`v3d16`).
   The fork parity run 46845340475 on `02b1916a` is acceptable for 19 only as "a run of the final code before a
   comment-and-wording commit", with every differing file named (C4).

**10. Missing for a maintainer.** (1) A design note: only module docs explain the join (first review, unchanged).
(2) How to run the database tests is in bodies only: no `justfile` recipe or README line names
`NICE_TEST_DATABASE_URL`/`NICE_TEST_MIDOUT_*`; CI's test job runs default members, so `api` and `jobs` tests never
run in CI (pre-existing; offer the `--workspace` fix separately). (3) `midout-box-tests` is never compiled in CI:
tier-(c) code can rot unseen. (4) Not run anywhere on these branches: 64 lanes; the parity workflow on 03–19;
base 65 insertion against a database; `--narrow`; MSL (`cubecl-metal`); Windows. (5) No body cites a real client
against the real API on a real field (the local-API tests use small bases on the CPU). (6) STATE2 refers to a
"Current table" that does not exist; its table's heads and "(same tree)" notes for 04 and 10–19 are stale.
