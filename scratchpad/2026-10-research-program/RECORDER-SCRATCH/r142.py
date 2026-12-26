import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-26"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
LEANNOTE = "not in Lean (the Lean file holds identities and small auxiliary lemmas whose bounds are hypotheses; compiled here unmodified, exit 0, no warnings, the three standard axioms or a subset)"
ENTRY = (
"## C4.27 Conjecture 4 at e = 1: an explicit constant in the strip of the size bound, K = 2^(2^96035) for every b ≥ 2 and 1 ≤ s ≤ 7, and 1000 at every base with condition (A) (u = b^(1/48000) ≥ 2^40, τ(b) ≤ u: every b ≥ 2^(2^96032), none below 2^1,920,000); with C4.23 and C4.25 one explicit constant for every b ≥ 2 and s ≥ 1 (contributed by Lumen; pull request 180, issue 179; written; read twice here; not in Lean; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-26; merged 13:59 UTC; `contrib/lumen/effective-strip/`; checks `contrib-checks/pr180/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26e.md`; Lean compile `contrib-checks/compile-2026-12-26e/REPORT.md`)\n"
"\n"
"- **Limits first.** Below the cutoff of (A) the proof uses the TRIVIAL count (|X||Y| ≤ (b − 1)B·B, ratio at most b^8 < K): at\n"
"  every base that can be computed, and at every base of the strip where (A) fails, the explicit bound says nothing beyond the\n"
"  trivial one. 1000 is NOT proved in the strip at those bases (in particular not for 210 ≤ b < 2^1,920,000, s ≤ 7); there only\n"
"  C4.26's undetermined constant stands, now with the ceiling K. Nothing of the theorem can be tested on data. Nothing about\n"
"  the actual lists; nothing decides conjecture 4. Not in Lean: `Effective.lean` (compiled here unmodified, exit 0, no\n"
"  warnings, the three standard axioms) holds four elementary real-number lemmas (`coverMass`, `noCover`, `recover`,\n"
"  `roundBound`) in which every geometric input is a hypothesis and no variable is tied to a base, a rectangle or a window.\n"
"- **The statement** (referee A's sentence; B's agrees): \"For every b ≥ 2 and 1 ≤ s ≤ 7, every (W\\*) rectangle at e = 1\n"
"  (X ⊂ [B, bB), Y ⊂ [0, B), |Y| ≥ 2, no fibre hypothesis) has |X||Y| ≤ K·b^(1/3)·B with K = 2^(2^96035); for every b with\n"
"  u = b^(1/48000) ≥ 2^40 and τ(b) ≤ u (in particular every b ≥ 2^(2^96032)) the bound holds with 1000 at 2 ≤ s ≤ 7 and as\n"
"  |X||Y| < b^(4/3 − 1/48000) at s = 1.\" No compactness step: every size comparison is explicit. With C4.23 and C4.25: one\n"
"  explicit constant max(1000, K) = K for every b ≥ 2 and s ≥ 1 at e = 1; 1000 holds at 2 ≤ b ≤ 209 (every s), at b ≥ 210 with\n"
"  s ≥ 8, and at every (A)-base with s ≤ 7.\n"
"- **Who re-derived what.** Referee A: every step of §§0 to 4, the constants extracted from the cited notes (C4.26 §§1 to 3,\n"
"  C4.25 §§2, 3, C4.21 §1), the new union estimate, (13)/(14), and an exact ledger of 138 exponent lines (`A/out_ledger.txt`):\n"
"  every line holds; apart from exact equalities the smallest margin is 0.6 exponents of u. Referee A's lemma run on the test\n"
"  machine was killed (exit 137) before it printed anything, cause not established, not repeated: 0 cases, 0 of 7 mutants run,\n"
"  so A's checks of the union estimate, the short count and (13)/(14) are by hand only. Referee B: \"Removing (A)\" (b ≥\n"
"  2^(2^96021) already suffices), the union estimate and the iteration of §3 (102,733 adversarial unions, 0 failures, four\n"
"  mutants caught), the interpolation estimate (14) at l = 1, 3 (26,794 coefficient checks, 0 failures, three mutants caught),\n"
"  the budget of §§3, 4, and of §2 the three-term bound, (3), the final divisibility count and Z ≤ 48; B only read (4) to (6),\n"
"  the cell argument behind (7) and the cited constants of C4.26 and C4.21. Weak tests (B): its two-column exact counts cannot\n"
"  tell the bound from its mutants (no power); the \"6 lines per cell\" check reached only 2 lines.\n"
"- **Slips of the text** (none changes a statement): D ≤ u^2688 where the text rounds to u^2700; the union estimate's constants\n"
"  are 2^(2/3)·V′λ^(1/3) and 2(J − 1); \"17·96000 ≤ 2^32\" is loose; the k/m bound in §2 is unexplained, as in C4.26; (10) is\n"
"  strict. The contributor's kill rules of issue 179 are met (B). No breach reported by either referee.\n"
"\n"
f"## EX.19 A twisted quadratic lemma for cubes, with a small undetermined fraction of free digit factors: a part of (O2) of P13 (contributed by Lumen; pull request 178, issue 177; written; read twice here; {LEANNOTE}; asymptotic, nothing at any computable base) (2026-12-26; merged 13:15 UTC; `contrib/lumen/twisted-slopes/`; checks `contrib-checks/pr178/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26d.md`; Lean compile `contrib-checks/compile-2026-12-26d/REPORT.md`)\n"
"\n"
"- **Limits first.** Conditional on seven elementary tools of EX.18's §§1 to 3 (referee B's list: the root measure of each class\n"
"  modulo b − 1; the boundary estimate (2), used at modulus N·T⁸ where EX.18 states it for N and NT, both referees re-derived it\n"
"  there; the translation estimate and the interval van der Corput step (3); the Fejér smoothing facts; the digit Fourier\n"
"  estimate; the carries and their Fourier centres; the hit count (9) with the linear conclusion of (11)); NOT on EX.18's theorem,\n"
"  its four-corner count or its §4. No η, no threshold; the fraction of free positions is η/2 with η unknown and tiny: this is\n"
"  NOT (O2) in full, NOT Lemma Q with free factors at a positive proportion fixed in advance, NOT H1, and gives no existence.\n"
"  The estimate cannot be tested at any computable base (k = ⌊λL⌋ = 0 there). Not in Lean (`Twist.lean`: three identities and\n"
"  one small inequality lemma).\n"
"- **The statement** (referee A's sentence; B's agrees): for fixed τ > 0 there is η(τ) > 0 such that for every sufficiently\n"
"  large admissible base (threshold not computed), every class mod b − 1 of I_b and A_b, all integers c_j (8k ≤ j < L) that are\n"
"  units at at least τL positions in [.01L, .99L], every real polynomial P of degree at most 3 and every |B| ≤ 1 of\n"
"  (n mod T, ⌊n²/(NT²)⌋, ⌊n³/(N²T²)⌋) (T = b^⌊λL⌋), the twisted average is at most N^(−η); with arbitrary single-digit factors\n"
"  at any ηL/2 further positions of n² and n³ it is at most N^(−η/3). With the zero twist and no weight it gives the pure lemma\n"
"  for every S ⊂ [.01L, .99L] again, through §§2 to 4 alone (B: a second route to that part of (O1)).\n"
"- **Checks.** Both referees re-derived every step specific to 178. Referee A: eight finite lemma tests, 0 failures; its run of\n"
"  exact averages crashed at b = 5 on a bug of its own (empty A_b, no guard): no data, not repeated. Referee B: the twist and\n"
"  free-factor search, cut after b = 24 (bases 8 to 24): from b = 17 on every twisted maximum within 0.8 to 1.3 times a\n"
"  random-phase control on the same set, free-factor maxima within 10 % of it, nothing resonates; k = 0 at every computable base,\n"
"  so the search cannot test the theorem. B's lemma tests: seven families, about 1.37 million exact cases, 0 failures, all three\n"
"  mutants caught; one explicit size window of §4 fails at k = 50 and holds from k = 100 (a large-base threshold, not a gap);\n"
"  its test of the hit count (9) was weak (only 20 cases qualified).\n"
"- **Slips and breaches.** Of the text (A): six, none of substance (among them the boundary estimate used outside its stated\n"
"  moduli without saying so). Referee B read §5's short proof before writing its first note, and its start command held a\n"
"  no-op `sleep 0`; one state time was written before reading the clock (replaced at once).\n"
"\n"
f"## EX.18 The pure quadratic lemma for cubes in the full range, with a power saving, at every sufficiently large admissible base: (O1) of P13 settled in writing (contributed by Lumen; pull request 176, issue 175; written; read three times here (referee A follows the text, referee B from the foundations with its own code, a third, adversarial reading); {LEANNOTE}; asymptotic, nothing at any computable base) (2026-12-26; merged 13:15 UTC; `contrib/lumen/local-slopes/`; checks `contrib-checks/pr176/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26d.md`; Lean compile `contrib-checks/compile-2026-12-26d/REPORT.md`)\n"
"\n"
"- **Limits first.** η and b₀ are not evaluated; as written the proof needs b₀(τ) of the order of exp(5·10⁸/τ²) and more (A; the\n"
"  third reading's form: ln b/(38.4 + 20·ln(C·ln 2b)) ≥ 2.5·A·10⁷/τ² with an absolute A that the text does not track), far above\n"
"  EX.6's 10^150: nothing at any computable base, and no data can test the saving. Pure only: nothing about arbitrary factors\n"
"  at other positions ((O2), Lemma Q with free factors, H1), nothing about the existence of a nice number; no improvement of\n"
"  the cubic Weyl exponent of EX.11 (only Weyl's 1/4 is used). Not in Lean: `Slopes.lean` holds seven identities and lemmas;\n"
"  the digit-level expansion of §4 (lines 421 to 451), which the third reading names as the weakest-documented step, is covered\n"
"  by no Lean file (all three readers re-derived it).\n"
"- **The statement** (referees A and B agree; the order of quantifiers is the one the proof gives: the notes' lines 14 to 18\n"
"  state it in the wrong order, intended and proved is ∃η ∃b₀ ∀b ∀S ∀c, the third reading): for every fixed τ ∈ (0, 1] there are\n"
"  η(τ) > 0 and b₀(τ) such that for every admissible base b ≥ b₀(τ) (b mod 5 ≠ 1, b mod 4 ≠ 3; prime powers and composite bases,\n"
"  even and odd), every S ⊆ [0, L) with |S| ≥ τL (the endpoints allowed) and all units c_j modulo b:\n"
"  |E_(n∈A_b) e(Σ_(j∈S) c_j·d_(L+j)(n³)²/b)| ≤ N^(−η(τ)), N = b^L; the same on every class modulo b − 1 inside I_b. Hence pure\n"
"  Lemma Q at every fixed rate e^(−Kb) in the full range: **(O1) of P13 is settled in writing.**\n"
"- **How it passes half the band** (A's and B's words): differences first, expansion after. After four differencing steps the\n"
"  phase is linear in the digits, at Fourier cost O(log b) per digit instead of √b; the carries are expanded exactly at cost\n"
"  b^(o(L)), subpower only because the base grows; the term 6rs′n of EX.10 is kept as input, its digits become moving\n"
"  frequencies, and the root interval is cut into pieces with an exceptional set counted.\n"
"- **Does it prove too much?** (the third reading, §1): on five inputs where the conclusion is false or not expected, a named\n"
"  step fails: non-units (lines 296 and 520, the preimage bound); linear phases or digits of n (the same lines, the 16-vertex\n"
"  sum, and the spacing count of lines 255 to 268); the lowest and the top digits (lines 195 to 196, 389, 476 to 480, 281 to\n"
"  282, 434, 510); |S| = o(L) (the absorption of lines 88 to 97 and the margins of lines 237, 301, 401, 430, 443); a class modulo\n"
"  a power of b or a short interval (lines 105, 128, 304, 489).\n"
"- **Who re-derived what.** Referee A: every step and exponent, only the textbook facts read. Referee B: the logical skeleton of\n"
"  both cases and every finite identity, not the standard analytic tools line by line. The third reading: §§1 to 4 in full\n"
"  (only the divisor bound and the Fejér tail read), before opening A or B.\n"
"- **Data.** Referee B, exhaustive over every S and every unit vector on A_b and on each class, at the admissible bases 12, 13,\n"
"  14, 17, 18, 20, 22, 24, 25, 28, 29, 30, 32: the whole band at most 4.4·|A_b|^(−1/2), worst noise-normalised score 1.43, no\n"
"  resonance (the classes outside the sieve classes were not run). B's lemma tests: eleven tests A to K, 0 failures, from 400 to\n"
"  44,278 cases (35 bases for A, every base up to 128 for C), all ten mutants caught. Referee A: (14) with actual carries on\n"
"  10,080 cases, the four-corner identity on 3,000, the root interval and sieve class at 239 bases, majorant constant at most\n"
"  1.393, 0 failures (no mutants); exact averages at b ≤ 30, no resonance. The third reading: exact identity checks (`C/ids.py`).\n"
"- **What changes in our record.** Of \"Open, exactly\" in P13, (O1) is answered; (O2) stays, now with a first step (EX.19); H1\n"
"  stays open; EX.3 (existence at odd prime powers conditional on H1) is unchanged; nothing here gives a nice number at any base.\n"
"- **Slips and breaches.** Of the text: the Lipschitz constant T^(3/20) where T^(1/10) holds; a spacing given loosely; terms\n"
"  dropped in (9) without comment; the class modulo d handled in passing; the quantifier order: none changes the result.\n"
"  Referees: A wrote one state time before reading the clock and its start command held a no-op `sleep 0`; B read the clock\n"
"  while waiting, chained a second run that never started and printed one test line twice; the third reading ran its identity\n"
"  checks on ivory (under a second).\n"
"\n")
t = get(E); i = t.index("## C4.26 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.27, EX.19, EX.18 inserted at the top", "times": 1})
rep(E, "compactness choice of an exponent, so it gives no K, no κ and no threshold.",
       f"compactness choice of an exponent, so it gives no K, no κ and no threshold [{DAY}: an explicit ceiling K = 2^(2^96035) is C4.27\n  (contributed); 1000 in the strip only at bases with its condition (A)].")
