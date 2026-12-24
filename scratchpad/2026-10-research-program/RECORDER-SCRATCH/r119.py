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
"## C4.6 Conjecture 4: the pairs and rectangles with the cube congruence (C), classified prime by prime (Theorems C and R); the size bound of Proposition T holds for EVERY congruence rectangle with a nonzero suffix, with an explicit constant (Theorem T′): the hole of C4.5's second reading is closed for the congruence; a new kind of rectangle outside every separated family, from b = 35, on which the reduction of Theorem P also holds (Corollary P″); open: the same bound for rectangles with equal windows WITHOUT the congruence (ours; written; one author, refereed once, slowly, by the second referee of C4.5 with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-24, author 20:11–20:42 UTC, referee 20:44–21:19 UTC (final report); `W3/C4-QT.md`, files `W3/c4qt/`; referee report `W3/C4-QT-REFEREE.md`, files `W3/c4qt-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; the statement (Q) is untouched. The size bound is NOT proved for\n"
"  rectangles on which only the windows agree (the author's (T′_W), open); Part 2 shows by an explicit family that rectangles with\n"
"  both sides at least 2 do not force the congruence. Neither source extends C4.5's conditional verdict on Proposition E to the new\n"
"  kind of rectangle in a [P] statement; the referee's sentence is about the size bound: \"Proposition T's trade-off therefore covers\n"
"  every rectangle on which the window depends on the suffix through the congruence (the repair of my defect 3 of\n"
"  `W3/C4-QCE-REFEREE-2.md` is complete).\" One author, one referee, no Lean. The referee: \"No defect of truth found in any [P]\n"
"  statement.\"\n"
"- **Theorem C** (the referee's sentence): \"For every base b and every prime p | b, the congruence (b^s x + y)³ ≡ y³ at p holds iff\n"
"  (S1)–(S3) hold at p (with v_p(3)), or, only when e = 1 and p ≡ 1 (mod 3), (L)_p holds: 3v_p(x) < v_p(b), v_p(y) = s·v_p(b) +\n"
"  v_p(x), and n/y (after removing p^(v_p(y))) is a primitive cube root of unity mod p^(v_p(b) − 3v_p(x)); the two never hold\n"
"  together. In particular, if e = 0 or b has no prime ≡ 1 (mod 3), the congruence is exactly (S1)–(S3), and Lemma T0's gloss holds\n"
"  with Lemma S's conclusion.\" In the report's form, (L)_p is: e = 1, p ≡ 1 (mod 3), y ≠ 0, 3ξ < a, η = a·s + ξ and\n"
"  Q(c_p·x′, y′) ≡ 0 (mod p^(a − 3ξ)), with a = v_p(b), ξ = v_p(x), η = v_p(y), Q(u, v) = u² + 3uv + 3v², c_p = (b/p^a)^s; at p = 2,\n"
"  p = 3 (with the factor 3), p ≡ 2 (mod 3), and at every p when e = 0, the congruence at p is exactly (S1)–(S3) at p. The referee:\n"
"  the clause 3·v_p(x) < v_p(b) of (L)_p serves only the exclusivity; dropping it leaves the \"or\" unchanged.\n"
"- **Theorem R** (the referee's sentence): \"At each prime, a rectangle with the congruence is either separated (the valuation\n"
"  minima meet the family inequalities) or of kind (R-L) (one suffix valuation as + ξ₀, prefix valuations ξ₀ or ≥ a − 2ξ₀, unit\n"
"  classes with (prefix classes + 1)·(suffix classes) ≤ 4, a bound that is attained).\" In the report: (R-L) exists only for e = 1,\n"
"  p ≡ 1 (mod 3) and 3ξ₀ < a; the unit parts lie in at most 2 classes mod p^(a−3ξ₀) on each side, and two suffix classes force one\n"
"  prefix class. The referee: the class bound \"is proved, not observed\", and it is attained.\n"
"- **Theorem T′** (the referee's sentence): \"For every b ≥ 7, every nonempty set X of valid prefixes and every set Y of suffixes\n"
"  containing a nonzero one with the congruence on X × Y: |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s+e/3) < 18.72·b^(s+e/3), κ = 27/(7·13·19)^(1/3);\n"
"  with no (L)-pair the constant of Proposition T.\" That constant is 4·3^(2/3) < 8.33 (always when e = 0), and the factor 3^(2/3)\n"
"  may be dropped when 3 ∤ b; 4·3^(2/3)·κ = 18.717. The referee: κ arises in the case with (L)-pairs only and does not grow with the\n"
"  number of primes ≡ 1 (mod 3) (only q = 7, 13, 19 give a factor above 1); every rounding checked. Why Y = {0} is excluded: X × {0}\n"
"  with X = {x : b^e | x³} is a congruence rectangle that can exceed the bound. The report's example is b = 2¹⁸ (valid); the\n"
"  REFEREE's smallest base beyond 18.72 is b = 13824 = 2⁹·3³ (ratio 24.0; X the multiples of 24), and Proposition T's constant is\n"
"  exceeded from b = 1372 = 2²·7³ (ratio 8.81).\n"
"- **Corollary P″** (the referee's form): \"Theorem P holds on every rectangle of valid entries on which the windows agree pair by\n"
"  pair (condition (W)); in particular on every congruence rectangle.\" The report states it for congruence rectangles; the\n"
"  referee: its proof uses only the window equality, so it holds on every rectangle with (W) (tested). So the rectangles of kind\n"
"  (R-L), which lie in no separated family, are a new kind of family for (Q) on which the reduction holds, and by Theorem T′ they\n"
"  obey the same size bound up to the constant.\n"
"- **Part 2** (the referee: \"W0–W3 as stated\"). Lemma W0: (W) holds iff T = (n³ − y³)/b^s lies mod b^(2s+e) in an interval of\n"
"  length U containing 0, and (C) is T ≡ 0 (mod b^(2s+e)). Proposition W1: for y = 0, (W) ⟺ (C) ⟺ b^e | x³. Proposition W2: with\n"
"  X_W = {x valid : b^e | x³, b^(s+e) | 3x², 3x·b^s ≤ b^L − 2}, (W) holds on X_W × {0, 1} and (C) fails on every (x, 1); |X_W| ≥ 3 at\n"
"  every b in [12, 41]. Proposition W3: (W) without (C) gives gcd(T, b^(2s+e)) < b^(s+e), so b^e | x³, b^(s+e) | 3x²y and\n"
"  b^(s+e) | 3xy² already force (W) ⟺ (C). The open statement, as the author states it: \"(T′_W) there is an absolute C with\n"
"  |X|·|Y| ≤ C·b^(s + e/3) for every rectangle of valid prefixes and suffixes with |X|, |Y| ≥ 2 on which (W) holds for every pair.\"\n"
"  The missing step: for a fixed Y with |Y| ≥ 2, a bound on #{x ∈ [U/b, U) : T(x, y) mod b^(2s+e) ∈ J_y for every y ∈ Y} in terms of\n"
"  the valuations of Y; (W) is membership in an interval, not a union of classes, so the carries couple the primes and the method of\n"
"  Theorem T′ does not apply. [J] (the author): (T′_W) holds, with a much smaller constant for the rectangles with (W) only.\n"
"- **[computed], the author's** (`W3/c4qt/`). Theorem C against the definition on every pair at every b in [7, 26] (40.2 million\n"
"  pairs, 0 mismatches; pairs with an (L)_p: 6 at b = 14, 489 at b = 26); random structured pairs at 214 bases (10,104) and a test\n"
"  aimed at (L)_p (792 pairs, 407 with (L)_p), 0 mismatches; Theorem R on 6,448 local maximal rectangles of kind (R-S) and 291,600 of\n"
"  kind (R-L), 0 failures. Largest congruence rectangles at every b in [7, 300], exact THROUGH Theorem C and CRT counts (checked\n"
"  against a definition-only search at b ≤ 26 and by direct scans of the witnesses at b = 35, 42): the largest |X||Y|/b^(s+e/3) with\n"
"  both sides ≥ 2 is 0.9967 (b = 300; for e = 1, 0.8860 at b = 24); rectangles with both sides ≥ 2 outside every separated family\n"
"  first at b = 35, at 54 bases ≤ 300, largest ratio 0.1484 (b = 126), always smaller than the best separated one at the same base;\n"
"  with a single suffix up to 0.4608 (b = 273). Part 2: exhaustive at b ≤ 26 (largest ratio of a rectangle with (W) only at s = 2:\n"
"  0.076, b = 24); W0 on random pairs at b < 400, W1 on every valid x at b ≤ 40, W2 on every prefix of X_W at b ≤ 41, W3 on every\n"
"  pair with (W) and not (C) at b ≤ 24 (largest gcd 12288 against U = 13824 at b = 24). Every mutant fails.\n"
"- **[computed], the referee's own** (`W3/c4qt-ref/`; from the pinned definitions, no code of the author's). Theorem C by\n"
"  definition on every pair at the pinned b ≤ 26 and b = 35 (every one of the 6.25·10¹⁰ pairs, 16,081 by (L)_7), at virtual bases\n"
"  including 1729 = 7·13·19, (91, s = 2) and (98, s = 2), and in the confirmation run at 4802 = 2·7⁴ (every one of the 1.107·10¹¹\n"
"  pairs, 239,617 with (C), 2,400 by (L)_7; 1 of 6 maximal rectangles outside every separated family; largest ratio 0.044): 0\n"
"  mismatches and never both at every run. At b = 35 by definition alone: 38 maximal rectangles, 30 outside every separated family;\n"
"  the largest with both sides ≥ 2 is 1666 × 5 (0.0594), the largest outside every separated family 3332 × 2 (0.0475), exactly the\n"
"  author's row. One prime at a time from the definition (p ∈ {2, 3, 5, 7, 13, 19}, a ≤ 5; the confirmation run for p = 19 at a ≤ 3\n"
"  and a = 4 with e = 0, up to 5.8·10⁸ pairs per case): 0 mismatches, never both. The class lemma over units mod p^k for\n"
"  p = 7, 13, 19, 31, 37, p^k ≤ 4000: every unit has exactly two roots, and two suffix classes share at most one prefix class\n"
"  (attained). Theorem R at one prime: every maximal rectangle of exactly one kind. Theorem T′: largest ratio with a nonzero suffix\n"
"  0.40; one-entry sides at most 0.40 and 0.06. Part 2: W0 on every pair at b ≤ 20 (466,734), W1 at b ≤ 40, W2 at b ≤ 41, W3 at\n"
"  b ≤ 20; P″ on every pair at b ≤ 16. Mutants, each failing as it must: (L) without η = as + ξ (first b = 14, (32, 1)); modulus\n"
"  p^(a−3ξ−1) (b = 14, (16, 7)); (L) dropped (b = 14, (32, 7)); Theorem R's (ii) with a − 2ξ₀ + 1 and the class bound 3; W0 with the\n"
"  right end b^(L−1) (1,724 failures); W1 with b^(e+1) (8.7 million); W2 without the size condition (9,565); W3 with K < U/b (554);\n"
"  P″ on pairs without (W) (first b = 7, (1, 3)).\n"
"- **Who checked what; not covered.** The referee checked every [P] step line by line and with its own programs (above). Not\n"
"  covered (its list): (T′_W) and every [J] part; the author's §5 table beyond the bases it ran; \"no rectangle outside every\n"
"  separated family with both sides ≥ 2 at b ≤ 34\", checked only for b ≤ 26; Theorem C at p^N ≥ 2⁶² in the one-prime test, and\n"
"  residues beyond its box when p^a > 2600; no Lean. Slips: the author stopped its own slow test twice and corrected a first\n"
"  Y = {0} example (b = 2¹², ratio 16) and a draft sentence before hand-back; the referee stopped a driver by its outer shell only\n"
"  (its children found and stopped), ran one comparison that tested nothing (replaced), and removed a cache folder it had written.\n"
"\n")
t = get(E); i = t.index("## C4.5 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.6 inserted above C4.5", "times": 1})
BR = f" [{DAY}, C4.6: such rectangles are classified and obey the same size bound (Theorem T′, refereed); what remains open is rectangles with equal windows without the congruence]"
rep(E, "  but without (S1), below].", "  but without (S1), below]" + BR + ".")
rep(E, "\n  without (S1).\n", "\n  without (S1)" + BR + ".\n")

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  Proposition T is proved for rectangles satisfying (S1)–(S3); rectangles with the congruence of Lemma S but without (S1) exist\n"
        "  (b = 14, X = {32}, Y = {7}; a single suffix in every case found), and it is not proved that they cannot beat the bound.\n"
        "  `W3/C4-QE.md` §§1–2, `W3/C4-QCE-REFEREE-2.md` §2.6.\n",
        "  Every rectangle with the cube congruence and a nonzero suffix obeys the bound, also those outside every separated family\n"
        "  (C4.6, Theorem T′, constant below 18.72); it is not proved for rectangles with equal windows only, without the congruence.\n"
        "  `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4.\n")
