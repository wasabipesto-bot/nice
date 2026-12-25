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
"## C4.15 Conjecture 4 at e = 1, prime bases: three prefixes meeting two fibres can share 8 columns at p = 31 and at least 24 at p = 613, so (NF) holds with no small absolute constant and (NF′) is in doubt; the exact criterion for a common column at a rational column (Lemma H) and a cap for runs (Lemma RUN); no theorem about (MF) (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 16:01–16:14, 17:35–17:46 and 18:34–18:36 UTC; referee 17:48–17:54, 18:10–18:11 and 18:34–18:35 UTC; `W3/C4-M12.md`, files `W3/c4m12/`; referee `W3/C4-M12-REFEREE.md`, files `W3/c4m12-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. This leg proves nothing about (MF): it proves lemmas and finds data.\n"
"  (NF′) is neither proved nor refuted: no family of triples is constructed, and the growth law is not known (the data fit the\n"
"  exponents 1/3 and 1/2 about equally well; the referee: \"The data do not decide between the exponents 1/3 and 1/2\"). The count\n"
"  b^((s+1)/6) is a heuristic of the director's, [J], not supported at s ≥ 4 by the referee's small data. The search values are\n"
"  LOWER bounds from a search with fixed parameters (differences up to p², three centres B/2, B/3, 2B/3); 0 at p = 509 means not\n"
"  found. Exhaustive values exist only at s = 2 for p ≤ 47 and for a few small sets at s = 3 and 4. The lemmas are refereed once\n"
"  and not audited. No rectangle found exceeds 30·b^(s+1/3). Not in Lean.\n"
"- **Where it comes from.** The director asked for the weakest statement that still gives (MF) after Theorem S2 and for the run\n"
"  structure of the common columns of a pair. Of the director's leads, the run cap held with a correction (a gap case); the centre\n"
"  lead (runs of order p^(1/3) for prefixes near pB/2) is not supported by the data; the first heuristics (3.6·p^(2/7), then\n"
"  p^(1/6)) are superseded; and the reading that the records sit at rational columns held and became Lemma H.\n"
"- **The statements** (`W3/C4-M12.md` §2, §3, §5), each with the referee's verdict. **Corollary NF′** (proved): with (NF′) \"there\n"
"  is an absolute c such that, at a prime base with s ≥ 2, every triple of valid prefixes meeting two fibres has at most c·b^(1/3)\n"
"  common columns\", every (W\\*) rectangle at e = 1 meeting two fibres with |X|, |Y| ≥ 2 has |X||Y| ≤ max(2|Y|, 30c·b^(s+1/3)).\n"
"  **Lemma A12** (proved; integer identities): the phases of the three pairs of a triple add exactly, cube terms included.\n"
"  **Lemma RUN** (proved with the cap +2): for valid x < x′, d = x′ − x, and an integer q ≥ 1 with 6dq² + 4pB < pB², if y, y + q, …,\n"
"  y + (L − 1)q are all common columns of x and x′ (a run: consecutive terms of one progression), the values r(y + jq) are those of\n"
"  one quadratic with leading coefficient 3dq² and L ≤ max(2, 2√(2pB/(3dq²)) + 2); the sharper +1 the author's tests checked is\n"
"  tested, not proved (it can fail only in the gap case); the lemma does not bound the number of runs. **Lemma C12** (proved; its\n"
"  consequences [J]). **Lemma H** (proved; every s, B ≥ 3, no fibre hypothesis, and p ∤ t is not needed): at a rational column\n"
"  y = (kB + ε)/t, with u = tx + k, n′³/N − n³/N = (u′³ − u³)·B/(t³p) + 3d(2u + td)·ε/(t²p) + 3d·ε²/(t²pB); writing it as LB + δ\n"
"  with −B/2 ≤ δ < B/2, y is a common column of x and x′ if and only if 0 ≤ {n³/N} + δ < 1. **Corollary H** (proved for every t,\n"
"  with the clause (u′³ − u³)/(t²p) ≡ KkB (mod t)): on aligned pairs δ ≡ Rε/(t²p) + 3dε²/(t²pB) (mod B). **Corollary NF_k**\n"
"  (proved): (NF_k), \"at a prime base with s ≥ 2, every k valid prefixes meeting two fibres have at most c·b^(1/3) common\n"
"  columns\", implies that every (W\\*) rectangle at e = 1 meeting two fibres with |X|, |Y| ≥ 2 has |X||Y| ≤ max((k − 1)·b^s,\n"
"  30c·b^(s+1/3)). The referee's sentence on the pinned parameters: \"(NF_(s+2)) would give (MF) only with a constant depending on\n"
"  s, which (M) does not allow at the pinned parameters (s ≈ b/10).\" The claim on p ≡ 1 (mod 3) holds only for Corollary H's\n"
"  aligned pairs: common columns of two-fibre triples do not need it (p = 29, 41, 47 have 5, 4 and 5).\n"
"- **[computed].** Exhaustive maxima of the common columns of a triple meeting two fibres at s = 2: 3, 3, 3, 4, 5, 3, 5, 8, 7, 4, 8 at\n"
"  p = 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43 (two independent programs agree at every p from 7 to 43; the author's sets are a\n"
"  subset of the referee's list), and 5 at p = 47 (the referee's alone: the author's run was cut by its time limit; prefixes 3953,\n"
"  5237, 10212, columns 1075, 1076, 1077, 1079, 1080). The record triples: p = 31, (6826, 7038, 7540), columns 475 to 482; p = 37,\n"
"  (48633, 48926, 49625), columns 909 to 915; p = 43, (5507, 6081, 6449), columns 919 and 921 to 927. Lower bounds by the author's\n"
"  targeted search, every triple verified from the definition: 8, 7, 8, 8, 10, 14, 11, 14, 20, none found, 24 at p = 31, 37, 43, 61,\n"
"  97, 151, 211, 307, 409, 509, 613; the triples at 409 (20 columns) and 613 (24 columns, all within 30 of 2B/3) recomputed by the\n"
"  referee in exact arithmetic. At s = 3 and 4 the referee's exact maxima: 3, 4, 3, 4 at p = 5, 7, 11, 13 (s = 3; 3, 4, 3 at\n"
"  p = 5, 7, 11 equal the author's) and 3, 5 at p = 5, 7 (s = 4); the referee's reading, labelled as its reading: at p ≡ 1 (mod 3),\n"
"  where the aligned pairs of Corollary H exist, the values sit near b^((s+1)/6), at p ≡ 2 (mod 3) they stay at 3, and these\n"
"  primes are too small to decide the exponent. Pairs across fibres (the author's, [C]): the largest number of common columns over\n"
"  √B is 1.71, 1.39, 1.32, 1.36, 1.43 at p = 7, 13, 19, 31, 37 (the last two with bounded differences), and the longest run is 24 at\n"
"  p = 31 and 28 at p = 37. Tests: Lemma H and Corollary H by the referee at t = 2 to 5 (up to 4.2·10⁸ cases per set) and by the\n"
"  author, Lemma RUN by both, Lemma C12 by the author: 0 failures, and every mutant fails.\n"
"- **What this does to (NF).** C4.12 recorded at most 5 common columns in every exhaustive set reached, and C4.14 said that (MF) at\n"
"  prime bases rests on (NF) with an absolute c₀. Now: 8 at p = 31 (exhaustive) and at least 24 at p = 613; an absolute c₀ would\n"
"  have to be at least 24, the lower bounds are still rising, and it is not proved that the number is unbounded. (NF′) (at most\n"
"  c·b^(1/3)) still suffices by Corollary NF′ and needs c ≥ 2.83 at p = 613.\n"
"- **Not proved, to be said as such:** the number of runs of a pair (so neither the pair count nor (NF′)); a family against (NF′)\n"
"  (the two obstacles the author names: the distribution of a cubic form modulo tpB and the control of {n³/N} along a run; the\n"
"  choice R = 0 forces one fibre at t = 2); the count b^((s+1)/6) [J].\n"
"- **Opinions of the referee, labelled as opinions:** the count is a plausible existence heuristic, to be tested at s ≥ 3; the line\n"
"  should aim at a bound |X| ≤ C·b^(s+1/3)/|Y| for rectangles meeting two fibres, by Lemma H and Lemma RUN and a two-dimensional form\n"
"  of Theorem S2.\n"
"- **What is open, exactly:** (NF′) (in doubt); the trade-off statement above (not proved, an aim); the pair count; and from C4.14:\n"
"  (MFp), (F0), composite bases and s = 1 at e = 1, the second family, (MC′), a bound uniform in t for columns in (B/t)ℤ.\n"
"- **Who checked what; slips.** The referee read `W3/C4-M12.md` whole, compared the five dated notes in `W3/C4-M11.md` against the\n"
"  public commit, and read none of the author's files. The author's seven dated notes of 18:35 UTC in `W3/C4-M12.md` came after the\n"
"  referee's report and were not seen by it; they repeat its findings. Slips: the author looked at its runs early, ran more processes\n"
"  than allowed for a while, computed a nine-point fit on ivory, had a first test run that tested no column (rerun), and a first\n"
"  version of one program that took the largest rectangle over |Y| ≥ 1; the referee looked once early.\n"
"\n")
t = get(E); i = t.index("## F12S.23 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.15 inserted above F12S.23", "times": 1})
PT = f" [{DAY}: 8 at p = 31 and at least 24 at p = 613, see C4.15; (NF′) with c·b^(1/3) still suffices and is in doubt]"
rep(E, "which is open and for which the data\n  give at most 5 in the ranges of C4.12.", "which is open and for which the data\n  give at most 5 in the ranges of C4.12" + PT + ".")
rep(E, "- **What is open, exactly:** (NF) with an absolute c₀ (now the only statement between the line and (MF) at prime bases with\n  s ≥ 2);",
       "- **What is open, exactly:** (NF) with an absolute c₀ (now the only statement between the line and (MF) at prime bases with\n  s ≥ 2)" + PT + ";")
