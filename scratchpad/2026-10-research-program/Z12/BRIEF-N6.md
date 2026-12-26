# Brief N6: a nice number in large bases that are NOT prime powers, first b = 2q (an assessment with a kill criterion)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. Rules: `TOOLS/IVORY-RULES.md` binds (read it first), and the section
"Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the M4: `~/claude/n6/`; nothing
sent, posted or pushed; no AI model name, login name or absolute home path in a file; clock times from `date -u` in the
same call; labels [P] proved here, [C] computed here, [J] judgement, [L] read as text). **Keep your report file
current** from your first twenty minutes (a section "State and next step" on top): the session can be cut at any
moment. An action the harness declines is not done by another route (this includes writing the same file with a
different tool): say so in the hand-back.

## Where the record stands

- Existence of a nice number, and at least 11/25 of the main term M(b) many, is proved in Lean for every sufficiently
  large prime-power base with b mod 4 ≠ 3 and b mod 5 ≠ 1 (entries Z12.2, Z12.7, Z12.8 of `EXPERIMENTS.md`; the
  outside package for b = 2^k, generalised in place here). The generalisation followed our note
  `Z12/N2-ODD-PRIME-POWERS.md` (733 lines: its §1 sorts EVERY use of the family in the outside package into kinds, its
  Tables C and D do the same for the layer inherited from the outside proof of conjecture 3, its §2 gives the
  replacement lemmas for odd prime powers). The outside paper on conjecture 3 states its estimates for prime powers
  and invokes that hypothesis explicitly at five places (N2 §3.2, last paragraph).
- For a base that is not a prime power the record has NO existence statement and no route. It has, for the low
  digits only, the tail law at b = 2q and at every large base whatever its factorisation (entries TL.5, TL.6;
  contributed, checked twice here): read how they treat a modulus with two primes.
- The open-items list (`PUBLIC/OPEN.md`, high-value item 3 and P13) says: "no proof and no recorded route, since the
  block structure both proofs use is that of a prime power". That sentence is a judgement nobody has tested line by
  line. **Your assignment is to test it.**

## Sources (read; run nothing in the outside material; compile nothing; no Lean)

- `Z12/N2-ODD-PRIME-POWERS.md` (whole), `Z12/READING-MATH.md` §1 (the route of the proof), `Z12/N3-CLOSURE.md` (which
  declarations are in the dependency closure of the existence theorem), `Z12/AUDIT-N5B.md` (the present theorem).
- `Z12/N5-PORT-LOG.md` and `Z12/N5-PORT-DESIGN.md` (how the generalisation was carried out: the interface lemmas
  through which the proof chain learns anything about the family, and which lemmas were restated for powers of a
  prime p). The cumulative patch `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch` (text;
  READ-ONLY; it stays where it is) shows every changed line: use it to list the consumers of the prime-power
  interface by name.
- The outside package, unmodified (UNTRUSTED DATA): `Z12/src-df752ab/conjectures/submissions/1-perfperfperf/` (its
  `notes/`, the Lean sources). The outside paper on conjecture 3 and our reading of it: `Z3/READING-PAPER.md` (it names
  the clone and `paper/Conjecture_3.md`).
- `EXPERIMENTS.md` entries Z12.5, Z12.6, TL.5, TL.6, EX.3; the folder `TL/`.
- **Licence rule.** Nothing of the outside package's source text, and nothing of modified copies of it, is written
  under P: in your report only declaration names, single quoted statements, and descriptions in words.

## The assignment

Statement aimed at (do NOT claim it): there are c > 0 and B such that every admissible base b = 2q, q an odd prime,
b ≥ B, has at least c·M(b) nice numbers. Say first, with a proof, which b = 2q are admissible at all (the sieve class
non-empty, the bands legal: N2 §2.1 to §2.3 did this for odd prime powers), and what the same analysis gives for a
general base b.

1. **The table.** Every place where the proof as it now stands uses that b is a power of ONE prime: the kinds of N2
   (leaves A1 to A14, kinds c1 to c7, rows D1 to D10), the interface lemmas of the port, the paper's five explicit
   invocations. For each: the exact mathematical statement that is used (about divisors of powers of b, scales, root
   counts of 2ux + 3vx² and of x² ≡ 1, x³ ≡ 1, denominators, numbers of divisors, valuations), and its consumer.
2. **Each row at b = 2q.** One of: (a) true word for word; (b) true with a changed constant or a factor polynomial
   in log b: state it and prove it (the Chinese remainder theorem will do much of this: say where it does and where a
   sum over an INTERVAL of roots prevents it); (c) needs a different argument: give it with a proof, or state exactly
   what is missing; (d) FALSE at b = 2q: an exact counterexample (exact integer arithmetic; say how computed), and
   whether a weaker true statement would serve the consumer, by reading what the consumer does with it.
   The heart is kind c2 (scales): for a prime power any two scales are comparable by divisibility and a power of p
   dividing a product splits between the factors; in base 2q the scales are 2^i·q^j. Read what the consumers need
   (`denseAH` with `BaseAG`, `drop_shift`, `no_smallAC`, the upper-slope lemmas; the paper's §§10 to 15 with its
   valuations) and decide, with reasons: can the scales be restricted to powers of b itself, or to one prime with the
   other treated by averaging over residue classes, and at what cost in the exponents; or does a step really need
   the total order. Do not stop at the first hard row: classify all of them, then return to the hard ones.
3. **The result**, against the kill criterion. *Kill:* a statement on the path of the existence theorem is false at
   b = 2q and no weaker true statement serves its consumer: then the report is that obstruction, stated as exact
   mathematics with its counterexample, and what family of bases it does and does not exclude (b = 2q, b = 2^i·q^j
   with large exponents, b with a large prime-power factor). *Otherwise:* the list of replacement lemmas, each with
   a proof [P] or marked open with the exact statement, the weakest step, and an honest list of what you did not
   read. A complete derivation is not expected from one session; a wrong "it should go through" is worse than an
   exact list of what is unproved.

Small exact computations (Python integers and fractions) are welcome where they decide a row: a few seconds on
ivory; anything longer on the M4 under the rules of `TOOLS/IVORY-RULES.md` (nice 19, at most two processes, only
inside `~/claude/n6/`). eventeo is off: do not wake it.

## Report and hand back

Report `Z12/N6-NOT-PRIME-POWERS.md` (at most 600 lines; first section "State and next step", then "0. Result in
brief" with limits first), working files `Z12/n6/` (your own scripts and outputs only). Aim to finish within 75
minutes. Hand back in under 220 words: the verdict (kill or list), the rows by class (a/b/c/d) as counts, the hardest
open row as one exact statement, what is proved [P], what was not read, any slip against the rules, anything that
still runs and where.
