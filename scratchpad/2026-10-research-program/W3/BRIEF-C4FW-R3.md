# Brief for the third reader of `W3/C4-FW.md` (Theorem D): the two inputs that one referee each has read, and their joint use

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. **Your report:
`W3/C4-FW-REFEREE-C.md` (at most 200 lines); your files: `W3/c4fw/refC/`.** You edit nothing else. You start no
agents. Rules: `TOOLS/IVORY-RULES.md` in full and the section "Rules" of `W3/BRIEF-C4FW.md` (they bind you, with your
own report and folder; M4 folder `~/claude/c4fw-refC/` if you compute at all, at most two processes, the busy count
first; a detached run is looked at ONCE, when due; no background sleep or timer on ivory).

## Where things stand

Theorem D (`W3/C4-FW.md` §3) claims the whole window of the pinned join at cost 2^(−o(b)) for one fixed pair, on
the family y = Q^(s−δ)·η, x ≡ h (mod p^(2s)·Q^(2δ)). Two referees read it (`W3/C4-FW-REFEREE-A.md`,
`W3/C4-FW-REFEREE-B.md`): no failing step; the core (Lemma W, facts (a) and (b), D1 to D5, the pass equivalence,
C4.44 §9 with every position tested) was derived and computed by both. The author is entering their corrections
as dated notes now; if the file changes under you, that is why, and the notes say nothing the two reports do not.

**Two load-bearing inputs were each read at their source by ONE referee only**, and their joint use by neither as
a whole. That is your job. If either input does not say what Theorem D takes from it, or the joint bound does not
follow, report that first, in the first lines. You are asked to break it.

- **Input S (suffix side; read by referee A only).** Theorem D needs: on the event its lower bound sums over, EVERY
  bin (residue class mod Q, p letters) holds at least ⌈.03p⌉ letters of T ∖ E(y). Referee A's finding: this is not
  a property of every match of C4.44; it holds on every seed counted in C4.44 §6's lower bound (a matched seed
  satisfying §5's concentration), and that mass is still 2^(−o(b)). Source: the contributed notes
  `~/projects/niceness-conjectures/contrib/lumen/low-sampler/NOTES.md` (read only) §2 (lines 99 to 157), §5 (417 to
  506), §6 (507 to 558), §8 (616 to 677), and the statements in `ShiftCount.lean` beside them; the checks
  `contrib-checks/pr220/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`.
- **Input P (prefix side; read by referee B only).** Theorem D needs the prefix sampler of C4.43 with C4.44 §7's
  changes on the progression x ≡ h (mod p^(2s)·Q^(2δ)), with success at least 2^(−o(b)) uniformly in h for suitable
  public data. Referee B's finding: the modulus enters only through N_x = B/((b − 1)·p^(2s)·Q^(2δ)) and the offset;
  the transfer needs N_x ≥ b^(0.7606·s), which at this modulus asks about log_p Q ≥ 22. Source:
  `~/projects/niceness-conjectures/contrib/lumen/prefix-sampler/NOTES.md` §1 to §8, the low-sampler notes §7 (559
  to 614), the checks `contrib-checks/pr218/CHECK-A.md`, `CHECK-B.md`.

## What you do

1. **Order, for your independence.** Read `W3/C4-FW.md` whole (its §3 is the claim). Then, BEFORE you read section
   B of referee A's report or item 6 of referee B's, go to the sources and write `W3/c4fw/refC/FIRST.md` (at most
   one page each): your own answer on Input S and on Input P. Only then read the two reports and compare.
2. **Input S.** (a) What exactly is the event that C4.44 §6's lower bound sums over, and with what total mass?
   (b) Is the per-bin lower bound a property of every seed in that event, for every bin, with E the set E(y) of
   the suffix that the seed produces? Quote the lines. (c) Is "at least .03p" proved there or asserted: which
   estimate gives it (the concentration under the match conditioning), and was that estimate read by the checks
   of pull request 220 (which lines of which check)? (d) Theorem D's step (1) runs C4.44's low-word trial and then
   uses the suffix Q^(s−δ)·η with η ≡ Q^δ·η′ (mod p^s): is its success event the same event with the same mass
   (the low words are equal by D2; does anything in §2 to §6 use more of the suffix than its root mod p^s: the
   residue mod b − 1, a size condition, the public bin check)? (e) C4.44 §8 used the bound at o(b) positions
   through `shifts`; Theorem D uses it at all s positions, s − 3δ of them through the suffix's own digits and 3δ
   through the shift: does the bound as §5 and §6 give it cover a use at EVERY position, in bins that depend on
   the suffix's own later choices (zone L: the bin of position i is fixed by earlier choices; the suffix then
   picks inside it)? Is there any adaptivity problem: the suffix's choices at depths ≥ s change neither E(y) nor
   T, so the bin contents are fixed once step (1) is done: confirm or refute.
3. **Input P.** (a) List, from the prefix-sampler notes §1 to §8 and low-sampler §7, every place where the modulus
   or the progression enters, and say for each whether p^(2s)·Q^(2δ) can replace p^(2s). In particular: the grid and
   its offset; the size parameter and every inequality on it (find them all, with constants); the schedule of
   resolved levels; any step that uses that the modulus is a power of p, or coprime to Q, or that the low digits
   of x are free; the residue mod b − 1. (b) Recompute the threshold on log_p Q that these inequalities impose at
   the new modulus, with δ/s ≈ 2/(log_p Q + 3), and say along C4.44 §9 step 1's schedule (lines 696 to 706: L, p,
   Q, A = 2L) from where on it holds. (c) "Uniformly in h": for which public data, and is "suitable" a property
   that the suffix-side event of Input S implies or is independent of?
4. **The joint use (D6).** Write the joint probability bound yourself, from the order of the draws: public data
   (permutation, markers, background, residue, the bin check, h uniform mod p^(2s)·Q^(2δ)); private suffix; private
   prefix. The suffix reads h_p mod p^(2s−3δ); the prefix reads all of h; the top 3δ base-p digits of h_p are used
   as randomness for the top window positions while the prefix bound must hold for the same h. Is
   Pr[both] ≥ (min over suitable public data and all h of Pr[PRE]) · E[1_suitable · Pr[SUF⁺]] valid, and is the
   second factor at least 2^(−o(b)) with the zone-T factor .03^(3δ) inside the expectation over h? Does the public
   bin check or the suitability condition correlate with h? Is every o(b) uniform in the fixed pair (U, V)?
5. **The regime.** Do C4.44's standing assumptions (its (1)), C4.43's, and Theorem D's (3δ < s, 2(s − δ) ≥ s, the
   threshold of 3(b)) hold together eventually along the schedule of §9 step 1? Name the first L from which each
   holds, and the size of d that L needs.
6. **Verdict**: for Input S, Input P and the joint bound each: holds as Theorem D uses it / holds with a
   correction (which) / fails / could not be settled (why). Then the sentence the record may state about what has
   now been read twice and what has been read once. Marks on every statement of yours: [P] proved by you in
   writing, [L] read elsewhere (place and line), [C] computed, [J] judgement. A step you did not check is listed as
   not checked. Nothing here proves or refutes conjecture 4.

## Hand-back (at most 20 lines)

Failing steps first (or "none found"); the three verdicts; where you differ from referee A or B; what you did
not read; any slip against the rules. If the harness declines the write of your report, return it as text.
