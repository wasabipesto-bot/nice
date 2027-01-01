# Brief S2L-A1-REFEREE (2027-01-01): referee of `Z12/S2L-A1-MAJOR.md` from the foundations

From the research coordinator. One referee, independent of the author. Plan line 3 (S2L) of
`PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md` first and keep to it.

## What is refereed

`Z12/S2L-A1-MAJOR.md` (372 lines, with programs and outputs in `Z12/s2l-a1/`) claims, for bases b = 2ℓ (ℓ an odd
prime, ℓ ≢ 3 mod 5) and tests whose masks are phased characters off a set T with |T| ≤ ρb:

- **Part 1:** that the bound called (20) is exactly the statement the proof's consumer needs (the class, the
  normalisation, the model, the rate), given the reading `Z12/S2L-R1-CONSUMER.md`;
- **Lemmas 1 to 13** (exact factorisation; major boxes; core bounds; clearing by the guard; replacement;
  completion; top digits and offsets; bottom-digit orthogonality; complete cubic sums with exponent 1/4;
  conditional and coprime complete sums; the dyadic-lift lemma and lift sum; the grid envelope; the short-block
  envelope), each marked PROVED HERE;
- **Theorem 3** (the major boxes with q ≤ H and dyadic depth d > G − w contribute at most C·b⁴·2^(|T|/2)·2^(−κG) for
  every κ < 5/32) and **Corollary 3A** (the boxes with q > H contribute at most e^(−100b)), and the bound b^(−G/2)
  for the cleared boxes (Lemma 4);
- Part 5's consistency checks, and a side fact (the per-position form fails through the cube at size
  ≥ ½·2^(−(G+4)/3)).

It does NOT claim (20): the minor arcs (its Lemma 16) are not checked there and are not yours to check. Nothing
about the existence of nice numbers is claimed by anyone.

The route came from an outside model's sketch (`ADVISOR/2027-01-01-s2l.md` is the log; the sketch is
`ADVISOR/2027-01-01-s2l.astra63-2.txt`). An outside model's text is a lead, never evidence: judge the written
proof and nothing else.

## Method (from the foundations)

1. **First, before reading any proof** in the report: read only its Part 1 objects and the STATEMENTS of the
   lemmas and of Theorem 3. Then write `Z12/s2l-a1-ref/FIRST.md`: your own derivation, from the definitions, of
   (i) the factorisation of the difference coefficient (Lemma 1), (ii) the sum over the bottom residues l and
   what it leaves (Step 2), (iii) the complete cubic sum bound at a prime power, with your own constant
   (Lemma 9), (iv) the two-lift inequality and the lift sum (Lemma 11), (v) what you expect the count in the
   short-block lemma to be (Lemma 13). Say where you expect the argument to be delicate.
2. **Then read the proofs line by line** against your own derivations. For every lemma and for Theorem 3, Steps
   0 to 6, give one verdict: PROVED AS STATED; PROVED WITH A CORRECTION (state the corrected statement and whether
   Theorem 3 survives it); GAP (state exactly what is missing and whether you can fill it); FALSE (a
   counterexample).
3. **Own computations, with your own programs** (do not run the author's): aim them at what the author's toy
   does NOT cover. The author's toy has θ = 0 only, no offsets, no top digits, w ≤ 1. Useful targets: odd
   denominators q > 1 (the coprime sums of Lemma 10(b) exhaustively for small q and several classes mod b − 1; the
   CRT split of Step 4 on a true complete period); the l-sum identity of Step 2 at w = 1, 2 with θ ≠ 0; Lemma 13's
   spacing claim (each cell of side b^(−m) holds at most one pair) by enumeration; Lemma 9 at p = 2 beyond 2^7
   and at p = 3; Lemma 12's σ ≤ 4 + ln b for phased masks over many β and b; Lemma 3's count of points of Θ near
   x; the Dirichlet-kernel average of Step 5; the cube identity of Part 5(a). Mutants: drop a hypothesis or change
   a constant and see whether a statement then fails (for instance the exponent 1/4 against 1/3 and 1/2; c_p for a
   non-phased mask; κ above 5/32 in the d-sum; the order of summation in Steps 2 to 5, that is, absolute values
   taken before the l-sum or before the λ-sum).
4. **The points to attack first** (the author's list, and the coordinator's):
   - Steps 2 to 5: the sums over l and over λ taken before absolute values; the replacement at the centre; the
     completion error on an interval restricted to a class mod b − 1; the CRT split.
   - Lemma 13: that y determines θ; that the a's with b^(j₀)x = y form one fibre of Lemma 11 although a ranges
     over all residues mod 2^d (not only the primitive ones); the spacing; the exponents ε_b, δ.
   - Lemma 9 at p = 2 and the reduction (iii), including the claim that a factor vanishes when the linear
     coefficient is less divisible.
   - Lemma 2: uniqueness of the box parameters, disjointness, and that every rational pair of denominator ≤ B is
     in a box; the role of ℓ^w > B.
   - Lemma 3 and Lemma 4: the bound for the model's transform away from Θ; the count of cleared pairs; whether
     "b^G r ∈ Θ" needs more than is said (Θ is defined with denominators coprime to b and at most H).
   - Part 1: the functional D against the definitions it names (both bands, the classes mod b − 1, the core and
     guard positions, the model as P_Θ ⊗ P_Θ); the class of tests against the consumer's (one common phased
     character off T; arbitrary bounded masks on T); the rate arithmetic.
   - The conditions (b1) to (b6): are they jointly satisfiable for large b with C₀ = 100000001 and 0 < η ≤ 1/20,
     and does each step use only them?
   - Is the Case-B sum the object it is said to be (a sub-sum of the full-word expansion of D over the boxes of
     Lemma 2), so that cleared + Case A + Case B + minor is all of D?

## Sources (read only)

The report and its folder; `Z12/S2L-R1-CONSUMER.md`; `Z12/N9-SPARSE-COMPARISON.md`; `Z12/READING-MATH.md` §1;
`Z12/N10-ASSEMBLY.md` §4; the entries Z12.12 to Z12.15 of `EXPERIMENTS.md`. For a definition, the proof's Lean
text on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/work/tree14/` (read only; nothing copied out
beyond single statement lines). The outside model's sketch may be read AFTER your verdicts are written, to say
where the report departs from it.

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
- Nothing is pushed, published or sent anywhere. Do not start another agent. Do not edit the author's files.

## Deliverable

`Z12/S2L-A1-REFEREE.md` (at most 300 lines): the verdict first (does Theorem 3 stand as stated; if not, what
stands); then the table of verdicts lemma by lemma and step by step; then every correction, gap or counterexample
in full; your computations and mutants with their outcomes; what the record may state and what it must not; what
you did not check. Your programs and outputs in `Z12/s2l-a1-ref/` (text only, no file above 100 kB). Hand back at
most 25 lines.
