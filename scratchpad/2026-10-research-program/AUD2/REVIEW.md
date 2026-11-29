# Independent review of `dev/mo-aud2-fixes` (`561d97a7..a5e44146`), 2026-11-29

**Verdict: merge with one fix** — no soundness defect found in B1, B4, C1, B2, B3 or C2. The one fix is B2's
per-field cost at base 65 (about +2.4 s, +2.5 % of every base-65 field with the sampled check on, the route's
default). That is over the 1 % line the series set for itself, and a small change removes it (item 7). Everything
else below is should-fix or a note.

Method: read only, on ivory, from `git show a5e44146:<path>` (copied to my scratchpad) and the per-commit diffs.
No builds, no runs, no other machine. Line numbers are at `a5e44146`. **[read]** means I checked it in the code.
**[judged]** means it is inferred and was not run.

---

## Findings, ranked

### Must-fix before merge

**M1. B2's host comparison at base 65 costs ~2.4 s per field, on the critical path** [read + judged]
`gpu_wide.rs:4300–4330` (inside `run_slice_with`, which `wide_sample_compare` calls at :4423). For each of the
sampled slice's ~527k entries it runs `WideBase::n_of` and `arith::unique_digits(n, 65)` (`arith.rs:92`). That is
`U384` arithmetic: two multiplies, about 65 `divrem_small` calls on 6 limbs, and two `Vec`s per entry, on one
thread. It runs after the field's last group, so the card waits. It is not a soundness issue, but it is a cost
regression 2.5× the series' own 1 % line. Details and the fix are in item 7.

### Should-fix soon

**S1. B2's comparison has never run with clipping in play (f0 > 0 at the range ends).** [read]
The notes say `wide_whole_small_bases_vs_brute_force` passes "shared and field paths with the sampled check". But
that test builds its join with `caps.probe = true` (`gpu_wide.rs:4859`), and `shared_vs_brute`'s field runs
(:5201) reuse that join. `run_slice_with` then turns the new comparison off (`let probe = probe &&
!self.caps.probe`, :4259). So the brute-force test exercises B4's in-field comparison but not B2's. The only test
that runs B2's comparison at small bases is `cubecl_midout_wide_b10_sampled_nice_reported_once` (:5397). It uses
shape (0, 2), and with f0 = 0 the kernel's clip test (`rf < slo`, `rf > ehi`) can never fire.

