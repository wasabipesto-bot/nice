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
"## C4.20 Conjecture 4 at e = 1, composite bases: the two-column bound at every base (Theorem S2″); at bases with at most two distinct prime factors a large prefix set forces all columns into one class modulo a large M (Corollary I″, by a lemma on two complete multipartite graphs); for 4 ≤ b ≤ 10⁸ with at most two distinct prime factors and every block length s with b^s ≥ 8.9·10²¹·b^(19/3), every rectangle with at least two columns satisfies |X||Y| ≤ 1000·b^(s+1/3) (Theorem M″); in particular at every pinned base 172 ≤ b ≤ 10⁸ with e = 1 and at most two distinct prime factors (ours; written; one author, one referee with its own programs, one independent audit: PROVED AFTER REPAIR, the repairs inside the text, the theorem unchanged; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-26; author 01:20–02:00 UTC with one interim and dated notes at 02:21 UTC; referee and auditor from 02:07 UTC, the audit finished 02:18 UTC; `W3/C4-M17.md`, files `W3/c4m17/`; referee `W3/C4-M17-REFEREE.md`, files `W3/c4m17-ref/`; audit `W3/C4-M17-AUDIT.md`, files `W3/c4m17-aud/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions; nothing about it follows, and the conditional verdict of C4.5\n"
"  stays conditional. e = 1 only. At most two distinct prime factors. b ≤ 10⁸: above it only a constant K_b that grows like\n"
"  b^(1/6) is proved, and it passes 1000 at about b = 1.86·10⁸; the restriction comes from the method's top range (one pair of\n"
"  columns allows |X| of order √b·B in S2″), it is not a statement about rectangles [J]. Only block lengths above the threshold\n"
"  (s₀(b) = ⌈19/3 + 50.535/ln b⌉, 43 at b = 4, 35 at 6, 17 at 121), which is far above every enumerable set, so **Theorem M″ is\n"
"  tested on no data** and rests on the proofs alone. b = 2 and b = 3 are primes and belong to C4.19: the report's summaries\n"
"  had dropped \"b ≥ 4\" and so included b = 2, where nothing is proved for s = 80 to 84 (the audit's gap A2, repaired by a dated\n"
"  note; b = 3 also goes through, the author's note and the auditor). **Three or more distinct prime factors: NOT covered, and\n"
"  one class modulo one large M is not forced there**, combinatorially and in real closed rectangles at (30, 2) (columns 4, 548,\n"
"  629, with prefix sets of size 2); only a weaker statement is proved (a subset of |Y|^(1/ω) columns in one class), too weak for\n"
"  the chain. Of the pinned bases with e = 1 up to 3000: 756 composite with at most two prime factors, 700 covered by proof\n"
"  (exactly those from 172 on), 705 by a scan of the exact conditions (also 153, 155, 162, 164, 166, [C] only), 51 not covered\n"
"  (all ≤ 152); 626 with three or more prime factors, not covered. Corollary I″ has no instance in reach of any test (its\n"
"  hypothesis never holds at an enumerable set); its combinatorial core (a pair attaining both least valuations) is what was\n"
"  tested. Refereed once, audited once. Not in Lean.\n"
"- **Where it comes from.** The referee of C4.19 named composite bases as the next target and gave the multiplicative form of\n"
"  Lemma G; the director proposed the graph lemma for two prime factors; the author carried the chain of C4.17 to C4.19 to\n"
"  composite bases.\n"
"- **The statements** (`W3/C4-M17.md` with its dated notes; setting e = 1, B = b^s, N_x = (b − 1)B, (W\\*) rectangles X × Y,\n"
"  gcd_b(n) := Π_{p|b} p^(v_p(n)), θ_b := 3 if 3 | b and 1 otherwise, γ\\*_b := (√2 if 2 | b)·Π_{p|b}(1 + p^(−1/2))).\n"
"  **Theorem S2″** (proved, both readers, with the true q): at every base b ≥ 2 and s ≥ 2, every (W\\*) rectangle with two columns\n"
"  y < y′ has |X| ≤ 3.085·γ\\*_b·N_x/√q + C_b″·√(bB) + 6.169·b, with **q = bB/gcd(3δ, bB)** and C_b″ = 24.36·√g_b·b/(b − 1) (g_b = 2 for\n"
"  b even, 1 otherwise); γ\\*_b ≤ 3.8082 and C_b″ ≤ 45.94 for composite b ≥ 4 with at most two prime factors. **Proposition I″**\n"
"  (proved after repair): if |X| ≥ m₀″ := 2(C_b″√(bB) + 6.169b), then for every two columns θ_b·gcd_b(δ) ≥ gcd(3δ, bB) ≥\n"
"  G := bB/(6.17·γ\\*_b·(b − 1)·L)², L := B/|X|. **The graph lemma** (proved): two complete multipartite graphs on one vertex set,\n"
"  each with at least two parts, share an edge. **Corollary I″** (proved as stated): if b has at most two distinct prime factors,\n"
"  |X| ≥ m₀″ and |Y| ≥ 2, all columns of Y lie in one class modulo M := Π_{p|b} p^(m_p) (m_p the least valuation over pairs),\n"
"  M ≥ B/(b·c″_b·L²) with c″_b := θ_b·(6.17·γ\\*_b·(b − 1)/b)² ≤ 1657; M divides a power of b and is less than B, and need not\n"
"  divide B (no later step needs it to). **Corollary PC″:** Corollary PC′ of C4.18 with any modulus 2 ≤ M ≤ B. **Theorem L″**\n"
"  (proved): at most two prime factors, |Y| ≥ 2, |X| ≥ T₀″ := max{m₀″, (4c″_b²b³B³/3)^(1/4)} give |Y| ≤ 2 + 27.1·b^(1/3)·B/|X|.\n"
"  **Theorem MR″:** Theorem MR of C4.18 with b, c″_b, m₀″ and M. **Theorem M″** (proved as stated): let 4 ≤ b ≤ 10⁸ have at most\n"
"  two distinct prime factors, K = 1000 and B = b^s ≥ 36.95¹⁴·b^(19/3) (36.95¹⁴ ≤ 8.9·10²¹); then every (W\\*) rectangle at e = 1\n"
"  with |Y| ≥ 2 has |X||Y| ≤ 1000·b^(s+1/3), any fibres (the top range gives 904.6·b^(s+1/3) at b = 10⁸). **The pinned bases:**\n"
"  the inequality holds from b = 168 on, but 168 = 2³·3·7 has three prime factors; the clause is \"every pinned base\n"
"  172 ≤ b ≤ 10⁸ with e = 1 and at most two distinct prime factors\". **Three prime factors** (proved): the covering lemma (if\n"
"  every pair of an n-set is related in one of ω equivalence relations with largest classes t_i, then n ≤ t₁⋯t_ω) and\n"
"  Corollary I‴ (a subset of at least |Y|^(1/ω) columns in one class modulo some p^k ≥ (G/θ_b)^(1/ω)); at b = 30 four columns\n"
"  coloured by the three perfect matchings of K₄ have large pairwise common factors and no common modulus.\n"
"- **The repairs** (all inside the text, by the author's dated notes; no theorem changed). The identity gcd(3δ, bB) =\n"
"  θ_b·gcd_b(δ) of the first version (\"no cap ever binds\") is false at every base with two or more prime factors (b = 6, s = 2,\n"
"  δ = 16: the true q is 9, the printed 4.5); the referee and the auditor each found it; only \"≤\" holds, it was used only in\n"
"  the safe direction, the author's test used the true q, and a cap binds at up to 9.7 % of the column pairs the referee\n"
"  tested. The range b ≥ 4 is restored in the summaries (A2). The pinned clause carries b ≤ 10⁸ (A4) and starts at 172. Theorem\n"
"  L″'s \"≥ 14\" is 13.9, enough (≥ 10 is needed). The list of pinned bases with three prime factors is corrected (30, 70, 78, 110\n"
"  have e = 0; the list begins 42, 66, 84, 102; the count 626 stands). The remark that b ≤ 10⁸ \"cannot be replaced by a condition\n"
"  in s\" is relabelled as a remark on the method [J]. γ\\*₁₀ is 3.4939, not 3.4936 (unused).\n"
"- **[computed], three hands.** The author (`t17.c`, true q): Theorem S2″ at every column pair of 21 sets (ω = 2, prime powers,\n"
"  and ω = 3 at s = 1), 563,553 pairs, 0 failures, largest ratio 0.0181 at (21, 2) (the t = 3 family of C4.13); the core of the\n"
"  graph lemma on every closed rectangle of 13 sets with ω ≤ 2, 29.0 million rectangles, 0 exceptions. The referee (`s2b.c`,\n"
"  `ycore.c`, `ex30.c`, `thr.c`): Theorem S2″ at 1,312,696 column pairs in 17 runs (arc counts and window classes), 0 failures\n"
"  with the true q and with the printed q, largest ratio 0.117; the core of Corollary I″ at all 3,360,713 closed column sets of\n"
"  seven sets in both readings (capped and uncapped), 0 failures; the (30, 2) example from the definition (two classes, |X| = 2);\n"
"  the scan and the pinned list equal to the author's; the pinned inequality at every b with e = 1 from 168 to 2·10⁶. The auditor\n"
"  (`aud.c`, `scan.py`): Theorem S2″ at every column pair of 16 sets with both q, 0 failures, worst ratio 0.01807 at (21, 2); the\n"
"  core on about 2.8 million closed rectangles of six sets with ω ≤ 2, 0 exceptions; at ω = 3, exceptions at (30, 1) and (42, 1)\n"
"  as the author found; the (30, 2) example confirmed; the scan to 3000 equal to the author's. The tests of S2″ and of the core\n"
"  are exhaustive over their sets. **Mutants:** no failing mutant of the main-term coefficient C_a or of C_b alone (the other\n"
"  terms kept) is in reach; the cruder main term N_x/(2√q) alone fails at 5 or 6 small sets (author, auditor) and on arc counts\n"
"  at (15, 2) and (9, 2) (referee), so the counts reach the order of the main term. At ω = 3 the core fails in real closed\n"
"  rectangles at every set tried (for example (30, 2): ratio 32, columns 4, 548, 629, |X| = 2), only with |X| ≤ 8, far below m₀″;\n"
"  whether it survives at |X| ≥ m₀″ is open [J].\n"
"- **What it means inside the line** (the referee's §5). At e = 1 the size bound (M) with C = 1000, for every (W\\*) rectangle\n"
"  with |Y| ≥ 2 and any fibres, now holds at every pinned prime base from 193 (C4.19) and at every pinned base 172 ≤ b ≤ 10⁸ with\n"
"  at most two distinct prime factors (C4.20). Missing: three or more prime factors (626 of the 1,382 composite pinned bases\n"
"  with e = 1 up to 3000, a growing share beyond); the bases with at most two prime factors below 172 and the nine primes below\n"
"  193; composite bases above 10⁸ with constant 1000, \"an infinite gap\", so along the composite pinned bases with at most two\n"
"  prime factors the statement is not uniform as b grows, which is the form C4.5's verdict needs. The referee: \"Nothing about\n"
"  conjecture 4 itself follows: no file of the line derives a statement about conjecture 4 from (M); C4.5's verdict is\n"
"  conditional on two [J] assumptions and concerns one route to a conditional refutation.\"\n"
"- **Opinions of the referee, labelled** (its §6): first a two-column bound |X| ≤ C·b^(1/3)·B at composite bases, which would\n"
"  remove b ≤ 10⁸ and make the family uniform in b (the obstacle: pairs with gcd(3δ, bB) near 3B, the t = 3 family); then an\n"
"  inverse statement at three prime factors. Not proved.\n"
"- **What is open, exactly:** bases with three or more distinct prime factors; composite bases above 10⁸ with constant 1000;\n"
"  block lengths below the thresholds (every enumerable set; the 51 pinned composite bases up to 152 with at most two prime\n"
"  factors and the nine pinned primes below 193); one-column classes; the least constant; conjecture 4 itself.\n"
"- **Who checked what; slips.** The referee read the report whole in its first state, the reused proofs and one line of the\n"
"  author's test, and did not look for the audit. The auditor worked its own attempt at the two key steps before opening the\n"
"  report, wrote its verdicts before any computation and before it opened the referee's interim report (the director's\n"
"  reading of the logs: verdicts at 02:12:26 UTC, the referee's report opened at 02:17:07 UTC), and read two of the author's\n"
"  files last. Slips: the author looked at a run twice before its due time and had draft constants rounded the unsafe way,\n"
"  corrected by its own bc check before the report; the referee looked at a run early once and read the clock while waiting;\n"
"  the auditor wrote its own attempt into the report only afterwards, reran one test (a shell slip) and corrected one estimate\n"
"  (K_b = 1000 at 1.6·10⁸ in a draft); the director's brief quoted the claim with b ≥ 2. Nothing runs.\n"
"\n")
t = get(E); i = t.index("## C4.19 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.20 inserted above C4.19", "times": 1})
PTR = f"[{DAY}: composite bases with at most two distinct prime factors up to 10⁸ are covered for long blocks in C4.20; three or more prime factors stay open]"
rep(E, "Prime bases only: at composite bases nothing of this is proved (Theorem S2′'s step 4 and Proposition I′ need a\n  prime power; most pinned bases are composite).",
       f"Prime bases only: at composite bases nothing of this is proved (Theorem S2′'s step 4 and Proposition I′ need a\n  prime power; most pinned bases are composite) {PTR}.")
