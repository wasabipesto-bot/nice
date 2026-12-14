# XII-6 Anvil package: limit, tests, estimate (2026-12-14, 13:02–13:27 UTC)

Package: `anvil-c12.tar.gz` (26 KB, sha256 in `anvil-c12.tar.gz.sha256`, built by `make_package.sh`). The submitter
reads `README.md`. Our side uses `merge.py RUNDIR T1|T2`. Tests are in `test/`.

## B_max = 16,000,000, and why

**The binding limit is the program's own range check.** `main` refuses `run`/`brute` with `HI > 16000001`
(bridge.c:600), so the largest base it decides is b = 16,000,000 (≡ 0 mod 5, so it is run). The check sits below
every integer-width limit in the source. For b ≤ 1.6·10⁷ we have m < 2²⁴, m² < 2⁴⁸ and m³ < 2⁷². Each width
assumption holds:

- **Fast division by m** (`divm`/`modm`). With Mm = ⌊2^S/m⌋ + 1 and S = 63 + ⌊log₂ m⌋, the error
  e = Mm·m − 2^S lies in (0, m]. The quotient is exact when x·e < 2^S, which holds for x < 2⁶². Mm ≤ 2⁶³ + 1 fits in
  u64. Every argument is < 2⁴⁸:
  - x², acc·x and run·It[x] (tables);
  - diff·inv (sieve);
  - (k+1)·s and (j−1)·s (< L·m < 2⁴⁶);
  - m² − β·b + m − 1;
  - (x² mod m)·x;
  - b(b−1)/2.
- **Products in u64.** x·x, β·b and s·b are < 2⁴⁸. The phase sums be + d.be are < 2⁴⁹.
- **Products in u128.**
  - Phases: `ph_digit` computes al·m² + b·be < 2⁷³. `prog_set` computes X·w with X = x³ < 2⁷² and w < 2m² < 2⁴⁹,
    so the product is < 2¹²¹. G and H likewise stay < 2¹²¹.
  - `J_exact`: x³·C(j+2,2) with j + 2 ≤ L + 1 < 2²², so the product is < 2⁷²·2⁴³ = 2¹¹⁵.
  - `K_exact`: r₃·b < 2⁹⁶.
- **Exact word check** (`power_digits`, signed i128). The coefficients of (mn)³ have absolute sum
  ≤ (|a| + |a−c| + |c|)³ ≤ (3m)³ < 2⁷⁷. W_t = Σ cᵢ·C(t − eᵢ + 2, 2) with t < 3L + 4 < 2²⁴, so C < 2⁴⁶, |W| < 2¹²³,
  and |carry| ≤ |W|/(b − 1) + 1. Everything is < 2¹²⁷. The source comment gives < 2¹²² with a finer constant.
- **32-bit paths.** `xgcd32` needs m < 2³². The `int` digit buffer needs b < 2³¹.

Without the check, the first width to fail would be the word check (the crude bound above allows b up to ≈ 3·10⁷),
then `prog_set` (2m⁵ < 2¹²⁸ allows m up to ≈ 4.4·10⁷). So the guard leaves at least a factor of 2 of margin, and
the unmodified program is correct up to it.

**Tests at the limit (eventeo).**
- `run 15999999 16000001` gives two complete bases, `bad=0`, exit 0.
- `run 16000001 16000002` and `run 15999999 16000002` are refused, exit 2.
- `digtest` (closed-form digits against definitional digits, 300 digits × 400 positions × both ends × square/cube)
  at b = 15,999,999 and 16,000,000: 0 mismatches in 960,000 values. The NOTES digtest at 2²⁵ was already clean.
- The calibration job repeats the run/refusal pair on the cluster.

## Bases

- T1 = (10⁶, 8·10⁶]: **5,600,000** bases, Σb = 2.520·10¹³.
- T2 = (10⁶, 1.6·10⁷]: **12,000,000** bases, Σb = 1.020·10¹⁴.
- Skipped: b ≡ 1 (mod 5), with the same rule as the program.

The blocks come from a rule in `blocks.py`: 5,040 + 15,360 = 20,400 blocks, Σb = 5·10⁹ each, T1 is a prefix. The
rule's output is checked against `CHECKSUMS` (sha256 of `blocks.txt` and of both expanded base lists).
`merge.py` checks the S-line sequence against its own enumeration.

Memory per process: VmHWM 71.7 MB at 8·10⁶ and 142 MB at 1.6·10⁷.

## Estimate (labelled; the calibration job replaces it)

**CPU cost on eventeo.** 16 random bases, 2 per stratum, `bridge time`, load ≈ 7.5 on 6 cores
(`test/cpu_k_eventeo.txt`): mean **k = 6.6·10⁻⁷ CPU-s per unit b**, range 5.4–8.3·10⁻⁷. This agrees with XII9's
6.0·10⁻⁷. Wall time under the 2-process calibration logic was 7.0–11.8·10⁻⁷.

