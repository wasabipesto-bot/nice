# Brief for the referee of `W3/C4-QW.md` (conjecture 4: rectangles with equal windows without the congruence)

Written by the director, 2026-12-24. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
You refereed `W3/C4-QT.md`, on which this report builds. **Your report: `W3/C4-QW-REFEREE.md`; your files:
`W3/c4qw-ref/`** (names fixed); M4 folder `~/claude/w3-c4qw-ref/`. You edit nothing else. The slow reading again:
take the time each proof needs; no deadline.

## What is claimed (the author's hand-back; the report is the authority)

- **Corollary P\*** [P]: Theorem P's reduction holds on every rectangle with (W\*) (for each y ∈ Y the window of
  (x, y) is the same for all x ∈ X), with window(y) := the common window.
- **Theorem T\*** [P]: call (C\*) the translated congruence ((xB + y)³ mod b^(L+s) is the same for every x ∈ X,
  for each y ∈ Y). Every (C\*) rectangle with both sides ≥ 2 has |X|·|Y| < 18.72·b^(s + e/3) (4·3^(2/3)·b^(s + e/3)
  when e = 0), at every b ≥ 7 and every virtual (b, s, e). Proof by translation to the differences x − x₀ and
  the suffixes x₀B + y and the theorems of `W3/C4-QT.md`. It contains Theorem T′.
- **Lemma A** [P]: if (W\*) holds at y but T(x, y) ≢ T(x′, y) (mod N) (a "carry"), the difference is a nonzero
  residue of size below U. **Lemma B** [P]: for gcd(3y, b) = 1, x ↦ T(x, y) is a permutation mod N and preserves
  p-adic distances. **Corollary D** [P]: |X|·|Y| ≤ 18.72·m·b^(s + e/3), m the number of (C\*)-classes.
- [C]: exact search over every valid x and y at pinned b = 7…24 and at virtual parameters ((s, e) = (1, 0) to
  b = 300, (1, 1) to b = 103, (2, 0) to b = 40, (2, 1) to b = 22); largest |X|·|Y|/b^(s + e/3): 1.80 (virtual
  b = 5), 1.14 (pinned b = 7), otherwise at most 1.00; rectangles containing a carry stay below
  4.1·b^((s+e)/2); m up to 50, large only with |Y| = 2 and one-prefix classes. [J]: (J2), the bound
  C·b^((s+e)/2) for rectangles containing a carry. Where it stops: (T′_carry) and the count of §5.

## What you do

1. **Every [P] statement, step by step,** with your verdict. Attend to: in Theorem T\*, the translation: the
   translated "suffix" x₀B + y is not below B and the translated "prefix" x − x₀ is not a valid prefix (can be
   negative, zero, below U/b): which hypotheses of Theorems C, R, T′ of `W3/C4-QT.md` are really used, and do they
   survive (the valid ranges entered T′'s counting: how are |X| and |Y| bounded after translation; the excluded
   case Y = {0}; b ≥ 7; "both sides ≥ 2" against T′'s weaker hypothesis); whether "is the same for every x" is
   an equivalence relation compatible with the rectangle (classes depend on Y); Lemma A's "size below U" with
   its sign and its exact constant; Corollary D's sum over classes (is each class × Y a (C\*) rectangle with
   both sides ≥ 2? one-prefix classes; |Y| = 1); Corollary P\* against the pinned `JoinPasses`, condition by
   condition.
2. **Your own programs from the pinned definitions:** (a) Theorem T\* and Corollary D on every maximal (W\*)
   rectangle, or every rectangle with |Y| = 2 and 3, at pinned small bases and at two virtual parameter sets
   with e = 1 and a prime p ≡ 1 (mod 3) (so that (L)_p pairs occur after translation); (b) the largest ratios
   against the author's table at bases of your choice; (c) Corollary P\* by `JoinPasses` on every pair of some
   (W\*) rectangles that are not (W); (d) one mutation test per statement that must fail.
3. The sentences the record may state, and whether "(T′_W\*) is equivalent to (T′_carry)" is proved as stated.
4. Not your task: (T′_carry), (J2) beyond their labelling.

## Rules (binding)

As in `W3/BRIEF-C4QT-REF.md`, section "Rules", word for word, with the folder names above (at most TWO processes
of yours on the M4; the author may be running up to three: read the busy count in a call of its own before
every start, do not start at five or more; stop a job by ALL its recorded PIDs; Python on ivory with `-I -B`).

## Hand back

One message, full sentences, under 400 words: the verdict table first, then defects by number with the repair or
the smallest counterexample, your tests and mutation tests, the sentences the record may state, what you did
not cover, your slips, what still runs.
