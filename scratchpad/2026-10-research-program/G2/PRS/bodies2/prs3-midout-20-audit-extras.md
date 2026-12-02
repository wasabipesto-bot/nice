## midout: the long audits, and compile them in `just lint`

Twentieth and last of the middle-out series (stacked on the wide bench). This pull request adds tests behind the
feature `midout-box-tests` (in no default or umbrella set): the long CUDA audits and the memory tests; and it
makes `just lint` (CI's lint job) compile every test of that feature, so that they cannot stop compiling
unseen. CI still never runs them. No production code changes. The maintainer can
decline it without losing anything the other pull requests need.

### What it changes

- `audit.rs`:
  - `audit_sweep` (CUDA, hours of CPU): the device against the CPU reference on many real base-64 slices, with
    the prefilter on and off; `AUDIT_THREADS`, `AUDIT_OUT` (a file of per-slice results).
  - `audit_tops_scan` (minutes of CPU): the host's tops against the CPU reference's over many slices.
  - `audit_oom_is_loud` (CUDA): fills the card's memory and checks that a failed allocation is an error, not an
    empty slice.
  - Their helpers (`Ref`, `reference`) and the module docs that describe them.
- `gpu_wide.rs`: `wide_oom_is_loud` and `wide_field_oom_is_loud`, the same memory check on the wide path.
- `justfile`: `lint` also runs `cargo check -p nice_common --tests --features gpu,cubecl-spirv,midout-box-tests`
  (the GPU features the lint job already builds; no device needed).
- `mod.rs` and `common/Cargo.toml`: the tier-(c) description names these tests and says that CI compiles them.

### How it was tested

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `8d9062e2`. Then delete this line.⟩

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060 and on an Apple M4 (macOS 27.2).

- Device tests on the RTX 3060 through CUDA and through Vulkan (run `p3d20`): ⟨each test, result, time⟩.
- Metal: on the Apple M4 the first macOS step of the parity workflow, `cargo test --release --features cubecl -p nice_common -- --ignored --nocapture` (wgpu → Metal, WGSL) (run `p3m20` on the M4): ⟨passed/failed/ignored, time⟩. CubeCL's MSL compiler (`cubecl-metal`) was not run.
- CPU and lint (run `p3b20`): `just lint` ⟨…⟩; `cargo test --release` (default members: `nice_client`, `nice_common`) ⟨…⟩; `cargo test --release -p nice_common --features gpu --lib` ⟨…⟩; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv` ⟨…⟩; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` ⟨…⟩. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).
- Not yet run at 64 lanes.

### Not in this PR

Nothing else. No user-visible change, so no changelog line. `detailed` and `niceonly` are untouched.
