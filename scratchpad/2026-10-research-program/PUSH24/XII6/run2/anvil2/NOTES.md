# c12x run-2 Anvil package: design and tests (2026-12-20)

Package `anvil-c12x.tar.gz` (built by `make_package2.sh`; sha256 in `anvil-c12x.tar.gz.sha256`; unpacks to
`anvil-c12x/`, with `SHA256SUMS` of every file). The user reads `README.md`. Program: `c12x.c` v1, sha256
`38a0c722…1d1f` (the frozen source of `../IMPLEMENTATION.md`, copied unchanged). Tests ran on eventeo
(`~/research/c12x-pkg/`, `nice -n 15`, at most two busy processes) in the Rocky Linux 8.10 image
`localhost/anvil2-rhel8:test` built for the first package. Logs: `test/logs/`.

## BLOCKING FINDING: the word check of c12x v1 is quadratic, and its cost was not in the estimate

`exact()` in `c12x.c` computes n² and n³ by schoolbook multiplication (`mul`, one 64-bit division per digit
step): 3·L² steps per word through the digit-sum congruence (W line), with L = (b + 3)/5. Measured on eventeo
(`host/c12x`, gcc 14, one process): **one word at b = 100,665 (L = 20,133) takes 8.0–8.8 s**, i.e. about
6.6·10⁻⁹ s per step. Extrapolated: one word at b = 8·10⁶ takes ≈ 14 h, at b = 1.6·10⁷ ≈ 56 h on eventeo (perhaps
2–4× less on an EPYC core). The 9 test bases and 48 random bases of DESIGN.md/IMPLEMENTATION.md contain no W word
above 10⁶, so the 7,000 core-hour estimate leaves this out.

How many words: the first run has 7,522 words through the congruence (`test/logs/scan_w.log`): 3,827 at
b ≡ 0 (mod 5) (Σ L² = 1.36·10¹⁶), 3,621 at b ≡ 3 (Σ L² = 1.26·10¹⁶), 74 at b ≡ 2, 4. At b ≡ 0 (mod 5) c12x
enumerates every word of the first run (no length rule there; P_a ≥ K_a − 3 puts every first-run pair inside its
v range), so it checks at least those 3,827: **≥ 3 × 1.36·10¹⁶ × 6.6·10⁻⁹ s ≈ 75,000 eventeo core-hours**, of the
order of 20,000–40,000 cluster core-hours, against the 10,000 aim and the 25,000 ceiling. At b ≡ 3 the length
rule seems to remove them: c12x prints no W line at 1,002,153 and 1,004,313, where the first run has 3 such words
(`test/logs/wtime.log`). Direct check at b ≡ 0: `c12x run 1006425 1006425` (first run: 1 word) wrote **one W line
(`W 1006425 258374 1006422 75820 125465 not`) and took 930 s** (L = 201,285: 3L² = 1.22·10¹¹ steps, 7.6·10⁻⁹ s per
step under the shared load), against ≈ 0.5 s for a base of that size without a word: the L² law holds over a
factor 100 in L². And the cmprun test stage was stopped (PIDs 27312, 27868 killed) after
`c12x run 8000265 8000265` (first run: an end-passing pair and 1 word through the congruence) had run 3 minutes;
by the rate above it needs ≈ 14 h.

