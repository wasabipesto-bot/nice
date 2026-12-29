# Brief for the two referees of `W3/C4-FW.md` (conjecture 4: Theorem D, the full window on a deep translated family)

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. Two referees work separately and do not
read each other's files. **Referee A:** report `W3/C4-FW-REFEREE-A.md`, files `W3/c4fw/refA/`, M4 folder
`~/claude/c4fw-refA/`. **Referee B:** report `W3/C4-FW-REFEREE-B.md`, files `W3/c4fw/refB/`, M4 folder
`~/claude/c4fw-refB/`. Each report at most 250 lines. You edit nothing else. Your prompt says which referee you are.

**You are asked to break it.** A failing step, a hypothesis that nothing satisfies, a counterexample at any size, a
cited statement that does not say what the report takes from it: report that first, in the first lines.

## What is claimed (the report is the authority; read it as your part below says)

`W3/C4-FW.md` (247 lines, one author, read by nobody else) proposes **Theorem D**: on the family y = Q^k·η with
k = s − δ, η < p^s·Q^δ, x ≡ h (mod p^(2s)·Q^(2δ)), δ = o(s) the least integer with Q^δ·p^(3δ) ≥ b·p^(2s), a suffix trial
SUF⁺ sets window positions 0 … s − 3δ − 1 one at a time by fresh base-p digits of η at depths 2s + i (Lemma W, D3) and
leaves the top 3δ positions to the unread top digits of the shared shift (D4), so that the WHOLE window lies in
T ∖ E(y) with probability 2^(−o(b)) for one fixed pair over all draws: C4.44's joint result with I = all s positions.
It rests on [L] C4.44 (i) and the per-bin bound .03p of C4.44 §8, and on [J] C4.43 with C4.44 §7's changes at the
changed prefix modulus. Also claimed [P]: Proposition H, Lemma T, the map F0 to F4 of §2.

**Why it matters, and why you must be hard on it.** C4.44 §9 (the contributed notes
`~/projects/niceness-conjectures/contrib/lumen/low-sampler/NOTES.md`, lines 679 to 749, read only) reduces Orthogonal
Vectors to the join whose window test is restricted to o(b) positions and ends: "Applying the same construction to
the pinned problem would require a new way to pass the full window cheaply." Theorem D claims to be that way. If it
stands and §9 goes through with every position tested, the record would say: on paper, conditional on the written
chain C4.36 to C4.44, the pinned bound of conjecture 4 contradicts the randomized Orthogonal Vectors conjecture of
`W3/C4-QS.md` §1. Nothing of that is recorded unless both of you find no failing step, and then only at the level
"written, read twice here, conditional". Neither outcome proves or refutes conjecture 4.

## Common to both

1. Read first: this brief; `TOOLS/IVORY-RULES.md` in full; the section "Rules" of `W3/BRIEF-C4FW.md` (it binds you
   too, with your own report, files and M4 folder in place of the author's; at most two processes of yours on the
   M4); the pinned predicate `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean` (read only:
   `JoinPasses`, `forcedDigits`, `joinWindow`, the valid lists, the pinned bound).
2. Marks on every statement of yours: [P] proved by you in writing, [L] read elsewhere (place and line), [C] computed
   by your own program (file; exhaustive or not), [J] judgement. A step you did not check is listed as not checked.
3. For every [P] item of the report a verdict (holds / holds with a correction, which / fails / not checked), and
   at the end **the sentence the record may state**, with every condition it rests on, and the weakest link.
4. Points both of you settle, each on your own:
   (a) **δ.** The inequalities used: Q^δ·p^(3δ) ≥ b·p^(2s), 3δ < s, 2k ≥ s, η < p^s·Q^δ ⇒ y < B, u < b − 1 in step (4);
       that δ = o(s) in C4.44's regime and what the losses .03^(3δ) and Q^(2δ) are against b at the schedule of §9
       step 1 (L = max(8, …), A = 2L). The report's pinned-size run uses δ = 214 at (p, Q, s) = (7, 1000, 700): is
       that the δ of the theorem? Do the toy splits of `W3/c4fw/deep_check.py` meet the inequalities that each
       tested claim uses?
   (b) **Validity of the suffix list.** What do the pinned valid lists and C4.44's condition (2) ask of y (range,
       band or length, residue mod b − 1, p ∤ η, distinct entries, the label recovered from the markers)? Does
       y = Q^k·η with η = e + p^(3s−3δ)·u meet each one? If a band needs y in a range, can step (4) reach it?
   (c) **The pass equivalence**: verified outputs pass the pinned `JoinPasses` iff U ∩ V = ∅ (the report's D6, C4.44
       §9 step 2 with every position tested). Window digits may repeat among themselves and may be 0: confirm from
       the pinned lines.
   (d) **§9 at full width.** Read lines 679 to 749 of the low-sampler notes and say exactly which statement about
       the PINNED join and the PINNED bound would follow from Theorem D, step by step (1, 2, 3 of §9), what it is
       conditional on, and whether any step of §9 used |I| = o(b) elsewhere than in the window cost.

