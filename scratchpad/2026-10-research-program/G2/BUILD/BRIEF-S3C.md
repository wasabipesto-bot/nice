# Brief S3c: a short smoke test on the card at the final head (2026-12-02)

You are an engineer. Work alone: do NOT spawn subagents. The `midout` work's branch moved from `ad3dbac6`, where
the card run of this morning was made, to **`02b1916a`** (fork branch `dev/mo-server`): two fix rounds on the
server and the jobs, one new column in the still-unapplied migration (`midout_job_state.last_reported_submission_id`),
and two small client fixes. Your job is to show on the RTX 3060 that the real client and the real server still
work together at this head, and that nothing the morning run measured has moved. Read first, on ivory, in
`~/projects/nice/scratchpad/2026-10-research-program/`: `G2/BUILD/NOTES-S3B.md` (the morning run: **reuse its
scripts and its method**, they are in `G2/BUILD/e2e-cards/`; its database rows are in
`G2/BUILD/e2e-cards/eventeo/csv/`), `G2/BUILD/BRIEF-S3B.md` (the machine rules: all of them apply), and
`G2/BUILD/NOTES-S4FIX.md`, `NOTES-S4FIX2.md` (what changed).

On eventeo (`ssh -o BatchMode=yes claude@eventeo`; it is on; first `nvidia-smi`, then
`touch ~/research/keep-up.smoke`; leave `~/research/keep-up.director` alone), everything on 127.0.0.1:
1. Build the API, the jobs, the insertion script and the client (CUDA and SPIR-V) at `02b1916a`. Make a **fresh
   database** from that head's `schema/schema.sql` (the morning's database lacks the new column; the load
   prints one harmless error for a role that already exists), insert base 64.
2. Through CUDA on the RTX 3060: the first **five** fields under `--repeat` (the same five field ids the
   morning run began with). Every one a canon; **survivors, checked and slices equal to the morning's rows for
   the same fields** (compare with the CSV; paste the table).
3. Through Vulkan on the RTX 3060: the same five as second submissions, by the morning's method: each recorded
   as a check agreeing with its canon. Then one crafted disagreeing second submission for one of them over
   HTTP: the API must log the ERROR line the fix round added, and the next jobs run must report it once and
   not again on the run after (paste the lines).
4. Stop the client with a signal just after a submission is recorded: the log must show the submission (the
   client fix `ffcf859c`). Restart the API in the middle of a field: the client retries and submits.
5. One incremental and one `--full` jobs run: same rows; the summary lines as they read now.
6. Seconds per field per backend against the morning's 60.0 s and 58.4 s.

Rules: never the production API or database; always pass the local API address to the client; kill only by
recorded PID; no push, no code change (if something fails, capture it and stop that step: do not fix it).
Before you finish: copy logs and the new rows as CSV to `G2/BUILD/e2e-cards/smoke-02b1916a/` on ivory; stop the
API; stop (do not remove) your database container and say its name; `rm ~/research/keep-up.smoke`; do NOT power
the machine off; one line in eventeo's `~/SYSTEM_STATE.md`.

Write `G2/BUILD/NOTES-S3C.md` (items 1–6 with outputs and verdicts) and hand back in under 200 words. Record
times with `date -u`.