rep(E, "length s ≥ 1 every (W\\*) rectangle at e = 1 with at least two columns has |X|·|Y| ≤ max(1000, K)·b^(1/3)·B**.",
       f"length s ≥ 1 every (W\\*) rectangle at e = 1 with at least two columns has |X|·|Y| ≤ max(1000, K)·b^(1/3)·B** [{DAY}: with K\n  explicit, K = 2^(2^96035), C4.27].")
rep(E, "- **Correction to EX.5 (scoped):** an ℓ¹ method does prove the pure case below half the band;",
       f"- **Correction to EX.5 (scoped):** an ℓ¹ method does prove the pure case below half the band [{DAY}: the full range is EX.18\n  (contributed, another method)];")
rep(E, "at x = 1 it is the classical open problem of beating Weyl for cubic sums with q ≈ N², here for\n  prime-power q.",
       f"at x = 1 it is the classical open problem of beating Weyl for cubic sums with q ≈ N², here for\n  prime-power q. [{DAY}: (O1) is reached without such a saving, EX.18 (contributed).]")
rep(E, "quadratic phases have exactly √b; the pure case (all other factor",
       f"quadratic phases have exactly √b [{DAY}: EX.18 passes in the pure case by differencing first, so that only linear digit phases are expanded; the ℓ¹ obstruction for arbitrary factors stands, and EX.19 pays for at most ηL/2 of them]; the pure case (all other factor")
