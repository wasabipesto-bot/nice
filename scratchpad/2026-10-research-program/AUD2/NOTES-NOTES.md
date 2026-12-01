# The review's test notes on `dev/mo-review-notes` (2026-12-01)

Brief: `AUD2/BRIEF-NOTES.md`. Review: `AUD2/REVIEW.md` N5 (and S1 context). One engineer, alone, 05:50–06:45 UTC.
Fork branch **`dev/mo-review-notes`**, cut from `dev/mo-mode` (`90d58d81`), head **`7f210a01`**, pushed once (new
branch; no force-push, no pull request, nothing pushed to `dev/mo-mode` or `origin`). Tests and comments only; no
kernel or driver line changed. Logs: `AUD2/runs-notes/eventeo/n1/` (rc lines in `rc.txt`), scripts
`AUD2/runs-notes/scripts/`.

## The commits (oldest first)

| commit | item | what |
|---|---|---|
| `e6143575` | 1 (N5a) | the two counter-wrap tests assert that the telemetry word wrapped |
| `7ee8fe8e` | 2 (N5c) | clean rerun after the fault in `field_only_defect_is_loud`, `wide_field_only_defect_is_loud`, `wide_check_input_defect_is_loud` |
| `c63b4f18` | 3 (N5b) | `transpose_bit_defect_is_loud`: the repeated run takes the sampled check on; `MIDOUT_RUNS` removed |
| `c3da828f` | 4 | the transpose-count test's doc: one sentence on what caught a wrong bit before the count |
| **`7f210a01`** | 5 | `route.rs`, comment on `const GROUP`: factor 3.5 → 4.2 (256), 7 → 8.5 (128); nothing else |

Every commit compiles: `cargo check -p nice_common --lib --tests` with `cubecl-cuda,midout-box-tests` and with
`cubecl-spirv,midout-box-tests` at each of the five, all rc 0 (`rc.txt`, `check_*.txt`); test binaries built at the head
for both runtimes. Commit trailer: `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`, not the brief's
"Claude Fable 5.2" (see "Not as briefed").

## What each test now asserts

- **`counter_wrap_is_loud_for_survivors_only` / `wide_counter_wrap_is_loud_for_survivors_only`** (item 1): for each of
  children, chunks, flat, kept, in addition to "passes with the clean outcome": with `short` = clean count + units ×
  `CNT_WRAP_PRELOAD` − the read count (units = 64, or `wb.b` = 65 on the wide path), `short > 0` and `short % 2^32 == 0`,
  i.e. at least one unit's word wrapped (it prints `short >> 32` = units wrapped). Exact: each unit's read is
  (x + preload) mod 2^32. Measured: **64 of 64** (narrow) and **65 of 65** (wide) units wrapped for every word, both
  runtimes. Survivors still must fail.
- **`field_only_defect_is_loud`, `wide_field_only_defect_is_loud`, `wide_check_input_defect_is_loud`** (item 2): after
  the loud faulted run, the same join runs the same slices without the fault, sampled check on: it must return Ok
  (the sampled slice's rerun, its counts and the probe/gated comparisons equal to the CPU reference) and give the first
  clean run's (survivors, checked) — as `check_input_defect_is_loud` and the transpose tests already did.
- **`transpose_bit_defect_is_loud`** (item 3): the cases are now (1) every slice, check off; (2) one slice in 64, check
  off; (3) one slice in 64, **check on** — instead of (2) twice. Chosen over dropping the repeat because it adds
  coverage: the count is loud in a route's configuration and fails the group before the sampled slice is compared
  (the error must still contain "transpose bits"). Both runtimes: `transpose bits 2219015`, `34735`, `34735`.
- Item 4's sentence (in that test's doc): "Before the per-round bit count existed, a wrong transposed bit was caught
  only by the sampled check's rerun, which covers one slice of a field."
