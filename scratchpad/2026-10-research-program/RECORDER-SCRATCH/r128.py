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
"## C4.12 Conjecture 4 at e = 1: what two fibres force on a common column (Lemma P, Corollary P1, Lemma X at prime bases) and a reduction of (MF) at prime bases to two open statements; (MF) is NOT proved; the statement (NF) with c₀ = 4 is false; at composite bases with 3 | b rectangles meeting two fibres reach 1.3·b^s, still below b^(s+1/3) (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 12:24–12:41 UTC, referee 12:42–12:47 and 13:12–13:15 UTC; `W3/C4-M9.md`, files `W3/c4m9/`; referee `W3/C4-M9-REFEREE.md`, files `W3/c4m9-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. Nothing new is proved about whole rectangles at e = 1: (MF) is\n"
"  open at every base; Proposition R9 only reduces it, at prime bases with s ≥ 2, to (NF) with some absolute c₀ and (S2p), both\n"
"  open; (F0) was not attempted; composite bases and s = 1 as before. The statements on growth are [computed] in small exact\n"
"  ranges (s = 2 for b ≤ 23, (29, 2) not reached; s = 3 for b ≤ 10; s = 4 to 8 at small b; the family below at 28 targeted sets),\n"
"  and one of the author's [C] claims and one of the referee's own earlier sentences were refuted by a larger base in this job:\n"
"  every \"falls with b\" of this line is a statement about the range computed.\n"
"- **The referee's finding** (reported first; its own enumeration, checked by a separate program `chk21.c`): at b = 21, s = 2 a\n"
"  280 × 2 rectangle meeting two fibres, X = 442 + {0, 18} + 63ℤ (classes 1 and 19 mod 21, fibres κ = 1 and 13), Y = {147, 294} =\n"
"  {B/3, 2B/3}, |X||Y| = 560 = 1.270·b^s = 0.460·b^(s+1/3). With the same two columns the same structure appears at b = 39, 42,\n"
"  57, 63, 93, 105 (s = 2: 1.299 to 1.321·b^s), with the ratio unchanged in s where computed (b = 21: s = 2, 3, 4; b = 39: s = 2,\n"
"  3); in the data at every tested b with 3 | b and a prime factor ≡ 1 (mod 3), and at no other multiple of 3 tested (6 … 18, 24,\n"
"  27, 30, 33, 48, 51, 69, 75, 87): the referee's reading [J], not derived. As a ratio to b^(s+1/3) it falls with b (0.46 to 0.28):\n"
"  it does not refute (MF), occurs only at composite bases, and touches no [P] statement and not (MFp). It refutes the author's\n"
"  [C] \"≤ 0.155·b^s for b ≥ 15\" and \"the largest ratio falls with b\" (the author's data stopped at b = 20) and the referee's own\n"
"  sentence \"the ratio falls with b\" in its report on `W3/C4-M8.md` (based on b ≤ 14 at s = 2).\n"
"- **The statements** (`W3/C4-M9.md` §2, §4), each with the referee's verdict. **Lemma P** (proved): for valid x < x′ with a\n"
"  common column y, d = x′ − x, m = x + x′, Δ = (x′³ − x³) mod b, F(y) = 3dy(Bm + y): B²Δ + F(y) ≡ r (mod bB²) with |r| < bB.\n"
"  **Corollary P1** (proved, a necessary condition only; needs B > 2b): F(y) = qB² + ρ with |ρ| < bB and q ≡ −Δ (mod b); at most\n"
"  one column per admissible q; \"one digit\", in the referee's words: the condition splits into a homogeneous part, the same for\n"
"  pairs in one fibre or two, and one digit condition on the quotient q mod b, so the pair's fibres enter only through Δ.\n"
"  **Lemma X** (proved; prime b, any s ≥ 1): every column common to two prefixes in different fibres has y ≠ 0 and v_p(y) ≤\n"
"  ⌊s/2⌋; the bound is attained in every prime set except b = 3 with s even. **Proposition R9** (proved; the implication is\n"
"  exact; besides (NF) and (S2p) it uses only Theorem F1 (a) and Lemma FS of C4.11): at b = p prime, s ≥ 2,\n"
"  - **(NF)** \"every triple of valid prefixes meeting two fibres has |Y(triple)| ≤ c₀\", and\n"
"  - **(S2p)** \"every (W\\*) rectangle meeting two fibres with |Y| ≥ 2 has |X| ≤ C·b^(s+1/3)\"\n"
"  give (MF) with constant c₀C; (S2p) is needed only for |Y| ≤ c₀. **(MFp)**, an unproved statement: \"at a prime base, every\n"
"  (W\\*) rectangle at e = 1 with |X| ≥ 3 and |Y| ≥ 2 meeting two fibres has |X||Y| ≤ C₀\"; data: |X||Y| ≤ 15 and |X| ≤ 5 at prime\n"
"  bases in every set computed.\n"
"- **(NF)**, the referee's sentence for the record: \"(NF) with c₀ = 4 is false: at b = 19, s = 2 the triple 1802, 2092, 2185\n"
"  (three fibres) has five common columns {115, 116, 119, 120, 121}. In every exhaustive set reached (s = 2, b ≤ 23; s = 3, b ≤ 10;\n"
"  s ≤ 8 at small b) triples meeting two fibres have at most 5 common columns, with 5 only at b = 19 and 21. Whether an absolute c₀\n"
"  exists is open.\"\n"
"- **[computed], further.** Pairs in two fibres have as many common columns as pairs in one fibre (the same distribution; the\n"
"  largest ≈ 1 to 1.7·√B, e.g. 25 for the pair (3310, 3320) at b = 19, against 19 for the largest same-fibre pair there). The\n"
"  referee's tables by b and s (largest |Y(triple)| for triples meeting two fibres, 3 to 5 at s = 2, not rising with s; largest\n"
"  multi-fibre rectangles: at prime bases ≤ 15, at prime powers ≤ 18, at composite bases up to 560 at b = 21). Not reached: (29, 2);\n"
"  exhaustive search beyond the ranges above; beyond b = 23 only the family was computed. The referee's rectangle maxima use a\n"
"  64-bit hash of candidates: \"exact up to that (negligible) risk\" (its own note). Every test of Lemma P, Corollary P1 and\n"
"  Lemma X: 0 failures (up to 6.5·10⁷ cases per set); the mutants fail where they should.\n"
"- **What is open, exactly:** (MF); (NF) with an absolute c₀; (S2p); (MFp); (F0); composite bases and s = 1 at e = 1. The\n"
"  untested [J] on parallelogram quadruples (a translate pair of progressions across two fibres has at most about √B + 1 terms)\n"
"  is the author's, labelled as such, not checked by the referee.\n"
"- **Who checked what; slips.** The referee read `W3/C4-M9.md` whole, compared the six dated notes in `W3/C4-M8.md` by diff,\n"
"  and used none of the author's code. Slips: the author's first triple run had a missing argument (rerun), a debugging run\n"
"  spun for two minutes and was killed by its recorded PID, and its looks came before their due times; the referee ran a text\n"
"  extraction on ivory, looked once at each marker with one corrupted transfer (repeated), and did not record two compiles.\n"
"\n")
t = get(E); i = t.index("## C4.11 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.12 inserted above C4.11", "times": 1})
rep(E, "0.394 at s ≥ 2, falling with b and with s, no\n  growing family.",
       f"0.394 at s ≥ 2, falling with b and with s, no\n  growing family [{DAY}: outdated by C4.12: 0.460·b^(s+1/3) at b = 21, s = 2 (280 × 2), and about 1.3·b^s at further\n"
       "  composite bases with 3 | b; 'falling with b' held only for b ≤ 14].")