rep(E, "- **No lemma toward Lemma Q was proved; the route stops**",
       f"- [{DAY}: EX.18 (contributed) passes where this route stops, in the pure case only, by four differences that keep the n-dependent terms as inputs whose digits become moving frequencies.] **No lemma toward Lemma Q was proved; the route stops**")

PP = "PUBLIC/publish.py"
rep(PP, '    # fourth batch of 2026-12-26: under check (remove this entry line and this comment when the reports are in)\n'
        '    "contrib-checks/pr176/", "contrib-checks/pr178/", "contrib-checks/compile-2026-12-26d/", "contrib-checks/ASSIGNMENTS-2026-12-26d.md",\n'
        '    # fifth batch of 2026-12-26: under check (remove this entry line and this comment when the reports are in)\n'
        '    "contrib-checks/pr180/", "contrib-checks/compile-2026-12-26e/", "contrib-checks/ASSIGNMENTS-2026-12-26e.md",\n', "", log=False)
rep(PP, '"C4.25", "C4.26", "F12S.23"', '"C4.25", "C4.26", "EX.18", "EX.19", "C4.27", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "four batch lines removed; IDs EX.18, EX.19, C4.27", "times": 1})

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("- **(e) Claims and checks.**"); z = t.index("In work here since 2026-12-26: existence at odd admissible prime powers", a)
old2 = "Pull requests 46 to 174 are checked and recorded; every\n  claim up to issue 173 was delivered and is closed,"
z2 = t.index(old2, a)
files[OP] = t[:a] + "- **(e) Claims and checks.** Claimed: nothing; under check: nothing. " + t[z:z2] + \
    "Pull requests 46 to 180 are checked and recorded; every\n  claim up to issue 179 was delivered and is closed," + t[z2 + len(old2):]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "(e)", "new": "claimed nothing; under check nothing; 46 to 180; 179", "times": 1})
