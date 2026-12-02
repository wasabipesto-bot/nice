## midout: the wide bench

Nineteenth of the middle-out series (stacked on wide fields). This pull request adds `midout_wide_bench`, an example of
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

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `bffa7f8f`. Then delete this line.⟩

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 through CUDA and through Vulkan (run `p3d19`): ⟨each test, result, time⟩.
- `midout_wide_bench` (run `p3e19`): clippy and builds; base-65 field 13731 with `--cpu-check` through CUDA and Vulkan, `MIDOUT_STOP=3`, `--base 64 --fields 77777 --narrow` (both paths, same field), `--pf-digits`: ⟨counts, times⟩.
- CPU and lint (run `p3b19`): `just lint` ⟨…⟩; `cargo test --release` (default members: `nice_client`, `nice_common`) ⟨…⟩; `cargo test --release -p nice_common --features gpu --lib` ⟨…⟩; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv` ⟨…⟩; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` ⟨…⟩. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).
- Not yet run at 64 lanes.

### Not in this PR

The long audit sweeps and the memory tests (test-only, behind `midout-box-tests`). No user-visible change in the client, so no changelog line. `detailed` and
`niceonly` are untouched.