rep(E, "- **What is open, exactly:** the size bound at composite bases with e = 1 (the two-column bound there; the inverse statement\n  there);",
       f"- **What is open, exactly:** the size bound at composite bases with e = 1 (the two-column bound there; the inverse statement\n  there) {PTR};")
rep(E, "(MFp); (F0); composite bases and s = 1), and",
       f"(MFp); (F0); composite bases [{DAY}: for long blocks at bases with at most two distinct prime factors up to 10⁸, see C4.20] and s = 1), and")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.19;", "- **Separated families (C4.5–C4.20;")
rep(RM, "base (C4.19; at the program's parameters, every prime base with e = 1 from 193 on; the threshold lies far above every\n"
        "  enumerable set, so it is tested on no data); below the threshold and at composite bases it is not proved, and the conjecture\n"
        "  is open. No",
        "base (C4.19; at the program's parameters, every prime base with e = 1 from 193 on), and likewise at bases up to 10⁸ with at\n"
        "  most two distinct prime factors (C4.20; at the program's parameters, every such base with e = 1 from 172 on); the thresholds\n"
        "  lie far above every enumerable set, so this is tested on no data, and bases with three or more prime factors, short blocks\n"
        "  and the conjecture itself are open. No")

OP = "PUBLIC/OPEN.md"
rep(OP, "Composite bases with at most two prime factors are under check\n   here; nothing of that is recorded.",
        "It also stands, for long\n   blocks, at bases up to 10⁸ with at most two distinct prime factors (C4.20).")
rep(OP, "from 193 on). What is left is composite bases at e = 1 (there the two-column bound and an inverse statement are missing)\n"
        "    and, at prime bases, the block lengths below the threshold (every enumerable set among them), where the rectangles below\n"
        "    T₀ in which every triple of prefixes and every triple of columns has a confinement count above the target remain.",
        "from 193 on) and at bases up to 10⁸ with at most two distinct prime factors (C4.20; every such pinned base with e = 1 from 172\n"
        "    on). What is left is bases with three or more distinct prime factors (one class modulo a large modulus is not forced there),\n"
        "    composite bases above 10⁸ (only a constant growing like b^(1/6) is proved), and the block lengths below the thresholds (every\n"
        "    enumerable set among them; at the pinned parameters the 51 composite bases up to 152 with at most two prime factors and the\n"
        "    nine prime bases below 193), where the rectangles below T₀ in which every triple of prefixes and every triple of columns has\n"
        "    a confinement count above the target remain.")
rep(OP, "every (W\\*) rectangle with at least two columns has |X||Y| ≤ 1000·p^(s+1/3) (C4.19).\n  *Wanted:*",
        "every (W\\*) rectangle with at least two columns has |X||Y| ≤ 1000·p^(s+1/3) (C4.19); the same holds at\n"
        "  bases up to 10⁸ with at most two distinct prime factors (C4.20). At three prime factors one class is not forced in real closed\n"
        "  rectangles at (30, 2) (C4.20).\n  *Wanted:*")
rep(OP, "bound holds, and the least K (at composite bases any constant is at least 0.46027, C4.13).",
        "bound holds, and the least K (at composite bases any constant is at least 0.46027, C4.13). The composite counterpart: the 51\n"
        "  pinned composite bases up to 152 with at most two prime factors, and b above 10⁸ (C4.20).")
rep(OP, "`W3/C4-M15.md`, `W3/C4-M16.md`.)", "`W3/C4-M15.md`, `W3/C4-M16.md`, `W3/C4-M17.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "- [C] **(NF) with a small absolute constant as the route to (MF) at prime bases (C4.15).**",
    "- [C] **One class modulo a large modulus at bases with three or more prime factors (C4.20).** At two prime factors a large\n"
    "  prefix set puts all columns in one class (Corollary I″); with three, pairwise large common factors with a power of b do not\n"
    "  give a common modulus: combinatorially (four columns coloured by the three perfect matchings of K₄, b = 30) and in real\n"
    "  closed rectangles (b = 30, s = 2: columns 4, 548, 629, each difference divisible by a large power of a different prime), with\n"
    "  small prefix sets only; only |Y|^(1/ω) columns in one class are forced, too weak for the chain. `W3/C4-M17.md` §4.\n"
    "- [C] **(NF) with a small absolute constant as the route to (MF) at prime bases (C4.15).**")

PP = "PUBLIC/publish.py"
C = ["W3/C4-M17.md", "W3/C4-M17-REFEREE.md", "W3/C4-M17-AUDIT.md", "W3/c4m17", "W3/c4m17-ref", "W3/c4m17-aud"]
rep(PP, '("W3/c4m16-aud", "W3/c4m16-aud"),', '("W3/c4m16-aud", "W3/c4m16-aud"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.18", "C4.19", "F12S.23"', '"C4.18", "C4.19", "C4.20", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "6 COPY entries (C4.20); ID C4.20", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.20 recorded (conjecture 4 at e = 1, composite bases: Theorem S2″ at every base; Corollary I″ at bases with at most two prime factors; Theorem M″, |X||Y| ≤ 1000·b^(s+1/3) for rectangles with at least two columns at 4 ≤ b ≤ 10⁸ with at most two prime factors and b^s ≥ 8.9·10²¹·b^(19/3), every such pinned base from 172 on, tested on no data; three or more prime factors not covered; written, refereed once, audited once (proved after repair, theorem unchanged), not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 137):** C4.20 recorded (one report at e = 1, composite bases, refereed once and audited once, proved after repair with the theorem unchanged: "
    "Theorem S2″, Corollary I″, Theorem M″ for at most two prime factors up to 10⁸ and long blocks, tested on no data; three prime factors not covered); pointers in C4.19 and C4.13; README, OPEN, DEAD-ENDS; "
    "its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 137 done).** C4.20 recorded; two dated pointers in C4.19, one in C4.13; README clause,\n"
    "  OPEN (block item 2, 2(g), P16, P17), DEAD-ENDS (one item); 6 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-26b.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r137_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
