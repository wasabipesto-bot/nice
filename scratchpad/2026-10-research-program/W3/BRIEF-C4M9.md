# Brief for leg 9 of the line `W3/C4-M*.md` (conjecture 4, e = 1: rectangles meeting two or more fibres, the statement (MF); then (F0))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 8 is refereed and is being recorded (entry C4.11). Read first, whole: `W3/C4-M8-REFEREE.md` (files
`W3/c4m8-ref/`). Every [P] statement of `W3/C4-M8.md` is confirmed, with one wording defect and two corrections.

**Your report for this leg: `W3/C4-M9.md`; your files: `W3/c4m9/`** (names fixed). Rules, M4 folder and hand-back as
in `W3/BRIEF-C4M.md`.

## Part 1: dated notes in `W3/C4-M8.md` (nothing else of the refereed text changes)

1. **Corollary W0:** "0 ∈ Y if and only if X lies in one fibre" is false in the direction ⇐ for rectangles not
   maximal in Y. The true statement (the referee's): 0 ∈ Y ⇒ X in one fibre; X in one fibre ⇔ 0 ∈ Y(X); the
   column 0 can be added to a one-fibre rectangle.
2. **Theorem F1's coverage:** the pinned b = 24 rectangle is covered only by part (b) with c = 4.
3. **"Always ≤ 0.63·b^s" for one-fibre rectangles in fibres of non-units** (§0 item 1, §4) holds only at |Y| = 2;
   over all |Y| the referee found 0.89·b^s (b = 9, s = 2, 24 × 3). Correct the sentence where it stands.
   [Corrected by the director after the order was sent: the first version of this item wrongly applied the
   referee's correction to the rectangles MEETING two or more fibres; for those your 0.63·b^s at s ≥ 2 stands.]

## Part 2: (MF). In this order; stop where a step fails and state the exact missing statement

(MF): every (W\*) rectangle at e = 1 with |X|, |Y| ≥ 2 whose X meets at least two fibres has
|X||Y| ≤ 2|Y| + C·b^(s+1/3). It is the only gap at prime bases with s ≥ 2. The referee's data: such rectangles
reach 0.945·b^(s+1/3) at b = 4, s = 1 and 0.394 at s ≥ 2, falling with b and with s; no growing family in 52 sets.
Either outcome is a result: a proof, at prime bases first, or a family that grows. **A growing family is to be
reported first and exactly.**

1. **What two fibres force.** For x, x′ in different fibres and a common column y, Lemma W gives an
   INHOMOGENEOUS condition: ⌊φ(x, y)⌋ − ⌊φ(x′, y)⌋ ≡ (κ(x′) − κ(x))·b^(s−1) (mod B), with the right side a nonzero
   multiple of b^(s−1). So y is not near 0 in the sense of the one-fibre theory: it must make up a difference of
   at least B/b in φ. State exactly what this says about y for a given pair (x, x′) (which residues, how many
   y in [0, B)), and about x − x′ for a given y. This is a condition on PAIRS, which your lemmas on triples and
   on pairs of columns do not use.
2. **The count for a pair of prefixes.** The set Y(x, x′) of common columns of two prefixes in different
   fibres: its exact size or a sharp bound, as a function of x − x′, x + x′ and the difference of the fibres
   (your data: 2 × 12 at b = 7, 2 × 18 at b = 13: is |Y(x, x′)| ≤ C·b^(1/2)·… or what is the truth, at s ≥ 2?).
   Then three prefixes in at least two fibres ((NF): at most 4 common columns in your data): prove (NF) or
   the right bound, with the structure of the four columns.
3. **From (NF) to (MF).** If a triple meeting two fibres has at most c₀ common columns, then a rectangle meeting
   two fibres with |X| ≥ 3 has |Y| ≤ c₀, and (MF) needs |X| ≤ C·b^(s+1/3) for 2 ≤ |Y| ≤ c₀. Your two-column count S₂
   is about b^s at primes but does not use the fibres: use them (X meets two fibres, and two columns: the pair
   condition of step 1 for both columns at once), and prove the bound on |X| or find what it really is.
4. **Then (F0)** (one fibre of non-units at a prime power): the count over the rectangle for gaps that are
   multiples of p^⌈a/3⌉, as you describe it in §6 item 2 of `W3/C4-M8.md`; the referee's data: at most
   0.473·b^(s+1/3) at s ≥ 2.
5. With what is proved: the size bound for whole rectangles at e = 1, for the bases reached, with explicit
   constants; what remains.

## Standards

As in `W3/BRIEF-C4M8.md`. Test with the constants you prove. Record the PIDs of the programs themselves at the
start. **One look at a run when it is due; no repeated looks and no waiting call** (your last leg looked about
ten times): if a run is not finished, hand back with its marker and the time it is due. Stop nothing early
without saying which sets are then missing. A claimed proof goes to the referee before it is recorded.
