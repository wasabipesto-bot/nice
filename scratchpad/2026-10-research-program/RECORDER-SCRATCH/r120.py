import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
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
"## C4.7 Conjecture 4: every rectangle on which the window is a function of the suffix alone carries the reduction of Theorem P (Corollary P\\*); the size bound holds for every rectangle with the translated congruence (C\\*) (Theorem T\\*, both sides at least 2); what stays open is the bound for rectangles that contain a carry ((T′_carry), equivalent to the statement (M)); no family beating b^(s + e/3) in an exact search at small parameters; the two inequalities tried for the carry case cannot reach the exponent (ours; written; two reports by one author, each refereed once, slowly, by the referee of C4.6 with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-24; first report 21:05–21:21 UTC, referee 21:23–21:31 UTC; second report 21:24–21:29 UTC, referee 21:32–21:34 UTC; `W3/C4-QW.md`, files `W3/c4qw/`, referee `W3/C4-QW-REFEREE.md`, files `W3/c4qw-ref/`; `W3/C4-QX.md`, files `W3/c4qx/`, referee `W3/C4-QX-REFEREE.md`, files `W3/c4qx-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; the statement (Q) is untouched. (T′_carry) is NOT proved; the\n"
"  author's (J2), that rectangles containing a carry obey 4.1·b^((s+e)/2), is a judgement from data. The searches are exhaustive\n"
"  only at small parameters (pinned b ≤ 24, b = 25 and 26 for one row each, and the virtual sets below); nothing at pinned s ≥ 3.\n"
"  No [P] statement extends C4.5's conditional verdict on Proposition E. One author, one referee, no Lean. Both referees: no\n"
"  defect of truth; the points of wording are in dated director's notes at the head of each report's State section.\n"
"- **Definitions (`W3/C4-QW.md` §1).** For a rectangle X × Y: (W) the window of (x, y) is that of (0, y); (W\\*) for each y the\n"
"  window is the same for all x ∈ X; (C\\*), the translated congruence: for each y, (xB + y)³ mod b^(L+s) is the same for all\n"
"  x ∈ X. (C) ⇒ (C\\*) ⇒ (W\\*) and (C) ⇒ (W) ⇒ (W\\*), with the window w(x, y) = ⌊(T + y³/B)/U⌋ mod B, T = (n³ − y³)/B (the referee:\n"
"  proved as stated).\n"
"- **Corollary P\\*** (the referee's sentence): \"Theorem P's reduction holds on every rectangle of valid entries on which, for each\n"
"  suffix, the window is the same for all prefixes (W\\*), with that common window in place of win(y).\" The condition on y is\n"
"  single-entry once X is fixed.\n"
"- **Theorem T\\*** (the referee's sentence): \"Every rectangle of valid entries with both sides ≥ 2 on which, for each suffix, the\n"
"  cube (xB + y)³ mod b^(L+s) is the same for all prefixes satisfies |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s+e/3) < 18.72·b^(s+e/3)\n"
"  (4·3^(2/3)·b^s when e = 0), at every b ≥ 7 and every virtual (b, s, e) with s ≥ 1; it contains Theorem T′ for rectangles with\n"
"  both sides ≥ 2. Both sides ≥ 2 are needed (b = 13824, X × {0}).\" The proof translates to differences, D = {x − x₀} and\n"
"  Ỹ = {x₀B + y}, on which the congruence of Theorem C holds; Theorems C and R never use the ranges. The referee's wording defect:\n"
"  the report's \"it contains Theorem T′\" holds only for rectangles with both sides ≥ 2 (T′ also covers |X| = 1), and |Y| ≥ 2\n"
"  cannot be dropped.\n"
"- **Lemma A** (a carry): if (W\\*) holds and T(x, y) ≢ T(x′, y) (mod N), the difference is a nonzero residue δ with |δ| < U, so\n"
"  gcd(T(x, y) − T(x′, y), N) < U, and = gcd(x − x′, N) when gcd(3y, b) = 1; the constant U is sharp (0.9999·U seen by the\n"
"  referee). **Lemma B:** if gcd(3y, b) = 1, x ↦ T(x, y) is a permutation mod N and preserves v_p(x − x′); it bounds nothing alone.\n"
"  **Corollary D:** |X|·|Y| ≤ 18.72·m·b^(s+e/3), m the number of (C\\*)-classes of X; needs |Y| ≥ 2; m is not bounded in the data.\n"
"  **The equivalence** (the referee): \"The size bound for all (W\\*) rectangles with both sides ≥ 2 holds iff it holds for those\n"
"  containing a carry triple (constants max(C, 18.72)); the latter, (T′_carry), is open; (J2) is a judgement from data.\"\n"
"- **[computed], the first report's author** (`W3/c4qw/rectw.c`, exact; checked against a subset brute force at 14 parameter\n"
"  sets). Largest rectangles with both sides ≥ 2 for (W), (W\\*), (C\\*) at every pinned b in [7, 24] and at virtual (s, e) = (1, 0)\n"
"  b ≤ 300, (1, 1) b ≤ 103, (2, 0) b ≤ 40, (2, 1) b ≤ 22: the largest |X||Y|/b^(s+e/3) is 1.80 (virtual b = 5), 1.14 (pinned b = 7),\n"
"  otherwise at most 1.00; no growth in b or s; the maxima are translated separated families. Rectangles containing a carry are\n"
"  below 4.1·b^((s+e)/2) in the rows up to b = 25 (largest 4.0·b^((s+e)/2) at virtual b = 5); m reaches 50 ((1, 1), b = 50), but\n"
"  large m occurs only with |Y| = 2 and classes of one prefix.\n"
"- **[computed], the first report's referee** (`W3/c4qw-ref/wstar.c`, from the pinned definitions): every suffix set with\n"
"  2 ≤ |Y| ≤ 3 (s = 1) or |Y| = 2 (s = 2) at pinned b = 7 … 22 and at virtual sets: Theorem T\\* 0 failures; (C\\*) classes of kind\n"
"  (R-L) after translation up to 11,988 (virtual b = 63), largest ratio 0.47; m up to 81 (virtual b = 91); Lemma A on every carry\n"
"  pair (e.g. 5.09·10⁷ at pinned b = 22); Corollary P\\* on 22,427 (W\\*) rectangles that are not (W) (109,592 pairs, 0 mismatches);\n"
"  its largest ratios equal the author's wherever the author's best has |Y| ≤ k. Every mutant fails (T\\* without the translation;\n"
"  Corollary D without one-prefix classes; |δ| < U/b; Lemma B for every y; P\\* with window(0, y)). Not covered (its list): suffix\n"
"  sets with |Y| ≥ 4 (≥ 3 at s = 2); pinned b = 24 for the rectangles and virtual (2, 1) at b = 26 (stopped unfinished); pinned\n"
"  s ≥ 3; (T′_carry) and (J2) beyond their labels.\n"
"- **From `W3/C4-QX.md`.** **Lemma Q:** for x ≠ x′ (d = x − x′), y₁ < y₂ < y₃, D = (y₂ − y₁)(y₃ − y₁)(y₃ − y₂) and r_i ≡ T(x, y_i) −\n"
"  T(x′, y_i) (mod N): 3d·D ≡ (y₃ − y₂)r₁ − (y₃ − y₁)r₂ + (y₂ − y₁)r₃ (mod N); in a (W\\*) rectangle the r_i can be chosen with\n"
"  |r_i| < U, so the least absolute residue of 3dD mod N is < 2U(y₃ − y₁). **Proposition L** (the referee's sentence): \"if leads 1\n"
"  and 2 hold with absolute constants as per-pair size bounds on (W\\*) rectangles, they give |X||Y| ≤ C·b^(13s/9+2e/3), and as\n"
"  such bounds cannot give less than b^(19s/15+2e/3); so they do not suffice for (T′_carry).\" It does not rule out using the\n"
"  first lead through the sets it bounds (the referee's defect 1). **Proposition K:** at e = 0, |X| < U = b^s, so |Y| ≤ K is\n"
"  trivial. [computed]: the first inequality held within 1.23 of its bound in the data (unproved); the second is FALSE with\n"
"  constant 1 (virtual b = 120, s = 1, e = 0: the suffix pair 50, 70 is shared by all 119 prefixes; the referee confirmed it from\n"
"  the definition, ratio 1.743); the pinned b = 25 rows of the first report's search: best (W\\*) rectangle 67 × 2, ratio 0.073;\n"
"  best (W) 24 × 5, 0.066. The referee's tests of Lemma Q: 15 parameter sets, 12.1 million triples, 0 failures; two mutants fail.\n"
"- **The pinned b = 26 rows** (the author's run ended after its hand-back; `W3/c4qx/runA.final.out` and the director's second\n"
"  note in `W3/C4-QX.md`): mode W\\*: \"best 652 = 326 x 2 ratio 0.32557 | best with a non-(C) pair 652 = 326 x 2 ratio 0.32557\"\n"
"  (Y = {0, 338}); mode W: \"best 324 = 162 x 2 ratio 0.16179 | best with a non-(C) pair 18 = 9 x 2 ratio 0.00899\". Both are below\n"
"  b^(s + e/3). Nobody checked whether the 326 × 2 rectangle contains a carry; if it does, 652/26^(3/2) = 4.92 exceeds the\n"
"  constant 4.1 of (J2).\n"
"- **The open statement (M)**, in the referee's quantified form: for every b ≥ 7 (or every virtual (b, s, e) with s ≥ 1) and an\n"
"  absolute C, ν(Y)·|Y| ≤ C·b^(s+e/3) for every set Y of suffixes with |Y| ≥ 2 whose maximising class contains a carry, where\n"
"  ν(Y) is the maximum over window tuples (v_y) of #{x ∈ [U/b, U) : w(x, y) = v_y for all y ∈ Y}. Given Theorem T\\*, (M) and\n"
"  (T′_carry) imply each other (constant max(C, 18.72)). What is missing, in the author's words: \"a count of the triples (or of\n"
"  the y) satisfying this SIMULTANEOUSLY for all pairs of a large X — an incidence bound between the differences of X and the\n"
"  cubic expressions D of Y, which lead 1 (one pair at a time) cannot provide\".\n"
"- **Who checked what; not covered; slips.** One referee for both reports, its own programs, no code of the author's; the\n"
"  second report's referee covered its [P] statements and the b = 120 example only, not the leads' data. Not covered by anyone:\n"
"  (T′_carry), (M), (J2), pinned s ≥ 3, whether the b = 26 rectangle contains a carry. Slips: the author stopped one of its own\n"
"  runs to free a slot and corrected a summary sentence before hand-back; both agents read child PIDs with `ps` by parent rather\n"
"  than recording them at start; one shell command of the author's contained a zero-length sleep.\n"
"- **The director's leads.** Of the four leads given for the carry case, the second is false as stated, and the first two cannot\n"
"  reach the exponent as per-pair size bounds. The director's decision: the line stops here.\n"
"\n")
t = get(E); i = t.index("## C4.6 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.7 inserted above C4.6", "times": 1})
rep(E, "(the author's (T′_W), open);",
       f"(the author's (T′_W), open [{DAY}, C4.7: proved for the translated congruence (Theorem T\\*); the reduction holds under the\n"
       "  weaker condition (W\\*); open: rectangles containing a carry, (T′_carry)]);")
