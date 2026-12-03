# Re-base the design document on the stop-path fix, and bring its evidence sections to today (brief, 2026-12-03 08:46 UTC)

You are a technical writer who reads Rust and SQL. Work alone (no subagents), on ivory, **reading code and
editing documents only: no builds, no code changes, no pushes, nothing on any other machine.** Read `DOC/BRIEF-6.md`
and `DOC/NOTES-6.md` under `~/projects/nice/scratchpad/2026-10-research-program/` (`…/` below) for the documents
(`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`, `interactive/midout-map.html`, `tools/`), the
reader and the rules; they describe the fork branch `dev/mo-server` at `f5a82640`.

The head is now **`dd8d9188`** (`git -C ~/projects/nice show dd8d9188`): one commit on `f5a82640`, 3 files, 36 lines
added and 6 removed (against `main` `4c4432fa`: 51 files, 28,000 added, 101 removed). What it changes: after a stop
by SIGTERM or SIGINT the midout client no longer ends through `std::process::exit(128 + sig)`; it flushes its log,
restores the signal's default action and raises the signal again (`end_by_signal` in
`client/src/midout_route.rs`; `libc` as an optional Unix dependency of the client), so no library's exit handler
runs. Why: `…/G2/BUILD/NOTES-EXIT139.md` (read it: the table before the fix, the cause inside NVIDIA's Vulkan
driver, the table "After the fix").

What else happened since your predecessor's notes (all in `…/G2/BUILD-B.md`'s log from 2026-12-03 04:25 UTC on and
in `…/G2/PRS/STATE2.md`'s FINAL table at its top and its sections at the end):
- the review series is final and **on the fork**: `prs3/midout-01…20`, one commit each on `4c4432fa`, the tree of
  the last equal to `dd8d9188`; unopened (no pull request);
- every branch's checks on its final commit, or kept by the tree hash of the directories they build from;
- the fork's parity workflow passed on the five base-64 device branches, both jobs (lavapipe and Metal on GitHub's
  macOS runner): runs 47056228964, 47056233172, 47060158129, 47060183640, 47064194883; on the wide branches 16–20
  and on `dd8d9188` itself (47069528470, 47069532984) the runs were dispatched at 08:45 UTC and are not in yet:
  say exactly that;
- the Apple M4's runs (device tests at two branches; two base-64 fields and one base-65 field with the real
  client, counts equal to the RTX 3060's), as STATE2's FINAL table records them now (your predecessor left them
  out because they were being repeated).

The job:
1. `DOC_HEAD` in `tools/check_refs.py` is already `dd8d9188`; the checker shows 4 bad references (all in
   `client/src/midout_route.rs`, shifted by the new function): fix them in the map until it ends at 0 bad; then
   every inline `file:line` of `DESIGN.md` into that file (`tools/print_inline_refs.py`).
2. Head sentences (preamble, §11's first paragraph, the map's sub-title, notes and the two strings in its script)
   and the size line: `dd8d9188`, with the four commits after `02b1916a` named once each.
3. Where the document or the map describes how the client stops (search for "stop", "SIGTERM", "143",
   "exit"): bring it to what the code does now, with one sentence on why.
4. §8/§9/§10: the stop tests (before and after), the driver's own crash at a normal end as a known limitation that
   `main`'s client shares, the parity workflow's results, the M4 runs; CI on the head as stated above. Only what
   the records mark as finished, each with its commit or branch and device.
5. §11: the twenty branches are on the fork, unopened; drop "local"; keep the table.
6. Render the map as in `DOC/BRIEF-6.md` (the podman command there); it must end with `errors []`.

Write `DOC/NOTES-7.md`: what you changed, anything you now believe is wrong but did not change, and the checker's
and the renderer's last lines. Record times with `date -u` and write the time the clock shows. If the harness
declines a file write, do not work around it: hand back the text and say so. Hand back in under 200 words.
