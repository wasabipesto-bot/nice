## midout: base 64 on the device, the tops of a slice

Third of the middle-out series (stacked on the CPU reference). This pull request adds `midout::gpu` (feature
`cubecl`) with the first stage of the base-64 device path: the certified tops of a slice. Later pull requests
add the parents, the main kernel, the expansion and the check (one slice), then whole fields, then parents
shared across a digit.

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

`GpuJoin::run_tops_dev` and `check_tops` exist only so that this stage can be tested on its own. The next pull
request replaces them with the slice path, whose tests assert the same equality of device and host tops on every
slice they run.

### How it was tested

- CPU (ordinary tests):
  - `top_cert_b64_equals_the_reference`;
  - `slice_tops_equal_the_reference_units` (slice 712012851: 238,813 tops of 2^21 prefixes, equal to the
    reference's per unit).
- Device, tier (b), `cubecl_midout_device_tops_equal_host`, on an RTX 3060 through CUDA and through Vulkan
  (SPIR-V), both passing. It covers slices 712012851, 712012850 (same 64-slice group, reusing its valid parents)
  and 712012915 (next group), with 238,813, 238,872 and 239,016 tops. Device tops, masks, prefilter masks and
  segment bounds equal the host's, after the accounts were checked.
- The same test is in CI's lavapipe job (WGSL and SPIR-V). It has not been run on lavapipe outside CI, and has
  not been run on Metal.
- `<filled after verification>`: `just lint` clean; workspace tests; `nice_common --features gpu --lib`; and
  `nice_client` built with `gpu` and with `gpu,cubecl-spirv`.

### Not in this PR

Parents, the main kernel, expansion, check and per-lane counts (next pull request); whole fields and the sampled
CPU check; shared parents; kernel lint steps. No user-visible change, so no changelog line. `detailed` and
`niceonly` are untouched.
