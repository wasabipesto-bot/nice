# Brief S2L-A1 (2027-01-01): the sparse comparison for one common character at b = 2ℓ, at a small rate: the statement, the architecture, and the major-arc bound at the primitive dyadic levels in full. An author leg

From the research coordinator. One author. Plan line 3 (S2L) of `PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md`
first and keep to it.

## Where the line stands

At bases b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5; the family F₂) existence of a nice number follows on paper from ONE
open statement, the sparse comparison for one common phased character off at most ρb positions ("CommonSparse",
`Z12/N9-SPARSE-COMPARISON.md`; entries Z12.12 to Z12.14 of `EXPERIMENTS.md`). Today:

1. An outside model was consulted (`ADVISOR/2027-01-01-s2l.md`, the liaison's log with its tests; the model's two
   answers are `ADVISOR/2027-01-01-s2l.astra63-1.txt` and `…astra63-2.txt`; what was sent is
   `ADVISOR/2027-01-01-s2l.prompt.txt` and `…reply2.txt`). Its second answer is a SKETCH of a proof of
   **(20): |D(F)| ≤ 2^(|T|/2)·2^(−G/10) + e^(−100b)** for large b in F₂, by full-word major and minor arcs, an
   exact clearing by the guard, complete cubic sums and a "dyadic-lift" lemma. It is a lead, not a result. The
   liaison verified some local steps by computation and read others; the arc bookkeeping, the short-block bound
   for odd denominators and the Weyl step are read once only.
2. A reading leg of our own (`Z12/S2L-R1-CONSUMER.md`) found that the proof's consumer needs CommonSparse only at a
   budget e^(−c₁b) with c₁ > H(ρ/2) + (ρ/2)·ln 2, which the rate of (20) meets for small ρ. So (20), if true and
   proved, is enough.

Your leg decides whether (20) stands up when written out. Nothing about existence is claimed by anyone yet.

## What to deliver, in this order

**Part 1. The statement.** Write (20) as a precise theorem with every object defined from our own sources (the
functional, the model it is compared with, the class of tests: one common phased character off T, |T| ≤ ρb; G, η,
ρ, the range of b, what "large" depends on). Then show in a few lines that it IS CommonSparse of
`N9-SPARSE-COMPARISON.md` at the rate the reading leg needs (or say exactly where it differs: a different class, a
different normalisation, a different model). If the sketch proves something other than what the consumer needs,
say so first: that alone closes or redirects the leg.

