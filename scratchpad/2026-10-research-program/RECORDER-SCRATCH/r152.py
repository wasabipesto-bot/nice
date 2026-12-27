import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-27"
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
"## Z12.14 The 2-adic frequencies at b = 2ℓ: the open lemma of Z12.13 is a worst-case statement about the base-2ℓ digits of c·ℓ^f (no averaged form is weaker); the best bounds read are logarithmic against a need of order b/ln b, so the route through the package's rows is blocked, not refuted; restricting the count to odd n leaves exactly a mixed diagonal (Lemma N11.1) and the same kind of statement there (ours; written; refereed once, the referee with its own programs; repaired; nothing about existence) (2026-12-27; author 02:50–02:55 UTC, referee 02:59–03:07 UTC, repairs 03:10 UTC; `Z12/N11-ODD-FAMILY.md`, files `Z12/n11/`; referee `Z12/N11-REFEREE.md`, files `Z12/n11-ref/`)\n"
"\n"
"- **Limits first.** Nothing about existence is proved or refuted. \"Blocked\" is a judgement of author and referee: there is no\n"
"  proof that the digit statement is false or unprovable. No Lean. Computations: complete sums at 2-adic levels K ≤ 8\n"
"  exhaustively, K = 10 and 12 by samples; the conditional law at w = 3, 4 and f ≤ 8; witnesses up to F = 20. Literature: two\n"
"  preprints read by the referee (arXiv 1704.00432; arXiv 2511.15850 v2); Stewart's and Senge and Straus's papers themselves not\n"
"  read. The boundary errors of the pairing are proved in outline only (constants not written). The main term, the local factor\n"
"  at 2 and the four sites of Z12.12 under the restriction to odd n are judgement only. CommonSparse itself (Z12.13) is neither\n"
"  proved nor shown false.\n"
"- **The lemma is a worst-case statement** [P, both]: the sum in the open lemma has at most b⁶H³ non-negative terms against a\n"
"  bound H^(−25), so it is equivalent, up to that factor, to a pointwise bound at every 2-adic small frequency; at frequency\n"
"  A·c/2^f it is a statement about every odd c; an L² bound over c is equivalent to the worst c up to the factor 2^f ≤ H. The\n"
"  sentences of Z12.13's report that the averaged form is the one to attack and should go by an L² bound are marked withdrawn there.\n"
"- **The digit statement and what is known.** In digit form, for every odd c < 2^f (a < f), the number c·ℓ^f must have of order\n"
"  b/ln b base-2ℓ digits away from any common value. With a direct pairing in place of the rows the need is an L¹ bound of about\n"
"  e^(−508b)·b^(−8) (read in the Lean text by the referee: the budget of `tier_bottom`, the mass `billAL`): the same kind of\n"
"  statement. A run argument (Liouville) gives only b^(−O(log f)) [P]. The best results read are of order log f: Stewart's\n"
"  theorem as stated in arXiv 1704.00432 (for pure powers, more than (log n)/(2 log log n) nonzero digits), and arXiv 2511.15850\n"
"  v2, Theorem 3 (elementary: if a ∣ b and N is divisible by a^n but not by b, the base-b digit sum of N exceeds C·log n; with\n"
"  a = ℓ, b = 2ℓ it applies to every c·ℓ^f, c odd). No linear-count result was found.\n"
"- **Odd n: Lemma N11.1** [P, both; C]: for K ≥ 4 and integers u, v not both even, the sum over odd n mod 2^K of\n"
"  e((u n² + v n³)/2^K) vanishes unless u is odd and v₂(v) = 1 (square at level f, cube at level f − 1); computed for every\n"
"  primitive pair at K ≤ 8 (and samples at 10, 12); on the diagonal the modulus is 2^(−(K−3)/2)·2^(K−1).\n"
"- **Witnesses** [P, C]: the witness of Z12.13 averages to 0 over odd n; the mixed witness e(−(n² + 2n³)/2^F) has average of\n"
"  modulus exactly 2^(−(F−3)/2) over odd n; so `BridgeInput` is false on the odd family too, and `SparseEstimate` with one\n"
"  exceptional mask (the referee's repair: the odd family may have two bands, and one mask at the shorter band's position kills\n"
"  that band).\n"
"- **What the pairing needs.** Given the outer digits, pure 2-adic pairs and off-diagonal mixed pairs sum to 0 over a period\n"
"  (the conditional law, proved by the referee; boundary errors in outline); only pairs with the square's level equal to the\n"
"  cube's level plus 1 survive; there the response is a full class fraction for f ≤ w + 1 and has size 2^(−(f−w−1)/2) for\n"
"  f ≥ w + 1, so the need is confined to levels a < f ≤ f* ≈ w + 2620b. No restriction of n to a class mod 2^j (it would need\n"
"  j ≥ f* + w), or to n coprime to b, removes the diagonal. **Open: Statement D** (the referee's weighted form): for large\n"
"  b ∈ F₂, every inner window, every β and masks equal to one phased character off at most ρb positions, the sum over diagonal\n"
"  pairs (r₁ at level f ≥ a + 1, r₂ at level f − 1, both small frequencies) of |Ŵ₂(r₁)|·|Ŵ₃(r₂)|·min(1, 2^(−(f−w−1)/2)) is at\n"
"  most e^(−108b)/2; for the worst masks it is the worst-case digit statement again.\n"
"- **Origin and checks.** The three leads (the lemma is pointwise; the run bound; odd n) came from the research coordinator;\n"
"  the author confirmed two and refuted the third at one exact place (the mixed diagonal). The referee re-derived every item with\n"
"  its own programs and found four errors: E1 the literature paragraph (wrong attribution, Senge and Straus is 1973, and a\n"
"  logarithmic bound for every c·ℓ^f exists); E2 the claim on `SparseEstimate` on the odd family needed the band repair; E3 the\n"
"  right-hand side of Statement D was garbled; E4 the value of f* (w + 2620b). All four accepted and repaired by the author, with\n"
"  the exact diagonal response taken over; Z12.13's report edited as the referee asked.\n"
"- **Slips.** None by the author; the referee made two instantaneous edits without the run wrapper and converted two fetched\n"
"  preprints to text under a 30-second limit, above the 20-second cap of its brief (each about a second).\n"
"\n")
t = get(E); i = t.index("## Z12.13 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.14 at the top", "times": 1})
PT = f" [{DAY}: the open lemma is a worst-case digit statement; the route is blocked, not refuted: Z12.14]"
rep(E, "the conditional statement is re-based on it (ours;", "the conditional statement is re-based on it" + PT + " (ours;")
rep(E, "**Open, exactly: Lemma\n  S_avg**:", "**Open, exactly: Lemma\n  S_avg**" + PT + ":")

