import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-25"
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
"## C4.8 Conjecture 4: at e = 0 the size bound holds for EVERY rectangle on which the window is a function of the suffix alone, with or without a carry, at every prime-power base (Theorem MP); at composite bases it holds outside the \"very hard\" triples (Corollary Z1′) and is otherwise reduced to one counting statement (VH) about a quadratic congruence; the loose end of C4.7 at pinned b = 26 is closed (ours; written; four reports by one author, each refereed once with the referee's own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 02:21–02:59 UTC, then three legs of about 18, 7 and 7 minutes; referee 03:00–03:17, 03:40–03:47, 03:50–04:02 UTC and a fourth job of about 5 minutes; `W3/C4-M.md`, `W3/C4-M2.md`, `W3/C4-M3.md`, `W3/C4-M4.md` with files `W3/c4m/`, `W3/c4m2/`, `W3/c4m3/`, `W3/c4m4/`; referee reports `W3/C4-M-REFEREE.md`, `W3/C4-M2-REFEREE.md`, `W3/C4-M3-REFEREE.md`, `W3/C4-M4-REFEREE.md` with files `W3/c4m-ref/`, `W3/c4m2-ref/`, `W3/c4m3-ref/`, `W3/c4m4-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; the statement (Q) is untouched; nothing here bears directly on\n"
"  conjecture 4. Everything proved here is at e = 0. At composite bases the statement (VH) is open (the author's and the\n"
"  referee's [J]: plausible; exact counts to b = 2310 show no growth with the number of primes). At e = 1 nothing is covered: the\n"
"  author's diagnosis is that the block argument fails at its first step (Theorem S0 (a)), and the referee notes that the same\n"
"  counting gives only b^(s+e) there. One author, one referee, no Lean. What the line is for (C4.5 to C4.7): a rectangle beating\n"
"  b^(s+e/3) would reopen the sampling route towards a conditional refutation; at e = 0 and prime-power bases that door is now\n"
"  closed for every rectangle on which the reduction applies.\n"
"- **The loose end of C4.7** (the referee's sentence): \"at pinned b = 26 the 326 × 2 rectangle (Y = {0, 338}) contains no carry\n"
"  (one cube class per column; a (C\\*) but not a (C) rectangle); the 26 × 3 rectangle Y = {0, 225, 226} contains carries (26\n"
"  classes in two columns).\" Author and referee each with its own program; Theorem T\\* covers the 326 × 2 rectangle and (J2)'s\n"
"  constant is not affected. The author: the largest carry rectangle at pinned b = 26 is 26 × 3 (exact); the referee confirmed\n"
"  that it carries, not that it is the largest.\n"
"- **First report, `W3/C4-M.md`** (the referee: \"Lemma 0, Lemma LY, Lemma AF, Lemma AB, Corollaries C0, C0′, Proposition LT,\n"
"  Theorems G0, S0, S0+: proved as stated (LY and the congruence part of AB at every e; the rest at e = 0); Corollary LY0 with \"≤\"\n"
"  in place of \"=\"\"). In one line each: **Lemma 0**, the canonical lift H_y(x) of the cube term, defined for every pair; **Lemma\n"
"  LY** (any e): along any three prefixes the second difference of the lifts is B·z′ with z′ ≡ BQS + 3Qy (mod U), |z′| < P·b^e;\n"
"  **Corollary LY0** (e = 0): |Y| ≤ g(2⌊(P − 1)/g⌋ + 1) ≤ 2(P − 1) + g, g = gcd(3Q, b^s); **Lemma AF**: if g ≥ P the lifts are\n"
"  collinear; **Theorem G0**: |X||Y| < 12·b^s + |X|·g for a short consecutive triple of X; **Theorem S0**: prefixes closer than\n"
"  |Y|/6 lie in blocks on which every column lift is affine, fewer than 1 + 6b^s/|Y| blocks; **Lemma AB** and **Corollaries C0,\n"
"  C0′**: on an affine set of content M the slope is ≡ 3My² (mod b^s), and at e = 0 a column of two prefixes with equal windows\n"
"  has a carry iff b^s ∤ 3(x − x′)y²; **Proposition LT**: a carry-free rectangle with |X| ≥ 2 has |Y| ≤ 3^(2/3)·M(X) + 1;\n"
"  **Theorem S0+**: |X||Y| < 17.1·b^s + Σ_j (|X_j| − 1)·|Y_j^c| over the blocks of at least three prefixes; and (the referee)\n"
"  \"(M0-cc) with constant C implies (M) at e = 0 with constant 17.1 + C (exact)\".\n"
"- **Second report, `W3/C4-M2.md`** (with dated repair notes). **Lemma K**: for a collinear triple (gaps hα, hβ, P = α + β), every\n"
"  common suffix is y = (b^s/g)·z, z ∈ [0, g), g = gcd(3h²αβP, b^s), and its slope is (b^s/g)²·ν(z), ν(z) ≡ 3h·z(z + c·g) (mod g²),\n"
"  |ν(z)| < g²/(P·b^s); proved (for a fixed choice of u, v; ν mod g² independent of it; kub(c), the count of such z, an upper\n"
"  bound). **Theorem NB1 as repaired** (the referee's sentence): \"a block triple at e = 0 has g ≥ P and g² > P·b^s·gcd(3h, g²); a\n"
"  triple with g ≥ P and g² ≤ P·b^s·gcd(3h, g²) has no carry column and |Y(triple)| ≤ 3^(2/3)h + 1; a triple with g < P has\n"
"  |Y(triple)| ≤ 2(P − 1) + g (not 3^(2/3)h + 1).\" **Corollary NB1′**: without a hard block triple, |X||Y| ≤ 12·b^s + 2|Y| ≤\n"
"  14·b^s. **Where hard triples occur**: they need h_b·(αβP)_b > P (h_b the part of h made of primes of b); at prime-power bases\n"
"  p | h.\n"
"- **Third report, `W3/C4-M3.md`.** **Proposition R** (the director's relaxation, proved by the author and confirmed by the\n"
"  referee): \"at e = 0, if every hard triple has max_c kub(c) ≤ C₀·D for some C₀ ≥ 6, then every triple has |Y(triple)| ≤ C₀·D\n"
"  and every (W\\*) rectangle has |X||Y| < 2|Y| + 2C₀·b^s\" (D = h·max(α, β)); it uses NB1 only in its true clause. **Lemma R** (two\n"
"  unit classes for odd p; four residues for p = 2 under \"4 | c′ or E ≤ 2\", false without it), **Lemma W**, **Theorem KP**:\n"
"  for b = p^k, kub(c) ≤ C₀·D with C₀ = 20.41 (p = 2), 9.24 (p = 3), 8.41 (p ≥ 5). **Theorem MP** (the referee's sentence, in\n"
"  full): \"for every prime-power base b = p^k at e = 0 (pinned or virtual), every (W\\*) rectangle of valid prefixes and\n"
"  suffixes, with or without a carry, has |X||Y| < 2|Y| + 2C₀·b^s < (2 + 2C₀)·b^s, with C₀ = 20.41 (p = 2), 9.24 (p = 3), 8.41\n"
"  (p ≥ 5): below 42.82·b^s, 20.48·b^s, 18.82·b^s. Hence (M), (T′_carry) and (T′_W\\*) hold at e = 0 for prime-power bases. It\n"
"  rests on Lemma 0, LY0, AF, S0 (a) and LT of `W3/C4-M.md`, Lemma K and the TRUE clause of NB1 of `W3/C4-M2.md` (that is: a\n"
"  triple with g ≥ P and g² ≤ P·b^s·gcd(3h, g²) has |Y(triple)| ≤ 3^(2/3)h + 1), all refereed.\" Pinned bases covered: the prime\n"
"  powers with L even, e.g. 7, 8, 9, 17, 27, 37, 49.\n"
"- **Fourth report, `W3/C4-M4.md`.** **Lemma Z** (the second difference of ν over any three points of Z(c) is 3hQ′ − jg² with\n"
"  j ≥ 0, |S| < 2P′V); **Theorem Z1**: if g² ≤ (3/2)·h·P·b^s, then kub(c) < 5 + (12hg)^(1/3) ≤ 9.17·D; **Corollary Z1′** (the\n"
"  referee's sentence): \"for every base, every (W\\*) rectangle in which no three consecutive prefixes with both gaps below\n"
"  |Y|/9.2 form a very hard triple satisfies |X||Y| < 2|Y| + 18.4·b^s\" (very hard: g ≥ P and g² > P·b^s·max(gcd(3h, g²), 1.5h)).\n"
"  **The open statement (VH)**, in the referee's quantified form: \"there is an absolute C₀ such that for every e = 0 parameter set\n"
"  (b, s) and every shape (h, α, β) with gcd(α, β) = 1, P = α + β, g = gcd(3h²αβP, b^s) ≥ P and g² > P·b^s·max(gcd(3h, g²), 1.5h),\n"
"  max over c ∈ [0, g) of #{z ∈ [0, g) : |3hz(z + cg) mod± g²| < g²/(P·b^s)} ≤ C₀·h·max(α, β); it would give (M) at e = 0 for every\n"
"  base with constant 2 + 2·max(C₀, 9.2). It is needed only at composite bases (Theorem KP covers prime powers).\"\n"
"- **Defects found by the referee and repaired.** (1) Corollary LY0's \"|Ω| =\" is only \"≤\" (b = 7, s = 1, prefixes 1, 2, 6: the\n"
"  formula gives 9 > B = 7); the bound on |Y| holds. (2) The clause of Theorem NB1 for g < P was false: b^s = 256, prefixes 181,\n"
"  228, 240 (h = 1, g = 4 < P = 59), Y = {0, 169, 170, 171}, 4 > 3^(2/3) + 1; the true bound for g < P is 2(P − 1) + g < 6D.\n"
"  (3) \"≤ h·(αβP)_b\" must read h_b. (4) Two data attributions in the second report's text were wrong (the hard-shape lines belong\n"
"  to the parameter line after them). Each repaired as a dated note and confirmed by the referee. Also: the referee found that\n"
"  blocks of three or more prefixes occur nowhere in its exhaustive ranges (every triple at s = 1 to b = 675, s = 2 to b = 45,\n"
"  s = 3 to b = 12, s = 4 to b = 6), which turned the first report's missing statement into the question the later reports answer;\n"
"  and the director's relaxation (any absolute bound C₀·D on hard triples suffices) was proved by the author as Proposition R.\n"
"- **[computed], the author's.** Exact largest carry rectangles: |X||Y| ≤ 4.03·b^((s+e)/2) in every run (also at virtual s = 3);\n"
"  no block triple in any range searched (b = 2 with s ≤ 20, b = 3 with s ≤ 13, b = 4 with s ≤ 10, b = 6 with s ≤ 8, and others,\n"
"  through an exact upper bound); Theorem KP's bound tested at 30 prime-power sets (largest kub/bound 0.9999); composite data to\n"
"  b = 2310: the largest kub/D over hard shapes ≤ 1.0, not growing with the number of primes. The author's caution: Theorem MP\n"
"  was not tested on rectangles by the author.\n"
"- **[computed], the referee's own** (no code of the author's): every statement of the first report on every maximal (W\\*)\n"
"  rectangle at 27 parameter sets (up to 5.8·10⁷ triple-columns per set), 0 failures; the exhaustive block search above; Lemma K\n"
"  and NB1 on every triple at 18 sets (up to 1,326,400 triples per set); Lemma R exhaustive for p ≤ 13, p^E ≤ 4096; Theorem KP with\n"
"  kub recounted by brute force at 17 prime-power sets; **Theorem MP directly on rectangles** at 35 prime-power parameter sets\n"
"  (largest |X||Y|/b^s 1.80 at b = 5, s = 1; 0 failures; the data at least a factor 10 below the bound); Lemma Z and Theorem Z1 at\n"
"  21 sets finished at hand-back (up to 1.2·10⁸ triples); Corollary Z1′ on 8,232 rectangles at b = 6. Mutation tests: each\n"
"  mutant that should fail fails, and the referee names those that test nothing in range (several of G0's constants, LY0 with\n"
"  gcd(Q, B), C0 without the 3, LT with M + 1).\n"
"- **Not covered by the referee** (its four lists, shortened): the largest carry rectangle at pinned b = 26 and two of the author's\n"
"  maxima; pinned s ≥ 3; e = 1 beyond Lemma LY and the congruence of Lemma AB; the author's large search ranges of the second report;\n"
"  Theorem MP on rectangles at (3, 7), (4, 5), (4, 6), (27, 2) and s = 1 for b ≥ 32; Theorem KP for g > 4096; composite bases\n"
"  beyond its tables; (VH); \"nothing else changed\" in the second report, checked by reading, not by a diff.\n"
"- **Who checked what.** One referee for all four reports (the referee of C4.6 and C4.7), its own programs; the director\n"
"  compared each referee report's \"read whole\" with the session's log: they agree. Slips (both agents, in one clause each):\n"
"  child PIDs read with `ps` rather than recorded at start; drivers stopped to free slots; short runs on ivory; the author's first\n"
"  Lemma R for p = 2 lacked its proviso (found by its own run and repaired before hand-back).\n"
"\n")
t = get(E); i = t.index("## F12S.22 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.8 inserted above F12S.22", "times": 1})
rep(E, "  b^(s + e/3). Nobody checked whether the 326 × 2 rectangle contains a carry; if it does, 652/26^(3/2) = 4.92 exceeds the\n  constant 4.1 of (J2).\n",
       "  b^(s + e/3). The 326 × 2 rectangle contains no carry (one cube class per column; checked by an author and a referee, C4.8), so\n  the constant 4.1 of (J2) is not affected.\n")
