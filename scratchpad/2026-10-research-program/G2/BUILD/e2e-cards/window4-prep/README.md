# Window 4 prep: two banks of claims in `smoke-pg` on eventeo (2026-12-02, 09:32–09:45 UTC)

Brief: `G2/BUILD/BRIEF-S6PREP.md`. Plan: `G2/WINDOW4-PLAN.md`, "Before the window" and step 3. Method of banked
claims: `G2/BUILD/NOTES-S3B.md` §0. Stack: the smoke test's (`G2/BUILD/NOTES-S3C.md`), binaries at `02b1916a`.
Everything ran on 127.0.0.1. The production API was never contacted. No code was changed and nothing was pushed.

This directory is a copy of eventeo's `~/research/w4prep/`: `scripts/` (the smoke test's scripts with the output paths
changed from `$R/smoke` to `$R/w4prep`, nothing else), `runs/` (banks, API, relay and client logs, comparisons,
database states), `logs/` (`banks.log`: every claim and every SQL aging; `steps.log`: start and stop times),
`csv/` (the database's rows after the run).

## What is in the database now

Container **`smoke-pg`** (rootless podman, eventeo, `127.0.0.1:55433`), database **`nice_smoke`**, base 64. Stopped,
not removed.

| fields (ids) | level | what |
|---|---|---|
| 1–5 | 2 | smoke test: CUDA canon + agreeing Vulkan check (field 1 also has the crafted disagreeing check, submission 11) |
| 10, 11 | 1 | smoke test: CUDA canons (submissions 12, 13) |
| **12–21** | **1** | **this prep: CUDA canons on the RTX 3060, submissions 14–23 (user `prep-cuda3060`). Bank A holds a second, unused claim on each.** |
| **22–31** | **0** | **unsearched, no submission. Bank B holds a claim on each.** |
| 6–9 | 0 | unsearched; claims from the smoke test's stopped clients, expired since 10:17–10:25 UTC (see "Watch out") |

Before this prep (09:32:51): levels 2 = fields 1–5, 1 = fields 10, 11, 0 = everything else; live leftover claims on 6–9,
12, 13 (`runs/state_before.txt`). After: `runs/state_final.txt`.

**Bank A** (`runs/bank_A.jsonl`): claims `1000000000000019`–`…028` = fields 12–21 (t 11–20), issued 09:33:31.
**Bank B** (`runs/bank_B.jsonl`): claims `1000000000000029`–`…038` = fields 22–31 (t 21–30), issued 09:33:42.
One genuine `GET /claim/midout` reply per line, verbatim. The server puts no age limit on a claim at submit time
(the claim's age is used only for `elapsed_secs`), so the banks stay usable.

**The ten canons** (`runs/compare_p4_cuda.txt`: 10 fields, 0 problems; client log = stored row, `slices` 4096, shape
`4,10`, no nice numbers; CUDA on the RTX 3060, sampled CPU check on, 59.8–64.9 s a field):

| field | t | submission | survivors | checked |
|---|---|---|---|---|
| 12 | 11 | 14 | 48,193,255,851 | 1,384,096,421 |
| 13 | 12 | 15 | 48,237,707,169 | 1,385,328,315 |
| 14 | 13 | 16 | 48,221,139,039 | 1,384,928,080 |
| 15 | 14 | 17 | 48,229,632,949 | 1,385,168,386 |
| 16 | 15 | 18 | 48,221,166,622 | 1,384,784,315 |
| 17 | 16 | 19 | 48,213,985,419 | 1,384,641,339 |
| 18 | 17 | 20 | 48,213,989,701 | 1,384,657,392 |
| 19 | 18 | 21 | 48,217,166,138 | 1,384,821,446 |
| 20 | 19 | 22 | 48,226,463,951 | 1,385,034,264 |
| 21 | 20 | 23 | 48,220,494,423 | 1,384,825,080 |

## How it was made (and what differed from the plan)

1. 09:33:31: the smoke test's stopped clients still held live claims on fields 12 and 13, so the next claims would
   have been 14–23. I aged those two fields only (`WHERE id IN (12,13)`) and then took bank A = 12–21.
2. I aged 12–21. That was a mistake in order: with 12–21 aged, the next claims would have been 12–21 again, because
   the server hands out the lowest expired level-0 id first. I undid that aging exactly (+61 min; every
   `last_claim_time` then equalled its bank-A `claim_time`), took bank B = 22–31, then aged 12–31 by 61 minutes
   (`WHERE id BETWEEN 12 AND 31 AND check_level = 0`). Fields 6–9 were not aged.
3. 09:33:54–09:44:06: `client.sh p4_cuda3060 nice_client_cuda cuda 1 18701 prep-cuda3060 --repeat` through the
   pass-through relay 18701. `stop_after.sh` sent `kill -TERM 143194` (the recorded PID) at 09:44:06.417, 20 ms after
   the 10th `POST /submit/midout 200`. The client logged submission 23 as canon, then the stop lines; rc 143.
4. The stop left the client's two newest claims behind: **claim …049 on field 22** (its claim ahead, from 09:43:05) and
   **claim …050 on field 23** (09:44:06). Neither field was searched or submitted (`count(*) = 0` for 22–31). Those
   claims expire at 10:43:05 and 10:44:06 UTC on 2026-12-02.

## Watch out before step 3 of the window

The server hands out the lowest-id level-0 field whose claim is older than an hour. Today that is **field 6** (then 7,
8, 9), not 22. If nothing is done, demoux's own claims after bank A would be 6, 7, 8, 9, 22, … and the RTX 3060's
after bank B would be 6–9 too. **Just before demoux's run, hold fields 6–9 for an hour** (this re-dates their
claim marker only, as the aging does; nothing else changes):

```sql
UPDATE midout_fields SET last_claim_time = now() WHERE id BETWEEN 6 AND 9 AND check_level = 0;   -- UPDATE 4
```

Then the first claim the API hands out is field 22. (If the window starts before 10:45 UTC on 2026-12-02, fields 22
and 23 are still held by the prep's leftover claims: age them with
`UPDATE midout_fields SET last_claim_time = last_claim_time - interval '61 minutes' WHERE id IN (22,23) AND check_level = 0;`.)
Check before starting the client:

```sql
SELECT id FROM midout_fields WHERE check_level = 0 AND (last_claim_time IS NULL OR last_claim_time <= now() - interval '1 hour')
ORDER BY base_id, id LIMIT 3;   -- must be 22, 23, 24
```

## Commands for the window's engineer

All on eventeo (`ssh -o BatchMode=yes claude@eventeo`), unless marked ivory. First `nvidia-smi`, then
`touch ~/research/keep-up.w4`. Every client gets `--api-base http://127.0.0.1:PORT` explicitly. Kill by recorded PID only.

**Start the container and the API**

```bash
. ~/research/scripts/env.sh; cd $R/w4prep
md5sum $R/bin/smoke/*            # must equal logs/bins.txt of the smoke test:
                                 # nice_api f25aed6e…, nice_client_cuda 1426af3e…, nice_client_spv 4977260b…, nice_jobs c961078c…
podman start smoke-pg && sleep 4 && podman exec smoke-pg pg_isready -U nice
POOL=20 setsid nohup bash scripts/api.sh api_w4 nice_smoke 18700 > runs/api_w4.out 2>&1 < /dev/null &
sleep 6; cat runs/api_w4.pid; ss -ltnp | grep 18700          # 127.0.0.1:18700, nice_api
alias Q='podman exec -i smoke-pg psql -U nice -d nice_smoke'
```

Then the hold on fields 6–9 and the check above (`Q -c "…"`).

**Bank A to demoux, through the relay.** The relay answers the first 10 `GET /claim/midout` with bank A's replies, in
order, then forwards everything to the API. One client run does both halves of plan step 3: 10 checks (fields 12–21),
then its own claims under `--repeat` (fields 22–31, canons).

```bash
cd $R/w4prep
setsid nohup python3 scripts/relay.py serve 18701 18700 runs/relay_w4_demoux.log runs/bank_A.jsonl \
  > runs/relay_w4_demoux.out 2>&1 < /dev/null & echo $! > runs/relay_w4_demoux.pid
head -1 runs/relay_w4_demoux.log          # "... 10 banked claims"
```

**The ssh forwards** (plan rules: loopback at every end). The ivory → eventeo forward points at the **relay (18701)**,
not at the API directly, so that demoux gets bank A; demoux still uses `--api-base http://127.0.0.1:18700`. On ivory:

```bash
ssh -o BatchMode=yes -o ExitOnForwardFailure=yes -N -L 127.0.0.1:18724:127.0.0.1:18701 claude@eventeo & echo $! > ~/w4-fwd-L.pid
ssh -o BatchMode=yes -o ExitOnForwardFailure=yes -N -R 127.0.0.1:18700:127.0.0.1:18724 justin@demoux  & echo $! > ~/w4-fwd-R.pid
```

Do not probe the chain with a `GET /claim/midout`: every one through the relay consumes a bank-A claim. Check the
listener with `ss -ltn | grep 18700` on demoux instead. On demoux the client is
`nice_client midout --api-base http://127.0.0.1:18700 --username w4-demoux --gpu-backend cubecl … --repeat`, stopped by
its recorded PID (on demoux) once the relay on eventeo shows 20 recorded submissions (10 checks + 10 canons):
`grep -c "POST /submit/midout 200" runs/relay_w4_demoux.log`. `stop_after.sh` cannot be used for it: it signals a
local PID.
Close at step 6, on ivory: `kill $(cat ~/w4-fwd-R.pid) $(cat ~/w4-fwd-L.pid)`; on eventeo
`kill $(cat runs/relay_w4_demoux.pid)`.

**Bank B afterwards (the RTX 3060 as the checker of demoux's canons on 22–31)**, on eventeo, after demoux's fields
22–31 are in as canons:

```bash
cd $R/w4prep
setsid nohup python3 scripts/relay.py serve 18702 18700 runs/relay_w4_bankB.log runs/bank_B.jsonl \
  > runs/relay_w4_bankB.out 2>&1 < /dev/null & echo $! > runs/relay_w4_bankB.pid
setsid nohup bash scripts/client.sh w4b_cuda3060 nice_client_cuda cuda 1 18702 w4-cuda3060 --repeat > runs/w4b.out 2>&1 < /dev/null &
sleep 2; setsid nohup bash scripts/stop_after.sh runs/relay_w4_bankB.log 10 runs/w4b_cuda3060.pid runs/stop_w4b.txt > /dev/null 2>&1 < /dev/null &
# when done: python3 scripts/compare.py nice_smoke runs/w4b_cuda3060.log; kill $(cat runs/relay_w4_bankB.pid)
```

Every one of the 10 must be logged `recorded as a check …` and stored with `matches_canon = t`. (Its claim ahead after
the 10th goes to the API: hold 6–9 again first if more than an hour has passed, or it will take field 6.) Then the
jobs, incremental and `--full` (the smoke test's `scripts/jobs.sh`, from `$R/smoke/scripts`).

**Reading the result, fields 12–31** (`Q -c "…"`):

```sql
-- one row per submission: canon or check, agreement, counters
SELECT s.field_id, f.check_level, s.id AS sub, s.claim_id, s.username, s.submit_time,
       CASE WHEN f.canon_submission_id = s.id THEN 'canon'
            WHEN s.matches_canon THEN 'check agrees' ELSE 'check DISAGREES' END AS role,
       s.survivors, s.checked, s.slices, s.shape, s.numbers
FROM midout_submissions s JOIN midout_fields f ON f.id = s.field_id
WHERE s.field_id BETWEEN 12 AND 31 ORDER BY s.field_id, s.id;

-- one row per field: canon and check side by side; every field must be level 2 and agree
SELECT f.id AS field, f.check_level, c.id AS canon_sub, c.username AS canon_user,
       k.id AS check_sub, k.username AS check_user, k.matches_canon,
       c.survivors = k.survivors AND c.checked = k.checked AND c.slices = k.slices AS counters_equal,
       c.survivors, c.checked, k.survivors AS k_survivors, k.checked AS k_checked
FROM midout_fields f
LEFT JOIN midout_submissions c ON c.id = f.canon_submission_id
LEFT JOIN midout_submissions k ON k.field_id = f.id AND k.id <> f.canon_submission_id
WHERE f.id BETWEEN 12 AND 31 ORDER BY f.id, k.id;

-- totals: expect 20 canons, 20 agreeing checks, 0 disagreeing, 20 fields at level 2
SELECT count(*) FILTER (WHERE s.id = f.canon_submission_id) AS canons,
       count(*) FILTER (WHERE s.matches_canon) AS checks_agree,
       count(*) FILTER (WHERE s.matches_canon = false) AS checks_disagree,
       count(DISTINCT f.id) FILTER (WHERE f.check_level = 2) AS fields_level2
FROM midout_submissions s JOIN midout_fields f ON f.id = s.field_id
WHERE s.field_id BETWEEN 12 AND 31;
```

The client-log ↔ row comparison: `python3 scripts/compare.py nice_smoke <client log>` (on eventeo; demoux's log must be
copied there first). A disagreement is also logged by the API (`middle-out check disagrees with its canon`) and reported
by the next `nice_jobs` run.

**Leave it as found:** stop the API (`kill $(cat runs/api_w4.pid)`) and every relay by PID, `podman stop smoke-pg`
(do not remove), `rm ~/research/keep-up.w4`, do not power eventeo off.
