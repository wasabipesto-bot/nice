# Brief C4QW: conjecture 4, rectangles on which the window is a function of the suffix alone, without the congruence

Written by the director, 2026-12-24, for the author of `W3/C4-QT.md`. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program`. **New report: `W3/C4-QW.md`; new files: `W3/c4qw/`** (names
fixed). `W3/C4-QT.md` is with the referee (verdict so far: Theorems C, R, T′, Corollary P″ and W0–W3 "proved as
stated", no defect of truth; two confirmation runs pending): do NOT change it; cite it. You edit nothing else.

## Where this stands

The referee's remarks on your report (its report `W3/C4-QT-REFEREE.md`, read it first): Corollary P″'s proof uses
only equal windows, so the reduction of Theorem P holds on every rectangle with (W); the smallest Y = {0}
counterexample to the constant 18.72 is b = 13824, and Proposition T's constant is already exceeded at b = 1372;
the clause 3·v_p(x) < v_p(b) in (L)_p only serves exclusivity.

So the class that matters for the open statement (Q) is not the congruence rectangles but the rectangles on
which the reduction applies. Two conditions, the second weaker:

- **(W):** window(x, y) = window(0, y) for every pair (your Part 2).
- **(W\*):** for every y ∈ Y the window of (x, y) is the same for all x ∈ X (no reference to x = 0, which is not
  a valid prefix anyway). The reduction of Theorem P then holds with window(y) := the common value: state this
  and prove it in three lines, or say exactly where it fails.

The size bound of Proposition T and of your Theorem T′, |X|·|Y| ≤ C·b^(s + e/3), is the reason the record gives
for "Proposition E fails on separated families" (the family conditions remove about s + 2e/3 of the 2s + e free
digits). **If (W) or (W\*) rectangles can be larger than that, the trade-off is evaded and the route of
Theorem I is open again; if they cannot, the hole is closed for every rectangle on which the reduction
applies.** Either outcome is a result.

## The assignment

1. **Data first, for both (W) and (W\*), with both sides at least 2.** Exhaustive at the pinned parameters for
   every base where it is feasible (say what "exhaustive" means: all Y of size 2, all maximal rectangles, …),
   and at virtual parameters (small s, e chosen by you, larger b) to see the scaling in b and in s separately.
   Report max |X|·|Y| / b^(s + e/3) per base, the witnesses, and whether the ratio grows. Look at the structure
   of the extremal rectangles (valuations of the y's, the differences x − x′, arithmetic progressions) before
   proving anything. For fixed y with gcd(3y, b) = 1 the map x ↦ T(x, y) is a bijection mod b^(2s+e) (the
   derivative is a unit at every prime of b): check this lead and say what it gives for the number of valid x.
2. **Then prove what the data shows.** In order of value: (T′_W\*) or (T′_W) in full; an explicit family that
   beats b^(s + e/3) by a power of b (with the sizes of VALID entries, and then: does it keep enough free digits
   for the two samplers of Proposition E? one paragraph, labelled [J]); the bound with a worse exponent or under
   an extra hypothesis that the data suggests (|Y| ≥ 3; X inside one progression; gcd conditions on Y); a
   structure theorem for the pairs (x, x′; y) with equal windows. A complete proof of less is worth more than a
   sketch of the whole. If you stop: the exact statement that is missing, as an inequality about a named
   quantity.
3. Labels [P], [C], [J], [L] as before; every [P] statement tested at its smallest instances and with one
   mutation test before its proof is written. Nothing here is to be called a proof or a refutation of
   conjecture 4.

## Rules (binding)

Those of `W3/BRIEF-C4QT.md`, section "Rules", word for word, with your M4 folder `~/claude/w3-c4qw/` (the
referee still has up to three processes on the M4 until about 21:15 UTC: read the busy count in a call of its
own before every start and do not start at five or more; at most three processes of yours). Stop a job of
yours by the PIDs of ALL its processes that you recorded, never by pattern. Clock times only from `date -u` in
the same call. Python on ivory with `-I -B` (no cache folders). Create the report in your first ten minutes
and keep its "State and next step" section current.

## Hand back

One message, full sentences, under 400 words: what is proved (each statement in full, range, constants), what
is computed (exhaustive or not, ranges), what is judgement, where you stop and the exact statement missing
there, what was not covered, your slips, what still runs and where. A claimed proof goes to the referee before
anything is recorded.
