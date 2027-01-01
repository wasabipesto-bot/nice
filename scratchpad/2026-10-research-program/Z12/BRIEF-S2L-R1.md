# Brief S2L-R1 (2027-01-01): what budget does the consumer of the sparse comparison need? A reading leg

From the research coordinator. One reader, no computation beyond seconds, no Lean compile, no machine besides
ivory. Plan line 3 (S2L) of `PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md` first and keep to it.

## Why

At bases b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) the existence proof uses "b is a power of one prime" at four
places. Three have replacements on paper (Z12.9 to Z12.11), the high-digit side needs none (Z12.12). The fourth,
the sparse comparison, is false there as the proof states it (Z12.13); its one consumer needs only a weaker form,
the comparison for ONE common phased character off at most ρb positions ("CommonSparse", written out in
`Z12/N9-SPARSE-COMPARISON.md`), which is open. The one route known to us is blocked behind a worst-case digit
statement (Z12.14).

An outside model was consulted today (`ADVISOR/2027-01-01-s2l.md`: read it whole; its answers are leads, never
results). It gave two things:
1. A reduction: at any budget e^(−c₁b) with c₁ above about 0.3η·ln 2 + ρ/(2e), in particular at the budget
   c₁ > ln 3 that `N9-SPARSE-COMPARISON.md` states, CommonSparse implies a positive-density worst-case digit
   statement. So at that budget the statement is at least as hard as something out of reach.
2. A proof sketch of |D(F)| ≤ 2^(|T|/2)·2^(−G/10) + e^(−100b), a rate of about (0.06η − ρ/2)·ln 2, by a route that
   is not the blocked one.

Whether (2) is of any use depends on ONE question about our own sources, which the outside model could not read:
what does the consumer really need? `N9-SPARSE-COMPARISON.md` (near its line 112) remarks as a judgement, not
checked, that the entropy of the branches with few perturbed positions would allow a much smaller rate, and
`Z12/READING-MATH.md` §1.3(c) says the many-small estimate holds "at every rate".

## The question (answer exactly this)

In the proof's passage from product estimates to the coefficient (the contour lemma; the near / many-small
expansion; the declaration `near_bound` and everything that calls it or feeds it):

- **Q1.** Which branches of the expansion use the sparse (common-character) estimate? For a branch with a set S of
  perturbed positions: for which sizes |S| is the common estimate used, for which the many-small estimate, and is
  the split point a free parameter? Is the many-small estimate really available at EVERY rate at density ρ/2 (or
  at the density the split needs), with what dependence of its threshold on the rate?
- **Q2.** Every downstream use of the common estimate's rate. Is the rate allowed to be any c > 0, or does some
  step need it above a fixed constant (ln 3, 100, a multiple of η, anything)? Give each use with its inequality.
- **Q3.** Put together: the exact condition on (c₁, ρ, η and the proof's other parameters) under which the
  consumer's conclusion follows from CommonSparse at budget e^(−c₁b). Is "c₁ > H(ρ/2) + (ρ/2)·ln 2" (H the
  natural-logarithm entropy) the right form, or what replaces it? Then: with the proof's own definitions of the
  guard length G, of η and of ρ (say what they are), is there a choice of ρ > 0, allowed by everything else in
  the proof, for which the needed c₁ is below the sketch's rate (0.06η − ρ/2)·ln 2? Write the inequality and say
  whether it can be met, and what else in the proof constrains ρ from below or η from above.

**Kill criterion (fixed now).** If the many-small estimate is not available at every rate at the needed density,
or some downstream step needs the common rate above about 0.04η, then the budget is the one stated (c₁ > ln 3),
the reduction (1) applies and the statement stays posed behind a digit statement: say so, and the line closes.

## Sources (all read only)

- `ADVISOR/2027-01-01-s2l.md` (whole), and of `ADVISOR/2027-01-01-s2l.astra63-2.txt` what you need for the
  sketch's parameters.
- `Z12/N9-SPARSE-COMPARISON.md`, `Z12/N9-REFEREE.md`, `Z12/READING-MATH.md` (§1.3 and §2 at least),
  `Z12/N10-ASSEMBLY.md`; the entries Z12.12 to Z12.15, Z12.19 and Z12.20 of `EXPERIMENTS.md`.
- The proof's Lean text on ivory: `~/projects/nice/scratchpad/2026-12-nice1-port/work/tree14/` (`Contour.lean`,
  `AuxIteration.lean`, `IntegralProducts.lean`, `IntegralCharacter.lean`, and whatever they lead to). The
  patches `fam-after-leg*.patch` beside `work/` show how the generalised (family) version changes those files, if
  you need the family form of a statement. Other reading notes of this program on the same text may exist in
  `Z12/`; use them as pointers, and check every claim you take from them against the Lean text itself.

## Rules

- Reading only. Nothing is written in the port folder; nothing is copied out of it beyond single statement lines
  where a statement must be quoted; no Lean, lake, cargo or compile of any kind; no machine besides ivory; no
  network. A check by a few lines of Python is allowed on ivory under `timeout 20`, nice 19, with nothing under
  /tmp or /dev/shm.
- Every tool call under ten minutes with an explicit timeout; no foreground sleep, no polling.
- Labels on every claim: **[V]** checked by you against the Lean statement and its proof text; **[R]** read and
  agreed, not checked line by line; **[J]** your judgement. A claim of the outside model is a lead until you have
  checked it.
- The report must be fit to be published as it stands: mathematics and declaration names only; no path of the
  port folder, no login name or home path, no name of a model, no name of another file of `Z12/` whose name begins
  with "N13", nothing about the outside package beyond its mathematics.

## Deliverable

`Z12/S2L-R1-CONSUMER.md`, at most 150 lines: the verdict first in one of three forms (THE SMALL BUDGET SUFFICES,
with the exact inequality; IT DOES NOT, with the step that needs more; UNDECIDED, with the exact obstruction and
what would decide it); then Q1, Q2, Q3 with each use named by its declaration and its inequality in ordinary
mathematics; then what you did not read. Hand back at most 20 lines: the verdict, the inequality, the two or
three facts it rests on with their labels, what was not read.
