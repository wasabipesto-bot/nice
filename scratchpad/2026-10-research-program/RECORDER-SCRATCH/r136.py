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
"## C4.19 Conjecture 4 at e = 1, prime bases: the two-column bound without the logarithm (Theorem S2′, by a smooth weight and complete Gauss sums); from it, for every block length s with p^s ≥ 1.49·10²⁴·p^(19/3), every rectangle with at least two columns satisfies |X||Y| ≤ 1000·p^(s+1/3), whatever the fibres (Theorem M′); in particular at every pinned prime base with e = 1 from 193 on (ours; written; one author, one referee with its own programs, one independent audit: PROVED, no repair; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25 and 2026-12-26; author 2026-12-25 23:47:44–23:56:14 UTC and 2026-12-26 00:16:46–00:17:10 UTC; referee 2026-12-25 23:58:55 to 2026-12-26 00:15:50 UTC; auditor 2026-12-25 23:58:55 to 2026-12-26 00:07:05 UTC; `W3/C4-M16.md`, files `W3/c4m16/`; referee `W3/C4-M16-REFEREE.md`, files `W3/c4m16-ref/`; audit `W3/C4-M16-AUDIT.md`, files `W3/c4m16-aud/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; nothing about it follows (the author, the referee and the auditor\n"
"  each say so). Prime bases only: at composite bases nothing of this is proved (Theorem S2′'s step 4 and Proposition I′ need a\n"
"  prime power; most pinned bases are composite). e = 1 only. Block lengths below the threshold are not covered (the proved\n"
"  threshold is s ≥ ⌈19/3 + 55.66/ln p⌉: 87 at p = 2, 57 at 3, 41 at 5, 19 at p = 83 to 101, never below 7): **every enumerable\n"
"  set is below it, so Theorem M′ is tested nowhere on exact data and rests on the proofs alone**; the tests are of Theorem S2′\n"
"  and of its steps at small sets. Among the pinned prime bases with e = 1 it does not cover 23, 43, 53, 73, 83, 103, 113 (by\n"
"  neither proof nor scan), and 163 and 173 are covered only by the scan of the exact conditions [C], not by the proved threshold.\n"
"  Rectangles with ONE column are outside the theorem (only the trivial bound, for p ≤ 31,600); the line's statements (M) and\n"
"  (MF) concern rectangles with both sides at least 2, so this is no loss against them (the referee, §5), but the theorem's\n"
"  sentence always carries \"with at least two columns\". The constant is 1000 (the chain as written needs K ≥ 308; the least K was\n"
"  not looked for). The line's (MF) asks for every base and every s ≥ 2: it is NOT proved; the fair name is \"(MF) at prime bases\n"
"  for s ≥ s₀(p), with C = 1000\", never shortened (the referee; the author's dated note takes it). Refereed once, audited once.\n"
"  Not in Lean.\n"
"- **Where it comes from.** The referee of C4.18 held that the one obstruction at the pinned prime bases was the logarithm of\n"
"  Theorem S2 (C4.14); the director sketched a proof without differencing (a trapezoid weight on the prefixes, residues modulo\n"
"  the reduced denominator, complete Gauss sums); the author proved it with two refinements and carried it through the chain\n"
"  of C4.17 and C4.18.\n"
"- **The statements** (`W3/C4-M16.md` §0–§5; setting e = 1, p prime, B = p^s, N_x = (p − 1)B, (W\\*) rectangles X × Y). Both\n"
"  readers: proved as stated, every one. **Theorem S2′:** \"at a prime base with s ≥ 2, every (W\\*) rectangle with two columns\n"
"  y < y′ (δ = y′ − y, q = pB/gcd(3δ, pB)) has |X| ≤ 3.085·γ_p·N_x/√q + C_b(p)·√(pB) + 6.169·p, C_b(p) = 24.36·√g_p·p/(p − 1)\"\n"
"  (g₂ = 2, g_p = 1 for p odd; C_b ≤ 68.91, and ≤ 30.45 for p ≥ 5). Against Theorem S2 the term 2√(N_x(9 + 6 ln(pB))) is gone and\n"
"  the main coefficient is 3.085·γ_p for 6.98·γ_p. The method: a Fejér majorant over a trapezoid weight that is 1 on the prefix\n"
"  interval, then each weighted sum split by residues modulo the reduced denominator q′ into complete Gauss sums |G| ≤ √(g′q′)\n"
"  against the weight's transform at a shifted grid of q′ points, and the sum over h by Lemma G and partial summation; no Weyl\n"
"  differencing. Primality enters in step 4 only (Lemma G needs q to be a prime power) and in the form of q; steps 1 to 3 hold\n"
"  at every base. **Proposition I′:** for |X| ≥ m₀′ := 2(C_b(p)√(pB) + 6.169p) ≤ 150.2·√(pB), |X| ≤ 6.17γ_p·N_x/√q and\n"
"  p^(s−1−v) ≤ c′_p·(B/|X|)², with c′_p = (6.17γ_p(p − 1)/p)² ≤ 55.5 for p ≠ 3 and c′₃ = 126.3. **Corollary I′:** then all columns of Y\n"
"  are congruent modulo p^μ with p^μ ≥ B/(p·c′_p·(B/|X|)²). **Theorem L′:** for |X| ≥ T₀′ := max{m₀′, (4c′_p²p³B³/3)^(1/4)},\n"
"  |Y| ≤ 2 + 10.1·p^(1/3)·B/|X|, and for |Y| ≥ 2, |X||Y| ≤ (60 + 10.1p^(1/3))·B. **Theorem MR′:** Theorem MR of C4.18 with c′_p and m₀′.\n"
"  **Theorem M′:** \"let p be prime, s ≥ 2, K = 1000, and B = p^s ≥ 53.27^14·p^(19/3) (53.27^14 ≤ 1.49·10²⁴). Then every (W\\*)\n"
"  rectangle at e = 1 with |Y| ≥ 2 has |X||Y| ≤ 1000·p^(s+1/3)\", any fibres; no upper end in s and no window; the binding\n"
"  condition is the fifth cap of Theorem SX (C4.18), from the cubic term of Proposition A2 (C4.17). **The pinned bases:** for a\n"
"  prime p with e = 1 the pinned s is at least (p − 6)/10, which exceeds 19/3 + 55.656/ln p for every prime p ≥ 193 (margin 1.79\n"
"  at 193 with that bound, 2.09 with the pinned s = 19); the referee checked the inequality at every pinned prime with e = 1 up\n"
"  to 10⁶ (19,654 bases), 0 failures.\n"
"- **Notes of the readers, none changing a statement** (and the author's three dated notes). The value 68.18 in step (U4)\n"
"  follows from the exact 4(8p/3 + 2) ≤ (44/3)p, not from the printed 14.67p (which gives 68.166); the referee called it an unsafe\n"
"  rounding, the auditor right through 44/3, and the conditions it feeds hold either way. The additive 60 of Theorem L′ rests on\n"
"  the old Theorem S2 (|X| ≤ 30B, C4.14, audited), since S2′ does not give 30B at small B. In the earlier proofs c_p and A₀ enter\n"
"  only through what is replaced (both readers reread those proofs). The referee's own constants (3.08425,\n"
"  24.3523·√g_p·p/(p − 1), 6.16850·p; 6.93, 10.04, 8.62 for Theorem L′) are below the printed ones.\n"
"- **[computed].** The author (`s2p16.c`): Theorem S2′ at 475,329 column pairs of 14 prime sets, 0 failures, largest\n"
"  class/bound 0.0235; the identity of step 3 to 1.2·10⁻⁸ in double precision at 2,145 cases; the per-h bound up to 0.997, failing\n"
"  without its q′² term; the mutant N_x/(2√q) fails in 10 of 14 sets. The referee (`s2c.c`, `s2a.c`, `idt.c`): 3,001,464 column\n"
"  pairs at ten sets on window classes, 0 failures, largest 0.028; on the arc count (the quantity the proof bounds) 44,983 pairs\n"
"  at thirteen sets, 0 failures, largest 0.104; step 3 at 14,389 cases with exactly reduced phases (212 with q′ = 1, 90 with\n"
"  q′ = 2): the identity to 1.0·10⁻¹³, the per-h bound 0 failures with largest ratio 0.9997, its mutant without the q′² term\n"
"  failing in all eight sets. **No mutant of C_a or C_b alone (the other terms kept) fails anywhere in reach**; the main term\n"
"  alone at γ_p·N_x/(2√q) fails (once on window classes, at (11, 3); on the arc count at (3, 4)). The auditor (`s2aud.c`):\n"
"  330,033 column pairs at 15 prime sets (p = 2 and 3 included), 0 failures, largest 0.0236; 14,508 cases of step 3 (210 with\n"
"  q′ = 1, 96 with q′ = 2): the identity to 1.4·10⁻¹³, the Gauss bound and the per-h bound never fail (largest 0.9997); the\n"
"  Fejér inequality with the exact sums never fails (ratio at most 0.33); Lemma G for p ≤ 13, 0 failures. **The table:** three\n"
"  scans (author, referee, auditor) of the exact conditions agree at every prime p ≤ 101: covered from s = 85, 48, 34, 28, 24 at\n"
"  p = 2, 3, 5, 7, 11, down to 16 from p = 67 on, each to the end of the scan (ln(pB) = 5000), one interval each; the proved\n"
"  threshold loses 2 to 9 in s against the scan. Pinned prime bases with e = 1 up to 3000: 108; 99 by the proved threshold\n"
"  (exactly those from 193 on), 101 by the scan (also 163, 173). (The auditor notes that the author's table prints p = 29's\n"
"  scan end as 1455 where it is 1483; immaterial.)\n"
"- **What it means inside the line** (the referee's §4). The size bound with an absolute constant for rectangles with both\n"
"  sides at least 2 that contain a carry, the statement C4.7 left open, now holds with C = 1000 at every pinned prime base with\n"
"  e = 1 from 193 on, carry or not, any fibres: an infinite family, where C4.18 had 60 bases. With C4.10 (e = 0, every base) a\n"
"  bound of that kind holds at every pinned prime base from 193 on, whatever e; so the trade-off of C4.5, and with it C4.5's\n"
"  conditional verdict under its two modelling assumptions (both [J]), extends at those bases to every rectangle on which the\n"
"  reduction applies: a statement along an infinite sequence of bases, but along the prime bases only. The verdict stays\n"
"  conditional. Still missing for the same at all pinned bases: every composite base with e = 1, and the nine pinned primes\n"
"  below 193. The referee: \"Nothing about conjecture 4 itself follows: no file of the line derives a statement about conjecture\n"
"  4 from (M), and C4.5's verdict is conditional on two [J] assumptions and concerns one route to a conditional refutation.\"\n"
"- **Opinions of the referee, labelled as opinions** (its §6). Composite bases come next: the two-column bound should extend to\n"
"  every base, since Lemma G's sum is multiplicative (its own short argument by hand, not checked by program, not refereed,\n"
"  [J]); what breaks at a composite base is the inverse statement (Proposition I′, Corollary I′: a small q for every pair does\n"
"  not put the columns in one class modulo a large modulus), and the aim would be an inverse statement or a structure theorem\n"
"  there, with the t = 3 family of C4.13 as the test case. The lower end comes from the cubic term of Proposition A2 and\n"
"  concerns finitely many pinned bases. Not proved.\n"
"- **What is open, exactly:** the size bound at composite bases with e = 1 (the two-column bound there; the inverse statement\n"
"  there); at prime bases the block lengths below the threshold (every enumerable set; the pinned primes 23, 43, 53, 73, 83,\n"
"  103, 113 and, by proof, 163 and 173); the least constant; one-column classes are not part of the statement; conjecture 4\n"
"  itself.\n"
"- **Who checked what; slips.** The referee read the report whole, the chain's earlier proofs (C4.14's Lemma G, C4.17's §3,\n"
"  C4.18's §3–§5) and the author's table output, none of the author's code, and did not look for the audit. The auditor wrote\n"
"  Theorem S2′'s route from its statement before reading the proof, audited the chain line by line with the earlier proofs\n"
"  reread, wrote its verdicts (00:05 UTC) before it opened the referee's report (00:06:23 UTC, then a draft), and read the\n"
"  author's outputs but not its programs. Slips: the author had a failed first compile, one early look at a run, and draft\n"
"  constants rounded down and corrected before the report was finished; the auditor over-counted the error term in its first\n"
"  sketch of step 4 and corrected a wrong pair count, and by the director's reading of its log its own attempt at Theorem S2′\n"
"  before reading the author's proof took about a minute, with the route named in its brief; the referee lists its own slips\n"
"  (§8: a broken copy refetched, hand values replaced by bc values, text extraction and counts on ivory while waiting), and by\n"
"  the director's reading of its log it passed the wait for its due times with 79 clock readings on ivory instead of handing\n"
"  back: no load and no look at the runs, but a wait in substance. Nothing runs.\n"
"\n")
t = get(E); i = t.index("## C4.18 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.19 inserted above C4.18", "times": 1})
PTR = f"[{DAY}: Theorem S2 without the logarithm is proved in C4.19; the upper ends and the window are gone, see C4.19]"
rep(E, "it closes only with a loss (ln(pB))^(1/3) in the constant, not checked by program\n  [J].",
       f"it closes only with a loss (ln(pB))^(1/3) in the constant, not checked by program\n  [J] {PTR}.")
