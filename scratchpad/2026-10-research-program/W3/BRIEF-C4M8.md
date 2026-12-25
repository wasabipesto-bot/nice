# Brief for leg 8 of the line `W3/C4-M*.md` (conjecture 4, e = 1: from one residue class to the whole rectangle, the statement (CL))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 7 is refereed, the whole chain of the e = 0 theorem is audited by a new reader, and both are recorded
(entry C4.10). Read first, whole: the referee's report `W3/C4-M7-REFEREE.md` and the audit `W3/C4-M7-AUDIT.md`.
State of the line: **(M) is proved at e = 0 at every base. At e = 1 it is proved only for rectangles with X in one
residue class modulo b** (exponent s + 1/3 at prime powers with s ≥ 2, Theorem C2′; exponent s + 1/2 at any
base, Corollary E1). Half of the pinned parameter sets have e = 1. This leg is about the whole rectangle at e = 1.

**Your report for this leg: `W3/C4-M8.md`; your files: `W3/c4m8/`** (names fixed). Rules, M4 folder and hand-back as
in `W3/BRIEF-C4M.md`.

## Part 1: dated notes in `W3/C4-M7.md` (nothing else of the refereed text changes)

1. The [J] "the symmetry z ↦ g − z needs g even" is wrong (the referee: at c = g − 1 it holds for every g, odd
   included). Check it and correct it by a dated note.
2. (CL) as written includes |Y| = 1, where it fails to be meaningful (the referee's rectangle at b = 13824 with
   ratio 24): add "|X|, |Y| ≥ 2".
3. At the tests: your run used the constants of a draft (23, 18, 52.7); the referee ran the proved ones. Say so.

## Part 2: (CL). In this order; stop where a step fails and state the exact missing statement

Either outcome is a result: a proof of (CL) (or of the size bound for whole rectangles at e = 1 by another
route), or a family of (W\*) rectangles at e = 1 with both sides at least 2 that meets many classes with large
parts and beats b^(s+1/3). **A family that beats the bound would be the more important finding: report it first
and exactly, with the program that finds it.**

1. **Data first: what is the right unit?** For every maximal (W\*) rectangle with both sides at least 2 at e = 1
   in exhaustive ranges (and the pinned sets in reach): the number of residue classes of X modulo b, modulo each
   prime of b, modulo rad(b), and the number of values of x³ mod b on X. Your remark on the pinned b = 24
   rectangle (four classes modulo 24, x³ mod 24 constant) suggests that the unit is the fibre of x ↦ x³ mod b, or
   of the part of b the cube term sees. Decide it from the data: in which unit do the large rectangles lie in
   ONE piece, in which in two or three (b = 12, 14; b = 7, 13), and what distinguishes those cases.
2. **One piece is one class, after all?** If X lies in one fibre of x ↦ x³ mod b (the term B·x³ is then constant
   modulo U on X), does the chain of `W3/C4-M5.md` (LY0c, AFc, Kc, LTc, C1) and Theorem RP go through on the fibre
   as it does on a residue class, with which g and which constants? That would cover the b = 24 rectangle.
3. **Several fibres.** What ties the parts of X in different fibres together? You have Lemma L4 and Lemma TT
   (four prefixes, y eliminated) and Corollary L4p (at most three classes modulo a prime p ≥ 5 in windows of
   length (B/(2b))^(1/3)). The windows are the obstacle you named. Look for a global form: either a statement
   on four prefixes far apart, or one that uses two columns at once (for y ≠ y′ the difference of the two lifts
   has no cube term: if your §4 of `W3/C4-M2.md` already shows this count is too weak, say exactly by which
   factor and whether Theorem RP's way of counting changes that). State and prove what you can: a bound on the
   number of fibres carrying a part of size above b^(s+1/3)/|Y|, at prime bases first (the cube-root triples at
   b = 7, 13), then prime powers.
4. **The theorem.** (CL) with an explicit K, and with Theorem C2′ the size bound for whole rectangles at e = 1,
   for the class of bases you reach. State exactly what remains (composite bases; s = 1; the exponent s + 1/2
   of Corollary E1 at composite bases, where Lemma VS (a) loses).

## Standards

As in `W3/BRIEF-C4M5.md`: labels [P], [C], [J]; a statement is [P] only with every step written; every [P]
statement tested by your own exact program on every rectangle, tuple or shape in a range, with one mutation
test that fails in range, or the statement that none exists in reach, and with the constants you prove, not a
draft's; "exhaustive" only where it is. Record the PID of every process you start, at the start, the programs
themselves and not only their wrappers; nothing in the foreground without a recorded PID; output only inside
your folder; stop nothing early without saying which sets are then missing. A claimed proof goes to the
referee before it is recorded.