rep(E, "  author's triple data (largest 4 at b = 12, at most 3 elsewhere).",
       f"  author's triple data (largest 4 at b = 12, at most 3 elsewhere) [{DAY}: (NF) with c₀ = 4 is false, see C4.12].")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.11;", "- **Separated families (C4.5–C4.12;")

OP = "PUBLIC/OPEN.md"
rep(OP, "    with s ≥ 2 (C4.11, Theorem CL′); composite bases and s = 1 stay open.",
        "    with s ≥ 2 (C4.11, Theorem CL′); composite bases and s = 1 stay open. At prime bases (MF) is reduced to two open\n"
        "    statements (C4.12): (NF) every triple of valid prefixes meeting two fibres has at most c₀ common columns, c₀ absolute\n"
        "    (false with c₀ = 4: a triple at b = 19 has five), and (S2p) every such rectangle meeting two fibres with |Y| ≥ 2 has\n"
        "    |X| ≤ C·b^(s+1/3).")
rep(OP, "`W3/C4-M8.md`.)", "`W3/C4-M8.md`, `W3/C4-M9.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); anchor = "- [P/C] **Counting through kub at e = 1 (C4.9).**"
assert t.count(anchor) == 1
files[DE] = t.replace(anchor,
    "- [C] **Counting the common columns of a pair of prefixes at e = 1 (C4.12).** It does not separate two fibres from one: pairs\n"
    "  in two fibres have as many common columns as pairs in one fibre (the largest ≈ 1 to 1.7·√B; 25 at b = 19), and the one\n"
    "  digit through which the fibres enter (Corollary P1) does not make such pairs rarer. `W3/C4-M9.md` §3.\n" + anchor)
LOG.append({"file": DE, "line": 0, "old": "", "new": "one item (C4.12)", "times": 1})

PP = "PUBLIC/publish.py"
C = ["W3/C4-M9.md", "W3/C4-M9-REFEREE.md", "W3/c4m9", "W3/c4m9-ref"]
rep(PP, '("W3/c4m8-ref", "W3/c4m8-ref"),', '("W3/c4m8-ref", "W3/c4m8-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.11", "F12S.22"', '"C4.11", "C4.12", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "4 COPY entries (C4.12); ID C4.12", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.12 recorded (conjecture 4 at e = 1: Lemmas P, X, Corollary P1, Proposition R9 reducing (MF) at prime bases to (NF) and (S2p); (MF) not proved; (NF) with c₀ = 4 false; a 1.3·b^s two-fibre family at composite bases with 3 | b; two dated corrections in C4.11; written, refereed once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 128):** C4.12 recorded (one report at e = 1, refereed once; (MF) not proved; Lemma P, "
    "Corollary P1, Lemma X, Proposition R9; (NF) with c₀ = 4 false; the referee's 280 × 2 two-fibre rectangle at b = 21 and its family at composite "
    "bases); two dated corrections in C4.11; README label, OPEN, DEAD-ENDS; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 128 done).** C4.12 recorded; two dated corrections in C4.11; README label, OPEN, one\n"
    "  DEAD-ENDS item; 4 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25g.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r128_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
