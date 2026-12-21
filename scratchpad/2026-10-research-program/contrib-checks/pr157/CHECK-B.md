# PR 157 (`contrib/lumen/generated-lean/`, issue 154): referee B, the accepted-key list `passed.txt`

Working copy `40490d0`. My part: `passed.txt` only (the key list of PR 144, `shift-progressions`). Own files:
`contrib-checks/pr157/B/` (`FIRST.md`, `parse_count.py`, `mycover.c`, `sample_and_witness.py`, outputs). Computation
on the M4 in `~/claude/contrib-check-pr157-b/`, `nice -n 19`, one process at a time; the parse and recount (a few
seconds) on ivory under `TOOLS/IVORY-RULES.md`. The contributed `pilot.cpp` and `verify.sh` were not run.

## Verdict

**The list is what it claims to be: CONFIRMED.** 45,382 lines, all well formed, 45,382 distinct keys, every one a key of
the ordinary enumeration; they cover exactly 46,105,184 rows and 2,617,788,768 bits; **every key is accepted, in both
directions, by two independent exact covering tests**: PR 144 referee B's `cover.c` (re-run here, plus its
stored output) and a decision procedure of my own with a different algorithm (run on all 45,382 keys: 45,382 accepted). The list is a
strict subset of PR 144 referee B's 45,526 accepted keys; the difference is 144 keys (126,096 rows, 6,838,512 bits),
which the exact test accepts and the greedy one did not. **No exceptions.**

**Recordable.** The accepted-key list of PR 144 is now in the repository
(`contrib/lumen/generated-lean/passed.txt`, SHA-256 `3b5aa21f…c3567`): 45,382 distinct keys, 46,105,184 old rows,
2,617,788,768 bits, each key accepted for both directions by our own exact covering decision (two implementations).
The qualification "the accepted-key list is not in the repository" can be dropped for C12.82/C12.83/C12.85 as far as
the key list goes. What it does not change: the covering is a written + computed argument (no Lean for errors, arcs,
bands or the enumeration); the 12,089 failing keys, the 8 rows at h = 1, |Z| = 2, the enlarged caps and m ≥ 10⁹ are
outside it, as before.

## 1. Parse and form (`parse_count.py`, output `B/parse_count.out`)

- 45,382 lines, ASCII, five decimal fields separated by single spaces, final newline; 0 malformed.
- For every line: z ∈ {1, 2}; 10 ≤ h ≤ 100 at z = 1, 2 ≤ h ≤ 64 at z = 2; 0 ≤ A, B < h; g | h. 0 duplicates.
- Sorted numerically by (h, z, A, B, g). The smallest h present is 19 (z = 2) and 20 (z = 1); all 589 keys with
  h < 19 fail in PR 144 referee B's cover too (consistent with the notes' remark that large g/h kills the pair test).
- Every contributed key occurs in my enumeration of the ordinary keys (0 absent).

## 2. Rows and bits

My own recount from the accounting rule of the notes (positive Z; a a unit mod h; t = N mod h with x = Z + a·t a unit
mod h; h lifts at z = 1, 2h at z = 2 with h odd, 4h at z = 2 with h even and t odd, 0 otherwise; × 4 for signs and
ends; skip when h | x + Z; h/gcd(x + Z, h) bits per row; key (h, z, ψ + Ge, −a²(2x + Z)(x²)⁻¹ + Ga, gcd(e, h)) mod h):

| | keys | rows | bits | claim |
|---|---:|---:|---:|---|
| contributed keys | 45,382 | 46,105,184 | 2,617,788,768 | equal |
| complement in the enumeration | 12,089 | 12,452,720 | 683,246,160 | equal |
| all keyed rows (+ 1,092,528 skipped + 8 at h = 1) | 57,471 | 59,650,440 total | 3,301,034,936 total | equal |

Per key (rows and bits), my recount equals PR 144 referee B's enumeration `pr144/B/out/keyw.txt` (which enumerates
both signs of Z and the lifts directly, no reflection argument) on all 57,471 keys: 0 differences.

## 3. Covering, every key

(a) **PR 144 referee B's `cover.c`** (our program; SHA-256 `35f9952d…b2d10d`, identical to `pr144/B/cover.c`),
compiled `cc -O2` on the M4 and run on all of `passed.txt` (75 s, 3,347,051 band attempts): **45,382 / 45,382
accepted for both directions; 0 exceptions.** Its output equals the stored `pr144/B/out/cov_all2.txt` line for line
on these keys (P+, P−, attempt count). In the stored output, 45,526 keys are accepted; the contributed list is a subset
(0 contributed keys outside), and 144 accepted keys are not contributed (`B/cov_only.txt`).

(b) **My own decision procedure, `mycover.c`**, written from the definition (notes "Covering test", `pr144/CHECK-B.md`
§1), not from `cover.c` or `pilot.cpp`. Differences of method: (i) it tests only the finest leaves of the partition
(T = 128, lo = 0…127 with the vacuous cut (lo+1)·125 ≤ 2T, start pieces from the depth-3 bisection of [2, h/g + 1]),
which is equivalent to the coarse-to-fine recursion because the arcs are monotone (a finer band or start piece raises
l and lowers u′, E, F, H, K, so the good arc grows, the bad arc shrinks and fewer terms are dropped); (ii) it sweeps q
over the sorted good-arc endpoints with add/remove events and intersects the active closed bad arcs explicitly as
lists of closed intervals (an arc through 0 split into two, containing both coordinates 0 and Q), instead of testing
arc starts. For each failed direction it prints a witness (q, p); `sample_and_witness.py check` re-verifies each
witness with exact fractions from the unscaled definition.

- Sample (seed 20261221): **200 random contributed keys: 200 accepted for both directions.** Controls in the same
  run: the 20 contributed keys with the most band attempts: 20 accepted; 20 keys accepted by `cover.c` but not
  contributed: 20 accepted; 20 keys rejected by `cover.c`: all rejected, with the same failing direction(s) as
  `cover.c` in every case (0 per-direction disagreements over the 260 keys); 27 witnesses, all 27 verified uncovered
  in exact arithmetic.
- **All 45,382 contributed keys** (three foreground chunks on the M4, about 17 minutes in all, 17:56–18:13 UTC by
  `date -u` in the same calls): **45,382 accepted for both directions, 0 witnesses, 0 exceptions** (`B/myall.out`,
  lines in the order of `passed.txt`).

## 4. Not checked

The mathematics of the covering (reduction, arcs, error bounds): checked in PR 144 (`pr144/CHECK-A.md`, `CHECK-B.md`)
and not re-derived here, except that my program re-implements the arc definition. That the list is the output of
`pilot.cpp` (not run, by the rules); its greedy pair selection is irrelevant to soundness since every key passes the
exact test. The generated Lean files and the manifest (referee A). No Lean compiled (none in this batch).

## 5. Rule breaches of my own

One: my first full-list run of `mycover` was started over ssh with the default 120-second tool limit, so the harness
moved that call to the background and wrote its (few lines of) ssh output under `/tmp` on ivory. The computation
itself ran on the M4 (PID 15417, recorded), writing only in `~/claude/contrib-check-pr157-b/`. Later chunks ran in the
foreground with a 10-minute limit. Nothing else.
