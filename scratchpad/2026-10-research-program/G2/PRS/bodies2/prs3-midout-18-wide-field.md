## midout: wide fields, and base 65 in the client

Eighteenth of the middle-out series (stacked on the wide kernels' WGSL lint). This pull request runs whole
fields on the wide path and checks them with the sampled CPU check, shares the parents' pass inside a field, and
lets the client's `midout` mode search base 65.

### What it changes

- **Fields** (`gpu_wide::search_field_wide`, `WideOptions`):
  - The field's key comes from its first slice.
  - The slices are queued in groups of up to 256 (the route uses 128), with one synchronisation per group.
  - Every account of every slice is checked, and the slices the device reports done must be the slices queued.
  - The group's per-unit counters are summed into the field's counts. `group_counters`, `F_CNT_WRAP`: a counter
    can wrap, and only a wrap of the survivors word reaches an account. The test checks that it is loud.
- **Shared parents inside a field** (`set_parent_sharing`, on by default). The field's slices take at most
  `ANC_LISTS` values of their digits [f0, k − 2). In that case the roots whose depth-(k − 2) ancestor is valid
  are listed once per value at the field's start (`wanc_kernel`, `build_anc`, `anc_for`; at most `ANC_LISTS`
  lists of `anc_cap` roots, a longer list an error). Each slice's `whist` then runs over its list instead of
  every root. The sharing is exact by containment, as on the base-64 path. It has its own account and fault
  bits (`F_SKIP_ANC`, `F_ANC_SPLIT`, `F_ANC_DROP`), and the slice tests run with and without it
  (`MIDOUT_WIDE_SHARE=1`).
- Two more fault bits reach only the field run's slices (`F_PF_FIELD`) or the check's input (`F_CHECK_N`).
- **The sampled CPU check**, as on the base-64 path (`wide_cpu_slice`, `wide_sample_compare`).
  - One random slice is recomputed by the CPU reference with `u128` masks, on host threads, while the card works.
    The field run's survivors and checked for that slice must equal the CPU's.
  - At the end that slice runs again alone on the device. Its check runs in probe mode, and each entry's
    distinct digits must equal the host's.
- **Base 65 in the client.**
  - `route::FieldJoin` gets a `Wide` arm for base 65. Bases 66–70 stay refused: the path computes them, but only
    base 65 has been run end to end.
  - `coord::CLIENT_BASES` becomes `[64, 65]`. The tests that asserted a base-65 claim refused (the client's
    `claims_are_checked_before_work`, `coord`'s `client_bases`) now assert it accepted, with its own quantum and
    padded count, under both coordinates. `coord.rs`'s docs say that clients search base 65 and that bases
    68–70 have a coordinate only for the wide path's measurements.
  - `set_test_fault` maps each fault name to both paths.
  - The client's claim checks gain their base-65 cases.
  - README and `--help` say "bases 64 and 65".
  - In the operator's notes, which appear both in `midout::OPERATOR_NOTES` and the migration's header, base 64
    is inserted first, then 65. A test keeps the two copies equal.

### How it was tested

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `40ca588c`. Then delete this line.⟩

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Device tests on the RTX 3060 through CUDA and through Vulkan (run `p3d18`): ⟨each test, result, time⟩.
- The real client against the real API (run `p3r18`), all on 127.0.0.1: PostgreSQL 17 from this branch's `schema/schema.sql`, base 65 inserted by the insertion script (a second insertion refused), `nice_api` started, `nice_client midout` once through CUDA and once through Vulkan (one real field each, searched and submitted), then `nice_jobs`: ⟨fields, times, counts, the recorded rows⟩.
- Apple Metal (run `p3c18`/`p3a18`): on an Apple M4 (macOS 27.2), `nice_client` built at this commit with
  `--features cubecl` (wgpu, WGSL → Metal; 133 s), one run of `nice_client midout --gpu-backend cubecl` against
  this branch's `nice_api` on the Linux machine (its own PostgreSQL 17 from this branch's `schema/schema.sql`,
  base 65 inserted by this branch's script: 274,625 fields, 100 chunks), through ssh forwards bound to loopback
  at every end. Base-65 field 1 (t 0): 311.76 s, survivors 69,504,455,263, checked 2,219,452,781, 4,225 slices, no
  nice number; recorded as canon. ⟨equal to the RTX 3060's CUDA counts for the same field in p3r18: yes/no⟩
- CPU and lint (run `p3b18`): `just lint` ⟨…⟩; `cargo test --release` (default members: `nice_client`, `nice_common`) ⟨…⟩; `cargo test --release -p nice_common --features gpu --lib` ⟨…⟩; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv` ⟨…⟩; clippy `-D warnings` on `nice_common` lib and tests with `cubecl-cuda,midout-box-tests` and with `cubecl-spirv` ⟨…⟩. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).
- Not yet run at 64 lanes.

### Not in this PR

The wide bench (`midout_wide_bench`, `time_field_wide`). No server code changes here. Because `CLIENT_BASES` now
includes 65, `insert_midout_fields.rs` accepts base 65 without `--any-coordinate` (run above).

Changelog: "Search base 65 in the `midout` mode (#NNN)." `detailed` and `niceonly` are untouched.