OP = "PUBLIC/OPEN.md"
rep(OP, "    assumption (A), or rectangles with the congruence of Lemma S but without (S1) (primes p ≡ 1 mod 3 with p ∥ b, e = 1; not\n"
        "    proved either way) would evade.",
        "    assumption (A), or rectangles with equal windows without the congruence ((T′_W), open; an explicit two-sided family of that\n"
        "    kind exists) would evade; every rectangle with the congruence obeys the size bound (C4.6).")
rep(OP, "    (`W3/C4-Q.md`, `W3/C4-QE.md`.)", "    (`W3/C4-Q.md`, `W3/C4-QE.md`, `W3/C4-QT.md`.)")
t = get(OP); new = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new != t; files[OP] = new
RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5; written, each report refereed once; neither a proof nor a refutation):**",
        "- **Separated families (C4.5, C4.6; written, each report refereed once or twice; neither a proof nor a refutation):**")
rep(RM, "  Vectors conjecture); its hypothesis is ruled out on separated families under two modelling assumptions [J].\n",
        "  Vectors conjecture); its hypothesis is ruled out on separated families under two modelling assumptions [J]. The size bound holds\n"
        "  for every rectangle with the cube congruence (C4.6); for equal windows without it, open.\n")

PP = "PUBLIC/publish.py"
rep(PP, '("W3/C4-QCE-REFEREE-2.md", "W3/C4-QCE-REFEREE-2.md"), ("W3/c4qce-ref2", "W3/c4qce-ref2"),',
        '("W3/C4-QCE-REFEREE-2.md", "W3/C4-QCE-REFEREE-2.md"), ("W3/c4qce-ref2", "W3/c4qce-ref2"), ("W3/C4-QT.md", "W3/C4-QT.md"), ("W3/C4-QT-REFEREE.md", "W3/C4-QT-REFEREE.md"), ("W3/c4qt", "W3/c4qt"), ("W3/c4qt-ref", "W3/c4qt-ref"),', log=False)
