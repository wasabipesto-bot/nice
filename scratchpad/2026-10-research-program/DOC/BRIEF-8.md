# Put the 64-lane evidence into the descriptions and the design document (brief, 2026-12-03 13:11 UTC)

You are a technical writer who reads Rust. Work alone (no subagents), on ivory, **editing documents only: no
builds, no code changes, no pushes, nothing on any other machine, no git operation that changes a branch.**

The window on the maintainer's RX 9070 XT ran today at the final head `dd8d9188`: every step passed. The record is
`~/projects/nice/scratchpad/2026-10-research-program/G2/BUILD/NOTES-W4.md` (`…/` below is that scratchpad
directory), with the logs in `…/G2/window_2026-12-03/` (final database rows in `eventeo/runs/w4_final_rows.txt`,
the group-size table in `step5_table.md`). Read the notes whole first. Use only numbers that are in the notes or
the logs, each with the card, the driver and that it was at 64 lanes.

1. **The descriptions** in `…/G2/PRS/bodies2/` (`prs3-midout-NN-….md` and `00-series-overview.md`; rules for them:
   `…/G2/PRS/README.md`, and "What each pull request must not contain" in `…/G2/PR-PLAN-2.md`: no reference to how
   the work was produced, to notes, plans, briefs, agents, machines' names or the maintainer; devices are named by
   their model). Wherever a description says that nothing has run at 64 lanes, or asks the maintainer for a
   64-lane run, replace it by what ran: for the base-64 device branches (03–05, and 07 where it speaks of the
   bench) the exactness tests at 64 lanes on an AMD RX 9070 XT (Mesa RADV, Vulkan through wgpu) with the tests that
   belong to that branch (the notes' table of step 1 names them; a test that a branch does not yet contain is not
   claimed for it); for the client-mode branch the real client against the API on that card: ten fields checking
   an RTX 3060's results and ten of its own checked back by the RTX 3060, all equal counter for counter, the
   seconds per field, and the exit statuses on that driver (0 at a normal end, ended by the signal after a stop);
   for the wide branches (16, 18, 19) the base-65 tests at 64 lanes and the whole base-65 field with its time;
   the group-size table goes into the description of the branch that adds the route's group size (find it) as a
   measurement, without a recommendation. Say in each that these runs were made with the series' final tree
   (the tests of a branch are the same code there), not on that branch's own commit. The overview's "what was run
   where and what was not" loses "64 lanes" from the not-run list. Keep every description short; do not restate
   what another branch's description says.
2. **The design document** (`~/projects/nice/scratchpad/2026-11-midout-design/DESIGN.md` and
   `interactive/midout-map.html`; rules in `…/DOC/BRIEF-6.md` and `BRIEF-7.md`): §8 (tests) and §9 (measured) get
   the window's results (the table of fields 12–31 in short: 20 canons, 20 agreeing checks in both directions;
   seconds per field for base 64 and base 65 at 64 lanes with clock and power; the group-size table; the exit
   statuses on RADV); §10 (not done, not known) loses "nothing has run at 64 lanes" and keeps what is still true;
   the map's panel that lists what ran on which backend gets the 64-lane row. The reference checker must still end
   at 0 bad; render the map with the command of `…/DOC/BRIEF-6.md` and check `errors []`.
3. Write `…/DOC/NOTES-8.md`: every file you changed with one line on what, anything you chose not to claim and
   why, the checker's and the renderer's last lines. Record times with `date -u` as the clock shows. If the harness
   declines a file write, do not work around it: hand back the text and say so. Hand back in under 200 words.
