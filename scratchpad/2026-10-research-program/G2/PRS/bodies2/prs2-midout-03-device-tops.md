## midout: base 64 on the device, the tops of a slice

Third of the middle-out series (stacked on the CPU reference). This pull request adds `midout::gpu` (feature
`cubecl`) with the first stage of the base-64 device path: the certified tops of a slice. It also raises the
time limit of the parity workflow's Metal job, which runs the new device test.

### What it changes

A slice is one value of digits 4–8 of `n`. Its tops are the prefixes `n div 64^4`, one per unit (digit 9, `d`)
and lead (`h` in `[2^15, 2^16)`), whose `n²` and `n³` digits at positions ≥ 10 agree over the prefix's whole
interval. The kernels run on one stream with no synchronisation:

- `tops5`: the valid parents of a group of 64 slices. It runs once per group, and the next slice of the same
  group reuses them.
- `tops1`: certifies every prefix, using 32-bit limbs and shifts.
- `tscan` and `tops2`: count the tops per segment (unit, `h mod 63`), scan, and scatter.
- `tdigz2`: writes each top's digits for the probes.
- `toprec2`: writes production's top records (`cubecl_join::TOP_REC_WORDS`) for the full check.

Every kernel adds to a per-slice account word. The host compares each word with what it queued: valid parents
examined against the group's count, and tops certified, placed, given digits and given records against the top
count. A launch that did not run or a failed allocation is therefore an error, not a slice without tops.

The host computes the same tops in `slice_tops`, which is checked against the CPU reference's `unit_tops`.
`GpuJoin::run_tops_dev` runs the stage for one slice, checks its account, and reads the tops back.

`GpuJoin::run_tops_dev` and `check_tops` exist only so that this stage can be tested on its own, and the
records `toprec2` writes are checked here only by their count in the account. The tops are the first half of
the join and the part whose correctness is easiest to state (equal to the host's, top for top); reviewing them
alone keeps the next step, which consumes them, to the join itself. When that step lands, its slice path
replaces `run_tops_dev` and `check_tops`, and its tests assert the same equality of device and host tops on every
slice they run.

The workflow change: the Metal job's `timeout-minutes` goes from 30 to 45. Measured from 2026-11-29 to 12-02 on
the same image and tests, the macOS runners differ up to twofold, and the slowest passed 30 minutes; this branch
is the first to add a test that job runs.

### How it was tested

- CPU (ordinary tests):
  - `top_cert_b64_equals_the_reference`;
  - `slice_tops_equal_the_reference_units` (slice 712012851: 238,813 tops of 2^21 prefixes, equal to the
    reference's per unit).
- Device, tier (b), `cubecl_midout_device_tops_equal_host`, on an RTX 3060 through CUDA and through Vulkan
  (SPIR-V), both passing. It covers slices 712012851, 712012850 (same 64-slice group, reusing its valid parents)
  and 712012915 (next group), with 238,813, 238,872 and 239,016 tops. Device tops, masks, prefilter masks and
  segment bounds equal the host's, after the accounts were checked.
- The fork's GPU Device Parity workflow runs every ignored device test, this one included, on lavapipe (WGSL
  and SPIR-V) and on Metal. It has not run on this branch yet. The test has not been run on lavapipe or Metal
  outside that workflow.
- Not yet run at 64 lanes: everything above ran at plane width 32.
- On the same Linux x86_64 machine (Rust 1.100.0):
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes 261 tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes 293 tests (2 more than before; the new
    device test is ignored there);
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  The test builds ran with LTO off.

### Not in this PR

Parents, the main kernel, expansion, check and per-lane counts; whole fields and the sampled CPU check; shared
parents; kernel lint steps. No user-visible change, so no changelog line. `detailed` and
`niceonly` are untouched.
