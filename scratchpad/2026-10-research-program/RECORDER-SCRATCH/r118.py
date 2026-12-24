import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)
SR = f"[Second reading {DAY}, `W3/C4-QCE-REFEREE-2.md`:"
E = "EXPERIMENTS.md"
# heading
rep(E, "(ours; written; four reports by one author, each refereed once by one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4;",
       "(ours; written; four reports by one author, reports 1 and 2 refereed once, reports 3 and 4 twice, each time by a referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4;")
rep(E, "referee reports `W3/C4-Q-REFEREE.md`, `W3/C4-QS-REFEREE.md`, `W3/C4-QC-REFEREE.md`, `W3/C4-QE-REFEREE.md`; files `W3/c4q/`, `W3/c4qs/`, `W3/c4qc/`, `W3/c4qe/` and the four `-ref` folders)",
       "referee reports `W3/C4-Q-REFEREE.md`, `W3/C4-QS-REFEREE.md`, `W3/C4-QC-REFEREE.md`, `W3/C4-QE-REFEREE.md`; second referee of reports 3 and 4, 19:46–20:01 UTC, `W3/C4-QCE-REFEREE-2.md`; files `W3/c4q/`, `W3/c4qs/`, `W3/c4qc/`, `W3/c4qe/`, the four `-ref` folders and `W3/c4qce-ref2/`; amended 2026-12-24 with the second reading)")
# limits
rep(E, "  bound for the pinned statement. One author, one referee per report, no Lean.",
       "  bound for the pinned statement. One author; reports 1 and 2 refereed once, reports 3 and 4 twice (the second time slowly, by a\n"
       "  second referee with its own exhaustive programs and mutation tests, its verdicts written before it read the first referee's);\n"
       "  no Lean.")
# report 3
rep(E, "- **Report 3, `W3/C4-QC.md` (refereed; the referee's wording points in a director's note dated 19:29 UTC at the head of its State\n  section).**",
       "- **Report 3, `W3/C4-QC.md` (refereed twice; the referees' points in director's notes dated 19:29 and 20:02 UTC at the head of its\n  State section).**")
rep(E, "\"Lemma Z then fails\" reads \"Corollary GZ leaves only y = 0\");",
       f"\"Lemma Z then fails\" reads \"Corollary GZ leaves only y = 0\" {SR} true for P ≤ b^(1/3 − ε) and large s, not at\n"
       "  every finite b: \"Lemma Z needs P > b^(1/3)\" is false when e = 1, the threshold is b^(1/3 − e/(3s)); b = 33, P = 3, Q = 11:\n"
       "  y = 1331 and 2662 have zero windows]);")
rep(E, "  (\"only P pairs on a line\") is true (the referee's two-line proof).\n",
       "  (\"only P pairs on a line\") is true (the referee's two-line proof). **Second reading (2026-12-24, `W3/C4-QCE-REFEREE-2.md`): every\n"
       "  [P] statement confirmed, in sharper forms:** the undesigned levels exactly s − r = ⌈log_b(3(Mx(b − 1) + 2))⌉ − e (the O(1)\n"
       "  below 2.57); the cube list proved with the same depth r, by concavity of the cube root (the first referee's constant falls\n"
       "  slightly short; its conclusion is right); Lemma A with at most ⌈W/b^p⌉ + 1 values; Lemma L with −1/2 in place of −6\n"
       "  (exhaustive over every odd b ≤ 1001); Corollary L′'s \"b ≥ 94\" reflects only the constant (the exact counts meet the need at\n"
       "  every b prime to 6 in [5, 3001]). Correction: \"the joint design controls both lists on the same levels\" holds per list, not\n"
       "  jointly (r free digits against 2r prescribed values).\n")
# report 4
rep(E, "- **Report 4, `W3/C4-QE.md` (refereed; the referee's defects 1 to 4 in a director's note dated 19:29 UTC at the head of its State\n  section).**",
       "- **Report 4, `W3/C4-QE.md` (refereed twice; the referees' defects in director's notes dated 19:29 and 20:02 UTC at the head of its\n  State section).**")
rep(E, "**Lemma T0** (every rectangle on which Lemma S holds for all pairs lies in some separated family)",
       f"**Lemma T0** (every rectangle on which Lemma S holds for all pairs lies in some separated family {SR} read \"on which\n"
       "  the HYPOTHESES (S1)–(S3) of Lemma S hold for all pairs\"; with the conclusion of Lemma S in their place it is false: b = 14,\n"
       "  L = 3, s = 1, e = 1, X = {32}, Y = {7}])")
rep(E, "  but the window is controlled by other means, or a refutation of (A).",
       f"  but the window is controlled by other means, or a refutation of (A) {SR} and rectangles with the congruence of Lemma S\n"
       "  but without (S1), below].")
