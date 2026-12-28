import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-27"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
DAY = sys.argv[2]
CC = "Lean compile `contrib-checks/compile-2026-12-28/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-28.md`"
P36 = (f"[{DAY}: its written proof, §§2 to 7, re-derived once from the start on two wider ranges, each third reader listing the "
       "range-dependent places on its own first: with its own block sizes (n = 800, h = 801, m = ⌊i/100⌋) every step holds for R ≤ p^(15/2) "
       "prime to p, the first failures being in §4 at R > p^8, the cap (at most ⌊p/2⌋ letters of both words in every offset bin) its own "
       "retained support, with at least p^(s−1)/(2·9^s) classes (reading R1, `contrib-checks/pr204-range/CHECK-R1.md`); with the constants of "
       "§2.1 of pull request 206's notes at A = 9 (k₀ = 10, t₀ = 111, n = 1129) every step holds for R ≤ p^9, while with its own n = 800 it "
       "does NOT cover R up to p^9 (three places break; the three-tier argument of its §4 needs n ≥ (A+1)³ + A = 1009) (reading R2, "
       "`CHECK-R2.md`); the range places for R1 also by both referees of pull request 214; only read by both readers: the Fourier L¹ bound "
       "(R2 also the floor-exact line identity of §3.2); thresholds not effective (R1: about exp(0.4·e^1800)); used by C4.40 to C4.42]")
P37 = f"[{DAY}: the reservation on its notes' §2.1 is lifted at A = 9: re-derived once from the start there (reading R2, C4.36's pointer); for other A it stands]"
P38 = (f"[{DAY}: its §5, resting on §2.1 of pull request 206's notes at A = 9, now at the level of reading R2; its count (1) is used on "
       "translated grids by C4.41 (the offset form of `TRANSFER.md`, re-derived as stated for an arbitrary offset by both referees of "
       "pull request 206, applied at such an offset for the first time there)]")
P39 = f"[{DAY}: `Selected.key` is the key of C4.41's Lean conclusion; `band`, `forced_exact`, `common_left` are used by C4.42]"
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in (("## C4.36 ", P36), ("## C4.37 ", P37), ("## C4.38 ", P38), ("## C4.39 ", P39)):
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4
files[E] = "\n".join(lines)

