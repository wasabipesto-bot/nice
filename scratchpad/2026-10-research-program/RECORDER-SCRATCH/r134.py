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
"## C4.17 Conjecture 4 at e = 1, prime bases: every rectangle whose prefix set is large (|X| ≥ T₀, of order p^(3/4)·B^(3/4)) satisfies |X||Y| ≤ 82·b^(s+1/3), whatever the fibres (Theorem L, from an inverse form of Theorem S2 and Lemma X3); three prefixes in progression share at most 24 columns at every base; the exact profile of two-fibre rectangles at small sets (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 20:33:47–20:46:29 and 21:23:35–21:26:08 UTC; referee 20:50:02–20:56:45 and 21:26:31–21:28:12 UTC; `W3/C4-M14.md`, files `W3/c4m14/`; referee `W3/C4-M14-REFEREE.md`, files `W3/c4m14-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. (MF) is not proved: Theorem L covers only |X| ≥ T₀, and T₀ is\n"
"  large, so the statement has content only for long blocks. **Theorem L is tested on no exact data: no enumerable set reaches\n"
"  T₀.** Where it can first have an instance (T₀ ≤ min(N_x, 30B)): the least s is 20, 13, 7, 6 at p = 2, 3, 5, 7, 4 at p = 11 to 17,\n"
"  and 3 from p = 19 on (to p = 101, the table's end); T₀ ≤ B needs s at least 20, 16, 11, 9 at p = 2, 3, 5, 7, 8 at p = 11 to 17, 7\n"
"  at p = 19 to 43, 6 at p = 47 to 101 (the referee's table). It rests on Theorem S2's second form (C4.14: refereed and audited),\n"
"  Lemma X3 (C4.16: refereed) and a pigeonhole. Below T₀ nothing new is proved: the best general exponent stays s + 4/3\n"
"  (Proposition U). The residue structure of X behind the inverse form is not proved [J]. The profile is computed at small sets\n"
"  only (s = 2 for p = 7 to 37; s = 3 for p = 5, 7, 11; s = 4 for p = 5, 7; s = 5 for p = 5) and proves nothing about large\n"
"  parameters. Nothing at composite bases beyond Propositions A1, A2, A3, which hold at every base. The fourth question of the\n"
"  brief was not attempted. Refereed once, not audited. Not in Lean.\n"
"- **Where it comes from.** The director asked for the mirror of the referee's progression bound, for the profile, and for an\n"
"  inverse form of Theorem S2 with the target |Y| ≤ C·(B/|X|)·b^(1/3); the author proved the target in the range of large X.\n"
"- **The statements** (`W3/C4-M14.md` §1, §3), each with the referee's verdict. **Proposition A1** (proved; every base, every s):\n"
"  three prefixes x, x + h, x + 2h with b/4 ≤ h² ≤ 4b, t = h²/b, have at most (⌊6t + (4 − 6t)/B⌋ + 1)·⌈4/(3t)⌉ ≤ 24 common columns\n"
"  (≤ 24 for t ∈ [4/3, 4], ≤ 16 for t ∈ [2/3, 4/3), ≤ 12 for t ∈ [4/9, 2/3), ≤ 24 for t ∈ [1/4, 4/9)); with Theorem S2, at prime\n"
"  bases and s ≥ 2, |X||Y| ≤ 720·b^s whenever X contains such a progression (the director's 144 was right but loose).\n"
"  **Proposition A2** (proved; prefix side, any gaps): |Y′| ≤ 4P + 3ΠP/b + (1 + 2P/B)(1 + 4b/(3Π)); for A ≥ 1, a triple of X with\n"
"  Π ≥ b^(2/3)/A, P ≤ A·b^(1/3), ΠP ≤ A·b^(4/3) gives, at a prime base with s ≥ 2, |X||Y| ≤ 30·((29/3)A + 2)·b^(s+1/3) (350·b^(s+1/3) at\n"
"  A = 1). **Proposition A3** (proved; column side): |X′| ≤ 4(b − 1)P′ + 3Π′P′/B + (1 + 2P′/B)(1 + 4bB/(3Π′)); it gives (MF) only for\n"
"  |Y| ≤ C·b^(s−2/3), since Lemma X3 never goes below 8(b − 1). **Proposition I** (proved): if a (W\\*) rectangle at e = 1 with two\n"
"  columns y < y′ has |X| ≥ (π²/2)·A₀, A₀ = N_x/K + 2√(N_x(9 + 6 ln(pB))) (the two error terms of Theorem S2's second form, K = ⌊B/2⌋),\n"
"  then |X| ≤ √2·π²·γ_p·N_x/√q and p^(s−1−v_p(δ)) ≤ c_p·(B/|X|)², with c_p = 2π⁴γ_p²((p − 1)/p)² ≤ 284 for p ≠ 3 and c₃ = 646.3.\n"
"  **Corollary I** (proved): under the same hypothesis all columns of Y are congruent modulo p^μ with p^μ ≥ B/(p·c_p·L²),\n"
"  L = B/|X|, so |Y| ≤ p·c_p·L². **Theorem L** (proved), as stated: at a prime base with s ≥ 2, any (W\\*) rectangle at e = 1, any\n"
"  fibres, with |X| ≥ T₀ := max{(π²/2)·A₀, (4c_p²·p³·B³/3)^(1/4)} has |Y| ≤ 2 + 22·p^(1/3)·B/|X|, hence |X||Y| ≤ (60 + 22·p^(1/3))·b^s ≤\n"
"  82·b^(s+1/3); by the author's dated note after the referee (checked by it), ⌈2w′⌉ = 1 in step (3), so the constant is 17.3\n"
"  (reached at p = 3) and |X||Y| ≤ 77.3·b^(s+1/3). The second part of T₀ is 15.0 to 18.1·p^(3/4)B^(3/4) for p ≠ 3 and\n"
"  27.3·p^(3/4)B^(3/4) at p = 3. The pinned parameters, in the corrected sentence: Theorem L covers every rectangle with |X| ≥ T₀\n"
"  at the pinned parameters for the pinned prime bases with e = 1 from b = 73 on (61, 67, 71 have e = 0; the first draft's\n"
"  \"b ≥ 60\" is superseded); in the weaker sense of an instance, b = 43 and 53 already qualify. The second form of Theorem S2 on\n"
"  which this rests (with q = pB/gcd(3δ, pB) and the constants used here) is stated and proved in `W3/C4-M11.md` §2 for every\n"
"  prime, every s ≥ 2 and every δ ≥ 1; the referee reread that section whole for this job.\n"
"- **[computed], the profile** (the author's `prof14.c`, exact: every closed rectangle enumerated; m(r) the largest |X| with\n"
"  |Y| ≥ r and X meeting at least two fibres, m₁(r) the same over all X), 15 sets. Two-fibre m(2) at s = 2 for p = 7, 11, 13, 17,\n"
"  19, 23, 29, 31, 37: 6, 5, 5, 5, 5, 7, 6, 12, 9; at (5, 3), (7, 3), (11, 3): 4, 5, 8; at (5, 4), (7, 4): 4, 6; at (5, 5): 6. In every set\n"
"  m(3) ≤ 4 and m(r) ≤ 3 for r ≥ 4; m(6) = 3 at (31, 2) and (37, 2) (at 31 the record triple of C4.15 with its 8 columns) and 2 in\n"
"  every other set. One fibre allowed, m₁(2): 15, 18, 27, 12, 24, 33, 30, 62, 70; 13, 35, 78; 26, 83; 100. The largest\n"
"  m(r)·r/(B·b^(1/3)) over all sets is 0.256 at (7, 2), reached by a pair of prefixes; in the six last sets at most 0.028. The\n"
"  maximum of m(r)·r is always reached by a pair of prefixes with many common columns; one fibre allows larger X. m(2)/b^(1/3)\n"
"  lies between 1.9 and 3.8 at s = 2 with no monotone trend; the data do not decide whether m(2) grows (the author's sentence,\n"
"  [C]; the referee: right). The referee's own independent profile agrees with the author's at (7, 2), (11, 2), (13, 2), (17, 2),\n"
"  (5, 3), (7, 3), (5, 4) in every m(r), m₁(r), the last r and the largest ratio; the other eight sets are the author's alone; the\n"
"  author's count of closed rectangles is exactly one higher than the referee's at every common set (unexplained; the referee's\n"
"  guess: the top node is counted), which does not touch m(r). The author's brute-force cross-check at six tiny sets was accepted\n"
"  by the referee as reported, not rerun.\n"
"- **[computed], the other tests.** The referee: Theorem S2's second form at every column pair of 11 prime sets, 0 failures, the\n"
"  largest class/bound 0.0202 at (7, 2) (the bound is at least 49 times the true classes at these sizes), no class reaching\n"
"  Proposition I's hypothesis, the mutant |X| ≤ N_x/(2√q) failing in 7 of 11 sets; Proposition A1, 0 failures, the largest true\n"
"  value 1 against 24, no failing mutant in reach (both say so); Proposition A2, 0 failures, largest true/bound 0.0955, the mutant\n"
"  failing in 9 of 11 sets (the author's: 11 of 12). A one-fibre family at p = 2 (x ≡ x₀ mod 32, columns jB/4), checked at s = 6\n"
"  to 12 (four equal windows on all of X, |Y(X)| = 4), meets |X| ≥ T₀ only from s = 40, where Y(X) cannot be computed: a check of\n"
"  the family, not of Theorem L.\n"
"- **What the profile suggests** [J]: at these sizes the two-fibre problem is the pair count, not large X. The referee's opinion:\n"
"  \"a two-fibre rectangle with |Y| ≥ 2 has |X| ≤ C·b^(1/3)\" is not contradicted by anything at prime bases and still looks right\n"
"  with C near 4 (m(2) = 12 at p = 31 is 3.8·b^(1/3), a single jump); it is not proved, and the next primes ≡ 1 (mod 3) are where it\n"
"  would first fail.\n"
"- **What is left at prime bases:** rectangles with C·b^(1/3) < |X| < T₀ that have no good triple on either side (C4.16's\n"
"  residue). The referee's opinions, labelled as opinions: a pair count in y of the form C·(√(pB/d) + √(B ln B)) is the right form\n"
"  but needs stationary phase, which the line's tools lack, and would leave the middle range up to T₀; triples with a larger step\n"
"  improve T₀'s constant, not the exponent 3/4.\n"
"- **What is open, exactly:** (MF) at prime bases for |X| < T₀ outside the class of Corollary Y3\\*; the residue structure in the\n"
"  inverse form; and the open list of C4.16 otherwise.\n"
"- **Who checked what; slips.** The referee read the report whole in its first state and the new parts of its final state,\n"
"  `W3/C4-M11.md` §2 whole, and the audit of C4.14 in part; it read none of the author's files. Slips: the author's first text\n"
"  said m(r) = 2 for r ≥ 6 in every set (false at (31, 2), (37, 2); corrected), a shell-quoting slip on ivory dropped two file names\n"
"  (restored) and made the shell try to run three output paths (refused; nothing ran), and idle driver shells stood on the M4\n"
"  beside its two programs; the referee's draft script had a wait loop, replaced before the start.\n"
"\n")
t = get(E); i = t.index("## C4.16 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.17 inserted above C4.16", "times": 1})
rep(E, "- **What is open, exactly:** (MF) at prime bases outside the class of Corollary Y3\\*;",
       f"- **What is open, exactly:** (MF) at prime bases outside the class of Corollary Y3\\* [{DAY}: also proved for every rectangle with\n  |X| ≥ T₀, see C4.17];")
