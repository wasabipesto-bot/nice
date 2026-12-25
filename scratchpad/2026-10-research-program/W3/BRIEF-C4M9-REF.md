# Brief for the referee of `W3/C4-M9.md` (conjecture 4, e = 1: pairs of prefixes in different fibres; Lemma P, Corollary P1, Lemma X, Proposition R9; (NF) with c₀ = 4 is false)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M9-REFEREE.md`; your files: `W3/c4m9-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most two
processes; the PIDs of the programs themselves recorded at the start; no computation on ivory).

**On waiting** (my judgement on your last job): a blocking call that waits for a run, in the background or in
the foreground, is a wait, and the rules forbid it. Start runs detached with a marker and a time when they are
due. If they are not finished when your reading is done, hand back with the marker and the due time; I resume
you. Keep the runs of this job short (minutes): the report is small.

For your information: your report on `W3/C4-M8.md` is recorded (entry C4.11). One correction of mine: I had
applied your "0.63·b^s holds only at |Y| = 2" to the rectangles meeting several fibres; it concerns the one-fibre
rectangles in fibres of non-units, as your ll. 319–320 say. The author's notes have it right.

## What is claimed (the report is the authority; read it whole)

- **Dated notes in `W3/C4-M8.md`:** six (Corollary W0 reworded; Theorem F1's coverage of pinned b = 24; the two
  "0.63·b^s" sentences, one corrected and one kept with its reason).
- **[P]:** Lemma P (a common column of x, x′: B²Δ + 3dy(Bm + y) ≡ r (mod bB²), |r| < bB, with d = x′ − x, m = x + x′, Δ
  the difference of the cube terms); Corollary P1 (s ≥ 2: 3dy(Bm + y) within bB of some qB² with q ≡ −Δ (mod b);
  the fibres enter through this one base-b digit; at most one column per admissible q); Lemma X (prime base: a
  column shared by two prefixes in different fibres has v_p(y) ≤ ⌊s/2⌋); Proposition R9 (prime base, s ≥ 2: (NF)
  and (S2p) give (MF) and the size bound for whole rectangles).
- **[C]:** pairs in two fibres have as many common columns as pairs in one fibre (about 1 to 1.7·√B; b = 19: 25
  columns, a contiguous block at d = 10); **(NF) with c₀ = 4 is false**: b = 19, prefixes 1802, 2092, 2185 in three
  fibres, common columns {115, 116, 119, 120, 121}; rectangles meeting two fibres with |X| ≥ 3 at prime bases
  are tiny (|X| ≤ 5, |X||Y| ≤ 15 in b = 3 … 20 at s = 2 and some s = 3, 4), elsewhere two interleaved
  progressions with |Y| = 2, at most 0.375·b^s (b = 20: 31 × 2).
- **Open, by the author's statement:** (NF) with any absolute c₀; (S2p); (MFp) (an absolute bound on |X||Y| at
  prime bases for |X| ≥ 3, |Y| ≥ 2 meeting two fibres); (F0) not attempted. One untested [J] on parallelogram
  quadruples.

## What you do

1. The six notes at their places, and that nothing else of the refereed text of `W3/C4-M8.md` changed.
2. Every [P] statement step by step, with verdict and the sentence the record may state. Attend to: in Lemma P
   the definition of Δ and the bound on r (strict, which interval); in P1 the hypothesis B > 2b, "at most one
   column per admissible q" (why, and for which q), and what exactly "the fibres enter through one digit"
   means; in Lemma X the valuation argument and whether the bound is attained; in R9 whether the implication
   is exact and what it needs beyond (NF) and (S2p).
3. Your own programs from the pinned definitions:
   - **the b = 19 triple:** recompute its fibres and its common columns; then the largest number of common
     columns of a triple meeting two or more fibres, by base, as far as an exact count reaches at s = 2 and
     s = 3: does it grow with b, with s, or stay bounded? This decides whether (NF) is the right statement.
   - **(MFp):** the largest |X||Y| over rectangles with |X| ≥ 3, |Y| ≥ 2 meeting two fibres at prime bases, as far
     as you reach (primes beyond 20 if the enumeration allows, s = 2 and 3): bounded or growing?
   - Lemma P and Lemma X on every pair and column at some sets; one mutation test each.
   - The author's pair count at b = 19 (25 common columns at d = 10).
4. Not your task: proving (NF), (S2p), (MFp) or (F0).

**A growing family of rectangles meeting several fibres, or a failing step: report it first.**
