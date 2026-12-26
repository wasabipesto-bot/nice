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
ENTRY = (
"## Z12.9 The Lean existence proof (Z12.2, Z12.7, Z12.8) does not extend as it stands to bases that are not prime powers: at every even base that is not a power of 2 (and every base with a small prime-power component) no frequency set serves both consumers of its sparse bridge, so that step needs a new argument, not a restated lemma; every use of the one-prime hypothesis classified at b = 2ℓ (ours; an assessment with proofs and exact counterexamples; refereed once and repaired; NOTHING about the existence of nice numbers at such bases is proved or excluded; no Lean) (2026-12-26; author 20:54–21:17 UTC, repairs 21:38 UTC; referee 21:26–21:35 UTC; `Z12/N6-NOT-PRIME-POWERS.md`, files `Z12/n6/`; referee `Z12/N6-REFEREE.md`, files `Z12/n6-ref/`)\n"
"\n"
"- **Limits first.** Nothing is proved or disproved about existence at any base that is not a prime power. The obstruction is to\n"
"  the package's DESIGN (one frequency set that must be near every small frequency and satisfy the large sieve's off-diagonal\n"
"  bound at digit position ℓ), within its parameter relations; the statement the bridge feeds (`BridgeInput`) is NOT shown false,\n"
"  and it is a statement about the port's spectrum (denominators coprime to b), so a route that changes the spectrum changes that\n"
"  statement too. One author, one referee; the readings of the outside package are readings of Lean text by both, nothing\n"
"  compiled; the closure tables are an earlier audit's. Proposition N6.2′ is the referee's own, re-derived by the author; Lemma\n"
"  N6.7 (roots modulo 2^t) was written by the author AFTER the referee and was checked by the director only (a ten-line case\n"
"  analysis), the referee having computed the same maximum for t ≤ 7. The consumers of the scale rows (R15b to R21), of R14 and\n"
"  of R22 were not read: for those rows the report says what is false and what weaker statement is true, not whether the\n"
"  weaker one suffices. Hidden uses of one prime inside sizes or `decide` were not searched. Bases all of whose prime-power\n"
"  components exceed e^(3·10^9) are not touched by the obstruction and were not examined further.\n"
"- **What the record may say** (the referee's sentence): \"at every even b that is not a power of 2, and every b with a prime p with\n"
"  p^(a·v_p(b)+1) ≤ height, no frequency set satisfies both the near-grid property for every small frequency (used by\n"
"  `restore_coeff`) and the off-diagonal Gram bound of the large sieve at position ℓ (used by `sample_l1`) under the sparse\n"
"  bridge's own parameter relations; so the package's sparse bridge needs a new argument there, not a restated lemma. Nothing\n"
"  about the existence of nice numbers in such bases follows.\"\n"
"- **What is proved** ([P], author and referee each): Proposition N6.0 (b = 2ℓ is admissible iff ℓ ≢ 3 mod 5; for general b the two\n"
"  residue conditions are necessary and sufficient for |A_b| ≥ b^(L−2), b ≥ 64); Proposition N6.1 (the clearing criterion:\n"
"  ⌊log_p H⌋ ≤ a·v_p(b) for every prime p ∣ b) and its reading at the package's sizes; Propositions N6.2 and N6.2′ (the\n"
"  obstruction; the stronger form: the Gram value of the pair is ≥ 2N/π > H²) and the extension to every p ∣ b with\n"
"  p^(a·v_p(b)+1) ≤ H; Lemma N6.3 (the low initialisation at b = 2ℓ holds), N6.5 (the divisor bound), N6.6 (`separateAG` with\n"
"  scales b^g for ℓ > 2^24.2). Computed: the ten counterexamples C1 to C10 (C3 in the repaired form), recomputed by the referee.\n"
"- **The table** (27 rows): 13 true word for word, 4 true with a changed constant (proved), 1 needing a different argument (the\n"
"  outside paper's §15 §2 valuation step), 9 false at b = 2ℓ (the bridge's clearing; the active count; five scale statements;\n"
"  the band ratio; the interface itself). The four places where the ported proof opens \"b is a prime power\" (`clear_dyadic`;\n"
"  `Low.eventual_exterior`; `Core.band`; `UpperLayout.upper_estimate`), confirmed by the referee from the patch.\n"
"- **The referee.** Its errors found, all repaired in the report as it stands: the consumer chain first named for N6.2 was not in\n"
"  the closure (the right one is `sample_l1` at position ℓ beside `restore_coeff`; `restore` itself is not obstructed); C3\n"
"  violated a hypothesis of the package statement (replaced); a citation of an odd-p lemma at p = 2 (now Lemma N6.7); one module\n"
"  name. The record may NOT say that the obstruction runs through `phase_escape`/`block_witness`, nor that `BridgeInput` is false\n"
"  at b = 2ℓ.\n"
"- **What changes in our record.** The open list's sentence \"no proof and no recorded route, since the block structure both\n"
"  proofs use is that of a prime power\" is replaced by this account, with first targets: the sparse comparison at b = 2ℓ by an\n"
"  argument that tolerates clustered off-diagonal pairs or treats the frequencies near r/q with 2^(a+1) ∣ q as minor arcs; the\n"
"  low-to-high transfer for the modes that keep only the 2-adic saving (row R14); the middle and upper estimates with scales\n"
"  that are powers of ℓ alone or of b with size slack (rows R15b to R22). No status of any of the twelve conjectures changes.\n"
"- **Slips.** The author's first Python run and the referee's first run each ran to a time cap on ivory (300 s, 120 s; one niced\n"
"  process each).\n"
"\n"
"## C4.28 Conjecture 4 at e = 1: the size bound |X|·|Y| ≤ 1000·b^(1/3)·B in Lean for every b ≥ 2 and s ≥ 0 when |X| ≤ 100H or |Y| ≥ 11H (H = b^(1/6)·√B), with no fibre hypothesis and no condition on |Y| (contributed by Lumen; pull request 186, issue 185; Lean, compiled here unmodified against our Mathlib: exit 0, no warnings, the three standard axioms; statements read by two referees; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-26; merged 21:18 UTC; `contrib/lumen/lean-windows/`; checks `contrib-checks/pr186/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26g.md`; Lean compile `contrib-checks/compile-2026-12-26g/REPORT.md`)\n"
"\n"
"- **Limits first** (both reports). (1) The range |X| > 100H with |Y| < 11H is not covered, and it is not an artefact: at |Y| = 1\n"
"  the bound is false there with any absolute constant (referee B's family: Y = {0}, b = c³, c ≥ 1001, X the multiples of c in\n"
"  [B, bB), every s ≥ 1). (2) The covered range says nothing beyond the trivial count (b − 1)·B² at s = 0, at s = 1 for b ≤ 1000,\n"
"  at s = 2 for b ≤ 15, at b = 2 for s ≤ 10, at b = 3 for s ≤ 5; in the strip b ≥ 210, 1 ≤ s ≤ 7 it has content at s = 2 to 7 for\n"
"  every b and at s = 1 only for b ≥ 1001. (3) `oddLength` and the pinned check cover odd root length only (b mod 10 from 2 to\n"
"  6); the pinned check uses our copies of the four definitions (by reading, with the two files' hashes), not the author's\n"
"  compiled constants. (4) No listing method; conjecture 4 stays open. (5) Not checked: the Lean tactic proofs were read only as\n"
"  text by A and only in part by B (the kernel is the check); data cannot test the constant 1000.\n"
"- **The statement** (referee B's sentence, with A's clause on the pinned definitions): for every b ≥ 2 and s ≥ 0, with B = b^s and\n"
"  H = b^(1/6)·√B, every (W\\*) rectangle X × Y at e = 1 (X ⊂ [B, bB), Y ⊂ [0, B), the window ⌊(xB + y)³/(bB²)⌋ mod B constant\n"
"  on X for each y ∈ Y; no fibre hypothesis and no condition on |Y|) with |X| ≤ 100H or |Y| ≥ 11H has |X|·|Y| ≤ 1000·b^(1/3)·B;\n"
"  under |X| ≤ 100H the same holds for every integer B ≥ b and X ⊂ [0, bB); the same for the pinned `JoinInput`/`joinWindow` at\n"
"  bases with ⌊(b + 3)/5⌋ odd. Lean names: `windows`, `rectangle`, `extended`, `lists`, `oddLength`, `Covered`.\n"
"- **Checks.** The compile (the report, written by the director from the compiling agent's returned text, the agent's write\n"
"  declined). Referee A: every numerical inequality of the guide recomputed; the strip lemma on 114,137 exact cases with a\n"
"  failing mutant; the rounding in `scales` on 24,414 cases. Referee B: exact checks of the finite steps by the tens of millions\n"
"  (36.5 million common-column incidences, 42 million edge tests, 38 million intermediate-edge checks, and more), 0 failures; 29\n"
"  exact rectangle maxima, no violation, largest ratio 4.96 (an |Y| = 1 class of the family above, outside the covered range;\n"
"  with |X|, |Y| ≥ 2 the largest is 0.79); three mutants without power, said so. All kill rules of issue 185 met (A).\n"
"- **Against the record.** No contradiction with C4.23, C4.25, C4.26, C4.27, whose STATEMENTS require |Y| ≥ 2 (B quotes the\n"
"  lines); their TITLES omitted it and now carry \"(|Y| ≥ 2)\". What C4.28 adds: Lean; the constant 1000 in the strip for the\n"
"  covered sizes (item 2(i) in part); no condition on |Y| in the covered range.\n"
"- **Slips.** Three agents ran `git fetch` in the public working copy (it lacked the merge; remote refs only; the assignment should\n"
"  have said how to obtain the merged files: the director's omission); referee B: one `sleep 1` and two mutant runs without\n"
"  power; the compile agent's report write was declined by the harness.\n"
"\n")
t = get(E); i = t.index("## Z12.8 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries Z12.9, C4.28 at the top", "times": 1})
TAG = f" (|Y| ≥ 2) [{DAY}: added; at |Y| = 1 the bound fails, C4.28]:"
for h in ["## C4.27 Conjecture 4 at e = 1:", "## C4.26 Conjecture 4 at e = 1:", "## C4.25 Conjecture 4 at e = 1:", "## C4.23 Conjecture 4 at e = 1:"]:
    rep(E, h, h[:-1] + TAG)
