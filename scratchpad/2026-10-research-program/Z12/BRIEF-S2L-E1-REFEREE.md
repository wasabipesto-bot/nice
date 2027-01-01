# Brief S2L-E1-REFEREE (2027-01-01): referee of `Z12/S2L-E1-EXISTENCE.md` (existence at b = 2ℓ from three inputs)

From the research coordinator. One referee, fresh, independent of the author. Plan line 5 (E2L) of
`PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md` first and keep to it.

## What is refereed

`Z12/S2L-E1-EXISTENCE.md` (250 lines; checks in `Z12/s2l-e1/`) claims **Theorem E**: every sufficiently large
b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) has a nice number, with the count at least 11/25 of the main term, GIVEN
three inputs: (H1) Theorem 20′ of `Z12/S2L-A2-MINOR.md` (the sparse comparison for phased characters off a small
set); (H2) Theorem N8 of `Z12/N8-LOW-TRANSFER.md` (the low transfer in a weighted form); (H3) the outside Lean
existence proof compiled with its family of bases as a parameter (entries Z12.19, Z12.20 of `EXPERIMENTS.md`).

You do NOT referee (H1) or (H2): other referees have them (take their statements exactly as written). You referee
everything the report adds: that F₂ is a base family (Part 1); the restated field and the proof that Theorem 20′
implies it (Part 2, Proposition 2.1); the consumer at a budget (Part 3, Lemmas 3.1 to 3.4); that the compiled
transfer predicate is false at b = 2ℓ and the exterior through N8 (Part 4, Propositions 4.1 and 4.2); the
assembly and the closing chain (Part 5). Most of these are statements about what the compiled Lean text says and
does: check them against the Lean text itself, declaration by declaration.

If Theorem E stands, the program will have, on paper, the first existence statement at bases with a small
prime-power component. The weight on this round is high: a real defect found now is worth far more than
agreement. Do not invent one either: where a step is right, say why. Nothing is claimed by the program today.

## Method