## Referee A (follows the text; the suffix side)

5. Read `W3/C4-FW.md` whole. Lemma W, facts (a) and (b), D1 to D6, Proposition H, Lemma T and the entries F0 to F4
   of the map, step by step.
6. **The suffix-side inputs, at their source**: low-sampler notes §2 (the trial, condition (2)), §5 (what a "match"
   is, and the concentration under the conditioning), §8 (lines 616 to 677) and the statement of `shifts` in
   `ShiftCount.lean` beside them. Settle: is "every bin (residue class mod Q, p letters) holds at least ⌈.03p⌉
   letters of T ∖ E(y)" a property of EVERY match by definition, of every match counted in §5, or only of most?
   D3 needs it for every bin that a window position can meet, on the event it conditions on. Is the event "step
   (1) of SUF⁺ succeeds" the same event as C4.44's match, with the same probability bound, given that the suffix
   is now Q^k·η and not Q^s·η′ (D2)? Does anything in §2 to §6 use the size of y or of η beyond η mod p^s?
7. D6's bookkeeping: the order of the draws, what SUF⁺ has read of h before its final check, the independence of
   the unread digits of h_p from y, the prefix reading h, the product bound, the bit costs.
8. Your own exact programs (not the author's): Lemma W, D2, D3, D4 on instances that MEET the theorem's
   inequalities, exhaustively over η and the shift at the smallest splits that allow it, random beyond; one
   mutant per lemma that must fail; step (3) of SUF⁺ end to end with an alphabet that has the per-bin property.

## Referee B (from the foundations; the prefix side)

5. **Before you read §3 to §6 of the report**, read only its lines 117 to 133 (setting, data, trial, prefix) and
   write `W3/c4fw/refB/FIRST.md` (one page): from n = x·B + y and the pinned window alone, your own formula for the
   window on this family, which window positions a digit of η at p-adic depth 2s + i moves and which it leaves,
   what the shift moves, and your own judgement whether the trial can work, with the first place you expect it to
   fail. Then read the whole report and compare, statement by statement (Lemma W, facts (a), (b), D1 to D5).
6. **The prefix side at the changed modulus** M_x = p^(2s)·Q^(2δ) (the report marks it [J], not checked): the
   prefix-sampler notes `~/projects/niceness-conjectures/contrib/lumen/prefix-sampler/NOTES.md` §2 to §8 and the
   low-sampler notes §7 (lines 559 to 614), with the checks `contrib-checks/pr218/CHECK-A.md`, `CHECK-B.md`. List
   EVERY place where the modulus or the progression enters (the grid and its size parameter N_x, the start, the
   transfer, the background, the thin cells, the sum of §8, the checks U ⊆ D ⊆ Z ∪ U, the residue mod b − 1) and
   say for each whether it sees the modulus only through N_x and the offset. The new modulus has a factor Q^(2δ),
   so x is fixed modulo b^(2δ): does any step need the low digits of x free, or p^(2s) and nothing else? Is
   N_x = B/((b − 1)·p^(2s)·Q^(2δ)) = b^(s−o(b)), and is the bound uniform in h as D6 uses it?
7. Why the window is independent of t on this family, from the cube expansion directly (the terms 3x²yB² and
   3xy²B), not through Lemma W.
8. Your own exact programs from the pinned definitions (digits of n² and n³ of n = x·B + y, nothing taken from the
   author's code): the whole of Theorem D's suffix side on instances that MEET the theorem's inequalities; the
   full predicate `JoinPasses` on outputs of the trial at a toy size with toy public data; one mutant per claim.

## Hand-back (at most 25 lines)

Failing steps first (or "none found"); the verdict on Theorem D; the answer to 4(d) in two sentences; the
conditions the result rests on; what you did not read or check; any slip against the rules. If the harness
declines the write of your report, return the report as text and say so.
