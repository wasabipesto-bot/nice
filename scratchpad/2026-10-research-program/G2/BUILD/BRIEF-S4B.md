# Brief S4b: a soundness pass over the whole `midout` path, client to database (2026-12-02)

You are an auditor. You did not write this code. Work alone: do NOT spawn subagents; change nothing on the
branch; push nothing. One question: **can the system end up recording a field as searched when it was not
searched in full, or lose a nice number that a device found, with every check passing and nobody told?**
Deliberate cheating by a client is out of scope (the existing modes trust clients the same way); accidents,
crashes, restarts, races, version mismatches, device faults and operator steps are in scope.

**The path** (fork branch `dev/mo-server` at `dbddf87c`; make a detached worktree of your own under
`~/projects/nice/.worktrees/s4b` on this host, ivory): the client mode `nice_client midout`
(`client/src/midout_route.rs`, `main.rs`, the HTTP code) claims a field from `GET /claim/midout`
(`api/src/midout.rs`, `common/src/db_util/midout.rs`), searches it on a device (`common/src/midout/`: `route.rs`,
`gpu.rs` narrow path for base 64, `gpu_wide.rs` for base 65, `cpu.rs` the reference; the accounts and the
sampled CPU check are described in `~/projects/nice/scratchpad/2026-11-midout-design/DESIGN.md` §4 and were
audited on 2026-11-29: `AUD2/AUDIT.md`, `AUD2/FIXES-NOTES.md` in
`~/projects/nice/scratchpad/2026-10-research-program/`), submits to `POST /submit/midout`
(`common/src/midout/validate.rs`, `wire.rs`), and the scheduled jobs (`common/src/db_util/midout_jobs.rs`) turn
submissions into chunk and base statistics and credit. Fields are inserted by
`scripts/insert_midout_fields.rs` from the coordinate (`common/src/midout/coord.rs`). The specification is
`G2/PROPOSAL-B.md`; the builders' notes are `G2/BUILD/NOTES-S1.md`, `NOTES-S2.md`, `NOTES-S3A.md` (read them last).

**Do not repeat the device audit** of 2026-11-29: take the join inside one field as audited and spend your time
on everything around it and on the seams: what the client does with each error the join can return (is there
any path from a failed or partial search to a submission?); what happens to a found nice number between the
kernel's output and the database row and the site (types, sizes, a telemetry too large, a number above 2^64,
a body dropped or truncated); whether the server's check of `slices`, `survivors`, `checked` and the shape can
be satisfied by a search that skipped part of the field; whether the field the client searched is always the
field the server recorded (coordinate, base, shape, a client built for another coordinate, a base inserted
twice, a coordinate changed with fields outstanding); races between a late submission, a re-issued claim and a
check; what a canon and a disagreeing check lead to and who finds out; the jobs marking a base or a chunk
further along than its fields; the insertion script against the coordinate (fields that overlap, leave a gap,
or do not cover the base: prove the cover for base 64 and base 65 by computation); a restart or a redeploy in
the middle of each step; an old client or old API meeting the new one.

**How:** read; for every claim give file and line; reproduce what you can on a local stack (PostgreSQL in the
container `midout-dev-pg` on `127.0.0.1:55432`, user and password `nice`; copy a database with `createdb -T`
before writing to it; the API and jobs binaries built in your own worktree with your own `CARGO_TARGET_DIR`;
the CPU reference for small bases as `G2/BUILD/NOTES-S3A.md` shows) and say plainly where a claim rests on
reading alone. No card is needed. Never contact a production API or database. ivory: `nice -n 19`, `-j 2`, one
cargo build at a time (another agent may be building: wait), stop below 8 GB of free disk. Kill only processes
whose PID you recorded.

**Output:** `G2/BUILD/SOUNDNESS-S4B.md`: the answer in one paragraph; each way found (reproduced or by reading),
ranked by what it would cost the search; each seam you examined and found sound, with why; what you did not
examine. Hand back in under 250 words.
