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

E = "EXPERIMENTS.md"
ENTRY = (
"## C4.5 Conjecture 4: separated families, on which the cube window depends on the suffix alone and the join test is single-entry conditions plus one disjointness of digit sets; an implication from a sampling statement to \"conjecture 4 as pinned fails under the Orthogonal Vectors conjecture\"; a trade-off that rules that sampling statement out on every separated family UNDER TWO MODELLING ASSUMPTIONS; the exact largest all-pass rectangles at b = 17 to 32 (ours; written; four reports by one author, each refereed once by one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; the statement (Q) stays open; not in Lean) (2026-12-24, author 18:05–19:24 UTC, referee from 18:50 UTC, repairs confirmed 19:22–19:30 UTC; `W3/C4-Q.md`, `W3/C4-QS.md`, `W3/C4-QC.md`, `W3/C4-QE.md`; referee reports `W3/C4-Q-REFEREE.md`, `W3/C4-QS-REFEREE.md`, `W3/C4-QC-REFEREE.md`, `W3/C4-QE-REFEREE.md`; files `W3/c4q/`, `W3/c4qs/`, `W3/c4qc/`, `W3/c4qe/` and the four `-ref` folders)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. Proposition E is unproved by anyone and, under the two modelling\n"
"  assumptions of the fourth report (both [J]), does not hold on any separated family. Nothing here gives an algorithm or a lower\n"
"  bound for the pinned statement. One author, one referee per report, no Lean. The referee's first line on the second report:\n"
"  \"The implication of Theorem I is proved (after two small repairs below). It does NOT refute conjecture 4\".\n"
"- **Report 1, `W3/C4-Q.md` (refereed; repaired; repairs confirmed).** Proved as stated (the referee's table): **Lemma S** (if\n"
"  b^e | x³, b^(s+e) | 3x²y and b^(2s+e) | 3xy², then n³ ≡ y³ (mod b^(L+s)) and the window of (x, y) is the window of (0, y)); the\n"
"  family conditions imply (S1)–(S3) WITH the factor 3 of 3x²y, 3xy² kept (the referee's defect 1: at p = 3 it gives one unit of\n"
"  slack); **Theorem P** (on F_x × F_y every condition of `JoinPasses` becomes a condition on one entry, except the disjointness of\n"
"  D(x) and S(y) = E(y) ∪ window(y)) and Corollary P′; **Proposition F** (explicit families for every b = P·Q with gcd(P, Q) = 1; the\n"
"  sizes count VALID entries, not live ones; the bound e^(Θ(b ln b)) for b = 3Q is asymptotic, as b → ∞ along b = 3Q, 9 ∤ b; b alone\n"
"  fixes s, e, L); **Proposition PP** (prime-power bases have no separated family with live entries); the single-entry statement\n"
"  (Q_S), its equivalence with (Q) inside one separated family, and \"(Q_S) gives a yes to (Q)\".\n"
"- **[computed], report 1.** Largest all-pass rectangles of complete lists: max min(|X|, |Y|) = 2, 2, 3, 5, 5, 7, 5, 5, 6, 6 at\n"
"  b = 17, 18, 20, 22, 24, 25, 28, 29, 30, 32; exhaustive at every base except 32, where 6 is a lower bound (run cut); the referee\n"
"  reproduced b = 17, 18, 20 exactly with its own program. The extremes come from shrinking the forced sets, not from control of the\n"
"  window. The frontiers agree with the independent-window model at every base up to 30 (not run at 32). Inside one separated family\n"
"  each at b = 30, 33, 34, 38, exhaustively: at most 2 × 1. From measured single-entry rates the predicted sides are 2^(−13) to\n"
"  2^(−25) at b = 57–300; [J] extrapolated, the families give large rectangles only from about b ≈ 3,000 on (a judgement; the\n"
"  referee checked its labelling only).\n"
"- **The referee's reading of the record (report 1, §5): C4.4 is NOT contradicted.** Its §6.1 is untouched (the model does not\n"
"  describe separated families, which §6.1 itself allows for); §5.3 is true as written; §8's sentence on equidistribution is true as\n"
"  an implication; Proposition Q is correct and its rate hypothesis is not met by encodings inside separated families; one sentence\n"
"  of §6.2 needs \"with the window left to chance\".\n"
"- **Report 2, `W3/C4-QS.md` (refereed; repaired; repairs confirmed).** **Proposition E** stated in full as a HYPOTHESIS (an\n"
"  encoding of Orthogonal Vectors into one separated family, with markers): a constant κ ≥ 1 and ε(d) → 0 such that for every\n"
"  d ≥ 2 there are, computable in d^κ operations, a base 5d − 3 ≤ b ≤ κd, moduli (Mx, My) satisfying the family conditions,\n"
"  residues, digits a₁, …, a_d and digit sets Z_D, Z_S, and randomized procedures PRE and SUF whose outputs satisfy (P1)–(P3) and\n"
"  (S1)–(S3), each succeeding with probability at least 2^(−ε(d)·d) on every input. **Theorem I** (proved after the referee's\n"
"  repairs: error 1/2 → 1/3 and a rational δ′): Proposition E and the pinned `conj4` together contradict the Orthogonal Vectors\n"
"  conjecture; the referee checked the quantifiers, the valid inputs, pass ⇔ orthogonal, the read-back, the cost cut and the\n"
"  simulation against the pinned text. Also proved: the variant E_det; the remark \"a sampler of success 2^(−o(b)) at b = O(d)\n"
"  suffices\" (the proviso b = O(d) is needed); remark (2) of Proposition E, repaired (b ≥ 5d − 3 for even d, b ≥ 5d + 2 for odd d);\n"
"  **Proposition G** (family G: P^(2s+e)·Q^e | x and Q^s | y); **Lemma Z and Corollary GZ** (if y³ < b^L the window is s zeros; for\n"
"  b^(1/3) < P < b^(1/2) family G has e^(Θ(b ln b)) suffixes with zero window); **Lemma R2** (a prefix whose D(x) begins with a given\n"
"  square string, in poly(b) operations; repaired hypothesis: every prime of Mx divides b). Where it stops: the statements (C) (prefix\n"
"  side, the cube list) and (E) (suffix side, the forced carries); the referee: precise enough to attack after fixing quantifiers;\n"
"  (C) at 2^(−o(b)) is implausible under the random-digit model (which gives 2^(−Θ(b))), (E) plausible.\n"
"- **Report 3, `W3/C4-QC.md` (refereed; the referee's wording points in a director's note dated 19:29 UTC at the head of its State\n"
"  section).** Proved: the bookkeeping (s ∈ [(b − 6)/10, (b + 3)/10], fixed by b; d ≤ (b + 3)/5; in family G the top-down design\n"
"  leaves (2s + e)·log_b P + O(1) levels undesigned, o(b) exactly when log_b P → 0 and Θ(b/ln b) for bounded P; the cube list is\n"
"  asserted there and true by the same estimate; \"Lemma Z then fails\" reads \"Corollary GZ leaves only y = 0\"); **Lemma A** (over\n"
"  all children of a node the newly final entry takes at most ⌊W/b^p⌋ + 2 consecutive values); **Lemma L** (the idealised line\n"
"  count; the referee: exhaustive over every κ and ℓ at 17 odd bases up to 101); **Corollary L′** as a statement about the\n"
"  IDEALISED one-step law only: its hypothesis is never met by the true digits (in 1,493 sampled nodes 3σ − 2τ was never constant\n"
"  over the children). [computed], not covered by the referee: random walks reach full depth in 6–35 % of walks at b = 101, 1–24 % at\n"
"  151, 0–7 % at 199; depth-first search with disjoint zones of 40 % each finds full prefixes at b = 100 and 200 (divisibility and\n"
"  markers ignored); [J] with the carry windows inside the free zone the worst case reaches only depth about 0.04·b < s. The missing\n"
"  carry-resolution statement (K) is \"not yet precise enough to attack\" (the referee: it needs a quantifier on b, the Mx-grid with\n"
"  the residue and the interval, a bound for the look-ahead, and the mechanism separated from the conclusion). The suffix sentence\n"
"  (\"only P pairs on a line\") is true (the referee's two-line proof).\n"
"- **Report 4, `W3/C4-QE.md` (refereed; the referee's defects 1 to 4 in a director's note dated 19:29 UTC at the head of its State\n"
"  section).** Proved: the exact parameters (s and e fixed by b, e ≤ 1; a prefix has exactly s + e digits, a suffix AT MOST s, the\n"
"  referee's defect 1); **Lemma T0** (every rectangle on which Lemma S holds for all pairs lies in some separated family) in the form\n"
"  WITH v_p(3), for X, Y of nonzero entries inside the valid ranges, and false without v_p(3) (b = 30: X = {10449, 12393},\n"
"  Y = {20000}); **Proposition T** (α + γ ≥ (s + 2e/3)·v − 2t/3 at every prime, t = v_p(3); hence Mx·My ≥ b^(s + 2e/3)·3^(−2/3)\n"
"  and |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s + e/3) unless one side has at most one entry: the family conditions remove about s + 2e/3 of the\n"
"  2s + e free digits, whatever the family; the referee's enumeration over every b in [7, 400]: 0 failures). **The conditional\n"
"  verdict, under TWO assumptions, both [J]:** (A), in the referee's precise form \"for every sampler of cost poly(b) on F_x (resp.\n"
"  F_y), Pr[output good] ≤ b^O(1)·ρ^(2s − 2f_x − O(1)) (resp. ρ^(2s − 2f_y − O(1)))\" (its design half fits Lemmas A, B1 and R2, none\n"
"  of which proves it; its probability half is pure model), and |D(x₀)| ≥ 2s − O(1) (the referee's defect 3: the first report's\n"
"  extremal rectangles use short D(x), so this assumption does real work). Under both: about 4s entries must be good, at most\n"
"  2s + O(1) can be designed, the two sampler densities multiply to at most 0.81^(2s − O(1)), and one of them is 2^(−Θ(b)), against\n"
"  the 2^(−o(b)) that Theorem I needs; more primes, prime powers and the zero-window option do not change the sum. What would evade\n"
"  it (the report): digits forced explicitly by the divisibility itself (none known), an encoding on rectangles where Lemma S fails\n"
"  but the window is controlled by other means, or a refutation of (A). (Q) itself is untouched: the restated (Q_S), with\n"
"  Mx = P^(2s+e)·Q^e and My = Q^s, is \"a\" sufficient statement for (Q), not equivalent to the first report's (Q_S) (it fixes family\n"
"  G); its model counts are [J].\n"
"- **Who checked what.** One referee for all four reports, with its own transcription of the pinned definitions and no code of the\n"
"  author's. Not covered: report 1, §2 beyond b = 17, 18, 20, the window sweeps and model rows, §5's rates and extrapolation (labelling\n"
"  only), the §6 leads; report 2, the author's [computed] runs and §5; report 3, the walks and searches, the slope remarks, the [J]\n"
"  parts; report 4, the model counts of §3 (labelling only) and the [J] claim that shortening a list costs a digit.\n"
"- **Leads of the director that were wrong.** The first brief's premise that an equidistribution theorem would answer (Q) with no\n"
"  (it cannot be used where the window digits are constant along x, as on separated families); and the joint design of the top\n"
"  digits of x² and x³ digit by digit, wrong in the places the third report lists (the count per node is not uniform over offsets;\n"
"  the slopes are 2m and 3m², not 2c² and 3c³; the leading digits tie the zones to the mantissa range; the claimed depth is below s;\n"
"  the sharper form holds only for the idealised law). The director's decision: no fifth leg; the line stops here.\n"
"\n")
t = get(E); i = t.index("## F12S.19 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.5 inserted above F12S.19", "times": 1})
rep(E, "  marker per coordinate, with the measured window rate as hypothesis); the scope count;",
       "  marker per coordinate, with the measured window rate as hypothesis) [Note 2026-12-24: see C4.5: on separated families the window\n"
       "  is not left to chance; Proposition Q is correct and does not apply there]; the scope count;")

