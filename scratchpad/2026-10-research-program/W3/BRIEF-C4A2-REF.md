# Brief for the two referees of `W3/C4-A2.md` (conjecture 4: the three remaining events of C4.44 §5 under a match)

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. Two referees work separately and do not
read each other's files. **Referee A:** report `W3/C4-A2-REFEREE-A.md`, files `W3/c4a2/refA/`, M4 folder
`~/claude/c4a2-refA/`. **Referee B:** report `W3/C4-A2-REFEREE-B.md`, files `W3/c4a2/refB/`, M4 folder
`~/claude/c4a2-refB/`. Each report at most 250 lines. You edit nothing else. Your prompt says which referee you are.

**You are asked to break it.** A failing step, a hypothesis that nothing satisfies, a counterexample at any size, a
cited statement that does not say what the report takes from it, a constant that is wrong: report that first, in the
first lines.

## What is claimed (the report is the authority; read it as your part below says)

`W3/C4-A2.md` (255 lines, one author, read by nobody else) writes out the three events that the contributed suffix
sampler (C4.44: `~/projects/niceness-conjectures/contrib/lumen/low-sampler/NOTES.md`, called S, read only) sketches
in its §5 (lines 417 to 505), for one fixed good completed root, conditionally on a match of the public permutation
with the private schedule: (E1) line fractions for the four type pairs, q ≤ τ_i(P₁)τ_i(P₂) + 10ε; (E2) remaining
counts within ε of ρ_i, σ_i; (E3) prefix triple tests, L(Z) ≤ (z/b)³w + 3ε; and all three together with the bin
event (E0) of C4.60 (`contrib/lumen/matched-bins/NOTES.md` §2) except with probability
Φ ≤ 2Q·(199/200)^⌊p/1000⌋ + 7·b^24·exp(−p^(4/5)/4). Its tools: Lemma 0 (the exact conditional law), Lemma 1 (the
proportions of a line in the categories R_i, C from the good-root property), Lemma 2 (independent colours
conditioned on two counts, cost (m + 1)(|C| + 1)), Lemma 3 (bounded differences, cited), Lemma 4 (atoms of the prefix
tests). It says three statements of S §5 are corrected in form only, and that C4.60's bound (1) and D6 of C4.55
(`W3/C4-FW.md`) keep everything.

**Why it matters, and why you must be hard on it.** If it stands after both of you, the record gets one entry and
item A2 of target A of the open-items file (`PUBLIC/OPEN.md`, section 2) closes as a written item: the last sketched
step under C4.60's joint bound would be written out. Nothing of that is recorded unless both of you find no failing
step, and then only at the level "written, read twice here, conditional on the cited estimates". Neither outcome
decides conjecture 4, which is OPEN, and neither raises C4.55 above "on paper, conditional, asymptotic, read here
only, by no person". No stronger word about conjecture 4 appears in your report.

## Common to both

1. Read first: this brief; `TOOLS/IVORY-RULES.md` in full; the section "Rules" of `W3/BRIEF-C4A2.md` (it binds you
   too, with your own report, files and M4 folder in place of the author's; one computing process of yours on the
   M4 at a time).
2. Marks on every statement of yours: [P] proved by you in writing, [L] read elsewhere (place and line), [C] computed
   by your own program (file; exhaustive or not), [J] judgement. A step you did not check is listed as not checked.
3. For every [P] item of the report (Lemmas 0, 1, 2, 4, Propositions E1, E2, E3, Proposition 4, the consequences of
   §3.5, the corrections of §3.6) a verdict (holds / holds with a correction, which / fails / not checked), and at
   the end **the sentence the record may state**, with every condition it rests on, and the weakest link.
