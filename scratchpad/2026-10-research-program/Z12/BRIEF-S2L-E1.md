# Brief S2L-E1 (2027-01-01): the written proof of existence at b = 2ℓ from its three inputs. An author leg

From the research coordinator. One author, fresh. Plan line 5 (E2L) of `PLAN-2026-12-27.md`. Read
`TOOLS/IVORY-RULES.md` first and keep to it.

## Where things stand

F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 mod 5, b ≥ 8}. Three things exist today:

- **(H1) Theorem 20′** (`Z12/S2L-A2-MINOR.md` §2.1, on top of `Z12/S2L-A1-MAJOR.md`): the sparse comparison for
  tests that are phased characters off a small set, at bases in F₂. On paper; refereed (reports
  `Z12/S2L-A1-REFEREE.md`, `Z12/S2L-A2-REFEREE-A.md`, `Z12/S2L-A2-REFEREE-B.md`).
- **(H2) Theorem N8** (`Z12/N8-LOW-TRANSFER.md`, entry Z12.11): the low transfer at b = 2ℓ in the weighted form that
  the exterior step takes. On paper; one referee (`Z12/N8-REFEREE.md`); it cites Proposition TV (read twice).
- **(H3) The proof compiled with its base family as a parameter** (entries Z12.19, Z12.20 of `EXPERIMENTS.md`): the
  outside Lean proof with its family of bases made a parameter Φ, audited twice.

A reading leg of this program concluded that (H1), (H2), (H3) together give: **every sufficiently large b in F₂
has a nice number, and the count is at least 11/25 of the main term.** That conclusion is a lead. It has not been
refereed, and nothing about existence at b = 2ℓ is claimed by the program today. Your leg writes the proof so
that a referee can attack it. A defect you find is worth more than a smooth text: if a step does not close, say so
in the first lines and stop polishing.

## What to write: `Z12/S2L-E1-EXISTENCE.md` (at most 250 lines)

Limits first, then:

- **Part 0. The statement** (Theorem E), with every hypothesis and its status in one table (on paper and how often
  refereed; compiled and how often audited), and what is NOT claimed (no effective threshold; no Lean proof of
  (H1) or (H2); no person has read any of it).
- **Part 1. F₂ is a base family**: the fields the family parameter asks for, each proved.
- **Part 2. The interface with (H1).** The exact restated field the chain needs in place of the bridge field that
  is false on F₂ (entry Z12.13): for every parameter p of the proof with C₀ equal to the proof's rate constant and
  0 < η ≤ 1/20, there are ρ and c₁ with 0 < ρ ≤ 1 and (ρ/2)·log(2/ρ) + ρ < c₁, and a threshold N, such that for
  every b in Φ with b ≥ N, every family f of masks bounded by 1, every phased character χ and every set T of
  positions with |T| ≤ ρb and f = χ off T, the proof's comparison functional of the word product of f is at most
  e^(−c₁b) in modulus. Write it with its quantifiers in order and say who chooses what. Then prove, line by line,
  that Theorem 20′ implies it at Φ = F₂: the range of η (the proof picks η existentially, so every η in (0, 1/20]
  must be covered); the constant C₀; the choice of κ, ρ, c₁ with the arithmetic (natural logarithms); the
  threshold and its uniformity in the test; the class of tests (the Lean `Phased` against the theorem's class, the
  masks on T, positions of both words); the functional and its normalisation against D of Theorem 20′ (say on
  which readings this identification rests); the guard G against the Lean definition.
- **Part 3. The consumer at a budget.** The compiled consumer takes the comparison at e^(−100b) for arbitrary
  per-position characters. Restate what it needs at the budget e^(−c₁b) for one common character
  (`Z12/S2L-R1-CONSUMER.md` is the reading of the consumer). Give each restated statement and a COMPLETE
  mathematical proof of it, not "the compiled proof goes through": the weighted count of small sets
  W(b, σ) = Σ_(|S| ≤ σb) 2^|S| ≤ e^((σ log(1/σ) + 2σ)b); the near bound with a budget; the split into near and far;
  the passage to the common estimate (where exactly the entropy condition enters; the choice of all constants;
  the threshold); and that nothing downstream of the common estimate reads the rate. For each, say which
  compiled declaration it replaces and which compiled facts it uses unchanged (by name, with the hypothesis each
  needs and why it holds on F₂: the many-small estimate, the far estimate).
- **Part 4. The exterior through (H2).** State N8's conclusion and the one step of the exterior argument where it
  enters. Prove that the compiled transfer predicate cannot be supplied at b = 2ℓ (so that it is N8, as an
  explicit hypothesis, that carries the step). List N8's own hypotheses and where each comes from at b = 2ℓ today:
  the high law (compiled); the start estimate at every depth N8 uses (N8 cites a paper lemma for it; the compiled
  tree is said to give it through the large-component start lemma at the component ℓ: check that lemma's
  hypotheses at every depth from 974 to 1152, with the arithmetic); the size of b; the guard. Settle one
  discrepancy: N8 §0 says the step needs 0.035·|A_b|, the reading leg says 2|A_b|/1000; read the Lean statement
  and say which it is (N8 gives 10^(−10)·|A_b| either way).
- **Part 5. The assembly.** From the sites to the two targets (existence; the count): every compiled declaration
  on the path by name, its hypotheses, and why each holds on F₂ (the middle band and the upper window for every
  family; the mixing statement that yields η; the decoupling; the high law). One table. The closing chain of
  inequalities with its constants, ending in 11/25 of the main term.
- **Part 6. What a sceptic must check**, in order of risk, and what stays on paper.

Small checks (the rate arithmetic at several η; the depth arithmetic of Part 4) may be run on ivory: runs of
seconds, under `timeout 20`, at nice 19; scripts and outputs in `Z12/s2l-e1/` (text only, no empty file).

## Sources (read only)

The files named above and their folders; `Z12/N9-SPARSE-COMPARISON.md`; `Z12/N10-ASSEMBLY.md` (the chain of 25
steps as of 2026-12-27) and `Z12/N10-REFEREE.md`; `Z12/READING-MATH.md`; `Z12/S2L-C1-CHAIN.md` (the reading leg:
internal, a lead, to be checked step by step and NOT cited in your report) and the file of draft Lean statements
it names. The Lean text on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/` (read only): the tree and
the family patch, for every definition and statement you rely on.

## Rules

- Your report must be fit to be published as it stands: mathematics only. It names no path of the port folder, no
  login name or home path, no model name, no `Z12/` file whose name begins with "N13", and not the reading leg's
  report. Of the outside Lean package it quotes declaration names and single statement lines only; restated
  statements are written in your own mathematical words.
- Labels on every claim: **[P]** proved here; **[L]** read in the Lean text (name the declaration); **[C]**
  compiled (entry); **[R]** read in a report and agreed; **[J]** judgement. Say plainly what you did not read.
- Wording: the result is "on paper, a candidate until refereed". Never "proved in Lean", never an effective
  threshold, never that a person has read it.
- No Lean, lake, cargo or npm anywhere. No network. No machine besides ivory. Every tool call under ten minutes
  with an explicit timeout. Nothing is pushed, published or sent. Do not start another agent. Edit no file that is
  not yours.

## Deliverable

`Z12/S2L-E1-EXISTENCE.md` (at most 250 lines) and, if used, `Z12/s2l-e1/`. Hand back at most 20 lines: does the
proof close; every step where you departed from the reading leg or found it wrong; what you did not read.
