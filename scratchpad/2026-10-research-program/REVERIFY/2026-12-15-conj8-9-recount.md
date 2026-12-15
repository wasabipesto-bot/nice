# Independent recount of conjectures 8 and 9: interim record (incomplete)

Recorded by the director 2026-12-15 05:21 UTC from the verifier's returned text: the verifier (one Opus agent, alone; code
written from the pinned Lean definitions without reading this program's counting code; 2026-12-15, 1.78 core-hours
on eventeo) ran out of room before writing its report. Its code and raw logs are in `c89/` (`compare.py` there
prints the full comparison). **No disagreement with any published number was found. The recount is not complete:**
see "What is not done" below; a continuation is running.

## Conjecture 8 (1/2 ≤ m(m − 1)·Q₀/(4·Q₁) ≤ 2 at bases 24, 26, 30)

- Record: true, with ratios 0.971, 0.972 and 0.895.
- The verifier's code reproduces the published Q_j at bases 12 to 20.
- Recounted in full, base 24: 60, 2,040, 12,198, 19,780, 9,455, 1,150, 23; equal level by level, root lists equal.
- Recounted in full, base 26: 91, 3,651, 25,944, 53,086, 35,740, 7,370, 350; equal level by level, root lists equal.
- Base 30: 30 random chunks (1 % of the candidates); every chunk equal at every level.
- All 51,686 listed base-30 roots are correct, so Q₁ ≥ 50,820.
- The conclusion follows from the counts: falsifying it at base 30 would need more than 40 % of the level-1 roots to
  have been missed.

## Conjecture 9 (S within 0.9 to 1.1 of 2,338.16)

- Record: true, S = 2,349. The verifier's N, β and E₃ agree to the last digit.
- All 2,349 listed hits are correct, so the lower bound (S ≥ 2,105) is proved independently.
- The upper bound holds unless 223 or more hits were missed (9.5 % or more). **This is supported by samples, not
  proved by this recount:** base 27 (15 chunks), base 28 (2 of 50 chunks), base 30 (none). Every sampled chunk
  matched.

## What is not done

- Conjecture 9: the base-28 and base-30 cube samples are mostly not run (and base 29 is not mentioned in the
  returned text); a full independent recount of S would be needed to make the upper bound independent of this
  program's own count.
- Conjecture 8, base 30: 1 % of the candidates recounted.