4. Points both of you settle, each on your own:
   (a) **What a good root gives.** Read S §2 "Notation for simultaneous tests", §3 to its display (3) and §3.3, and
       §4 (lines 142 to 416). At which times and for which deadline choices does (3) bound |H − u|, with which ε?
       Does it cover the four values H(i,i), H(i,s), H(s,i), H(s,s) that Lemma 1 combines, for every line and every
       1 ≤ i ≤ s − 1, on the completed root? Is the centre of these line tests w·λ_(j₁)·λ_(j₂) as Lemma 1 takes it?
   (b) **The line the trial uses.** S §2 (lines 99 to 127): is the pair of new letters at depth i, as t runs over
       the p children, one of the lines of S §4 (two bins, the second quotient an affine function of the first with
       slope 3 mod p), for every earlier root and with all carries? The report cites this and does not check it.
   (c) **The pool.** Is the trial's pool at depth i, divided by p, exactly the report's q(P₁, P₂) (availability =
       unused and of the requested type, distinct, nonzero), with nothing else in the slot tests?
   (d) **The constants**: 4ε + 3/p in Lemma 1; 5ε + 4/p and 10ε in E1; 8/p; ε and the 1/b in E2; (√b + 14)/b, 12,
       √b + 1 and 6/√b in Lemma 4 and E3; b^23; the counts in Φ₁, Φ₂, Φ₃ and the 7·b^24; 13ε and 1.3 in §3.5.
   (e) **What S §6 and §7 take from §5.** Read S §6 (lines 507 to 557) and the passage of §7 that uses the triple
       tests: does display (9) need any event beyond (E0) to (E3) as the report states them (which side of (E2),
       which depths, i = 0 and the forced pair)? Does C4.60 §3 (lines 145 to 178) use them as the report says?

## Referee A (follows the text)

5. Read `W3/C4-A2.md` whole, then every cited place at its source (S lines given above; the prefix-sampler notes
   `contrib/lumen/prefix-sampler/NOTES.md` §4 with its displays (7) and (8) and the bound P proves on the atoms;
   C4.60 §2 and §3). Check every step of every proof, every inequality with its range (b ≥ 100, b ≥ 196, p > 5,
   p ≥ 10^30), every quantifier, and each of the six corrections of §3.6 against S's own words.
6. Lemma 2 in particular: the identity Pr[· | match] = P_ind[· | |V| = a, |T₀| = k] for the JOINT (V, T₀), the mode
   fact with its edge cases (a = 0, a = m impossible or not, κ = 0 or 1 impossible or not), and whether each event
   is a function of what the lemma allows ((V, T₀) for E1 and E2; Z for E3: is Z's cost right?).
7. Lemma 3 at its source if you can reach the statement from memory of the literature only, say so and state the
   inequality you rely on; check that the one-sided and two-sided forms are used correctly.
8. Your own exact recomputation of the report's numbers where they are cheap (the constants above; the value of
   ln Φ at p = 10^30 for Q = p^6 and Q = p^1000 in exact or interval arithmetic), and at least one of the author's
   small cases redone with a program of your own (not the author's code).

## Referee B (from the foundations)

5. **Before you read §3 to §5 of the report**, read S §1, §2, §4 and §5 (lines 14 to 157 and 361 to 505) and only
   lines 28 to 63 of the report (its setting), and write `W3/c4a2/refB/FIRST.md` (one page): your own statement of
   the conditional law under a match, your own formula for the mean of q for each of the four type pairs, your own
   plan for the concentration with the cost you expect, and the first place you expect the sketch to fail. Then
   read the whole report and compare, statement by statement.
6. **Real instances, your own programs** (the author used synthetic lists E that are not roots): at toy sizes that
   allow it (for example p = 7 or 11 with a small Q prime to p and 10 | pQ, so that s = pQ/10 is small), run the
   ACTUAL trial of S §2 from the definitions (roots u mod p^s with u ≡ 2 mod p, the two words
   Q^i·(Q^(−i)·u^k mod p^i), k = 2, 3, low positions first, square before cube), and check exactly: (b) above (the
   children at depth i trace a slope-3 line between two bins, on every root reached, carries included); (c) above
   (pool size = p·q(P₁, P₂) under a match, on completed roots); Lemma 0 by exhaustive enumeration over permutations
   and schedules for one completed root at the smallest size, or by exact counting where enumeration is too large;
   the exact conditional mean of q for the four type pairs against τ₁τ₂ plus Lemma 1's slack computed on that real
   line; the signs the report claims for the without-replacement terms. Say what is exhaustive. A toy size is
   outside S(1): these runs test the statements of the law, the line and the mean, not the asymptotic range.
7. Lemma 4 from P's displays (7) and (8) directly, with your own count, and its numbers on tests of your own.
8. One mutant per proposition that must fail (for example: the mixed-type correction with the wrong sign; the
   count (E2) with T₀ left out; the triple mean with (z/b)³ replaced by (z/|C|)³·w; the line fraction without the
   deletion of E_i).

## Hand-back (at most 25 lines)

Failing steps first (or "none found"); the verdict on each of E1, E2, E3 and on Proposition 4 with its Φ; the
answers to 4(a), (b), (c) and (e) in one sentence each; the conditions the result rests on; what you did not read
or check; every slip against the rules; the line count of your report. If the harness declines the write of your
report, return the report as text and say so.
