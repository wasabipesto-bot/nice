# Brief W4: the 64-lane window on the RX 9070 XT (director, 2026-12-03 12:18 UTC)

You are an engineer. Work alone (no subagents). The user granted the window at about 12:16 UTC on 2026-12-03:
"You have lease on demoux for the next three hours, proceed with any work you need done there." **The lease ends at
15:16 UTC. Card work on demoux stops at 14:40 UTC at the latest; logs are on ivory and the cleanup and its proof
are done by 15:00 UTC, whatever has or has not been reached.** Check `date -u` often; record every time as the
clock shows it.

## What to run

The runbook is `~/projects/nice/scratchpad/2026-10-research-program/G2/WINDOW4-PLAN.md` (`…/` below is that
directory's parent path prefix `~/projects/nice/scratchpad/2026-10-research-program/`): read it whole, with its
rules and its time boxes (steps 0–6, 120 minutes, in that order; base 64 first; what is not reached is reported as
not done). The preparation it relies on, with the exact commands for the banks, the relay and the ssh forwards,
is `…/G2/BUILD/e2e-cards/window4-prep/README.md`. How the earlier windows were run on demoux (workspace, process
groups, watchdog, builds from a git bundle, what went wrong) is in `…/G2/WINDOW3-BRIEF.md` and its notes. Code
under test: the fork branch `dev/mo-server` at **`dd8d9188`** in `~/projects/nice` (also the tree of
`prs3/midout-20-audit-extras`).

What changed since the runbook and the preparation were written, and what follows from it:
- The binaries of the preparation on eventeo (`$R/bin/smoke/*`) are from `02b1916a`. **Use binaries built from
  `dd8d9188`** for everything in this window (the API and jobs on eventeo, the RTX 3060's client for the
  after-window step, everything on demoux); the database schema is unchanged since `02b1916a`, so `nice_smoke`
  with its banks is used as it is. eventeo has warm target directories and scripts of today's rounds under
  `~/research/prs3` and `~/research/t`; reuse what is not in use, record checksums.
- Test names: the commit `f5a82640` renamed the (4, 9, 6) coordinate to `K9` and removed three tests
  (`b64_slice_vs_staged`, `wide_slice_vs_staged`, `expansion_bits_profile`). Take the test names from the source at
  `dd8d9188`, not from the runbook, and say which runbook name maps to which test.
- **Two additions to step 3** (a minute each): record the client's exit status at its normal end and after its stop
  (on NVIDIA's Vulkan driver the client sometimes segfaults in the driver's exit handler at a normal end,
  `…/G2/BUILD/NOTES-EXIT139.md`: does Mesa's RADV do it too?); and after the twenty submissions, start the client
  once more and stop it by SIGTERM mid-field: it must log its stop lines and end by the signal (a shell's 143),
  with no core and no status 139. That stray claim is left to expire (hold fields 6–9 again before the
  after-window step, as the preparation's README says).
- eventeo was powered off this morning and was sent its wake packet at 12:17 UTC (`~/.local/bin/wake-eventeo` on
  ivory sends another; it needs about a minute). Create your hold file `~/research/keep-up.w4` there, start with
  `nvidia-smi`, and keep its `~/SYSTEM_STATE.md` current. If it does not come up, do steps 0, 1, 2 and 5 on demoux
  (they need no server), skip steps 3 and 4's server part, and say so.

## Rules on demoux (the user's desktop machine; `ssh -o BatchMode=yes justin@demoux`)

- At 12:17 UTC I looked: no `nice_client` process, the production service inactive, the card 6 % busy, 49 GB free
  on `/`, Rust 1.100.0 installed. **Look again before any card work: if the production client is running or the
  card is busy with something that is not the desktop, stop and report.** Never touch `/opt/nice`, the production
  client, its service or its data; never contact the production API (every test points the API address at a closed
  local port; the client of step 3 gets `--api-base http://127.0.0.1:18700` explicitly, and that port is an ssh
  forward to the local test server, loopback at every end).
- Work only under `~/claude-exp-2026-12-03-w4` there. Code arrives as a git bundle. Every run through
  `setsid nohup` with its process group recorded in a file; kill by recorded PID or process group only
  (`kill -TERM -PGID`; demoux's `sh` is dash); never `pkill -f` or `pgrep -f` with a pattern in the same command
  line. A watchdog (tested before any card work) that ends our processes and removes the workspace at 15:05 UTC
  if we have not. A job that removes its workspace copies its results to ivory first.
- Sample `gpu_busy_percent`, the card's clock and power beside every timed run. The user may be at the desktop:
  note the load; do not ask them for anything.
- Builds with `PATH=$HOME/.cargo/bin:$PATH`, `-j 10`, the repository's pinned toolchain.

## If something fails

As the runbook says: stop the order, capture the failing output (the kernel dump for a device test; both
submissions' rows for a disagreement), run the same thing once more to see whether it is deterministic, go to
step 6. You change no code and push nothing. A failure at 64 lanes that passes at 32 is the finding the window
exists for: describe it exactly.

## After the window (eventeo only, no deadline but do it today)

The RTX 3060 searches fields 22–31 with bank B's claims through the relay (the preparation's README has the
commands; client built from `dd8d9188` with CUDA): every one must be recorded as a check agreeing with demoux's
canon, counter for counter. Then the jobs, incremental and `--full`. Then close everything on eventeo, remove
your hold file (leave the machine on: I power it off), and put the database's final rows for fields 12–31 into the
notes.

## Deliver

`…/G2/window_2026-12-03/` on ivory with every log and table, and `…/G2/BUILD/NOTES-W4.md`: a table of the runbook's
steps (reached or not, start and end times, result against "passes when"), the comparison of fields 12–21 and
22–31 between the two cards counter for counter, the seconds per field on the RX 9070 XT for base 64 and base 65
with clock and power, the group-size table, the exit statuses, the proof of cleanup on demoux (no process, no
workspace, no listener on 18700, the forwards closed), anything that failed with its evidence, anything not
reached. If the harness declines an action or a file write, do not work around it: say so and hand back the text.
Hand back in under 250 words, and hand back early (with the notes current) rather than run past 15:00 UTC on
demoux.
