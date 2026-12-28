# Clerk note 164 (2026-12-28): pull requests 212, 214, 216 checked, with three third readings; entries C4.40, C4.41, C4.42; statements (b) and (Q) on paper; the open list brought up to date

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call; name your log by the date you read (`clerk-2026-12-28.md`). Sources (read them whole
before writing; every figure below comes from them, and where this note and a report differ the report wins and
you say so in your hand-back):

- `contrib-checks/ASSIGNMENTS-2026-12-28.md` (with its two added sections on the third readings);
- `contrib-checks/pr212/CHECK-A.md` (211 lines), `CHECK-B.md` (245);
- `contrib-checks/pr214/CHECK-A.md` (216), `CHECK-B.md` (204);
- `contrib-checks/pr216/CHECK-A.md` (200), `CHECK-B.md` (203), `CHECK-C.md` (reading R3: see the last section of
  this note, written after it came in);
- `contrib-checks/pr204-range/CHECK-R1.md` (148), `CHECK-R2.md` (144);
- `contrib-checks/compile-2026-12-28/REPORT.md` (286 lines: above the 220 asked for; recorded by the coordinator
  from the agent's returned text, marked on its line 3);
- the contributions `contrib/lumen/own-window/`, `cube-lifts/`, `markers/` in the public working copy (read only).

Findings were posted on the pull requests at 03:38 UTC (214), 03:44 UTC (212) and 03:46 UTC (216) on 2026-12-28.

## What the three third readings change in earlier entries (dated pointers; the log allows them)

- **At C4.36** (pull request 204; recorded for cofactors p^6 ≤ R ≤ p^7): its written proof, sections 2 to 7, has
  now been re-derived once from the start on two wider ranges, each referee listing the range-dependent places on
  its own before reading any earlier list. **R1**: with C4.36's own block sizes (n = 800, h = 801, m = ⌊i/100⌋)
  every step holds for R ≤ p^(15/2) prime to p; the first failures as R grows are in its section 4 at R > p^8;
  the cap (at most ⌊p/2⌋ letters of both words in every offset bin) is its own retained support; the retained
  support has at least p^(s−1)/(2·9^s) classes. **R2**: with the constants of section 2.1 of pull request 206's
  notes at A = 9 (k₀ = 10, t₀ = 111, n = 1129) every step holds for R ≤ p^9; with C4.36's own n = 800 it does NOT
  cover R up to p^9 (three places break; the three-tier argument of its section 4 needs n ≥ (A+1)³ + A = 1009).
  Level of the extension: re-derived once from the start at every place where R or b enters (R1, R2); the range
  places for R1 also by both referees of pull request 214; only read by both: the Fourier L¹ bound (R2 also: the
  floor-exact line identity of section 3.2). Thresholds not effective (R1: about exp(0.4·e^1800)).
- **At C4.37** (pull request 206): the reservation "one part of the notes, its 2.1, checked in outline only" is
  replaced by: re-derived once from the start at A = 9 (R2). For other values of A it stays as it was.
- **At C4.38** (pull request 208): its section 5 rested on that part at A = 9: now at the level of R2. Its count
  (display (1)) is used on translated grids by C4.41 (the offset form of `TRANSFER.md`, which both referees of
  pull request 206 re-derived as stated for an arbitrary offset and which is applied at such an offset for the
  first time here).
- **At C4.39**: `Selected.key` is the key of C4.41's Lean conclusion; `band`, `forced_exact`, `common_left` are
  used by C4.42.

## Entry C4.40 (above C4.39): pull request 212, `own-window`. On family-G-like bases with p^8 ≤ Q ≤ p^9, many suffixes whose low list misses all but the top J positions of its own window. Written, contributed, read twice; no bound on V

- **Source**: pull request 212 (`contrib/lumen/own-window/`: NOTES.md, Window.lean, two scripts), claimed in
  issue 211, by the contributor Lumen; merged `829c2464`.
- **Statement the record may make** (the two referees' sentences agree): for all large primes p (not effective),
  p^8 ≤ Q ≤ p^9, p ∤ Q, 10 | b = pQ, s = b/10, and a fixed small w > 0 with the interval I of the notes: at least
  p^(s−1)/(20·H₀)^s values η < p^s (H₀ = 4/w) such that the 2s low digits of y² and y³, y = Q^s·η, are distinct,
  nonzero and outside I, and every digit of y³ in positions 2s to 3s − J − 1 lies in I, with J = O(s/log p)
  (referee A: J = Θ(s/log p) is exactly what the argument gives). So the low list misses all but the J most
  significant entries of the suffix's own window.
- **Level**: a written argument, contributed; read line by line with exact arithmetic (referee A) and rebuilt
  from the definitions with its own programs (referee B); both: no error, no counterexample, no failing step,
  "proved, with the gaps filled". **Conditional on** C4.36 run at R ≤ p^9 with the constants of C4.37's section
  2.1 at A = 9: that input is now at the level of R2 (above). Section 5 (the estimate under joint low-word
  conditioning, attacked first by both): sound; no joint law is assumed; the estimate is relative to the weighted
  low mass, the rarity is paid once through a pointwise bound. Forced patterns exist only at the top J positions
  the argument omits (referee B: 271 of 343 short intervals at (p, Q) = (7, 10)).
- **Programs** (referee B; every mutant failed as required): 15 splits exhaustive (largest (5, 18), about 1.95 M
  values of η) and three sampled; every identity the proof uses 0 mismatches; the counts printed in the notes at
  (3, 20) and (7, 10) reproduced exactly; joint counts within 2σ of the independence prediction. Small splits
  test formulas only (there J > s and the bound is below 1). Referee A: identities at five splits; the survival
  of the denominator in 20,000 random cases.
- **Lean** (compile report): `Window.lean` compiles unmodified, six local lemmas, standard axioms. Against the
  notes: `denominator` needs p ∤ 3, m ≤ s, s ≥ 2 (not stated where cited); `first_mode` proves the one-term
  factorisation only (the statement about the whole sum is written).
- **Reservations**: constants not effective and extreme (w chosen after the drift constant; if that constant
  carries 3^(2n) with n = 1129, then w ≤ exp(−e^2480) and the threshold for p is at least exp(e^2480): say "by the
  referees' estimate"). The conditional application of the notes' section 1 to a rectangle claims nothing (after
  the pigeonhole the rectangle passes on every pair or fails on every pair).
- **Not claimed** (write it): a lower bound for V or V > 0 at any base; item 9; an all-pass rectangle; (X), (b),
  (Q); Proposition E; anything about conjecture 4; any explicit constant; that the count is formalised.

## Entry C4.41 (above C4.40): pull request 214, `cube-lifts`. On a translated prefix progression, single-mask rectangles every pair of which passes the pinned join, with sides at least b^(κs) for every κ < 1/8 at infinitely many bases: statements (b) and (Q), on paper. Written, contributed, read twice; one input re-derived a third time

- **Source**: pull request 214 (`contrib/lumen/cube-lifts/`: NOTES.md, LiftsGrid.lean, Pick.lean, Product.lean,
  two scripts), claimed in issue 213, by the contributor Lumen; merged `f51e3579`.
- **Statement the record may make** (referee A's sentence, with which referee B's agrees; use the reports'
  wording for the base choice): for every fixed 0 < κ < 1/8 there are infinitely many bases b = pQ (p a large
  prime, Q the least multiple of 10 not divisible by p at or above p^(7+δ), δ ≤ 1/4; so p^(7+δ) ≤ Q ≤ p^(15/2);
  threshold not effective), s = b/10, with valid lists X, Y for the pinned join (`JoinInput`), X on ONE
  translated progression x = p^s·h + p^(2s)·t (one shift h < p^s for the whole rectangle), Y ⊆ Q^s·ℕ, one common
  mask on X, one low set on Y, one window set, the three pairwise disjoint, opposite residues mod b − 1, EVERY
  pair passing the pinned join, and both sides at least b^(κs); precisely |X| ≥ B/((b−1)·p^(2s))·e^(−O(s)) and
  |Y| ≥ p^s·e^(−O(s)). **Hence statement (b) of item 1 of the open list (for every c > 0) and statement (Q)
  (for every c < 1), as `W3/C4-AP.md` section 1 states them, hold on paper.**
- **Level**: a written argument, contributed; both referees: no error, no counterexample, no failing step; the
  finite part sound and in Lean; the asymptotic result a sound deduction from two inputs. **Input 1** = C4.36 on
  the range p^(7+δ) ≤ Q ≤ p^(15/2) with the cap: at the level of R1 (above), and its range-dependent places
  re-derived by both referees of this pull request. This extension is essential: the recorded ranges of C4.36
  (p ≥ b^(1/8)) and C4.38 (p ≤ b^(1/8−ε)) do not meet. **Input 2** = C4.38's count on every translate: sound by
  both referees (an offset of the grid of `TRANSFER.md`; the offset enters none of its estimates); it rests on
  C4.37 as C4.38 does; section 2.1 of pull request 206 is not used in this chain. So the chain is four
  contributed written arguments (C4.36 on the wider range, C4.37's transfer estimate, C4.38, this one), each read
  twice here, the range extension a third time; **nothing in the chain is formalised beyond finite steps, no
  threshold is effective, no base in range is computable, and no person has read it.** Say exactly that.
- **How it gets round item 9**: the window of n³ is moved by the shift h (window formula (4): the s digits of
  ⌊y³/B²⌋ + Q^s·3η²·h); for each admissible η at least (p − ⌊p/2⌋)^s shifts h move the window off the low set
  (`through_window`); one shift is then chosen by averaging, so nothing is said about h = 0. V at shift zero
  (item 9) stays open and is not needed for (b) and (Q).
- **Lean** (compile report): the three files compile unmodified; 21 public declarations on standard axioms.
  `from_counts` as printed matches the notes' section 3 (hypotheses `admissible`, `prefixCount`; conclusion: the
  two size inequalities, `JoinInput`, one key, one low set, one window set, pairwise disjoint, opposite residues,
  `JoinPasses` on every pair). Written only (not in the printed conclusion): the asymptotic sizes, "one shift h",
  the form of x, Y = Q^s·T, B ≤ 2x.
- **Programs** (referee B; mutants fail as required): the window formula 0 failures in 1,778,616 tests
  (exhaustive at five splits); the lift's bound attained exactly; without the cap it fails ((5, 8): 67 < 81 good
  shifts for one η); band, sieve and `JoinInput` on translated rows without failure; only 1 × 1 all-pass products
  at (5, 8) and (5, 12). **No instance of the hypotheses of `from_counts` can be built at a computable split**
  (the cap forces p ≥ 5; `prefixCount` asks for rows at every h and fails at (5, 8)).
- **Gaps and slips in the text** (one line): the range audit of the notes' section 4 omits the interval length of
  C4.36's section 3.1 (holds, exponent 37/40); the quoted factor 4 should be 8 (inherited, immaterial); the weight
  bound 9^i could be 4^i; `prefixCount` asks for every h although one is used.
- **Not claimed** (write it): (b) or (Q) at any level above the one stated; a rectangle at shift zero or on the
  untranslated family G; a lower bound for V (item 9); (X) (item 8); a sampler, an encoder, Proposition E, a
  reduction from Orthogonal Vectors; anything about conjecture 4 (**an all-pass rectangle contradicts nothing by
  itself: C4.22, the pinned bound pays for the output**); an explicit base or threshold.

## Entry C4.42 (above C4.41): pull request 216, `markers`. Existence of a full disjointness matrix on the pinned join, on d = ⌊b/10^7⌋ marker digits. Written, contributed, read twice; one step read a third time (R3)

- **Source**: pull request 216 (`contrib/lumen/markers/`: NOTES.md, Markers.lean, two scripts), claimed in issue
  215, by the contributor Lumen; merged `48c86702`.
- **Statement the record may make** (referee A's sentence, in its report; referee B concurs): for every
  sufficiently large prime p (not effective), p^8 ≤ Q ≤ p^9, p ∤ Q, b = pQ, 10 | b, s = b/10, d = ⌊b/10^7⌋:
  there are one shift h < p^s, opposite residues, d marker digits and injective maps f, g from the subsets of
  [d] into the translated prefix progression (x/B in [1/2, 199/200)) and into {Q^s·η}, with valid `JoinInput`
  images, such that the pinned join passes on (f(A), g(C)) exactly when A ∩ C = ∅, failing pairs failing only at
  a shared marker; each label has b^(Ω(s)) interchangeable witnesses.
- **Level**: a written argument, contributed; both referees: no error, no counterexample; display (1) follows
  soundly from the analytic estimates. **Conditional on**: C4.36 at R ≤ p^9 with the constants of C4.37's
  section 2.1 at A = 9 (level of R2); the estimates of C4.40's argument (its section 3 whole, section 4 (7) to
  (8), the method of section 5 (9)) with changed thresholds (1/100 becomes 1/2000; final discrepancy ≥ 0.005
  discarded, which gives the 0.21p cap), NOT C4.40's section 6 or its main claim; C4.37's transfer estimate with
  an arbitrary offset; C4.38's count; C4.39 (`band`, `forced_exact`, `common_left`); of C4.41 only the
  progression and the window formula, re-derived and tested by both (0 mismatches in 11,500 tests). **And on one
  step of its own estimate (5): see the last section of this note for its level.**
- **The notes' section 4** (attacked first by both): sound. With one shift fixed, at least (70.48 − o(1))^s
  DISTINCT low sets pass the full translated window test (a count of sets, not of suffixes); the bound (7) holds
  for every shift and every set F. Gaps filled by referee B: the h-term is linear after differencing, so (8)
  holds for every h; the exposure count of h in (6) is exact (2^s for every η with p ∤ 3η²).
- **Lean** (compile report): `Markers.lean` compiles unmodified; 11 public declarations on standard axioms; it
  imports only `Selected` and Mathlib. `realize` gives some D ⊆ U with |D| ≥ d and `matrix` (injectivity,
  `JoinInput`, the iff); `pair` is the join iff. Written only: the relabelling to [d], one shift and opposite
  residues, f(a) ∈ X and g(c) ∈ Y, the shape of the failing pairs, the witnesses.
- **Programs** (referee B; mutants fail as required): the base-20 example clause by clause ((321, 268) fails only
  on the repeat of the shared marker 12); shattering on 3,000 random families; two-marker matrices exist off the
  progression (b = 20, markers (5, 8); b = 30), none on it at b = 40, 60, 80; no instance of `realize` with d ≥ 1
  at b = 20. Small splits cannot carry the statement.
- **Against Proposition E** (`W3/C4-QS.md` section 3; say it exactly): this is its EXISTENCE half at b = Θ(d),
  on paper and conditional as above. It does not give a homogeneous family with moduli, data computable in time
  polynomial in d, encoders, or a sampler with success 2^(−o(d)): the notes' section 7.1 reaches 2^(−O(b)) per
  vector, and `rejection` concerns label-independent rejection only. Nothing follows for Theorem I, for hardness
  or for conjecture 4.
- **Small slips in the text** (one line): z ≥ 0.729b − 2, not 0.718b; a factor 1/K₀ left out; the constant
  .000039 and one binomial count; section 6 alone needs ln b > 2.6·10^7.
- **Not claimed** (write it): Proposition E; a reduction from Orthogonal Vectors; anything about conjecture 4;
  V at shift zero; (b) or (Q) from this entry (they are C4.41's); an explicit base; that the argument is
  formalised.

## Rule notes of the checks (one line in each entry, as the earlier entries do)

212 A: one early look at a finished run; the memory cap refused on the second machine. 212 B: two ivory checks
ran into the time limit; two edits and one empty Python call on ivory without the limits; both looks before
their due times; a third batch (p = 2, empty) without its own busy count; a path in a copied traceback replaced
by the script name. 214 A: the memory cap refused. 214 B: two sub-second Python edits on ivory without the
limits; the memory cap refused. 216 A: three short runs on ivory; a first test on a split with p | Q, kept as a
negative control. 216 B: one early look (which found a lost execute bit); one Python edit on ivory without the
limits; its own unfinished b = 60 run stopped by its PID. Compile: one failed copy on a wrong path; its write of
the report declined by the harness and recorded by the coordinator from the returned text. R1: one Python run on
ivory without the memory cap. R2: none reported. R3: see the last section.

## The other public files (current state only; no "new", no "done")

- **`PUBLIC/OPEN.md`**.
  - 1(e): "Claimed: the prefix side of a sampler for marker vectors on family G (issue 217; item 1, Proposition
    E). Under check: nothing. In work here: nothing." "46 to 216 are checked and recorded; every claim up to issue
    215 was delivered".
  - **Item 1 (b) and (Q)**: no longer open targets. Current state: both hold on paper on a translated prefix
    progression (C4.41; the level sentence of that entry, in full: four contributed written arguments, each read
    twice here, nothing formalised beyond finite steps, no effective threshold, no person). Keep the sentence that
    (Q) by itself contradicts nothing (C4.22).
  - **What is open in item 1 now, stated as the first high-value target at the top of section 2**: the
    CONSTRUCTIVE half of Proposition E: for the marker structure of C4.42 (or any other), a homogeneous family
    with its moduli, the marker data and the encoders computable in time polynomial in d, and samplers with
    success 2^(−o(d)); the existence half is on paper (C4.42, conditional as there); the notes' own sampler
    reaches 2^(−O(b)) per vector only. Marked as claimed in part (issue 217: the prefix side). With Theorem I,
    Proposition E and conjecture 4 together would contradict the Orthogonal Vectors conjecture: so this target is
    a route to a CONDITIONAL refutation, nothing more; say it in those words.
  - **Second high-value target**: raising the level of the chain behind (b), (Q) and C4.42: a formalisation of
    the analytic inputs (C4.36's sections 2 to 7 and the transfer estimate of C4.37), effective thresholds, or a
    reading by a person. State what exists (finite steps in Lean: C4.39, `from_counts`, `realize`, `pair`).
  - **Item 9** (V at shift zero on family G): open; current state: a partial count (C4.40: all but the top
    J = O(s/log p) window positions); (b) and (Q) no longer depend on it (C4.41 goes round it by a translate);
    it stays a target in its own right, below the two above; unclaimed.
  - **Item 8** ((X) on TZ3): unchanged in substance; where it says (b) or (Q) would follow from it, make that true
    (they now hold on paper by another route).
  - The proving side (SMK, SMK_≥, items (a), (c), the loss e^(Θ(b)) at the window digits): unchanged; check only
    that no sentence there calls (b) or (Q) open.
  - The contributed bullets: one each for C4.40, C4.41, C4.42, in the file's form; C4.38's bullet: its section 5
    now at the level of R2; C4.36's and C4.37's bullets: the range and the lifted reservation.
- **`PUBLIC/README.md`**: the conjecture-4 line of the table stays "open" (12 lines, 12 headings). The
  conjecture-4 section: current state in at most three sentences: (b) and (Q) on paper (C4.41, contributed, read
  twice, nothing formalised beyond finite steps); a disjointness matrix exists on paper, conditional (C4.42);
  what a conditional refutation still needs is the constructive half of Proposition E (claimed in part, issue
  217); the proving side unchanged. Remove or correct any sentence that calls (b), (Q) or "V itself" the open
  quantity for the refuting side.
- **`PUBLIC/RESULTS.md`**: if it lists conjecture-4 results at the level "on paper, contributed" (C4.36 to
  C4.38), add (b)/(Q) in the same form; if it does not, nothing.
- **`PUBLIC/DEAD-ENDS.md`**: nothing, unless a sentence is made false (look for sentences that say all-pass
  rectangles of exponential size are not known or cannot be reached on these families, and for the 1 + o(1)
  remark; make each true in one clause).
- **`PUBLIC/publish.py`**: IDs C4.40, C4.41, C4.42; remove the two exclusion lines `"contrib-checks/pr212/",
  "contrib-checks/pr214/", "contrib-checks/pr216/", "contrib-checks/compile-2026-12-28/",` and
  `"contrib-checks/pr204-range/",` (the comment line "referee work in progress" above them STAYS: the entry
  `"F12S/conj12s/"` follows it). Staging lint on all five folders as on the earlier ones: no model name, no login
  name, no home path, no process listing, no binary, `Pinned.lean` absent. Two known oddities: `pr212/B/run3.out`
  ends in a Python traceback whose path the referee already replaced by the script name (publish it);
  `pr216/B/t3_b60prog40.out` is an EMPTY output of a run the referee stopped: exclude that one file in
  `publish.py`, with a comment line of its own before the entry saying so.
- JOURNAL, LEDGER as usual (plan line 4: pull requests 212, 214, 216 checked and recorded, with three third
  readings; issue 217 claimed and open).

Hand back as always: what you changed, the dry run's file list, anything you held back and why, your slips.

## Reading R3 (in; `contrib-checks/pr216/CHECK-C.md`, 143 lines): the step of estimate (5) holds

Both referees of pull request 216 had left one step un-re-derived: that the projection of C4.36's sections 3.2 to
3.4 holds for the test "all letters distinct and in F" with the weights G_c. R3 wrote it out and decided it:
**proved, with the gap filled, no repair needed**, uniformly in F and in the number of bins (membership in F
splits across the cut; fair signs at cost exactly 4^i; the moment density with base 512 is 1 − 2Σ(100/512)^k =
53/103 > 0, with the cutoff above m_c; an empty bin adds no factor, cost 512^(2i); the combined error
2^(20i)·p^(−i/4000) ≤ p^(−i/10000) exactly when log₂ p ≥ 400000/3; the multiplier per new letter is at most 1,
for the cube letter after the square letter too; the start costs 100^(2d₀)). The sentence the record may state
about (5): for all large p (not effective) and every F of 2s nonzero letters with at most ⌊.21p⌋ per bin,
P_F ≤ (.21·e^(−.94))^(2s)·exp(O(p^(2/5))) (the exp(o(s)) of the notes is exactly exp(O(p^(2/5)))); the constants
of the notes' sections 4 to 7 are unchanged. Taken as given by R3: the unweighted projection error p^(−i/4000)
with block ⌊i/1000⌋ at p^8 ≤ Q ≤ p^9 (that is R2's result) and the class lemma of C4.36's section 3.4. Tested
exactly on small cases (the sign-and-moment identity in 400 cases, the pair multiplier).

**So the level of C4.42** is: written, contributed, read twice, with its estimate (5) completed by a third
reading and its low-word input at the level of R2; conditional on the entries listed there (all recorded: C4.36
on the wider range, C4.37, C4.38, C4.39, the estimates of C4.40's argument, the window formula of C4.41). Write
the entry's "And on one step of its own estimate (5)" clause accordingly: the step is no longer a condition; say
who derived it. R3's slips: one run reached the time limit and was rerun smaller; one printed line corrected.
