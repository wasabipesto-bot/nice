# Brief S2L-C1 (2027-01-01): from the sparse comparison to existence at b = 2ℓ: the exact chain, what is still missing, and the shortest plan to close it. A reading and design leg

From the research coordinator. One reader (the reader of S2L-R1, resumed). No computation beyond seconds, no Lean
compile, no machine besides ivory. Read `TOOLS/IVORY-RULES.md` again and keep to it. This report is internal: it is
not published, so it may name any file of the program; it still carries no login name, no home path, no model
name, and quotes the outside Lean package by declaration names and single statement lines only.

## What changed today

The statement that the existence line at b = 2ℓ was waiting for is now written and refereed, on paper:

**Theorem 20′** (`Z12/S2L-A2-MINOR.md` §2.1; major arcs `Z12/S2L-A1-MAJOR.md`; referees `Z12/S2L-A1-REFEREE.md`,
`Z12/S2L-A2-REFEREE-A.md`, `Z12/S2L-A2-REFEREE-B.md`; both reports are being repaired for one gap in the proof
that the referees closed, the statement is unchanged). Let C₀ ≥ 10⁸, 0 < η ≤ 1/20, 0 < κ < 5/32,
κ′ = (κ + 5/32)/2, ε = min(5/32 − κ′, 1/10), 0 < ρ ≤ min(2·10⁻⁶η, εη/8). For every b in
F₂ = {2ℓ : ℓ an odd prime, ℓ ≢ 3 mod 5} beyond a threshold b₀(C₀, η, κ, ρ), and every test F whose masks off a set
T, |T| ≤ ρb, are phased characters (one per position allowed; on T arbitrary masks of modulus at most 1):
|D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b), with G = ⌊3η⌊(b+3)/5⌋⌋. So |D(F)| ≤ e^(−c₁b) for every
c₁ < (0.6κη − ρ/2)·ln 2 and large b. It rests on Theorem A of `DAN12/C10U/PROOF.md` (on paper).

Your own report `Z12/S2L-R1-CONSUMER.md` found that the consumer needs the common-character comparison only at a
budget e^(−c₁b) with c₁ > H(ρ/2) + (ρ/2)·ln 2, with `near_bound`, `common_of_split`, `common_of_character`
restated with a budget parameter, which nobody has written. `Z12/N10-ASSEMBLY.md` (entry Z12.12, re-based by
Z12.13) gave the conditional statement "sparse comparison over F₂ ⇒ every large b in F₂ has a nice number" on
paper, with its 25 steps and their status as of 2026-12-27. Since then the proof was compiled with its base family
as a parameter (the N13 legs: `Z12/N13-DESIGN.md`, `Z12/N13-LOG.md`, and what they name; entries Z12.19, Z12.20).

Nothing about existence at b = 2ℓ is claimed today. Your leg says exactly what a claim would rest on.

## Questions (answer each; limits first)

- **Q1. The interface.** In the Lean text's own terms (the tree with the family parameter), which declaration
  would Theorem 20′ discharge at Φ = F₂, restated at which budget? Write the restated hypothesis as an exact
  statement, with its quantifiers in order (which of p, the density, the rate, the threshold, the test are chosen
  by whom). Then prove on paper, line by line, that Theorem 20′ implies it, or say exactly where it does not:
  the order of quantifiers and the uniformity of the threshold; the range of η and of the proof's parameter p;
  the constant C₀; the class of tests (the Lean `Phased`, the masks on T); the functional and its normalisation;
  who chooses ρ and whether it may be taken at most 2·10⁻⁶η; the rate against the entropy condition.
- **Q2. The restatement.** The exact restated statements of `near_bound`, `common_of_split`,
  `common_of_character` and of every caller that must change, with the budget parameter. For each: does the
  compiled proof go through by a mechanical change (name the lines), or does it need a new argument (give it)?
  Where exactly does c₁ > H(ρ/2) + (ρ/2)·ln 2 enter? The many-small side over F₂ (`ManyEstimates` at density
  ρ/2, rate 100): is it compiled and base-general, a site, or on paper only?
- **Q3. The rest of the chain at F₂.** Take the 25 steps of `N10-ASSEMBLY.md` §3 and bring the table up to date:
  for every input of the existence statement at F₂ other than the sparse comparison, its status today, one of:
  compiled and general in the family parameter; in Lean for F₂; on paper and refereed (entry, number of
  referees); read once; not written. Say what the compile of the family-parameter tree changed (the weakest
  links (i) and (iv) of N10 §0).
- **Q4. The statement.** The strongest statement the record could make today about nice numbers at b = 2ℓ, with
  every hypothesis and its status, and the list of what a sceptical reader would have to check (each paper part
  with its size and how often it was refereed). Is anything on the path still OPEN, as opposed to written but
  not formalised or refereed only once?
- **Q5. The plan.** The shortest sequence of legs to (i) a written, refereed proof that every sufficiently large
  b in F₂ has a nice number (what must still be written, what needs a second referee); and (ii) a Lean theorem on
  the family-parameter tree of the form "for F₂: [named hypotheses, each an explicit Prop] → every large b in
  F₂ has a nice number", compiled and audited: which hypotheses would stay on paper (Theorem 20′'s conclusion in
  the restated form; the replacements at the other three places), which files change, how many lines, in which
  order. Use the measured rates of this program (a proving leg does 300 to 900 lines in 10 to 40 minutes on the
  compile machine); name every dependency on a machine or a person.

## Kill criteria (fixed now)

- **K9.** Some input at F₂ other than the sparse comparison is open, or false with no restatement that serves
  its consumer.
- **K10.** The consumer cannot use Theorem 20′ as proved (quantifiers, class, range of ρ or η, rate, constant,
  uniformity of the threshold), and no restatement of the consumer repairs it.

If either fires, say exactly where. If neither: the conditional statement in its exact form and the plan.

## Sources (read only)

Your own report; the five S2L reports named above; `Z12/N9-SPARSE-COMPARISON.md`, `Z12/N10-ASSEMBLY.md`,
`Z12/N10-REFEREE.md`, `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N7-CONSUMERS.md`, `Z12/N8-LOW-TRANSFER.md`,
`Z12/N11-ODD-FAMILY.md`, `Z12/READING-MATH.md`; `Z12/N13-DESIGN.md`, `Z12/N13-LOG.md`, `Z12/N13-B0-READING.md`
and the files they name; the entries Z12.9 to Z12.20 of `EXPERIMENTS.md`; item 3 of the high-value list in
`PUBLIC/OPEN.md`. The Lean text on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/` (read only;
nothing copied into the program directory beyond declaration names and single statement lines; longer quotations,
if you need them for the restated statements, go into a new file `s2l-c1-statements.md` in that port folder,
which is not synced, and your report points to it).

## Rules

- Labels on every claim: **[L]** read in the Lean text (name the declaration and file); **[C]** compiled (say by
  which leg, from the logs); **[P]** proved on paper here; **[R]** read in a report and agreed, not re-derived;
  **[J]** judgement. Say plainly what you did not read.
- On ivory only runs of seconds, under `timeout 20`, nice 19; nothing under /tmp or /dev/shm; no Lean, lake,
  cargo or npm; no network; every tool call under ten minutes with an explicit timeout. Do not start another
  agent. Nothing is pushed, published or sent. Edit no file that is not yours.

## Deliverable

`Z12/S2L-C1-CHAIN.md` (at most 250 lines): the verdict first (did K9 or K10 fire; the one-sentence answer to Q4);
then Q1 to Q5 in order; then what was not read. Hand back at most 20 lines.
