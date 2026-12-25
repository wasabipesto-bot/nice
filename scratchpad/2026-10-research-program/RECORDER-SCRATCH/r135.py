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
"## C4.18 Conjecture 4 at e = 1, prime bases: for the block lengths s of an explicit interval per base (for example 85 ≤ s ≤ 2018 at p = 2, the end of the scan, and 20 ≤ s ≤ 290 at p = 97), every rectangle satisfies |X||Y| ≤ 1000·b^(s+1/3), whatever the fibres (Theorem M); an elementary pair count at every base (Lemma PC0, Corollary PC) (ours; written; one author, one referee and one auditor, each with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 22:01:45–22:16:06 and 22:38:58–22:41:25 UTC; referee 22:18:51–22:26:06 and 22:53:28–22:57:07 UTC; auditor 22:26:28–22:37:48 UTC; `W3/C4-M15.md`, files `W3/c4m15/`; referee `W3/C4-M15-REFEREE.md`, files `W3/c4m15-ref/`; audit `W3/C4-M15-AUDIT.md`, files `W3/c4m15-aud/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions, and nothing about it follows from this entry. (MF) is not proved at\n"
"  any base: the range of s is bounded on both sides for p ≥ 19; for p ≤ 17 it runs to the end of the scan (ln(pB) = 1400) and\n"
"  nothing is claimed beyond; and the constant is 1000. Theorems MR and M hold at prime bases only (Theorem M for p ≤ 101, the\n"
"  table's range); Lemma PC0, Corollaries PC and PC′ and Theorem SX hold at every base. The lower ends of the intervals run from\n"
"  s = 85 (p = 2) down to s = 20 (p = 97, 101). **Theorem M is tested nowhere on exact data: no enumerable set lies in its\n"
"  range.** At the pinned parameters it covers 60 of the 108 pinned prime bases with e = 1 and b ≤ 3000, exactly those with\n"
"  193 ≤ b < 1783 (the last is 1753); not 23, 43, 53, 73, 83, 103, 113, 163, 173 (s too small), and none from 1783 on. Above each\n"
"  interval a window of prefix counts reopens; it closes only with a loss (ln(pB))^(1/3) in the constant, not checked by program\n"
"  [J]. Outside the table the best general exponent stays s + 4/3. The tests of the pair count are exhaustive over pairs only at\n"
"  small sets; the tests of Lemma PC0 are random. Refereed once, audited once. Not in Lean.\n"
"- **Where it comes from.** The director asked for a pair count in y (C4.17's referee had thought one would need stationary\n"
"  phase) and for the size bound below Theorem L's threshold T₀ of C4.17, assembled for long blocks. The author gave a pair count\n"
"  by second differences only, a theorem for small prefix sets and one for the middle range; with Theorem L they cover every |X|\n"
"  when s lies in the table's interval.\n"
"- **The statements** (`W3/C4-M15.md` §1, §3–§5; setting e = 1, B = b^s, (W\\*) rectangles X × Y), each with both verdicts.\n"
"  **Lemma PC0** (proved after the author's dated note at line 81; both readers: the note is complete): for real a > 0, β, γ and\n"
"  δ > 0 with D := 2δ/a and 16δ√D ≤ 1, the integers y of an interval of length N with ‖ay² + βy + γ‖ < δ number at most\n"
"  2 + 2^(2/3)·N·a^(1/3) + 8Nδ + (32Nδ + 1)·(4.79√D + 6δD + 3.4); the proof uses only second differences (non-flat triples are few,\n"
"  flat runs are collinear and are counted by slope), no exponential sum. **Corollary PC** (proved as stated, both): at every base\n"
"  b ≥ 2 and every s ≥ 1, two prefixes at difference d with dB ≥ 171b share at most 2.29·(d/b)^(1/3)·B^(1/3) + 262·√(bB/d) + 123\n"
"  columns, any fibres. **Corollary PC′** (proved as stated, both): in a coset y₀ + p^μℤ the count is at most\n"
"  4.58·(d/b)^(1/3)·B^(1/3)·p^(−μ/3) + 262·√(bB/d)·p^(−μ) + 131. **Theorem SX** (proved after repair; statement and its seven caps\n"
"  unchanged): at every base, with B ≥ 171b and K ≥ 11, every (W\\*) rectangle with |X| ≤ M_SX, the least of seven explicit caps\n"
"  (the first K^(3/2)·√(bB)/36), has |X||Y| ≤ K·b^(1/3)·B. **Theorem MR** (proved after repair; statement, lo and hi unchanged): at a\n"
"  prime p with s ≥ 2, B ≥ 171p and K³ ≥ 10376·c_p, every (W\\*) rectangle with |X| in an explicit interval [lo, hi] has\n"
"  |X||Y| ≤ K·p^(1/3)·B; it rests on Corollary I of C4.17 and the second form of Theorem S2 (C4.14). **Theorem M** (proved, both):\n"
"  at a prime p ≤ 101 with K = 1000, for every s in the covered interval of the table, every (W\\*) rectangle has\n"
"  |X||Y| ≤ 1000·b^(s+1/3), any fibres (Theorem SX up to M_SX, Theorem MR between, Theorem L of C4.17 from T₀ on; |Y| ≤ 2 trivially).\n"
"- **The table** (covered s at K = 1000). To the end of the scan (ln(pB) = 1400), never further: p = 2 from 85 (to 2018), 3 from 58\n"
"  (to 1273), 5 from 43 (to 868), 7 from 37 (to 718), 11, 13, 17 from 32, 30, 28 (to 582, 544, 493). Closed intervals: 19: 27…471;\n"
"  23: 26…438; 29: 25…404; 31: 25…395; 37: 24…374; 41: 23…362; 43: 23…357; 47: 23…348; 53: 22…337; 59: 22…327; 61: 22…325;\n"
"  67: 22…317; 71: 21…312; 73: 21…310; 79: 21…304; 83: 21…301; 89: 21…296; 97: 20…290; 101: 20…287. Every covered set is one\n"
"  interval. Three programs agree entry by entry: the author's `thr15`, the referee's `thr.c` with the printed constants and the\n"
"  auditor's `thr.c`, which gives the same with the exact constants and without the author's tolerance of 10⁻¹². The upper ends\n"
"  are sharp but above rounding error (margins 0.0001 to 0.0002 in logarithms at (83, 301), (61, 325), (89, 296), the auditor).\n"
"- **Repairs** (inside the proofs; no statement changed). (1) Step (7) of Lemma PC0 needs that blocks of one slope share no point;\n"
"  the author's note supplies it, and both readers found the gap. (2) Three constants were rounded the unsafe way, by at most\n"
"  0.05 %: Theorem SX's first cap (36 for the needed 36.011) and fifth cap (354.6 for 354.77), and Theorem MR's third entry of lo\n"
"  (3.205·10⁹ for 3.20513·10⁹ with U printed with 2594; the auditor's find; the referee had first called it safe, using 2593.9,\n"
"  its slip). The repair uses Corollary PC's unrounded constants inside the proofs, 12^(1/3) = 2.28943 and 261.0636 rounded up\n"
"  to 261.07 (so 613,420 in L); every printed cap and entry is then implied (the author's notes at lines 148 and 180 list the\n"
"  needed values against the printed ones, for example cap 5: 353.694 against 354.6; the referee confirmed every value with bc at\n"
"  40 digits). The auditor's repair line has 261.06 and 613,370, rounded down from the exact 613,387.9; the author's 261.07 and\n"
"  613,420 are safe, and every needed value has room either way. The referee's own proposal (caps 36.02 and 354.8) is superseded;\n"
"  it would have cost one block length at the upper end for p = 61, 83 and 89. (3) Theorem MR with |Y| ≤ 1 (Corollary I needs\n"
"  |Y| ≥ 2) is trivial, |X||Y| ≤ hi ≤ K·p^(1/3)·B/393 (the auditor; added in the author's note).\n"
"- **[computed].** The author (`pc15.c`, exact integers): Corollary PC at every pair with dB ≥ 171b at 20 sets (prime and\n"
"  composite, s = 1, 2, 3, 4, 8), 177.8 million pairs, 0 failures; largest count/bound 0.063 at (24, 2) (x = B, d = 18B, 36 columns).\n"
"  The shape (d/b)^(1/3)·B^(1/3) + √(bB/d) with constants 1 fails only at (30, 1) and (61, 1) (largest ratio 1.047), half of it\n"
"  fails in every set, and the mutant without the first term fails nowhere: the proved constants are 16 to 80 times the true\n"
"  maxima, while the shape is right. The auditor (`pc.c`, exact): 13 sets, 12.0 million pairs, 0 failures of PC, of PC′ with\n"
"  μ = 1 and of the window fact at 11.8 million common columns; largest 0.0569 at (3, 6). Lemma PC0 (`pc0.py`, `pc0b.py`, exact):\n"
"  five families, 0 failures, every intermediate claim checked on 14,673 cases; the mutant without the slope term fails in the\n"
"  collinear family. The referee (`pc0.c`, `pcc.c`): Lemma PC0 on 9,000 exact rational cases in three modes (random, structured,\n"
"  at the boundary 16δ√D = 1) with the claims of steps (2), (4), (5), (6) instrumented, 0 failures, largest 0.0277, blocks up to 259\n"
"  points; the mutant without the block term fails 341 times; **no failing mutant of step (5) is in reach** (\"8Nδ + 1\" slopes\n"
"  fails nowhere). Corollary PC at eight sets, 98.3 million pairs, 0 failures, largest 0.0866 (exact form) and 0.0632 (rounded\n"
"  form) at (24, 2); the half-shape mutant fails in every set. **Theorem SX says nothing new at enumerable sets:** where B ≥ 171b\n"
"  is in reach, M_SX lies below the trivial K·b^(1/3) (at (5, 5): 302.3 against 1,710 at K = 1000).\n"
"- **What it means inside the line** (the referee's §4). The size bound with an absolute constant for rectangles that contain a\n"
"  carry is the statement C4.7 left open; C4.6 had it for the congruence rectangles, and at e = 0 it was settled at every base in\n"
"  C4.10. In C4.5 the bound is the input of a trade-off which, under two modelling assumptions (both [J]), rules out the sampling\n"
"  statement on every separated family: a conditional verdict about one route to a conditional refutation, not about conjecture\n"
"  4. Theorem M gives the bound at the 60 pinned prime bases with e = 1 and 193 ≤ b < 1783; the constant 1000 costs at most 1.32\n"
"  digits there (log_b 1000 at b ≥ 193). **A finite set of bases carries no asymptotic consequence**: for every pinned prime base\n"
"  from 1783 on, and for composite bases at e = 1, Theorem M says nothing. The referee: \"None of the files claims anything about\n"
"  conjecture 4 from (M) alone, and neither do I.\"\n"
"- **Opinions, labelled as opinions** (the referee's §5; the author agrees on the upper end): both ends of the intervals are\n"
"  artefacts of the proof. The lower end comes from the cubic term of Proposition A2 (C4.17) and the constant 262 of the pair\n"
"  count, where the data show a constant near 1; the upper end from the √(ln(pB)) in Theorem S2's error term, entering through\n"
"  Corollary I's threshold. At the pinned parameters the lower end is harmless from b = 193 on, so the one obstruction to the\n"
"  bound at every pinned prime base with e = 1 is the logarithm: aim at Theorem S2 without it, or at the window directly. Not\n"
"  proved; composite bases would remain, where Theorem S2 itself is missing.\n"
"- **What is open, exactly:** (MF) outside the table: block lengths below the lower ends (every enumerable set among them; for\n"
"  example at b = 73, s = 7 the prefix counts between about 9.8·10⁷ and 4.1·10⁹ are left), above the upper ends (the window), and\n"
"  so the pinned prime bases below 193 and from 1783 on; Theorem S2 without the logarithm; composite bases beyond Corollary PC\n"
"  and Theorem SX; sharp constants in the pair count; and the rest of C4.17's open list.\n"
"- **Who checked what; slips.** The referee read the report whole and, for its final version, the author's five dated notes and\n"
"  the audit's §0, §2 and §5; it read none of the author's files. The auditor wrote Lemma PC0's route from the statement before\n"
"  reading the proof, audited the chain from the definitions (the window identities and lemmas of C4.16; Propositions A2 and I,\n"
"  Corollary I and Theorem L of C4.17; Theorem S2 not redone, its audit in C4.14 read), and wrote its verdicts before it opened\n"
"  the referee's report; afterwards it read about ten lines of the author's `thr15.c`. Slips: the author ran `thr15` twice (the\n"
"  first output format did not show the intervals) and caught a doubled factor √(2/3) in a first pass of a constant before\n"
"  anything ran, and by the director's reading of the transcripts had a `bc` call that waited for input; the auditor did not\n"
"  record the child PIDs of one ten-second run; the referee used 2593.9 for the printed 2594 (above). Nothing runs; nothing was\n"
"  computed on ivory.\n"
"\n")
t = get(E); i = t.index("## C4.17 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.18 inserted above C4.17", "times": 1})
rep(E, "- **What is open, exactly:** (MF) at prime bases for |X| < T₀ outside the class of Corollary Y3\\*;",
       f"- **What is open, exactly:** (MF) at prime bases for |X| < T₀ outside the class of Corollary Y3\\* [{DAY}: for the block\n  lengths of C4.18's table the size bound is proved for every |X| with constant 1000, see C4.18];")
