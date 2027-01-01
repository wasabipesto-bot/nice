# Brief S2L-A2-REFEREE (2027-01-01): two referees of `Z12/S2L-A2-MINOR.md` (the minor arcs and the assembly)

From the research coordinator. Two referees, independent of the author and of each other (neither reads the
other's files). Plan line 3 (S2L) of `PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md` first and keep to it.

## What is refereed

`Z12/S2L-A2-MINOR.md` (320 lines; programs and outputs `Z12/s2l-a2/`) claims, on top of `Z12/S2L-A1-MAJOR.md`
(the major arcs, refereed in `Z12/S2L-A1-REFEREE.md`, repaired today by the A2 author: the unrepaired text is
`Z12/s2l-a1/S2L-A1-MAJOR.before-repairs.md`) and of Theorem A of `DAN12/C10U/PROOF.md` (an explicit inverse
theorem for the top coefficient of a Weyl sum, cited):

- **Lemma B** (one band; n_max ≤ 2|J|; |A_b| ≥ |J|/(b − 1) − 1);
- **Lemma W** (a class sum above |J|/(bτ) puts the frequency in a box of A1 Lemma 2, with
  2^919·b⁴·τ^182 ≤ B) and with it the first half of **Theorem M**;
- **Lemmas P and Q** (the ℓ¹ masses of the test and of the model) and the balance, the second half of
  **Theorem M** (the minor part of D(F) is at most e^(−101b));
- **Theorem 20′**: for C₀ ≥ 10⁸, 0 < η ≤ 1/20, κ < 5/32, 0 < ρ ≤ min(2·10⁻⁶η, εη/8), every large b in F₂ and
  every test in the class, |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b); the partition of D into four pieces; the list
  of conditions (b1) to (b12) and its joint satisfiability; that this is the statement the proof's consumer needs.

If Theorem 20′ stands, the program will record that the sparse comparison for one common character at b = 2ℓ is
proved on paper. That is the one statement the existence line at these bases was waiting for, so the weight on
this referee round is high: a real defect found now is worth far more than agreement. Do not invent one either:
where a step is right, say why. Nothing about the existence of nice numbers is claimed by anyone, and what would
follow for existence is not yours to write.

## Referee A (the referee of the A1 report, resumed): line by line, with own derivations

1. **Before reading the proof of Lemma W:** from the statement of Theorem A at d = 3 and d = 2 alone, derive
   your own passage from the top coefficient to the pair (t₂, t₃) on a class n = X₀ + (b − 1)m, with your own
   exponents, in `Z12/s2l-a2-refA/FIRST.md`. Then compare with W0 to W6, exponent by exponent.
2. **Part 0:** compare the repaired A1 report with the before-repairs copy (`diff`) against your own C1 to C4:
   every correction applied as you stated it, nothing else changed.
3. **Every lemma and step of the A2 report** (Lemma B (i) to (iv); W0 to W6; the first claim of Theorem M;
   "what is summed"; Lemmas P and Q; the balance; §2.2; §2.3 including the bound on ln C; §2.4; §2.5): one
   verdict each, PROVED AS STATED / PROVED WITH A CORRECTION (state it, and whether Theorem 20′ survives) / GAP /
   FALSE (a counterexample).
4. **Own computations:** Lemma B exactly at real bases (big integers: every b in F₂ up to a few hundred: the
   band, n_max against |J|, |A_b| against the bounds, the admissible classes); the identity of W5 and the
   inequalities of W0 to W6 on random instances with exact rationals; your own evaluation of (b1) to (b12) at the
   consumer's constants (extend your threshold script), including whether each condition, once true, stays true;
   Lemma Q's decomposition of the model numerically at a toy size.
5. **Mutants:** drop (b10) (short classes), take a frequency at a box edge, take a rational pair whose lcd
   exceeds B slightly, replace the phased core masks in Lemma Q by a non-phased one: say which statements then
   fail.

## Referee B (fresh): the whole chain as one proof, and an independent partition test