rep(E, "what remains open is rectangles with equal windows without the congruence]",
       "what remains open is rectangles with equal windows without the congruence (see C4.7)]", n=2)

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  Every rectangle with the cube congruence and a nonzero suffix obeys the bound, also those outside every separated family\n"
        "  (C4.6, Theorem T′, constant below 18.72); it is not proved for rectangles with equal windows only, without the congruence.\n"
        "  `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4.\n",
        "  The bound holds for every rectangle with the translated cube congruence and both sides at least 2, also outside every\n"
        "  separated family (C4.6, C4.7; constant below 18.72); it is open only for rectangles containing a carry (no such rectangle\n"
        "  near the bound in an exact search at small parameters). `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4, `W3/C4-QW.md` §4.\n"
        "- [P/C] **Two per-pair inequalities for the carry case (C4.7).** For each pair of prefixes, a bound on the suffixes at which\n"
        "  the difference of the two cube terms is within U of 0 mod N (points close to a parabola), and its dual for each pair of\n"
        "  suffixes: used as per-pair size bounds with absolute constants they give b^(13s/9 + 2e/3) at best and cannot go below\n"
        "  b^(19s/15 + 2e/3), above b^(s + e/3); the dual is false with constant 1 (b = 120, s = 1: one suffix pair shared by all 119\n"
        "  prefixes). Using the first through the sets it bounds is not ruled out. `W3/C4-QX.md` §§1–2.\n")
