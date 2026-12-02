## midout: the long audits and the staged-reference tests

Nineteenth and last of the middle-out series (stacked on the wide bench). This pull request adds only tests, all
behind the feature `midout-box-tests` (in no default or umbrella set, so CI never builds them): the long CUDA
audits, the memory tests, and the tests against a staged slice. No production code changes. The maintainer can
decline it without losing anything the other pull requests need.

### What it changes

- `audit.rs`:
  - `audit_sweep` (CUDA, hours of CPU): the device against the CPU reference on many real base-64 slices, with
    the prefilter on and off; `AUDIT_THREADS`, `AUDIT_OUT` (a file of per-slice results).
  - `audit_tops_scan` (minutes of CPU): the host's tops against the CPU reference's over many slices.
  - `audit_oom_is_loud` (CUDA): fills the card's memory and checks that a failed allocation is an error, not an
    empty slice.
  - Their helpers (`Ref`, `reference`) and the module docs that describe them.
- `gpu_wide.rs`: `wide_oom_is_loud` and `wide_field_oom_is_loud`, the same memory check on the wide path, and
  `wide_slice_vs_staged`.
- `cpu.rs`: `b64_slice_vs_staged`.
- `mod.rs` and `common/Cargo.toml`: the tier-(c) description names these tests.

The two staged-reference tests compare a slice with data written by a separate implementation of the join that
is not in this repository: `MIDOUT_SU_DIR` names a directory holding such a slice. Without it they cannot run;
they are here so that the comparison can be repeated by whoever has that data.

### How it was tested

**PENDING — the ⟨…⟩ values come from `runs/v3b19`, `runs/v3c19` on eventeo (ref `wip/prs2v3-19`, the same tree as
this commit).**

On one Linux x86_64 machine (Rust 1.100.0).

- clippy `-D warnings` is clean on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` (which
  compiles every test this pull request adds) and with `cubecl-spirv`: ⟨v3c19⟩.
- `just lint` is clean; `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v3b19⟩
  tests; `cargo test --release -p nice_common --features gpu --lib` passes ⟨v3b19⟩; `nice_client` builds with
  `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- None of the added tests was run for this pull request: the sweep takes hours, the memory tests fill the card,
  and the staged tests need staged data.
- The fork's GPU Device Parity workflow (every ignored `cubecl` test of `nice_common` on lavapipe and on
  Metal; none of them is added here) passed both jobs in run 46845340475 (lavapipe 44 min, Metal 23 min) on
  commit `02b1916a`, whose code differs from this branch's in comments, two CPU test names, script docs, the
  changelog and one uncalled database query. It has not run on this branch yet.

### Not in this PR

Nothing else. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
