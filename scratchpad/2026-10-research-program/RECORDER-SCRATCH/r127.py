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
"## C4.11 Conjecture 4 at e = 1: the unit is the fibre of x ↦ x³ mod b; rectangles in one fibre are bounded at prime bases and in fibres of units at prime-power bases (s ≥ 2); the bound for whole rectangles is proved only conditionally on two open statements, (MF) and (F0); no rectangle beats b^(s+1/3) in the exact ranges (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 11:28–11:54 UTC, referee 11:55–12:23 UTC; `W3/C4-M8.md`, files `W3/c4m8/`; referee `W3/C4-M8-REFEREE.md`, files `W3/c4m8-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. **The size bound for whole rectangles at e = 1 is NOT proved at any\n"
"  base:** Theorem CL′ is conditional on (MF) (rectangles meeting two or more fibres; the only gap at prime bases with s ≥ 2) and,\n"
"  at prime powers, also on (F0) (one fibre of non-units). Composite bases (one fibre: only exponent s + 1/2, with a factor that\n"
"  grows with the number of classes) and s = 1 are not covered. \"The fibre is the unit\" is [computed], in exact ranges only. The\n"
"  per-triple route is closed on fibres that are not classes, and the two-column count is too weak (both [computed], confirmed\n"
"  by the referee). One author, one referee, no Lean, no audit of a chain (nothing here is a closed theorem about whole\n"
"  rectangles). The referee: the column y = 0 is a (W\\*) column at every parameter set, never an all-pass column (E(0) repeats\n"
"  the digit 0), which is harmless because the line concerns (W\\*) rectangles.\n"
"- **[computed], the author's, with the referee's recomputation.** The largest (W\\*) rectangles with both sides at least 2 lie, at\n"
"  s ≥ 2, in ONE fibre in every set: b = 7, 13 (three classes mod b, one fibre); b = 12, 14, 26 (two classes, one fibre); pinned\n"
"  b = 24 (four classes mod 24, the fibre 6ℤ); pinned b = 25 (five classes, the fibre 5ℤ). Rectangles meeting two or more fibres\n"
"  (the referee, 52 sets, s = 1 to 8): at most 0.945·b^(s+1/3) (b = 4, s = 1) and 0.394 at s ≥ 2, falling with b and with s, no\n"
"  growing family. One-fibre rectangles in fibres of non-units (the referee, over all |Y|): at most 0.473·b^(s+1/3) at s ≥ 2.\n"
"  **The referee's correction:** the author's \"≤ 0.63·b^s\" for these holds only at |Y| = 2; over all |Y| they reach 0.89·b^s\n"
"  (b = 9, s = 2, 24 × 3) and 0.75·b^s (b = 4, s = 2, 2 × 6). Not reached by the referee: the pinned rows b = 22 to 26 and the\n"
"  (2, 1) sets at b ≥ 15. Missing from the author's runs (stopped drivers): pinned b = 25, 26 in the fibre enumeration, and the\n"
"  0-fibre of b = 125 in `fib2` (the referee ran b = 125 in its own (PT) check).\n"
"- **The statements** (`W3/C4-M8.md` §3–§6), each with the referee's verdict. **Lemma W** (proved): w(x, y) = (κ(x)·b^(s−1) +\n"
"  ⌊φ(x, y)⌋) mod B, κ(x) = x³ mod b. **Corollary W0**, in the referee's corrected wording: \"for every (W\\*) rectangle, 0 ∈ Y ⇒ X\n"
"  lies in one fibre; X lies in one fibre ⇔ 0 ∈ Y(X); adding the column 0 to a one-fibre (W\\*) rectangle keeps it (W\\*). The\n"
"  wording '0 ∈ Y iff X lies in one fibre' holds only for rectangles maximal in Y\"; nothing built on it is affected. **Lemma FS**\n"
"  (proved; verified on every fibre of every b ≤ 2000): the number of classes mod b in a fibre; at a prime base at most 3, at\n"
"  b = p^a every fibre of units at most 3, the 0-fibre p^(a−⌈a/3⌉) ≤ b^(2/3). **Theorem F1** (proved): \"one fibre meeting c\n"
"  classes gives c times the one-class bound: (a) for b = p^a, s ≥ 2; (b) for any base, with exponent s + 1/2. Hence at prime\n"
"  bases (all fibres) and for fibres of units at prime powers, with s ≥ 2: |X||Y| < 6|Y| + (102 + 264.6b^(1/3))·b^s, and (CL)\n"
"  with K = 3 for these one-fibre rectangles.\" Covered: b = 7, 13 by (a) with c = 3; pinned b = 25 by (a) with c = 5; pinned\n"
"  b = 24 only by (b) with c = 4 (exponent s + 1/2; the report's sentence there should say \"(b)\"). **Lemma LYF** (proved; Lemma LY\n"
"  on one fibre without its cube term: z′ ≡ 3Qy (mod bB), |z′| < Pb). **Lemma 2C** (proved; two columns, every triple of X: ε ≡\n"
"  3Qδ (mod bB), |ε| < 2Pb; with the columns 0 and δ it is LYF with half the bound). **(PT) for class triples** with C = 61.1\n"
"  (proved). **Theorem CL′** (the implication is exact), with the two open statements in full:\n"
"  - **(MF)** \"There is an absolute C such that every (W\\*) rectangle at e = 1 with |X|, |Y| ≥ 2 whose X meets at least two\n"
"    fibres of x ↦ x³ mod b has |X||Y| ≤ 2|Y| + C·b^(s+1/3).\"\n"
"  - **(F0)** \"There is an absolute C such that, at b = p^a and s ≥ 2, every (W\\*) rectangle at e = 1 with |X|, |Y| ≥ 2 and X in\n"
"    one fibre of non-units (p | x³ mod b) has |X||Y| ≤ C·(|Y| + b^(s+1/3)).\"\n"
"  - (a) b prime: with (MF), |X||Y| ≤ max(2|Y| + C·b^(s+1/3), 6|Y| + (102 + 264.6·b^(1/3))·b^s); (b) b = p^a: with (MF) and (F0)\n"
"    likewise. (NF) (\"a triple meeting two fibres has |Y(triple)| ≤ 4\") is an unproved statement, true in every set of the\n"
"    author's triple data (largest 4 at b = 12, at most 3 elsewhere).\n"
"- **Failures.** (PT) is false on 0-fibres: the triples (x, x + b′, x + 2b′), b′ = p^⌈a/3⌉, reach |Y(triple)| = 2 at b = 8, 25, 27,\n"
"  32, 64, 125, with |Y|·b^(2/3)/D = 4, 3.42, 6, 5.04, 8, 10 (the referee's instance at b = 125, which the author did not run:\n"
"  x = 162750, Y = {0, 13021}, ratio 10). The two-column count: about b^s at primes (1.05 to 1.33·b^s), but 7.33·b^s =\n"
"  1.40·b^(s+2/3) at b = 12, where the true largest |X| is 11; it does not decrease with |Y|. The director's pointer (two columns\n"
"  at once) is Lemma 2C and does not suffice.\n"
"- **What is open, exactly:** (MF); (F0); composite bases at e = 1; s = 1 at e = 1. (CL) is now proved with K = 3 inside one fibre\n"
"  at prime bases and for fibres of units at prime powers; in general it follows from (MF) and (F0).\n"
"- **Who checked what; slips.** The referee read `W3/C4-M8.md` whole (the log agrees), compared the three dated notes in\n"
"  `W3/C4-M7.md` by diff, and used none of the author's code; not covered by it: proofs of (MF), (F0), (NF); the [J] on the slope\n"
"  with the column 0; (NF) data. Slips: the author stopped two drivers (the sets above are missing) and looked at its jobs about\n"
"  ten times in sixteen minutes; the referee waited on its runs with a blocking call in the background, which the rules do not\n"
"  allow (the director's judgement), and the harness wrote those two tasks' outputs under /tmp.\n"
"\n")
t = get(E); i = t.index("## C4.10 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.11 inserted above C4.10", "times": 1})
rep(E, "  nothing proved depends on it). **(CL)**,",
       f"  nothing proved depends on it) [{DAY}: the author's dated note correcting it is now in `W3/C4-M7.md`, see C4.11]. **(CL)**,")