rep(OP, "  172: every base and every block length, constant max(1000, K) (`contrib/lumen/short-periods/`; `EXPERIMENTS.md` C4.26).\n",
        "  172: every base and every block length, constant max(1000, K) (`contrib/lumen/short-periods/`; `EXPERIMENTS.md` C4.26).\n"
        "- **The pure quadratic lemma for cubes in the full range** (contributed by Lumen, pull request 176, read three times here:\n"
        "  `contrib-checks/pr176/`): a power saving N^(−η) for every S with |S| ≥ τL at every sufficiently large admissible base; (O1)\n"
        "  of P13 settled in writing; η and the threshold not evaluated, nothing at any computable base (`contrib/lumen/local-slopes/`;\n"
        "  `EXPERIMENTS.md` EX.18).\n"
        "- **A twisted version with a few free digit factors** (contributed by Lumen, pull request 178, read twice here:\n"
        "  `contrib-checks/pr178/`): free factors at at most ηL/2 positions, η undetermined and tiny; a part of (O2), not H1, nothing\n"
        "  at any computable base (`contrib/lumen/twisted-slopes/`; `EXPERIMENTS.md` EX.19).\n"
        "- **An explicit constant in the strip of the size bound** (contributed by Lumen, pull request 180, read twice here:\n"
        "  `contrib-checks/pr180/`): K = 2^(2^96035) for 1 ≤ s ≤ 7 at every base, 1000 only at bases with b^(1/48000) ≥ 2^40 and\n"
        "  τ(b) ≤ b^(1/48000); below that only the trivial count is explicit (`contrib/lumen/effective-strip/`; `EXPERIMENTS.md` C4.27).\n")