PP = "PUBLIC/publish.py"
N11R = ["check.py", "cond_3_5.out", "cond_4_5.out", "cond_4_6.out", "condiag_3_8.out", "condiag_4_8.out", "lemma_3_7.out", "lemma_8_8.out", "sample_10.out", "sample_12.out", "witness_20.out"]
t = get(PP); a = t.index('    ("Z12/N9-SPARSE-COMPARISON.md"'); e = t.index("\n", t.index("kill_6_4.out", a)) + 1
ent = ", ".join(f'("Z12/n11-ref/{n}", "Z12/n11-ref/{n}")' for n in N11R)
files[PP] = t[:e] + ("    # Z12.14 (the report, its referee's report, the author's folder, the referee's programs and outputs by name; not BRIEF-N11*.md; nothing of N12)\n"
    '    ("Z12/N11-ODD-FAMILY.md", "Z12/N11-ODD-FAMILY.md"), ("Z12/N11-REFEREE.md", "Z12/N11-REFEREE.md"), ("Z12/n11", "Z12/n11"),\n'
    f"    {ent},\n") + t[e:]
rep(PP, '"Z12.12", "Z12.13", "F12S.23"', '"Z12.12", "Z12.13", "Z12.14", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "Under check: nothing. In work here: nothing.", "Under check: nothing. In work here: item 3(d) of the high-value list in section 2 (bases whose prime-power components are all large): a census on paper, under check, nothing recorded.")
rep(OP, "is recorded as Z12.9 to Z12.13.", "is recorded as Z12.9 to Z12.14.")
t = get(OP); a = t.index("Targets, in order: (a) **the\n   common-character sparse comparison at b = 2ℓ**"); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("Targets, in order: (a) **the\n"
    "   common-character sparse comparison at b = 2ℓ**: directly at the consumer's budget e^(−100b) (any e^(−c₁b) with c₁ > ln 3\n"
    "   serves), open and not shown false. The route through the package's rows needs the open lemma of Z12.13, which (up to a\n"
    "   factor b⁶H³) is a worst-case statement at every 2-adic small frequency; no averaged form is weaker. The best known results\n"
    "   give order log f (Stewart for pure powers; arXiv 2511.15850, Theorem 3, for all multiples of ℓ^f), so that route is\n"
    "   blocked, not refuted; restricting to odd n leaves the same statement on the mixed diagonal (Z12.14). The digit statement is\n"
    "   a target of its own, since a proof of it would reopen the route: for every odd c < 2^f, a < f ≤ f* = O(b), c·ℓ^f has of\n"
    "   order b/ln b base-2ℓ digits away from any common value; (b) **a machine check\n"
    "   of the reduction**: the generalised proof compiled with the family replaced by these bases and the four sites as hypotheses,\n"
    "   with the consumers of the sparse step among the restated steps (it would also settle the one gap of the census); then the\n"
    "   paper replacements in Lean; (c) the parts read by nobody (the outside paper's §15 beyond line 1380, `SceneAG.lower/.upper/.cross`,\n"
    "   `choose_cut`); the per-step form of the transfer stays open and is not needed; (d) bases all of whose prime-power components\n"
    "   exceed e^(3·10^9), which the obstruction does not touch and nothing else has examined (in work here).\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 3 targets", "new": "rewritten", "times": 1})
