# The thresholds of Theorems A1, A3 and B of C12.16, recomputed in rigorous interval arithmetic (2026-12-19)

**Recorded by the director from the verifier's returned text** (the harness had declined the verifier's writes
of its two earlier report files, so it returned this one as text; the wording below is the verifier's, lightly
arranged; the programs and outputs in this directory are the verifier's own). Time of recording: 2026-12-19
13:26 UTC.

## Verdict

Everything is on the safe side. Every threshold was recomputed in rigorous interval arithmetic, and each
recorded threshold is exactly the least integer at which its inequality holds. No decision changes for any
prime; nothing needed to be re-run.

## What the 10⁻⁹ margins are

Each threshold was found by bisection as the least integer where the inequality holds. At that integer the
inequality can only just hold, because one unit of M changes it by about 10⁻⁸ to 10⁻⁷ relative. So the small
excess is how a least integer looks, not a sign of fragility. Double-precision error is around 10⁻¹⁵, and the
intervals here are narrower than 10⁻⁴⁵ (sixteen printed digits are identical at each end), so no decision is
close.

- Rounding with slack: none occurs.
- "Threshold exceeds M": thresholds are exact integers and the comparison is exact, so no prime can flip.
- Class lists: no candidate class sits within the error, so none can be gained or lost.

## Method

Python decimal at 50 digits: every operation rounded outward by one unit, π enclosed, sine by a Taylor series
with an explicit remainder, all inputs exact rationals (`rig.py`, `run.py`). The formulas are those of
`PUSH24/XII13/lib13.py`, which implements `PROOF.md` §§3, 5–7.

## Results

Each inequality holds at its recorded threshold and fails just below it, except (3; 4), where the threshold is
M_I itself.

| threshold | value | excess at the threshold |
|---|---|---|
| A3, six classes at bar 7/100: (2;1), (2;3), (2;5), (3;1), (3;2), (3;4) | 7,875,024; 7,209,225; 5,461,959; 7,093,566; 3,511,365; 4,920,412 | 3.97e-8; 2.60e-9; 4.89e-8; 6.85e-8; 1.09e-7; 4.5e-3 |
| A3, (1;2)–(1;6) at bar 13/100 | the recorded values | ≥ 7e-8 |
| A1, τ = 1, 2, 4, 5, 7, 8, 10 | 13,462,067; 15,909,335; 23,376,453; 28,974,204; 37,509,678; 40,438,505; 44,184,955 | 1.47e-8; 2.75e-8; 1.14e-8; 1.45e-8; 3.25e-9; 9.66e-9; 1.147e-9 |
| B(b), τ = 11 to 22 | all eight recorded values | 4.2e-9 to 3.2e-8 |
| B(a), M_B, all 23 ≤ \|τ\| ≤ 400, plus the tail for \|τ\| > 400 | 10,819,336 | 9.4e-9 at τ = 23 |

The excess is relative: the ratio minus 1 for A3 and A1, and twice the gap below ½ for B.

**Class lists.** Every candidate class is decided strictly. The lists equal the recorded ones: 158 and 12
classes at 3,700,000, 49 and 9 at 7,875,024, 32 and 8 at 44,184,955. The smallest gap is (5; 22) at 3,700,000:
S − threshold = 1.23·10⁻⁴.

**Smallest margin found:** A1, τ = 10, at M = 44,184,955: relative 1.147·10⁻⁹, held rigorously. The boundaries
7,875,024, 10,819,336 and 44,184,955 are all exact least integers.

## Not checked

- That an inequality holding at its threshold holds for every larger M (spot points up to 10¹² only, all of
  which hold).
- The proved constants written into the formulas (for example the Lemma 8 slack 3·10⁻⁵ and the constants 8.005
  and 4.000001), and whether the code matches the lemmas.
- The proofs themselves.

## Housekeeping

Nothing left running. No rule breach reported.