rep(E, "  cubic expressions D of Y, which lead 1 (one pair at a time) cannot provide\".\n",
       "  cubic expressions D of Y, which lead 1 (one pair at a time) cannot provide\". [2025-12-25, C4.8: proved at e = 0 for every\n  prime-power base (Theorem MP); open at composite bases with e = 0, where it reduces to (VH), and at e = 1.]\n".replace("2025-12-25", DAY))
rep(E, "  (T′_carry), (M), (J2), pinned s ≥ 3, whether the b = 26 rectangle contains a carry.",
       "  (T′_carry), (M), (J2), pinned s ≥ 3 [2026-12-25: the b = 26 rectangle was checked since, C4.8].")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.7; written, each report refereed once or twice;",
        "- **Separated families (C4.5–C4.8; written, each report refereed once or twice;")
rep(RM, " The size bound holds\n  for every rectangle with the translated cube congruence (C4.6, C4.7); open for rectangles containing a carry.\n",
        " The size bound holds\n  for every rectangle with the translated cube congruence (C4.6, C4.7) and, at e = 0, for every rectangle on which the window is\n"
        "  a function of the suffix alone, carry or not, at every prime-power base (C4.8, Theorem MP). Open: composite bases at e = 0\n"
        "  (reduced to one counting statement, (VH)) and every base at e = 1. None of this bears on the truth of conjecture 4.\n")

