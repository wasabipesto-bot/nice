# Brief S2L-A2 (2027-01-01): the minor arcs and the assembly of the sparse comparison for one common character at b = 2ℓ. An author leg

From the research coordinator. One author. Plan line 3 (S2L) of `PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md`
first and keep to it.

## Where the line stands

`Z12/S2L-A1-MAJOR.md` (author leg, today) wrote out the major-arc part of the bound
**(20): |D(F)| ≤ 2^(|T|/2)·2^(−G/10) + e^(−100b)** at bases b = 2ℓ in F₂, for tests in the common class. An
independent referee (`Z12/S2L-A1-REFEREE.md`, own derivations and programs in `Z12/s2l-a1-ref/`) found: Lemmas 1 to
3 and 5 to 13, Steps 0 to 5 and Part 1 proved as stated; Theorem 3 (Case B, rate κ < 5/32), Corollary 3A (Case A)
and Lemma 4 (cleared boxes) proved with corrections C1 to C4 that touch only the list of large-b conditions and two
constants; no false step and no gap in Case B. What is NOT proved is the report's **Lemma 16, the minor arcs**, and
with it the assembly (its item 17). (20) is therefore not proved, and nothing about existence is claimed by anyone.

Your leg: the repairs first, then Lemma 16 and the assembly in full, or the exact place where they fail.

## What to deliver, in this order

**Part 0. Repairs to `Z12/S2L-A1-MAJOR.md` (small; do this first).** Copy the file unchanged to
`Z12/s2l-a1/S2L-A1-MAJOR.before-repairs.md`. Then apply exactly the referee's corrections, and nothing else:
C1 ((b6), second half: (3 + ln(2B+2))² ≤ b³; Step 6's b-power then b^3.85 ≤ b⁴; the same for Corollary 3A);
C2 (in Corollary 3A say that the odd denominators run up to B and that (b5) as printed covers the changed counts,
with the referee's two lines); C3 (a condition (b7) 300H⁷B³4^G ≤ b^(G/4) for Lemma 4, and the unlisted condition
D_min > 2B⁵b^(2w) in Lemma 2); C4 (59 for 58; the index slip in Part 1). Update the verdict lines at the top where
they name (b1) to (b6). Add a last section "Repairs after the referee (2027-01-01)" that lists every change by
line. Theorem 3's statement does not change. If a correction cannot be applied as the referee states it, stop and
say why.

**Part 1. Lemma 16, in full.** In a new report. Every step written so that a referee can check it line by line.
- **(a) The statement.** The minor set exactly: the frequencies k of the full-word expansion that lie in no box of
  Lemma 2 (as repaired), per band and per class mod b − 1. The claim: the minor part of D(F) is at most e^(−101b)
  (or the bound you can prove), for which ρ, and under which large-b conditions.
- **(b) The Weyl step.** An inverse theorem for the cubic sums Σ_(n ∈ J, n ≡ c mod b−1) e(t₂n² + t₃n³): if the sum
  exceeds |J|/(bτ) then (t₂, t₃) has a simultaneous rational approximation that puts k in a box (denominator at
  most B, offsets at most B in the k-scale), so that off the boxes the sum is at most |J|/(bτ). Proved here or
  cited exactly. The program has its own explicit inverse theorem for the TOP coefficient:
  Theorem A of `DAN12/C10U/PROOF.md` (§0.2 and §1; at d = 3: Q ≤ 2^31·δ^(−10), ‖Qγ₃‖ ≤ 2^74·δ^(−26)·M^(−3);
  at d = 2: Q ≤ 2^6·δ^(−2), ‖Qγ₂‖ ≤ 2^16·δ^(−6)·M^(−2)). It is proved there in full and was read four times;
  you may use it as stated, with the reference. The passage from the top coefficient to the pair (t₂, t₃)
  (progressions modulo Q, short intervals, then d = 2) is NOT in that document in the form needed: write it in
  full, with every exponent. Name τ and check B ≥ (what the step needs) with B = b^(G/1000) as Theorem 3 fixes
  it. If another choice of τ is needed, say so; B may not change without re-proving Theorem 3 and Lemma 4.
- **(c) The ℓ¹ masses.** The full-word ℓ¹ mass of the test's transform for a test in the class (phased
  characters off T, arbitrary bounded masks on T), with proof; and of the model's part, with proof (the A1
  report has this only as read: "H⁴ times the same"). Say exactly which object is summed (the difference
  coefficient of Lemma 1 or the two parts separately) and that nothing is counted twice or left out.
- **(d) The balance.** Saving against mass: the inequality that must hold, the range of ρ it gives (as a
  multiple of η), and the large-b conditions it adds to the list (as (b8), …).

