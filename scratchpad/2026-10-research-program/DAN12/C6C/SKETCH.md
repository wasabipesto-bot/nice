# Conjecture 6, constructive form (3b/4 distinct digits in polynomial time, b = 2ᵏ): is there an explicit family?

> **Result, 2026-12-05 07:01 UTC (`NOTES.md`, `EXPERIMENTS.md` C6C.0): the kill criterion is met; the line is parked.** No
> family reaches 0.75b from k = 9 on; the best at k = 13 and 14 is 0.697 and 0.683 (0.76 was required), and the
> best of the repdigit family falls to 0.673 at k = 17 and 18, toward 0.671 = 1 − 0.6·e^(−0.6). The winners have a
> square with no repeated digit and a cube whose windows are random-like. **One statement in the notes below is
> wrong for bases 2ᵏ:** the cube's windows are not "nearly distinct" inside (0.906·L distinct each, the random
> value), so the 0.76 of "The arithmetic of 3/4" is not available to these families at all.

Director's notes, 2026-12-05 05:44 UTC. Not a proof. A question, the arithmetic behind it, and a kill criterion written before
any computation.

## Statement

Dan Stoyell's `conj6constructive` (his page and `Statements.lean` at `8849265`): a fixed program that, for
every b = 2ᵏ with k ≥ 3 and 4 ∤ k, outputs in poly(b) steps a root n (ℓ(n²) + ℓ(n³) = b) whose square and cube
together show at least 3b/4 distinct digits. A program may search any family of polynomially many explicit n and
print the best, so the statement is equivalent to: **for every such b some member of a fixed polynomial-size
family reaches 3b/4.** His page expects rational roots to reach "about 0.67b". The existence form is proved here
with θ = 0.635 (`../C6/PROOF.md`), by a method that cannot pass 0.671 (two controlled ends and a random middle).

## What is known here (EXPERIMENTS CX.2, 2026-11-25; C12.1, 2026-12-04)

- For n ≈ P·bᴸ/Q with Q | bᵖ − 1 the b output digits fall into **five windows** of about L = b/5 digits (two
  halves of the square, three thirds of the cube); inside a window the digits are an arithmetic progression
  (square) or a quadratic progression (cube) modulo m = b − 1 and are nearly distinct.
- If the five windows overlap like independent sets the coverage is 1 − 0.8⁵ = 0.672 (measured mean at bases
  17–329). The best member of 17,000 reached 0.76–0.78 at bases 100–160.
- C12.1 found digits (c³ ≡ −8 mod m and the like) whose ends stay collision-free unusually long.

## The arithmetic of 3/4

- Square windows disjoint (0.4b labels), cube windows pairwise disjoint (0.6b labels), cube set independent of the
  square set: coverage 0.4 + 0.6 − 0.24 = **0.76**. So 3/4 needs the windows of each power disjoint and no
  positive correlation between the powers: structure, with a margin of 0.01b.
- Selection alone cannot hold 3/4 as b grows: the coverage of a five-window member has a standard deviation of
  order √b, so the best of bᶜ members exceeds the mean 0.672b by O(√(b ln b)) digits, a fraction that tends to 0
  (about +0.1 at b = 128, +0.02 at b = 16384 if the measured spread scales that way).

## Kill criterion (fixed before the probe)

The constructive form is pursued only if some explicit polynomial-size family has a member with at least 0.75b
distinct digits at every k in {5, 6, 7, 9, 10, 11, 13, 14} **and** its best fraction is still at least 0.76 at
k = 13 and 14 (so that it is structure, not selection). Otherwise the line is parked, and the scaling table is the
result: evidence on whether rational-type families can deliver 3/4 at all.

## If it survives

Read the maximisers' parameters, find the congruence conditions that make the windows disjoint, and state a
theorem "for every k there is P with …" that a prover can attack with the explicit digit formulas of C12.
