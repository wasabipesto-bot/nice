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
"## C4.10 Conjecture 4: the size bound (M) at e = 0 is proved at every base (every (W\\*) rectangle has |X||Y| < 2|Y| + 93.4·b^s), which settles (VH) of C4.8; at e = 1 the one-class bound at prime-power bases with s ≥ 2 holds without the condition (RUN) (ours; written; one author, one referee with its own programs, and one independent audit of the whole chain of the e = 0 theorem from the definitions; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 10:22–10:34 UTC, referee 10:35–10:50 UTC, auditor 10:51–11:19 UTC; `W3/C4-M7.md`, files `W3/c4m7/`; referee `W3/C4-M7-REFEREE.md`, files `W3/c4m7-ref/`; audit `W3/C4-M7-AUDIT.md`, files `W3/c4m7-aud/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; (M) is a bound on rectangles, and nothing here says anything\n"
"  about conjecture 4 or about (Q). At e = 1 only rectangles with X in ONE residue class modulo b are covered: exponent\n"
"  s + 1/3 at prime powers with s ≥ 2 (Theorem C2′), exponent s + 1/2 at any base (Corollary E1) and at s = 1; rectangles\n"
"  meeting several classes need (CL), a statement without a proof. (RUN) is neither proved nor needed any more (the author's\n"
"  argument bounds the number of runs only by about r/h, and the referee did not check that bound; the data show at most two).\n"
"  The constant 93.4 is not sharp: the largest value of (|X||Y| − 2|Y|)/b^s in the enumerations is below 1, and the largest\n"
"  |X||Y| with |X| ≥ 3 is 1.80·b^s. Written, not formally verified. The reports of this line were written and read quickly\n"
"  (the measured times are in the heading: the author about 12 minutes, the referee about 15); the audit of the whole chain\n"
"  (about 28 minutes) is the check on that.\n"
"- **The statements** (`W3/C4-M7.md` §2–§3), each with the referee's verdict. **Lemma A** (a small triple with gaps d₁, d₂ has\n"
"  d₁d₂ < r², r = √(2V/(3h)); proved). **Lemma B** (\"the nearer of two points u < w of a run on one arm is within V/(3h(w − u))\n"
"  of the vertex\": the director's lead in exact form; proved, its two side remarks right but unused). **Lemma C** (the vertex of\n"
"  a run lies on −cg/2 + (g²/(6hd))ℤ; one Z(c) has at most 3 distinct run vertices; proved). **Lemma D** (the points of all runs\n"
"  with one vertex number at most 6r + 4; proved, every constant rechecked). **Theorem RP**: \"the runs of Z(c) contain at most\n"
"  18r + 12 points in all; hence kub(c) ≤ 17 + (12hg)^(1/3) + 18·√(2V/(3h)) for every shape and every c\" (proved for every shape\n"
"  with V ≤ g/2: every e = 0 shape and every e = 1 class shape). **Corollary E0** (e = 0, every base): max_c kub ≤ 46.7·D, and\n"
"  with Proposition R (b) of `W3/C4-M3.md` **every (W\\*) rectangle at e = 0 has |X||Y| < 2|Y| + 93.4·b^s** (pinned or virtual,\n"
"  any base; proved). **Corollary E1** (e = 1, any base, X in one class): |X||Y| < 2|Y| + 2(17 + 4.17b^(1/3) + 25.5b^(1/2))·b^s\n"
"  (proved). **Theorem C2′** (e = 1, b = p^a, s ≥ 2, X in one class; unconditional): |X||Y| < 2|Y| + (34 + 88.2·b^(1/3))·b^s\n"
"  (proved). The referee: Lemma Z of `W3/C4-M4.md` and Proposition RN of `W3/C4-M6.md` hold word for word at e = 0 for every\n"
"  shape (only V ≤ g/2 is used; the auditor: the record should name RN's hypothesis \"V ≤ g/2\", not \"e = 1 class shapes\"). One\n"
"  [J] of the report is wrong (the referee: the symmetry z ↦ g − z of f modulo g² holds at c = g − 1 for every g, odd included;\n"
"  nothing proved depends on it). **(CL)**, as the author states it: \"There is an absolute K such that every (W\\*) rectangle at\n"
"  e = 1 has Σᵢ |Xᵢ| ≤ K·max(maxᵢ |Xᵢ|, b^(s+1/3)/|Y|)\"; the referee: well-formed; \"|X|, |Y| ≥ 2\" to be added; the known\n"
"  rectangles need K ≤ 0.89 (pinned b = 24: 0.886).\n"
"- **The audit of the chain** (`W3/C4-M7-AUDIT.md`; a reader with no part in the line, its verdicts written before it read the\n"
"  referee's reports, which the director checked in the session's log): **verdict PROVED, no new repair.** The theorem rests on\n"
"  Lemma 0, the divided-difference identity, Lemma LY, Corollary LY0 (repaired \"≤\"), Lemma AF, the e = 0 clause of Lemma AB and\n"
"  Proposition LT of `W3/C4-M.md`; Lemma K and Theorem NB1 in its true clause only (g ≥ P) of `W3/C4-M2.md`; Proposition R of\n"
"  `W3/C4-M3.md`; Lemma Z and the count of big triples of `W3/C4-M4.md`; two parts of Proposition RN of `W3/C4-M6.md`; Lemmas A–D,\n"
"  Theorem RP and Corollary E0 of `W3/C4-M7.md`. The only case split is g < P against g ≥ P; \"hard\" and \"very hard\" play no\n"
"  role. The three repairs (LY0, NB1, the remark of Proposition R) are load-bearing and in place. Its sentence for the record:\n"
"  \"For every base b ≥ 2 and s ≥ 1, at e = 0 (pinned or virtual parameters), every rectangle of valid prefixes and suffixes on\n"
"  which, for each suffix, the cube window is the same for all prefixes ((W\\*), with or without a carry) has |X|·|Y| < 2|Y| +\n"
"  93.4·b^s; this is the statement (M) at e = 0, now for every base (one author, one referee, one independent audit; not in\n"
"  Lean).\" It must not state: that conjecture 4 or (Q) is proved or refuted; anything at e = 1 beyond the one-class bounds;\n"
"  that the constant 93.4 is sharp; that it is formally verified. The auditor also found a smaller counterexample to NB1's\n"
"  original clause for g < P: b = 5, s = 3 (B = 125), prefixes 38, 44, 67, Y(triple) = {0, 82, 83, 84}.\n"
"- **[computed], the author's:** 28 sets (e = 1: the referee's three s = 1 cases, s = 2, 3, 8 sets and composite bases; e = 0:\n"
"  nine sets), every (shape, c), 0 failures; **the tested constants (23, 18, 52.7) are those of a draft, looser than the proved\n"
"  17, 12, 46.7** (the author's slip 1); the mutant \"at most one vertex\" fails exactly at the referee's three cases.\n"
"- **[computed], the referee's** (`rp.c`, the PROVED constants, exact integers): 65 sets, 8.7·10⁸ (shape, c) pairs, e = 0 and\n"
"  e = 1, composite bases up to 30030: 0 failures; at most 2 distinct run vertices anywhere, 2 only in the five known pairs at\n"
"  s = 1; largest ratios to the bounds 0.60 (RP) and at most 0.034 (E0, E1, C2′); the mutants of Lemmas A–D fail as they must,\n"
"  none for the RP kub bound in reach (the bound is far from tight). Rectangles at e = 0 and composite b, 13 sets: largest\n"
"  (|X||Y| − 2|Y|)/b^s 0.986 (b = 210, s = 1); not reached: (2310, 1), (6, 4), (10, 3), (12, 3), (30, 2), (42, 2).\n"
"- **[computed], the auditor's** (`aud.c`, from the definitions): every closed (W\\*) rectangle with |X| ≥ 3 by brute force from\n"
"  the windows at 40 sets, composite bases and the pinned e = 0 bases 17 to 21 included: 0 failures, largest (|X||Y| − 2|Y|)/b^s\n"
"  0.964, largest |X||Y|/b^s with |X| ≥ 3 and |Y| ≥ 2 1.80 (b = 5, s = 1); every triple at 21 sets; the lemmas on every (shape, c)\n"
"  at 20 e = 0 sets (at most 1 vertex at e = 0); it finished (6, 4), (10, 3), (30, 2), which the referee did not.\n"
"- **What is open, exactly:** at e = 1: (CL); composite bases (one class: only exponent s + 1/2); s = 1. Not open any more:\n"
"  (VH) (settled); (RUN) (not needed; still unproved).\n"
"- **Who checked what; slips.** The referee read `W3/C4-M7.md` whole and `W3/C4-M3.md` in part (Proposition R and Theorem MP)\n"
"  in this job; the auditor read all seven reports whole (the director checked both against the logs). Slips: the author's tests\n"
"  used a draft's constants; the referee looked at its runs six times within five minutes and recorded the PIDs of `timeout`\n"
"  rather than of its programs; the auditor polled its jobs, recorded `nice` PIDs rather than the programs', and ran three\n"
"  processes at once on the M4 for a few seconds.\n"
"\n")
t = get(E); i = t.index("## C4.9 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.10 inserted above C4.9", "times": 1})
P8 = f" [{DAY}: (VH) is settled, see C4.10]"
rep(E, "show no growth with the number of primes). At e = 1 nothing is covered",
       "show no growth with the number of primes)" + P8 + ". At e = 1 nothing is covered")