rep(E, "  G); its model counts are [J].\n",
       "  G); its model counts are [J]. **Second reading (2026-12-24, `W3/C4-QCE-REFEREE-2.md`): every [P] statement confirmed.**\n"
       "  Proposition T's factor 4 is enough, with no hidden O(1); its tests: the valuation inequality over every v ≤ 8, s ≤ 40\n"
       "  (56,946,440 points), every family at b ≤ 300 (1,711,135 exponent vectors; the largest |F_x|·|F_y|/b^(s + e/3) seen: 0.997);\n"
       "  the smallest counterexample to T0 without v_p(3) is b = 9, X = {3}, Y = {3}. **Correction of scope (its defect 3):** with\n"
       "  the congruence n³ ≡ y³ (mod b^(L+s)) of Lemma S's conclusion in place of (S1)–(S3), T0 is false (b = 14, X = {32}, Y = {7}).\n"
       "  The mechanism: a prime p ≡ 1 (mod 3) with p ∥ b and e = 1, where z² + 3zy + 3y² factors mod p and gains one valuation in\n"
       "  place of the condition of (S1). Every such pair found has a single suffix (exhaustive for b ≤ 26: only at b = 14 and b = 26);\n"
       "  the referee's [J] that such rectangles cost one factor p more is NOT proved. So Proposition T as proved covers the rectangles\n"
       "  that satisfy (S1)–(S3), and what would evade the conditional verdict has one more item: rectangles with the congruence but\n"
       "  without (S1).\n")
# who checked what
rep(E, "  parts; report 4, the model counts of §3 (labelling only) and the [J] claim that shortening a list costs a digit.\n",
       "  parts; report 4, the model counts of §3 (labelling only) and the [J] claim that shortening a list costs a digit. **The second\n"
       "  referee of reports 3 and 4** (19:46–20:01 UTC; its own transcription of the pinned text; verdicts written before it read the\n"
       "  first referee's): exhaustive tests of Lemma A (every node at every depth for b in [7, 40] with the pinned parameters, 867,318\n"
       "  nodes, and 540,230 nodes with virtual parameters), Lemma L (every odd b ≤ 1001, every ℓ and κ), Corollary L′ (every b prime\n"
       "  to 6 in [5, 3001]), T0 (every valuation profile at b in [7, 40], sets of at most two profiles), Proposition T (above) and the\n"
       "  bookkeeping (every b ≤ 10⁵; every split with b ≤ 3000); sampled only in the square and cube design test for large b^r. Its\n"
       "  mutation tests each fail as they must (Lemma A with +1, first at b = 12; Lemma L with −0, first at b = 9, ℓ = 8; T0 without\n"
       "  v_p(3), at b = 9; Proposition T without −2t/3, at b = 36 for the valuations and b = 72 for the product; the design depth\n"
       "  r + 1, first at b = 57). Not covered by it: Proposition E and its assumptions, (K), the model counts, the walks and searches,\n"
       "  a proof that Proposition T extends to the rectangles of its defect 3, the true digits in Corollary L′. Against the first\n"
       "  referee (its §5): agreement on every verdict of truth; the Proposition T numbers agree (0.120 of the bound in both); the first\n"
       "  referee's tests of Lemma A and T0 were random samples, and it ran no mutation tests.\n")

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  zero-window option do not help: the sum is fixed by Proposition T and e ≤ 1, so they only move the loss between the sides.\n  `W3/C4-QE.md` §§1–2.\n",
        "  zero-window option do not help: the sum is fixed by Proposition T and e ≤ 1, so they only move the loss between the sides.\n"
        "  Proposition T is proved for rectangles satisfying (S1)–(S3); rectangles with the congruence of Lemma S but without (S1) exist\n"
        "  (b = 14, X = {32}, Y = {7}; a single suffix in every case found), and it is not proved that they cannot beat the bound.\n"
        "  `W3/C4-QE.md` §§1–2, `W3/C4-QCE-REFEREE-2.md` §2.6.\n")
OP = "PUBLIC/OPEN.md"
rep(OP, "    [J], which only explicit digits forced by the divisibility, window control outside separated families or a refutation of\n    assumption (A) would evade.",
        "    [J], which only explicit digits forced by the divisibility, window control outside separated families, a refutation of\n"
        "    assumption (A), or rectangles with the congruence of Lemma S but without (S1) (primes p ≡ 1 mod 3 with p ∥ b, e = 1; not\n"
        "    proved either way) would evade.")
t = get(OP); new = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new != t; files[OP] = new

PP = "PUBLIC/publish.py"
rep(PP, '("W3/c4qe-ref", "W3/c4qe-ref"),',
        '("W3/c4qe-ref", "W3/c4qe-ref"), ("W3/C4-QCE-REFEREE-2.md", "W3/C4-QCE-REFEREE-2.md"), ("W3/c4qce-ref2", "W3/c4qce-ref2"),', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "two COPY entries (second referee of C4.5)", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.5 amended with the second referee of reports 3 and 4 (all [P] confirmed; Lemma T0 holds with the hypotheses of Lemma S, not its conclusion; Lemma Z threshold corrected for e = 1).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 118):** round 117 published (`ba4c0c7f`) and synced. C4.5 amended with the second "
    "referee's reading of reports 3 and 4 (every proved statement confirmed, sharper constants; Lemma T0 and Proposition T cover rectangles "
    "satisfying (S1)–(S3), and rectangles with the congruence but without (S1) are open; the Lemma Z threshold for e = 1); DEAD-ENDS and OPEN "
    "clauses; the report and its folder lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 118 done).** C4.5 amended (second reading of reports 3 and 4); DEAD-ENDS and OPEN clauses; README\n"
    "  unchanged; `W3/C4-QCE-REFEREE-2.md` and `W3/c4qce-ref2/` on COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-24p.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r118_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