rep(OP, "comparison, Z12.13 (the proof's own form is false there);", "comparison, Z12.13 (the proof's own form is false there; the route through the package's rows is blocked by a worst-case digit statement, Z12.14);")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); a = t.index("- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9 to Z12.13).**"); s = "`Z12/N9-SPARSE-COMPARISON.md`, `Z12/N9-REFEREE.md`.\n"; z = t.index(s, a) + len(s)
files[DE] = t[:a] + (
"- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9 to Z12.14).** The package's sparse bridge needs one\n"
"  frequency set that is near every small frequency (for `restore_coeff`) and satisfies the large sieve's off-diagonal Gram bound at\n"
"  digit position ℓ (for `sample_l1`); at every even base that is not a power of 2, and every base with a small prime-power\n"
"  component, no such set exists under the bridge's own parameter relations (Propositions N6.2, N6.2′: the Gram entry of a forced\n"
"  pair is ≥ 2N/π > H²). The low-to-high transfer's two uniform lemmas (`low_pair_bound`, `low_grid_mixing`) are false at b = 2ℓ in\n"
"  the whole range the step needs (one explicit wave, Z12.10), so the route through them is closed; the step they serve is replaced\n"
"  on paper by a weighted bound (Z12.11), and the per-step statement stays open. Further dead ends: (1) proving the sparse\n"
"  comparison at b = 2ℓ as the package states it: it is false there (Z12.13: masks with a different 2-adic phase at each position\n"
"  give a quadratic Gauss sum of size 2^(−(G+1)/2) that the coprime spectrum cannot contain), also on the family of odd n (a mixed\n"
"  witness e(−(n² + 2n³)/2^F), Z12.14) [P]; (2) the route by decay of the middle word's coefficient at 2-adic frequencies: false\n"
"  even for the consumer's class (one exceptional position with mask (−1)^d gives coefficient 1 at frequency 1/2, Z12.13) [P];\n"
"  (3) an averaged form of the open lemma of Z12.13: it is no weaker than the worst case (Z12.14) [P]; (4) restricting the count to\n"
"  odd n, to a class mod 2^j, or to n coprime to b: none removes the 2-adic estimate, a mixed diagonal survives (Z12.14) [P];\n"
"  (5) the route through the package's rows: blocked by a worst-case digit statement (of order b/ln b base-2ℓ digits of every\n"
"  c·ℓ^f away from a common value) where only logarithmic bounds were found (Z12.14; blocked, not refuted) [J]. Everything else on\n"
"  the path has a replacement on paper or needs none (Z12.12). What would reopen it: the common-character form of the sparse\n"
"  comparison, or the digit statement ([`OPEN.md`](OPEN.md), high-value item 3).\n"
"  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`, `Z12/N8-LOW-TRANSFER.md`,\n"
"  `Z12/N8-REFEREE.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`, `Z12/N9-SPARSE-COMPARISON.md`, `Z12/N9-REFEREE.md`,\n"
"  `Z12/N11-ODD-FAMILY.md`, `Z12/N11-REFEREE.md`.\n") + t[z:]
LOG.append({"file": DE, "line": t[:a].count("\n") + 1, "old": "§3b item", "new": "rewritten", "times": 1})

RM = "PUBLIC/README.md"
rep(RM, "a weaker form that the proof's consumer needs: Z12.11 to Z12.13).", "a weaker form that the proof's consumer needs: Z12.11 to Z12.13; the one route found to that statement is blocked by a worst-case digit statement: Z12.14).")
RS = "PUBLIC/RESULTS.md"
rep(RS, "with the hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`)", "with the hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`; the one route found to it blocked by a worst-case digit statement: `Z12/N11-ODD-FAMILY.md`)")
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.14 recorded (ours; written; refereed once, repaired): the open lemma of Z12.13 is a worst-case digit statement on c·ℓ^f, only logarithmic bounds known, route blocked not refuted; odd n leaves a mixed diagonal (Lemma N11.1); nothing about existence).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 152):** Z12.14 recorded (N11: the open lemma is a worst-case digit statement, route blocked; odd n leaves a mixed diagonal); pointers in Z12.13 (two); OPEN (1(e), item 3, P13), DEAD-ENDS §3b, README, RESULTS current; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 152 done).** Z12.14 recorded; pointers Z12.13; OPEN (1(e) with item 3(d) in work, item 3,\n"
    "  P13), DEAD-ENDS §3b rewritten, README, RESULTS; COPY Z12.14 (two reports, n11, eleven n11-ref files by name); nothing of N12;\n"
    "  log `RECORDER-SCRATCH/clerk-2026-12-27d.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r152_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
