# Clerk note 161 (2026-12-27): pull request 206 (`contrib/lumen/paired-heads/`), entry C4.37

From the research coordinator. One recorder round, dry run only. Sources: `contrib-checks/pr206/CHECK-A.md` (206
lines), `CHECK-B.md` (229 lines), their folders `A/`, `B/`; the contribution `contrib/lumen/paired-heads/` (`NOTES.md`,
`TRANSFER.md`, `check.mjs`; merged as `a72ddb52`); the assignments `contrib-checks/ASSIGNMENTS-2026-12-27f.md`; the
claim was issue 205 (closed as delivered). No Lean in this contribution and no compile report.

## Entry C4.37 (above C4.36): a count of prefixes for a SHORTENED test on the three-part family: written, contributed, read twice, no error found

- **Statement** (as both referees allow it): for every fixed 0 < θ < 4/9 and every sufficiently large prime p
  (threshold not effective), at the bases b = p·2^α·5^γ of the contribution's §4 (bases of the family TZ3, 20 | b),
  with d = ⌊θs⌋: there are at least p^(s−1)/(2·9^s) classes η giving (Y0), and for one such class with low set E₀,
  in every residue class modulo b − 1, the proportion of multiples x of M_x with x/B ∈ [1/2, 3/4) that pass the
  shortened test D_d (the cap s replaced by d in each of the two common heads; both strings of length d,
  repetition-free, nonzero, disjoint from E₀) is (1 + o(1))·(b−1−2s)_(2d)/b^(2d). Hence rectangles with one low
  list and one set of high letters, both sides of size b^Ω(s), every pair passing the conditions of Lemma 1.1 of
  `W3/C4-PROVE.md` with D_d for D.
- **Level**: a written argument, contributed; two referees of this program, one line by line in exact arithmetic,
  one from the definitions with its own programs: both "proved, with the gaps filled", no failing step, no
  counterexample; nothing in Lean. **One part checked in outline only by both:** `NOTES.md` §2.1 re-runs the
  proof of C4.36 with new constants for R up to p^(3k−4), where C4.36 as recorded was checked for R ≤ p⁷; every
  changed exponent was recomputed and holds; §4 to §6 of that proof were not re-derived at the new constants.
- **What the referees found**: two cosmetic slips (A: the margin in `NOTES.md` §2.1, repaired by the text's own
  threshold; an omitted harmless term in `TRANSFER.md` §2.3); the per-step error decays geometrically in the
  depth; 4/9 is where the proof stops (B: not where the truth need stop); thresholds not effective (A: in the
  θ = 2/5 example the prime must exceed about exp(e^(8·10⁵))); B's programs: exact counts at b = 300 (all 299
  classes; ratio to the main term flat at 1.15 to 1.16, the start factor of that E₀), at b = 11000 on 20 classes
  (ratio 0.97 to 1.00 to depth 8, fewer points than cells from depth 1), the mean square at most 0.053 of the
  claimed bound, mutants failing as they must. Take the figures from the two reports, not from this note.
- **What it is not** (first paragraph of the entry, plainly): not (X) for D itself at any depth, not (Q), not an
  all-pass rectangle for the pinned join, nothing on conjecture 4, no prescribed E₀, no fixed small p, no explicit
  base, not θ ≥ 4/9. The digits from d to s of each head stay open; in the random model a depth-d survivor passes
  them with probability about e^(−0.047·b) (A gives e^(−0.047b) to e^(−0.062b)); the contributor reports that at
  base 2640 all 17 sampled survivors at depth 12 failed the full test. It must not be said that C4.36 as recorded
  covers these bases.
- No third reading was commissioned (the coordinator's decision; the outline-only part is stated as such).
- Pointers (dated, as the log allows) at C4.36 and C4.35: see C4.37.

## The other public files (current state only)

- **`PUBLIC/OPEN.md`**. 1(e): "Under check: nothing."; "Claimed" stays exactly as it stands (issue 207); "46 to
  206 are checked and recorded" (the pull-request numbers in that sentence; issue numbers as they stand). Item 8
  ((X)): the partial count as the current state of the item: the first d < 4s/9 digits of each head are counted
  on paper at infinitely many bases with large p (C4.37); open: the remaining digits up to s in each head, any
  fixed small p, a prescribed E₀. Item 1 (b): one clause, same content. A contributed bullet for C4.37 where the
  contributed results are listed.
- **`PUBLIC/README.md`**: the conjecture-4 section, one sentence (conjecture 4 stays open; nothing here decides
  it). The table line unchanged unless it lists entry numbers.
- **`PUBLIC/RESULTS.md`**: nothing (the conjecture-4 lemmas have no place there, as in the last two rounds).
- **`PUBLIC/DEAD-ENDS.md`**: only if the item on all-pass rectangles (C4.35, updated for C4.36) needs the new
  state in one clause.
- **`PUBLIC/publish.py`**: remove the exclusion line `"contrib-checks/pr206/",`; the ID C4.37. Run the staging
  lint on `contrib-checks/pr206/` (no login name, no home path, no model name; referee B says a traceback with a
  machine path was overwritten and is not in its folder: check).
- JOURNAL, LEDGER as usual. Your log: `RECORDER-SCRATCH/clerk-2026-12-27l.md`.

Hand back as always: what you changed, the dry run's file list, anything you held back and why.
