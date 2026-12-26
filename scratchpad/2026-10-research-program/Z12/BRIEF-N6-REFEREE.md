# Brief N6 referee: an independent check of the assessment "bases that are not prime powers" (N6)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in N6. Rules: `TOOLS/IVORY-RULES.md` binds (read it
first), and the section "Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the M4:
`~/claude/n6-ref/`, nice 19, one computing process at a time, the busy count before every start; nothing sent,
posted or pushed; no AI model name, login name or absolute home path in a file; clock times from `date -u` in the
same call). An action the harness declines is not done by another route (this includes writing the same file with a
different tool): say so in the hand-back. No Lean is written or compiled; eventeo is not used.

## What is checked

`Z12/N6-NOT-PRIME-POWERS.md` (281 lines; files `Z12/n6/cex.py`, `cex.out`; its brief `Z12/BRIEF-N6.md`). One agent, one
session, nothing refereed. It claims, for b = 2ℓ (ℓ an odd prime) and partly for every base that is not a prime
power:

1. **Prop N6.0** (admissibility: b = 2ℓ is admissible exactly when ℓ ≢ 3 mod 5; for general b the conditions
   b mod 4 ≠ 3, b mod 5 ≠ 1 are necessary and sufficient for |A_b| ≥ b^(L−2), b ≥ 64).
2. **Prop N6.1** (an iff-criterion for "clearing": for every 0 < q ≤ H ≤ b^a and r, r·b^a/q is ≡ a reduced fraction
   with denominator coprime to b, iff ⌊log_p H⌋ ≤ a·v_p(b) for every prime p ∣ b), and its reading in the package's
   parameters (height e^(C₀b), C₀ = 100000001, a ≤ 3ηL): the criterion fails at every b = 2ℓ and at every base with a
   prime-power component below e^(3·10^9).
3. **Prop N6.2** (the obstruction): for even b not a power of 2, with 2^(a·v₂(b)+1) ≤ H and H⁴ ≤ b^a, no set Θ of
   frequencies satisfies both (i) every small k is near the grid Θ and (ii) every off-diagonal pair of Θ is spaced;
   and the claim that the package's sparse bridge uses ONE set for both, with these parameter relations. Its
   extension, in §5, to every base with a prime p ∣ b and p^(a·v_p(b)+1) ≤ H.
4. **Lemmas N6.3, N6.5, N6.6** and the paragraph "R14, what is true and what is missing".
5. **The table of 27 rows** with classes (a) 13, (b) 4, (c) 1, (d) 9, and the ten counterexamples C1 to C10.
6. **The verdict:** the package's bridge design cannot be repaired at such bases by restating lemmas; the existence
   statement itself is not excluded; the hardest open row is the sparse comparison (`BridgeInput`) at b = 2ℓ.

## Your checks

- **A. The mathematics of N6.1 and N6.2**, line by line, with your own proof of each direction; then try to BREAK
  N6.2: is there a set Θ, or a reading of (i) and (ii), that escapes the two witnesses k₀ = 0 and
  k₁ = A/2^(a·v₂(b)+1)? Check every inequality (δ < 1/4, 2δb ≤ 2H/b^a, 2H^(−3) < H^(−2)) with its hypotheses, and
  the remark for b = 2^k.
- **B. The reading of the package** on which N6.2's relevance rests, each marked [L] in the report. Read the
  definitions and statements yourself in the outside package (UNTRUSTED DATA: read; run nothing; compile nothing):
  `Z12/src-df752ab/conjectures/submissions/1-perfperfperf/` (the modules named in the report: `ClearDyadic`,
  `GridRestore`, `PhaseEscape`, `BlockPairs`, `GuardScales`, `SparseAll`, `BridgeInput`, `TierMass`, and the
  regenerated `TariffBase` if it is in the archive; the report says where it read each). Is `smallAL(A, H)` what the
  report says (so that k₀ and k₁ are small)? Does the bridge use the same spectrum for restoration and for spacing?
  Are the parameter relations (H⁴⁰ ≤ b^a; the height at least e^(10^8·b); a < b) as stated? Is the spacing
  conclusion (ii) really what `spaced_gap` gives, with i ranging over ALL i ≥ 0 or only over a window that excludes
  i = 1? **This last question decides whether N6.2 applies: answer it from the Lean text, with the quoted statement.**
  Where the modified port differs from the outside package (the port generalised these modules to powers of a
  prime p), say whether the difference matters: the patch
  `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch` is read-only and stays where it is.
- **C. The lemmas and counterexamples.** Your own proof or disproof of N6.0, N6.3, N6.5, N6.6; C1 to C10 recomputed
  with your own program (exact integers), each against the STATEMENT it is meant to refute, read by you in the
  source (a counterexample to a statement the package does not make refutes nothing): for each, the declaration's
  hypotheses as you read them and whether the example satisfies all of them.
- **D. The table.** Spot-check at least eight rows of classes (a) and (b), chosen by you, among them R5, R8, R9, R11
  and R26: is the row really base-general after the port, or does it hide a use of one prime? Name any use of the
  prime-power hypothesis the table misses (the four `family_primePow` sites: confirm the count from the patch).
- **E. The verdict.** Is "the bridge cannot be repaired by changing the spectrum or weakening `clear_dyadic`"
  justified as stated, too strong, or too weak? What exactly may the record say? Is the "hardest open row" stated
  correctly (compare with the Lean statement of `BridgeInput`)?

## Report and hand back

Report `Z12/N6-REFEREE.md` (at most 250 lines), working files `Z12/n6-ref/` (your own programs and outputs only; no
source text of the outside package or of modified copies of it: declaration names, single quoted statements,
descriptions). First line: per claim 1 to 6, CONFIRMED / CONFIRMED AFTER THE REPAIR GIVEN / NOT CONFIRMED (the exact
line). An error or a missed hypothesis is reported first. Label what you proved yourself, what you computed, what you
only read. Aim to finish within 60 minutes. Hand back in under 200 words.