**Part 2. The assembly.** (20) as a theorem with the complete, corrected list of conditions: D(F) = cleared
(Lemma 4) + Case A (Corollary 3A) + Case B (Theorem 3) + minor (Lemma 16) + the errors of Steps 3 and 4, with the
proof that these are all of D's expansion and are disjoint; the final rate; the admissible (η, ρ, C₀, κ); and
that the conditions are jointly satisfiable for all large b at the consumer's C₀ = 100000001 (the referee found
the A1 list was not: check your final list the same way, by exact arithmetic on the logarithms). Then one
paragraph: is the theorem, as proved, the statement the consumer needs (`Z12/S2L-R1-CONSUMER.md`), at a rate and
a ρ it can use? Do NOT write what would follow for existence: that is a later reading leg.

**Part 3. Tests.** Your own programs. (i) The partition identity at toy sizes: D(F) computed directly, and as
the sum of the cleared, Case-A, Case-B and minor parts from the frequency side, for small b in F₂ and small toy
parameters (H, B, G, w), several tests in the class: the two must agree to rounding. (ii) The ℓ¹ masses
computed exactly at toy sizes against the bound of (c), tests chosen to make the mass large. (iii) The Weyl
step's shape: at toy sizes, every frequency pair whose sum exceeds a threshold lies near a rational pair of
small denominator, and the largest sum off the boxes falls as the boxes grow. Say for each test which statement
it exercises and what outcome would have counted as a failure.

## Kill criteria (fixed now)

The line closes, and the statement stays posed, if any of these happens:
- **K5.** No inverse theorem that you can prove or cite exactly turns a sum above |J|/(bτ) into a box of
  Lemma 2 with B = b^(G/1000), for any τ large enough to pay for the ℓ¹ mass.
- **K6.** The ℓ¹ mass, of the test or of the model, is too large for the saving at every ρ > 0.
- **K7.** The minor set holds frequencies with large sums that the Weyl step does not control (a family of
  rational pairs outside every box, the offsets' range, the class mod b − 1, the bands' end effects).
- **K8.** The assembly does not close: a part of D's expansion is in none of the pieces, or the errors exceed
  the budget, or the final conditions are not jointly satisfiable at the consumer's constants.

If none happens, say plainly what is proved here, what is cited (with the exact statement), and what a referee
should attack first. A referee from the foundations follows before anything is recorded.

## Sources (read only, except the one file Part 0 repairs)

`Z12/S2L-A1-MAJOR.md`, `Z12/s2l-a1/`; `Z12/S2L-A1-REFEREE.md`, `Z12/s2l-a1-ref/`; `Z12/S2L-R1-CONSUMER.md`;
`DAN12/C10U/PROOF.md` (§0.2, §1, Appendix A); `Z12/N9-SPARSE-COMPARISON.md`; `Z12/READING-MATH.md` §1;
`Z12/N10-ASSEMBLY.md` §4; the entries Z12.12 to Z12.15 of `EXPERIMENTS.md`. The outside model's sketch of the
minor arcs (`ADVISOR/2027-01-01-s2l.astra63-2.txt`, its §6; the liaison's log `ADVISOR/2027-01-01-s2l.md`) is a
lead and never evidence: what you use from it you prove. For a definition, the proof's Lean text on ivory under
`~/projects/nice/scratchpad/2026-12-nice1-port/work/tree14/` (read only; nothing copied out beyond single
statement lines).

## Rules

- Machines: computations longer than a few seconds run on the M4, with the access, the folder and the busy-count
  command that the prompt of this leg gives; at nice 19, one process at a time; start a run detached with a marker
  file at its end and look for the marker by `ls`, never by a wait loop. On ivory only runs of seconds, under
  `timeout 20`, nice 19, nothing under /tmp or /dev/shm. No Lean, lake, cargo or npm anywhere. No network. Every
  tool call under ten minutes with an explicit timeout.
- Labels on every claim: **[V]** proved here in full or verified by an exact computation (say which); **[R]** read
  and agreed, not checked line by line; **[S]** standard, with the exact statement and the reference; **[J]** your
  judgement. No statement stronger than what is proved. Thresholds are ineffective unless you make them
  effective: say so. Nothing here is a theorem of the program before an independent referee has read it.
- The reports must be fit to be published as they stand: mathematics only; no path of the port folder, no login
  name or home path, no model name, no name of a `Z12/` file beginning with "N13".
- Nothing is pushed, published or sent anywhere. Do not start another agent. Apart from Part 0's repairs, edit no
  file that is not yours.

## Deliverable

`Z12/S2L-A2-MINOR.md` (at most 450 lines; the verdict first: which kill criterion fired, or none, and what is
proved), with your programs and their outputs in `Z12/s2l-a2/` (text only, no file above 100 kB); and the repaired
`Z12/S2L-A1-MAJOR.md` with its before-repairs copy. Hand back at most 25 lines: the verdict; Part 0 done or not;
the theorem of Part 2 in one sentence with its ρ-range and rate; the status of each step of Lemma 16; the tests and
their outcomes; what a referee should attack first; what is left on the M4 (nothing should be running).
