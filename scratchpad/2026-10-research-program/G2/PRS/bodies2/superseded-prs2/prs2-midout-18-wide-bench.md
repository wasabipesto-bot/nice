## midout: the wide bench

Eighteenth of the middle-out series (stacked on wide fields). This pull request adds `midout_wide_bench`, an example of
`nice_common` behind the feature `midout-bench`. It times whole fields on the wide path on one device, with no
server.

### What it changes

- **`common/examples/midout_wide_bench.rs`** (new) and its `[[example]]` entry.
  - Bases 64–70, any known coordinate (`--digits`), and the join's settings: `--group`, `--classes`,
    `--maxpop`, `--ninst`, `--no-share-parents` and `--pf-digits`.
  - With `--narrow` (base 64 only), each field also runs through the 64-bit path, alternating, in the same
    process.
  - Output: one line per field with its wall time in fs per admissible n and its counters.
  - The sampled CPU check is off unless `--cpu-check` is given.
  - `MIDOUT_STOP` (environment, this bench only) times the stages up to a stop. It uses the library's
    `WideJoin::stop_set` and `time_field_wide`, which this pull request adds; `search_field_wide` still refuses a
    join with a stop.
- **Docs.** `support/args.rs`, `midout_bench.rs`, `midout/mod.rs` and the README name the new example.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 at plane width 32.

**PENDING — confirm against `runs/v2e18` (benchw; on `052f8f06`, which differs from this commit only in
`common/src/db_util/midout.rs`, not compiled into the example, and the removed `#[allow(dead_code)]` on
`support::args::digits`) and the ⟨…⟩ values against `runs/v3b18`, `v3e18` before this body is used. The table's
times and sampled slices are the earlier run's and must be replaced by `v2e18`'s.**

- Base-65 field t = 13731 under `(4, 8, 5)`, with the sampled CPU check, 65 shared lists:

  | runtime | time | fs per admissible n | sampled slice |
  |---|---|---|---|
  | CUDA | 98.10 s | 6.2072 | 732768193, equal |
  | Vulkan (SPIR-V) | 93.51 s | 5.9172 | 964826289, equal |

  Both runs counted survivors 69,600,528,738 and checked 2,222,514,230. These are the same counts as the
  client's run of that field in the previous pull request.
- The timing stop, `MIDOUT_STOP=3` through CUDA: 80.52 s, 5.0950 fs per admissible n.
- Builds and lint:
  - clippy `-D warnings` is clean on `midout_wide_bench` and `midout_bench` with `cubecl-cuda,midout-bench` and
    with `cubecl-spirv,midout-bench`;
  - both release builds succeed, and `--help` works;
  - `just lint` is clean;
  - `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v3b18⟩ tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes ⟨v3b18⟩ tests;
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  These builds ran with LTO off.
- The fork's GPU Device Parity workflow has not run on this branch yet; the branch adds no device test, and CI
  builds no example under `midout-bench`.
- Not run: the `--narrow` comparison, and any device other than the RTX 3060. Not yet run at 64 lanes.

  The numbers above are for this card only. A wgpu device should expect the Vulkan row's counts exactly and its
  own times.

### Not in this PR

The long audit sweeps, the memory tests and the tests against staged data (test-only, behind
`midout-box-tests`). No user-visible change in the client, so no changelog line. `detailed` and
`niceonly` are untouched.
