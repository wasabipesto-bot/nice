# C1: Dan's conjecture 1 at base 32, by count (opened 2026-12-10 05:55 UTC)

**Question.** Conjecture 1 says a pair-balanced near miss of level 1 is completed to level 0 at no less than a
quarter of the fair rate, for large b = 2ᵏ: Q₀ ≥ Q₁/(m(m − 1)), b = 2m. Data so far (`../C8/`): the ratio
m(m − 1)Q₀/(4Q₁) is 0.97, 0.972, 0.895 at bases 24, 26, 30, none of them a power of two; at base 30 the last step
(level 1 → 0) is at 0.93 of the edge model, 2.1 σ low on 866 hits, while every earlier step is on the model.
Is the last step short by a few percent, or was that noise? Base 32 is the first power of two with enough hits
(about 1,400 expected) and about ten times base 30's candidates (3.4 × 10¹⁴).

**Why it is worth the machine time.** It is the one conjecture of the twelve with a clean computation left, and
the last step is the step the search's own odds model takes on trust. A few percent would not change any decision
of the search; a clear deficit at a power of two would be a finding about the problem.

**This is rote work:** an engineer sets it up, the M4 counts for about six days at low priority, a script collects.

**Rules fixed before the count.**
1. The edge model's predictions for base 32 (the version frozen for base 30, unchanged: that is
   `../C8/model/edge_model2.py` with three top digits, the run behind `pred_v3_b30.txt`; I first named
   `edge_model3.py` here, which was written after the base-30 count and is not a frozen model; the engineer
   noticed and froze the right one; corrected 2026-12-10 06:29 UTC) are written to a file with its sha256 and the time BEFORE any base-32 level count exists.
2. The counter is the base-30 counter with the base changed; every change is validated against the exact path
   on windows (every candidate) and against the Python reference at small bases before the run.
3. Verdict on the last step, pooled over bases 30 and 32 (hits H, model prediction E, ratio H/E, σ = 1/√H):
   **deficit** if the pooled ratio is ≤ 1 − 3σ; **no deficit at the level measured** if it is within 2σ of 1;
   otherwise **undecided**, reported with its interval. The ratio m(m − 1)Q₀/(4Q₁) at base 32 is reported
   against Dan's band [1/2, 2] and against his quarter.
4. Stop: any MISMATCH line, any disagreement between the two machines' validation windows, or a rate that puts
   the finish beyond 14 days.
