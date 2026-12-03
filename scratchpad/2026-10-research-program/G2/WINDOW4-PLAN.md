# Window 4 on the RX 9070 XT (demoux): the last test before the `midout` work is ready for review (plan, revised 2026-12-02)

A plan, ready to become the engineer's brief the hour the window is granted (the user, 2026-12-02: "At the end
I'll grant you some time on demoux to test before wrapping."). About two hours. Code under test: fork branch
`dev/mo-server` at **`dd8d9188`** (`02b1916a` plus four commits: wording and changelog; an uncalled query and a stale attribute; the (4, 9, 6) coordinate named `K9`, two tests without data removed, comments; and the stop-path fix, after which a stopped client ends by its signal; or its head on the day: say which). The first version of this plan, written
before the server existed, is kept as `G2/WINDOW4-PLAN-v1-2026-11-30.md`.

**Why this card.** It is the only 64-lane hardware within reach and it will carry most of base 64. Nothing added
to the device code since 2026-11-25 (`66305ada`) has run at 64 lanes (`AUD2/AUDIT.md` §6, `AUD2/REVIEW.md` S2), and
the real client has met the real server only on NVIDIA cards and the M4 (`G2/BUILD/NOTES-S3B.md`, `NOTES-S3C.md`).

## Rules (as window 3, `G2/WINDOW3-BRIEF.md`, plus three lessons)

- The production client must not be running and the card must be idle, or stop and report; never touch
  `/opt/nice` or the production client. Work only under `~/claude-exp-<date>-w4`; every run through
  `setsid nohup` with its process group recorded; a watchdog that removes everything at the lease's end; kill
  by recorded PID; no `pkill -f` / `pgrep -f` with a pattern in the same command line; code arrives as a git
  bundle; binaries identified by checksum.
- **The production API is never contacted.** Device tests point the API address at a closed local port, as
  always. The one step that uses a server (step 3) uses the local test server on eventeo, reached through ssh
  forwards that listen on loopback only (ivory → eventeo's 127.0.0.1:18700; demoux's 127.0.0.1:18700 → ivory);
  the client is always given `--api-base http://127.0.0.1:18700` explicitly. The forwards are closed in step 6.
- **Lesson of window 3:** the lease is over once the cleanup has run, and nothing can be added afterwards. So
  every contingency below is in the brief from the start, with its own time box.
- **Lesson of 2026-11-29:** a job that removes its workspace copies its results to ivory first.
- Sample `gpu_busy_percent`, the clock and the power beside every timed run; a timing off the operating point
  is not a result.

## Before the window (on eventeo, no demoux): DONE 2026-12-02 09:46 UTC (`G2/BUILD/e2e-cards/window4-prep/README.md` has the commands)

In the smoke test's database (`smoke-pg`, `nice_smoke`: fields 1–5, 10, 11 already searched by the RTX 3060):
- **Bank A, for demoux as the checker:** ask the API for 10 claims (fields 12–21), keep the replies, age those
  fields by 61 minutes in SQL (the method of `G2/BUILD/NOTES-S3B.md`), then search fields 12–21 on the RTX 3060
  through CUDA (canons). In the window demoux receives bank A's claims and its results arrive as second
  submissions.
- **Bank B, for the RTX 3060 as the checker:** ask for 10 more claims (fields 22–31), keep the replies, age them.
  In the window demoux claims fields 22–31 itself (canons at 64 lanes); after the window the RTX 3060 uses bank
  B and its results arrive as second submissions.