P9 = f" [{DAY}: why the same method stops there, Z12.9]"
rep(E, "every base that is not a prime power is outside (10, 12, 14, 18, 20, …)", "every base that is not a prime power is outside (10, 12, 14, 18, 20, …)" + P9)
rep(E, "power is outside, and so are all powers of 3 and of 5.", "power is outside" + P9 + ", and so are all powers of 3 and of 5.")
rep(E, "- **Limits first.** N2's statement (there are c > 0", f"- [{DAY}: N2's tables are the row list that Z12.9 classifies at b = 2ℓ.] **Limits first.** N2's statement (there are c > 0")

PP = "PUBLIC/publish.py"
rep(PP, '    # batch g of 2026-12-26 (pull request 186): under check, excluded until the referee reports and the compile report are in\n'
        '    "contrib-checks/pr186", "contrib-checks/compile-2026-12-26g", "contrib-checks/ASSIGNMENTS-2026-12-26g.md",\n', "", log=False)
rep(PP, '    ("Z12/AUDIT-N5B.md", "Z12/AUDIT-N5B.md"), ("Z12/audit-n5b", "Z12/audit-n5b"),\n',
        '    ("Z12/AUDIT-N5B.md", "Z12/AUDIT-N5B.md"), ("Z12/audit-n5b", "Z12/audit-n5b"),\n'
        '    # Z12.9 (the assessment, its referee\'s report, both working folders; not BRIEF-N6*.md)\n'
        '    ("Z12/N6-NOT-PRIME-POWERS.md", "Z12/N6-NOT-PRIME-POWERS.md"), ("Z12/N6-REFEREE.md", "Z12/N6-REFEREE.md"), ("Z12/n6", "Z12/n6"), ("Z12/n6-ref", "Z12/n6-ref"),\n', log=False)