rep(E, "but needs stationary phase, which the line's tools lack,",
       f"but needs stationary phase, which the line's tools lack [{DAY}: an elementary pair count is proved in C4.18],")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.17;", "- **Separated families (C4.5–C4.18;")
rep(RM, "At prime bases the bound of the wanted shape is now proved for\n"
        "  rectangles whose prefixes contain a tight cluster (C4.16) and for every rectangle with a large prefix set (C4.17; this has\n"
        "  content only for long blocks and is tested on no data); between the two, the exponent s + 4/3 stands. No",
        "At prime bases the bound with an absolute constant (1000) is now\n"
        "  proved for every rectangle when the block length lies in an explicit interval depending on the base (C4.18; at the program's\n"
        "  parameters, the prime bases with e = 1 from 193 to 1753; tested on no data, since no enumerable set lies in it); outside it\n"
        "  only special cases are proved (C4.16, C4.17), the exponent s + 4/3 stands, and the conjecture is open. No")

OP = "PUBLIC/OPEN.md"
rep(OP, "or the prefix set is large (|X| at least a\n"
        "    threshold T₀ of order p^(3/4)·b^(3s/4), C4.17), and what is left there is the rectangles below T₀ in which every triple of\n"
        "    prefixes and every triple of columns has a confinement count above the target.",
        "or the prefix set is large (|X| at least a\n"
        "    threshold T₀ of order p^(3/4)·b^(3s/4), C4.17), and with constant 1000 for every rectangle when s lies in an explicit\n"
        "    interval per prime base (C4.18; at the pinned parameters the prime bases with e = 1 from 193 to 1753). What is left is the\n"
        "    block lengths outside those intervals (every enumerable set among them) and composite bases; outside the intervals at prime\n"
        "    bases, the rectangles below T₀ in which every triple of prefixes and every triple of columns has a confinement count above\n"
        "    the target.")
rep(OP, "Also open there: a bound for the common columns of a pair of prefixes (data: about √B).",
        "A bound for the common columns of two prefixes at difference d, of the shape (d/b)^(1/3)·B^(1/3) + √(bB/d), is proved at every base\n"
        "    (C4.18; its constants are 16 to 80 times the exact maxima).")
rep(OP, "`W3/C4-M13.md`, `W3/C4-M14.md`.)", "`W3/C4-M13.md`, `W3/C4-M14.md`, `W3/C4-M15.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

PP = "PUBLIC/publish.py"
C = ["W3/C4-M15.md", "W3/C4-M15-REFEREE.md", "W3/C4-M15-AUDIT.md", "W3/c4m15", "W3/c4m15-ref", "W3/c4m15-aud"]
rep(PP, '("W3/c4m14-ref", "W3/c4m14-ref"),', '("W3/c4m14-ref", "W3/c4m14-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.16", "C4.17", "F12S.23"', '"C4.16", "C4.17", "C4.18", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "6 COPY entries (C4.18); ID C4.18", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.18 recorded (conjecture 4 at e = 1, prime bases: Theorem M, |X||Y| ≤ 1000·b^(s+1/3) for the block lengths of an explicit interval per base, 60 pinned prime bases 193 ≤ b < 1783, tested on no data; Lemma PC0 and Corollary PC, an elementary pair count at every base; written, refereed once, audited once, not in Lean; (MF) not proved; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 135):** C4.18 recorded (one report at e = 1, refereed once and audited once: Lemma PC0, "
    "Corollaries PC and PC′, Theorems SX, MR and M with the table, constant 1000, tested on no data); pointers in C4.17; README, OPEN; "
    "its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 135 done).** C4.18 recorded; two dated pointers in C4.17; README clause, OPEN (two clauses);\n"
    "  6 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25n.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r135_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