C42 = (
"## C4.42 Conjecture 4, the existence half of Proposition E on the pinned join: a full disjointness matrix on d = ⌊b/10^7⌋ marker digits, on a translated prefix progression (contributed by Lumen; pull request 216, issue 215; a written argument read twice here, no error, no counterexample, its estimate (5) completed by a third reading; conditional on recorded entries; finite steps in Lean, compiled here unmodified; not Proposition E; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/markers/`; checks `contrib-checks/pr216/CHECK-A.md`, `CHECK-B.md`, reading R3 `CHECK-C.md`; " + CC + ")\n"
"\n"
"- **Limits first.** A written argument, contributed, read twice (referee A line by line, every explicit inequality\n"
"  recomputed; referee B from the foundations with its own programs), with its estimate (5) completed by a third reading (R3);\n"
"  its low-word input at the level of reading R2. **Conditional on** recorded entries: C4.36 at R ≤ p^9 with the constants of\n"
"  C4.37's §2.1 at A = 9 (the level of R2, C4.36's pointer); the estimates of C4.40's argument (its §3 whole, §4 (7) to (8), the\n"
"  method of §5 (9)) with changed thresholds (1/100 becomes 1/2000; a final discrepancy ≥ 0.005 discarded, which gives the\n"
"  0.21p cap), NOT C4.40's §6 or its main claim; C4.37's transfer estimate with an arbitrary offset; C4.38's count; C4.39\n"
"  (`band`, `forced_exact`, `common_left`); of C4.41 only the progression and the window formula, re-derived and tested by both\n"
"  referees (0 mismatches in 11,500 tests). Thresholds not effective (§6 alone needs ln b > 2.6·10^7). Nothing in Lean beyond\n"
"  finite steps. **Not claimed:** Proposition E; a reduction from Orthogonal Vectors; anything about conjecture 4; V at shift\n"
"  zero; (b) or (Q) from this entry (they are C4.41's); an explicit base; that the argument is formalised.\n"
"- **The statement** (referee A's sentence; referee B concurs): for every sufficiently large prime p (not effective),\n"
"  p^8 ≤ Q ≤ p^9, p ∤ Q, b = pQ, 10 | b, s = b/10, d = ⌊b/10^7⌋: there are one shift h < p^s, opposite residues, d marker digits\n"
"  and injective maps f, g from the subsets of [d] into the translated prefix progression (x/B in [1/2, 199/200)) and into\n"
"  {Q^s·η}, with valid `JoinInput` images, such that the pinned join passes on (f(A), g(C)) exactly when A ∩ C = ∅, failing\n"
"  pairs failing only at a shared marker; each label has b^(Ω(s)) interchangeable witnesses.\n"
"- **The notes' §4** (attacked first by both): sound. With one shift fixed, at least (70.48 − o(1))^s DISTINCT low sets pass the\n"
"  full translated window test (a count of sets, not of suffixes); the bound (7) holds for every shift and every set F. Gaps\n"
"  filled by referee B: the h-term is linear after differencing, so (8) holds for every h; the exposure count of h in (6) is\n"
"  exact (2^s for every η with p ∤ 3η², in its tests).\n"
"- **Estimate (5), the one step both referees left un-re-derived** (that the projection of C4.36's §§3.2 to 3.4 holds for the\n"
"  test \"all letters distinct and in F\" with the weights G_c): derived by the third reader R3, \"proved, with the gap filled, no\n"
"  repair needed\", uniformly in F and in the number of bins (membership in F splits across the cut; fair signs at cost exactly\n"
"  4^i; the moment density with base 512 is 1 − 2Σ(100/512)^k = 53/103 > 0, with the cutoff above m_c; an empty bin adds no\n"
"  factor, cost 512^(2i); the combined error 2^(20i)·p^(−i/4000) ≤ p^(−i/10000) exactly when log₂ p ≥ 400000/3; the multiplier per\n"
"  new letter at most 1, for the cube letter after the square letter too; the start costs 100^(2d₀)). R3's statement: for all\n"
"  large p (not effective) and every F of 2s nonzero letters with at most ⌊.21p⌋ per bin, P_F ≤ (.21·e^(−.94))^(2s)·exp(O(p^(2/5)))\n"
"  (the exp(o(s)) of the notes is exactly exp(O(p^(2/5)))); the constants of the notes' §§4 to 7 are unchanged. Taken as given by\n"
"  R3: the unweighted projection error p^(−i/4000) with block ⌊i/1000⌋ at p^8 ≤ Q ≤ p^9 (R2's result) and the class lemma of\n"
"  C4.36's §3.4. Tested exactly on small cases (the sign-and-moment identity in 400 cases, the pair multiplier). The step is\n"
"  therefore no longer a condition of this entry.\n"
"- **Lean.** `Markers.lean` compiles unmodified; 11 public declarations on propext, Classical.choice, Quot.sound; it imports only\n"
"  `Selected` and Mathlib. `realize` gives some D ⊆ U with |D| ≥ d and `matrix` (injectivity, `JoinInput`, the iff); `pair` is\n"
"  the join iff for one pair. Written only: the relabelling to [d], one shift and opposite residues, f(a) ∈ X and g(c) ∈ Y, the\n"
"  shape of the failing pairs, the witnesses.\n"
"- **Programs** (referee B; mutants fail as required): the base-20 example clause by clause ((321, 268) fails only on the repeat\n"
"  of the shared marker 12); shattering on 3,000 random families; two-marker matrices exist off the progression (b = 20, markers\n"
"  (5, 8); b = 30), none on it at b = 40, 60, 80; no instance of `realize` with d ≥ 1 at b = 20. Small splits cannot carry the\n"
"  statement.\n"
"- **Against Proposition E** (`W3/C4-QS.md` §3): this is its EXISTENCE half at b = Θ(d), on paper and conditional as above. It\n"
"  does not give a homogeneous family with moduli, data computable in time polynomial in d, encoders, or a sampler with success\n"
"  2^(−o(d)): the notes' §7.1 reaches 2^(−O(b)) per vector, and `rejection` concerns label-independent rejection only. Nothing\n"
"  follows for Theorem I, for hardness or for conjecture 4.\n"
"- **Small slips in the text.** z ≥ 0.729b − 2, not 0.718b; a factor 1/K₀ left out; the constant .000039 and one binomial count;\n"
"  §6 alone needs ln b > 2.6·10^7.\n"
"- **Rule notes of the checks.** Referee A: three short runs on ivory; a first test on a split with p | Q, kept as a negative\n"
"  control. Referee B: one early look (which found a lost execute bit); one Python edit on ivory without the limits; its own\n"
"  unfinished b = 60 run stopped by its PID (its empty output is not published). R3: one run reached the time limit and was rerun\n"
"  smaller; one printed line corrected. The compile: one failed copy on a wrong path; its write of the report declined by the\n"
"  harness and recorded by the coordinator from the returned text.\n"
"\n")
C41 = (
"## C4.41 Conjecture 4, statements (b) and (Q) on paper: on a translated prefix progression, single-mask rectangles every pair of which passes the pinned join, with sides at least b^(κs) for every κ < 1/8 at infinitely many bases (contributed by Lumen; pull request 214, issue 213; a written argument read twice here, one input re-derived a third time; the finite part in Lean, compiled here unmodified; nothing in the chain formalised beyond finite steps, no threshold effective, no base in range computable, no person has read it; NOTHING about conjecture 4) (" + DAY + "; `contrib/lumen/cube-lifts/`; checks `contrib-checks/pr214/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** A written argument, contributed; both referees: no error, no counterexample, no failing step; the finite\n"
"  part sound and in Lean; the asymptotic result a sound deduction from two inputs. **Input 1** = C4.36 on the range\n"
"  p^(7+δ) ≤ Q ≤ p^(15/2) with the cap: at the level of reading R1 (C4.36's pointer), its range-dependent places re-derived by\n"
"  both referees of this pull request. This extension is essential: the recorded ranges of C4.36 (p ≥ b^(1/8)) and C4.38\n"
"  (p ≤ b^(1/8−ε)) do not meet. **Input 2** = C4.38's count on every translate: sound by both referees (an offset of the grid of\n"
"  `TRANSFER.md`; the offset enters none of its estimates); it rests on C4.37 as C4.38 does; §2.1 of pull request 206 is not used\n"
"  in this chain. So the chain is four contributed written arguments (C4.36 on the wider range, C4.37's transfer estimate, C4.38,\n"
"  this one), each read twice here, the range extension a third time; **nothing in the chain is formalised beyond finite steps,\n"
"  no threshold is effective, no base in range is computable, and no person has read it.** **Not claimed:** (b) or (Q) at any level\n"
"  above this one; a rectangle at shift zero or on the untranslated family G; a lower bound for V (item 9); (X) (item 8); a\n"
"  sampler, an encoder, Proposition E, a reduction from Orthogonal Vectors; anything about conjecture 4 (an all-pass rectangle\n"
"  contradicts nothing by itself: C4.22, the pinned bound pays for the output); an explicit base or threshold.\n"
"- **The statement** (referee A's sentence, with which referee B's agrees): for every fixed 0 < κ < 1/8 there are infinitely many\n"
"  bases b = pQ (p a large prime, Q the least multiple of 10 not divisible by p at or above p^(7+δ), δ ≤ 1/4, so\n"
"  p^(7+δ) ≤ Q ≤ p^(15/2); threshold not effective), s = b/10, with valid lists X, Y for the pinned join (`JoinInput`), X on ONE\n"
"  translated progression x = p^s·h + p^(2s)·t (one shift h < p^s for the whole rectangle), Y ⊆ Q^s·ℕ, one common mask on X, one\n"
"  low set on Y, one window set, the three pairwise disjoint, opposite residues mod b − 1, EVERY pair passing the pinned join, and\n"
"  both sides at least b^(κs); precisely |X| ≥ B/((b−1)·p^(2s))·e^(−O(s)) and |Y| ≥ p^s·e^(−O(s)). **Hence statement (b) of item 1\n"
"  of the open list (for every c > 0) and statement (Q) (for every c < 1), as `W3/C4-AP.md` §1 states them, hold on paper.**\n"
"- **How it gets round item 9.** The window of n³ is moved by the shift h (window formula (4): the s digits of\n"
"  ⌊y³/B²⌋ + Q^s·3η²·h); for each admissible η at least (p − ⌊p/2⌋)^s shifts h move the window off the low set\n"
"  (`through_window`); one shift is then chosen by averaging, so nothing is said about h = 0. V at shift zero (item 9) stays open\n"
"  and is not needed for (b) and (Q).\n"
"- **Lean.** The three files compile unmodified; 21 public declarations on standard axioms. `from_counts` as printed matches the\n"
"  notes' §3 (hypotheses `admissible`, `prefixCount`; conclusion: the two size inequalities, `JoinInput`, one key, one low set,\n"
"  one window set, pairwise disjoint, opposite residues, `JoinPasses` on every pair). Written only (not in the printed conclusion):\n"
"  the asymptotic sizes, \"one shift h\", the form of x, Y = Q^s·T, B ≤ 2x.\n"
"- **Programs** (referee B; mutants fail as required): the window formula 0 failures in 1,778,616 tests (exhaustive at five\n"
"  splits); the lift's bound attained exactly; without the cap it fails ((5, 8): 67 < 81 good shifts for one η); band, sieve and\n"
"  `JoinInput` on translated rows without failure; only 1 × 1 all-pass products at (5, 8) and (5, 12). **No instance of the\n"
"  hypotheses of `from_counts` can be built at a computable split** (the cap forces p ≥ 5; `prefixCount` asks for rows at every h\n"
"  and fails at (5, 8)).\n"
"- **Gaps and slips in the text.** The range audit of the notes' §4 omits the interval length of C4.36's §3.1 (holds, exponent\n"
"  37/40); the quoted factor 4 should be 8 (inherited, immaterial); the weight bound 9^i could be 4^i; `prefixCount` asks for\n"
"  every h although one is used.\n"
"- **Rule notes of the checks.** Referee A: the memory cap refused on the second machine. Referee B: two sub-second Python edits on\n"
"  ivory without the limits; the memory cap refused. Reading R1 (the range of C4.36): one Python run on ivory without the\n"
"  memory cap; R2: none reported. The compile: as in C4.42.\n"
"\n")
C40 = (
"## C4.40 Conjecture 4, family G with p^8 ≤ Q ≤ p^9: many suffixes whose low list misses all but the top J = O(s/log p) positions of its own window (contributed by Lumen; pull request 212, issue 211; a written argument read twice here, no error, no counterexample; conditional on C4.36 at R ≤ p^9 (the level of reading R2); six local lemmas in Lean, compiled here unmodified; no bound on V; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/own-window/`; checks `contrib-checks/pr212/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** A written argument, contributed; read line by line with exact arithmetic (referee A) and rebuilt from the\n"
"  definitions with its own programs (referee B); both: \"proved, with the gaps filled\". **Conditional on** C4.36 run at R ≤ p^9\n"
"  with the constants of C4.37's §2.1 at A = 9: that input is now at the level of reading R2 (C4.36's pointer). Constants not\n"
"  effective and extreme: w is chosen after the drift constant; if that constant carries 3^(2n) with n = 1129, then\n"
"  w ≤ exp(−e^2480) and the threshold for p is at least about exp(e^2480), by the referees' estimate. **Not claimed:** a lower bound\n"
"  for V or V > 0 at any base; item 9; an all-pass rectangle; (X), (b), (Q); Proposition E; anything about conjecture 4; any\n"
"  explicit constant; that the count is formalised.\n"
"- **The statement** (the two referees' sentences agree): for all large primes p (not effective), p^8 ≤ Q ≤ p^9, p ∤ Q,\n"
"  10 | b = pQ, s = b/10, and a fixed small w > 0 with the interval I = {d : |d/b − 1/2| ≤ w/2}: at least p^(s−1)/(20·H₀)^s values\n"
"  η < p^s (H₀ = 4/w) such that the 2s low digits of y² and y³, y = Q^s·η, are distinct, nonzero and outside I, and every digit of\n"
"  y³ in positions 2s to 3s − J − 1 lies in I, with J = O(s/log p) (referee A: J = Θ(s/log p) is exactly what the argument gives).\n"
"  So the low list misses all but the J most significant entries of the suffix's own window.\n"
"- **§5, the estimate under joint low-word conditioning** (attacked first by both): sound; no joint law is assumed; the estimate is\n"
"  relative to the weighted low mass, and the rarity is paid once through a pointwise bound. Forced patterns exist only at the top\n"
"  J positions the argument omits (referee B, (7, 10), intervals of length p^(s−3): the leading window digit is constant over the\n"
"  low-good suffixes in 276 of 343 intervals, 271 of them forced out of I; deeper positions almost never).\n"
"- **Programs** (referee B; every mutant failed as required): 15 splits exhaustive (largest (5, 18), about 1.95 million values of\n"
"  η) and three sampled; every identity the proof uses 0 mismatches; the counts printed in the notes at (3, 20) and (7, 10)\n"
"  reproduced exactly; joint counts within 2σ of the independence prediction. Small splits test formulas only (there J > s and the\n"
"  bound is below 1). Referee A: identities at five splits; the survival of the denominator in 20,000 random cases.\n"
"- **Lean.** `Window.lean` compiles unmodified, six local lemmas, standard axioms. Against the notes: `denominator` needs p ∤ 3,\n"
"  m ≤ s, s ≥ 2 (not stated where cited); `first_mode` proves the one-term factorisation only (the statement about the whole sum is\n"
"  written).\n"
"- **The conditional application** of the notes' §1 to a rectangle claims nothing: after the pigeonhole the rectangle passes on\n"
"  every pair or fails on every pair.\n"
"- **Rule notes of the checks.** Referee A: one early look at a finished run; the memory cap refused on the second machine.\n"
"  Referee B: two ivory checks ran into the time limit; two edits and one empty Python call on ivory without the limits; both looks\n"
"  before their due times; a third batch (p = 2, empty) without its own busy count; a path in a copied traceback replaced by the\n"
"  script name. The compile: as in C4.42.\n"
"\n")
t = get(E); i = t.index("## C4.39 "); files[E] = t[:i] + C42 + C41 + C40 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.42, C4.41, C4.40 above C4.39", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    # referee work in progress since 2026-12-15 04:58 (remove each pair when both reports are in and read):\n                    "contrib-checks/pr212/", "contrib-checks/pr214/", "contrib-checks/pr216/", "contrib-checks/compile-2026-12-28/",\n    "contrib-checks/pr204-range/",\n',
        "                    # the empty output of a run the referee stopped unfinished (C4.42)\n"
        '                    "contrib-checks/pr216/B/t3_b60prog40.out",\n'
        "                    # referee work in progress since 2026-12-15 04:58 (remove each pair when both reports are in and read):\n")