OP = "PUBLIC/OPEN.md"
rep(OP, "    assumption (A), or rectangles containing a carry ((T′_carry), equivalently (M), open) would evade; every rectangle with the\n"
        "    translated congruence and both sides at least 2 obeys the size bound (C4.6, C4.7). (M): for every b ≥ 7 and an absolute C,\n"
        "    ν(Y)·|Y| ≤ C·b^(s+e/3) for every set Y of suffixes with |Y| ≥ 2 whose maximising class contains a carry, ν(Y) being the\n"
        "    largest number of valid x sharing one window tuple on Y.",
        "    assumption (A), or rectangles containing a carry ((T′_carry), equivalently (M)) would evade; every rectangle with the\n"
        "    translated congruence and both sides at least 2 obeys the size bound (C4.6, C4.7), and at e = 0 every rectangle on which\n"
        "    the window is a function of the suffix alone obeys it at every prime-power base (C4.8, Theorem MP). (M): for every b ≥ 7\n"
        "    and an absolute C, ν(Y)·|Y| ≤ C·b^(s+e/3) for every set Y of suffixes with |Y| ≥ 2 whose maximising class contains a carry,\n"
        "    ν(Y) being the largest number of valid x sharing one window tuple on Y. Open: (M) at e = 1, and at e = 0 at composite\n"
        "    bases, where it follows from (VH): an absolute C₀ with max over c of #{z ∈ [0, g) : |3hz(z + cg) mod± g²| < g²/(P·b^s)}\n"
        "    ≤ C₀·h·max(α, β) for every \"very hard\" shape (g = gcd(3h²αβP, b^s) ≥ P, g² > P·b^s·max(gcd(3h, g²), 1.5h)).")