Consequences: (1) the cost; (2) a block holding such a base at the top of the range runs for a day or more on one
core, longer than a 12 h job, so it would be cut at every time limit and never finish. The package cannot fix
this; the program needs a cheaper word check (for instance: test the length condition len(n²) + len(n³) = b, which
needs only the top digits, before multiplying; or a linear-time digit computation from the closed form, as the
first program does). **The calibration now estimates this term separately** (it times the one word at b = 100,665
and multiplies by the first run's Σ 3L² at b ≡ 0, upper bound with all first-run words), adds it, and refuses to
print a submit line if the total is above the limit or if one word at b = 1.6·10⁷ needs more than a 96 h job; its
time limit is at least 1.25 × that single-word time + 1 h. With c12x v1 it will say DO NOT SUBMIT.

## Replacing the program (one step)

    bash set_program.sh /path/to/new/c12x.c <its sha256>

It checks the hash, copies the file to `c12x.c`, writes the single line of `PROGRAM.sha256` and rebuilds the
tarball. Nothing else depends on the program: the reference checksums live inside the program (`selftest`), and
the calibration's comparison with the first run (`ref2/run1_ref.txt`) uses the first run's lines, which do not
change with the program as long as the J-line and S-line formats stay. A new program needs a new calibration job.

## Design decisions

**Bases and blocks (`blocks2.py`, written anew).** The bases are enumerated by filtering b % 5 != 1 over
1,000,001..16,000,000. Weight w(b) = b, or 2b when b % 5 = 0: on x86 the frozen c12x costs about 2.05 times as
much per unit of b at b ≡ 0 (mod 5) as in the other three classes (`../IMPLEMENTATION.md`, cost table: 7.42e-7
against a mean 3.62e-7 s per unit b on eventeo). Base b goes to block floor(C(b)·21000/W), C(b) the weight of the
bases before it, W = 1.275e14 the total: **21,000 blocks** of 6.07e9 weight each (≈ 20 core-minutes at the
7,000 core-hour central estimate), 4,844 bases in the first block, 303 in the last. A block line is
`idx first last nbases weight` with inclusive actual bases, and the program is run as `c12x run first last`
(the first package used half-open (lo, hi] boundaries from an isqrt rule on Σb, two tiers; none of that is
shared). `CHECKSUMS2` holds the sha256 of `blocks2.txt` and of the list "b\n" of every base in block order.
**Cross-check:** that base-list sha256 (`8455164c…a8ba`) is identical to the first package's `bases-T2`
checksum, which was computed by different code from the first block rule: both enumerations give the same
12,000,000 bases in the same order.

**Claims (`worker2.sh`, written anew).** The first package's stale-claim takeover had a known race (two jobs could
compute one block). Here a claim is a directory `claims/NNNNN/g.G` created by renaming (`mv -T`, one rename(2))
a private directory that already holds the owner file; rename onto an existing non-empty directory fails, so of
two workers trying generation G exactly one wins. A stale claim is never removed or moved; it is superseded by
G + 1, so generation numbers only grow while a claim exists and no worker can capture a live claim. A claim is
stale when its job's heartbeat (`alive/JOB`, touched each minute) is older than 10 minutes, or when it was made on
the same host by a PID that no longer exists (a worker killed with SIGKILL inside a live job). Own claims are
released by renaming them away first and deleting afterwards. The remaining way to two computations of one block:
a job whose heartbeat stops for 10 minutes while its workers keep running (both outputs would be identical and the
final rename is atomic).

**Acceptance of a block.** exit code 0, last line `DONE first last`, no line other than J, A, W, S, and the S lines
name exactly the block's bases in order (awk, in the worker). Then gzip to a temporary name and rename to
`done/NNNNN.gz`. A signal deletes the partial output and releases the claim; exit codes 1..127 or a failed check
keep the output in `failed/` and are not retried.

**Per job (`runjob2.sh`).** Version check of blocks2.py, worker2.sh, calib2.sh (`MIXED PACKAGE`); compiler present;
c12x.c against `PROGRAM.sha256`; blocks against `CHECKSUMS2`; `run/PROGRAM.lock` (the first job writes the source
hash, later jobs refuse another program in the same run/); `gcc -O2` build; log of source sha256, binary sha256,
compiler version, package version, host CPU; `c12x selftest` must exit 0 with `selftest 19 bases: PASSED`.

