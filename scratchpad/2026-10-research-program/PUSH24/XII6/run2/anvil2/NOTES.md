# c12x run-2 Anvil package: design and tests (2026-12-20)

## State of the package

- **Program:** `c12x.c` version 4, sha256 `c8bb3af4e0a403f7b5dbbc15ae545b6a499a452e64b4f10a9c4012be14f22326`
  (the frozen `../c12x.c`, copied unchanged by `set_program.sh`).
- **Package version:** 2 (scripts unchanged since the v2 round).
- **Tarball:** `anvil-c12x.tar.gz`, sha256
  `9b459be3dc2744c4fbb1eb0b5366b55ba624ddebbed2a2da7899ad3b8b7f0451`.
- **Tested with exactly this program:**
  - eventeo, ASan + UBSan (gcc 14): `run 101 3000`, 15,982,665 and `selftest`;
  - Rocky 8 container (gcc 11.2): setup, `sha256sum -c` and the Python 3.6 / bash 4.4 audit;
  - the calibration on the reduced sample;
  - the miniature run path with both jobs, killed workers, time limit and merge, and its lines against v3.
- **Tested only with earlier versions:**
  - the 7 refusal paths and the HALT on a failing block (program v2; the scripts have not changed since);
  - the gcc 8.5 build (v2);
  - `compare12.py` on the 309 bases and its negatives (v2 and v3; not re-run with v4, whose output was identical
    to v3's at every base run this round: the miniature, 101..3,000 and 15,982,665);
  - the full-range block rule (unchanged).
- **Never tested:** SLURM itself, the cluster filesystem, the cluster's own gcc and Python, 128 workers at once, a
  full production block.

Package `anvil-c12x.tar.gz` (built by `make_package2.sh`; unpacks to `anvil-c12x/`, with `SHA256SUMS` of every file).
The user reads `README.md`. Tests ran on eventeo (`~/research/c12x-pkg/`, `nice -n 15`, at most two busy processes)
in the Rocky Linux 8.10 image `localhost/anvil2-rhel8:test`. Logs per round under `test/logs/` (`v4/`, `v3/`,
`v2final/`, earlier v1 rounds at the top level).

## Version 4 round (2026-12-20, 21:09-21:40 UTC)

`bash set_program.sh ../c12x.c c8bb3af4…2326`: **only `c12x.c`, `PROGRAM.sha256`, `SHA256SUMS` changed** (diff of the
unpacked trees). No script or README change.

| test (v4) | outcome |
|---|---|
| eventeo gcc 14 `-O2 -Wall -Wextra` | no warning |
| ASan + UBSan (gcc 14, leak detection on; `test/logs/v4/san4.log`): `run 101 3000`, `run 15982665 15982665`, `selftest` | **no report** (exit 0, empty stderr); outputs byte-identical to the plain build and to v3's (sha256 `4fb0a817…`, `cb07fdf6…`, selftest output `94a9ef7f…`, all as in the v3 round); selftest PASSED, 329 s under the sanitizers |
| container setup + audit | `sha256sum -c` OK; audit: no incompatibility |
| calibration, reduced sample (`C12X2_LIMIT=20000 C12X2_WORKERS=8 calib2.sh 2 1 8`) | selftest `22 bases + run 101..3000 + length controls: PASSED`; RUNS AGREE at the 12 first-run bases; limits OK; run path OK; **VALIDATION PASSED**; 64 + 8 samples (5 W lines), 0 failed; slowest 15,973,785 in 25.7 s; **ESTIMATE 14,168 eventeo core-hours ± 3.1 %**; **PEAK MEMORY 520 MB**; **`sbatch --array=1-12 --time=13:00:00 run2.sbatch`**; shipped values: `DO NOT SUBMIT: memory; cost above the limit` (expected on eventeo) |
| miniature run path (80 bases with words at 1,920,520 and 1,920,585): jobs 8001_1 and 8001_2 on one run/ with stale/old/live claims, a SIGTERMed worker, resubmission; a time-limit SIGTERM to a job's process group; a resubmission with a SIGKILLed worker | every block done exactly once in both runs (16 of 16 "done" lines once each); takeovers logged; merge2 VERIFIED (80 bases, 4 J, 3 A, 3 W, NICE 0); merge2 negatives all FAILED, `partial` VERIFIED (partial); blocks of both runs identical and byte-identical to a direct `run` |
| v4 against v3 (`v4cmp`) | the miniature's direct output and the run path's blocks **byte-identical to v3's** (80 bases, 3 W lines); S lines carry no timing field |
| final tarball | `make_package2.sh`; unpacked afresh, `sha256sum -c SHA256SUMS`: all OK |

## Version 3 round (2026-12-20, 20:15-21:00 UTC)

Program `c12x.c` version 3, sha256 `6db5ead2…13de` (a run-time modular check of every word's digit strings; no
change of output). `bash set_program.sh ../c12x.c 6db5ead2…13de`: **only `c12x.c`, `PROGRAM.sha256`, `SHA256SUMS`
changed** (diff of the unpacked trees). No script changed, so the package version stays 2: v3's exit codes are v2's
(6 already halts the run) and its test switch `C12X_CORRUPT` is read only by mode `word`, never by `run`/`selftest`.
README: one wording change (no program version named, so a later replacement needs no README edit); checked
against the package: cost and range, node needs, three commands, the four lines to check, what to send back,
HALT. Final tarball `55bfa323…7b80`.

| test (v3) | outcome |
|---|---|
| build on eventeo, gcc 14 `-O2 -Wall -Wextra` | no warning |
| **ASan + UBSan** (gcc 14, `-O1 -g -fsanitize=address,undefined -fno-sanitize-recover=all`, leak detection on; `host/san3.sh`, log `test/logs/v3/san3.log`): `run 101 3000`, `run` at 1,920,520, 1,920,585, 15,982,665, `selftest` | **no report** (exit 0, empty stderr, everywhere); each output byte-identical to the plain build; `run 101 3000` sha256 `4fb0a817…` (v1's and v2's reference); 15,982,665 in 90 s, selftest PASSED in 339 s under the sanitizers |
| container: setup, audit | sha256sum -c OK; audit: no incompatibility |
| compare bases (309, as in the v2 round) run by v3 in the container | **byte-identical to v2's output** (`cmp`) |
| calibration, reduced sample (`C12X2_LIMIT=20000 C12X2_WORKERS=8 calib2.sh 2 1 8`) | selftest `22 bases + run 101..3000 + length controls: PASSED`; RUNS AGREE at the 12 first-run bases; limits OK (199 MB at 16,000,000); run path OK; **VALIDATION PASSED** (126 s); 64 + 8 samples, 0 failed; word-bearing b ≡ 0 1.85×; slowest 15,973,785 in 25.8 s; **ESTIMATE 14,166 eventeo core-hours ± 3.1 %**; **PEAK MEMORY 520 MB**; **`sbatch --array=1-12 --time=13:00:00 run2.sbatch`**; shipped values (10,000, 128 workers) on the same timings: `DO NOT SUBMIT: memory; cost above the limit` (expected on eventeo) |
| miniature run path (80 bases, 1,920,502–1,920,600, words at 1,920,520 and 1,920,585): two jobs on one run/ with stale, old and live claims, a SIGTERMed worker, resubmission; then a time-limit SIGTERM to a job's process group, and a resubmission with a SIGKILLed worker | every block done exactly once in both; takeovers logged; merge2 VERIFIED (80 bases, 4 J, 3 A, 3 W, NICE 0); merge2 negatives all FAILED, `partial` VERIFIED (partial); blocks of both runs identical; blocks byte-identical to a direct `run` |
| v3 against v2 (`v3cmp`) | miniature: direct output and the run path's blocks **byte-identical to v2's** (80 bases, 3 W lines); compare bases byte-identical to v2 (309 bases, 17 W lines). The S lines carry no timing field, so "identical apart from timing" is plain identity |
| compare12 | word lengths 2,681/0 mismatches; miniature (partial) and 309 bases: RUNS AGREE (words: 40 in run 1, 17 in run 2, all same verdict, 23 accepted by exact length); all injected differences reported (J, nice, word only in run 2, verdict, removed word whose lengths sum to b, extra base); full read of the first run 198 s |

**Not tested in this round:** refusal paths (scripts unchanged since the v2 round, where all 7 passed), gcc 8.5 (passed
with v2), and as before SLURM, GPFS, the cluster's own gcc/Python, 128 workers at once, a full production block.
The sanitizers ran on eventeo's gcc 14, not in the container.

## Version 2 round (2026-12-20, 19:12-20:25 UTC)

**Step 1, the one-step replacement.** `bash set_program.sh ../c12x.c 118da1fa…8d32`: the new tarball differs from
the v1 one in exactly `c12x.c`, `PROGRAM.sha256`, `SHA256SUMS` (diff of the unpacked trees). Then the scripts below
changed, so the package version is now 2 (`MIXED PACKAGE` refuses a mix with version 1).

**What changed for v2, and why.**
- `worker2.sh`: any failed block (program exit 1..127: v2 codes 3 closed-form self-check, 4 write error,
  5 allocation, 6 word-check self-check, 7 impossible expansion; or a failed output check) is kept in `failed/`
  with the meaning of its code, and writes `run/HALT`: no worker of any job takes another block. v1's package let
  the other blocks go on.
- `runjob2.sh`: refuses to start while `run/HALT` exists; ends a halted job with a framed `RUN HALTED: …` and exit
  code 3; accepts any selftest whose last line ends in `: PASSED` (v2 prints `selftest 22 bases + run 101..3000 +
  length controls: PASSED`; v1's exact string would have stopped every job); unsets the program's test switches
  (`C12X_TESTPRED` etc.). `progress2.py` prints `RUN HALTED` with the reason.
- `calib2.sh`: the v1 term for schoolbook word checks is gone. Instead the calibration **times word-bearing bases**:
  `ref2/wbases.txt` (made by `test/make_wbases.py` from the first run's 6,265 bases with a word through the
  congruence) lists the 4 largest with b ≡ 0 (mod 5) (15,982,665, 15,981,465, 15,975,225, 15,973,785) and 60 spread
  over the range; the cluster job times the first 64 under full load, alongside 8,192 random bases. Their extra
  cost (measured rate minus the random-base rate, × the first run's weight of such bases, per group b ≡ 0 / other)
  is added. Every base now runs through a small Python runner (`os.wait4`) that records wall time and **peak
  resident memory**; the report prints `PEAK MEMORY` and whether 128 workers of that size fit the node
  (`MEMORY OK` / `MEMORY TOO SMALL`, then no submit line). A base over 300 s is stopped and counted as failed.
  Validation (b) now compares 12 bases with the first run, 4 of them with words (1,002,153 with first-run words
  that v2's length rule drops, 1,006,425, 8,000,265, 15,982,665). The `DO NOT SUBMIT` line lists every reason.
  Test switches: `C12X2_LIMIT`, `C12X2_WORKERS` (the shipped values 10,000 and 128 apply unless set).
- `compare12.py`: words through the congruence are compared. A word of run 2 not in run 1 is a difference
  (`WORD ONLY IN RUN 2`); a word in both with different verdicts is a difference (`VERDICT DIFFERS`); a word of run 1
  not in run 2 is accepted only if len(n²) + len(n³) ≠ b, computed exactly (sparse expansion of (a b^L + (c−a) b^v
  − c)^k in powers of b with an exact sign test against m^k b^K, no huge powers formed); otherwise `WORD ONLY IN
  RUN 1 (lengths sum to b)`.
- Miniature test range moved to 1,920,502–1,920,600 (80 bases, 8 blocks) so that it holds two word-bearing bases,
  1,920,520 (b ≡ 0, two W lines) and 1,920,585 (b ≡ 0, one W line); `CHECKSUMS2.test` recomputed. The full-range
  rule and `CHECKSUMS2` are unchanged.
- `README.md`: final text (cost 7,000, range 4,900–9,400; what a node needs; HALT; what to check and send back).

**v2 measurements on eventeo (host build, gcc 14):** a word now costs nothing visible: 1,006,425 in 1.4 s (v1:
930 s), 1,101,225 1.5 s, 1,991,145 2.7 s, 1,920,520 2.5 s, 1,920,585 2.6 s; c12x v2 writes no W line at 1,101,273,
1,991,098, 1,002,153 (b ≡ 3: the length rule). Selftest 94–100 s per job start on eventeo.

| test (v2) | outcome |
|---|---|
| setup: unpack, `sha256sum -c`, compile under 3.6.8, `test/audit2.py` (now also every `PYEOF` heredoc and the runner), `bash -n` | all OK; **no incompatibility**; new library names checked by hand: `os.wait4`, `os.WNOHANG`, `os.WEXITSTATUS`, `signal.SIGKILL`, `subprocess.Popen` (all in 3.6) |
| blocks: full rule under 3.6.8 | CHECKSUMS2 matched (unchanged), sums byte-identical |
| word lengths: `test/test_lengths.py` (compare12's exact lengths vs direct big integers) | 2,681 random words, bases 3..2·10⁵, 171 with lengths summing to b: **0 mismatches** (also 2,661/158/0 on the host) |
| calib, reduced sample: `calib2.sh 2 1 8` (2 processes, 64 random + 8 word-bearing bases incl. the 4 largest b ≡ 0), `C12X2_LIMIT=20000 C12X2_WORKERS=8` | see the final round below |
| mini A (two jobs, stale/old/live claims, SIGTERM of a worker, resubmission) | as in v1: every block once, takeovers logged, live claim respected until its heartbeat stopped; merge2 VERIFIED: 80 bases, 4 J, 3 A, **3 W lines**, NICE 0 |
| merge2 negatives (6 kinds) | each FAILED with its problem (the deleted J line hit base 1,920,520); `partial` VERIFIED (partial) |
| mini B (time-limit SIGTERM to the process group; resubmission with a SIGKILLed worker) | claims released, nothing left; dead PID's claim taken over inside the live job; every block once; merge2 VERIFIED; blocks identical to A's |
| mini C: the 8 blocks against `c12x run 1920502 1920600` | byte-identical (90 lines, 80 bases) |
| gcc 8.5.0 build | selftest PASSED; output byte-identical to gcc 11.2.1's on the miniature |
| compare a: miniature dir vs the first run (partial) | 80 bases; 4 = 4 J; words: run 1 3, run 2 3, same verdicts 3; RUNS AGREE |
| compare b: 309 bases run by v2 in the container (`test/pick_bases.py`: the v1 set + 35 word-bearing bases from `test/extra_bases.txt`, b ≡ 0, 2, 3, 4, incl. 15,973,785–15,982,665 and 8,000,265) | 88 = 88 J lines; **words: run 1 40, run 2 17, all 17 in run 1 with the same verdict; the other 23 accepted because len(n²)+len(n³) ≠ b**; RUNS AGREE |
| compare c, c2, d, e (negatives) | J line dropped / value changed / nice=1: all reported; **word negatives: a word in both removed from run 2 → `WORD ONLY IN RUN 1 (lengths sum to b)` (768,208 + 1,152,312 = b); verdict changed → `VERDICT DIFFERS` (and `NICE IN RUN 2`); an invented word → `WORD ONLY IN RUN 2`**; fake base → `BASE ONLY IN RUN 2`; full mode reads the whole first run in 196 s; all exit 1 / RUNS DIFFER |
| refuse 1–3, 5, 6 | as in v1 (hash, failing selftest of the v2 program, no compiler, CHECKSUMS2.test, PROGRAM.lock): each STOP, exit 1 |
| refuse 4 (mixed package) | first v2 round: **the test itself was wrong** (it set PKGVER 1→2, which is now the right version, so the job ran); fixed to PKGVER=99; final round below |
| refuse 7: a failing block (exit 6 injected at base 1,920,540 in `run` only; selftest passes) with two jobs (1 worker each) | the block went to `failed/00003…` with `exit code 6: word-check SELF-CHECK failed`; `run/HALT` written; the other job's worker finished its block and stopped (`run/HALT exists`); both jobs ended with the framed `RUN HALTED` and exit 3; 3 blocks done, 4 untouched; resubmission refused (`STOP: RUN HALTED earlier …`); progress2 `RUN HALTED` |

**Final round on the final tarball** (`695ed73a…15edb`; after two fixes: the `DO NOT SUBMIT` line now lists every
reason, and the mixed-package test uses PKGVER=99): setup and audit as above. **Calibration (reduced sample:
`C12X2_LIMIT=20000 C12X2_WORKERS=8 calib2.sh 2 1 8`)**: a. selftest `22 bases + run 101..3000 + length controls:
PASSED`; b. RUNS AGREE at the 12 first-run bases (words: run 1 5, run 2 3, same verdict 3, 2 accepted by length);
c. 16,000,000 runs (199 MB), 16,000,001 and 100 refused; d. run path OK; **VALIDATION PASSED** (143 s). Timing:
64 random + 8 word-bearing bases (5 W lines), 208 s, 0 failed; word-bearing bases at b ≡ 0 1.82× the random rate,
others 1.16×, extra 6 units; slowest base 15,973,785 in 26.9 s; **ESTIMATE 15,561 eventeo core-hours ± 2.9 %** (the
same figure as v1's 14,078 sieve part plus a few per cent; eventeo cores are about half a cluster core, hence ≈ 7,000
there); output ≈ 1.5 GB raw / 0.5 GB gz; **PEAK MEMORY 519 MB** (518 MB at a word-bearing base; 199 MB at 16,000,000):
8 workers need 4.1 GB of 15.5: MEMORY OK; COST WITHIN THE LIMIT (20,000); **submit line printed: `sbatch
--array=1-13 --time=13:00:00 run2.sbatch`**. The estimate step re-run with the shipped values (10,000; 128 workers)
on the same timings: `65.0 GB … MEMORY TOO SMALL`, `COST ABOVE THE LIMIT`, `DO NOT SUBMIT: memory; cost above the
limit` (as it must on eventeo). Refusals 1–7 all as intended, including `MIXED PACKAGE: … worker2.sh 99` and the
halt (both jobs exit 3, resubmission refused). First v2 round's calibration: 15,028, the same submit logic.

**Memory note for the README:** 519–558 MB at a word-bearing base (558 MB is the author's figure on another
build), 199 MB otherwise; 128 × 558 MB = 71 GB if every worker were at such a base at once; an Anvil node has
256 GB.

**Not tested (v2):** as for v1 below (SLURM, GPFS, the cluster's gcc/Python, 128 workers at once, a full production
block), and the calibration with all 64 word-bearing bases (8 were timed: the 4 largest b ≡ 0 and 4 spread).

## (v1, resolved by v2) BLOCKING FINDING: the word check of c12x v1 is quadratic, and its cost was not in the estimate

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

## Tests of the version-1 package (eventeo, 2026-12-20; container image `localhost/anvil2-rhel8:test`)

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