rep(OP, "(i) **an explicit constant\n"
        "   in the strip b ≥ 210, 1 ≤ s ≤ 7** (claimed, issue 179; make the contradiction argument of C4.26 effective, or extend C4.25's argument below\n"
        "   s = 8);",
        "(i) **a constant of moderate size\n"
        "   in the strip b ≥ 210, 1 ≤ s ≤ 7 at the bases where condition (A) of C4.27 fails** (all computable ones): the constant there\n"
        "   is explicit but astronomically large (K = 2^(2^96035), C4.27), and only the trivial count is explicit below the cutoff; a\n"
        "   moderate constant would change no status, since the size bound does not decide conjecture 4;")
rep(OP, "4. **The middle digits** (P13: H1 and its open parts, (O1) first). H1 carries our conditional existence theorem for odd prime\n"
        "   powers (EX.3)",
        "4. **The middle digits** (P13: H1 and its open parts). (O1), the pure lemma in the full range, is settled in writing (EX.18,\n"
        "   contributed); the target is (O2) in full (arbitrary factors at Θ(L) band positions; a first step with at most ηL/2 free\n"
        "   positions, EX.19), then H1. H1 carries our conditional existence theorem for odd prime\n"
        "   powers (EX.3)")
rep(OP, "the pure case (all other factors equal to 1) below half the band is proved by an ℓ¹ method (EX.6).",
        "the pure case (all other factors equal to 1) is proved below half the band by an ℓ¹ method (EX.6) and in the full range,\n  with a power saving, by differencing first (EX.18, contributed).")