RM = "PUBLIC/README.md"
rep(RM, "- **A judgement of the director:** the pinned statement asserts an algorithm.",
        "- **Separated families (C4.5; written, each report refereed once; neither a proof nor a refutation):** they exist for every base\n"
        "  with two coprime factors and reduce the join test to single-entry conditions plus one disjointness of digit sets. (Q) inside one\n"
        "  family is the single-entry statement (Q_S), open (the model predicts large rectangles only from about b ≈ 3,000 [J]). The route to\n"
        "  a conditional refutation: the implication is proved (Theorem I: Proposition E and the pinned statement contradict the Orthogonal\n"
        "  Vectors conjecture); its hypothesis is ruled out on separated families under two modelling assumptions [J].\n"
        "- **A judgement of the director:** the pinned statement asserts an algorithm.")

OP = "PUBLIC/OPEN.md"
rep(OP, "(`W3/C4-PROVE.md`, `W3/C4-REFUTE.md`.)\n- **(h) Conjecture 6",
        "(`W3/C4-PROVE.md`, `W3/C4-REFUTE.md`.)\n"
        "    On separated families (C4.5; written, each report refereed once) the join test is single-entry conditions plus one\n"
        "    disjointness, and (Q) inside one family is equivalent to (Q_S): many prefixes of one progression with D(x) duplicate-free\n"
        "    inside a digit set Z, many suffixes with E(y) duplicate-free, the window avoiding E(y), and E(y) ∪ window avoiding Z; open\n"
        "    (the model predicts large rectangles only from about b ≈ 3,000 [J]). Proposition E plus the pinned statement contradict the\n"
        "    Orthogonal Vectors conjecture (Theorem I); Proposition E is ruled out on separated families under two modelling assumptions\n"
        "    [J], which only explicit digits forced by the divisibility, window control outside separated families or a refutation of\n"
        "    assumption (A) would evade. The carry-resolution statement (K) of the prefix side is not yet a precise statement.\n"
        "    (`W3/C4-Q.md`, `W3/C4-QE.md`.)\n- **(h) Conjecture 6")
