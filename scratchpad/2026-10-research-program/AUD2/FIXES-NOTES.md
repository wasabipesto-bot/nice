# The second audit's findings fixed on `dev/mo-aud2-fixes` (2026-11-29)

Brief: `AUD2/BRIEF-FIXES.md`. Audit: `AUD2/AUDIT.md`. Engineer: one agent, alone, 08:15–11:05 UTC.
Fork branch **`dev/mo-aud2-fixes`**, cut from `aud/mo-soundness-2` (`561d97a7`), new commits only, pushed, no pull
request, not merged. Raw logs and scripts: `AUD2/runs-fixes/` (eventeo `eventeo/`, mayalaran `m4/`).

## The commits (oldest first)

| commit | item | what |
|---|---|---|
| `508afe26` | B1 | wide: read the field's nice numbers before the sampled slice's rerun |
| `f29334f1` | B4 | wide: the sampled slice's in-field count compares checked as well |
| `dc59c973` | C1 | both: drop `C_LSLOTS`/`my_lslots`; the group-size bound says which counters are telemetry |
| `66cfa903` | B2 | both: the sampled slice's rerun runs the final check in probe mode and compares every entry |
| `a9118bcd` | tests | the counter-wrap and group-128 parity tests renamed, the wrap tests assert their outcome |
| `92fc1603` | C2 | narrow: an empty top mask fails the tops' rows law (`A_TDIG`) instead of being padded with "64" |
| `07f1310c` | tests | the narrow transpose fault's docs and its (pre-count) test renamed |
| `8d76436f` | — | rustfmt (the audit's tests were not formatted) |
| **`a5e44146`** | **B3** | both: the phase-2 transposes' bit count (**last**: +1.15 % on CUDA, over the 1.0 % line) |

The final head's tree is byte-identical to `934ea0f2`, the order in which B3 came before the test renames, C2 and
rustfmt; every device binary below was built from `934ea0f2` (tags `f4-t-*`, `fx-fin-bench-*`), so it is the final
head's code. B3 was moved to the end after its timing (the brief's rule); the reorder was done before anything past
`f29334f1` was pushed (no force-push). **Not device-tested as a head of its own: `8d76436f`** (the branch without B3;
built on the M4 as a compile check, fmt clean; its code is B2's `f2-t-*` binaries' plus test renames and C2).

Nothing in the code or test names refers to the audit, an agent or these notes (`grep -i aud2` empty; the
"audit's tests" wording that predates `aud/mo-soundness-2` is left as it was). The audit's five commits keep
their messages (pushed before this work).

## Per item

### B1 (wide): a nice number in the sampled slice reported twice