OP = "PUBLIC/OPEN.md"
rep(OP, "    assumption (A), or rectangles with equal windows without the congruence ((T′_W), open; an explicit two-sided family of that\n"
        "    kind exists) would evade; every rectangle with the congruence obeys the size bound (C4.6).",
        "    assumption (A), or rectangles containing a carry ((T′_carry), equivalently (M), open) would evade; every rectangle with the\n"
        "    translated congruence and both sides at least 2 obeys the size bound (C4.6, C4.7). (M): for every b ≥ 7 and an absolute C,\n"
        "    ν(Y)·|Y| ≤ C·b^(s+e/3) for every set Y of suffixes with |Y| ≥ 2 whose maximising class contains a carry, ν(Y) being the\n"
        "    largest number of valid x sharing one window tuple on Y.")
rep(OP, "    (`W3/C4-Q.md`, `W3/C4-QE.md`, `W3/C4-QT.md`.)", "    (`W3/C4-Q.md`, `W3/C4-QE.md`, `W3/C4-QT.md`, `W3/C4-QW.md`, `W3/C4-QX.md`.)")
t = get(OP); new = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new != t; files[OP] = new
RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5, C4.6; written,", "- **Separated families (C4.5–C4.7; written,")
rep(RM, " The size bound holds\n  for every rectangle with the cube congruence (C4.6); for equal windows without it, open.\n",
        " The size bound holds\n  for every rectangle with the translated cube congruence (C4.6, C4.7); open for rectangles containing a carry.\n")

PP = "PUBLIC/publish.py"
rep(PP, '    # a leg in progress is not named (W3/C4-QT-REFEREE.md §6, round 119)\n    (re.compile(r" \\(`w3-c4qw`\\)"), ""),\n', "", log=False)
C = ["W3/C4-QW.md", "W3/C4-QW-REFEREE.md", "W3/c4qw", "W3/c4qw-ref", "W3/C4-QX.md", "W3/C4-QX-REFEREE.md", "W3/c4qx", "W3/c4qx-ref"]
rep(PP, '("W3/c4qt-ref", "W3/c4qt-ref"),', '("W3/c4qt-ref", "W3/c4qt-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.5", "C4.6",', '"C4.5", "C4.6", "C4.7",', log=False)
LOG.append({"file": PP, "line": 0, "old": "rewrite rule w3-c4qw", "new": "removed; eight COPY entries; ID C4.7", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.7 recorded (conjecture 4: reduction under (W*), the bound for the translated congruence, Theorem T*; open: rectangles containing a carry, (M)); the line has stopped.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 120):** round 119 published (`bd48262d`) and synced. C4.7 recorded (two reports, each refereed once: "
    "Corollary P*, Theorem T*, Lemmas A, B, Q, Propositions L, K; open: (T′_carry), equivalently (M)); dated brackets in C4.6 and C4.5; DEAD-ENDS, "
    "OPEN, README; their files lifted; the round-119 rewrite rule removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 120 done).** C4.7 recorded; brackets in C4.6 and C4.5; DEAD-ENDS (one clause, one item), OPEN,\n"
    "  README; eight COPY entries; the `w3-c4qw` rewrite rule removed; log `RECORDER-SCRATCH/clerk-2026-12-24r.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r120_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
