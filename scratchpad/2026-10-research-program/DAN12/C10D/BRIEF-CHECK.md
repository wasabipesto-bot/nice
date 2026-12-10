# Brief: independent check of `PROOF.md` (C10D)

You are a referee with a computer. Work alone: spawn no subagents. You see only the proofs: read
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10D/PROOF.md` and the proofs it cites
(`../C10S3/PROOF.md` "S3", `../C10S3/PROOF-PRIMES.md` "SP", `../C10S3/PROOF-NX.md` "NX", `../C10/PROOF.md`,
`../C10S/PROOF.md`). **Do not read** any `NOTES*.md`, `SKETCH.md`, `BRIEF*.md` (other than this one), `check*.py`,
`check*_out.txt`, `director_w.py`, `probe*`, or any `check2/`, `check3/`, `check4/` directory anywhere: your
value is that you have not seen them.

You may write scratch programs and their outputs ONLY in
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10D/check2/` (create it). **Do not write a
report file: your final message is the report.** Edit files with the file-editing tool. Python only
(`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**, exact integers or Fractions
where a claim is exact). Touch no git repository, contact no website, never kill a process. **If the harness
declines a tool call, stop that step and say so in your report; do not do the same thing by another tool.**

## What the document claims

Part I: an inverse theorem for the top coefficient of a degree-d Weyl sum with explicit exponents (a_d, e_d, c_d,
f_d), by induction on d. Part II: a local limit theorem for the base-b digit sum of P(n), P any integer polynomial
of degree d ≥ 2 with positive leading coefficient, b a prime power ≥ B₀(d), obtained from three earlier proofs
for P = X³ by replacing the transfer lemma and re-deriving the parameters.

## What to do, in this order of importance

1. **Part I, from scratch.** Before reading its proof, derive the induction step yourself from C10 Lemmas 4.1
   and 4.2 (differencing, pigeonhole, Lemma 4.1; then the case of small M). Then compare every exponent and every
   hypothesis of Lemma 4.1 at the point of use with the text. Recompute Table I for d ≤ 6 in exact integers.
   Is the small-M case covered for every M ≥ 1 and every 0 < δ ≤ 1? Is "f ≥ d − 1" available where it is used?
2. **The audit claim of II.1 is the most doubtful point.** The document says that S3, SP and NX use the cube and
   the old constants (78, 232, 240, 711, 714, 388, 1164, 481, 716, 1197, D ≥ 1874, K₁ = 469, w ≥ 3.5·10¹² and the
   like) only in the places it replaces. Go through S3 §§2–10, SP and NX section by section and list EVERY place
   where (a) the specific form n³, monotonicity or the length of the interval is used, or (b) a numerical size of
   K₁, K₂, D, W_low, m₀, B₀, k₀ or of the base enters an inequality. For each, say whether the new document
   re-proves it, and whether the re-proof is right with the new, much smaller parameters (D can be 60; K₁ + 2 can
   be 15; b can be e^151). One missed place is a real gap: name the line.
3. **Every inequality of II.3–II.7** in the form used, at its extreme points (least b, least and greatest A,
   a′ = 0 and a′ = ⌊log₂ b⌋, κ₀ = 1 and κ₀ = g, d = 2 … 6): recompute each rounded constant two digits further and
   say whether the rounding is in the safe direction; compute every derivative that is quoted. In particular:
   Lemma 4.6^P (is the rational's denominator really ≤ 2^a b^{a′}T^e, and does the leading coefficient really not
   enter V_T?), items 1–7 of II.4, E_small, E_big, the redone §8.4 for D ≥ 60, (iii), the lemma on m₀(P), and the
   chain of bounds in the proof of the Corollary (case w ≥ b).
4. **The statement itself.** Is anything used about gcd(ℓ, b), gcd(ℓ, b − 1), the lower coefficients, or P being
   monotone? Try to break the theorem with adversarial polynomials in thought and at toy scale: P = b·X³,
   P = (b − 1)X² + 1, P = X^d + (large lower terms), P constant modulo b − 1, P not monotone near 0.
5. **Experiments of your own** (small bases, where the theorem does not apply but its mechanism can be seen):
   the exact identities (product formula, the model's inversion) for general P at toy size in exact or
   high-precision arithmetic; the residue law; a sampling check that, with E edge digits at each end kept and the
   middle digits replaced by uniform ones, the law of the digit sum is matched better and better as E grows, for
   a few P of degrees 2–5 including non-monic ones and bases that are prime powers.

## Report (your final message, at most 400 words)

Verdict first: "no error found", or the errors, each with its line and whether it is repairable and how. Then:
the result of item 2 as a short list; slips (wrong constants, unsafe roundings, mis-stated inequalities) with
their repairs; what you could not check. Do not pad.
