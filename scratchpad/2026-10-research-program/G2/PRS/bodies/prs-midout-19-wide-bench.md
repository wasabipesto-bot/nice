## midout: the wide bench

Last of the middle-out series (stacked on wide fields). This pull request adds `midout_wide_bench`, an example of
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

After this pull request the tree equals the series' source.

### How it was tested

All on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 at plane width 32.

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
  - `cargo test --release` passes 306 tests;
  - `cargo test --release -p nice_common --features gpu --lib` passes 314 tests (77 ignored);
  - `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`.

  These builds ran with LTO off.
- Not run: the `--narrow` comparison, and any device other than the RTX 3060.

  The numbers above are for this card only. A wgpu device should expect the Vulkan row's counts exactly and its
  own times.

### Not in this PR

Nothing is left of the series. No user-visible change in the client, so no changelog line. `detailed` and
`niceonly` are untouched.
