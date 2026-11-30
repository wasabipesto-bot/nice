# REP.2, the modeller: freeze the odds model's predictions for two never-counted length classes (brief, 2026-11-30 05:50 UTC)

You are a careful statistician-programmer. Work alone (do not start subagents), on ivory (this machine), CPU only,
under `nice -n 19`. **Hard stop 09:30 UTC**; hand back earlier if done. Paths are under
`~/projects/nice/scratchpad/2026-10-research-program/` unless they start with `~`.

**You must not read anything under `REP/count/`** (another person is counting the real numbers there, blind to you),
and you must not enumerate the distinct-digit counts of real n in the two new classes yourself. Your predictions are
frozen before anyone compares.

## Background

A number n is "nice" in base b if the base-b digits of n² followed by those of n³ use every digit exactly once (b
digits in all). For the n whose n²‖n³ has exactly b digits, bases 12–50 were counted exhaustively: K = number of
distinct digits, d = b − K. A model predicts those counts: read `L8/RESULTS.md` (method and tables) and `L8/models.py`
(the code). The model is: the three lowest digits of each power exact (enumeration of n mod b³) × the digit-sum class
(n² + n³ mod b − 1; an exact dynamic programme over strings conditioned on their digit sum, averaged over n mod b − 1)
× the top digit of each power taken from the real numbers; every other digit independent and uniform. It fits 3 to 6
missing digits within 0.2–0.6 %, but at two missing digits it predicts 582 where 512 were found (0.88 [0.81–0.96]).
`EXPERIMENTS.md` entries REP.0 and REP.1 and `ADVISOR/2026-11-30-fresh-eyes.md` say what has been ruled out.

**The held-out test.** The n whose n²‖n³ has **b − 1** digits, and those for which it has **b + 1** digits, have never
been counted. The same model applies to them. A cell is (u, v) = (missing symbols, excess copies): a string of T
digits with K distinct symbols has u = b − K and v = T − K. Length b − 1 has cells (1, 0), (2, 1), (3, 2), (4, 3), …;
length b + 1 has (0, 1), (1, 2), (2, 3), (3, 4), …. The original anomaly is the cell (2, 2) at length b.

## Your job

1. **Generalise the model to a length class T** (T = b − 1, b, b + 1), bases 12–36. The ranges: the n with
   len(n²) + len(n³) = T in base b (`REP/exposure.py`, `length_range`, gives them; some bases have no n for a class).
   Low three digits: exact enumeration of n mod b³ over the real range (as `models.py` does: for ranges that span
   few periods take the actual n). Digit sum: the exact programme for strings of length T (there is no pandigital
   target at T ≠ b; condition on the real residue n² + n³ mod b − 1 all the same). Leading digit of each power: from
   the real numbers (every n when the range has at most 2·10⁶, otherwise 10⁶ uniform samples with a recorded
   seed); you may look at the leading and the three lowest digits of real n, nothing else of them.
   Decide and write down, before computing, how the factors combine at T ≠ b (the earlier work multiplied them).
2. **Check it on the class that is known.** Run the generalised code at T = b and reproduce the earlier expected
   counts at d = 2, 3, 4 pooled over bases 12–36 and per base (`L8/data/models.csv`: `E_M2_1 × DS` is the headline
   model, `E_M1_3 × DS` the one without the leading digit) to within 1 %. If you cannot, say why and stop.
3. **Freeze the predictions.** Write `REP/model/predictions.csv` with columns
   `base,T,K,u,v,N,E_lead,E_nolead` for T = b − 1 and b + 1, every K with E ≥ 0.01, bases 12–36 (N = the count of n in
   the class), and `REP/model/FROZEN.txt` with the UTC time and the file's sha256. After that the file does not change.
4. **Declare the test in `REP/model/TEST.md` before you hand back** (I will apply it; do not look at counts):
   primary cells (3, 2) at length b − 1 and (2, 3) at length b + 1, pooled over bases 12–36; the pooled expected
   counts and the Poisson standard error of the ratio in each; what observed ratios would mean "the deficit follows
   two missing symbols" (0.88 at (2, 3)), "it follows two excess copies" (0.88 at (3, 2)), "both", "neither"; the
   model's own error to allow for (use the T = b class: how far is the model from the counts at the cells with at
   least 1,000 events?); and the secondary cells you would report.
5. **A p-value for the original anomaly that respects how it was found** (`REP/model/POSTHOC.md`): the bin d = 2 was
   singled out after looking at d = 1…6 pooled and at four base groups and the live/dead split (`L8/RESULTS.md`
   lists what was inspected). State your statistic first (it must allow for the model's known 0.2–0.6 % error at
   well-populated bins, or those bins dominate), then simulate under the model (Poisson counts around the expected
   values, with that allowance) and report how often the most extreme inspected bin is at least as extreme as
   0.88 at 582 expected. Seed recorded.

## Rules

- Python only (`uv run --no-project --with numpy python3 …` gives numpy; nothing is installed system-wide). Scripts
  and outputs under `REP/model/`. Do not change anything under `L8/` or elsewhere.
- No network, no other machine, no GPU. Never contact the project's API.
- If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 09:30 UTC)

`REP/model/NOTES.md` (what you built, how the factors combine and why, the check of item 2 with numbers, anything
that surprised you), `predictions.csv`, `FROZEN.txt`, `TEST.md`, `POSTHOC.md`. A final report to me of at most 12 lines.
