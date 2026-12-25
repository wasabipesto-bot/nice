# Brief for leg 7 of the line `W3/C4-M*.md` (conjecture 4, e = 1: the statement (RUN), then Theorem C2 without a condition, then (CL) as a statement)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your legs 5 and 6 are refereed and recorded (entry C4.9). The referee's report on leg 6 is
`W3/C4-M6-REFEREE.md` (files `W3/c4m6-ref/`): read it whole first. Every [P] statement of `W3/C4-M6.md` is
confirmed; Theorem C2 stands as a conditional theorem; **your [C] "R(c) ≤ 1, the only run is the cluster" is false
at s = 1.**

**Your report for this leg: `W3/C4-M7.md`; your files: `W3/c4m7/`** (names fixed). Rules, M4 folder and hand-back as
in `W3/BRIEF-C4M.md`.

## What the referee found (data, its own programs)

- R(c) = 2 at e = 1, s = 1, b = 1024 (h = 219, c = 511), 2048 (h = 451, c = 1023), 8192 (h = 1547, c = 4095), shapes
  α = β = 1 with odd h: two runs that are mirror images about g/2, at c = g/2 − 1, "on the two arms of the same
  parabola modulo g²". This is the far-arm case your §4 could not exclude.
- Nowhere more than two runs. R(c) ≤ 1 at every set with s ≥ 2 and at every composite set it ran (6, 10, 12, 15, 30,
  42, 60, 210, 420, 2310).
- Your sixth report counts six dated notes in `W3/C4-M5.md`; there are seven.

## Part 1: dated notes in `W3/C4-M6.md` (nothing else of the refereed text changes)

At the [C] sentence of §0 item 4 and of §4 ("R(c) ≤ 1 … the only run is the cluster"): what is true (at most one
run in your 19 sets; two runs at s = 1 in the referee's three cases). At the count of notes: seven.

## Part 2: (RUN). In this order; stop where a step fails and state the exact missing statement

Either outcome is a result: a proof of (RUN) with an explicit R₀, or a family of class shapes at prime powers
in which the number of runs grows. **A growing family would close the route through Theorem C2: if you see one,
even at small parameters, report it first and exactly, with the program that finds it.**

1. **Where a run can sit.** On a run the values are one real quadratic q(z) = 3h(z − z\*)² + m with |q| < V at its
   points. My lead, unchecked (check it, correct it, or replace it): for three points u < v < w of a run on one arm
   (all ≥ z\* or all ≤ z\*), q(w) − q(u) = 3h(w − u)(w + u − 2z\*) has absolute value < 2V, so the points lie within
   about V/(3h·(w − u)) of the vertex; hence a run cannot lie far out on an arm, and a run that does not contain
   the vertex region is short. State and prove the exact form: for a run of L small triples with gap gcd d, how
   far from z\* can its nearest point be, and how long can a run be that lies on one arm only? Say exactly what
   "two arms of the same parabola modulo g²" means in the referee's three cases, in your notation.
2. **Which vertices can occur.** From 3hz² + λz + μ ≡ 3hz² + 3hcg·z (mod g²) on the run (your §4): the admissible
   vertices z\* form a lattice whose spacing depends on the gaps of the run. Make this exact (which modulus, for
   which gap gcd, with the factor 6h and the common factors of 6h with g treated, p = 2 and p = 3 included), and
   count the vertices near enough to [0, g) to carry a run by step 1. At a prime power the lattices are nested:
   prove the count is bounded by an absolute number, or find where it is not.
3. **(RUN), proved.** R(c) ≤ R₀ at every prime-power base, e = 1, every class shape with g ≥ P, every c, with an
   explicit R₀ and every step written. Then: does the proof give R(c) ≤ 1 for s ≥ 2 (what the data show), and
   does it explain the three cases at s = 1 (why b = 2^k, odd h, c = g/2 − 1, why not at 3^k)? What does it give at
   composite bases (the data show at most one run there too)?
4. **Theorem C2 without the condition**, with the explicit constant your R₀ gives, at b = p^a, e = 1, s ≥ 2, X in
   one residue class modulo b. Say what remains for s = 1 and for composite bases (your §5 names Lemma VS (a)).
5. **Only if 1 to 4 are done: (CL) as an exact statement.** What must be proved to pass from one class to a whole
   rectangle at e = 1: for two classes (b = 12, 14 in your data), three (b = 7, 13), and the pinned b = 24
   rectangle 736 × 2 in four classes with no carry (ratio 0.886 to b^(s+1/3); the data point any statement must
   meet). Use Corollary L4p (at most three classes modulo a prime p ≥ 5 in short windows). No proof is asked;
   if a short one is in sight for a prime base, give it.

## Standards

As in `W3/BRIEF-C4M5.md`: labels [P], [C], [J]; a statement is [P] only with every step written; every [P]
statement tested by your own exact program on every shape and every c in a range, with one mutation test that
fails in range, or the statement that none exists in reach; the referee's three cases at s = 1 must be among
your tests; "exhaustive" only where it is. Record the PID of every process you start, at the start, inner shells
included; run nothing in the foreground without a recorded PID; write output only inside your folder; stop
nothing early without saying which sets are then missing. A claimed proof goes to the referee before it is
recorded.