**Assumption.** An EPYC 7763 core in a fully loaded node is 2.6× an eventeo FX-6300 core, i.e. 1.15× ivory's EPYC
Rome core, which ran 2.9·10⁻⁷ with three concurrent processes (`../NOTES.md`). That gives k ≈ 2.5·10⁻⁷ s, plus
3 % for start, tail and resubmissions.

**T1 ≈ 1,800 units (1,300–2,400 for ±30 % on the ratio); T2 ≈ 7,300 units (5,100–9,500).** About 14 and 57
node-hours. At that speed a block takes about 21 minutes.

**Output.** About 131 raw bytes per base (calibration samples and the 10⁶ run) and about 20 B/base gzipped in
contiguous blocks (10⁶ run). T1 is ≈ 0.75 GB raw / ≈ 120 MB gz; T2 is ≈ 1.6 GB / ≈ 260 MB. The return tarball adds
logs: ≈ 130 / 270 MB.

## What the calibration job prints (`calib-JOBID.txt`; eventeo example in `test/calib-eventeo-2proc-final.txt`)

- Host, CPU, compiler, python, bash, loaded modules.
- Whether the bridge.c sha256 matches, and the build.
- `VALIDATION PASSED` or `FAILED` for the 21 reference bases, compared byte for byte: 12 + 6 from runprime plus the 3
  composite bases with E/P/W lines from the 10⁶ run.
- `LIMIT OK`.
- Peak memory and CPU at 8·10⁶ and 1.6·10⁷.
- The full-node phase: 128 processes × 32 bases (8 strata × 4).
- Per stratum: k (wall-s per unit b under full load) with its s.e.
- `ESTIMATE T1` and `ESTIMATE T2`: units ± sampling error, node-hours, recommended `sbatch --array=1-N --time=…`
  line, and output size.

## Tests on eventeo (no SLURM; ≤ 2 bridge processes at a time, `nice -n 10`, `timeout`)

1. **Calibration logic, 2 processes × 8 bases** (from the unpacked tarball): validation passed (21 bases
   byte-identical), limit OK, estimate printed, 2.5 min.
2. **Miniature run** (`C12_TEST=1`: 40 bases in (10⁶, 1,000,050], 8 blocks, T1 = the first 4; `test/test_mini.sh`,
   log `test/test_mini_final.log`):
   - Two "nodes" A and B, one worker each, ran on the same `run/`.
   - A fake stale claim (dead job, no heartbeat) on block 6 was reclaimed.
   - A's worker was killed by its recorded PID while it held block 1. The claim was released, and A was restarted
     as A2.
   - All 8 blocks were done exactly once, with no leftover claims, temporaries or heartbeats.
   - `merge.py` T1 and T2: VERIFIED.
   - `merge.py` returned FAILED on each corrupted copy: a changed checksum digit, a missing block (VERIFIED with
     `partial`), an inserted error line, and a duplicated base.
3. **Time limit** (`test/timelimit_test.log`): SIGTERM to the whole process group, as SLURM sends at the time limit,
   while two blocks were running.
   - Both claims were released and the temporaries and heartbeat removed; no process was left.
   - A resubmission finished the run, and the merge was VERIFIED.

Not testable here: SLURM itself (`sbatch` headers, array tasks, `SLURM_SUBMIT_DIR`) and a shared cluster filesystem.
The claims use only `mkdir` and `rename`, which are atomic on GPFS/Lustre. A rare race on reclaiming a stale claim
can at worst make two jobs compute the same block. The results are identical, temporary names are unique, and the
final rename is atomic.

## Version 2 (2026-12-14, 22:31–22:46 UTC): Python 3.6 repair after the first submission failed

**Failure.** Run job 22731271 died at once on every node with `AttributeError: module 'math' has no attribute
'isqrt'` (blocks.py:46). The cluster has Python 3.6.8, bash 4.4.20 and gcc 11.2. Version 1 was tested only with
Python 3.13 and bash 5.2. The calibration does not call `blocks.py`, so it passed. Nothing was computed there.

**Audit.** All cluster-side files plus `merge.py` were checked, including the Python heredocs in `calib.sh` and
`runjob.sh`. The Python check was an AST walk for post-3.6 constructs and attributes (`test/audit36.py`, run under
3.13 and 3.6.8), followed by a manual check that every standard-library call listed existed in 3.6. The shell check
was a grep for bash 5 features and for tool options. **One incompatibility: blocks.py:46 `math.isqrt` (3.8).**
Everything else was cleared:
- Python: `math.gcd` (3.5), `os.replace` (3.3), `datetime.timezone` (3.2), `gzip.compress` (3.2),
  `os.uname().nodename` (3.3), digit-group underscores (3.6), `-I` (3.4); no f-strings, walrus or annotations.