**Part 2. The architecture.** The proof as a numbered list of lemmas, each with an exact statement (corrected
where the sketch is loose), its hypotheses, and where it is used: the full-word expansion; the major boxes and
their cover; the minor arcs (Weyl) against the ℓ¹ mass; the clearing by the full guard (the sketch's (33)); the
factorisation (30); the bottom-digit orthogonality (35); the conditional complete sums (36) to (38); the
dyadic-lift lemma and the lift sum (21), (22); the short-block envelope for odd denominators (24); the completion
errors (29), (34); the accounting of the two cases (40), (41). Give each lemma one status: PROVED HERE (in Part 3),
STANDARD (with the exact statement and a precise reference), or NOT CHECKED (say what would be needed).

**Part 3. In full: the major-arc contribution at the primitive dyadic levels.** The first statement to prove:
for every large b in F₂ and every test in the class, the contribution of the major boxes with odd-part
denominator q ≤ H and excess dyadic depth d > G − w is at most b^(O(1))·2^(|T|/2)·2^(−κG) with an explicit
κ > 0 (the sketch claims 0.116). Every step written so that a referee can check it line by line: the
factorisation, the lift lemma and lift sum, the short-block envelope, the conditional complete sum, the assembly,
with every constant and every dependence named. Where the sketch has a gap, either fill it or state it as the
gap it is.

**Part 4. Tests.** Exact or high-precision computations at toy sizes that could REFUTE the Part-3 bound or a lemma
it uses: tests in the common class (including adversarial ones: every atom 1 on one lift, characters chosen
against the bound), small b in F₂ (b = 14, 22, 34, 38; b = 10 only as a convention check if it is outside the
family), several guard lengths, so that the dependence on G at fixed b can be seen. Say for each test which
inequality it exercises and what outcome would have counted as a failure.

**Part 5. Consistency with the record.** (20) must not contradict: the refutation of the per-position form
(Z12.13); the blocked route's statement (Z12.14); the outside model's own witness of its first answer
(|D| ≥ ½·2^(−G/2)·e^(−ρb/(2e)) for a test built from a bad odd c). Check each explicitly.

## Kill criteria (fixed now)

The line closes, and the statement stays posed, if any of these happens:
- **K1.** Part 1 finds that (20) is not the statement the consumer needs and cannot be made so.
- **K2.** The factorisation (30) fails with the model's core part, or the short-block envelope (24) with the
  dyadic multiplicities is false or cannot be proved as the sketch uses it.
- **K3.** A toy test in the common class whose primitive-level contribution exceeds the claimed bound in a way a
  constant cannot explain (growth in G at fixed b against the claimed decay).
- **K4.** A contradiction with the record in Part 5.

If none happens, say plainly what is proved here, what is standard, and what is still unchecked; a referee who
starts from the foundations follows before anything is recorded, and the other cases (q > H, the minor arcs, the
completion errors) are a later leg.

## Sources (read only)

`ADVISOR/2027-01-01-s2l.md` and the four texts named above; `Z12/S2L-R1-CONSUMER.md`;
`Z12/N9-SPARSE-COMPARISON.md`, `Z12/N9-REFEREE.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N11-ODD-FAMILY.md`,
`Z12/READING-MATH.md`; the entries Z12.9 to Z12.15 of `EXPERIMENTS.md`; `PUBLIC/DEAD-ENDS.md` §1 and §3b; the
liaison's test programs in `ADVISOR/2027-01-01-s2l-tests/` (read them; write your own). For a definition the
notes do not give exactly, the proof's Lean text on ivory under
`~/projects/nice/scratchpad/2026-12-nice1-port/work/tree14/` (read only; nothing copied out beyond single
statement lines).

## Rules

- Machines: computations longer than a few seconds run on the M4, with the access, the folder and the busy-count
  command that the prompt of this leg gives; at nice 19, one process at a time; start a run detached with a marker
  file at its end and look for the marker by `ls`, never by a wait loop. On ivory only runs of seconds, under
  `timeout 20`, nice 19, nothing under /tmp or /dev/shm. No Lean, lake, cargo or npm anywhere. No network. Every
  tool call under ten minutes with an explicit timeout.
- An outside model's claim is a lead until you have proved or tested it yourself. Labels on every claim: **[V]**
  proved here in full or verified by an exact computation (say which); **[R]** read and agreed, not checked line by
  line; **[S]** standard, with the reference; **[J]** your judgement.
- No statement stronger than what is proved. Thresholds are ineffective unless you make them effective: say so.
  Nothing here is a theorem of the program before an independent referee has read it.
- The report must be fit to be published as it stands: mathematics only; no path of the port folder, no login
  name or home path, no model name, no name of a `Z12/` file beginning with "N13".
- Nothing is pushed, published or sent anywhere. Do not start another agent.

## Deliverable

`Z12/S2L-A1-MAJOR.md` (at most 450 lines; verdict first: which kill criterion fired, or none, and what is proved),
with your programs and their outputs in `Z12/s2l-a1/` (text only, no file above 100 kB). Hand back at most 25
lines: the verdict; the theorem of Part 1 in one sentence and whether it is the consumer's statement; the status
of each lemma of Part 2 in one line each (grouped); the tests and their outcomes; what a referee should attack
first; what is left on the M4 (nothing should be running).