rep(E, "  **The open statement (VH)**, in the referee's quantified form:", "  **The open statement (VH)**" + P8 + ", in the referee's quantified form:")
P9 = f" [{DAY}: C2 holds without the condition as Theorem C2′, see C4.10; (RUN) itself is not proved]"
rep(E, "The conditional Theorem C2 needs (RUN), which is\n  open;", "The conditional Theorem C2 needs (RUN), which is\n  open" + P9 + ";")
rep(E, "  not write R₀ = 1\". At s = 1 the same argument gives only", "  not write R₀ = 1\"" + P9 + ". At s = 1 the same argument gives only")
rep(E, "- **What is open, exactly:** (RUN); (CL), the combination of classes;", "- **What is open, exactly:** (RUN)" + P9 + "; (CL), the combination of classes;")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.9;", "- **Separated families (C4.5–C4.10;")
rep(RM, " and, at e = 0, for every rectangle on which the window is\n"
        "  a function of the suffix alone, carry or not, at every prime-power base (C4.8, Theorem MP). Open: composite bases at e = 0\n"
        "  (reduced to one counting statement, (VH)) and every base at e = 1: there a four-prefix lemma and a one-class bound conditional\n"
        "  on an open statement (C4.9), but no bound with exponent s + 1/3 is proved; no rectangle beats it in the exhaustive ranges.\n"
        "  None of this bears on the truth of conjecture 4.\n",
        " and, at e = 0, for every rectangle on which the window is\n"
        "  a function of the suffix alone, carry or not, at every base (C4.8, C4.10; written, refereed, and the chain audited once).\n"
        "  At e = 1 only rectangles with all prefixes in one residue class modulo b are bounded (exponent s + 1/3 at prime-power bases\n"
        "  with s ≥ 2, s + 1/2 otherwise; C4.9, C4.10); open: rectangles meeting several classes, composite bases and s = 1. No\n"
        "  rectangle beats b^(s+e/3) in the exhaustive ranges. None of this bears on the truth of conjecture 4, which stays open.\n")

OP = "PUBLIC/OPEN.md"
t = get(OP)
i = t.index(" Open: (M) at e = 1 (C4.9: inside one residue class")
j = t.index("1.5h)).", i) + len("1.5h)).")
old = t[i:j]
new = (" At e = 0, (M) holds at every base (C4.10: |X||Y| < 2|Y| + 93.4·b^s for every\n"
       "    such rectangle; written, refereed once, the chain audited once). Open: (M) at e = 1, where only rectangles with X in one\n"
       "    residue class modulo b are bounded (C4.9, C4.10: exponent s + 1/3 at prime-power bases with s ≥ 2, s + 1/2 otherwise); the\n"
       "    missing statement is (CL): an absolute K with Σᵢ |Xᵢ| ≤ K·max(maxᵢ |Xᵢ|, b^(s+1/3)/|Y|) for every such rectangle with\n"
       "    |X|, |Y| ≥ 2 at e = 1, Xᵢ the parts of X in the residue classes modulo b.")
files[OP] = t[:i] + new + t[j:]
LOG.append({"file": OP, "line": t[:i].count("\n") + 1, "old": old, "new": new, "times": 1})
rep(OP, "`W3/C4-M5.md`, `W3/C4-M6.md`.)", "`W3/C4-M5.md`, `W3/C4-M6.md`, `W3/C4-M7.md`, `W3/C4-M7-AUDIT.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "for rectangles containing a carry it is proved at e = 0 at every\n  prime-power base (C4.8) and open otherwise (no such rectangle near the bound in an exact search at small parameters).\n"
        "  `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4, `W3/C4-QW.md` §4, `W3/C4-M3.md` §2.\n",
        "for rectangles containing a carry it is proved at e = 0 at every\n  base (C4.8, C4.10) and at e = 1 only for one residue class (C4.9, C4.10); open otherwise (no such rectangle near the bound\n"
        "  in an exact search at small parameters). `W3/C4-QE.md` §§1–2, `W3/C4-QT.md` §4, `W3/C4-QW.md` §4, `W3/C4-M7.md` §3.\n")

PP = "PUBLIC/publish.py"
C = ["W3/C4-M7.md", "W3/C4-M7-REFEREE.md", "W3/C4-M7-AUDIT.md", "W3/c4m7", "W3/c4m7-ref", "W3/c4m7-aud"]
rep(PP, '("W3/c4m6-ref", "W3/c4m6-ref"),', '("W3/c4m6-ref", "W3/c4m6-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.9", "F12S.22"', '"C4.9", "C4.10", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "6 COPY entries (C4.10); ID C4.10", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.10 recorded ((M) at e = 0 at every base, |X||Y| < 2|Y| + 93.4·b^s, settling (VH); at e = 1 the one-class bound without (RUN), Theorem C2′; (CL) open; written, refereed once, chain audited once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 126):** C4.10 recorded (one report, refereed once, the e = 0 chain audited once: (M) at "
    "e = 0 at every base, settling (VH); Theorem C2′ at e = 1 without (RUN), one class only; (CL) open); pointers in C4.8 and C4.9; README, OPEN, "
    "DEAD-ENDS clause; their files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 126 done).** C4.10 recorded; dated pointers in C4.8 (2) and C4.9 (3); README section of\n"
    "  conjecture 4, OPEN, one DEAD-ENDS clause; 6 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25e.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r126_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