By reading, the clip agreement is right:
- The kernel's `out` (`gpu_wide.rs:2624`) is `(p == plo && rf < slo) || (p == phi && rf > ehi)`.
- n = p·b^f0 + rf holds (`n_of`, :2827, matches the kernel's p, :2620–2623).
- Tops exist only for p in [plo, phi] (:1862, :2015).
- The expansion never lists a clipped entry ("not a survivor, never listed", :2480–2482).

So I expect `pr[i] == u32::MAX` never to occur in a real field, and no false failure. But no run has shown it.

Fix: in the brute-force test, run the `shared_vs_brute` field part (or one extra field loop) on a second join with
`caps.probe = false`, for the shapes with f0 ≥ 1 (bases 12–25). The test change is a few lines.

**S2. Nothing has run at 64 lanes, and B3 adds W = 64 branches.** [read]
By reading, the count is right at W = 64 on both paths:
- `xl` and `xh` are the two 32-row halves of the lane's column; the `j == 32` stage only swaps them, so the
  popcount is unchanged.
- The ballot count uses `bal[0] + bal[1]` (`gpu_wide.rs:698–699`).
- `plane_sum` and the `lane == 0` add are in plane-uniform flow (inside `else` of `nch == 0`, and `nch` is
  cube-uniform).

Before the RX 9070 XT does production work, run the eight new tests and one clean field on it. B3's count at
W = 64 and B2's probe reruns are new code on that path, on top of the AUDIT §6 list.

**S3. A pre-existing shape the SPIR-V store merge can hit, next to B3's code: wide kernel `gpu_wide.rs:416–418`.**
[read; effect judged]
```rust
if t < 32u32 {
    comm[t as usize].store(u32::MAX);
    commh[t as usize].store(u32::MAX);   // same value, same basic block
```
These are two atomic stores of one value in one block. This is exactly the `MergeSameExpressions` shape, so on
`wgpu<spirv>` (the 9070 XT's runtime) `commh` may start the instance's first round uninitialised. The code dates
from `2eddb54d` (11-18), after the 11-14 survey, and is not part of this series. B3's own new clear (`t == 2`, :393)
is correctly in its own block.

I judge it **safe for soundness**: `commh` is only ever ANDed (:724), so garbage can only remove common digits
(less skipping, never a false common digit). Each later round re-initialises it in a separate block (:924–926).

Fix: split it into its own `if` block, and check the SPIR-V module's atomic-store count against WGSL, as was done on
11-14.

### Notes

**N1. B3's count reads the registers, not the slices phase 3 reads.** [read]
The count (`gpu.rs:591`, `gpu_wide.rs:626`, plus the ballots at :696–705) is taken after the transpose and before
the `sl`/`slt` stores. It sees a lost, duplicated or spurious bit, lane or row in the transpose. It does not see a
wrong row or offset in the store (:640–660 narrow, :672–688 wide), a failed `slt` clear or the `slt`→`sl` copy at
W < 32, or a wrong parent index (`pq`) feeding phase 2 (that child still has 20 bits).

Both fault tests inject `F_T2_BIT` exactly at the register the count reads (`gpu.rs:584–589`, `gpu_wide.rs:617–624`),
so they prove the count's plumbing (shared word, barriers, error word, host check) and nothing about the uncovered
stretch. The notes name the column case; the `slt` path is unnamed but only matters at W < 32.

**N2. B3 by reading: correct, with no false failure in the cases asked about.** [read]
- **Clear.** `s_nl[2]` is cleared by thread 2 in its own block (`gpu.rs:372–375`, `gpu_wide.rs:393–396`), before
  the `sync_cube()` that follows the `comm` init, well before the first add.
- **Read.** Thread 0 reads it after the `sync_cube()` that ends phase 2 (:681 / :742). The next round's adds come
  only after barriers thread 0 must also pass, so there is no race.
- **Wrap.** `t2want` and `s_nl[2]` are both u32 and wrap together. The equality holds mod 2^32, so a wrap gives no
  false failure, and hiding a defect would need a miscount that is an exact multiple of 2^32.
- **Error word.** `C_ERR_T2` counts rounds per group; it is nowhere near wrapping.
- **Partly filled last chunk and empty classes.** Rows with `mi ≥ ntake` and tasks with `q ≥ nch` have m = 0, so
  they count 0. An empty class (`nch == 0`) never compares.
- **Child popcount.** Phase 1 appends a child exactly when `child_mask`/`child_w` is non-zero, and phase 2 recomputes
  the same function. A non-zero child has popcount(parent) + 2 bits, which gives 2k by induction.
- **Partly filled planes and planes without lane 0.** These already trip `C_ERR_PLANE`; the kernel relies on lane 0
  throughout.
- **`cbits`.** It has one launch site (`gpu_wide.rs:3753`, `2 * wb.k`) and no other launcher in the repository. The
  brute-force shapes (k = 2..5) passed with it on the GTX 1060.
- **Base 65 range.** Base 65 uses one ballot (digit 64). The pad rows are zeroed at the start (:420) and are not
  part of the count, correctly.
- **Bit collisions.** The new fault bits (wide 1<<21, 1<<22; narrow 1<<19, 1<<20) collide with no other fault bit.

**N3. B2 by reading: the field path is unchanged, and the check runs exactly once per batch.** [read]
- **Every field batch passes `check = true`:** `queue` `gpu.rs:3162`, `queue_dev` :3198, the host-path rerun :4047,
  the test helper :5266; wide `queue_slice` `gpu_wide.rs:3889`. This covers group 1 and 128 and shared parents on
  and off (one path).
- **The launch arguments match the old inline launch.** The only differences are `.max(1)` on buffer lengths; the
  wide side has no `F_SKIP_CHECK` (it never had one).
- **Only the sampled rerun passes `!probe`** (:3408 / :4281), and it then launches the probe check itself on the
  ticket's own `scount`/`ran` after a sync, while `surv` still holds that batch's list. The next batch is queued
  only after the host has read the list.
- **Timing stops:** `queue_check` returns below `upto(6)`. The search entry points refuse a stop, and
  `finish_group` returns early.
- **Error paths** return before the next batch.
- **If a batch's check were skipped,** the existing "checked exactly once" account fails: `ran[5] == n && ran[6] ==
  Σi` (`gpu.rs:3830`) and `ran[0] == n && ran[1] == Σi` (`gpu_wide.rs:3987`). A skip is harmless only when n = 0.
- **Can the new check be fooled?** The base-64 comparison is against n the host rebuilds from `thd` and r0, not from
  `top_rec` (:3446–3449). The wide one is against `n_of` from `wb.hlo`, not the kernel argument that `F_CHECK_N`
  bumps. An unwritten `pr[i]` stays 0, and an unwritten probe slot makes `m != n`. All are loud.
- **Edge cases.** An empty batch (n = 0), a nice number (probe writes every entry; wide `pr = 65 =
  unique_digits.0`), and a slice with no tops all pass by reading.
- **The base-64 rerun no longer runs the HITS variant.** Nothing read its output, so this loses nothing.

**N4. B1, B4, C1, C2: correct as claimed.** [read]
- **B1:** the nice numbers are read before the rerun (`gpu_wide.rs:4629`).
- **B4:** checked = Σ(`ran[0]` − `ran[2]`), the same formula as the rerun's `dc.checked`, which was already compared
  with `cpu.1.len()`. So B4 adds no new false-failure case; `shared_vs_brute`'s field runs exercise it at clipped
  ends.
- **C1:** the per-unit words 0–3 feed only `DevCounts` (`gpu.rs:3808–3811`).
- **C2:** `tdigz2` counts a row only if its mask is non-zero (`gpu.rs:2249`); the padded row is still written, so the
  `A_TDIG` law fails loudly. There is no test (acknowledged).
- **Side check:** `toprec2`'s own rows law (:2287) is unaffected.

**N5. Tests (item 4).** [read]
- **Each new test asserts what it names:** "the field run counted", "the final check", "transpose bits", and for the
  wraps `j < 4` passes with the clean outcome while `j == 4` errs.
- **Nothing that was asserted before is now only printed.** The audit's tests printed their results and now assert
  them. The audit's probe-mode sub-experiments in the check-input tests were removed; they only printed.
- **Weak spots:**
  - (a) The wrap tests do not assert that the telemetry word actually wrapped. The −2^32 deltas are only printed;
    a wrap is near-certain at 4 slices, but it is not asserted.
  - (b) `MIDOUT_RUNS = 2` repeats a deterministic run with the sampled check off, which adds nothing.
  - (c) The wide fault tests, and base 64's `field_only`, lack the clean rerun that `check_input_defect_is_loud` and
    the T2 tests do.
- **Where the "seen only by the sampled check" evidence lives now:** only outside the repository: `AUD2/AUDIT.md`
  B3/B2/B4, `AUD2/runs/{vk,cuda}_{t2,chk,wchk,fo,wfo}.txt`, and the audit commits' messages (`7d7e3efb`, `17f8f546`,
  `561d97a7`), which do not reach upstream. Nothing in code or tests records that before B3 the sampled check was
  the only guard. One sentence in the T2 test's doc, or in the PR body, would keep it.

**N6. Hygiene (item 5).** [read]
No added line in `23823929..a5e44146` mentions an audit, an agent, the brief or the notes:
`git diff | grep '^+'` finds only the moved `AUDIT_AGAIN` doc line, which predates the series. The remaining
"audit's tests" and "audited kernel's" wording (`gpu.rs:698, 2767–2817`, `gpu_wide.rs:5845–6079`) is all present at
`23823929`. All `AUD2_*` env vars and test names are gone.

**N7. Asymmetry.** [read]
The wide `run_slice_with` silently skips B2's comparison on a `caps.probe` join (:4259); the base-64 one ignores
`caps.probe`. Production joins have `probe: false` (`WideCaps::for_base`, :2893), so this only affects tests (see
S1).

---

## Item 6: putting the production variant's digit test under a check

From `check_kernel` (`cubecl_join.rs:3475–3690`):
- **`CHECK_HITS`'s only output is a write when `pass && uniq == base`.** At base 64 that happens only for a nice
  number in range; none is known, and a crafted input that hits would *be* one. A crafted out-of-range n breaks the
  fixed-width top limb (`1 << x2` with x2 ≥ 64 is undefined in SPIR-V). So no start-up known-answer test of the
  HITS variant's digit test exists without changing the kernel, and on non-nice input the HITS variant has no
  observable output to compare.
- **`CHECK_PROBE` sets `hit = true`.** In that variant, `uniq` and `pass` are dead code, and with them most of n²
  and n³, so it checks only the rebuild of n.

The cheapest real cover is **per field, on the sampled slice's rerun: launch `CHECK_GATED`** (an existing production
mode). It writes 4 words per entry, indexed by entry i rather than by an atomic slot: distinct digits, the gate,
and the 64-bit digit mask with the gate applied as in HITS. Compare word for word with a host model of the gate and
mask (the model already exists for the `assert_counts` tests, `cubecl_join.rs` ~5989). GATED runs the same source as
HITS up to the final store (n from `top_rec`/r0, n², n³, `put2`, the gate), so it covers the digit test and also
B2's input check: a wrong n gives a wrong mask.

Either replace `CHECK_PROBE` with it (one compile, one launch), or keep both for exact n identity. The residual
shrinks to "a miscompile confined to HITS's final `select` and atomic-slot store", which only the base-10 tests
exercise (another compile). Cost: 4 × 340k words read, plus host digits of 340k n. Do that host work on the
CPU-check thread, as in item 7, or it repeats M1 at base 64.

## Item 7: B2's +2.4 s per base-65 field

**Where the time is** [judged from code and the logs in `runs-fixes/eventeo/fin/chk*`]:
- `tm.sample_dev` times all of `wide_sample_compare` (`gpu_wide.rs:4647–4649`), including the host loop at
  :4306–4323.
- The added time is the same through both runtimes: CUDA 2.96 vs 0.55 s (+2.41), Vulkan 3.06 vs 0.68 s (+2.38). A
  JIT compile of the probe variant would differ between NVRTC and the SPIR-V pipeline, so the added time is
  host-side.
- On base 64, the same change (a probe-variant compile, one extra sync, a sort and compare of 340k u128, no
  `unique_digits`) costs only +0.2 s on both runtimes. That bounds the compile and the sync at roughly 0.2 s.
- So about 2.2 s is the 527k `unique_digits` (`U384`: 2 multiplies, ~65 six-limb `divrem_small`, two `Vec`
  allocations) and `n_of` calls, single-threaded on the FX-6300.

**Smallest change that removes most of it without weakening the comparison:** compute the digits on the CPU-check
thread, which already enumerates exactly these n and finishes long before the card (31 s against a 95 s field;
"waited 0.0 s").
1. In `wide_cpu_slice` (:4378), push `(n, unique_digits(n, b).0)` instead of `n`.
2. In the rerun, look each entry's host-rebuilt `n_of` up in that sorted list (binary search) and require `pr[i]`
   equal to it. `pr[i] == u32::MAX` requires n out of range, as now.

The device's digit count is still compared, entry by entry, with an independent host computation for the same n,
and the set equality `gn == cpu.1` is still required. An even smaller diff is to split the loop over
`sample_threads()` chunks with `std::thread::scope` (about 4× less, ~0.6 s left).

Put an `Instant` around the loop first, to confirm the split before choosing.

---

## What I did not read or do

- I did not build or run anything, and did not re-check the device logs beyond the `fin/chk*` timing lines and the
  `rc.txt` files of `f4` and `m4/fxb`.
- Production's `check_kernel` beyond its modes and the store path, `take_entries`, the CPU reference beyond the
  sink's clip semantics, phase 3a/3b and phase 4 of both main kernels (except the re-init blocks), `wtop_ctx`
  beyond the clip bounds, the expansion beyond its clip comment.
- The group-128 parity tests (renamed only; not rerun on the final tree, though the group-128 bench counts match
  `hk1` on both runtimes).
- The CI workflow runs.
- Bases 66–70.
- The host-tops path beyond C2's `ensure`.

I had no tool or permission denials.