State left by the preparation: bank A = claims for fields 12–21, which the RTX 3060 then searched (ten canons,
`slices` 4096); bank B = claims for fields 22–31, unsearched. **Before step 3, hold fields 6–9** (unsearched, their
claims expired: the API would hand them out before field 22) with the SQL in the preparation's README, and check
that fields 22 and 23 are free (a stopped client's claims on them expired at 10:44 UTC on 2026-12-02).

## Order of work and time boxes (120 minutes; whatever is not reached is reported as not done)

| # | minutes | what | passes when |
|---|---|---|---|
| 0 | 20 | bundle; three builds with `cubecl-spirv` (`midout-box-tests`; `midout-bench`; the client); checksums | all build |
| 1 | 30 | **exactness at 64 lanes, base 64 first:** `gpu_slices_equal_cpu` (unshared and `MIDOUT_SHARE8=1`, seeded slices plus slices 0 and 2³⁰ − 1); `cubecl_midout_check_rebuilds_the_survivors`; the fault tests with the split emulation (`accounts_faults_are_loud`, `field_parent_sharing_is_exact_and_loud`: never compiled at 64 lanes); the tests of 2026-11-29 and of 2026-12-01 (`transpose_bit_defect_is_loud`, `check_input_defect_is_loud`, `field_only_defect_is_loud` with its clean rerun, `counter_wrap_is_loud_for_survivors_only`, which now asserts the wrap, and their wide twins, `cubecl_midout_wide_b10_sampled_nice_reported_once`, `wide_sampled_rerun_with_clipping_equals_cpu`); the group-128 parity test on a new seed | every test passes; every fault is loud with the same message as on the RTX 3060 (`AUD2/runs-fixes/`, `AUD2/runs-notes/`) |
| 2 | 10 | **base 65 at 64 lanes:** `wide_slices_equal_cpu` (unshared and `MIDOUT_WIDE_SHARE=1`), `wide_faults_are_loud`, `wide_field_parent_sharing_is_exact_and_loud` | as above |
| 3 | 25 | **the real client against the real server** (`nice_client midout --gpu-backend … --api-base http://127.0.0.1:18700`), sampled CPU check on: first the 10 banked claims of bank A (fields the RTX 3060 has searched), then 10 fields of its own under `--repeat` (fields 22–31) | bank A: the server records all 10 as checks **agreeing with the RTX 3060's canons, counter for counter** (a 64-lane AMD result against a 32-lane NVIDIA one, compared by the server); fields 22–31: canons with `slices` 4096, the server's counters equal to the client's log; the jobs run reports nothing wrong; one field's time recorded (the first through the real path on this card) |
| 4 | 10 | **one whole base-65 field through the route** (field 77777), sampled check on | counts equal the RTX 3060's (69,601,522,205 / 2,222,575,676); "sampled check: equal"; the time (the first on this card since the read fix of 2026-11-26) |
| 5 | 15 | **slices per group, base 64, bench only:** 16, 128, 256, each quiet and with ten busy host threads, clock and power logged; if the maintainer is at the desktop, one pass with the desktop simply in use | a table; the choice between 128 and 256 is made from it afterwards, not in the window |
| 6 | 10 | copy every log to ivory (`G2/window_<date>/`), close the forwards, cleanup and the proof of cleanup | nothing of ours left; no listener left on 18700 |

If an exactness test fails, or a check disagrees with its canon in step 3: stop the order, capture the failing
output (and the kernel dump for a device test, `CUBECL_DEBUG_SPIRV` where the runtime supports it; both
submissions' rows for a disagreement), run the same thing once more to see whether it is deterministic, then go
to step 6. A failure at 64 lanes that passes at 32 is the finding the window exists for.

## After the window (on eventeo, no demoux)

The RTX 3060 searches fields 22–31 with bank B's claims: the server must record each as a check agreeing with
demoux's canon. Then the jobs, incremental and `--full`.

## What the window decides

- Steps 1–2: base 64 and base 65 are exact at 64 lanes at this head.
- Step 3 and its follow-up: two different cards, 32 and 64 lanes, NVIDIA and AMD, agree field for field through
  the real client and the real server, in both directions.
- Step 5: the route's group size on this card (128 today; 256 if it is worth its thinner counter margin).
- Dropped from the first version for lack of time: the parked four-chunk layout (`exp/mo-wide-aco`).