**Calibration (`calib2.sh`).** Validation = selftest + the first run's lines at 8 bases (`ref2/run1_ref.txt`,
extracted from `~/research/xii6anvil/results/run` on eventeo: 1,000,109; 2,359,297; 4,782,970; 8,035,969;
9,437,185; 14,348,908; 14,821,685; 15,947,938) through `compare12.py --files` + limits (16,000,000 runs, 16,000,001
and 100 refused) + the run path's own tools on the node (`blocks2.py make` for the full range, `worker2.sh` on two
one-base blocks, `progress2.py`). The validation uses no stored c12x output, so a replaced program needs no new
reference file. Cost: 32 cells (8 equal strata × the 4 classes), REPS bases per cell per process (2 on the
cluster: 64 per process, 8,192 in all), wall time per unit weight per cell × the cell's exact weight, + 3 %.
Limit 10,000 core-hours (`LIMIT_UNITS`); the sbatch line is printed only if validation passed, no sample failed
and the estimate is within the limit. Nodes N = ceil(node-hours / 10), time limit ceil(1.25 × wall + 0.5) h.

**Merge (`merge2.py`, written anew).** Its own enumeration (5t + r, r = 2..5); per base the FNV-1a checksum is
recomputed from the base's J/A/W lines and the S fields exactly as `fast_base` hashes them; L, need, nA, dsok, nice,
nJ ≥ #J lines, line order and ranges (see its docstring).

**Comparison (`compare12.py`).** Merge-join by base of run 2's blocks and run 1's (`blocks.txt`,
`done/blk_NNNNN.out.gz`). Required: same bases; nice = 0 and no NICE word in both; run 1 bad = 0; the set of
run-2 J lines (b, c, J) equals the set of run-1 `E b c J J` lines with J capped at L − 1 (counts of capped values
and of duplicate run-1 lines reported). Diagnostic only: at b ≡ 0 (mod 5) each A line's a has an `E … K` line
with K − P ∈ {2, 3}.

**The first run, scanned once** (`test/scan_run1.py` on eventeo, 31 s, `test/logs/scan_run1.log`): 12,000,000
bases; **463,486 E..J lines** (so run 2 should have 463,486 J lines); no duplicate E..J line; no E..J value above
L − 1 (the cap never applies); 117,551 E..K lines at b ≡ 0 (mod 5); nice = 0 and bad = 0 on every S line.

## Tests (eventeo, 2026-12-20; container image `localhost/anvil2-rhel8:test`)

Driver: `test/run_tests.sh STAGE…` (host) → `test/test2_container.sh STAGE` (container, `nice -n 15`, package
read-only at /pkg, first run read-only at /run1, writable `~/research/c12x-pkg/work`). Logs copied to `test/logs/`.
Container: Rocky Linux 8.10, Python 3.6.8, bash 4.4.20, coreutils 8.30, gawk 4.2.1, findutils 4.6.0, gzip 1.9,
gcc-toolset-11 gcc 11.2.1 first on PATH (system gcc 8.5.0 also present), C locale.

