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
"## C4.9 Conjecture 4 at e = 1: a lemma on four prefixes (L4) and what it forces on residue classes; inside one residue class modulo b the chain of C4.8 carries over; at prime-power bases and s ≥ 2 the one-class size bound with exponent s + 1/3 is proved ONLY conditionally on an open statement (RUN); no rectangle beats b^(s+1/3) in the exhaustive ranges (ours; written; two reports by one author, each refereed once with the referee's own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 04:36–04:50 UTC and, with the repairs, 05:03–05:17 UTC; referee 04:51–05:02 and 05:19–05:26 UTC; `W3/C4-M5.md` (with seven dated notes), files `W3/c4m5/`, referee `W3/C4-M5-REFEREE.md`, files `W3/c4m5-ref/`; `W3/C4-M6.md`, files `W3/c4m6/`, referee `W3/C4-M6-REFEREE.md`, files `W3/c4m6-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; nothing here bears directly on it. **No size bound with exponent\n"
"  s + 1/3 is proved at e = 1.** Proved unconditionally for a rectangle with X in one residue class modulo b at a prime-power\n"
"  base: only the exponent s + 1 (Theorem KPc and its Corollary, as repaired). The conditional Theorem C2 needs (RUN), which is\n"
"  open; the referee found that \"at most one run\" is false at s = 1 (two runs at b = 1024, 2048, 8192) and no case with more\n"
"  than two runs; at s ≥ 2 and at composite bases its exact counts show at most one. Rectangles meeting several classes: nothing\n"
"  proved (the statement (CL) is stated only as a goal). Composite bases at e = 1: not covered. (VH) of C4.8 (e = 0, composite\n"
"  bases) is untouched. One author, one referee, no Lean.\n"
"- **[computed], the author's, with the referee's recomputation.** Every maximal (W\\*) rectangle with both sides at least 2 at\n"
"  e = 1, exhaustive, at (s, e) = (1, 1) for b = 4 … 60, (2, 1) for b = 3 … 14, (3, 1) for b = 3 … 6, and pinned b = 22 … 26: the\n"
"  largest |X||Y|/b^(s+1/3) is 0.945 (b = 4, s = 1), at most 0.62 at s = 2 and 0.46 at s = 3 in the virtual sets. Shapes at\n"
"  s ≥ 2: X in one class modulo b (an arithmetic progression), in two interleaved classes (b = 12, 14), or in three classes forming\n"
"  cube-root triples modulo p ≡ 1 (mod 3) (b = 7, 13). Pinned rows: b = 22: 116 × 2 (0.171); 23: 33 × 2 (0.044); **24: 736 × 2,\n"
"  X = 576 + 18·[0, 736), four classes modulo 24, ratio 0.886**; 25: 67 × 2 (0.073); 26: 326 × 2 (0.326). **The referee's\n"
"  correction:** at b = 24 \"Y = {0, 384}; NO carry (a (C\\*) rectangle); 4 classes mod 24 but 1 class mod 2 and mod 3\", covered\n"
"  by Theorem T\\*; it is the largest at b = 24 among all groups with |Y| = 2 (the referee did not run |Y| ≥ 3). The referee\n"
"  recomputed the rectangle enumeration at (1, 1) for twelve bases and (2, 1) for b = 3 … 10, 12, 13 (equal to the author's), and\n"
"  the b = 24 rectangle; not (2, 1) at b = 14, (3, 1), or the pinned b = 22, 23, 25, 26.\n"
"- **Fifth report, `W3/C4-M5.md`** (the referee's verdicts). **Lemma L4** (any e; proved): \"for four prefixes of a (W\\*)\n"
"  rectangle with Y ≠ ∅, the reduced third difference of the lifts is ≡ B²V/δ (mod N) and of absolute value < M₊U; if M₊b^e ≤ b^s\n"
"  it vanishes and b^e | V/δ\"; at e = 0 its conclusion is only z = 0, at e = 2 it gives b² | V/δ when M₊b² ≤ B. **Lemma TT**\n"
"  (two triples; proved; untested by the author, tested by the referee). **Corollary L4p** (e = 1; proved; content only for\n"
"  p ≥ 5): \"inside every window of length (b^s/(2b))^(1/3), X meets at most three classes modulo each prime p ≥ 5 dividing b\n"
"  (trivial for p = 2, 3)\". **Inside one class modulo b:** LY0c (\"≤\"), AFc, Lemma Kc proved as stated; **LTc in the referee's\n"
"  sharper form: |Y| ≤ √3·M_t + 1 (M_t + 1 if 3 ∤ b), no power of b**; Theorem C1 with C′ = max(6, C); Theorem KPc; so \"for\n"
"  b = p^k, a (W\\*) rectangle with X in one class modulo b has |X||Y| < 2|Y| + (21.4b + 19.5)·b^s (exponent s + 1)\".\n"
"- **Sixth report, `W3/C4-M6.md`** (the referee's verdicts). LB0 and LB2 (lower bounds for kub at c = 0 and at the cluster\n"
"  centred at g/2) proved; the order lower bound at b = p^a proved only from below (max kub/D_t ≥ about b^((3−s)/4)/√p; the\n"
"  \"true order\" b^((3−s)/4) is a proved lower bound plus data); Proposition RN (kub(c) ≤ #big + 2 + R(c)·(2√(2V/(3h)) + 2), any\n"
"  base), Lemma VS and Corollary KR (b = p^a: kub(c) ≤ 5 + 4.17·b^(1/3)·D_t + R(c)·(4.43·b^(3/4)B^(−1/4)·D_t + 2)) proved.\n"
"  **Theorem C2 (conditional on (RUN), in full):** \"Let b = p^a, e = 1, s ≥ 2, and suppose (RUN) holds with R₀. Then every (W\\*)\n"
"  rectangle X × Y with X in one residue class mod b satisfies |X||Y| < 2|Y| + 2C″·b^s with C″ = 5 + 2R₀ + (4.17 + 4.43R₀)·b^(1/3)\";\n"
"  the referee: \"C2 is proved conditionally on (RUN) with some absolute R₀, and C2 holds at s ≥ 2 for every R₀; the record must\n"
"  not write R₀ = 1\". At s = 1 the same argument gives only the exponent s + 1/2, which the theorem does not claim.\n"
"- **The open statement (RUN)** (as the sixth report states it): \"There is an absolute R₀ such that, at every prime-power base b\n"
"  and e = 1, for every class shape with g ≥ P and every c, Z(c) contains at most R₀ maximal runs of small consecutive\n"
"  z-triples.\" The referee's data: R(c) ≤ 2 in every set computed; R(c) = 2 only at s = 1, at b = 1024 (h = 219, c = 511: runs\n"
"  (112, 113, 114) and (910, 911, 912)), b = 2048 (h = 451, c = 1023) and b = 8192 (h = 1547, c = 4095), mirror images about g/2 on\n"
"  the two arms of one parabola; R(c) ≤ 1 at every s ≥ 2 set and every composite set.\n"
"- **Defects and corrections.** (1) The fifth report attributed the exponent 1/3 to LTc: wrong; LTc holds with no power of b (the\n"
"  referee's defect 1; the author checked the argument and accepted it by dated notes). (2) The Corollary of KPc dropped 2|Y| in\n"
"  its chain (defect 2). (3) The fifth report's sentences \"rectangles meeting four or more classes are small\" were withdrawn by\n"
"  the author after its own pinned run (b = 24). (4) The referee withdrew its own fit of the first job (exponent about 0.33 along\n"
"  2^k and 3^k): it mixed s = 2 and s = 3; with s fixed the data follow b^((3−s)/4): b^(1/2) at s = 1, b^(1/4) at s = 2, bounded\n"
"  from s = 3. (5) The sixth report's [C] that the only run is the cluster (\"R(c) ≤ 1\") is false at s = 1 (the three cases\n"
"  above). (6) The sixth report counts \"six notes\" in the fifth; there are seven. (7) The b = 24 rectangle has no carry (above).\n"
"  The director's lead (Lemma LY on two triples) is the progression case of L4, and Lemma TT its general form.\n"
"- **What is open, exactly:** (RUN); (CL), the combination of classes; composite bases at e = 1; and, from C4.8, (VH) at e = 0.\n"
"- **Who checked what; slips.** One referee for both reports, its own programs, none of the author's code; the director compared\n"
"  each referee report's \"read whole\" with the session's log: they agree (`W3/C4-M5.md` and `W3/C4-M6.md` each read whole; of\n"
"  `W3/C4-M5.md` in the second job the notes whole and the rest through a filtered copy, as the report says). Not covered by the\n"
"  referee: (RUN), (CL), |Y| ≥ 3 at b = 24, TT on all pairs of triples, pinned b = 24–26 in its first job. Slips: the author\n"
"  stopped its own runs to free slots (some inner PIDs read with `ps`), wrote one output file into the wrong directory for a\n"
"  minute, and once typed a clock time; the referee ran a zsh loop that did not split its arguments (rerun), stopped one run\n"
"  before its last sets, ran some foreground checks without recorded PIDs, and printed one ratio from a hard-coded divisor\n"
"  (0.8873 for 0.886).\n"
"\n")
t = get(E); i = t.index("## C4.8 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.9 inserted above C4.8", "times": 1})
rep(E, "At e = 1 nothing is covered: the\n  author's diagnosis is that the block argument fails at its first step (Theorem S0 (a)), and the referee notes that the same\n  counting gives only b^(s+e) there.",
       "At e = 1 nothing is covered: the\n  author's diagnosis is that the block argument fails at its first step (Theorem S0 (a)), and the referee notes that the same\n  counting gives only b^(s+e) there [2026-12-25: current state at e = 1, see C4.9].")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.8;", "- **Separated families (C4.5–C4.9;")
rep(RM, " Open: composite bases at e = 0\n  (reduced to one counting statement, (VH)) and every base at e = 1. None of this bears on the truth of conjecture 4.\n",
        " Open: composite bases at e = 0\n  (reduced to one counting statement, (VH)) and every base at e = 1: there a four-prefix lemma and a one-class bound conditional\n"
        "  on an open statement (C4.9), but no bound with exponent s + 1/3 is proved; no rectangle beats it in the exhaustive ranges.\n"
        "  None of this bears on the truth of conjecture 4.\n")

OP = "PUBLIC/OPEN.md"
rep(OP, " Open: (M) at e = 1, and at e = 0 at composite\n    bases, where it follows from (VH):",
        " Open: (M) at e = 1 (C4.9: inside one residue class\n    modulo b at prime-power bases it reduces, for s ≥ 2, to the run statement (RUN); rectangles meeting several classes and\n"
        "    composite bases are untouched), and at e = 0 at composite bases, where it follows from (VH):")
rep(OP, "`W3/C4-M3.md`, `W3/C4-M4.md`.)", "`W3/C4-M3.md`, `W3/C4-M4.md`, `W3/C4-M5.md`, `W3/C4-M6.md`.)")
t = get(OP); new = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new != t; files[OP] = new

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); anchor = "- [P/C] **Two per-pair inequalities for the carry case (C4.7).**"
assert t.count(anchor) == 1
files[DE] = t.replace(anchor,
    "- [P/C] **Counting through kub at e = 1 (C4.9).** Inside one residue class the carry-free part contributes no power of b\n"
    "  (LTc, sharper form), so a power of b can enter the one-class bound only through kub; and a count through kub cannot do\n"
    "  better than about b^((3−s)/4)/√p per triple at b = p^a (a proved lower bound), so at s = 1 it gives only the exponent\n"
    "  s + 1/2. `W3/C4-M5.md` §4, `W3/C4-M6.md` §2.\n" + anchor)