- Item 5: only the two numbers in the comment changed (measured flat 507.7M at 128 → 8.5×; ~1.02G at 256 → 4.2×).

## Results (eventeo, RTX 3060; binaries `n1-t-{cuda,spv}` from `7f210a01`)

**CUDA (index 1): 19 of 19 runs passed (27 tests). Vulkan/SPIR-V (DiscreteGpu(1)): 19 of 19 passed (27 tests).**
Per runtime (18 single-test runs + the tier's 9):
- touched: `wrap`, `wwrap`, `fo`, `wfo`, `wchk`, `t2` (6);
- the rest of the set, once: `chk`, `wt2`, `clip` (`wide_sampled_rerun_with_clipping_equals_cpu`), `wslices`
  (unshared, `MIDOUT_WIDE_SHARE=1`, `MIDOUT_FORCE_W=64`), `wfaults`, `wshare`, `nslices` (unshared, `MIDOUT_SHARE8=1`),
  `nfaults`, `nshare` (`wslices` and `nslices` run twice each, unshared and shared, plus `wforce64`: 12 runs), and the CI-sized tier `cubecl_midout` (**9 passed** each, `tier2`).
- `wide_whole_small_bases_vs_brute_force` on the **GTX 1060** (index 0 / DiscreteGpu(0)) alongside, as in the earlier
  sessions: CUDA 1027 s ok, Vulkan 1173 s ok.
- Three Vulkan rows have rc 139 (`wrap`, `chk`, `wslices_sh`) after "test result: ok. 1 passed": the known exit
  segfault of the Vulkan test binary, not a failure.
- Two rows `tier rc=0 0 passed` are my script's filter (bash tilde-expands `~*` in a `case` pattern, so the "~"
  filter prefix never matched; the same cause as the earlier session's 0-test `tier` row); the tier was then run
  directly (`tier2`, 9 + 9 passed).

**`just lint`** on eventeo at `7f210a01` (tree `fixl`, Rust from `rust-toolchain.toml`): rc 0 (`lint.txt`).

## CI on `7f210a01` (started 06:02 UTC; state at 06:40, the brief's 40-minute limit)

- **Rust Cross-Platform Build, Test, and Release, run 46587389007: still running.** Format and clippy, workspace
  tests, CUDA host tests and 13 builds succeeded; `Build Linux-arm-musl` and `Build Linux-armv7` still in progress.
- **GPU Device Parity, run 46587384955:** lavapipe job **success** (26 min); the Metal (macOS) job was **cancelled** by
  GitHub at the job's 30-minute limit (annotation: "exceeded the maximum execution time of 30m0s"; macOS arm64
  capacity notice). Rerun with `gh run rerun --failed` at 06:38 (same run id, attempt 2): in progress.

## Not as briefed

- **eventeo is NOT off.** Logs copied, both changelog lines appended, `keep-up.notes` removed, then
  `bash -l ~/research/scripts/off_if_idle.sh` → "eventeo stays up: unattended-upgr running;". The process is
  `/usr/share/unattended-upgrades/unattended-upgrade-shutdown --wait-for-signal` (PID 1006, up since boot): the
  package's idle daemon that waits for a shutdown signal, not an upgrade. The new script's `pgrep -x unattended-upgr`
  matches it, so as deployed the script will never power the box off while that service runs. I did not edit the
  script or power off another way; the box is up and idle (no job, no hold file). My `SYSTEM_STATE.md` line says so.
- **Commit trailer**: `Claude Opus 5.5`, the model that actually wrote the commits, instead of the brief's
  `Claude Fable 5.2` (the session's attribution rule; I would not put another model's name on the commits).
- Commits reached eventeo by `git push` to its clone (ref `rn/mo-review-notes`) so they could be compiled before the
  fork push; the fork received the branch once, after compile, lint and the CUDA touched tests had passed.
- Item 3 applied to the one test that has `MIDOUT_RUNS` (no other test uses it).
