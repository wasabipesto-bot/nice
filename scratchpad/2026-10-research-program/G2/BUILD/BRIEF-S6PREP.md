# Brief S6-prep: prepare the two banks of claims for the RX 9070 XT window (2026-12-02)

You are an engineer. Work alone: do NOT spawn subagents. Read first, on ivory, in
`~/projects/nice/scratchpad/2026-10-research-program/`: **`G2/WINDOW4-PLAN.md`** (the section "Before the window":
that is your job, nothing else in that plan is), `G2/BUILD/NOTES-S3C.md` (this morning's smoke test at the final
head `02b1916a`: you continue in its stack on eventeo, with its scripts in `G2/BUILD/e2e-cards/smoke-02b1916a/`:
container `smoke-pg` on 127.0.0.1:55433, database `nice_smoke`, the binaries it built, the relay and bank
scripts), `G2/BUILD/NOTES-S3B.md` (the method of banked claims, explained), `G2/BUILD/BRIEF-S3B.md` (the machine
rules: all apply).

On eventeo (`ssh -o BatchMode=yes claude@eventeo`; on; first `nvidia-smi`, then `touch ~/research/keep-up.prep`;
leave the other `keep-up.*` files alone; another engineer is building on its CPU: do not disturb
`~/research/t/prs`), all on 127.0.0.1, the client always given the local API address explicitly, the production
API never contacted:
1. Start `smoke-pg` and the API (the smoke test's binaries at `02b1916a`; check their checksums against
   `logs/bins.txt`). State of the database before you begin (which fields are at which level): paste it.
2. **Bank A:** ask the API for 10 claims; they must be fields 12–21 (say what they are if not); store the
   genuine replies verbatim; age those fields' claims by 61 minutes in SQL.
3. **Bank B:** ask for 10 more claims (fields 22–31); store the replies; age them.
4. Search fields 12–21 on the RTX 3060 through CUDA with the real client under `--repeat`, stopping it (by
   recorded PID, between fields) after exactly ten canons: fields 22–31 must stay unsearched. Every canon with
   `slices` 4096 and the server's counters equal to the client's log.
5. Leave it ready and quiet: stop the API; stop (do not remove) `smoke-pg`; write
   `G2/BUILD/e2e-cards/window4-prep/README.md` on ivory with the exact commands the window's engineer needs
   (start the container and the API; the two bank files and how the relay serves bank A to a client; how bank B
   is used afterwards; the ssh forwards of the plan's rules, as commands; how to read the result: the SQL that
   lists canons, checks and agreement for fields 12–31), and copy the banks, logs and the rows as CSV there.
   `rm ~/research/keep-up.prep`; do NOT power the machine off; one line in eventeo's `~/SYSTEM_STATE.md`.

No code change, no push. Kill only by recorded PID. Hand back in under 150 words: the fields of each bank, the
ten canons, anything that differed from the plan. Record times with `date -u`.