t = get(OP); new = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new != t; files[OP] = new

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  instead of listing, and smooth rectangles each stop at the window digits, at a factor e^(Θ(b)). `W3/C4-PROVE.md` §5.\n",
        "  instead of listing, and smooth rectangles each stop at the window digits, at a factor e^(Θ(b)). `W3/C4-PROVE.md` §5.\n"
        "- [P/J] **Proposition E on separated families (C4.5; nearest earlier item: C4.4 above).** In every separated family the family\n"
        "  conditions remove about s + 2e/3 of the 2s + e free digits (Proposition T, proved). Under two modelling assumptions [J]\n"
        "  (assumption (A) of `W3/C4-QE.md` and |D(x₀)| ≥ 2s − O(1)) about 4s entries must be good and at most 2s + O(1) can be designed,\n"
        "  so one of the two samplers has density 2^(−Θ(b)), against the 2^(−o(b)) that Theorem I needs. More primes, prime powers and the\n"
        "  zero-window option do not help: the sum is fixed by Proposition T and e ≤ 1, so they only move the loss between the sides.\n"
        "  `W3/C4-QE.md` §§1–2.\n"
        "- [P/J] **Designing the top digits of x² and x³ together, digit by digit (C4.5).** It works only for an idealised one-step law\n"
        "  (Lemma L, Corollary L′): the true slopes are not integers and carries make the new digits provisional; by Lemma A the newly final\n"
        "  entries over all children of a node take only a few consecutive values, so the count of good children is close to\n"
        "  all-or-nothing; with the carry windows inside the free zone the worst case reaches depth about 0.04·b against s ≈ b/10 [J].\n"
        "  `W3/C4-QC.md` §§2–3.\n")

