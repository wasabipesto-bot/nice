# Brief for leg 6 of the line `W3/C4-M*.md` (conjecture 4, e = 1: repairs of `W3/C4-M5.md`, then the count (Kc-1/3) at prime-power bases)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
The referee's report on your fifth leg is `W3/C4-M5-REFEREE.md` (files `W3/c4m5-ref/`): read it whole first.
Every [P] statement of `W3/C4-M5.md` is confirmed, with two defects.

**Your report for this leg: `W3/C4-M6.md`; your files: `W3/c4m6/`** (names fixed). Rules, M4 folder and
hand-back as in `W3/BRIEF-C4M.md`.

## Part 1: repairs in `W3/C4-M5.md` (dated notes at their places; nothing else of the refereed text changes)

1. **LTc is not where the exponent 1/3 comes from** (the referee's defect 1): LTc holds as |Y| ≤ √3·M_t + 1, and
   M_t + 1 when 3 ∤ b, with no power of b (inequality (i) alone with δ ≥ v_p(b)). Check the referee's argument
   yourself; if it is right, add a dated note at LTc with the sharper statement and its proof, correct by
   dated notes the sentences of §0 item 4 and §5 that attribute the 1/3 to LTc, and say what Theorem C1's
   constant becomes (C′ = max(6, C)). If you think the referee is wrong, say exactly where.
2. The Corollary of KPc: the chain that drops 2|Y| (defect 2).

## Part 2: the count at prime-power bases

After the repair, a power of b can enter the one-class bound only through kub. The referee's exact counts
(its §4; data, not results): at prime b the largest kub/D_t over hard class shapes is bounded (at most 0.75,
falling with p, to b = 503); along b = 2^k and b = 3^k it grows, with a fitted exponent about 0.33 (1.5 → 6.75
from b = 8 to 1024, the last values capped by its range of h); the extremal shapes are progressions
(α = β = 1) with h a power of p; at composite bases up to 9.4 (shape (1; 2, 5) at b = 210, 420, 2310).

In this order; stop where a step fails and state the exact missing statement:

1. **The extremal family, exactly.** For b = p^k and the progressions with h a power of p: kub(c) in closed
   form (or two-sided bounds with explicit constants) as a function of p, k, s, h, c. What is the true order
   of max kub/D_t at prime powers: b^(1/3), (b/p)^(1/3), p^(⌊k/3⌋), or something else? Why is it bounded at
   k = 1? A proved lower bound belongs to the result: it shows what cannot be improved.
2. **The upper bound at prime powers.** With the order of step 1 as the target: max over c of kub(c) ≤
   C·ω(b)·D_t for every hard class shape at b = p^k, with ω(b) the order found in step 1 (b^(1/3) if that is
   what it is) and an absolute C. Your Theorem KPc loses in Lemma W (W bounded by b·h); find where the count
   by valuations must be split differently so that the cube root comes out (which valuations of z contribute,
   and how many z of each).
3. **The theorem for one class.** With Theorem C1: the size bound for (W\*) rectangles with X in one residue
   class modulo b at prime-power bases, e = 1: |X||Y| < 2|Y| + C″·b^(s+1/3) (or with the order of step 1), with
   an explicit C″. Compare with the largest one-class rectangles of your leg-5 data: are they built from the
   extremal shapes of step 1, and how far below the bound do they stay?
4. **Only if 1 to 3 are done:** what (CL) would have to say for two and three classes (the b = 12, 14 and
   b = 7, 13 rectangles of your data), as an exact statement; no proof is asked.

## Standards

As in `W3/BRIEF-C4M5.md`: labels [P], [C], [J]; every [P] statement tested by your own exact program on every
shape in a range, with one mutation test that fails in range, or the statement that none exists in reach;
"exhaustive" only where it is. Record the PID of every process you start, at the start, inner shells
included (the slip of the last two legs); stop nothing early without saying which sets are then missing.
A claimed proof goes to the referee before it is recorded.