rep(E, "so the pinned prime bases below 193 and from 1783 on; Theorem S2 without the logarithm;",
       f"so the pinned prime bases below 193 and from 1783 on; Theorem S2 without the logarithm {PTR};")
rep(E, "K = ⌊B/2⌋, and there is no hypothesis on fibres.\" [2026-12-25: the second form is used in C4.17 for an inverse statement and Theorem L.]",
       f"K = ⌊B/2⌋, and there is no hypothesis on fibres.\" [2026-12-25: the second form is used in C4.17 for an inverse statement and Theorem L.] [{DAY}: a form without the logarithm, with a smaller main coefficient, is Theorem S2′ of C4.19]")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.18;", "- **Separated families (C4.5–C4.19;")
rep(RM, "At prime bases the bound with an absolute constant (1000) is now\n"
        "  proved for every rectangle when the block length lies in an explicit interval depending on the base (C4.18; at the program's\n"
        "  parameters, the prime bases with e = 1 from 193 to 1753; tested on no data, since no enumerable set lies in it); outside it\n"
        "  only special cases are proved (C4.16, C4.17), the exponent s + 4/3 stands, and the conjecture is open. No",
        "At prime bases the bound with an absolute constant (1000) is now\n"
        "  proved for every rectangle with at least two columns when the block length is above an explicit threshold depending on the\n"
        "  base (C4.19; at the program's parameters, every prime base with e = 1 from 193 on; the threshold lies far above every\n"
        "  enumerable set, so it is tested on no data); below the threshold and at composite bases it is not proved, and the conjecture\n"
        "  is open. No")

OP = "PUBLIC/OPEN.md"
rep(OP, "and with constant 1000 for every rectangle when s lies in an explicit\n"
        "    interval per prime base (C4.18; at the pinned parameters the prime bases with e = 1 from 193 to 1753). What is left is the\n"
        "    block lengths outside those intervals (every enumerable set among them) and composite bases; outside the intervals at prime\n"
        "    bases, the rectangles below T₀ in which every triple of prefixes and every triple of columns has a confinement count above\n"
        "    the target.",
        "and, with constant 1000, for every rectangle with at least two\n"
        "    columns when s is above an explicit threshold per prime base (C4.19; at the pinned parameters every prime base with e = 1\n"
        "    from 193 on). What is left is composite bases at e = 1 (there the two-column bound and an inverse statement are missing)\n"
        "    and, at prime bases, the block lengths below the threshold (every enumerable set among them), where the rectangles below\n"
        "    T₀ in which every triple of prefixes and every triple of columns has a confinement count above the target remain.")
rep(OP, "`W3/C4-M14.md`, `W3/C4-M15.md`.)", "`W3/C4-M14.md`, `W3/C4-M15.md`, `W3/C4-M16.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

PP = "PUBLIC/publish.py"
C = ["W3/C4-M16.md", "W3/C4-M16-REFEREE.md", "W3/C4-M16-AUDIT.md", "W3/c4m16", "W3/c4m16-ref", "W3/c4m16-aud"]
rep(PP, '("W3/c4m15-aud", "W3/c4m15-aud"),', '("W3/c4m15-aud", "W3/c4m15-aud"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.17", "C4.18", "F12S.23"', '"C4.17", "C4.18", "C4.19", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "6 COPY entries (C4.19); ID C4.19", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.19 recorded (conjecture 4 at e = 1, prime bases: Theorem S2′, the two-column bound without the logarithm; Theorem M′, |X||Y| ≤ 1000·p^(s+1/3) for rectangles with at least two columns when p^s ≥ 1.49·10²⁴·p^(19/3), every pinned prime base with e = 1 from 193 on, tested on no data; written, refereed once, audited once, not in Lean; (MF) not proved at composite bases or short blocks; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:")
files[J] = t[:i] + (f"## {DAY}: recorder round 136\n\n- **Recorder, {DAY} {ST} UTC (round 136):** C4.19 recorded (one report at e = 1, refereed once and audited once, both: proved, no repair: "
    "Theorem S2′ without the logarithm; Theorem M′ with constant 1000 for rectangles with at least two columns above a threshold in s, every pinned prime base with e = 1 from 193 on, tested on no data); "
    "pointers in C4.18 and C4.14; README, OPEN; its files lifted; not pushed.\n\n") + t[i:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 136 done).** C4.19 recorded; two dated pointers in C4.18, one in C4.14; README clause,\n"
    "  OPEN; 6 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-26a.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r136_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