rep(E, "with 5 only at b = 19 and 21. Whether an absolute c₀\n  exists is open.\"",
       f"with 5 only at b = 19 and 21. Whether an absolute c₀\n  exists is open.\" [{DAY}: 8 at p = 31 and at least 24 at p = 613, see C4.15.]")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.14;", "- **Separated families (C4.5–C4.15;")
rep(RM, ", and the bound for rectangles meeting\n  several fibres there rests on one open statement, (NF). No",
        "; the bound for rectangles meeting several\n"
        "  fibres there does not follow from a small bound on the common columns of three prefixes (they share 8 columns at p = 31 and\n"
        "  at least 24 at p = 613), its weaker form (at most c·b^(1/3)) is in doubt, and a bound trading prefixes against columns is\n"
        "  what is missing (C4.15). No")

OP = "PUBLIC/OPEN.md"
rep(OP, "At prime bases with s ≥ 2, (MF) follows from (NF)\n"
        "    alone (C4.12, C4.14; a rectangle with two columns has at most 30·b^s prefixes, proved): (NF) every triple of valid\n"
        "    prefixes meeting two fibres has at most c₀ common columns, c₀ absolute (false with c₀ = 4: a triple at b = 19 has five).\n"
        "    Also open there:",
        "At prime bases with s ≥ 2, (MF) follows from (NF′)\n"
        "    (C4.14, C4.15; a rectangle with two columns has at most 30·b^s prefixes, proved): (NF′) every triple of valid prefixes\n"
        "    meeting two fibres has at most c·b^(1/3) common columns, c absolute; in doubt (8 at p = 31, exhaustive, and at least 24 at\n"
        "    p = 613, so c ≥ 2.83; neither proved nor refuted). An aim, not proved: a bound |X| ≤ C·b^(s+1/3)/|Y| for rectangles\n"
        "    meeting two fibres. Also open there:")
rep(OP, "`W3/C4-M10.md`, `W3/C4-M11.md`.)", "`W3/C4-M10.md`, `W3/C4-M11.md`, `W3/C4-M12.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); anchor = "- [C] **Two shortcuts around the family on the columns B/3, 2B/3 (C4.13).**"
assert t.count(anchor) == 1
files[DE] = t.replace(anchor,
    "- [C] **(NF) with a small absolute constant as the route to (MF) at prime bases (C4.15).** Three prefixes meeting two fibres share\n"
    "  8 columns at p = 31 (exhaustive) and at least 24 at p = 613 (a lower bound by search), so no small absolute bound on their common\n"
    "  columns holds; whether some absolute bound does is not decided. The weaker form with c·b^(1/3) is open and in doubt.\n"
    "  `W3/C4-M12.md` §§4–5.\n" + anchor)
LOG.append({"file": DE, "line": 0, "old": "", "new": "one item (C4.15)", "times": 1})

PP = "PUBLIC/publish.py"
C = ["W3/C4-M12.md", "W3/C4-M12-REFEREE.md", "W3/c4m12", "W3/c4m12-ref"]
rep(PP, '("W3/c4m11-aud", "W3/c4m11-aud"),', '("W3/c4m11-aud", "W3/c4m11-aud"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.14", "F12S.23"', '"C4.14", "C4.15", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "4 COPY entries (C4.15); ID C4.15", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.15 recorded (conjecture 4 at e = 1, prime bases: Lemmas H, RUN, Corollaries NF′, NF_k; triples meeting two fibres share 8 columns at p = 31, at least 24 at p = 613; (NF′) in doubt; no theorem about (MF); written, refereed once, not audited, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 132):** C4.15 recorded (one report at e = 1, refereed once: Lemmas H, RUN, A12, C12, "
    "Corollaries NF′, H, NF_k; 8 common columns at p = 31, at least 24 at p = 613; (NF′) in doubt; no theorem about (MF)); pointers in C4.12 and C4.14; "
    "README, OPEN, DEAD-ENDS; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 132 done).** C4.15 recorded; dated pointers in C4.14 (2) and C4.12 (1); README clause, OPEN,\n"
    "  one DEAD-ENDS item; 4 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25k.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r132_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