PP = "PUBLIC/publish.py"
rep(PP, '"W3/BRIEF", "W3/C4-Q", "W3/c4q", "W3/tl2q-bp/TL-2Q-BP.before-repairs.md"',
        '"W3/BRIEF", "W3/c4q/C4-Q.before-repairs.md", "W3/c4qs/C4-QS.before-repairs.md", "W3/tl2q-bp/TL-2Q-BP.before-repairs.md"', log=False)
C4Q = ["W3/C4-Q.md", "W3/C4-Q-REFEREE.md", "W3/C4-QS.md", "W3/C4-QS-REFEREE.md", "W3/C4-QC.md", "W3/C4-QC-REFEREE.md", "W3/C4-QE.md", "W3/C4-QE-REFEREE.md",
       "W3/c4q", "W3/c4q-ref", "W3/c4qs", "W3/c4qs-ref", "W3/c4qc", "W3/c4qc-ref", "W3/c4qe", "W3/c4qe-ref"]
old = '    ("W3/C4-REFUTE.md", "W3/C4-REFUTE.md"),'
rep(PP, old, "    " + ", ".join(f'("{p}", "{p}")' for p in C4Q) + ",   # C4.5 (the two before-repairs copies excluded by name; briefs by W3/BRIEF)\n" + old, log=False)
rep(PP, '"F12S.19", "F12S.1",', '"F12S.19", "C4.5", "F12S.1",', log=False)
LOG.append({"file": PP, "line": 0, "old": "guard prefixes W3/C4-Q, W3/c4q", "new": "removed; 16 COPY entries; two before-repairs excluded by name; ID C4.5", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.5 recorded (conjecture 4, separated families; Theorem I an implication; Proposition E ruled out on separated families under two [J] assumptions; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 117):** round 116 published (`c43da207`) and synced. The conjecture-4 line C4Q recorded "
    "as C4.5 (four reports, each refereed once; separated families, Theorem I as an implication, Proposition E ruled out on separated families "
    "under two modelling assumptions [J]; conjecture 4 open in both directions); C4.4 note; README, OPEN, DEAD-ENDS; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 117 done).** C4.5 recorded; C4.4 note; README section of conjecture 4, OPEN, DEAD-ENDS; the C4Q\n"
    "  reports, referee reports and eight folders on explicit COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-24o.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r117_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