rep(OP, "`W3/C4-QW.md`, `W3/C4-QX.md`.)", "`W3/C4-QW.md`, `W3/C4-QX.md`, `W3/C4-M3.md`, `W3/C4-M4.md`.)")
t = get(OP); new = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new != t; files[OP] = new

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "it is open only for rectangles containing a carry (no such rectangle\n  near the bound in an exact search at small parameters). `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4, `W3/C4-QW.md` §4.\n",
        "for rectangles containing a carry it is proved at e = 0 at every\n  prime-power base (C4.8) and open otherwise (no such rectangle near the bound in an exact search at small parameters).\n"
        "  `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4, `W3/C4-QW.md` §4, `W3/C4-M3.md` §2.\n")

PP = "PUBLIC/publish.py"
C = ["W3/C4-M.md", "W3/C4-M-REFEREE.md", "W3/c4m", "W3/c4m-ref", "W3/C4-M2.md", "W3/C4-M2-REFEREE.md", "W3/c4m2", "W3/c4m2-ref",
     "W3/C4-M3.md", "W3/C4-M3-REFEREE.md", "W3/c4m3", "W3/c4m3-ref", "W3/C4-M4.md", "W3/C4-M4-REFEREE.md", "W3/c4m4", "W3/c4m4-ref"]
rep(PP, '("W3/c4qx-ref", "W3/c4qx-ref"),', '("W3/c4qx-ref", "W3/c4qx-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.7", "F12S.22"', '"C4.7", "C4.8", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "16 COPY entries (C4.8); ID C4.8", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.8 recorded (conjecture 4 at e = 0: Theorem MP, the size bound for every (W*) rectangle at prime-power bases; Corollary Z1′ and the open (VH) at composite bases; e = 1 open; written, refereed once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 124):** C4.8 recorded (four reports, each refereed once: Theorem MP at e = 0 for prime-power "
    "bases; Corollary Z1′ and the open (VH) at composite bases; e = 1 open; the b = 26 loose end closed; two repaired defects with their counterexamples); "
    "C4.7's two sentences brought to the current state; README, OPEN, DEAD-ENDS; their files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 124 done).** C4.8 recorded; C4.7 updated in three places; README section of conjecture 4,\n"
    "  OPEN, DEAD-ENDS; 16 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25c.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r124_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
