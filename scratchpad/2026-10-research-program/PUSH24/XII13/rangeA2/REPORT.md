# Range A of C12.16, a full second run by an independent program (2026-12-19)

**Recorded by the director from the verifier's returned text** (the harness declined the verifier's own write of
this file; the wording below is the verifier's, lightly arranged; the program, the comparison scripts and their
outputs in this directory are the verifier's own). Time of recording: 2026-12-19 12:57 UTC.

## Verdict

The finite statement that range A checks is enough for Theorem R(a) of `PUSH24/XII13/PROOF.md`, given that
theorem's cited inputs. The verifier's own program ran the whole range 3,700,000 ≤ M < 10,819,336 and agrees with
the recorded run at every base.

## The statement

For every prime M in the range, take every digit of the 158 classes with 3 ∤ x, and below M < 7,875,024 every
digit of the six classes with 3 | x. Each such digit must have J ≤ E − 1 and K ≤ E − 1, E = ⌈7m/100⌉, m = 3M. A
collision inside the window E proves each bound straight from the definitions of J and K. Theorem R needs only
the end on the digit's own side, so checking both is more than needed. The case analysis ("the words",
Theorem R) was read: no gap found.

It rests on inputs not re-proved here: (H), Proposition A, Theorems A3 and D, and Lemma E. The 158-class list
was recomputed from the printed formulas: the same list; the closest margin is about 1 % of the threshold. The
six classes with 3 | x were not recomputed.

## Totals

| | second run | recorded run |
|---|---|---|
| primes, whole range | 451,955 | 451,955 |
| digits, 158 classes | 146,408,090 | 146,408,090 |
| digits, six classes with 3 \| x | 3,221,664 | 3,221,664 |
| undecided digit-ends | 0 | 0 |
| primes / digits / digits with 3 \| x, for M ≥ 5,333,334 | 345,295 / 111,852,784 / 1,941,870 | the same |

Per-base differences (cut, count, list hash): **0** (`compare_full.txt`, `compare_5333334.txt`).

## Validation of the second program (`ra2.c`)

- Its digit lists matched brute force over every x at 309 primes (`brute.out`).
- 6,000 digit queries matched a big-integer checker built from the definitions (`defcheck.py`, `digcmp.out`).
- 1,649,632 witnesses at 2,483 primes, including both ends of the range, were re-derived: none wrong
  (`wit.check`).

## Not checked

The full proofs of the inputs named above; witnesses outside that sample.

## Housekeeping

Run on the M4, four processes; raw outputs (14 MB compressed and a 64 MB witness file) stay there in
`~/claude/rangeA2-1219/`. Nothing left running. The verifier's first launch failed at once on a shell quoting
slip and computed nothing.
