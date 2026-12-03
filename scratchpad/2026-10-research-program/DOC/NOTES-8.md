# Notes: the 64-lane evidence in the descriptions and the design document

Brief: `DOC/BRIEF-8.md`. Started 13:12:06 UTC, edits from 13:16:10, render 13:18:52–13:18:59, finished 13:19:16 UTC
(`date -u`). Documents only; git used read-only (`show`, `diff`, `grep`, `ls-tree`). Every number is from
`G2/BUILD/NOTES-W4.md` or `G2/window_2026-12-03/` (rc lines in `demoux/out/steps12.out`, `step5.out`, `step4.out`).

## Files changed

Descriptions, `G2/PRS/bodies2/`:
- `00-series-overview.md`: RX 9070 XT row added to "What ran where" (04, 05, 16, 18 tests; benches 07, 19; client 13, 20 of 20 agreeing; RADV normal end 0); "64 lanes … maintainer's" dropped from "Not run anywhere".
- `prs3-midout-03`: its own test was not run at 64 lanes (removed by 04); points to 04/05.
- `04`: `gpu_slices_equal_cpu` (5 slices, 42 s), `check_rebuilds` (1 s); `slice_part_equals_cpu` not run.
- `05`: the ten narrow tests with times, group128 result, fault messages equal to `p5d05`; four tests named as not run.
- `06`, `17`: lint dump not run at 64 lanes; pointer.
- `07`: `midout_bench` 12 processes rc 0; times pointed to 13; `timing_stop_is_refused` not run.
- `13`: real client against the API beside the RTX 3060 (20 of 20, 17.63 s, 0.963 fs, 2,819 MHz/303 W, 59.1–63.5 s on the RTX 3060, exits 0/143, no 139, no core, jobs rc 0) and the group-size table (route's `GROUP = 128` is added here, `route.rs:24`), no recommendation.
- `16`: `wide_slices_equal_cpu` unshared (38 s). `18`: nine wide tests incl. shared slices; not-run list. `19`: field 77777 32.07 s, 2.029 fs, 2,906 MHz/304 W, counts.
- `20`: pointer; also "The maintainer can decline it" → "It can be declined" (rule violation found).

Every one says the runs used the series' final tree, not the branch's commit.

`~/projects/nice/scratchpad/2026-11-midout-design/`:
- `DESIGN.md`: §1 "Nothing written since 2026-11-25 has run on the RX 9070 XT" replaced (it was false now); §4 fault list gains the 2026-12-03 run; §8 group-128 "not rerun since" amended, new block "At 64 lanes, at `dd8d9188`" (tests, two cards through one server, RADV exits, base-65 field); §9 two rows in the main table, a 64-lane row and the RTX 3060's 20 fields in the real-path table, the group-size table, a note that the base-64/65 time ratio there is now nearer two than three (split not recomputed), the 2026-11-19 b65 row's "not re-run"; §10 first bullet (two machines through one server), 139 bullet (RADV: 3 runs), the two 64-lane bullets replaced by one listing what the run left out and the open 128/256 choice; §11 reading list names `NOTES-W4.md`.
- `interactive/midout-map.html`: end-to-end table gains RX 9070 XT b64 and b65 rows at `dd8d9188` ("nothing later has run on this card" dropped); panels `coord` (chk), `ssearch` (cost), `group` (cost), `submit` (chk).

## Chose not to claim

- Tests a branch lacks, by function body against `dd8d9188` (script in the session scratchpad): 03's test is gone in the final tree; at 04 `gpu_slices_equal_cpu` lacks `MIDOUT_SHARE8` (the sh8 run not claimed); at 05/06 five tests differ only by `GpuOptions { host_threads, device_tops }` (stated); wide tests other than `wide_slices_equal_cpu` start at 18; `MIDOUT_WIDE_SHARE` absent at 16. The brief's "the tests of a branch are the same code there" is therefore qualified, not repeated. Shared test helpers were not compared.
- No base-64/65 ratio or derived figure written; no window-3 comparison ("before the read fix") in the descriptions.
- Not changed, stale: overview "Not run anywhere: the fork's parity workflow on these branches" (it has run); 13's "On one Linux x86_64 machine with an RTX 3060" header line; §6.12 has no pointer to the new group table.

## Last lines

- Checker (`tools/check_refs.py interactive/midout-map.html`): `127 refs, 0 bad`.
- Renderer (BRIEF-6 podman command): `nodes 45 bad panels []`, `phone width … [ 390, 390 ]`, `errors []`. Looked at `screenshots/map-full-light.png`: both new rows in the end-to-end table render.
- No write was declined.