rep(OP, "  - *Proved toward it (EX.6; written, refereed once):* pure Lemma Q for cubes,",
        "  - *Proved toward it (EX.18; contributed; written, read three times; not in Lean):* pure Lemma Q for cubes in the full range:\n"
        "    for every fixed τ ∈ (0, 1] there are η(τ) > 0 and b₀(τ) (neither evaluated) such that for every admissible b ≥ b₀, every\n"
        "    S ⊆ [0, L) with |S| ≥ τL and all units c_j, the average over A_b (and over each class modulo b − 1) is at most N^(−η), so (O1)\n"
        "    is settled in writing; asymptotic, nothing at any computable base. *(EX.19; contributed; written, read twice):* a twisted\n"
        "    version with arbitrary single-digit factors at at most ηL/2 further positions, η undetermined. *(EX.6; ours; written,\n"
        "    refereed once):* pure Lemma Q for cubes,")
t = get(OP); a = t.index("  - *Open, exactly* [contributions claiming (O1) in full"); z = t.index("    core of H1).", a) + len("    core of H1).")
files[OP] = t[:a] + ("  - *Open, exactly:* (O2) arbitrary factors at Θ(L) band positions, or at a positive proportion of all positions fixed in\n"
    "    advance (a first step: at most ηL/2 free positions with an undetermined η, EX.19, contributed); H1 itself; explicit η and\n"
    "    thresholds for EX.18 and EX.19; either of them in Lean.") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "Open, exactly (with bracket)", "new": "current", "times": 1})
rep(OP, "for s ≤ 7 with the absolute\n  constant K that C4.26 does not determine (conjecture 4, 2(g);",
        "for s ≤ 7 with the explicit,\n  astronomically large constant K = 2^(2^96035) of C4.27 (1000 at bases with its condition (A)) (conjecture 4, 2(g);")
rep(OP, "beyond 209 at s ≤ 7 only the undetermined K (C4.26). What stays:\n  an explicit constant in the strip b ≥ 210, 1 ≤ s ≤ 7 (high-value item 2).",
        "beyond 209 at s ≤ 7 the explicit K = 2^(2^96035) (C4.27), and 1000 at bases with\n  its condition (A). What stays: a constant of moderate size in the strip at the bases where (A) fails (high-value item 2).")
rep(OP, "in the strip b ≥ 210, 1 ≤ s ≤ 7 only an absolute K that the proof\n    does not determine.",
        "in the strip b ≥ 210, 1 ≤ s ≤ 7 the constant is explicit but\n    astronomically large (K = 2^(2^96035), C4.27), 1000 holds there at every base with condition (A) of C4.27, and below that\n    cutoff only the trivial count is explicit.")
rep(OP, "Open on this side: an\n    explicit constant in that strip;",
        "Open on this side: a\n    constant of moderate size in that strip at the bases where (A) fails (all computable ones);")
rep(OP, "`short-periods/`, `query-barrier/`.)", "`short-periods/`, `query-barrier/`, `effective-strip/`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.26;", "- **Separated families (C4.5–C4.27;")
rep(RM, "and an absolute K that\n  the proof does not determine in the strip b ≥ 210, 1 ≤ s ≤ 7;",
        "and in the strip b ≥ 210,\n  1 ≤ s ≤ 7 an explicit but astronomically large constant (C4.27, contributed);")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: EX.18 recorded (contributed by Lumen, pull request 176; written; read three times; not in Lean; asymptotic): pure Lemma Q for cubes in the full range, (O1) of P13 settled in writing. EX.19 recorded (pull request 178; written; read twice; not in Lean): a twisted version with at most ηL/2 free factors, a part of (O2). C4.27 recorded (pull request 180; written; read twice; not in Lean): the strip's constant explicit, K = 2^(2^96035), 1000 at bases with (A). No nice number at a new base; H1 open; conjecture 4 open both ways.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 142):** EX.18 (176, (O1) settled in writing), EX.19 (178, a part of (O2)), C4.27 (180, the strip's constant explicit) recorded; pointers in EX.5, EX.6, EX.10, EX.11, C4.26; "
    "OPEN and README rewritten to the current state; the fourth and fifth batches' exclusions removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 142 done).** EX.18, EX.19, C4.27 recorded; pointers in EX.5, EX.6, EX.10, EX.11, C4.26 (two);\n"
    "  OPEN (1(e), three contributed lines, high-value items 2 and 4, P13, P16, P17, 2(g)), README (one clause); four exclusion lines\n"
    "  removed; log `RECORDER-SCRATCH/clerk-2026-12-26g.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r142_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