- Text: all sources and references are ASCII, so Python 3.6's ASCII text I/O under a C locale is safe.
- bash: `wait -n` (4.3), `mapfile` (4.0); the empty `"${PIDS[@]}"` under `set -u` is fine from 4.4.
- Tools: `date +%s%N` / `+%FT%TZ`, `sha256sum -c --quiet`, `find -mmin`, `gzip -n`, `free -g`, `nproc`,
  `lscpu` and `hostname` are all in RHEL 8 (coreutils 8.30, findutils 4.6, procps-ng 3.3.15, util-linux 2.32).
  No `flock`, `mktemp` or `stat` is used.

**Fix.**
- `blocks.py` has its own `isqrt`: integer Newton's method started from 2^ceil(bits/2) ≥ √n, with the assert
  x² ≤ n < (x+1)². It agrees with `math.isqrt` on 160,012 test values, including k²−1, k² and k²+1.
- Version marker: `PKGVER=2` in `blocks.py` (`blocks.py version`), `runjob.sh` and `worker.sh`.
  - `runjob.sh` prints "package version 2", Python and bash on its first line. It stops with `MIXED PACKAGE` when
    the versions differ (a version-1 `blocks.py` has no `version` command, so it counts as a mismatch).
  - `calib.sh` and each worker log also print the version.
- Changed files: `blocks.py`, `runjob.sh`, `worker.sh`, `calib.sh` (header line only) and `README.md`
  (a "Version 2" section and the version requirements). `bridge.c`, `CHECKSUMS` and the estimate code are unchanged,
  so **the calibration does not need to be rerun**.
- Version-1 copies are in `test/v1/`.

**Test** (eventeo, rootless podman 5.4, `test/test_v2_container.sh`, logs in `test/v2-container-*.log`).
- Image `localhost/anvil2-rhel8:test`: `rockylinux:8` (8.10) plus python36 3.6.8-39, bash 4.4.20-5,
  coreutils-single 8.30-15, gzip 1.9, gawk 4.2.1, sed 4.5, findutils 4.6.0, util-linux 2.32.1, procps-ng 3.3.15
  and diffutils 3.6. gcc-toolset-11 gcc 11.2.1 is first on PATH, as a module would put it. The locale is C.
- The package is mounted read-only. The tarball is unpacked into a writable `/work` (`~/research/anvilpkg2/work`).
  At most 2 bridge processes ran at a time, at nice 10.
- **(a)** `calib.sh 2 1` gave `VALIDATION PASSED` (21 bases), `LIMIT OK` and the estimate printed
  (`test/v2-calib-container-2proc.txt`).
- **(b)** `runjob.sh` ran as `run.sbatch` calls it, with `SLURM_JOB_ID`, `SLURM_ARRAY_JOB_ID`, `SLURM_ARRAY_TASK_ID`
  and `SLURM_SUBMIT_DIR` set by hand, on `C12_TEST=1` (40 bases, 8 blocks):
  - Jobs 7001_1 and 7001_2 shared `run/`. A stale claim was reclaimed. 7001_1's worker was killed by its PID in
    `logs/7001_1/pids`; the claim was released, and the job was restarted as 7002_1.
  - Each block was done exactly once, with no leftovers. `progress.py` T1/T2 printed "all done", and `merge.py` T1
    and T2 printed VERIFIED. The merge printed FAILED on a changed checksum, a missing block and a duplicated base,
    and VERIFIED(partial) on the missing block with `partial`.
  - Time limit: a 2-worker job 7003_1 got SIGTERM to its process group while 2 blocks ran. It exited 143 with both
    claims released, no tmp, heartbeat or process left. The resubmission 7004_1 finished, merge VERIFIED, and its
    blocks were identical to the first run's.
  - All 8 block files are byte-identical to version 1's on the host (gcc 14.2, Python 3.13).
- **(c)** `blocks.py make` for the full tiers under 3.6.8 took 11 s. The `CHECKSUMS` check passed. `blocks.py sums`
  is byte-identical to `CHECKSUMS`, and blocks.txt has sha256 398cef3f…, 20,400 blocks.
- **(d)** `worker.sh` ran on one-base blocks:
  - 1,000,004 is byte-identical to `ref/val_ref.txt`.
  - 16,000,000 is byte-identical to version 1's eventeo output (`test/ref16000000.out`).
- The final tarball differs from the tested one only in `README.md` (checked file by file).

**Not tested:** SLURM itself, a shared cluster filesystem, and the cluster's own gcc 11.2 module and Python build.
The Rocky packages stand in for them.