1. **Before reading any proof in the report:** read its statements only (Theorem E; the field of Part 2; Lemmas
   3.1 to 3.4; Propositions 4.1, 4.2; the table of Part 5). Then, from the Lean text, write
   `Z12/s2l-e1-ref/FIRST.md`: (i) how the compiled chain from the sites to the two targets reads the sparse side
   (which declaration, at which parameter p, and where p's η comes from) and what the weakest hypothesis is that
   would still give the discrepancy bound; (ii) what the comparison functional is, from its definition, as a
   formula; (iii) your own bound for Σ_(|S| ≤ σb) 2^|S| and your own plan for the near case at a budget e^(−c₁b);
   (iv) from the definitions of the transfer predicate and of the active count, whether the predicate can hold
   at b = 2ℓ; (v) from the statement and body of the exterior's independent bound, what the step h₁ asserts and
   what reads the transfer predicate.
2. **Then line by line.** One verdict for each item (Part 1; Proposition 2.1 (a) to (g); Lemmas 3.1 to 3.4 and
   the list of replacements; Proposition 4.1; the paragraph on 0.035 against 2/1000; Proposition 4.2 (i) to
   (vi); every row of the table of Part 5; the closing chain): PROVED AS STATED / PROVED WITH A CORRECTION (state
   it, and whether Theorem E survives) / GAP / FALSE (a counterexample).
3. **Points to attack first.**
   - **Every η.** The proof takes η from an existential, so Proposition 2.1 needs Theorem 20′ at every η in
     (0, 1/20], with κ = 1/8 and ρ = 10⁻⁶η²: in particular that the conditions (b1) to (b12) of
     `Z12/S2L-A2-MINOR.md` hold for all sufficiently large b at every such η and ρ, with a threshold that does
     not depend on the test. The second report checked this on a grid at three values of η. Decide it from the
     form of each condition: a proof for each, or the condition that fails and at which η.
   - **Quantifiers and the parameter p.** Is the field exactly what the compiled chain needs at the p it uses
     (the same p in the mixing statement, in the discrepancy, in the far and many-small estimates)? Is anything
     about p used that the field does not give (C₀ equal to the rate constant, the range of η)?
   - **The class and the functional.** The Lean `Phased` against the class of Theorem 20′; masks on T; positions
     of both words; the set A_b; the functional against D of the first report (its Part 1), from the definitions.
   - **Lemma 3.2 and 3.3.** The three cases of the expansion (including |S| small with S meeting T); the use of
     hypothesis (i) on T ∪ S; the constants of Lemma 3.3 (c, ρ₁, N) against the exact statement of the compiled
     common estimate; the hypotheses of the compiled many-small and far estimates at the density and rate used;
     the compiled near decomposition and what it needs.
   - **Proposition 4.1.** The Lean definitions of the transfer predicate and the active count, read exactly; the
     triple and the pair chosen; the count.
   - **Proposition 4.2.** Every compiled declaration used, with its exact hypotheses (the high law's size
     conditions; the guard; the start lemma at q = ℓ and its depth condition at every depth from 974 to 1152;
     the decoupling); that the step h₁ is the only reader of the transfer predicate on the path; N8's hypotheses
     against what is supplied (take N8's statement from its §4, exactly).
   - **Part 5.** That no other declaration on the path from the sites to the targets needs a property of the
     family beyond membership and the three fields (the report relies on a census recorded in Z12.19: say what
     you checked yourself).
4. **Own computations** (your own programs; small): the rate arithmetic of Proposition 2.1 at several η down to
   very small values; Lemma 3.1 at small b by enumeration; the count of Proposition 4.1 by brute force at bases
   and exponents the author did not use; the depth arithmetic.
5. **Last:** you may then read the author's `Z12/s2l-e1/` outputs and compare.

## Sources (read only)

The report and its folder; the two S2L reports (statements and the parts the report cites: the first report's
Part 1, the second report's §2.1 to §2.5); `Z12/N8-LOW-TRANSFER.md` §0, §1, §4; `Z12/S2L-R1-CONSUMER.md`; the
entries Z12.10 to Z12.21 of `EXPERIMENTS.md`. The Lean text on ivory under
`~/projects/nice/scratchpad/2026-12-nice1-port/` (read only: the tree and the family patch after its last leg;
nothing copied out beyond declaration names and single statement lines). Do not read `Z12/S2L-C1-CHAIN.md` or any
file of draft statements in the port folder before your verdicts are written: they are an earlier reading that
the author was given as a lead and departed from in two places.

## Rules

- On ivory only runs of seconds, under `timeout 20`, nice 19, nothing under /tmp or /dev/shm. No Lean, lake,
  cargo or npm anywhere. No network. No other machine is needed; if a computation needs more than seconds, say so
  and hand back with the question. Every tool call under ten minutes with an explicit timeout.
- Labels on your own claims: **[V]** proved by you in full or verified against the Lean text or by an exact
  computation (say which); **[R]** read and agreed, not checked line by line; **[J]** judgement. Say plainly what
  you did not check.
- Your report must be fit to be published as it stands: mathematics only; no path of the port folder, no login
  name or home path, no model name, no name of a `Z12/` file beginning with "N13", and not the earlier reading.
- Nothing is pushed, published or sent anywhere. Do not start another agent. Edit no file that is not yours.

## Deliverable

`Z12/S2L-E1-REFEREE.md` (at most 250 lines): the verdict first (does Theorem E follow from (H1), (H2), (H3) as
the report says; if not, what stands); the table of verdicts; every correction, gap or counterexample in full;
the "every η" point with your proof or counterexample; your computations; what the record may state and what it
must not; what was not checked. Programs and outputs in `Z12/s2l-e1-ref/` (text only, no file above 100 kB, no
empty files). Hand back at most 25 lines.