rep(E, "- **What is open, exactly:** at e = 1: (CL);",
       f"- **What is open, exactly:** at e = 1: (CL) [{DAY}: inside one fibre proved with K = 3 at prime bases and for fibres of units\n  at prime powers; in general reduced to (MF) and (F0), see C4.11];")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.10;", "- **Separated families (C4.5–C4.11;")
rep(RM, "  At e = 1 only rectangles with all prefixes in one residue class modulo b are bounded (exponent s + 1/3 at prime-power bases\n"
        "  with s ≥ 2, s + 1/2 otherwise; C4.9, C4.10); open: rectangles meeting several classes, composite bases and s = 1. No\n"
        "  rectangle beats b^(s+e/3) in the exhaustive ranges. None of this bears on the truth of conjecture 4, which stays open.\n",
        "  At e = 1 the bound is proved only inside one fibre of x ↦ x³ mod b, at prime bases and for fibres of units at prime-power\n"
        "  bases with s ≥ 2 (C4.9 to C4.11); whole rectangles are open (the statements (MF) and (F0), composite bases, s = 1). No\n"
        "  rectangle beats b^(s+e/3) in the exact ranges. None of this bears on the truth of conjecture 4, which stays open.\n")

OP = "PUBLIC/OPEN.md"
t = get(OP)
i = t.index(" Open: (M) at e = 1, where only rectangles with X in one")
j = t.index("Xᵢ the parts of X in the residue classes modulo b.", i) + len("Xᵢ the parts of X in the residue classes modulo b.")
old = t[i:j]
new = (" Open: (M) at e = 1, where the bound is proved only inside one\n"
       "    fibre of x ↦ x³ mod b at prime bases and for fibres of units at prime-power bases with s ≥ 2 (C4.9 to C4.11). Missing: (MF)\n"
       "    there is an absolute C such that every (W*) rectangle at e = 1 with |X|, |Y| ≥ 2 whose X meets at least two fibres has\n"
       "    |X||Y| ≤ 2|Y| + C·b^(s+1/3); and, at prime powers, (F0) there is an absolute C such that, at b = p^a and s ≥ 2, every such\n"
       "    rectangle with X in one fibre of non-units has |X||Y| ≤ C·(|Y| + b^(s+1/3)). With both, the bound follows at prime powers\n"
       "    with s ≥ 2 (C4.11, Theorem CL′); composite bases and s = 1 stay open.")
files[OP] = t[:i] + new + t[j:]
LOG.append({"file": OP, "line": t[:i].count("\n") + 1, "old": old, "new": new, "times": 1})
rep(OP, "`W3/C4-M7.md`, `W3/C4-M7-AUDIT.md`.)", "`W3/C4-M7.md`, `W3/C4-M7-AUDIT.md`, `W3/C4-M8.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "and at e = 1 only for one residue class (C4.9, C4.10); open otherwise",
        "and at e = 1 only inside one residue class or one fibre of x ↦ x³ mod b with at most three classes (C4.9 to\n  C4.11); open otherwise")
t = get(DE); anchor = "- [P/C] **Counting through kub at e = 1 (C4.9).**"
assert t.count(anchor) == 1
files[DE] = t.replace(anchor,
    "- [C] **At e = 1 beyond one class: the per-triple chain on a fibre, and two columns at once (C4.11).** On fibres of x ↦ x³\n"
    "  mod b that are not single classes the per-triple bound fails: in the 0-fibre of b = 8, 25, 27, 32, 64, 125 some triples have\n"
    "  two common columns, so |Y(triple)|·b^(2/3)/D grows like b^(1/3); a bound for such a fibre must use the whole rectangle. The\n"
    "  count from two columns alone does not decrease with |Y| and at composite bases is too weak by up to b^(1/3) (7.33·b^s at\n"
    "  b = 12, where the true largest |X| is 11). `W3/C4-M8.md` §§4–5.\n" + anchor)
LOG.append({"file": DE, "line": 0, "old": "", "new": "one clause; one item (C4.11)", "times": 1})

PP = "PUBLIC/publish.py"
C = ["W3/C4-M8.md", "W3/C4-M8-REFEREE.md", "W3/c4m8", "W3/c4m8-ref"]
rep(PP, '("W3/c4m7-aud", "W3/c4m7-aud"),', '("W3/c4m7-aud", "W3/c4m7-aud"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.10", "F12S.22"', '"C4.10", "C4.11", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "4 COPY entries (C4.11); ID C4.11", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.11 recorded (conjecture 4 at e = 1: fibres of x ↦ x³ mod b; one-fibre rectangles bounded at prime bases and for unit fibres at prime powers; whole rectangles conditional on the open (MF) and (F0); written, refereed once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 127):** C4.11 recorded (one report at e = 1, refereed once: Lemmas W, FS, LYF, 2C, "
    "Corollary W0 corrected, Theorem F1, Theorem CL′ conditional on the open (MF) and (F0); (PT) fails on 0-fibres; the two-column count too weak); "
    "pointers in C4.10; README, OPEN, DEAD-ENDS; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 127 done).** C4.11 recorded; two dated pointers in C4.10; README section of conjecture 4,\n"
    "  OPEN, DEAD-ENDS (one clause, one item); 4 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25f.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r127_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
