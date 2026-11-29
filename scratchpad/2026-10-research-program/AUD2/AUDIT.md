# The middle-out join at `23823929`: second independent soundness audit (AUD2, 2026-11-29)

Brief: `AUD2/BRIEF.md`. Auditor: one agent, alone, 05:46–08:15 UTC. Code read at **`23823929`** (worktree
`~/projects/nice/.worktrees/mo-group`, not modified); every `file:line` below is at that head (`gpu.rs`,
`gpu_wide.rs` = `common/src/midout/`). Tests and fault switches I wrote: fork branch **`aud/mo-soundness-2`**
(cut from `23823929`; commits `2d31625a`, `1fb384b2`, `17f8f546`, `7d7e3efb`, `561d97a7`, pushed, no pull request; every
change is a test, a host-side fault bit, or an emulation-build-only fault block). Device runs: eventeo's RTX 3060
(nvidia-smi index 1) through Vulkan/SPIR-V (32-lane planes, `DiscreteGpu(1)`) and CUDA; raw logs `AUD2/runs/`.

Labels: **[repro]** reproduced on a card, with the log; **[read]** by reading the code; **[arith]** arithmetic on
measured numbers.

## Verdict in five lines

1. **No way for correct kernels on a healthy card to lose a candidate n, or to record part of a field as searched,
   with every check passing, was found on either path at this head.** Every count of B65.5 is in place on both
   paths, and the group size of 128 changes no account: group 128 = 128 groups of 1 count for count, and every slice
   equal to the CPU reference (420 slices' counts, 27 lists n for n, both bases, both runtimes: §5).
2. **One reproducible defect in what a field records** (B1): the wide path (base 65) reads the field's nice numbers
   *after* the sampled slice is run again on the device, so a nice number in the sampled slice is reported twice
   (`[69, 69]`, both runtimes). The development server refuses that body (422) and the client stops; a server built
   from `PROPOSAL-B` would store or compare it wrongly. Base 64 reads in the right order.
   Also on base 65 only (B4, reproduced): the sampled slice's field-run counts are compared by survivors alone, so a
   field-run defect after the bits are read (35,031 checked n dropped) passes; base 64 also compares checked.
3. **The final check is compared with nothing in production** (B2, reproduced): a wrong input to production's
   `check_kernel` (base 64) or to `wcheck_kernel` (base 65) passes every account *and* the sampled check, which stops
   at the prefiltered list; every nice number of such a field would be missed. Running the sampled slice's rerun with
   the check in probe mode and comparing each entry with the host sees the same fault at once (5,413 of 5,413 and
   505,534 of 527,041 entries differ). The probe test has never run on a 64-lane card.
4. **The phase-2 transposes are the one data hand-over inside the join that only the sample sees** (B3,
   reproduced): one spurious bit per round loses 0.023 % of the survivors with every account passing; confined to 1
   slice in 64 it passed every check in 16 of 16 field runs. A count costing two popcounts per lane per task exists
   (each child has exactly 20 digits, so a chunk's columns hold 20 · nv bits).
5. **Counters** (§3, fault injection on both paths): the director is right that per-unit `flat` is the largest
   counter that is read (measured 8.5× below 2^32 in a real group of 128, ~4.2× at 256) and that it enters no
   account; neither do `children`, `chunks` and `kept` (telemetry only: a wrap passes everything and changes only
   the route's `device_counts`); a wrapped `survivors` word is loud; the group-wide `C_LSLOTS` already wraps and is never
   read.

**Before a base depends on this code, I would do three things:** (1) fix B1 (read the nice numbers before the
rerun) and B4 (compare checked in the wide field run), and add B2's probe-mode comparison of the check to the
sampled slice's rerun, so that the last stage of the pipeline is under the sampled check too; (2) run the list in
§6 on the RX 9070 XT at 64 lanes: `wanc` and `wtops1`'s compact list (both new data paths since the card last ran
the code), the check's probe test (never run at 64 lanes) and the split-emulation fault tests (never compiled at
64); (3) add the 20 · nv popcount count to the phase-2 transpose on both paths (B3), the only data hand-over inside
the join that a lane-level defect can corrupt with every count intact.

---

## 1. Findings, ranked

No rank-A finding (a way to lose a candidate or record unsearched work with every check passing, at this head,
with correct code paths) was found. What follows is ranked B (a defect or gap with file:line) and C (limits,
margins, traps for the next change).

### B1. Base 65: a nice number in the sampled slice is reported twice [repro, both runtimes]

- **Where:** `run_field_wide`, `gpu_wide.rs:4467–4483`: the sampled check (`wide_sample_compare`, :4473) runs the
  sampled slice again on the device *including its check kernel*, which appends that slice's nice numbers to the
  join's nice buffer a second time; only then is the field's list read (`let mut nice = gj.nice()?`, :4478) and
  `nice_before` subtracted. Base 64 reads first (`gpu.rs:4346`, before `sample_compare` at :4383; its comment at
  :4386 says why). Present since before `66305ada` (it is at `66305ada:gpu_wide.rs:3982–3987` too); the first audit
  and the mode review (`MODE2/REVIEW.md`: "the multiset difference of `nice_before` … is correct") did not see it.
- **Why no test saw it:** the only base with a nice number in reach of the tests is base 10 (69); I recomputed every
  base the brute-force test covers (10–25) by brute force on ivory: none of 12–25 has one. The field-path part of
  `wide_whole_small_bases_vs_brute_force` (`shared_vs_brute`) runs only for shapes with k − 2 > f0, i.e. bases
  13–25, so it compares empty lists.
- **Reproduction** (`aud2_wide_sampled_nice_once` on `aud/mo-soundness-2`; logs `runs/vk_wnice.txt`,
  `runs/cuda_wnice.txt`): base 10, shape (0, 2), the 10 fields of the coordinate fixing digit 0 (one slice each, so
  the sampled slice is the field), each with the sampled check off and on:

  ```
  AUD2 wide b10 (0, 2) field t 9 sampled check false (slice None): survivors 1 checked 1 slices 1 nice [69]
  AUD2 wide b10 (0, 2) field t 9 sampled check true (slice Some(9)): survivors 1 checked 1 slices 1 nice [69, 69]
  ```
  `MIDOUT_CUDA=1 t_box --ignored --exact midout::gpu_wide::tests::aud2_wide_sampled_nice_once --nocapture`
  (Vulkan: the same without `MIDOUT_CUDA`, after `env_vulkan.sh`). At base 65 the same code runs; a field reports a
  nice number twice whenever it lies in the sampled slice (probability 1/4,225 per nice number).
- **Effect:** `FieldOutcome.nice` → `Submission.nice_numbers` = `[n, n]`. The development server answers 422 ("not
  ascending and distinct", `scripts/midout_coordinator.py:449–451`), so the client stops with an error and the
  field is not recorded; the number survives only in the client's log line (`midout_route.rs:570–577`) and the claim
  is handed out again later. `G2/PROPOSAL-B.md` does not require distinct numbers: a real server built from it would
  store a canon `[n, n]`, and every later check (`[n]`) would disagree with it. Not a lost candidate, but the one
  event the project exists for would be recorded wrongly or refused.
- **What catches it today:** nothing in the client or library (each copy passes "nice" and "in the field").
- **Smallest fix:** read `gj.nice()` before the `if let Some((pip, h)) = sample` block, as base 64 does, and keep the
  checks on that list; add the test above (seconds on any device, lavapipe included) to tier (b).

### B2. The final check is compared with nothing in production [repro, both paths, both runtimes]

- **Where:** base 64: `toprec2_kernel` (`gpu.rs:2243–2272`) writes production's top record (P, w6) from `thd`;
  production's `check_kernel` (`gpu.rs:3583–3602`, `cubecl_join.rs:3475`) rebuilds n from (top record, r0) and
  tests it. Base 65: `wcheck_kernel` (`gpu_wide.rs:2538–2654`) rebuilds n from (thd, the slice's digits, r_f) itself.
  The accounts check only how many entries each took (`ran[5]`/`ran[6]`, `ran[0]`/`ran[1]`) and, for `toprec2`,
  how many rows it wrote (`A_TREC`). The sampled check's rerun compares the prefiltered list, which the host
  rebuilds from the survivor entries and the tops it reads back (`run_slice_dev`, `gpu.rs:3350–3356`;
  `run_slice_with`, `gpu_wide.rs:4176–4190`), never what the check kernel made of them.
- **What would be lost:** every nice number, silently, if the check kernel computes n or its digits wrongly on a
  device (a miscompile of the kind the WGSL lint exists for, a wrong `w6`/`P` from `toprec2`), or the nice write is
  dropped. The expected result of a field is "none", so no count can differ.
- **Evidence it is right today:** `cubecl_midout_check_rebuilds_the_survivors` (probe mode, one class of one slice:
  the check's n = the list; CUDA, lavapipe, Metal in CI) and the wide slice test's per-survivor distinct-digit
  comparison in probe mode (`gpu_wide.rs:4808–4817`; b65 slice 717171717). Neither has run on a 64-lane card as far
  as `G2/window_1125/` and `G2/build4s/` show.
- **Reproduction** (`aud2_check_input_unseen`, `aud2_wide_check_input_unseen`; logs `runs/{vk,cuda}_chk.txt`,
  `runs/{vk,cuda}_wchk.txt`). A host-only fault, `F_CHECK_N`, hands the check a wrong input with every count kept:
  base 64, `toprec2` gets the slice's digits 5–8 with the lowest bit flipped (P wrong in digit 5); base 65, `wcheck`
  gets the lowest lead plus one. The field path with the sampled check on returns **Ok**, counts identical to the
  clean run, on both runtimes:

  ```
  AUD2 F_CHECK_N field path, 64 slices of field 77777, sampled check on: SILENT (Ok): survivors 755023261 checked 21679313 slices 64 nice [] (clean 755023261 21679313 64)
  AUD2 wide F_CHECK_N field path, 65 slices of field 77777, sampled check on: SILENT (Ok): survivors 1069826315 checked 34160048 slices 65 nice [] (clean 1069826315 34160048 65)
  ```
  The same fault seen by the comparison proposed below (the check in probe mode against the host):

  ```
  AUD2 probe mode, class 0 of slice 712012851, fault 0: checked 5413 entries, the check rebuilt 5413 n, 5413 of them survivors
  AUD2 probe mode, class 0 of slice 712012851, fault 268435456: checked 5413 entries, the check rebuilt 5413 n, 0 of them survivors
  AUD2 wide probe mode, slice 717171717, fault 0: checked 527041 entries, the check's distinct digits differ from the host's on 0
  AUD2 wide probe mode, slice 717171717, fault 268435456: checked 527041 entries, the check's distinct digits differ from the host's on 505534
  ```
  Under this fault every nice number of the field would be tested as another n and missed.
- **Smallest fix:** run the sampled slice's rerun with the check in probe mode (`CHECK_PROBE` on base 64, `probe`
  on base 65; a second, small join or a probe buffer only for the rerun) and compare every entry's distinct-digit
  count with `arith::unique_digits` on the host (≈ 340k entries at base 64, 530k at base 65: well under a second).
  That moves the check under the sampled check's statistics (§4) instead of under none.

### B3. The phase-2 ballot transposes have no count; a cheap one exists [repro, both runtimes]

- **Where:** `gpu.rs:528–647` (narrow), `gpu_wide.rs:562–698` (wide; digits 64.. by ballots, :671–698): each plane transposes its 64 rows (children's
  masks) into per-digit columns by `plane_shuffle_xor`, then writes `sl` rows and ANDs ballots into `comm`. These are
  data, not appends (`B65/FIXES-NOTES.md`), so no account sees a lane lost, a wrong shuffle partner, or a column
  stored to the wrong row.
- **How bad:** a *spurious* bit in a column (a child seen with a digit it lacks) rejects pairs that are disjoint:
  **lost survivors**. A *missing* bit only adds pairs (more survivors, later rejected by the prefilter or the check):
  safe. A false common digit (`comm`) skips whole (probe, chunk) pairs: lost. A defect present on every slice is
  caught by the first field's sampled check; a defect that strikes only some rounds (a partial last chunk, a class
  boundary, one plane, a driver's behaviour under occupancy) is caught at the rate of §4 only.
- **Reproduction** (`aud2_transpose_bit_unseen`, logs `runs/{vk,cuda}_t2.txt`; the fault `F_T2_BIT` is compiled only
  into the emulation build, like the split faults): after the shuffle transpose, lane 7 of plane 0's first task
  sets one spurious bit (chunk 0's first child seen with digit 7) once per round. Over 64 slices of field 77777:

  ```
  AUD2 T2 every slice, sampled check off: SILENT (Ok): survivors 754851313 checked 21674420 (-171948 and -4893 against clean)
  AUD2 T2 every slice, sampled check on: LOUD: middle-out: sampled CPU check of slice 4977773: the field run counted survivors 11832815 checked 339637, CPU survivors 11835518 checked 339719
  AUD2 T2 one slice in 64, run 0..9: SILENT (Ok): survivors 755020507 checked 21679236 (-2754 and -77 against clean)
  AUD2 T2 one slice in 64: 10 of 10 runs passed every check
  ```
  (CUDA: the same counts, 6 of 6.) One wrong bit per round removes 0.023 % of the survivors and 0.023 % of the
  checked n with every account passing; confined to 1 slice in 64, the field path passed every check in 16 of 16
  runs (the sampled check finds it with probability 1/64 per run, as §4 says).
- **A cheap count exists:** every valid child has exactly 20 distinct digits (its mask has 20 bits: 18 of the
  parent and 2 new ones, `child_mask`), so for each chunk the columns' total popcount is exactly 20 · nv (nv = the
  chunk's valid rows). After the transpose each lane holds its column(s): one `count_ones` of `xl` and of `xh` per
  lane per task, added per lane into a shared word, and compared with 20 · ntake at the round's end by thread 0
  (an error word, as `C_ERR_*`). Cost: two popcounts and an add per lane per task (four tasks per round) against
  the 3b loop's ~17 loads per entry: well under 1 % by instruction count [judged]. It sees any lost or duplicated
  bit, lane or row; it does not see bits moved to the wrong column with the count kept (a wrong row index on the
  `sl` store), which a second, weighted sum (Σ v · popcount(column v) against the rows' Σ of digit values, 6 masked
  popcounts per row) would see. Not built (the brief: no fixes).

### B4. The wide in-field comparison counts survivors only [repro, both runtimes]

- **Where:** `gpu_wide.rs:3935` records per slice only the survivors in range; `wide_sample_compare` (:4247–4273)
  compares the field run's survivors of the sampled slice with the CPU's, then the rerun n for n. Base 64 compares
  survivors **and checked** from the field run (`gpu.rs:4041–4049`).
- **What it misses:** a defect that occurs only in the field run's context (the shared parent lists, state left by
  the previous slice in a reused buffer, a group effect) and changes the prefiltered list without changing the
  survivor count: the rerun is unshared and alone, so it does not reproduce it.
- **Reproduction** (`aud2_field_only_seen`, `aud2_wide_field_only_unseen`; logs `runs/{vk,cuda}_fo.txt`,
  `runs/{vk,cuda}_wfo.txt`): a host-only fault, `F_PF_FIELD`, makes the prefilter drop ~1/1024 of the survivors in
  the field run only, not in the sampled slice's rerun (a stand-in for any defect of the field run's context that
  keeps the survivor count). With the sampled check on, base 64 is loud and base 65 passes:

  ```
  AUD2 narrow F_PF_FIELD: LOUD: middle-out: sampled CPU check of slice 4977784: the field run counted survivors 11797667 checked 339173, CPU survivors 11797667 checked 339485
  AUD2 wide F_PF_FIELD, 65 slices of field 77777, sampled check on: SILENT (Ok): survivors 1069826315 checked 34125017 (-35031 against clean)
  ```
- **Smallest fix:** record `ran[0] − ran[2]` per slice beside the survivors and compare it with `cpu.1.len()`, as
  base 64 does. (Both paths compare counts only in the field run; an n-for-n comparison of the in-field list would
  need the sampled slice's list kept from the field run, one extra read of ~3–4 MB per field.)

### C1. Counters (item 2): margins at group 128 are about 7× or more; wraps are loud where they matter [repro]

Table in §3. In short: of the five per-unit group words only `survivors` enters an account (the conservation law
and `FieldOutcome.survivors`), and a wrap of it is loud on both paths (shown); `children`, `chunks`, `flat` and
`kept` are telemetry only (a wrap of each passes every check and changes only the route's `device_counts`, shown).
`C_LSLOTS` (word 320 / 360) is summed over all units of a group, wraps within ~17 slices, and is never read: dead
code that a future reader could mistake for a count. **Smallest fixes:** make the four telemetry words u64 on the
host side by reading them per slice-batch (they are already summed into u64), or bound `GROUP` by them in
`field_run` (today the bound is 256 with a comment about ~900 slices); delete `C_LSLOTS` and `my_lslots`.

### C2. `tdigz2` pads an empty top mask with digit "64" [read]

`gpu.rs:2222–2233` (and the host path's `tdigz`, :1404): `first = x.trailing_zeros()` is 64 for an empty mask, and
`64 << 6·(k % 5)` spills into the next field, so an empty-mask top would be read as having digits 0 and 1 and lose
pairs. **Unreachable at base 64** [arith]: a mask is empty only if both the top digit of n² (position 25) and of n³
(position 37) change inside one 2^24-wide top interval; n² changes digit 25 only at n = √2·2^75 and √3·2^75, where
n³/2^222 = 22.63 and 41.57, far from integers (a 2^24 interval moves n³/2^222 by ~3·10^-14). The wide path pads
with a zero row explicitly (`gpu_wide.rs:2125–2150`); the narrow kernel should do the same if the shape or base
ever changes.

### C3. Kernels without a plane-width check [read]

`wtops5`, `wtops1` (wide) and `tops1`, `tops2`, `tdigz2`, `toprec2`, `scatter3`, `expand` (narrow) have no
`PLANE_DIM != w` check. I found each safe: the narrow ones use plane sums whose loss under-counts an account
(loud) or `PLANE_DIM` itself; `wtops5`/`wtops1` compiled for 64 and run on 32-lane planes compute correct ranks
(the second ballot word is 0), and compiled for 32 and run on 64 they under-count the ballot against the per-lane
count (`l5n[0]` vs `l5n[2]`, `tstat[2]` vs `tstat[0]`): loud.

### C4. Other margins (item 2)

See §3's capacity rows. Smallest margins: tops per slice at base 65 (cap 3,000,000, 1.70M seen: 1.76×), slabs at
64 lanes (cap 131,929, 49,099 seen on the RX 9070 XT on 11-25: 2.7×), shared depth-8 lists (cap 3,400,000, ~1.9M
per list: 1.8×). All loud past the cap.

---

## 2. The hand-overs (item 1), base 64 first; the wide path differs where noted

| # | hand-over (where) | a loss there looks like | what sees it (code) | evidence | left uncovered |
|---|---|---|---|---|---|
| 1 | field → slice list (`coord.rs:283` `field_digits`, `cpu.rs:105` `slices_of`, `gpu.rs:4216–4228`) | a slice skipped or repeated | device-counted slices = queued per group (`gpu.rs:3787–3793`) and = the list's length (:4367); the list itself: nothing at run time | first audit's partition test over all 64³/65³ fields; `field_485_equals_496`; Lean `searchField_complete_wq` (model) | a wrong `slices_of` is deterministic and tested, not checked at run time (fine) |
| 2 | slice → `tops5` level, cached per 64 slices (`gpu.rs:3159–3183`, kernel :1994) | a valid parent prefix not listed; the cache reused for another `q` | `tops5 cubes done` = 8192, `A_T1_EXAM` = `l5n[0]` (`check_slice` :3821–3836); appends are per-lane atomics, so list = count | `F_SKIP_TOPS`; cache keyed by `q = pip >> 6` (digits 5–8), and the stream orders the shared `l5` buffer [read] | a wrong certificate: sampled check only |
| 3 | `tops1`/`tscan`/`tops2`/`tdigz2`/`toprec2` → `tseg`, `tmask`, `thd`, `tmhi`, `tdig`, top records | a top not certified, in the wrong segment, wrong digits | `A_T1_CERT` = `tstat[0]` (two independent counts), `A_T2_PLACED`, `A_TDIG`, `A_TREC` = tops (rows only); cap; `MAXPOP` (proven 17) | sweep of 1,073 slices: device tops = host tops; `top_cert_b64` vs reference | contents: sampled check; **top-record contents: nothing (B2)**; empty-mask padding (C2) |
| 4 | shared depth-8 lists (`anc8`, `gpu.rs:972`, `build_anc` :2974) | a root missing from a list | cubes, roots examined = roots, roots certified (per lane) = listed, 0 < n ≤ cap (:3019–3043) | `F_SKIP_ANC`, `F_ANC_SPLIT` (emulation build); wide `F_ANC_DROP` caught by the in-field count | a wrong set with consistent counts: the sampled check's in-field count only (the rerun is unshared) |
| 5 | parents: `hist2` → `scan16` → `scatter3` → `hsort` → `par`, `pseg` (`gpu.rs:1062–1380`) | a parent wrongly uncertified, lost in the scatter or sort | `A_H2_CUBES`, `A_H2_CERT` (per lane) = list, `A_SCAN16`, `A_SCAT` = list, `A_HSORT` cubes; **children law** `A_SC_CHILD` (from the unsorted list) = `A_CHILD` (from the sorted records) | `F_DROP_PARENT` loud | a wrong `parent()` mask on both sides: sampled check (`F_BAD_PARENT`, wide); `hsort` checked by the children law only (a lost and a duplicated record with equal child counts would cancel) |
| 6 | main kernel jobs and probes (`gpu.rs:351–417`) | a job not run, a probe not loaded, a short window | `A_JOBS` = instances (8,064), `A_PROBES` = 8 × tops, `C_ERR_PMAX` | `F_SKIP_MAIN`, `F_DROP_PROBE`, `F_PMAX300` loud | the probe law counts `nprobe` from `tseg`, not the probes' contents in `prob_d`: a wrongly loaded probe is sampled-check only |
| 7 | phase 1 children (ballot append into `pq`, `clst`, :457–504) | a child lost | `A_CHILD` (Σ `ntake`, from the ballot totals) = `A_SC_CHILD` (independent `child_count`); `C_ERR_IDX`, `C_ERR_CLST` | first audit; `F_IDX13` | — |
| 8 | **phase 2 ballot transposes and common masks** (:528–682) | a spurious column bit or a false common digit: lost pairs | **nothing but the sampled check** | **`F_T2_BIT` (this audit): silent on every account; 16 of 16 field runs passed with it in 1 slice of 64** | **B3: a 20·nv popcount count exists** |
| 9 | phase 3a/3b: kept list and pairing (:683–830) | a (probe, chunk) pair not evaluated | per-lane survivor bits (`s_nl[1]`) = bits the expansion read (group sum, `gpu.rs:3749`) | `F_SLAB_SPLIT` (emulation build), `F_DROP_REC` | a list entry lost before 3b, or a wrong word: sampled check only; no count ties 3b's evaluations to 3a's `kept` |
| 10 | records → slabs → expansion (`out`, `slabcnt`, :757–866, expansion :1714) | a record lost or stale, a slab not walked | slab cap and `C_ERR_SLAB`; slabs walked = used; cubes = 4,096; bits read = per-lane bits (count, per group) | `F_DROP_REC`, `F_SLABCNT`, `F_SLAB_CAP` loud | record contents (top index, chunk position) with the popcount kept: sampled check; a lost and a stale record of equal popcount in one group cancel |
| 11 | prefilter and survivor list (`keep_bits2`, `put_bits`, :1603–1701; `pf`/`pf24`) | a survivor wrongly rejected; an entry lost in the plane scan | `stat[5]` (per lane) = `scount`; list ≤ cap | `F_PF_DROP` (sampled check only, as designed), `F_EXP_SPLIT` (emulation build) | too strict a prefilter: sampled check |
| 12 | full check (production's `check_kernel`; wide `wcheck_kernel`) | n rebuilt or judged wrongly; a nice write dropped | entries taken = list, index sum | probe-mode tests (CUDA, lavapipe, Metal; not at 64 lanes); **`F_CHECK_N` (this audit): silent through the field path with the sampled check on** | **nothing in production (B2)**; the probe-mode comparison sees it |
| 13 | nice read-out (`nice_out`, `nice()` `gpu.rs:3877`; wide :4199) | a nice number missing or doubled | each reported n is nice (`arith::unique_digits`) and in the field (`gpu.rs:4353–4365`; wide :4484–4497); count ≤ cap | — | **wide: doubled (B1)**; a dropped write: nothing |
| 14 | group read on the host (`finish_group`, :3623–3795; wide :3798–3985) | a buffer read out of order, a ticket skipped | one `read_async`, consumed in the order collected, "fewer returned" error; slices done on the device = heads | **this audit: group 128 = 128 groups of 1, every count, both paths; = CPU slice by slice (§5)** | — |
| 15 | sampled CPU check (`gpu.rs:4231–4250`, `sample_compare` :4033; wide :4387–4475, :4247) | a defect in a slice not drawn; a field-only defect with counts kept | random slice; field run's counts (b64: survivors + checked; **b65: survivors only, B4**); the slice again alone, unshared, n for n | `F_PF_DROP`, `F_ANC_DROP`, `F_BAD_PARENT` caught | §4; B2; B4 |
| 16 | client: result → submission (`midout_route.rs:526–583`) | a failed, stopped or partial search submitted | any `Err` (every check above, a failed later group of a 128-slice field included) returns before `submission()`; panic hook + `healthy()` after the search and before the spawn; `catch_unwind`; stop signal closes the gate; the loop never reuses the join after an error | MODE.2/MODE.3 tests; re-read at this head (§7) | the wide double report (B1) is submitted as is |

---

## 3. Limits and counters (item 2)

Measured maxima: base 64 from this audit's group-128 run (field 32574, slices 3968–4095: `flat_d_max` and
`surv_d_max` are per unit per *group*), the first audit's sweep (per slice) and the 11-25 window at 64 lanes;
base 65 per slice from `wide_slices_equal_cpu` (slice 717171717) and the B65.10 fields (means), with the per-unit
maximum not recorded by the wide path (estimated as 1.2 × the unit mean, marked [judged]).

### Per-unit group counters (`cnt`, u32; host sums them into u64)

| word | enters | b64: per unit per slice (max) | b64 group 128 | b64 group 256 | b65 per unit per slice | b65 ×128 / ×256 | wrap does |
|---|---|---|---|---|---|---|---|
| children (`d·5`) | telemetry only (`A_CHILD` per slice is the account) | 0.53M (mean) | ~68M (63×) | 32× | 0.65M (mean) | 83M / 166M (52× / 26×) | **silent, telemetry** (shown: −262,144, Ok) |
| chunks (`d·5+1`) | telemetry only | 8.3k | 1.1M | — | 10k | — | silent, telemetry (shown) |
| flat (`d·5+2`) | telemetry only | 4.65M (sweep max) | **507.7M measured (8.46×)** | ~1.02G (4.2×) | 4.16M mean, ~5M [judged] | **532M per unit on average in a real group of 128, measured (8.1×)**; the largest unit ~640M / ~1.28G at 256 (6.7× / 3.4×) [judged] | silent, telemetry (shown) |
| kept (`d·5+3`) | telemetry only | 1.92M (mean) | 246M mean, measured (17×) | ~8.5× | 2.56M mean | ~330M / ~660M (13× / 6.5×) | silent, telemetry (shown) |
| survivors (`d·5+4`) | **conservation law and `FieldOutcome.survivors`** | 282k (sweep) | **23.9M measured (180×)** | 90× | 254k mean | ~39M / ~78M (110× / 55×) | **loud** (shown: "47211200 survivors read by the prefilter, the kernel counted 46949056"; wide likewise) |
| `C_LSLOTS` (320 / 360), summed over all units | **nothing (never read)** | ≤ flat's 2.5e8 per slice in one word | wraps up to ~7 times | — | ≤ 2.7e8 per slice | wraps | nothing (dead) |
| `C_SLICES`, wide `C_JOBS` | slices done = heads; job instances = queued | 1 / 8,320 per slice | 128 / 1.06M | — | — | — | loud (mismatch) |

The fault injection (`F_CNT_WRAP`, host only, preloads one word of every unit to 2^32 − 4096 for a group of four
slices; `aud2_counter_wrap`, `aud2_wide_counter_wrap`; logs `runs/{vk,cuda}_wrap.txt`, `runs/{vk,cuda}_wwrap.txt`):

```
AUD2 narrow wrap children: SILENT (Ok): outcome survivors 47211200 checked 1356694 slices 4 (clean 47211200 1356694 4); counts - clean: children -262144 ...
AUD2 narrow wrap chunks / flat / kept: SILENT (Ok), the same outcome, the word -262144
AUD2 narrow wrap survivors: LOUD: middle-out: 47211200 survivors read by the prefilter, the kernel counted 46949056
AUD2 wide wrap children / chunks / flat / kept: SILENT (Ok), outcome unchanged, the word -266240
AUD2 wide wrap survivors: LOUD: middle-out wide: 65824547 survivor bits read by the expansion, the kernel counted 65558307
```
Identical on CUDA. **So the director's statement is verified for what is read** (flat is the largest; telemetry
only; 8.5× at 128 measured, 4.2× at 256), with the corrections in C1: three more per-unit words are telemetry only
(their margins are larger), and `C_LSLOTS` already wraps and is dead. A wrap of a telemetry word would give the
route's `device_counts` a wrong number and nothing else; nothing produces "a wrong account that passes".

### Per-slice and per-batch words (u32, one buffer per slice or batch)

| word | b64 per slice | b65 per slice | margin |
|---|---|---|---|
| `A_PROBES` = 8 × tops (b65: nroot × tops) | 1.9M | 1 × 1.70M | > 2,000× |
| `A_CHILD`, `A_SC_CHILD` | 33.7M | 42.2M | 100× |
| expansion bits read (`stat[2]`, `es[2]`) | 11.8M | 16.5M | 260× |
| check index sum (`ran[6]`, `ran[1]`) | mod 2^32 by design (production's) | | — |
| `lb` + chunk position in the child list | < 64 × parents cap = 134M | < 65 × 4M = 260M | 16× |

### Capacities and packed fields

| limit (where) | value | seen (where) | margin | past it |
|---|---|---|---|---|
| tops per slice, b64 (`Caps::b64`, `gpu.rs:2567`) | 480,000 | 250,461 (sweep) | 1.9× | loud |
| top index in the probe word, 20 bits (`gpu.rs:405`) | 2^20 | cap 480,000 enforced ≤ 2^20 (`gpu.rs:2868–2872`) | 2.2× | refused at start |
| probes per job (`PMAX`, two instances) | 576 / 1,152 | 619 | 1.86× | loud (`C_ERR_PMAX`) |
| top digits read (`MAXPOP`, b64) | 17 | 17 (proven maximum) | none needed | loud |
| parents per slice | 2,100,000 | 1,046,138 | 2.0× | loud |
| parents per class (16-bit pending index) | 65,536 | 17,060 | 3.8× | loud (`C_ERR_IDX`) since MO.5 |
| slabs per batch, 64 lanes (`nslab_cap`, `gpu.rs:2901`) | 131,929 | 49,099 (RX 9070 XT, 11-25) | 2.7× | loud |
| slabs per batch, 32 lanes | 164,185 | 64,507 | 2.5× | loud |
| survivor list per batch (`scap`) | 25,500,000 | 339,922 (this audit) | 75× | loud |
| shared depth-8 list (`ANC_CAP`) | 3,400,000 | ~1.89M (121M roots / 64 lists, B65.10) | 1.8× | loud |
| nice numbers per join's life (`NICE_CAP`) | 4,096 | 0 | — | loud |
| tops per slice, b65 (`WideCaps::for_base`) | 3,000,000 | 1,701,945 | 1.76× | loud |
| parents per slice, b65 | 4,000,000 | 1,268,336 | 3.2× | loud |
| survivors per slice, b65 (`scap`) | 40M share | 527,041 listed | 75× | loud |
| group size (`field_run`, `run_field_wide`) | 1–256 | route 128 | — | refused |

---

## 4. What the sampled CPU check proves, in numbers (item 3)

One slice of each field, drawn uniformly (`RandomState` keyed per process, hashed with `v_start`), is recomputed
on the CPU; base 64 has N = 64³ = 262,144 fields of S = 4,096 slices (1.07e9 slices), base 65 N = 65³ = 274,625
fields of 4,225 slices (1.16e9).
A defect is *seen* when it touches the drawn slice in the way the comparison sees (§2 row 15).

**Per field and over the base** [arith]: for a defect touching a fraction f of slices independently, P(seen in one
field) = f; P(never seen over the base) = (1 − f)^N ≈ e^(−N·f); expected fields until the first sighting 1/f.

| defect touches | P(seen) per field | fields until seen (expected) | P(never seen in all of base 64) | slices affected meanwhile |
|---|---|---|---|---|
| every slice | 1 | 1 | 0 | ≤ 4,096 |
| 1 slice in 128 (e.g. the first slice of every group of 128) | 7.8e-3 | 128 (0.05 % of the base) | e^-2048 | ~4,096 |
| one slice in every field (f = 1/4,096) | 2.4e-4 | 4,096 (1.6 %) | e^-64 ≈ 1.6e-28 | ~4,096 |
| 1 slice in 10^5 | 1e-5 | 100,000 (38 %) | e^-2.6 = 7 % | ~4,000 |
| 1 slice in 10^6 | 1e-6 | all of it | e^-0.26 = 77 % | ~1,070 |
| 1 slice in 10^7 | 1e-7 | — | 97 % | ~107 |
| a property of a handful of slices (the range's ends, one key value) | ~ k/S per field holding them | — | ≈ 1 | k |

**What this bounds:** if the fleet stops and re-searches once a field fails, the odds lost before the first sighting
are about min(1/f, N) fields × f × (λ/N) ≈ **at most one field's share of the base's odds** (λ_64/N ≈ 8.5e-4/2.6e5 =
3.2e-9) for any f, because a defect that is rare enough to escape the check also touches few slices. The check
therefore protects the odds well against defects it *can* see; its danger is the classes it cannot see at all.

**Classes that nothing but the sampled check sees** (each seen at the rate above): a wrong certificate (tops, tops5
level); a wrong `parent()` or child mask (both sides of the children law use the same function); a false common
digit or a wrong transpose (B3); wrongly loaded probes or digit table; a wrong record word or chunk position with the
popcount kept; a prefilter that rejects too much; a wrong shared list with consistent counts (in-field count only);
a slice run with the wrong digits.

**Classes nothing sees:** (1) the final check computing or judging n wrongly, or dropping a nice write (B2) — the
only stage after the sampled comparison; (2) a defect shared by the device and the Rust CPU reference (the Lean
proof covers the rules for its model, not the Rust); (3) at base 65, a field-run-only defect that keeps the sampled
slice's survivor count (B4, shown with `F_PF_FIELD`); at base 64 one that keeps survivors and checked; (4) the wide double report (B1);
(5) defects confined to a few slices (the base's first and last prefixes at base 65, whose clipping lives in two
slices of the whole base): tested by brute force at small bases, invisible to the sample.

---

## 5. Parity at the route's group size (item 6)

`aud2_group128_parity` (base 64) and `aud2_wide_group128_parity` (base 65) on `aud/mo-soundness-2`: a field and
one of its groups of 128 slices drawn from a recorded seed (splitmix64); the group run once as one group of 128
and once as 128 groups of 1 (equal outcome, and the group's children, chunks, flat, kept, tops, tested equal to
the sums); each slice's survivors and checked from the field path against the CPU reference; the first few slices
also run alone, n for n.

| run (log) | seed → field, group | group 128 vs groups of 1 | slices vs the CPU (counts) | n for n (alone) |
|---|---|---|---|---|
| base 64, Vulkan/SPIR-V, W 32 (`runs/vk_g128.txt`) | 20261129 → t 32574, slices 3968–4095 (the field's last group, pips 1042272128–1059049407, the field's largest slice included) | equal: survivors 1,506,361,094, checked 43,266,838, slices 128, and children, chunks, flat, kept, tops, tested | **128 of 128 equal** | 8 of 8 equal |
| base 65, Vulkan/SPIR-V, W 32 (`runs/vk_wg128.txt`) | 20261129 → t 40078 of 274,625, slices 2304–2431 | equal: survivors 2,108,461,871, checked 67,326,989, slices 128, and children, chunks, flat, kept, tops | 8 of 8 equal (slices 627376974–981) | 2 of 2 equal |
| base 64, CUDA (`runs/cuda_g128.txt`) | 20261130 → t 214302, slices 1664–1791 | equal (survivors 1,507,072,238, checked 43,281,820; all counts) | 24 of 24 equal | 4 of 4 equal |
| base 65, CUDA (`runs/cuda_wg128.txt`) | 20261130 → t 187361, slices 3200–3327 | equal (survivors 2,109,879,020, checked 67,383,101; all counts) | 4 of 4 equal | 1 of 1 equal |
| base 65, Vulkan/SPIR-V (`runs/vk_wg128b.txt`) | 20261131 → t 17280, slices 1920–2047 | equal (survivors 2,108,490,970, checked 67,315,607; all counts) | **128 of 128 equal** | 4 of 4 equal |
| base 64, Vulkan/SPIR-V (`runs/vk_g128b.txt`) | 20261131 → t 169433, slices 1664–1791 | equal (survivors 1,511,028,616, checked 43,397,209; all counts) | **128 of 128 equal** | 8 of 8 equal |

In all: **420 slices' counts from the field path at group 128 equal to the CPU reference** (280 at base 64, 140 at
base 65; 128-slice groups on six seeds), 27 slices also n for n, and every group equal to its slices run one per
group. No difference anywhere.

The group run also gives the per-unit maxima of a real group of 128 at base 64: `flat_d_max` 507,669,720 (8.46×
below 2^32; 509,849,448 and 510,613,562 in the other two groups), `surv_d_max` 23,889,332, `slabs_max` 64,500, `list_max` 339,769.
At base 65 the group's `flat` is 34.6e9 over 65 units, 532M per unit on average (8.1× below 2^32; the wide path
does not record the per-unit maximum).

---

## 6. Code that has never run on 64-lane hardware (item 4)

`git diff 66305ada 23823929 -- common/src/midout/` (the RX 9070 XT last ran `66305ada` on 11-25). Lines that
execute at plane width 64 and were added or changed since, read "as the card":

**Base 64 (`gpu.rs`): no data-path line changed; four new counts.**

| lines | what | if wrong at 64 lanes | read as the card |
|---|---|---|---|
| 366–368, 867–880 | `g2_kernel`: thread 1 clears `s_nl[1]` in its own block; each lane adds its survivor bits; barrier; thread 0 adds the slice's total to `cnt` (replaces a plane sum) | survivors law fails (loud), or a stale `s_nl[1]` (the SPIR-V store-merge trap) — loud on every slice | barrier in uniform flow; thread 1 is lane 1 of plane 0; no lane-0 assumption |
| 1017–1049 | `anc8`: per-lane count of certified roots (replaces a ballot sum) | "roots certified = listed" fails: loud | ballot unchanged (two words at 64, existing) |
| 1130–1132 | `hist2`: per-lane count of certified parents | loud | — |
| 1739–1743, 1794–1810, 1853–1860 | `expand`: shared counter cleared, per-lane appended bits, barrier, `stat[5]` | loud | the new `sync_cube` at the end follows plane-uniform loops: all threads reach it |
| `route.rs:25` | **group 128** (host) | — | never run on the card: memory at 128, and the pause it removes (B65.8: the card's slices are 3.3× shorter) |

The production kernels (emulation compiled out, `6abf5743`) are not byte-identical to what ran on 11-25: the counts
add instructions and change register allocation. Every count is loud if it goes wrong; the risk is a compiler
defect in the *unchanged* data path triggered by the changed code around it, which only a parity run shows.

**Base 65 (`gpu_wide.rs`): two new data paths at 64 lanes.**

| lines | what | if wrong at 64 lanes | what sees it |
|---|---|---|---|
| 1441–1515 `wanc_kernel` (new since 11-25) | shared root lists: ballot append with the two-word rank at 64 lanes | a wrong rank writes roots over each other: the list's content is wrong while both counts agree → parents lost on every slice of the key | **only the sampled check's in-field survivor count**; on every field if systematic |
| 1912–2075 `wtops1_kernel` compact list (new) | certified tops appended by a two-word ballot rank into `tc` | a wrong rank leaves stale `tc` entries from the previous slice and loses tops; `tstat[2]` = `tstat[0]` still holds | sampled check only |
| 2077–2104 `wtops2`, 2109–2180 `wtdigz` (restructured) | the compact records into segments and arrays | width-independent, but new code under RADV | sampled check |
| 1870–1900 `wtops5`, 1393–1428 `whist`, 2481–2529 `wexpand`, 386–388 & 899–912 `wide_kernel` | per-lane counts, as on base 64 | loud | — |

**The list a run on the RX 9070 XT must cover before production** (every item at the card's 64 lanes, Vulkan):
1. the narrow slice parity (`gpu_slices_equal_cpu`, with and without `MIDOUT_SHARE8=1`, on seeded slices and slices
   0 and 2^30 − 1) and a whole field through the route's group 128 with the sampled check;
2. `cubecl_midout_check_rebuilds_the_survivors` (the check kernel in probe mode at the midout shape) — **never run at
   64 lanes**;
3. the wide slice parity with and without `MIDOUT_WIDE_SHARE=1` (the first covers `wtops1`'s compact list, the
   second `wanc`), the wide sharing test, and `wide_whole_small_bases_vs_brute_force` (every shape's shared path
   against brute force, the clipped ends included);
4. the fault tests **with the split emulation** (`accounts_faults_are_loud`, `wide_faults_are_loud`, both sharing
   tests): the emulation build has never been compiled for 64 lanes (the lint dump builds it at the device's width
   only), and these are the only evidence that the per-lane counts fire at 64;
5. this audit's tests at 64 lanes: `aud2_group128_parity` and `aud2_wide_group128_parity` (new seeds),
   `aud2_check_input_unseen` (its probe-mode half is the check's own test at the midout shape), and once B1 is
   fixed `aud2_wide_sampled_nice_once`;
6. a base-65 field at group 128 with the sampled check (the wide path's first field on the card since B65.3–B65.6).

---

## 7. The client path at this head (item 5)

Re-read `client/src/midout_route.rs` (948 lines) and the route. The mode review's conclusions hold, and its B1,
B2, B5, C1, C2 and A1 are fixed at this head: a panic on the loop's thread is caught (`catch_unwind`, :548–558) and
takes the failed-search path; `auto` falls back to wgpu (:786–795); SIGTERM/SIGINT close the submission gate
(:620–647); the peek at a finished refusal precedes the claim ahead (:530–536); `healthy()` is asked again before
the spawn (:581); a `midout-fault` build refuses a non-loopback server (:138–144). **A failure in a later group of a
128-slice field:** `finish_group` returns `Err` for that group, `field_run` returns it (no partial outcome exists:
`FieldOutcome` is built only after the last group, `gpu.rs:4390`), `search` returns it, the loop logs "NOT
submitted" and returns `Err`; the join is never reused after an error, so no state of the failed field (the `watch`,
the shared lists, the `tops5` cache) reaches another field. A field covering fewer slices than it has cannot pass
`total.slices != pips.len()` (`gpu.rs:4367`; wide :4498) and the route calls only `search_field`, which refuses a
timing stop; `search_field_part` is behind `midout-bench`, which the client never enables. The sampled check is
always on (`cpu_check_default`, `route.rs:79–83`, passed at `midout_route.rs:899`). Not re-checked: the audit script
`midout_audit.py` (review A2).

---

## 8. What I did not look at

- The wide main kernel: phase 2 (digits 64.. by ballots, `commh`, the pad row), phase 3a and `wrec_top` read once
  and found consistent with the narrow kernel; phase 3b's slab code, `pf_w2`, `wtop_ctx` and the wide hierarchy's
  clipping arithmetic only where the diff since 11-25 touched them.
- Production's `check_kernel` itself (unchanged production code), `take_entries`, the CPU reference, the Lean model.
- Bases 66–70 (refused by the route), the host-tops path (benches only), Metal (no run on mayalaran), lavapipe.
- `midout_audit.py`, the development server beyond its nice-number check, `wire.rs` beyond the submission type.
- No 64-lane run (no such card on the lease).

---

## 9. What I ran, and where

- **Branch** `aud/mo-soundness-2` on the fork, cut from `23823929`: `2d31625a` (`F_CNT_WRAP`, the counter-wrap
  tests, the base-10 sampled-nice test), `1fb384b2` (the group-128 parity tests), `17f8f546` (`F_CHECK_N` and the
  check-input tests), `7d7e3efb` (`F_T2_BIT`/`F_T2_ONE`, emulation build only, and the transpose test), `561d97a7`
  (`F_PF_FIELD` and the field-only tests). Host-side fault bits use bits 24–29, which no kernel reads; the one
  kernel change is inside `if comptime!(emul)`. No pull request; nothing force-pushed; `dev/mo-mode`, `dev/mo-group`
  and their worktrees untouched. Worktree on ivory: `~/projects/nice/.worktrees/aud2`.
- **eventeo** (woken 05:56 UTC, hold file `~/research/keep-up.aud2`): test binaries `research/bin/aud2{,b,c,d}-t-{cuda,spv}`
  (features `cubecl-cuda,midout-box-tests` / `cubecl-spirv,midout-box-tests`, LTO off, `B65/scripts/build_t.sh`),
  tree `projects/nice/.worktrees/aud2`, target `research/t/aud2` (seeded from `hkt`); scripts
  `research/aud2/scripts/{build,build2,tests,tests2,tests3,tests4,tests5}.sh` (copies in `AUD2/runs/scripts/`); every
  run on the RTX 3060 (CUDA index 1; wgpu `DiscreteGpu(1)` after `env_vulkan.sh`), one test per process,
  `--test-threads 1`; every script sources `research/scripts/env.sh` (API address a closed local port). The
  Vulkan processes end with the known exit segfault (rc 139) after "test result: ok". Raw logs and `rc.txt` in
  `AUD2/runs/`.
- **ivory**: reading, git, the brute-force list of nice numbers of bases 10–25 (`python3`, a scratch script: only
  base 10 has one, 69).
- Not used: mayalaran, the GTX 1060, any production host or API.

eventeo was up 05:56–08:12 UTC (hold file removed, `off_if_idle.sh` powered it off at 08:12:14, ssh refused after;
one line added to its `~/SYSTEM_STATE.md`). Hand-back about 08:15 UTC. No tool or permission was denied.
