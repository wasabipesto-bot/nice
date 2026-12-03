## midout: the wide device path, one slice

Sixteenth of the middle-out series (stacked on the site), and the first of its base-65 part. Bases above 64 need
digit masks wider than one 64-bit word, so this pull request adds a second device path, `midout::gpu_wide`, and
runs it on one slice.

### What it changes

`gpu_wide` is a separate path, not a width parameter of `gpu`. The base-64 kernels are left exactly as they are,
so base 64 pays nothing for the wider masks. The module docs give a table that maps each base-64 item to its
wide counterpart. Changes to the narrow path have to be ported by hand, and that table is the guide.

How it differs from the base-64 path:

- **Masks** take two words: digits 64..b go in a high `u32`.
- **Digits** of r², r³, n² and n³ are found by dividing base-b² limbs by comptime constants.
- **Top digits** are 7-bit fields, 4 per word, in up to 5 words.
- **Chunks** have more rows: digits 64..b are transposed by ballots.
- **Range ends** of the padded coordinate are clipped per top.
- **Jobs** run as `ninst` instances of `PMAX` probes.
- **Check**: the path has its own full check, `wcheck_kernel`. Production's check keeps a mask in one word and
  refuses bases above 64.

A slice runs through these stages:

1. Tops: the top hierarchy (`wtops5`), then the compact tops list (`wtops1` → `wscan` → `wtops2` → `wtdigz`).
   This is the wide path's only tops pipeline, so it comes in here.
2. Parents: `whist`, `wscan`, `wscatter`, `wsort`, over every depth-4 root.
3. The main kernel (`wide_kernel`).
4. The expansion and its prefilter (`wexpand_kernel`).
5. The check (`wcheck_kernel`).
6. The done word (`wdone_kernel`).

Every stage writes to the slice's account (`A_*`), and `check_slice` compares each word with what the host
queued. The same conservation laws hold as on the base-64 path. Fault bits and the split-plane emulation work as
on the base-64 path: the emulation is compiled in only when a test asks for it.

Other changes:

- `mod.rs` lists the module and its tier-(b) test.
- The docs of `cpu.rs` and `mask.rs` mention the wide path, and so does `MAXPOP`'s doc in `gpu.rs`.
- Three items have no caller in this pull request: the `probe` arm of `run_slice_with` (the device half of the
  sampled check; every call here passes `None`) and `set_timing_stop`, which the whole-field run uses, and
  `set_prefilter_b2` with the digit-by-digit prefilter `pf_w`, which only a bench uses (`pf_w2` is the default).
- The diff is large (about 4,280 lines) because the path is a whole second copy of the device join for two-word
  masks. A reading map of `common/src/midout/gpu_wide.rs`: the module docs and the table of counterparts (lines
  1–204); the main kernel (`mod wk`, 205–971, `wide_kernel` from 297); preparation, tops, expansion and check
  kernels (`mod wp`, 972–2613); the host side (`WideBase`, `WideJoin`, accounts, 2614–4038); tests
  (4039–4281). Read each part against its row of the table in `gpu.rs`.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 (run `p3d16b`, on the same `common/` as this branch; test binaries built with `cubecl-cuda,midout-box-tests` and `cubecl-spirv,midout-box-tests`): the six `cubecl_midout_` tests (`slice_part_equals_cpu`, `shared_parents_slice_part_equals_cpu`, `check_rebuilds_the_survivors`, `faults_are_loud`, `timing_stop_is_refused`, and the new `wide_b40_slice_equals_cpu`) pass through CUDA (103 s) and Vulkan (103 s); `wide_slices_equal_cpu` passes through CUDA (127 s) and Vulkan (125 s): base-65 slice 717171717 on the wide path, every count equal to the CPU reference's (tops 1,701,945, survivors 16,482,926, checked 527,041).
- CPU and lint (run `p6b16`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 306 passed, 0 failed, 9 ignored in 8 binaries; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. On the same `common/` as this branch (run `p3b16b`): `cargo test --release -p nice_common --features gpu --lib`: 314 passed, 0 failed, 73 ignored; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` is clean. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; on this branch both jobs passed (run 47069569566 on the fork, 2026-12-03; the Metal job on its second attempt, the first never got a macOS runner).
- At 64 lanes, on an AMD RX 9070 XT (Mesa RADV 26.1.6, Vulkan through wgpu, SPIR-V; the log reports plane width
  64), 2026-12-03, with the series' final tree, not this branch's commit (the test is this branch's, unchanged
  there): `wide_slices_equal_cpu` passes (38 s, base-65 slice 717171717, test binary exit 0). This branch's six
  `cubecl_midout_` tests were not run there.

### Not in this PR

- Whole fields, groups of slices, the sampled CPU check and the fault tests that need them;
- parents shared across a slice's top digit;
- base 65 in the client's route;
- the lint of the wide kernels' WGSL in CI;
- the wide bench.

No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
