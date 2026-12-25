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
"## C4.14 Conjecture 4 at e = 1, prime bases: every (W\\*) rectangle with two columns has at most 30·b^s prefixes (Theorem S2, by a Fejér majorant and one Weyl differencing); so (S2p) holds and (MF) at prime bases, s ≥ 2, follows from (NF) alone; unconditionally only |X||Y| ≤ 124.2·b^(s+4/3) (ours; written; one author, one referee with its own programs, Theorem S2 audited by a new reader; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 15:16–15:26 UTC, referee 15:29–15:33 and 15:49–15:50 UTC, audit 15:49–15:54 UTC; `W3/C4-M11.md`, files `W3/c4m11/`; referee `W3/C4-M11-REFEREE.md`, files `W3/c4m11-ref/`; audit `W3/C4-M11-AUDIT.md`, files `W3/c4m11-aud/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. (MF) is NOT proved at any base: at prime bases it now rests on (NF)\n"
"  (an absolute bound for the common columns of a triple of prefixes meeting two fibres), which is open and for which the data\n"
"  give at most 5 in the ranges of C4.12. The unconditional bound for whole rectangles at prime bases (Proposition U) has the\n"
"  exponent s + 4/3, a full power of b above the conjectured s + 1/3. The count does not reach the columns of a pair of prefixes\n"
"  (the author's statement: the complete-block lemma fails there); the remarks on three columns and on composite bases are [J]\n"
"  or opinion, not proved. Theorem S2 is for prime bases, s ≥ 2, e = 1 only. Corollary MF-NF and Proposition U rest on the\n"
"  earlier theorems of this line (Proposition R9, Theorem F1 (a), Theorem C2′), each refereed once and never audited as a chain:\n"
"  the audit of this round covers Theorem S2 and Corollary S2p only. Not in Lean.\n"
"- **Where it comes from.** The author had written in `W3/C4-M9.md` that it could not bound the two-column count because its\n"
"  chain works class by class; the director's lead (count directly: the phase of Lemma 2C in an arc of length 2/B, a Fejér or\n"
"  Selberg majorant, Weyl differencing, and no logarithm on the main term because the leading denominator is a prime power)\n"
"  held, with one correction at p = 3.\n"
"- **The statements** (`W3/C4-M11.md` §2, §3), each with the referee's verdict. **Step 1** (proved; the referee's integer form,\n"
"  derived from the window's definition without Lemma 2C): for two columns y < y′ of a (W\\*) rectangle, δ = y′ − y, σ = y + y′,\n"
"  g(x) = 3δx(Bx + σ) modulo pB² lies in 2pB − 1 consecutive residues for all x ∈ X. **Step 2** (proved): the Fejér kernel F_K is\n"
"  ≥ 0 and ≥ 4K/π² for ‖θ‖ ≤ 1/(2K), K = ⌊B/2⌋. **Lemma W2 with Lemma Q** (proved): |S_h|² ≤ 2N_x²/q′_h + N_x(9 + 6 ln(pB)).\n"
"  **Lemma G** (proved): Σ_{h≤H} √gcd(2h, q) ≤ γ_p·H for q a power of p, γ_p = 1 + p^(−1/2) (p odd), 1 + √2 (p = 2). **Theorem S2**\n"
"  (proved), the referee's sentence: \"at a prime base b = p with s ≥ 2, every (W\\*) rectangle at e = 1 with two columns y < y′ has\n"
"  |X| ≤ (π²/4)(N_x/K + 2√2·γ_p·N_x/√q + 2√(N_x(9 + 6 ln pB))) ≤ 29.23·b^s ≤ 30·b^s. Here q = pB/gcd(3δ, pB), N_x = (p − 1)B,\n"
"  K = ⌊B/2⌋, and there is no hypothesis on fibres.\" The three uniform cases: 26.24 (p = 2), 29.23 (p = 3), 26.21 (p ≥ 5); the best\n"
"  uniform constant of this argument is 29.23. The main term is of order p^((s+1+v)/2), v = v_p(δ) (p ≠ 3), so only v = s − 1\n"
"  reaches b^s; at p = 3, q = 3^(s−v) (the factor 3 of 3δ costs a constant). **Corollary S2p** (proved): (S2p) holds, with b^s in\n"
"  place of b^(s+1/3). **Corollary MF-NF** (proved): at a prime base with s ≥ 2, if every triple of valid prefixes meeting two\n"
"  fibres has at most c₀ common columns, every (W\\*) rectangle at e = 1 with |X|, |Y| ≥ 2 meeting two fibres has |X||Y| ≤\n"
"  max(2|Y|, 30c₀·b^s), and every such rectangle has |X||Y| ≤ max(2|Y|, 30c₀·b^s, 6|Y| + (102 + 264.6·b^(1/3))·b^s) ≤ (2 + 30c₀ +\n"
"  102 + 264.6·b^(1/3))·b^s (the referee: the last form needs c₀ ≥ 2/15). **Lemma V** and **Proposition U** (proved; a partial\n"
"  result): at a prime base with s ≥ 2 and |Y| ≥ 2, |X||Y| ≤ min(30|Y|, 2p|Y|/b^s + 34p + 88.2·p^(4/3))·b^s ≤ 124.2·b^(s+4/3).\n"
"- **The audit of Theorem S2** (`W3/C4-M11-AUDIT.md`; a reader that wrote none of the line): **verdict PROVED as stated**; no gap,\n"
"  no statement used outside its hypotheses, no counterexample; every statement of its list proved as stated (Step 1 the same\n"
"  polynomial, modulus, arc and range as the report's and as Lemma 2C; Steps 2–4; both forms; the three uniform constants with\n"
"  their monotonicity; Corollary S2p). **One citation slip, not a gap:** the report cites \"Lemma 2C of [M9]\"; Lemma 2C is in\n"
"  `W3/C4-M8.md` §5. Its sentence for the record: \"at a prime base p with s ≥ 2 and e = 1, every rectangle X × Y on which the cube\n"
"  window depends on the column alone ((W\\*)), and which has at least two columns, has |X| ≤ 30·p^s.\" It must not say that this\n"
"  bounds |X|·|Y|, that it settles (M) or (MF), or anything about conjecture 4, composite bases, or s = 1. Its own test, from the\n"
"  definitions, exhaustive over every pair of columns and every valid x at 24 prime sets (p = 2, s = 2 to 10; p = 3, s = 2 to 6;\n"
"  p = 5, s = 2 to 4; p = 7, s = 2, 3; p = 11 to 23 at s = 2): the largest joint window class never exceeds either form (largest\n"
"  ratio 0.025) and equals the referee's \"true largest two-column |X|\" in all 23 common sets; Step 1 exact in every case; the\n"
"  arc shortened to half fails in every set. From the session's log (measured by the director): a short audit of a short proof\n"
"  (15:49:22 to 15:53:43 UTC, 26 tool results); its verdicts were written (15:52:44) before it opened the referee's report\n"
"  (15:53:13); its statement that it derived Step 1 before reading the author's is its statement, not confirmed by the log.\n"
"  Coverage: `W3/C4-M11.md` and the setting read whole, `W3/C4-Q.md` §1 only, Lemma 0 of `W3/C4-M.md` found by search,\n"
"  `W3/C4-M8.md` §5 only. Scope: Theorem S2 and Corollary S2p.\n"
"- **[computed], the referee's:** the exact two-column count S₂ for every pair of columns at 23 prime sets (p = 2, s = 2 to 9;\n"
"  p = 3, s = 2 to 6; p = 5, s = 2 to 4; p = 7, s = 2, 3; p = 11 to 23 at s = 2): 0 failures of Theorem S2, S₂ ≤ (4/3)·b^s, largest\n"
"  count/bound 0.0913 (p = 3, s = 6); S₂ reaches the order b^s exactly at v = s − 1 (0.5·b^s at p = 2, 4/3·b^s at p = 3, 0.8 to\n"
"  1.12·b^s at p ≥ 5) and falls by about √p per step down in v; the true largest rectangle with two columns is at most\n"
"  0.333·b^s, of order b^s only at p = 2 and 3, where it uses the column 0 and so lies in one fibre. The Weyl sums against\n"
"  Lemma W2 at 11 sets: 0 failures, largest ratio 0.44. Mutants fail where they should, except Theorem S2 without its error term,\n"
"  which does not fail in range (reported as such). The author's tests: 19 prime sets, 0 failures, largest S₂/bound 0.085.\n"
"- **Not proved, to be said as such:** the pair count (data: about √B); the two-phase reading for three columns [J]; composite\n"
"  bases ([J] of the author, and the referee's opinion, labelled as an opinion: Steps 1 to 3 do not use that b is prime; the same\n"
"  count covers the pairs of columns with gcd(3δ, bB) up to about B/b and leaves out exactly the pairs of the two families of\n"
"  C4.13).\n"
"- **What is open, exactly:** (NF) with an absolute c₀ (now the only statement between the line and (MF) at prime bases with\n"
"  s ≥ 2); (MFp); (F0); the pair count; composite bases and s = 1 at e = 1; from C4.13: the second family, (MC′), a bound uniform\n"
"  in t for columns in (B/t)ℤ. **(S2p) leaves the list: proved.**\n"
"- **Who checked what; slips.** The referee read `W3/C4-M11.md` whole, compared the seven dated notes (four subjects) in\n"
"  `W3/C4-M10.md` by diff, and read none of the author's files. Slips: the author looked at its run once before its written\n"
"  due time, which had been estimated much too long; the referee reports one non-failing mutant and no other slip; the auditor\n"
"  looked at its run 17 seconds after the start, and one copy failed on a quoting error and was redone.\n"
"\n")
t = get(E); i = t.index("## C4.13 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.14 inserted above C4.13", "times": 1})
PT = f" [{DAY}: (S2p) is proved, with b^s, Theorem S2 of C4.14; (MF) at prime bases rests on (NF) alone]"
rep(E, "to (NF) with some absolute c₀ and (S2p), both\n  open;", "to (NF) with some absolute c₀ and (S2p), both\n  open" + PT + ";")
rep(E, "(S2p) is needed only for |Y| ≤ c₀. **(MFp)**", "(S2p) is needed only for |Y| ≤ c₀" + PT + ". **(MFp)**")
rep(E, "- **What is open, exactly:** (MF); (NF) with an absolute c₀; (S2p); (MFp);", "- **What is open, exactly:** (MF); (NF) with an absolute c₀; (S2p)" + PT + "; (MFp);")
rep(E, "as in C4.12 ((MF); (NF) with an absolute c₀; (S2p); (MFp);", f"as in C4.12 ((MF); (NF) with an absolute c₀; (S2p) [{DAY}: proved, C4.14]; (MFp);")
rep(E, "The two-column count: about b^s at primes (1.05 to 1.33·b^s), but",
       f"The two-column count: about b^s at primes (1.05 to 1.33·b^s) [{DAY}: at prime bases now proved to be at most 30·b^s,\n  Theorem S2 of C4.14; it is still blind to |Y|], but")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.13;", "- **Separated families (C4.5–C4.14;")
rep(RM, "whole rectangles are open (the statements (MF) and (F0), composite bases, s = 1). No",
        "whole rectangles are open (the statements (MF) and (F0), composite bases, s = 1); at prime bases a\n"
        "  rectangle with two or more columns has at most 30·b^s prefixes (proved, C4.14), and the bound for rectangles meeting\n"
        "  several fibres there rests on one open statement, (NF). No")

OP = "PUBLIC/OPEN.md"
rep(OP, " At prime bases (MF) is reduced to two open\n"
        "    statements (C4.12): (NF) every triple of valid prefixes meeting two fibres has at most c₀ common columns, c₀ absolute\n"
        "    (false with c₀ = 4: a triple at b = 19 has five), and (S2p) every such rectangle meeting two fibres with |Y| ≥ 2 has\n"
        "    |X| ≤ C·b^(s+1/3).",
        " At prime bases with s ≥ 2, (MF) follows from (NF)\n"
        "    alone (C4.12, C4.14; a rectangle with two columns has at most 30·b^s prefixes, proved): (NF) every triple of valid\n"
        "    prefixes meeting two fibres has at most c₀ common columns, c₀ absolute (false with c₀ = 4: a triple at b = 19 has five).\n"
        "    Also open there: a bound for the common columns of a pair of prefixes (data: about √B).")
rep(OP, "`W3/C4-M9.md`, `W3/C4-M10.md`.)", "`W3/C4-M9.md`, `W3/C4-M10.md`, `W3/C4-M11.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

PP = "PUBLIC/publish.py"
C = ["W3/C4-M11.md", "W3/C4-M11-REFEREE.md", "W3/C4-M11-AUDIT.md", "W3/c4m11", "W3/c4m11-ref", "W3/c4m11-aud"]
rep(PP, '("W3/c4m10-ref", "W3/c4m10-ref"),', '("W3/c4m10-ref", "W3/c4m10-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.13", "F12S.22"', '"C4.13", "C4.14", "F12S.22"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "6 COPY entries (C4.14); ID C4.14", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.14 recorded (conjecture 4 at e = 1, prime bases: Theorem S2, two columns give at most 30·b^s prefixes; (S2p) proved; (MF) at prime bases, s ≥ 2, rests on (NF) alone; written, refereed once, Theorem S2 audited once, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 130):** C4.14 recorded (one report at e = 1, refereed once, Theorem S2 audited once: "
    "two columns give at most 30·b^s prefixes at prime bases; (S2p) proved; (MF) at prime bases, s ≥ 2, rests on (NF) alone; Proposition U only "
    "s + 4/3); pointers in C4.11, C4.12, C4.13; README, OPEN; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 130 done).** C4.14 recorded; dated pointers in C4.12 (3), C4.13 (1), C4.11 (1); README label\n"
    "  and clause, OPEN; 6 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25i.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r130_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
