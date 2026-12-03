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

The workflow change: the Metal job's `timeout-minutes` goes from 30 to 45. Successful runs of that job on the
fork took 16.4–29.4 minutes (2026-11-25 to 12-02), two builds included, with the middle-out device tests of
the whole series in it (52 + 41 tests in its two steps from 11-29 on, 41 + 32 on 11-25); about 33 minutes is the estimate for the slowest runner seen. The macOS runners differ up to
twofold on the same image and tests. This branch is the first to add a test that job runs.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p5d03`, on this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`): `cubecl_midout_device_tops_equal_host` passes through CUDA (4 s) and through Vulkan (3 s): on slices 712012851, 712012850 and 712012915 the device's tops equal the host's (238,813, 238,872 and 239,016 tops). Both test binaries exited 0.
- CPU and lint (run `p5b03`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 261 passed, 0 failed, 9 ignored in 6 binaries; `cargo test --release -p nice_common --features gpu --lib`: 293 passed, 0 failed, 67 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47056228964 on the fork, 2026-12-03).
- At 64 lanes: this branch's device test was not run there, since the next branch replaces it. The slice tests
  that replace it, which compare device and host tops on every slice, passed at 64 lanes on an AMD RX 9070 XT (see
  the next two descriptions).

### Not in this PR

Parents, the main kernel, expansion, check and per-lane counts; whole fields and the sampled CPU check; shared
parents; kernel lint steps. No user-visible change, so no changelog line. `detailed` and
`niceonly` are untouched.