rep(PP, '    (re.compile(r"`~/claude/runs/cube-1130/`"), "a run directory on the M4"),\n',
        '    (re.compile(r"`~/claude/runs/cube-1130/`"), "a run directory on the M4"),\n'
        '    # a leg in progress is not named (W3/C4-QT-REFEREE.md §6, round 119)\n'
        '    (re.compile(r" \\(`w3-c4qw`\\)"), ""),\n', log=False)
rep(PP, '"F12S.19", "C4.5",', '"F12S.19", "C4.5", "C4.6",', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "four COPY entries; one rewrite rule (folder name of a leg in progress); ID C4.6", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.6 recorded (conjecture 4: the cube congruence classified prime by prime; the size bound for every congruence rectangle, Theorem T′; equal windows without the congruence open).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 119):** round 118 published (`6942e8bc`) and synced. C4.6 recorded (Theorems C, R, T′, "
    "Corollary P″, Part 2; refereed once; (T′_W) open); dated brackets in C4.5; DEAD-ENDS, OPEN and one README clause; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 119 done).** C4.6 recorded; two dated brackets in C4.5; DEAD-ENDS, OPEN, README clause; four COPY\n"
    "  entries and one rewrite rule; log `RECORDER-SCRATCH/clerk-2026-12-24q.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r119_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