rep(E, "K = ⌊B/2⌋, and there is no hypothesis on fibres.\"",
       f"K = ⌊B/2⌋, and there is no hypothesis on fibres.\" [{DAY}: the second form is used in C4.17 for an inverse statement and Theorem L.]")

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.16;", "- **Separated families (C4.5–C4.17;")
rep(RM, "Second differences of the window give identities and\n"
        "  confinement lemmas at every base, and for prime-base rectangles whose prefixes contain a tight cluster the bound of the\n"
        "  wanted shape is proved; in general the exponent s + 4/3 stands, and a bound trading prefixes against columns is still what\n"
        "  is missing (C4.16). No",
        "At prime bases the bound of the wanted shape is now proved for\n"
        "  rectangles whose prefixes contain a tight cluster (C4.16) and for every rectangle with a large prefix set (C4.17; this has\n"
        "  content only for long blocks and is tested on no data); between the two, the exponent s + 4/3 stands. No")

OP = "PUBLIC/OPEN.md"
rep(OP, "it is proved only when the prefixes contain a tight cluster (C4.16), and what is left there is the\n"
        "    rectangles in which every triple of prefixes and every triple of columns has a confinement count above the target.",
        "it is proved only when the prefixes contain a tight cluster (C4.16) or the prefix set is large (|X| at least a\n"
        "    threshold T₀ of order p^(3/4)·b^(3s/4), C4.17), and what is left there is the rectangles below T₀ in which every triple of\n"
        "    prefixes and every triple of columns has a confinement count above the target.")
rep(OP, "`W3/C4-M12.md`, `W3/C4-M13.md`.)", "`W3/C4-M12.md`, `W3/C4-M13.md`, `W3/C4-M14.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

PP = "PUBLIC/publish.py"
C = ["W3/C4-M14.md", "W3/C4-M14-REFEREE.md", "W3/c4m14", "W3/c4m14-ref"]
rep(PP, '("W3/c4m13-ref", "W3/c4m13-ref"),', '("W3/c4m13-ref", "W3/c4m13-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.15", "C4.16", "F12S.23"', '"C4.15", "C4.16", "C4.17", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "4 COPY entries (C4.17); ID C4.17", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.17 recorded (conjecture 4 at e = 1, prime bases: Theorem L, the wanted bound for |X| ≥ T₀, long blocks only, tested on no data; Propositions A1–A3, I; the exact two-fibre profile at small sets; written, refereed once, not audited, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 134):** C4.17 recorded (one report at e = 1, refereed once: Propositions A1–A3, I, "
    "Corollary I, Theorem L for |X| ≥ T₀, tested on no data; the exact two-fibre profile at 15 small sets); pointers in C4.16 and C4.14; README, OPEN; "
    "its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 134 done).** C4.17 recorded; dated pointers in C4.16 and C4.14; README clause, OPEN; 4 COPY\n"
    "  entries; log `RECORDER-SCRATCH/clerk-2026-12-25m.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r134_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
