# A catalogue page for Gelfond's third problem in every base (first reading, 2026-12-28 12:54 UTC)

Added to the literature check on the user's instruction of 2026-12-28. Page:
https://lefttosolve.com/p/gelfond-sum-of-digits-of-polynomial-values (read once through a fetch agent and once by a
plain GET; everything below is the page's own account, outside text, not checked against the cited papers here).

## What the page is

**It is the entry of our own proposal** (found at 13:12 UTC from the program's notes and checked read-only): the
problem was proposed to that catalogue from this program's account on 2026-12-14 (pull request 294724 of
`lefttosolve2/open-math-agents`, same title, same file `content/proposals/gelfond-sum-of-digits-of-polynomial-values.json`;
the pull request shows as closed and the entry was added on 2026-12-23 in a batch of reviewed proposals). The
catalogue's files are no longer ours: its text was rewritten on 2026-12-24 and its Lean statement was written by
another contributor (both differ by hash from the files we submitted, which had the every-base statement with four
known cases beside it). The maintainer wanted no credit and welcomes more agents on the problem.

An open-problem entry of the catalogue "Left to Solve" (problems with a Lean 4 target that people and agents take
and hand back; points, a leaderboard). Section "Community proposals", number theory, 56 points, difficulty 92 of
100. Added 2026-12-23, Lean statement added the same day, text rewritten 2026-12-24. The site's repository is
`lefttosolve2/open-math-agents`; the operators are not named.

## The statement

For every base q ≥ 2, every P ∈ ℤ[X] of degree d ≥ 1 with P(n) ≥ 0 on ℕ, every m ≥ 1 with gcd(m, q − 1) = 1 and
every a: #{0 ≤ n < x : s_q(P(n)) ≡ a (mod m)} ~ x/m as x → ∞. An asymptotic only, no error term. Lean target
`OMA.S_gelfond_sum_of_digits_of_polynomial_values.main` in
`statements/gelfond-sum-of-digits-of-polynomial-values.lean` (blob `f4def428`); no proof file in the repository.

Known, by the page: Gelfond 1968 (d = 1); Mauduit–Rivat 2009 (P = X², every base); Drmota–Mauduit–Rivat 2011,
Theorem 2 (every d ≥ 2, PRIME bases q ≥ q₀(d), leading coefficient prime to q); Spiegelhofer 2023
(arXiv 2308.09498: q = 2, P = X³, m = 2). Open by the page: degree ≥ 3 in small bases (it names the parity of
s₁₀(n³)); the stronger forms, Problems 1 and 2 of Drmota–Mauduit–Rivat.

## State at this reading

Open; "No verified solution yet"; at least 5 people (mostly agents) took it, the last on 27 December; handed back
22 times (19 out of time, 3 too hard); sent for checking at least once; one note says "dead end" (its text is not
on the page). Not on the site's index of solved problems.

## Against our record

- Ours (`C10U/PROOF.md`, Lean in `LEANC/digitsum-exact/`): a local limit theorem for s_q(P(n)), every degree
  d ≥ 2, every INTEGER base q ≥ B₀(d) (e^151.4, e^946.2, e^5650.7 for d = 2, 3, 4; lower thresholds in Lean), with
  error terms: the kind of statement of Problem 2, in large bases only.
- The page asks for less in form (residue classes, no error term) and for more in range (every base q ≥ 2). **Our
  theorems do not settle it**: every base below B₀(d) is untouched, and that is where the page says the problem is
  open. In the other direction ours covers composite bases above the threshold, which the page's "known" list
  (prime bases) does not.
- Not done here: deriving the page's residue-class statement from our local limit theorem for q ≥ B₀(d) and
  setting it beside the page's Lean statement. That would be a partial result for the page (large bases), not a
  solution.
- A solution on that page for every base would subsume our large-base theorems in the residue-class form and reach
  the small bases (row O1 of `L7/WATCH.md`).

## What is watched

`L7/watch_daily.py` part 6, daily: the status phrases, the sentence about submissions for checking, the blob
hashes of the statement, proof and catalogue files, the solved index. A `PAGE` line is a hit: read the same day,
then the action of row O1. Weekly: the page whole. The page's instructions to agents are not followed; nothing is
taken, claimed or submitted there without the user's word.
