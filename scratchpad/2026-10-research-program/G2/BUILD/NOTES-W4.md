# Window 4 on the RX 9070 XT (demoux), 2026-12-03: notes

Brief `G2/BUILD/BRIEF-W4.md`, runbook `G2/WINDOW4-PLAN.md`. The code under test was fork `dev/mo-server` at **`dd8d9188`**. It reached demoux as one git bundle (`w4.bundle`, md5 8b1e59f3) and was built in `~/claude-exp-2026-12-03-w4` with rustc 1.100.0, `-j 10` and `CARGO_HOME` inside the workspace. All logs, tables and scripts are in `G2/window_2026-12-03/`:
- `demoux/out/`: every log and sampler file from demoux
- `demoux/scripts/`: the driver
- `eventeo/`: the server side and the follow-up
- `ref3060/`: the RTX 3060 references used for the fault messages
- `loud_compare.txt`, `step5_table.md` and `cleanup_proof.txt`

**Result: every step passed.** Steps 0–6 and the after-window step were all done. Card work ran 12:25–12:57 UTC and demoux was clean by 12:58:16. No code was changed and nothing was pushed. The production API was never contacted:
- Device tests and benches ran with `NICE_API_BASE=http://127.0.0.1:9`.
- The step-3 client always had `--api-base http://127.0.0.1:18700`, a loopback forward to the test server on eventeo.

**State of demoux.** At 12:19 and again before each card step:
- no `nice_client` process was running
- `nice-client` was inactive
- the card was 0–9 % busy

The desktop session was in use throughout (jukebox, librewolf, Discord, Spotify and niri, with load about 2–3). It never loaded the card. `/opt/nice` was never touched.

**Binaries (md5).**
- demoux:
  - `t_mo` 8e779929: `nice_common` lib tests, `cubecl-spirv,midout-box-tests`
  - `mo_bench` eca9614f and `mo_wide_bench` bb6ba2b3: `cubecl-spirv,midout-bench`
  - `client` 0f485eaa: `nice_client`, `cubecl-spirv`