| test | command / stage | outcome |
|---|---|---|
| setup | unpack the tarball; `sha256sum -c SHA256SUMS`; compile every .py under 3.6.8; `test/audit2.py` under 3.6.8 (AST scan of .py files, heredocs and `-c` programs for post-3.6 syntax/names; shell scan for bash 5 features and tool options; non-ASCII bytes in scripts); `bash -n` of every script | all OK; audit: **no incompatibility**; notes checked by hand: `mv -T`, `mv -n`, `date +%s%N`, `nproc` (all in coreutils 8.30) |
| blocks | `blocks2.py make` for the full range under 3.6.8 | CHECKSUMS2 matched, 26 s; `sums` byte-identical to CHECKSUMS2; blocks2.txt sha256 `51310b61…7d05`, 21,000 lines; first block 1,000,002–1,006,055 (4,844 bases), last 15,999,623–16,000,000 (303); second `make` on the existing file accepted |
| refuse 1 | c12x.c with one comment line appended; `runjob2.sh` as run2.sbatch calls it, and `calib2.sh` | `STOP: PROGRAM HASH MISMATCH …` exit 1, nothing built or computed; calib2: `PROGRAM HASH MISMATCH … VALIDATION FAILED; DO NOT RUN`, exit 1 |
| refuse 2 | the reference checksum of base 102 changed by one bit in c12x.c, PROGRAM.sha256 updated to match | build logged (source and binary sha256, gcc 11.2.1); selftest: `b=102 … MISMATCH`, 18 ok, `selftest 19 bases: FAILED`; `STOP: SELFTEST FAILED … nothing computed`, exit 1; no worker started, no done file |
| refuse 3 | PATH without gcc/cc (symlinks to every other /usr/bin tool) | runjob2: `STOP: no C compiler: gcc not found (try 'module load gcc', then resubmit)`; calib2: `NO C COMPILER … VALIDATION FAILED; DO NOT RUN`; both exit 1 |
| refuse 4 | worker2.sh with PKGVER=2 | `STOP: MIXED PACKAGE: … worker2.sh 2 …`, exit 1 |
| refuse 5 | CHECKSUMS2.test first digit changed | `CHECKSUM MISMATCH (blocks2.txt) … do not run`; `STOP: block list check failed`, exit 1 |
| refuse 6 | run/PROGRAM.lock holding another hash | `STOP: run/ was started with program sha256 0000… this package has 38a0c722…: do not mix`, exit 1 |
| calib | `calib2.sh 2 1` (2 processes, 64 timed bases; limit raised to 20,000 with `C12X2_LIMIT` so a submit line could appear), then the estimate step alone on the same timings with limits 10,000, 20,000, 200,000 and with validation failed | VALIDATION PASSED (a. selftest 19 PASSED; b. RUNS AGREE at the 8 first-run bases; c. 16,000,000 runs, peak 199 MB, 16,000,001 and 100 refused; d. blocks2 full check, worker2, progress2 OK); validation phase 106–107 s, timing phase 134 s (two rounds); 0 failed samples; k per unit weight 3.2–4.2·10⁻⁷ s in all 32 cells except two b ≡ 0 cells at 5.5·10⁻⁷ (**the weight 2b for b ≡ 0 balances the classes**); final round: sieve part 14,078 eventeo core-hours ± 3.1 %; word check 7.99 s at 100,665 → 6.6·10⁻⁹ s/step, **one word at 1.6·10⁷ = 56.0 h**; word checks 74,456 (lower) to 144,735 eventeo core-hours; ESTIMATE 88,535 (first round 88,635); output 126 B/base raw, 41 B/base gz (scattered samples); `COST ABOVE THE LIMIT` and `DO NOT SUBMIT: cost above the limit` at 10,000 and 20,000; at 200,000 `COST WITHIN THE LIMIT` and `sbatch --array=1-70 --time=72:00:00 run2.sbatch` (time limit set by the 56 h word); with validation failed `DO NOT SUBMIT: validation failed`. **First attempt found a bug:** a `%` in a format string crashed the estimate step under the same conditions (fixed; the step's stderr now goes into the report and a missing verdict prints `ESTIMATE FAILED … DO NOT SUBMIT`) |
| mini A | C12X2_TEST=1 (48 bases 1,000,002–1,000,060, 8 blocks), STALE_MIN=2; prepared claims: 00005 of a job with no heartbeat, 00006 of a job whose heartbeat is 20 min old, 00007 of a live job on another host (heartbeat in the future); jobs 8001_1 and 8001_2 (1 worker each) started together as run2.sbatch calls runjob2.sh; 8001_1's worker SIGTERMed by its recorded PID while running block 00001; then the live job's heartbeat set 5 min old and 8002_1 submitted | 8001_1: claim released, tmp deleted, job ended normally; 8001_2 did 00000–00006 including the released 00001, took over 00005 and 00006 (`claim g.1 … was stale; taken as g.2`) and left 00007 alone; 8002_1 took 00007 after the heartbeat stopped; **every block done exactly once**; progress2 `all done`; merge2 VERIFIED (48 bases, 3 J, 1 A, 0 W, NICE 0) |
| merge2 negatives | copies of run A with: a checksum digit changed; block 00004 removed (with and without `partial`); a base's S line duplicated; the first J line of a block deleted; a DONE line deleted; an error line inserted | FAILED with the exact problem each time (checksum recomputed differs; MISSING BLOCKS; base sequence; checksum; `last line is not "DONE …"`; `unexpected line 'SELFCHECK …'`); `partial`: VERIFIED (partial: 1 blocks not present) |
| mini B | job 8003_1 (2 workers) under setsid; when both workers ran a block, SIGTERM to the whole process group (time limit); resubmission 8004_1 (2 workers), its worker 0 killed with **SIGKILL** by recorded PID while running block 00000 | 8003_1: both claims released, partial outputs deleted, no process, claim, tmp or heartbeat left; 8004_1: worker 1 finished the other blocks, then took over 00000 from the dead PID (`claim g.1 (8004_1 0 <host> 3981) was stale; taken as g.2`) inside the still-live job; every block once; left by design: the dead worker's stale claim and its orphaned program's tmp file in out/; merge2 VERIFIED; the 8 block files identical to run A's |
| mini C | `c12x run 1000002 1000060` directly | the 8 blocks' lines byte-identical to the direct run (52 lines, 48 bases) |
| gcc8 | build with the system gcc 8.5.0 | builds; selftest PASSED; output for 1,000,002–1,000,060 byte-identical to gcc 11.2.1's |
| compare | a. compare12 on the miniature run dir against the first run (partial); b. raw outputs at 274 bases (`test/pick_bases.py`: 1,000,002–1,000,300; 20 bases above 8·10⁶ with E..J lines, 10 at b ≡ 0 with E..K lines, 15,999,990–16,000,000; one base, 8,000,265, left out because of its word check: run separately 3 min, stopped) run by c12x (gcc 11.2, container) against the first run's lines; c. negatives: a J line dropped, a J value changed, nice=1 | a. 48 bases, 3 = 3 J lines, RUNS AGREE; b. 274 bases, 40 = 40 J lines identical, RUNS AGREE; diagnostic A: 19 at b ≡ 0, 14 with K − P ∈ {2, 3}, 5 with P + 3 < h (not listed by run 1), none off; c. RUNS DIFFER (exit 1) naming each difference |
| compare d, e | d. a fake base 16,000,005 appended to run 2; e. full mode on the miniature (every one of the first run's 12,000,000 bases read under Python 3.6) | d. `BASE ONLY IN RUN 2: 16000005`, RUNS DIFFER; e. 48 bases compared, `BASE ONLY IN RUN 1: 11999952`, RUNS DIFFER, **178 s** to read the whole first run |
| set_program | on a copy of the package (eventeo): wrong hash; the same file with its hash; a changed c12x.c with its hash | wrong hash refused, nothing changed; same file → byte-identical tarball (the build is deterministic, and identical on ivory and eventeo); changed file → only `c12x.c`, `PROGRAM.sha256`, `SHA256SUMS` differ in the new tarball, `sha256sum -c SHA256SUMS` OK |
| direct word timings | host build (gcc 14), `test/logs/wtime.log` | see the blocking finding above |

The last round (setup, calib, mini, gcc8, compare, refuse) ran on the final tarball `d0cb58d1…08aed3`; logs in
`test/logs/`, the earlier round in `test/logs/round1/`. The only file changed after that round is this NOTES.md.

## Not tested

- SLURM itself (`#SBATCH` headers, array tasks, `SLURM_SUBMIT_DIR`, the real time-limit signal sequence) and a
  shared cluster filesystem (GPFS): the claims rely on rename(2) being atomic there, as the first package did.
- The cluster's own gcc and Python builds (the Rocky 8.10 packages and gcc 8.5 / 11.2 stand in for them).
- 128 workers at once (the tests used 1–2 workers per job, two jobs at once).
- A block that is still running at a time limit after many hours (only the mechanism, on short blocks).
- A real production block (4,844 bases at the bottom, ≈ 40 eventeo core-minutes without word checks): not run.

## Rules

All computation on eventeo under `nice -n 15`, at most two busy processes (the calibration test with 2
processes; other stages one at a time, beside one detached timing run). One cmprun attempt was stopped by killing
recorded PIDs 27312 and 27868 (the 2-process compare run had reached 8,000,265, a base with a word check of
hours). Nothing written on ivory outside this directory; nothing under /tmp; nothing pushed or submitted.
