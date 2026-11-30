# Window 4 on the RX 9070 XT (demoux): the test run before base 64 depends on this code (plan, 2026-11-30)

A plan, ready to become the engineer's brief the hour a window is granted. Asked for in `DECISIONS.md` §4: about
two hours. Code under test: fork branch `dev/mo-mode` at `90d58d81` (or its head on the day; say which).
Why this card: it is the only 64-lane hardware within reach, it will carry most of base 64, and **nothing added
since 2026-11-25 (`66305ada`) has run at 64 lanes** (`AUD2/AUDIT.md` §6, `AUD2/REVIEW.md` S2).

## Rules (as window 3, `G2/WINDOW3-BRIEF.md`, plus two lessons)

- The production client must not be running and the card must be idle, or stop and report; never touch
  `/opt/nice` or the production client. Work only under `~/claude-exp-<date>-w4`; every run through
  `setsid nohup` with its process group recorded; a watchdog that removes everything at the lease's end; kill
  by recorded PID; no `pkill -f` / `pgrep -f` with a pattern in the same command line; never contact the
  production API; code arrives as a git bundle; binaries identified by checksum.
- **Lesson of window 3:** the lease is over once the cleanup has run, and nothing can be added afterwards. So
  every contingency below is in the brief from the start, with its own time box.
- **Lesson of 2026-11-29:** a job that removes its workspace copies its results to ivory first.
- Sample `gpu_busy_percent`, the clock and the power beside every timed run; a timing off the operating point
  is not a result.

## Order of work and time boxes (120 minutes; whatever is not reached is reported as not done)

| # | minutes | what | passes when |
|---|---|---|---|
| 0 | 15 | bundle, two builds (`cubecl-spirv` with `midout-box-tests` and `midout-bench`), checksums | both build |
| 1 | 35 | **exactness at 64 lanes, base 64 first:** `gpu_slices_equal_cpu` (unshared and `MIDOUT_SHARE8=1`, seeded slices plus slices 0 and 2³⁰ − 1); `cubecl_midout_check_rebuilds_the_survivors` (never run at 64 lanes); the fault tests **with the split emulation** (`accounts_faults_are_loud`, `field_parent_sharing_is_exact_and_loud`: never compiled at 64 lanes; they are the only evidence that the per-lane counts fire there); the nine tests of 2026-11-29 (`transpose_bit_defect_is_loud`, `check_input_defect_is_loud`, `field_only_defect_is_loud`, `counter_wrap_is_loud_for_survivors_only` and their wide twins, `cubecl_midout_wide_b10_sampled_nice_reported_once`, `wide_sampled_rerun_with_clipping_equals_cpu`); the group-128 parity test on a new seed | every test passes; every fault is loud with the same message as on the RTX 3060 (`AUD2/runs-fixes/`) |
| 2 | 15 | **base 65 at 64 lanes:** `wide_slices_equal_cpu` (unshared and `MIDOUT_WIDE_SHARE=1`: the compact tops list and the shared parent lists are new data paths on this card), `wide_faults_are_loud`, `wide_field_parent_sharing_is_exact_and_loud` | as above |
| 3 | 10 | **whole fields through the route** (128 slices per group, the sampled check on, which now also compares the final check): base 64 field 77777; base 65 field 77777 | counts equal the RTX 3060's (48,216,914,309 / 1,384,731,444 and 69,601,522,205 / 2,222,575,676); "sampled check: equal"; times recorded (base 65's is the first on this card since the read fix of 2026-11-26) |
| 4 | 15 | **slices per group, base 64, bench only:** 16, 128, 256, each quiet and with ten busy host threads (the stand-in for "desktop in use"), clock and power logged; if the maintainer is at the desktop, also one pass with the desktop simply in use | a table; the choice between 128 and 256 is made from it afterwards, not in the window |
| 5 | 15 | *only if 1–4 are done:* the parked four-chunk layout (`exp/mo-wide-aco` `a4fb3543`) at 64 lanes: slice parity at base 64 and base 65, then one alternating timed pair against its base `f503a13c` | exact, and the ratio; no decision in the window |
| 6 | 10 | copy every log to ivory (`G2/window_<date>/`), then cleanup and the proof of cleanup | nothing of ours left |

If an exactness test fails: stop the order, capture the failing output and the kernel dump for that test
(`CUBECL_DEBUG_SPIRV` where the runtime supports it), run the same test once more to see whether it is
deterministic, then go to step 6. A failure at 64 lanes that passes at 32 is the finding the window exists for.

## What the window decides

- Passes 1–3: base 64 and base 65 are exact at 64 lanes at this head; the pull-request series (`G2/PR-PLAN-2.md`)
  can cite it for A4.
- Step 4: the route's group size on this card (128 today; 256 if it is worth its thinner counter margin), and
  whether the 6–10 % lost with the desktop in use on 2026-11-25 was the pause between groups.
- Step 5: whether the parked layout is worth carrying as a 64-lane variant (bar: ×1.05 of a base-64 field).
