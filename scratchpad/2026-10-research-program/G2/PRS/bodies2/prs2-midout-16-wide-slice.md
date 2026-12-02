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

CI: `gpu-parity.yml`'s Apple-division lint step also runs `midout::gpu_wide::tests::wgsl_dump_for_lint`. That
test dumps every base-65 kernel at the device's plane width and at widths 32 and 64. The step requires each wide
kernel by name and width.

Other changes:

- `mod.rs` lists the module and its tier-(b) test.
- The docs of `cpu.rs`, `mask.rs` and `coord.rs` mention the wide path, and so does `MAXPOP`'s doc in `gpu.rs`.
- The diff is large (about 4,300 lines, of which the tests are a small part) because the path is a whole second
  copy of the device join for two-word masks; the module table is the map for reading it against `gpu.rs`.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 at plane width 32.

**PENDING — confirm every device line against `runs/v2d16` and `runs/v2w16` (on `0d5e25f8`, a tree that differs
from this commit's only in `common/src/db_util/midout.rs` and an attribute in `common/examples/support/args.rs`,
neither compiled into the device tests) and the ⟨…⟩ values against `runs/v3b16`, `runs/v3c16` before this body
is used.**

- Device, through CUDA and through Vulkan (SPIR-V). Every test passed on both:
  - Tier (b), `cubecl_midout_wide_b40_slice_equals_cpu`: base 40, shape (3, 6), slice 1234, 4 classes per
    batch. The tops (20,923) and the survivors equal the CPU reference's, n for n (33,792 checked).
  - Tier (c), `wide_slices_equal_cpu`: the base-65 slice 717171717, shape (4, 10).
    - Equal to the CPU reference: tops 1,701,945, children 42,191,028, chunks 661,279, flat 270,545,130, kept
      166,499,336, survivors 16,482,926 and checked 527,041.
    - The checked n are equal n for n.
    - The device took 3.8–8.1 s for the slice, against about 2 minutes for the CPU reference.
- Kernel lint: the three `wgsl_dump_for_lint` tests the workflow names pass on the RTX 3060 through Vulkan.
  The workflow's own `wgsl-lint.py` command reads ⟨v2w16⟩ shaders, finds every required kernel and flags ⟨v2w16⟩
  sites.
- CPU and lint:
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v3b16⟩ tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes ⟨v3b16⟩ tests;
  - clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with
    `cubecl-spirv`;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  These builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the tier-(b) test on lavapipe (WGSL and SPIR-V) and on Metal, and
  the lint step on lavapipe; it has not run on this branch yet.
- Not yet run at 64 lanes. A wgpu device of another plane width compiles the same kernels for its width.

### Not in this PR

- Whole fields, groups of slices, the sampled CPU check and the fault tests that need them;
- parents shared across a slice's top digit;
- base 65 in the client's route;
- the wide bench.

No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