LOG.append({"file": DE, "line": 0, "old": "", "new": "one item (C4.9)", "times": 1})

PP = "PUBLIC/publish.py"
C = ["W3/C4-M5.md", "W3/C4-M5-REFEREE.md", "W3/c4m5", "W3/c4m5-ref", "W3/C4-M6.md", "W3/C4-M6-REFEREE.md", "W3/c4m6", "W3/c4m6-ref"]
rep(PP, '("W3/c4m4-ref", "W3/c4m4-ref"),', '("W3/c4m4-ref", "W3/c4m4-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.8", "F12S.22"', '"C4.8", "C4.9", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "8 COPY entries (C4.9); ID C4.9", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.9 recorded (conjecture 4 at e = 1: Lemma L4, the one-class chain, Theorem C2 conditional on the open (RUN); no bound with exponent s + 1/3 proved at e = 1; written, refereed once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 125):** C4.9 recorded (two reports at e = 1, each refereed once: Lemma L4, the one-class chain "
    "with the sharper LTc, Theorem KPc (exponent s + 1), Theorem C2 conditional on (RUN), which the referee found false with R₀ = 1 at s = 1; the b = 24 "
    "rectangle has no carry); C4.8 pointer; README, OPEN, DEAD-ENDS; their files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 125 done).** C4.9 recorded; C4.8 pointer; README section of conjecture 4, OPEN, one DEAD-ENDS\n"
    "  item; 8 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25d.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r125_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
