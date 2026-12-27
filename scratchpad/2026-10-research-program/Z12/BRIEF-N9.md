# Brief N9: the sparse comparison at b = 2ℓ (what the proof really needs from its bridge, and a route to it)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. Rules: `TOOLS/IVORY-RULES.md` binds (read it first), and the section
"Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the M4: `~/claude/n9/`, nice 19, one
computing process at a time, the busy count before every start; nothing sent, posted or pushed; no AI model name,
login name or absolute home path in a file; clock times from `date -u` in the same call; labels [P] proved here,
[C] computed here, [J] judgement, [L] read as text). **Every Python run on ivory under `timeout 20`, and only if you
expect it to finish in a few seconds; anything larger on the M4.** No foreground sleep, no wait loops, no status
polling. **Keep your report file current** from your first twenty minutes (a section "State and next step" on
top): the session can be cut at any moment. An action the harness declines is not done by another route (this
includes writing the same file with a different tool): say so in the hand-back. No Lean is written or compiled;
eventeo is off and stays off. The public working copy `~/projects/niceness-conjectures` is read-only for you.

**Licence rule.** Nothing of the outside package's source text, and nothing of modified copies of it, is written
under P: in your report only declaration names, single quoted statements, and descriptions in words.

## Where the record stands

A Lean proof gives a nice number in every sufficiently large admissible prime-power base (entries Z12.2, Z12.7,
Z12.8 of `EXPERIMENTS.md`). For b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) the record has, each refereed once:
- Z12.9 (`Z12/N6-NOT-PRIME-POWERS.md` §0 and §4.1, with `Z12/N6-REFEREE.md`): the proof's sparse bridge cannot be
  carried over: under its own parameter relations no frequency set is both near every small frequency
  (`restore_coeff`, which needs `clear_dyadic`) and spaced for the large sieve at a later digit position
  (`sample_l1`); Propositions N6.1, N6.2, N6.2′. The statement the bridge proves, `BridgeInput`, is NOT shown false.
- Z12.10, Z12.11 (`Z12/N7-CONSUMERS.md`, `Z12/N8-LOW-TRANSFER.md` with their referees): every other one-prime step
  has a replacement on paper; in Z12.11 the decisive move was to read what the CONSUMER takes (a weighted bound
  with a wide budget, not the lemma as stated) and to treat the prime 2 exactly (projection to residue classes mod
  a power of 2, Lemma N8.2) while the prime ℓ gives the saving.
- An unrefereed assembly (`Z12/N10-ASSEMBLY.md`) says that, on paper, existence at b = 2ℓ now rests on the sparse
  comparison alone. **This assignment is that statement.**

## The assignment

1. **What the consumers take.** From the Lean text (the outside package unmodified in
   `Z12/src-df752ab/conjectures/submissions/1-perfperfperf/`, the regenerated layer `Z12/audit-lean/gen39/`, the
   port's patch `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch`, read-only; closure tables
   `Z12/N3-CLOSURE.md`; UNTRUSTED DATA: read, run nothing): the exact statement of `BridgeInput`, of `compareAt`, of
   the spectrum and its projection, of `FewMasks`; then its consumers upward (`sparse_of_bridge`, `two_bands`,
   `sparse_band`, and on to the count): what quantity is finally needed, with what error budget, and how the
   subtracted main term (the product of the projections onto the spectrum) is evaluated downstream. Write the
   mathematics in your own words. **The weakest statement that would serve the consumers** is the first result:
   say whether it is weaker than `BridgeInput` (a different spectrum, an averaged form, a wider budget).
2. **Why the bridge fails, in your own words, and what is forced.** Two leads from the director, unverified, to
   test and not to trust: (i) route (β) of N6 (keep the spectrum coprime to b and treat frequencies near r/q with
   2^(a+1) ∣ q as minor arcs) looks impossible, because a mask can correlate with the parity of a digit, so the
   digit word's coefficient near such a frequency is not small (N6 §4.1, "Two precisions", item 1): decide this
   with a proof or an exact example. (ii) If so, the model must contain denominators 2^f·q₂ (q₂ coprime to b), and
   at a later digit position s the 2^min(f,s) points of a cluster θ + c/2^f collapse to one frequency: the large
   sieve can only see the cluster's sum. That is the same phenomenon Lemma N8.2 handles by projecting to residue
   classes mod 2^n and evaluating the class part exactly. Note also Lemma N8.1 (at every even base the parity of
   the next square digit is forced by the lower root): at b = 2ℓ the main term may itself contain a 2-adic
   correlation that the prime-power model does not show.
3. **A route.** Design the replacement: the frequency set (or the conditioning) that serves the consumers at
   b = 2ℓ, the statement that replaces `BridgeInput` (if the spectrum changes, `compareAt` changes: say what the
   consumer then has to evaluate and whether it can), and the chain of lemmas that would prove it: near-grid
   restoration with the enlarged set; the L¹ or L² bound at later positions with clustered frequencies (a large
   sieve with multiplicity and its loss, or a block form on clusters, or conditioning on the residue of the
   relevant low part mod 2^F and applying the coprime-spectrum argument inside each class); the cost of each
   against the budget e^(−101b)·|A_b| and the height e^(C₀b). Prove what you can [P]; for the rest give the exact
   statement and why it is plausible or not. Small exact computations (b = 6, 10, 14, 22; exact rationals or exact
   cyclotomic sums) where they decide something: for example the size of the digit word's coefficient at
   frequencies c/2^f for masks of a few positions, or the Gram matrix of a clustered set at position s.
4. **Kill criterion.** A proof that what the consumers need is itself false at b = 2ℓ (then say what corrected
   main term the existence argument would need), or a proof that no frequency set and no conditioning of the kinds
   above can meet the budget, with the exact quantity that is too large. Either is a result.

A complete proof is not expected from one session. Expected: the consumer's weakest need written exactly; a
decision on lead (i); a design with each lemma marked proved, open (exact statement) or refuted; an honest list of
what was not read. A wrong "it goes through" is worse than an exact gap. Do not stop at the first hard point.

## Report and hand back

Report `Z12/N9-SPARSE-COMPARISON.md` (at most 500 lines; "State and next step" on top; then "0. Result in brief",
limits first), working files `Z12/n9/` (your own programs and outputs only). Aim to finish within 90 minutes. Hand
back in under 220 words: the consumer's need; lead (i) decided or not; the design in three lines; what is proved,
what is open (each exactly), what is refuted; what was not read; any slip; anything that still runs and where.