1. **Read as one proof**, in this order: the statement of Theorem 20′; A1 Part 1 and the statements of A1
   Lemmas 1, 2, 4, 12, Theorem 3, Corollary 3A (as repaired); then the A2 report in full; then the proofs in A1
   that A2 leans on where an interface is in doubt. Hunt for defects at the **interfaces**: is every object the
   same on both sides (the frequency set, the boxes and their centres, Ĉ and N, the normalisation by |A_b|, the
   band, D_B against A1's S_B, the classes 𝒞(ρ) and 𝒞*(ρ), G, w, v, B, H, τ)? Is every hypothesis of a cited
   item true where it is used (Theorem 3 at κ′ with its own ε and ρ-range; Corollary 3A's C₀; Lemma 4's (b7);
   Lemma 2's cover for pairs whose lcd is not coprime to b − 1 or to b; Lemma 12 for the model's core masks)?
   Is anything bounded twice or not at all (the errors of Steps 3 and 4; frequencies in no piece)?
2. **Theorem A as used:** check the numbers cited at d = 2 and d = 3 against the recursion of
   `DAN12/C10U/PROOF.md` §0.2, and read its proof (§1) for d ≤ 3 with the constants in hand. It was read four
   times before; say what you checked and anything that does not close.
3. **An independent partition test:** your own program, not modelled on the author's `t1_partition.c` (do not
   read that file before yours runs): at a toy configuration the author did NOT use (another b in F₂ or other
   toy G, w, B, H), compute D(F) directly and as the sum over frequencies split into cleared, Case A, Case B and
   minor by your own reading of Lemma 2's boxes; every frequency in exactly one piece; the sums agree to
   rounding. Two tests in the class at least, one with exceptional positions.
4. **The rate and the consumer:** the arithmetic of §2.5 against `Z12/S2L-R1-CONSUMER.md` (the entropy
   condition, natural logarithms, the split at ρ/2), and whether the class for which Theorem 20′ is proved
   contains the consumer's for the ρ it would use.
5. One verdict per item, in the same four categories as referee A.

## Sources (read only)

Both: the A2 report and `Z12/s2l-a2/`; the A1 report, its before-repairs copy and `Z12/s2l-a1/`;
`Z12/S2L-A1-REFEREE.md`; `DAN12/C10U/PROOF.md` (§0.2, §1, Appendix A); `Z12/S2L-R1-CONSUMER.md`;
`Z12/N9-SPARSE-COMPARISON.md`; `Z12/N10-ASSEMBLY.md` §4. For a definition, the proof's Lean text on ivory under
`~/projects/nice/scratchpad/2026-12-nice1-port/work/tree14/` (read only; nothing copied out beyond single
statement lines). The outside model's sketch is not to be read before your verdicts are written. Referee A does
not read `Z12/S2L-A2-REFEREE-B.md` or `Z12/s2l-a2-refB/`; referee B does not read `Z12/S2L-A2-REFEREE-A.md`,
`Z12/s2l-a2-refA/` or `Z12/s2l-a1-ref/`.

## Rules

- Machines: computations longer than a few seconds run on the M4, with the access, the folder and the busy-count
  command that the prompt of this leg gives; at nice 19, one process at a time; start a run detached with a marker
  file at its end and look for the marker by `ls`, never by a wait loop. On ivory only runs of seconds, under
  `timeout 20`, nice 19, nothing under /tmp or /dev/shm. No Lean, lake, cargo or npm anywhere. No network. Every
  tool call under ten minutes with an explicit timeout.
- Labels on your own claims: **[V]** proved by you in full or verified by an exact computation (say which);
  **[R]** read and agreed, not checked line by line; **[J]** judgement. Say plainly what you did not check.
- Your report must be fit to be published as it stands: mathematics only; no path of the port folder, no login
  name or home path, no model name, no name of a `Z12/` file beginning with "N13".
- Nothing is pushed, published or sent anywhere. Do not start another agent. Edit no file that is not yours.

## Deliverables

Referee A: `Z12/S2L-A2-REFEREE-A.md`, folder `Z12/s2l-a2-refA/`. Referee B: `Z12/S2L-A2-REFEREE-B.md`, folder
`Z12/s2l-a2-refB/`. Each report at most 300 lines: the verdict first (does Theorem 20′ stand as stated; if not,
what stands); the table of verdicts; every correction, gap or counterexample in full; the computations and
mutants with their outcomes; what the record may state and what it must not; what was not checked. Programs and
outputs text only, no file above 100 kB, no empty files. Hand back at most 25 lines.
