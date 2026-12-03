## midout: lint the wide kernels' WGSL in CI

Seventeenth of the middle-out series (stacked on the wide path's single slice).

This pull request puts the wide path's kernels under the same Apple-division lint as the base-64 kernels.

### What it changes

- `midout::gpu_wide::tests::wgsl_dump_for_lint` (ignored; does nothing unless `CUBECL_DEBUG_LOG` is set): the
  client route's join at base 65 (`WideCaps::for_base(65)`, the base's coordinate and shape), 4 classes per
  batch, one slice's first batch, compiled at the device's plane width and at widths 32 and 64 (the compile-only
  path where the device's differs): production's kernels at every width, and the split-fault emulation build
  at the device's width. Nothing is checked; CubeCL logs the WGSL.
- `.github/workflows/gpu-parity.yml`: the lint step runs it beside the two dumps it already runs and requires
  every wide kernel by name and width in `scripts/wgsl-lint.py`'s input (`WideKernel@65` at widths 32 and 64 and
  in the emulation build, `Whist`, `Wtops5`, `Wtops1`, `Wtops2`, `Wscatter`, `Wexpand`, `Wcheck`, `Wscan`,
  `Wsort`, `Wtdigz`, `Wdone`).

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p3d17`, on the same `common/` as this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`): the six `cubecl_midout_` tests pass through CUDA (104 s) and Vulkan (101 s); `wide_slices_equal_cpu` passes through CUDA (125 s) and Vulkan (124 s).
- The workflow's WGSL lint step as written on this branch (run `p3w17b`, on the same `common/` as this branch): the `wgsl_dump_for_lint` tests it names on the RTX 3060 through Vulkan, then its own `wgsl-lint.py` command, on this branch: the three dump tests pass; the lint reads 61 shaders, every kernel the step requires is among them (exit 0), and it flags 0 sites. (This machine runs the dumps through Vulkan on the card, where CI uses lavapipe.)
- CPU and lint (run `p6b17`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 306 passed, 0 failed, 9 ignored in 8 binaries; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. On the same `common/` as this branch (run `p3b17`): `cargo test --release -p nice_common --features gpu --lib`: 314 passed, 0 failed, 74 ignored; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47069597063 on the fork, 2026-12-03).
- At 64 lanes: `wgsl_dump_for_lint` was not run on a 64-lane device; the wide path's run at 64 lanes is in the
  previous description and the next two.

### Not in this PR

Whole fields on the wide path, base 65 in the client, the wide bench. No user-visible change, so no changelog
line. `detailed` and `niceonly` are untouched.