rep(PP, '"EX.21", "Z12.8", "F12S.23"', '"EX.21", "Z12.8", "C4.28", "Z12.9", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "batch g exclusion removed; COPY Z12.9 four; IDs C4.28, Z12.9", "times": 1})

OP = "PUBLIC/OPEN.md"
rep(OP, "Z12.8; audited twice). Pull requests 46 to 184 are\n  checked and recorded; every\n  claim up to issue 183 was delivered and is closed,",
        "Z12.8; audited twice); why the same proof stops at bases that are not prime powers is recorded as Z12.9. Pull requests\n  46 to 186 are checked and recorded; every\n  claim up to issue 185 was delivered and is closed,")
rep(OP, "  τ(b) ≤ b^(1/48000); below that only the trivial count is explicit (`contrib/lumen/effective-strip/`; `EXPERIMENTS.md` C4.27).\n",
        "  τ(b) ≤ b^(1/48000); below that only the trivial count is explicit (`contrib/lumen/effective-strip/`; `EXPERIMENTS.md` C4.27).\n"
        "- **The size bound in Lean for the covered sizes** (contributed by Lumen, pull request 186, read twice here and compiled:\n"
        "  `contrib-checks/pr186/`): |X|·|Y| ≤ 1000·b^(1/3)·B for every b and s when |X| ≤ 100H or |Y| ≥ 11H (H = b^(1/6)·√B), no\n"
        "  condition on |Y|; not covered: |X| > 100H with |Y| < 11H, where at |Y| = 1 the bound is false (`contrib/lumen/lean-windows/`;\n"
        "  `EXPERIMENTS.md` C4.28).\n")
rep(OP, "2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length (C4.23, C4.25,\n"
        "   C4.26, contributed; P16 and P17 answered). What is open and worth most on this line, in this order: (i) **a constant of moderate size\n"
        "   in the strip b ≥ 210, 1 ≤ s ≤ 7 at the bases where condition (A) of C4.27 fails** (all computable ones): the constant there\n"
        "   is explicit but astronomically large (K = 2^(2^96035), C4.27), and only the trivial count is explicit below the cutoff; a\n"
        "   moderate constant would change no status, since the size bound does not decide conjecture 4; (ii) **a Lean proof of the size bound in a range** (C4.23's chain is explicit at 2 ≤ b ≤ 209; its three inequalities\n"
        "   are compiled, the links are not);",
        "2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length for |Y| ≥ 2 (C4.23,\n"
        "   C4.25, C4.26, C4.27, contributed; P16 and P17 answered), and in Lean with constant 1000 when |X| ≤ 100H or |Y| ≥ 11H,\n"
        "   H = b^(1/6)·√B (C4.28). What is open and worth most on this line, in this order: (i) **a constant of moderate size in the strip\n"
        "   b ≥ 210, 1 ≤ s ≤ 7 for |X| > 100H, 2 ≤ |Y| < 11H at the bases where condition (A) of C4.27 fails** (all computable ones;\n"
        "   at s = 1 with 210 ≤ b ≤ 1000 all content lies there): the constant there is explicit but astronomically large\n"
        "   (K = 2^(2^96035), C4.27); a moderate constant would change no status, since the size bound does not decide conjecture 4;\n"
        "   (ii) **a Lean proof of the size bound for |X| > 100H, 2 ≤ |Y| < 11H** (the rest is in Lean, C4.28);")
rep(OP, "3. **A nice number in every large base that is not a prime power, first b = 2q** (P13). Existence is proved in Lean for\n"
        "   b = 2^k elsewhere (Z12.2) and here for every large admissible prime power (Z12.7, Z12.8). What is left needs new mathematics:\n"
        "   no proof and no recorded route, since the block structure both proofs use is that of a prime power (at b = 2q the weak tail\n"
        "   law is proved at every depth for large b, TL.5, TL.6; existence is not touched by a tail law).",
        "3. **A nice number in every large base that is not a prime power, first b = 2ℓ** (P13). Existence is proved in Lean for b = 2^k\n"
        "   elsewhere (Z12.2) and here for every large admissible prime power (Z12.7, Z12.8). The same proof does not extend as it\n"
        "   stands: its sparse bridge fails by design at every even base that is not a power of 2 (Z12.9; nothing about existence\n"
        "   follows). First targets, in order: (a) **the sparse comparison at b = 2ℓ** by an argument that tolerates clustered\n"
        "   off-diagonal pairs (θ, θ + c/2^f) or treats the frequencies near r/q with 2^(a+1) ∣ q as minor arcs (a decay bound for the\n"
        "   digit word's Fourier coefficient there); (b) whether the low-to-high transfer survives the modes that keep only the 2-adic\n"
        "   saving (row R14; TL.6 does this for the low tail law alone); (c) whether the middle and upper estimates can run with scales\n"
        "   that are powers of ℓ alone or of b with size slack (rows R15b to R22); (d) bases all of whose prime-power components exceed\n"
        "   e^(3·10^9), which the obstruction does not touch and nothing else has examined.")
rep(OP, "*Open:* (i) every admissible base that is not a prime power, first b = 2q\n"
        "  (no proof and no recorded route: the block structure both proofs use is that of a prime power; at b = 2q (q prime) the weak",
        "*Open:* (i) every admissible base that is not a prime power, first b = 2q\n"
        "  (the same proof stops at its sparse bridge at every even base that is not a power of 2, by design, Z12.9; first targets in\n"
        "  high-value item 3; at b = 2q (q prime) the weak")
rep(OP, "- **(P16) The size bound at e = 1 at bases with three or more distinct prime factors: answered** (contributed, C4.25 and C4.26):\n"
        "  for s ≥ 8",
        "- **(P16) The size bound at e = 1 at bases with three or more distinct prime factors: answered** (contributed, C4.25 and C4.26):\n"
        "  for |Y| ≥ 2 and s ≥ 8")
rep(OP, "(1000 at bases with its condition (A)) (conjecture 4, 2(g);",
        "(1000 at bases with its condition (A), and 1000 in Lean when |X| ≤ 100H or |Y| ≥ 11H, C4.28) (conjecture 4, 2(g);")
rep(OP, "- **(P17) The size bound at e = 1 for short blocks: answered** (contributed, C4.23 and C4.26): constant 1000 at every b ≤ 209",
        "- **(P17) The size bound at e = 1 for short blocks: answered** (contributed, C4.23 and C4.26): for |Y| ≥ 2, constant 1000 at every b ≤ 209")
rep(OP, "What stays: a constant of moderate size in the strip at the bases where (A) fails (high-value item 2).",
        "What stays: a constant of moderate size in the strip for |X| > 100H, 2 ≤ |Y| < 11H at the bases where (A)\n  fails (high-value item 2; the other sizes have 1000 in Lean, C4.28).")
rep(OP, "1000 holds there at every base with condition (A) of C4.27, and below that\n    cutoff only the trivial count is explicit.",
        "1000 holds there at every base with condition (A) of C4.27, and\n    in Lean at every base when |X| ≤ 100H or |Y| ≥ 11H, H = b^(1/6)·√B (C4.28; no condition on |Y| there; at |Y| = 1 with\n    |X| > 100H the bound fails).")
rep(OP, "Open on this side: a\n    constant of moderate size in that strip at the bases where (A) fails (all computable ones); the bound in Lean in any range;",
        "Open on this side: a\n    constant of moderate size in that strip for |X| > 100H, 2 ≤ |Y| < 11H at the bases where (A) fails (all computable ones); the\n    bound in Lean for those sizes;")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.27;", "- **Separated families (C4.5–C4.28;")
rep(RM, "The bound is now proved for every rectangle with at least two\n  columns at every base and every block length (C4.23,",
        "The bound is now proved for every rectangle with at least two\n  columns (|Y| ≥ 2) at every base and every block length (C4.23,")
rep(RM, "- **Contributed:** **C4.2 (contributed by Lumen, pull request 155;",
        "- **Contributed:** **C4.28 (contributed by Lumen, pull request 186; Lean, compiled here; statements read by two referees):** the size bound |X|·|Y| ≤ 1000·b^(1/3)·B in Lean for every base and block length when |X| ≤ 100H or |Y| ≥ 11H (H = b^(1/6)·√B), with no condition on |Y|; the range |X| > 100H, |Y| < 11H is not covered (at |Y| = 1 the bound fails there); the written bounds above need |Y| ≥ 2.\n"
        "- **Contributed:** **C4.2 (contributed by Lumen, pull request 155;")
rep(RM, "and every base that is not a prime power is not covered.",
        "and every base that is not a prime power is not covered (why the same proof stops there: Z12.9).")

RS = "PUBLIC/RESULTS.md"
rep(RS, "  that is not a prime power; anything at b ≡ 3 (mod 4)",
        "  that is not a prime power (why the same proof stops there: `Z12/N6-NOT-PRIME-POWERS.md`); anything at b ≡ 3 (mod 4)")
t = get(RS); new3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert new3 != t; files[RS] = new3

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "\n## 4. Conjecture 10",
    "- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9).** The package's sparse bridge needs one frequency set\n"
    "  that is near every small frequency (for `restore_coeff`) and satisfies the large sieve's off-diagonal Gram bound at digit\n"
    "  position ℓ (for `sample_l1`); at every even base that is not a power of 2, and every base with a small prime-power component,\n"
    "  no such set exists under the bridge's own parameter relations (Propositions N6.2, N6.2′: the Gram entry of a forced pair is\n"
    "  ≥ 2N/π > H²). So that step needs a new argument, not a restated lemma. Nothing about existence at those bases follows, and\n"
    "  the statement the bridge feeds is not shown false. What would reopen it: a sparse comparison that tolerates clustered\n"
    "  off-diagonal pairs, or a minor-arc decay bound for the digit word's Fourier coefficient near r/q with 2^(a+1) ∣ q.\n"
    "  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`.\n"
    "\n## 4. Conjecture 10")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.28 recorded (contributed by Lumen, pull request 186; Lean, compiled; statements read by two referees): the size bound with 1000 in Lean when |X| ≤ 100H or |Y| ≥ 11H; titles of C4.23, C4.25–C4.27 gain |Y| ≥ 2. Z12.9 recorded (ours; assessment with proofs; refereed once, repaired): the Lean existence proof's sparse bridge fails by design at even non-2-power bases; nothing about existence there. No conjecture changes status.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 146):** C4.28 (186, size bound in Lean for the covered sizes) and Z12.9 (N6, why the existence proof stops at non-prime-power bases) recorded; four C4 titles gain |Y| ≥ 2; pointers in Z12.8, Z12.7, Z12.5; OPEN, README, RESULTS, DEAD-ENDS current; batch g published; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 146 done).** C4.28, Z12.9 recorded; titles C4.23/25/26/27 with |Y| ≥ 2; pointers Z12.8, Z12.7,\n"
    "  Z12.5; OPEN (1(e), contributed line, items 2 and 3, P13, P16, P17, 2(g)), README, RESULTS, DEAD-ENDS §3b; batch g exclusion\n"
    "  removed, Z12.9 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-26k.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r146_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