rep(PP, '"C4.38", "C4.39", "Z12.9"', '"C4.38", "C4.39", "C4.40", "C4.41", "C4.42", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check, all three written arguments with Lean files"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 210 are checked and recorded;", "Pull requests\n  46 to 216 are checked and recorded;")
rep(OP, "R prime to p with p⁶ ≤ R ≤ p⁷, b = pR,", "R prime to p with p⁶ ≤ R ≤ p⁷ (on paper also up to R ≤ p⁹, re-derived once more from the start with\n  wider block sizes: readings R1 and R2, `contrib-checks/pr204-range/`), b = pR,")
rep(OP, "argument, one part (the re-run of C4.36 at larger R) checked in outline only; nothing in Lean;",
        "argument, its re-run of C4.36 at larger R re-derived once from the start at A = 9 (reading R2); nothing in Lean;")
rep(OP, "conditional on C4.37, with the selection step compiled (C4.39); no lower bound on V",
        "conditional on C4.37 (its section 5 at the level of reading R2), with the selection step compiled (C4.39); no lower bound\n  on V at shift zero")
NB = ("- **Many suffixes whose low list misses most of its own window** (contributed by Lumen, pull request 212, checked twice here\n"
"  and compiled: `contrib-checks/pr212/`): on bases b = pQ with p a large prime, p⁸ ≤ Q ≤ p⁹, at least p^(s−1)/(20H₀)^s\n"
"  suffixes whose low list misses all but the top J = O(s/log p) positions of its own window; a written argument,\n"
"  conditional on C4.36 at R ≤ p⁹ (reading R2), six local lemmas in Lean, constants not effective; no bound on V\n"
"  (`contrib/lumen/own-window/`; `EXPERIMENTS.md` C4.40).\n"
"- **Statements (b) and (Q) on paper** (contributed by Lumen, pull request 214, checked twice here and compiled:\n"
"  `contrib-checks/pr214/`): for every κ < 1/8, at infinitely many bases, single-mask rectangles every pair of which passes\n"
"  the pinned join with both sides at least b^(κs), on a translated prefix progression (one shift h moves the window); four\n"
"  contributed written arguments (C4.36 on the wider range, C4.37's transfer estimate, C4.38, this one), each read twice here,\n"
"  the range extension a third time; nothing formalised beyond finite steps (`from_counts`), no effective threshold, no base\n"
"  in range computable, no person has read it; nothing about conjecture 4 (`contrib/lumen/cube-lifts/`; `EXPERIMENTS.md` C4.41).\n"
"- **A full disjointness matrix on the pinned join** (contributed by Lumen, pull request 216, checked twice here, one step\n"
"  read a third time, and compiled: `contrib-checks/pr216/`): on the translated progression, d = ⌊b/10⁷⌋ marker digits and\n"
"  injective maps from the subsets of [d] into both lists such that a pair passes exactly when the two sets are disjoint:\n"
"  the existence half of Proposition E, on paper, conditional on C4.36 to C4.41 as stated there; finite steps in Lean\n"
"  (`realize`, `pair`); not Proposition E, nothing about conjecture 4 (`contrib/lumen/markers/`; `EXPERIMENTS.md` C4.42).\n")
rep(OP, "  C4.39).\n\n## 2. Open and unclaimed", "  C4.39).\n" + NB + "\n## 2. Open and unclaimed")
rep(OP, "### High-value targets (2026-12-27; a judgement, highest first)", f"### High-value targets ({DAY}; a judgement, highest first)")
TA = ("**A. The constructive half of Proposition E** (conjecture 4, item 1; claimed in part: issue 217, the prefix side): for the\n"
"marker structure of C4.42, or any other, a homogeneous family with its moduli, the marker data and the encoders computable in\n"
"time polynomial in d, and samplers with success 2^(−o(d)). The existence half is on paper (C4.42, conditional on recorded\n"
"entries as stated there); the notes' own sampler reaches 2^(−O(b)) per vector only. With Theorem I, Proposition E and\n"
"conjecture 4 together would contradict the Orthogonal Vectors conjecture: this target is a route to a CONDITIONAL refutation,\n"
"nothing more.\n\n"
"**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1): a formalisation of the analytic inputs (C4.36's\n"
"sections 2 to 7 and the transfer estimate of C4.37), effective thresholds, or a reading by a person. What exists in Lean is\n"
"finite steps only: the selection step (C4.39), `from_counts` (C4.41), `realize` and `pair` (C4.42).\n\n"
"Next, existence of nice numbers beyond prime powers:")
rep(OP, "First, existence of nice numbers beyond prime powers:", TA)
t = get(OP); a = t.index("Open and takeable: (a) whether the dense"); b = t.index("Results about methods in a model do not count.", a)
I1 = ("Open and takeable: (a) whether the dense\n"
"   bound gives SMK_≥ on single-mask inputs below about (b·2^b)^(2−η) (padding gives it above); (c) any lemma toward the bound\n"
"   of SMK_≥ (no method toward it is in the record). Statement (b) (a single-mask all-pass rectangle with sides at least\n"
"   2^(c·b) at infinitely many b) and statement (Q) (infinitely many bases with valid lists of at least 2^(b^c) entries each,\n"
"   every pair passing) hold on paper on a translated prefix progression, (b) for every c > 0 and (Q) for every c < 1 (C4.41:\n"
"   four contributed written arguments, each read twice here, the range extension of C4.36 a third time; nothing formalised\n"
"   beyond finite steps, no effective threshold, no base in range computable, no person has read it). Known besides: the bound\n"
"   of C4.34 (contributed; it holds for every all-pass rectangle on valid lists, says something only from b ≈ 445 at pinned\n"
"   lengths and allows sides up to about B^(1/2)); every separated family has smaller side below 2.9·B^(1/3) (C4.35); on real\n"
"   lists at small bases all-pass rectangles are tiny (single mask at most 2 × 2 at b ≤ 30); in the three-part family of C4.35\n"
"   the construction lacks on paper only the prefix count (X) (item 8 below), its suffix half (Y0) proved on paper (C4.36) and\n"
"   a shortened form of (X) counted (C4.37), and the rectangle is empty at the bases computed; on family G (b = PQ, 10 | b,\n"
"   3 ≤ P ≤ b^(1/8−ε)) sides at scale b^Ω(s) at shift zero are equivalent to the internal suffix count V being of that scale\n"
"   (C4.38; its selection step compiled, C4.39), V is counted in part (C4.40) and stays open (item 9), and C4.41 goes round it\n"
"   by a translate; on that translated progression a full disjointness matrix on d = ⌊b/10⁷⌋ marker digits exists on paper,\n"
"   conditional (C4.42, the existence half of Proposition E). On the refuting side nothing is known without a hardness\n"
"   assumption: the pinned bound pays for the output, so (Q) contradicts nothing by itself (C4.22); it is only necessary for a\n"
"   pointwise reduction from Orthogonal Vectors, which needs a sampler as well (Proposition E of C4.5), and the constructive half\n"
"   of Proposition E is target A above. ")
files[OP] = t[:a] + I1 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": I1, "times": 1})
rep(OP, "(ii) on the proving side, the open statements (a) to (c) of item 1;", "(ii) on the proving side, the open statements (a) and (c) of item 1;")
rep(OP, "8. **(X)** (item 1 (b); stated exactly", "8. **(X)** (item 1; (b) and (Q) hold on paper by another route, C4.41, so (X) matters for the construction of C4.35\n   itself; stated exactly")
rep(OP, "9. **A lower bound for V on family G** (a partial count is under check, pull request 212; item 1 (b); C4.38, its selection step compiled in C4.39):",
        "9. **A lower bound for V on family G** (unclaimed; a target of its own below A and B: (b) and (Q) no longer depend on it,\n   C4.41 goes round it by a translate; a partial count, C4.40; C4.38, its selection step compiled in C4.39):")
rep(OP, "   Not known: no base of the family is computable;",
        "   Counted in part (C4.40, contributed, conditional on C4.36 at R ≤ p⁹): at p⁸ ≤ Q ≤ p⁹ many suffixes whose low list misses all\n   but the top J = O(s/log p) positions of its own window; not a bound on V. Not known: no base of the family is computable;")
rep(OP, "C4.32), SMK_≥ (C4.32, between conjecture 4 and the dense bound), and (Q): are there",
        "C4.32) and SMK_≥ (C4.32, between conjecture 4 and the dense bound). *On paper* (C4.41, contributed; nothing formalised\n    beyond finite steps), for every c < 1: (Q): are there")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
t = get(RM); a = t.index("- **Where each side stops:** the per-query window query and SMK_≥"); b = t.index("\n", a)
NR = ("- **Where each side stops:** on the refuting side, statement (b) (single-mask all-pass rectangles with sides 2^(c·b)) and statement (Q) (valid lists of at least 2^(b^c) entries each on which every pair passes) hold on paper on a translated prefix progression at infinitely many bases (C4.41, contributed, read twice; four contributed written arguments, nothing formalised beyond finite steps, no effective threshold), and on it a full disjointness matrix on d = ⌊b/10⁷⌋ marker digits exists on paper, conditional (C4.42). "
      "What a conditional refutation through Orthogonal Vectors still needs is the constructive half of Proposition E (computable data and samplers with success 2^(−o(d)); claimed in part, issue 217), and (Q) by itself contradicts nothing (C4.22). "
      "On the proving side the per-query window query and SMK_≥ stand as before (C4.3, C4.32) and the bound of C4.34 on every all-pass rectangle says something only from b ≈ 445 at pinned lengths; conjecture 4 stays open and none of this decides it.")
files[RM] = t[:a] + NR + t[b:]
LOG.append({"file": RM, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NR, "times": 1})
rep(RM, "so it needs large rectangles on which every pair passes (statement (Q)), of which we found none.",
        "so it needs large rectangles on which every pair passes (statement (Q), which holds on paper by a contributed argument, C4.41) and a sampler (the constructive half of Proposition E, open).")

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "positions); its rectangle is empty at the bases computed. On the bound side nothing below",
        "positions); its rectangle is empty at the bases computed, while (Q) and (b) hold on paper by another route, a translated\n  prefix progression (C4.41). On the bound side nothing below")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.40, C4.41, C4.42 recorded (pull requests 212, 214, 216, Lumen; each read twice, three third readings, compiled): statements (b) and (Q) hold on paper on a translated progression; the existence half of Proposition E on paper, conditional; issue 217 (the constructive half, prefix side) claimed and open; conjecture 4 open).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = f"## {DAY}:"
assert hd not in t
i = t.index("\n## ")
files[J] = t[:i] + (f"\n## {DAY}: recorder round 164\n\n- **Recorder, {DAY} {ST} UTC (round 164):** C4.40, C4.41, C4.42 recorded (pull requests 212, 214, 216; readings R1, R2, R3); pointers C4.36, C4.37, C4.38, C4.39; OPEN (1(e), 46 to 216, contributed bullets, targets A and B at the top of section 2, item 1 (b) and (Q) on paper, items 8 and 9, 2(g)), README (conjecture-4 section, director's judgement), DEAD-ENDS one clause; pr212/pr214/pr216/compile-2026-12-28/pr204-range exclusions removed, one empty output excluded; plan line 4: pull requests 212, 214, 216 checked and recorded with three third readings, issue 217 claimed and open; not pushed.\n") + t[i:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r164_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