- **Change:** `run_field_wide` (`gpu_wide.rs`): `gj.nice()` minus `nice_before` now runs before the
  `if let Some((pip, h)) = sample` block (the rerun writes that slice's nice numbers a second time; the next
  field's `nice_before` removes them, as on base 64).
- **Test:** `gpu_wide::tests::cubecl_midout_wide_b10_sampled_nice_reported_once` (tier (b), no feature gate: CI runs
  it on lavapipe WGSL/SPIR-V and Metal). Base 10, shape (0, 2), the 10 fields of the coordinate fixing digit 0, each
  with the sampled check off and on: must report `[69]` once in field 9, nothing elsewhere.
- **Before** (audit, `runs/{vk,cuda}_wnice.txt`): `field t 9 sampled check true (slice Some(9)) … nice [69, 69]`.
  **After:** `nice [69]` with the check off and on — CUDA and Vulkan (RTX 3060, `f2`, 7 s / 3 s), Metal (M4, in the
  tier), and the final head's tier on both runtimes (`f4`).

### B4 (wide): the in-field comparison compared survivors only

- **Change:** `finish_group` (`gpu_wide.rs`) records per slice (pip, survivors, **checked** = Σ `ran[0] − ran[2]`);
  `wide_sample_compare` requires both to equal the CPU's (`cpu.0`, `cpu.1.len()`), as `sample_compare` does on base 64.
- **Tests:** `gpu_wide::tests::wide_field_only_defect_is_loud` and `gpu::tests::field_only_defect_is_loud`
  (`F_PF_FIELD`, 65 / 64 slices of field 77777, one group, sampled check on): must fail with "the field run counted".
- **Before** (audit): wide `SILENT (Ok) … checked 34125017 (-35031 against clean)`; narrow already loud.
  **After** (wide, CUDA): `loud: middle-out wide: sampled CPU check of slice 5055563: the field run counted survivors
  16458977 checked 526073, CPU survivors 16458977 checked 526634`; the same on Vulkan and Metal (slice drawn at random).

### C1: dead `C_LSLOTS`; which group counters are telemetry

- **Change:** `C_LSLOTS`, `my_lslots` and its atomic add removed from `g2_kernel` and `wide_kernel` (word 320 / 360
  left free; B3 now uses it for `C_ERR_T2`). Comments at the group-size `ensure!` in `field_run` and `run_field_wide`
  say that only `survivors` (d·5 + 4) enters an account (its wrap is loud), that children/chunks/flat/kept are
  telemetry (a wrap passes and only `device_counts` is wrong), with the audit's §3 margins: base 64 at 128 flat
  507.7M (8.5×; ~4.2× at 256), kept 246M (17×; ~8.5×), children ~68M (63×), survivors 23.9M (180×); base 65 flat 532M
  mean (8.1×; largest unit ~6.7×, ~3.4× at 256, estimated), kept ~330M (13×; 6.5×), children ~83M (52×), survivors
  ~39M (110×).
- **Tests:** `counter_wrap_is_loud_for_survivors_only` and its wide twin (the audit's wrap tests, now asserting:
  a wrapped telemetry word passes with the clean outcome, a wrapped survivors word fails): pass on CUDA, Vulkan, Metal.

### B2 (both): the final check under the sampled check

- **Change:** in the sampled slice's rerun only, each batch's check is launched after the batch's list length is
  known (one more sync per batch), in its existing probe mode, into a buffer of exactly that length:
  - base 64: `GpuJoin::queue_check` (new; the check launch moved out of `queue_batch`) launches production's
    `check_kernel` with `CHECK_PROBE` (unchanged code in `cubecl_join.rs`); `run_slice_dev_with(…, probe)` returns
    the n it rebuilt; `sample_compare` requires the rebuilt multiset to equal the list's n ("the final check rebuilt
    k of N entries as another n than the list's") and the count to equal the list's length.
  - base 65: `WideJoin::queue_check` (new) launches `wcheck_kernel` with `probe = true` and a `pr` buffer of the
    list's length; `run_slice_with(…, probe)` compares every entry: `pr[i]` = `arith::unique_digits(n, b).0` of the n
    the host rebuilds (`n_of`), and `pr[i] = u32::MAX` (clipped) exactly when n is outside the range (both
    directions); `wide_sample_compare` uses it.
- **Tests:** `gpu::tests::check_input_defect_is_loud`, `gpu_wide::tests::wide_check_input_defect_is_loud` (`F_CHECK_N`,
  field path, sampled check on): must fail with "the final check", and (base 64) a clean run after it must equal the
  first.
- **Before** (audit): `F_CHECK_N field path … SILENT (Ok)` on both paths and runtimes.
  **After:** base 64 `loud: middle-out: sampled check of slice 4977737: the final check rebuilt 338490 of 338490
  entries as another n than the list's`; base 65 loud ("judged … of … entries otherwise than the host"), CUDA,
  Vulkan, Metal.
- **What this covers:** any defect in what the check does with its input on the sampled slice — wrong top records
  from `toprec2`, a wrong P/w6/r0 rebuild, a wrong lead or digits (base 65), and at base 65 also a wrong digit test
  or clip decision — now at the sampled check's rate (AUDIT §4: a defect on every slice is seen in the first field).
- **What it does not cover:**
  1. **The probe-compiled variant is another compile of the kernel** than the one that tests the field's entries
     (`CHECK_PROBE` vs `CHECK_HITS` at base 64, `probe` comptime at base 65): a miscompile present only in the
     production variant is not seen. The rerun's check also runs on another buffer and once alone, not in the
     field's stream.
  2. **At base 64 probe mode shows the rebuilt n, not the digit test** (`CHECK_PROBE` writes every n before/without
     the `pass && uniq == base` decision): a wrong digit test (n² or n³ digits, the gate) is still unseen. The
     existing test mode `CHECK_GATED` writes per entry (distinct digits, gate, mask) with the gate applied as in
     `CHECK_HITS`; comparing it with the host would cover the digit test (not done: the brief named `CHECK_PROBE`).
  3. A dropped nice write (the atomic slot, `nice_cap`) is not exercised: the expected result has no nice number.
  4. Only the sampled slice: a defect confined to slices that are never sampled stays at §4's rate.
- **Cost:** only when the sampled check is on (the route's default): one extra sync and read per batch of the
  rerun (base 64: one batch; base 65: one), the probe variant's compile once per process, and the host comparison
  (~340k / ~527k entries). Measured on the final head vs `hk1` with the sampled check: see "Cost" below.

### B3 (both): the phase-2 transposes' bit count — the last commit

- **Change:** `g2_kernel` (`gpu.rs`) and `wide_kernel` (`gpu_wide.rs`): per round each lane sums `count_ones(xl) +
  count_ones(xh)` over its 4 tasks after the shuffle transpose (after the emulation fault), the wide path's lane 0
  adds the ballots' bits of digits 64.. (`w`-masked piece at W < 32); `plane_sum` → lane 0 `fetch_add` into
  `s_nl[2]` (cleared by thread 2 in its own block: no two atomic stores of one value in a basic block); after the
  barrier that ends phase 2, thread 0 compares `s_nl[2]` with its running `2k · Σ ntake` (20 at base 64; the wide
  kernel takes `cbits = 2·k` as a new runtime argument, so the brute-force bases' shapes are counted right) and adds 1
  to the new error word `C_ERR_T2` (320 / 360) per round it differs; `finish_group` fails on it ("transpose bits").
  Rows past `ntake` (a partly filled last chunk or plane task) are zero by construction and count 0. A cumulative
  comparison needs no reset store; once it differs, every later round of that instance counts too.
- **Tests:** `gpu::tests::transpose_bit_defect_is_loud` (64 slices, sampled check **off**: `F_T2_BIT` on every slice,
  then 2 runs with `F_T2_ONE`, the fault on 1 slice in 64) and `gpu_wide::tests::wide_transpose_bit_defect_is_loud`
  (new wide twin of the emulation fault, `F_T2_BIT` = 1 << 21 / `F_T2_ONE` = 1 << 22, the slice with pip mod 65 = 5:
  1 in 65). Each must fail with "transpose bits".
- **Before** (audit): `T2 every slice, sampled check off: SILENT (Ok) … (-171948 and -4893 against clean)`; one slice in
  64: 16 of 16 runs passed every check. **After** (CUDA, the same on Vulkan and Metal): every slice `transpose bits
  2219015`; one slice in 64 `transpose bits 34735` (both runs); wide every slice `2658896`, one slice `41050`.
- Clean runs with the count: every slice test, fault test, sharing test and the brute-force test of bases 10–25
  (`wide_whole_small_bases_vs_brute_force`, every shape, the clipped ends included) pass (lists below).
- **Bits moved to a wrong column** (the audit's weighted sum): not built. It would add per lane per task two
  multiply-adds on the column side (column index × its popcount; the column index is `sb·W + lane`, known) and on the
  row side Σ of the row's set digit values = Σ_j 2^j · popcount(m & M_j) over the 6 index-bit masks (12 masked 32-bit
  popcounts and shifts per row, plus the wide path's digits 64..), i.e. ~15–20 more integer ops per lane per task
  against ~3 for the plain count. By the plain count's +1.15 % on CUDA I would expect roughly another 1–3 % there
  [judged]; not small enough to add today.
- **Cost (item 5's line):** RTX 3060, base-64 field 77777 after the warm-up field 4095, group 128, `--no-cpu-check`,
  two alternating rounds against `66cfa903` (the head without it), field time of t 77777:

  | runtime | without (`fx-b2`) | with (`fx-b3`) | change |
  |---|---|---|---|
  | CUDA | 59.20, 59.83 s (59.52) | 60.18, 60.22 s (60.20) | **+1.15 %** |
  | Vulkan/SPIR-V | 59.54, 59.60 s (59.57) | 58.83, 58.89 s (58.86) | −1.2 % |

  Over 1.0 % on CUDA, so it is the last commit and not tuned (the Vulkan speed-up is presumably register allocation or
  shared-memory placement moved by the change; not investigated). Counts identical in all eight runs (48,216,914,309 /
  1,384,731,444). Logs `runs-fixes/eventeo/t5/`.

### C2 (narrow): empty top mask

- **Change:** `tdigz2_kernel` (`gpu.rs`): the mask is loaded first, and a live row whose mask is empty is not counted
  in `A_TDIG`, so the tops' rows law (`A_TDIG = tops`) fails loudly instead of the digit "64" spilling into the next
  6-bit field. Host-tops path (`queue_prep`, benches only): refuses a slice with an empty mask. Unreachable at base 64
  (AUDIT C2); no test injects it (no fault bit for it; the change keeps every clean run's `A_TDIG`).

## Verification (what ran, where)

All device binaries of the final tree are from `934ea0f2` (= the final head `a5e44146`'s tree): test binaries
`f4-t-cuda` / `f4-t-spv` (`cubecl-{cuda,spirv},midout-box-tests`, LTO off), benches `fx-fin-bench-{cuda,spv}`.

**eventeo, RTX 3060 (CUDA index 1; Vulkan/SPIR-V `DiscreteGpu(1)`, 32-lane planes), final tree, every test passed on
both runtimes** (`runs-fixes/eventeo/f4/rc.txt`): the CI-sized tier `cubecl_midout` (9 tests incl. the new base-10
one; run alone: `tier3`), `wide_slices_equal_cpu` (unshared, `MIDOUT_WIDE_SHARE=1`, `MIDOUT_FORCE_W=64`),
`wide_faults_are_loud`, `wide_field_parent_sharing_is_exact_and_loud`, `gpu_slices_equal_cpu` (unshared,
`MIDOUT_SHARE8=1`), `audit::accounts_faults_are_loud`, `field_parent_sharing_is_exact_and_loud` (= the
`tests_fx.sh` set), and the fixes' tests: `field_only_defect_is_loud`, `wide_field_only_defect_is_loud`,
`check_input_defect_is_loud`, `wide_check_input_defect_is_loud`, `transpose_bit_defect_is_loud`,
`wide_transpose_bit_defect_is_loud`, `counter_wrap_is_loud_for_survivors_only`,
`wide_counter_wrap_is_loud_for_survivors_only`. `wide_whole_small_bases_vs_brute_force` (bases 10–25, every shape,
shared and field paths with the sampled check) passed on the **GTX 1060** through CUDA and Vulkan (as `brute.sh`
did), and on the RTX 3060 through CUDA at `1133e4e5` (B3 alone). Two irregular rows in `rc.txt`, neither a defect:
a first `tier` row with 0 tests (my script's filter), and `tier2` on CUDA with one failure, `can't allocate buffer`
in `cubecl_midout_wide_b40_slice_equals_cpu`, because I ran it beside the other tests on the same card; run alone
(`tier3`) all 9 pass on both runtimes. Vulkan rc 139 rows are the known exit segfault after "test result: ok".

**Counts of field 77777 = `B65/runs/group2/`** (group 128, every run of the final head and of hk1, both runtimes):
base 64 survivors 48,216,914,309 checked 1,384,731,444; base 65 survivors 69,601,522,205 checked 2,222,575,676;
`nice []`; with the sampled check on (B2's probe comparison included) the same counts and "equal".

**mayalaran, M4, Metal through wgpu** (`runs-fixes/m4/fxb/rc.txt`, the final tree `934ea0f2`): the CI-sized tier
(9 passed) and the eight fixes' tests above, all passed (`fxa`: the same at `6f1ce58a`, before rustfmt). `~/claude/t`
cleared at the end.

**`just lint`**: clean on eventeo (x86_64, Rust 1.100.0 from `rust-toolchain.toml`) at `934ea0f2`
(`runs-fixes/eventeo/lint.txt`, rc 0). On the M4 `cargo fmt --check` is clean but clippy fails on code this series
does not touch (`common/src/cpu_join.rs:986` `unused_self`, `:2093` `unused_mut`, both on aarch64 only; the spirv
clippy needs a Vulkan SDK on macOS) — so lint was taken from eventeo, as the brief allows.

**Fork workflows on the final head `a5e44146`: both green.** "GPU Device Parity" run 46247559497 (42 min, Metal and
lavapipe jobs ok); "Rust Cross-Platform Build, Test, and Release" run 46247562059 (1 h 18 min, every job ok incl.
"Format and clippy"); no macOS rerun needed.

## Cost of the whole series

RTX 3060, two alternating rounds, final tree (`fx-fin`) against `hk1` (`6abf5743`, the kernels of `23823929`), the
timed field t 77777 after a warm-up field, group 128, no sampled check (`runs-fixes/eventeo/fin/`):

| base / path | runtime | hk1 | final | change |
|---|---|---|---|---|
| 64 narrow | CUDA | 59.93, 59.98 s | 59.10, 60.20 s | −0.5 % |
| 64 narrow | Vulkan | 59.39, 59.47 s | 59.00, 58.92 s | −0.8 % |
| 65 wide | CUDA | 95.23, 95.25 s | 95.77, 96.53 s | **+1.0 %** |
| 65 wide | Vulkan | 90.62, 90.61 s | 90.69, 90.69 s | +0.1 % |

The isolated B3 measurement (above, against its own parent, base 64) says +1.15 % on CUDA; against hk1 the base-64
CUDA field is within noise (the final head's two runs differ by 1.1 s), so read base 64 as "about +1 % on CUDA,
nothing on Vulkan" and base 65 likewise. B1, B4, C1, C2 cost nothing measurable.

**The sampled check (B2)**, one field per process with the check on (`chk_*` final, `chkh_*` hk1): the device rerun
of the sampled slice took base 64 CUDA 0.95 vs 0.74 s, Vulkan 0.60 vs 0.37 s; **base 65 CUDA 2.96 vs 0.55 s, Vulkan
3.06 vs 0.68 s**, i.e. about +2.4 s per base-65 field (+2.5 % of a field), +0.2 s per base-64 field. A one-field
process cannot separate the probe variant's compile (once per process) from the per-field host comparison (527k
`unique_digits` on `U384`); if it is mostly the comparison it is worth moving to the CPU-check thread or parallelising
— not measured or changed today.

## Left uncovered / found on the way

- **B2's limits** (above): the probe variant is another compile than the production check; at base 64 the digit
  test itself is not compared (`CHECK_GATED` would); a dropped nice write is not exercised; only the sampled slice.
- **B3's limits**: bits moved to a wrong column with the count kept (a wrong `sl` row index), a false common digit
  (`comm`) computed from correct registers, and a wrong valid mask from a wrong parent index stay sampled-check only.
  The count is per group: a group of 128 that fails is failed whole, with no slice named.
- **C2 has no test** (no fault reaches an empty mask).
- **Not run anywhere**: any of this on a 64-lane card (RX 9070 XT; the AUDIT §6 list still applies, now plus the B3
  count at W = 64 and the probe reruns), and the CI tier's new base-10 test on lavapipe ran only in the fork's CI.
- **`8d76436f`** (the branch without B3) is compile- and fmt-checked on the M4 only.
- Found: the audit's own tests were not rustfmt-clean (fixed in `8d76436f`); the audit had inserted its first wide
  test between `wide_faults_are_loud`'s doc comment and the test (the doc comment is back on its test); clippy on
  aarch64 fails on `cpu_join.rs` at this toolchain (pre-existing, not touched).
- Permissions: one `pgrep -f` I tried (with a bracket pattern that does not match itself) was denied by the
  permission system; I did not work around it and killed by PID found with `ps` instead.

## After the review (2026-11-29, 11:18–13:20 UTC)

Review: `AUD2/REVIEW.md` ("merge with one fix"). New commits on `dev/mo-aud2-fixes`, head **`ed701d6d`**:

| commit | item | what |
|---|---|---|
| `364776b1` | M1 | wide: the rerun's distinct-digit comparison looks the host's digits up in a list made on the CPU thread |
| `6dc7c1eb` | S3 | wide: `commh` initialised in a block of its own (threads 32..63) |
| `9f00f072` | S1 | test `wide_sampled_rerun_with_clipping_equals_cpu` |
| `5fd89c5a` | — | rustfmt |
| `1dc439c9`, `8b34cd68` | item 6 | base 64: the rerun also runs `CHECK_GATED` and compares its words with the host's; rustfmt |
| `ed701d6d` | — | **build fix**: `364776b1` left one `!probe` on what became an `Option` |

**Mistake to note:** `364776b1`..`8b34cd68` (five pushed commits) **do not compile** (`gpu_wide.rs` `queue_batch(..., !probe)`);
I pushed before a compile check. `ed701d6d` fixes it. Everything below was built and run at `ed701d6d` (tags
`g1-t-*`, `fx-g1-bench-*`). CI runs started on `5fd89c5a` were cancelled or failed and are not evidence.

### M1: where the 2.4 s was, and the fix

- `wide_cpu_slice` (now returns `WideCpu = (survivors, sorted list, distinct digits aligned with the list)`)
  computes `arith::unique_digits` of every listed n on the sampled check's CPU thread, split over its threads; the
  rerun's per-entry comparison (`run_slice_with(…, Some((list, digits)))`) rebuilds n with `n_of` (once per entry; the
  loop had called it twice) and requires `pr[i]` = the CPU's digits for that n by binary search. An n missing from
  the CPU's list fails; `pr[i] = u32::MAX` still requires n out of range and any other value in range. Nothing is
  compared less than before.
- Base 64's part was not the same shape (no `unique_digits`; a sort and compare of ~340k u128), so it was left; item 6
  added host work there, which is done on the CPU thread too (`gated_list`).
- **Measured** (RTX 3060, one process of three fields each, sampled check on, group 128; `runs-fixes/eventeo/gtime/m*`):
  the "device rerun" time per field (fields 2 and 3; field 1 includes the probe/gated variants' one-time compile):

  | base, runtime | `hk1` (before B2) | `a5e44146` | `ed701d6d` | cost of B2 now (fields 2–3) |
  |---|---|---|---|---|
  | 65 wide, CUDA | 0.54, 0.54 s | 2.51, 2.57 s | 0.66, 0.67 s | +0.13 s = **0.13 %** of a 95 s field |
  | 65 wide, Vulkan | 0.58, 0.59 s | 2.56, 2.58 s | 0.74, 0.73 s | +0.15 s = **0.16 %** |
  | 64 narrow, CUDA | 0.278, 0.278 s | 0.313, 0.311 s | 0.409, 0.408 s | +0.13 s = **0.22 %** of a 60 s field (incl. item 6) |
  | 64 narrow, Vulkan | 0.313, 0.282 s | 0.359, 0.356 s | 0.452, 0.456 s | +0.16 s = **0.26 %** (incl. item 6) |

  All under the 0.5 % line. The first field's rerun adds ~0.4–0.5 s (compile of the extra variants, once per process).
  So the review was right: ~2.0 s of the 2.4 s was the host loop, not the compile. The CPU thread grew from
  ~31.4 s to ~32.1 s at base 65 and stays far ahead of the card (it waited 0.0 s in every field).
- Counts identical in all 18 field runs (three fields × three heads × two runtimes, per base); field 77777 =
  48,216,914,309 / 1,384,731,444 and 69,601,522,205 / 2,222,575,676 as in `B65/runs/group2/`.

### S1: B2's comparison with clipping in play

`gpu_wide::tests::wide_sampled_rerun_with_clipping_equals_cpu` (tier (c)): on a production join (`caps.probe`
off, asserted), **every slice** of bases 12, 13, 17, 20, 24, 25 in the shapes with f0 ≥ 1 ((1,3), (1,4), (2,4), (2,5);
1,976 slices, the range's clipped first and last prefixes included) through `wide_sample_compare` against the CPU
reference. It runs every slice rather than the field path, because the field path samples one random slice per field
and might never draw a clipped one. **Passed on CUDA (199 s), Vulkan (208 s) and Metal (296 s)**: no finding.
The entries are few at these bases (0–307 per shape). As the review expects, no entry ever came back clipped
(`u32::MAX`): the expansion never lists one. So the test shows the rule never misfires at the clipped ends, but no
clipped entry exists to show the other direction.

### S3: `commh` and the SPIR-V store merge

- **Was the second store dropped? Yes.** I dumped the SPIR-V of the base-65 `wide_kernel` (W = 32, RTX 3060, CubeCL's
  compilation logger, `runs-fixes/eventeo/spv/{f4,g1}_spv.log`). At `a5e44146` the module has **7** `OpAtomicStore`;
  the start-of-instance block stores `%87` (`u32::MAX`) only into `comm`'s variable, not into `commh`'s (`%55`, which
  only the per-round re-init stores). After the split it has **8**, with the `commh` store present. So on
  `wgpu<spirv>` every wide instance's first round ran with `commh` holding stale shared memory. That is safe by
  construction: it is only ANDed, so it can only lose skips. The `kept` counts below show the stale value never cost a
  skip on this field.
- **Timing**, base 65 through Vulkan/SPIR-V, field 77777 after 13731, no CPU check, two alternating rounds:
  `a5e44146` 90.56, 90.92 s; `ed701d6d` 91.17, 91.44 s (+0.6 %). `kept` (chunks the common-mask skip kept) =
  703,165,505,469 in all four, and so are flat, survivors and checked: the skips did not change on this field. The
  +0.6 % is not explained by skipping; I put it down to code placement and did not investigate. (The head also carries
  M1 and item 6, which do nothing without the CPU check.)
- **The same shape elsewhere** (every `.store(` in `gpu.rs` and `gpu_wide.rs` read): none other.
  - Narrow `g2_kernel`'s init stores only `comm` (`if t < 32`).
  - The per-round re-inits are already in separate blocks.
  - `s_nl[0/1/2]` and the shared counters of `anc8`/`hist2`/`scan`/`tops`/`expand` each have a single store per block.
  - Narrow `expand` stores `stat[0]` and `stat[1]` in one block, but of two different loaded values (`lcnt[0]`,
    `slabn[0]`), so not the same-value shape.
  - The `cur[k].store(run)` in loops store a changing value.

### Item 6: `CHECK_GATED` on the base-64 rerun (done)

After the probe launch, each batch of the rerun also launches production's `check_kernel` in its existing
`CHECK_GATED` mode, with its own `ran` (checked: it took n entries) and an output of 4 words per entry. The words are
(distinct digits, gate, 64-bit mask), with the gate applied as in `CHECK_HITS`. `sample_compare` requires them to equal
`gated_words` for each entry's host-rebuilt n. `gated_words` uses `U384` and 6-bit digits:
- the gate is n²'s `s2` digits plus n³'s low `2·gl` digits, all distinct;
- the mask is the gate's digits, plus every digit of n³ if the gate passed.

The host side is computed on the CPU thread (`gated_list`). `check_kernel` is unchanged.

This covers the digit test of production's source (n², n³, the gate, the mask) on every entry of the sampled slice.
What it does not cover:
- `CHECK_GATED` is still another compile than `CHECK_HITS`.
- HITS's own final `select` and atomic-slot store stay outside.
- No fault injects a digit-test defect: the evidence is that every clean sampled slice (tests and the 12 base-64 bench
  fields) agreed word for word, and the check-input fault is still loud (by the probe comparison first).

### Verification at `ed701d6d`

- **RTX 3060, CUDA and Vulkan:** every test passed (`runs-fixes/eventeo/g1/rc.txt`):
  - the CI tier (9 each, run alone);
  - the `tests_fx.sh` set;
  - the eight earlier fixes' tests;
  - the new clipping test.
- **GTX 1060, CUDA and Vulkan:** the brute-force test passed.
- **M4, Metal:** the tier and all nine fixes' tests passed (`runs-fixes/m4/fxd/rc.txt`; `fxc` is the non-compiling
  `5fd89c5a`). `~/claude/t` cleared.
- **`just lint`:** clean on eventeo at `ed701d6d` (fmt and both clippy runs). The M4's clippy fails only on
  `cpu_join.rs` (aarch64) and the spirv SDK, as before.
- **Fork workflows on `ed701d6d`:** GPU Device Parity run 46260095051 **green**; Rust Cross-Platform run 46260097415
  **green** (finished 13:22 UTC).
- eventeo: results copied, hold file removed, powered off 13:14 UTC, one line in its `SYSTEM_STATE.md`.
  `runs-fixes/eventeo/{g1,gtime}.aborted` are the partial runs of the non-compiling head (killed by PID), not evidence.

### Review items not taken

- N5's test weak spots (a: assert that the word wrapped; b: `MIDOUT_RUNS = 2`; c: clean reruns).
- The one-sentence history note it suggests.
