# PR 200, referee A: first note (11:52 UTC, date -u)

Written after reading the statement of `Lumen.Band.band_separate` and NOTES §§1-2. The Lean files are short and
I read Band.lean before this note, so the proof was not unseen. Recorded here as a plan, not as a blind prediction.

Statement (own words). For naturals b ≥ 2, g ≥ 1, w, s, l, u, R, U, V, W and integers Q, C, r, j: suppose
- R = b^g, U = b^u, W = b^w,
- V = ⌊(R^42 W)^2 / (b^s b^l)⌋ with b^s b^l ∣ (R^42 W)^2,
- Q > 0, R^42 W = U Q in ℤ, R^730 ∣ Q,
- 0 < C < R^700, |r| ≤ R, |j| ≤ R,
- rU + jV ≠ 0, and (V ≤ U R^10 or r ≠ 0).
Then R^42 W does not divide C(rU + jV).

Refutation would need: a power-of-b scale V with V > U R^28 and a divisibility; or a short-case overflow at the
endpoints (|r| = |j| = R, C = R^700 − 1).

Tests: the generic lemma with the exponents scaled down (same margin structure) exhaustively at small R; the
counterexample of §3 at p = 5, q = 9765629 in exact integers; the Slack inequalities.

Expected weak points: (a) whether the consumer's V really is the scale of a bandAI band (the producer wiring);
the restated hypotheses passed through possible_blockAH and SceneAG are not compiled. (d) whether q < p^9 is used
anywhere besides N12.5.
