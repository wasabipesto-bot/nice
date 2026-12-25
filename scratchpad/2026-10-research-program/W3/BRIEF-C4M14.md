# Brief for leg 14 of the line `W3/C4-M*.md` (conjecture 4, e = 1: the progression bounds on both sides; the profile of two-fibre rectangles; an inverse form of Theorem S2 for large X)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 13 is refereed (no finding) and is being recorded as entry C4.16. Read first, whole: the final
`W3/C4-M13-REFEREE.md` (its §4 tests: Lemma X3 reaches true/bound 0.500 at four sets with B > 125; its §5: three
opinions).

**Your report for this leg: `W3/C4-M14.md`; your files: `W3/c4m14/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M.md` and `W3/BRIEF-C4M13.md` (at most two processes of yours on the M4, the busy count read
first in a call of its own and no start at five or more; the PIDs of the programs themselves recorded at the
start; runs detached with a marker and a due time; one look when due; no waiting call; nothing computed on
ivory, a fit included; nothing under `/tmp` or `/dev/shm` on ivory, drafts included; every tool call under ten
minutes with an explicit timeout; times only from `date -u` in the same call).

## Where the line stands (my reading; correct me in the report where it is wrong)

(MF) asks |X||Y| ≤ C·B·b^(1/3), B = b^s, C absolute. It is trivial for |X| ≤ C·b^(1/3) and for |Y| ≤ C·b^(1/3)
(Theorem S2, prime base). Lemmas Y3 and X3 settle rectangles with one good triple on either side. What is left
is the **spread case**: X with gaps of the order b or more (so no good triple of prefixes) and Y without a good
triple of columns. A single triple cannot do it there: the number of lattice clusters is too large. Either
several conditions must be used at once, or the structure of X behind Theorem S2 must be used.

## What I ask, in this order

1. **[P] The progression bound on the prefix side** (mine, unchecked: the mirror of the referee's remark).
   Three prefixes x, x + h, x + 2h with b/4 ≤ h² ≤ 4b: Lemma Y3 has Q = 2h², Λ = bB/(6h²), w = 2b/(3h²), the first
   factor is at most 24 and ⌈2w⌉ ≤ 6, so **at most 144 common columns, at every base and every s**; with
   Theorem S2 a rectangle at a prime base, s ≥ 2, whose X contains such a progression has |X||Y| ≤ 4320·b^s.
   Check every constant; say for which b the hypothesis can hold; state the best honest constant.
   Then the **general small-ratio form on both sides**: for a triple with gaps g₁ = hα, g₂ = hβ, P = α + β,
   Π = g₁g₂, Lemma Y3 gives |Y′| ≤ C·(P + ΠP/b + b/Π) (and Lemma X3 the analogue with bB, B): write both
   with exact constants and state the classes of rectangles for which they give (MF) (I get: a triple of X
   with Π ≥ b^(2/3), P ≤ b^(1/3), ΠP ≤ b^(4/3)). Short; no more than a page.
2. **[C] The profile of two-fibre rectangles at prime bases** (this decides what to aim at). For each set you
   can do exhaustively in minutes (s = 2: p from 7 up to where it stays in minutes; s = 3: p = 5, 7; more if
   cheap), and for r = 2, 3, 4, 5, 6, 8, …: **m(r) := the largest |X| over (W\*) rectangles X × Y with |Y| ≥ r
   whose X meets at least two fibres**, with one rectangle reaching it (the prefixes or their residue
   structure, the columns, the column differences and their p-adic valuations, the fibres met). Print
   m(r)·r/(B·b^(1/3)). If exhaustive search over column sets is too long, say exactly what the search covers
   (for instance: all pairs of columns exactly, then greedy or exhaustive extension from the best pairs) and
   label the values as lower bounds. Also m₁(r), the same over all rectangles (one fibre allowed), for
   comparison. **A value of m(r)·r above 30·B·b^(1/3): report it first.**
3. **[P]/[J] An inverse form of Theorem S2.** From its proof (your leg 11): if a pair of columns y, y + δ has
   a class X with |X| ≥ B/K at a prime base, what must δ and X look like? I expect (unchecked): a high
   power of p divides δ (at least p^(s−1)/K^c), and X lies in few residue classes modulo a power of p.
   State and prove the strongest such statement you can, with K explicit. Then use it with a third column
   (Lemma H at the rational columns that result, Identity 1, Lemma X3) to bound |Y| for two-fibre
   rectangles with |X| ≥ B/K. **The target: |Y| ≤ C·K·b^(1/3)** (this is the trade-off |X||Y| ≤ C·B·b^(1/3) in
   the range of large X). If the target is out of reach, the exact obstruction (which δ, which X), with
   the data of ask 2 beside it.
4. **[J], one paragraph each, only if 1 to 3 leave room:** (a) the referee's proposal of a two-dimensional
   exponential sum (differencing once in x and once in y): what would the main term and the error be, and
   does it see the spread case? (b) several triples at once: every triple of X gives ‖Q·φ‖ < 2P/B for
   φ = 3δ/(bB); when do two or more of these conditions together confine δ to fewer than b^(1/3) values?

Do asks 1 and 2 first; start the runs of ask 2 early and write ask 1 and ask 3 while they run. If ask 3
does not come out in this leg, say how far it got: a clean statement about δ alone is a result.

## Standards

As in `W3/BRIEF-C4M13.md`. Label [P], [C], [J] strictly; test with the constants you prove; a mutation test for
each tested statement, strong enough to fail somewhere (the referee's own mutants of Lemmas Y3 and X3 failed
nowhere: do not repeat that). A claimed proof goes to the referee before it is recorded. Do not claim (MF).
No model names, login names or home paths in the report or the files.