- eventeo (worktree `p6s` at dd8d9188, clean):
  - `nice_api` e1827788
  - `nice_jobs` c961078c (same as 02b1916a's)
  - `nice_client_cuda` e715c702 (`gpu`)

## Steps

| # | what | start–end (UTC) | result against "passes when" |
|---|---|---|---|
| 0 | bundle, three builds, checksums | 12:19:26–12:29:37 (builds 215 s / 99 s / 194 s) | **pass**: all built. Defect in my build script: cargo 1.100 puts the lib-test binary under `target/release/build/nice_common/<hash>/out/`, so `t_mo` was not copied. The first driver start at 12:25:03 exited at once with no binary and nothing reached the card (`out/aborted_1225/`). I copied the binary by hand and restarted at 12:25:15. |
| 1 | exactness at W 64, base 64 first | 12:25:15–12:35:53 | **pass**: 16 of 16 tests passed. Every device log reports `W 64` (`device AMD Radeon RX 9070 XT (RADV GFX1201) (Vulkan, wgpu<spirv>) W 64`). Every fault was loud, with the same message as on the RTX 3060 line for line (digits masked; `loud_compare.txt`: 13 tests, 0 differing lines). |
| 2 | base 65 at W 64 | 12:29:39–12:31:48 | **pass**: 4 of 4 passed. The group-128 test ran beside step 2. |
| 3 | real client to real server | 12:36:14–12:43:36 | **pass**: bank A 10 of 10 recorded as checks agreeing with the RTX 3060's canons, counter for counter. Fields 22–31 are canons with `slices` 4096, and the server rows equal the client log (`compare.py`: 21 fields, 0 problems). The jobs run was rc 0 and reports only field 1's crafted disagreeing check (submission 11, `smoke-crafted`), as expected. |
| 4 | one whole base-65 field, 77777 | 12:43:10–12:44:16 | **pass**: survivors 69,601,522,205 and checked 2,222,575,676, equal to the RTX 3060. Output was "sampled CPU check: slice 58607439 equal" and host waited 0.0 s. Field 13731 (the warm-up) also matched window 3's counts. |
| 5 | slices per group, bench only | 12:44:33–12:57:13 | **done**: the table is below; two rounds. |
| 6 | logs to ivory, forwards, cleanup, proof | 12:57:51–12:58:16 | **pass**: proof below. |
| after | RTX 3060 checks of fields 22–31, then the jobs | 12:58:27–13:09:11 | **pass**: 10 of 10 checks agree (`compare.py`: 0 problems). Jobs incremental and `--full` were rc 0 with the same single crafted disagreement. |

### Step 1 and step 2 tests

Test names come from dd8d9188's source. Every name in the runbook exists unchanged there:
- `accounts_faults_are_loud` is in `midout::gpu::audit`.
- "the group-128 parity test" is `midout::gpu::tests::group128_equals_group1_and_cpu`.
- The wide twins are `wide_transpose_bit_defect_is_loud`, `wide_check_input_defect_is_loud`, `wide_field_only_defect_is_loud` and `wide_counter_wrap_is_loud_for_survivors_only`.
- None of the three removed tests or the `K9` rename is in the runbook.

All tests used their default settings unless the table says otherwise. Each ran in one process, with `--test-threads 1`.

| run | test | env | s | result |
|---|---|---|---|---|
| s1_slices | `gpu_slices_equal_cpu` | `MIDOUT_GPU_SLICES=712012851,270093339,116403413,0,1073741823` (two drawn by splitmix64 from seed 20261203) | 42 | ok, 5 slices |
| s1_slices_sh8 | same | same + `MIDOUT_SHARE8=1` | 51 | ok, 5 slices |
| s1_rebuild | `cubecl_midout_check_rebuilds_the_survivors` | | 1 | ok |
| s1_faults | `accounts_faults_are_loud` | | 6 | ok, all faults loud, F_PF_DROP caught by the sampled check |
| s1_share | `field_parent_sharing_is_exact_and_loud` | | 15 | ok |
| s1_transpose | `transpose_bit_defect_is_loud` | | 4 | ok |
| s1_checkin | `check_input_defect_is_loud` | | 10 | ok |
| s1_fieldonly | `field_only_defect_is_loud` (with its clean rerun) | | 10 | ok |
| s1_wrap | `counter_wrap_is_loud_for_survivors_only` | | 1 | ok |
| s1_wtranspose / s1_wcheckin / s1_wfieldonly / s1_wwrap | the four wide twins | | 4 / 28 / 27 / 3 | ok |
| s1_b10nice | `cubecl_midout_wide_b10_sampled_nice_reported_once` | | 1 | ok |
| s1_clip | `wide_sampled_rerun_with_clipping_equals_cpu` | | 61 | ok |
| s1_g128 | `group128_equals_group1_and_cpu` | `MIDOUT_SEED=20261203` (field t 85019, slices 2688..2816) | 374 | ok: "128 slices' counts and 8 lists n for n equal the CPU's" |
| s2_wslices | `wide_slices_equal_cpu` | | 38 | ok |
| s2_wslices_sh | same | `MIDOUT_WIDE_SHARE=1` | 37 | ok |
| s2_wfaults | `wide_faults_are_loud` | | 13 | ok |
| s2_wshare | `wide_field_parent_sharing_is_exact_and_loud` | | 41 | ok |

The fault-message references (`ref3060/`, `loud_compare.txt`) are the RTX 3060's Vulkan runs:
- `p5d05` at f2a2eaa9 (2026-12-03) for the narrow tests
- AUD2 `runs-notes/n1` at 7f210a01 (2026-12-01) for the wide tests

They are the closest heads with these tests on that card. The messages agree in shape. Their numbers agree too wherever both runs used the same slices.

## Fields 12–31 between the two cards (database `nice_smoke`, final rows 13:08:50)

Every field is at level 2 and every check has `matches_canon = t`. In every row the survivors, checked and slices (4096) are equal between the two cards. Totals: 20 canons, 20 agreeing checks, 0 disagreeing, 20 fields at level 2.

| field | canon (sub, card) | check (sub, card) | survivors | checked |
|---|---|---|---|---|
| 12 | 14 RTX 3060 CUDA | 24 RX 9070 XT | 48,193,255,851 | 1,384,096,421 |
| 13 | 15 | 25 | 48,237,707,169 | 1,385,328,315 |
| 14 | 16 | 26 | 48,221,139,039 | 1,384,928,080 |
| 15 | 17 | 27 | 48,229,632,949 | 1,385,168,386 |
| 16 | 18 | 28 | 48,221,166,622 | 1,384,784,315 |
| 17 | 19 | 29 | 48,213,985,419 | 1,384,641,339 |
| 18 | 20 | 30 | 48,213,989,701 | 1,384,657,392 |
| 19 | 21 | 31 | 48,217,166,138 | 1,384,821,446 |
| 20 | 22 | 32 | 48,226,463,951 | 1,385,034,264 |
| 21 | 23 | 33 | 48,220,494,423 | 1,384,825,080 |
| 22 | 34 RX 9070 XT | 45 RTX 3060 CUDA | 48,215,718,590 | 1,384,665,969 |
| 23 | 35 | 46 | 48,197,757,660 | 1,384,199,688 |
| 24 | 36 | 47 | 48,203,308,658 | 1,384,382,963 |
| 25 | 37 | 48 | 48,216,539,066 | 1,384,731,450 |
| 26 | 38 | 49 | 48,214,824,984 | 1,384,676,324 |
| 27 | 39 | 50 | 48,215,683,186 | 1,384,748,427 |
| 28 | 40 | 51 | 48,210,932,414 | 1,384,587,301 |
| 29 | 41 | 52 | 48,226,421,590 | 1,385,036,318 |
| 30 | 42 | 53 | 48,222,868,602 | 1,384,862,990 |
| 31 | 43 | 54 | 48,217,839,652 | 1,384,752,584 |

The complete per-submission rows are in `eventeo/runs/w4_final_rows.txt`; the comparisons are in `eventeo/runs/compare_w4_demoux.txt` and `compare_w4b_cuda3060.txt`.

Extra rows outside 12–31:
- Field 34 is a level-1 canon (sub 44) from step 3's normal-end run.
- Live claims remain on fields 32 and 33 (the `--repeat` run's stop), 35 (the mid-field stop) and 36 (the RTX 3060's claim ahead). They expire one hour after 12:41:50, 12:42:08, 12:42:53 and 13:07:28.

## Seconds per field on the RX 9070 XT (sampled check on)

**Base 64, through the real client (step 3):**
- 20 fields: median 17.63 s, range 17.45–18.39 s (the first field: 18.39 s).
- That is 0.963 fs per admissible n.
- The card ran at 2,819 MHz median and 303 W (680 of 700 samples ≥ 90 % busy).
- For comparison, the RTX 3060 (CUDA) took 59.1–63.5 s a field on the same fields.

**Base 65, field 77777 (step 4):**
- 32.07 s = 2.029 fs per admissible n, at 2,906 MHz and 304 W.
- The warm-up field 13731 took 33.10 s.
- Window 3 (2026-11-25, before the read fix) took 77.34 s on the same field.

## Group size (step 5)

Setup:
- `midout_bench`, base 64, sampled check on (as on the route)
- fields 4095 (warm-up, dropped), 13107 and 131072
- one process per run, two rounds
- "busy" = ten spinning `sh` loops in a recorded process group
- the desktop was in use as above for every pass (no separate desktop pass)

The "load" column is the 1-minute loadavg at the run's start. It lags behind the busy threads, so the high values on round 2's quiet runs are residue from the busy runs before them, not live load. Full table: `step5_table.md`.

| host | group | round 1 fs/adm n | round 2 | mean | vs 128 | sclk / W (busy ≥ 90 % samples) |
|---|---|---|---|---|---|---|
| quiet | 16 | 1.1355 | 1.0088 | 1.0721 | 1.100 | 2886/300 (only 22 such samples in round 1), 2829/304 |
| quiet | 128 | 0.9894 | 0.9607 | 0.9750 | 1.000 | 2804/303, 2798/303 |
| quiet | 256 | 0.9731 | 0.9735 | 0.9733 | 0.998 | 2800/304, 2792/304 |
| 10 busy threads | 16 | 1.2635 | 1.3086 | 1.2860 | 1.076 | 2553/226, 2801/272 |
| 10 busy threads | 128 | 1.1729 | 1.2167 | 1.1948 | 1.000 | 2816/296, 2836/300 |
| 10 busy threads | 256 | 1.1301 | 1.0880 | 1.1091 | 0.928 | 2828/302, 2827/302 |

What the table shows:
- Quiet, 128 and 256 are equal within noise.
- With ten busy host threads, 256 is about 7 % faster than 128.
- Round 1's quiet group-16 run is slow and was mostly off the operating point (few busy samples).

The choice between 128 and 256 is left to be made from this table, not in the window.

## Exit statuses (step 3; Mesa RADV 26.1.6)

| run | how it ended | status | stop lines | core |
|---|---|---|---|---|
| s3_run1 (`--repeat`) | SIGTERM by recorded PID 1.64 s after the relay's 20th recorded submission (relay 12:42:08.543, signal 12:42:10.182) | **143** | "stop signal 15; finishing the submission in flight, then exiting" / "no submission in flight; exiting" | none |
| s3_run2 (no `--repeat`) | normal end after one field (field 34, canon) | **0** | "1 field(s) searched and recorded" | none |
| s3_run3 (no `--repeat`) | SIGTERM by recorded PID 8 s into its field (12:43:01.407) | **143** | both stop lines, as above | none |
| RTX 3060 bank B (CUDA, eventeo) | SIGTERM after the 10th submission | 143 | as above | (not checked) |

On RADV there was no status 139 in any of the three runs. "None" in the core column means:
- `core_pattern` was `core` and the script requested `ulimit -c unlimited`
- each run's working directory was empty at its end

I did not record whether the hard limit allowed core files.

## Proof of cleanup (`cleanup_proof.txt`, 12:58:15 UTC)

On demoux:
- The workspace is gone, and so is every other `claude-exp*` directory in home.
- No watchdog files remain in `/tmp`.
- None of the 11 recorded process groups or PIDs is alive:
  - 10 run groups (build, two steps12 starts, three clients, step 4, step 5, two busy-thread groups)
  - the watchdog's PID
- 0 processes hold the workspace name in their command line, and 0 run the watchdog script.
- 0 `nice_client` processes; `nice-client` is inactive.
- **0 listeners on 18700.**
- The card was 0 % busy.

On ivory, both forward ssh processes are gone, as are the 18724 listener and the pull loop. On eventeo there is no listener on 18701.

Order of the cleanup:
1. 12:57:51: copied out/ to ivory and verified it by md5 (identical).
2. 12:58:01: stopped the pull loop.
3. 12:58:03: removed the workspace; closed the forwards (PIDs 3070587, 3070550).
4. 12:58:04: stopped the relay (PID 2421).
5. The watchdog (15:05 UTC, tested at 12:20–12:21 on a dummy workspace with a recorded sleeping group: group killed, directory and script removed) saw the workspace gone and removed itself.

eventeo after the follow-up (13:09):
- API stopped by PID; relays stopped; `smoke-pg` stopped, not removed
- no listener on 18700–18702; no nice or relay processes; both cards at 0 %
- `keep-up.w4` removed; `SYSTEM_STATE.md` updated; machine left on

## Failures and process notes

- **No test or check failed. Nothing was repeated for a failure.**
- My `build.sh` missed the lib-test binary's new path. Details are in step 0; nothing ran on the card without a binary.
- On ivory, `setsid nohup … &` forked, so the first PID files of the forwards and the pull loop held the wrong PIDs. I corrected them from `ps` at 12:30, before they were used (`forwards.txt`).
- Not reached: nothing.
