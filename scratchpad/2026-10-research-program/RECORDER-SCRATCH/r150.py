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
"## Z12.13 At b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) the sparse comparison as the Lean existence proof states it (`BridgeInput`, `SparseEstimate`, with the generalised proof's spectrum) is FALSE: masks with a different 2-adic phase at each digit position turn the digit word into e(−n²/2^(G+2)), whose band average is a quadratic Gauss sum of size 2^(−(G+1)/2), which a model with denominators coprime to b cannot contain; so the conditional statement of Z12.12 is empty as written. The proof's one consumer needs only a weaker form (ONE common phased character off at most ρb positions: \"CommonSparse\"), which is open and not shown false; the conditional statement is re-based on it (ours; proved on paper; refereed once, the referee with its own derivation and computations; repaired; NOT compiled; NOTHING about the existence of nice numbers at b = 2ℓ is proved) (2026-12-27; referee 00:18–00:28 UTC, repairs 00:29 UTC; `Z12/N9-SPARSE-COMPARISON.md`, files `Z12/n9/`; referee `Z12/N9-REFEREE.md`, files `Z12/n9-ref/`)\n"
"\n"
"- **Limits first.** (i) One author and one referee; nothing compiled; no Lean. (ii) CommonSparse is OPEN: not proved; not shown\n"
"  false (the referee's attempt to break it failed: the best gap it found is about b^(−(G−t)/2) with t exceptional positions,\n"
"  computed exactly at b ≤ 14, G ≤ 4; the scaling to large b is a judgement). (iii) The corrected conditional statement needs\n"
"  three more consumers restated on paper for the common class (`near_bound`, `common_of_split`, `common_of_character`); author\n"
"  and referee both read them and find that the proofs go through unchanged, because every branch already has one character off\n"
"  its exceptional set; not compiled. (iv) The passage from a bridge statement with a common phase to CommonSparse (`sparse_band`,\n"
"  `two_bands`, `sparse_of_bridge` restated) is a judgement: their bodies were not read line by line; the part through\n"
"  `normalize_words`/`remove_phase` is proved by the referee. (v) Route R is a route, not a proof: its one open statement, Lemma\n"
"  S_avg, is not proved; its size H^(−25) is forced only for a proof that goes through the package's rows. (vi) Read by neither:\n"
"  the bodies of `Rows.summed`, `low_mass`, `choose_cut` (so the size of the inner guard against G is not checked), `restore`,\n"
"  `response_saves`, `compare_formula`. (vii) The small computations (b ≤ 22, small G and H) test the mechanism, not the true\n"
"  parameters. (viii) The witness is specific to bases with a small 2-part: the author's aside \"at every even b that is not a\n"
"  power of 2\" was wrong for bases with a large power of 2 (the referee's E2; outside this family).\n"
"- **Proposition N9.1 (the refutation)** [P, both]: over F₂, `BridgeInput p ρ` and `SparseEstimate p ρ` are false for every p with\n"
"  C₀ > 0, 0 < η ≤ 1/20, and every ρ ≥ 0. Witness: f_i(d) = e(−d·b^i/2^F), F = G + 2, at every position, no exceptional position;\n"
"  g = 1. The product of the digit masks is e(−n²/2^F); the middle character has frequency ℓ^G/4 mod 1, at distance ≥ 1/(4q) from\n"
"  every frequency of odd denominator q, so the projection is below H^(−70); the band is an interval inside classes mod b − 1,\n"
"  b − 1 odd, so the average is a complete Gauss sum of modulus 2^(−(F−1)/2); with G ≤ 0.03(b + 3) and |band| ≥ |A_b|/b, the gap is\n"
"  far above e^(−101b).\n"
"- **Why the compiled theorems are not contradicted** (the referee's A(iii)): at b = 2^s the 2-adic factor sits in the exact low\n"
"  guard unless F > sG, and then the gap is at most √2·b^(−G/2), below the budget for large b; at an odd prime power the frequency\n"
"  is in the spectrum. Only at v₂(b) small does the gap cost 2^(−G/2).\n"
"- **Proposition N9.2 (what the consumer takes)** [L, P]: the only reader of the sparse estimate on the path is `near_bound`\n"
"  (through `common_of_character`, `common_of_split`); it passes masks equal to one common phased character off an exceptional set\n"
"  of at most ρb positions; total weight 3^b. **CommonSparse(p)** (the referee's form): there are ρ > 0 and N such that for every\n"
"  b ∈ F₂ with b ≥ N, every phased character χ, every set T of at most ρb positions and every f bounded by 1 with f i = χ off T,\n"
"  the functional of the word product is at most e^(−100b) in modulus (the variant with e^(−c₁b), c₁ > ln 3, also suffices). The\n"
"  witness of N9.1 is not in this class: it needs G + 1 > ρb exceptional positions.\n"
"- **The corrected conditional statement** (the referee's section F): IF CommonSparse(p) holds over F₂ for every p with\n"
"  C₀ = 100000001 and 0 < η ≤ 1/20 (or all small η) THEN there is a B (at least 2^120000, not effective) such that every b ∈ F₂ with\n"
"  b ≥ B has a nice number: on paper, given Z12.9 to Z12.11 at their levels and the three consumers restated. The rest of the chain\n"
"  of Z12.12 is untouched: the far and many-small estimates, the kernel, the main evaluation and the spectrum do not read the\n"
"  sparse estimate or per-position phases.\n"
"- **A lead refuted** [P, both]: the second route named in Z12.9 (treat frequencies near r/q with 2^(a+1) ∣ q as minor arcs, by\n"
"  decay of the MIDDLE word's coefficient) is impossible even in the consumer's class: one exceptional position with mask (−1)^d\n"
"  gives coefficient 1 at frequency 1/2. What survives is a bound for the full inner word.\n"
"- **Route R.** Spectrum, kernel and main evaluation unchanged; Lemma N9.3 (small frequencies whose denominator has 2-adic valuation\n"
"  at most a restore with the coprime spectrum); Lemma N9.4 (at the others the projected coefficient is at most 2H^(−38)·|Low·High|,\n"
"  the constant as corrected by the referee's E1); Lemma N9.5 (a pairing bound for the actual coefficient). **Open, exactly: Lemma\n"
"  S_avg**: for a common phase off at most ρb positions, the L¹ sum over the 2-adic small frequencies of the inner digit word's\n"
"  Fourier coefficient is at most H^(−25); in digit form, ℓ^f·c has many large base-b digits for odd c < 2^f. In the report's\n"
"  table (§3.4) the referee raised R2 to proved for `normalize_words`/`remove_phase` and corrected R5's constant.\n"
"- **Checks.** The referee's five verdicts: N9.1, N9.2 and the refuted lead confirmed; N9.3 to N9.5 confirmed after the repair given\n"
"  (E1); route R, S_avg and the table confirmed as an open programme. Its errors E1 (the constant of N9.4) and E2 (the aside on\n"
"  bases with a large 2-part), repaired; neither touches the refutation or N9.2. Its own computation of both sides for the witness:\n"
"  gap = 2^(−(F−1)/2) at b = 6, 10, 14, 22; no gap at b = 8, 9, 13, 25 in the compiled ranges. Its attempts to break CommonSparse\n"
"  (exceptional positions with independent phases: gap about b^(−(G−t)/2)) and the worst case of S_avg (constant digits over at\n"
"  most log_b H positions, inside S_avg's allowance) both failed.\n"
"- **Slips.** The author made two instantaneous edits of its own files without the run wrapper, the referee one; the referee's first\n"
"  run failed at once on a missing module and was rewritten (its message, which holds an absolute path, is not published).\n"
"\n")
t = get(E); i = t.index("## Z12.12 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.13 at the top", "times": 1})
B12 = f" [{DAY}: `BridgeInput` over these bases is false, Z12.13; the statement is re-based there on a weaker hypothesis; the census, the table and the high-digit result are not affected]"
rep(E, "IF the sparse comparison holds at these bases THEN", "IF the sparse comparison holds at these bases" + B12 + " THEN")
rep(E, "- **The conditional statement** (the referee's \"May say\", with the author's §4 as repaired).",
       "- **The conditional statement**" + B12 + " (the referee's \"May say\", with the author's §4 as repaired).")
rep(E, "1 open (the sparse bridge: needs\n  a new argument, Z12.9; not shown false)",
       "1 open (the sparse bridge: needs\n  a new argument, Z12.9; not shown false" + B12 + ")")
B9 = f" [{DAY}: shown false, Z12.13; the second route refuted there as stated]"
rep(E, "the statement the bridge feeds (`BridgeInput`) is NOT shown false,", "the statement the bridge feeds (`BridgeInput`) is NOT shown false" + B9 + ",")
rep(E, "argument that tolerates clustered off-diagonal pairs or treats the frequencies", "argument" + B9 + " that tolerates clustered off-diagonal pairs or treats the frequencies")
rep(E, "sparse comparison is the one open statement on the path].", f"sparse comparison is the one open statement on the path] [{DAY}: in its weaker common-character form, Z12.13].")

PP = "PUBLIC/publish.py"
NAMES = ["toy.py", "toyA1.out", "toyA2.out", "toyA3.out", "kill.py", "kill_10_3.out", "kill_10_4.out", "kill_14_3.out", "kill_6_4.out"]
t = get(PP); a = t.index('("Z12/N10-ASSEMBLY.md"'); a2 = t.index('("Z12/n10-ref/closure2-names.out"', a); e = t.index("\n", a2) + 1
ent = ", ".join(f'("Z12/n9-ref/{n}", "Z12/n9-ref/{n}")' for n in NAMES)
files[PP] = t[:e] + ("    # Z12.13 (the report, its referee's report, the author's folder, the referee's programs and outputs by name; not toyA.out, a failed run's message; not BRIEF-N9*.md)\n"
    '    ("Z12/N9-SPARSE-COMPARISON.md", "Z12/N9-SPARSE-COMPARISON.md"), ("Z12/N9-REFEREE.md", "Z12/N9-REFEREE.md"), ("Z12/n9", "Z12/n9"),\n'
    f"    {ent},\n") + t[e:]
rep(PP, '"Z12.11", "Z12.12", "F12S.23"', '"Z12.11", "Z12.12", "Z12.13", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "is recorded as Z12.9, Z12.10, Z12.11 and Z12.12.", "is recorded as Z12.9 to Z12.13.")
t = get(OP); a = t.index("At b = 2ℓ (ℓ ≢ 3 mod 5) the same proof\n   uses \"b is a power of one prime\" at four places;"); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("At b = 2ℓ (ℓ ≢ 3 mod 5) the same proof\n"
    "   uses \"b is a power of one prime\" at four places; three have replacements on paper (Z12.9 to Z12.11) and the high-digit side\n"
    "   needs none (Z12.12). The fourth, the proof's sparse comparison, is false there as the proof states it (Z12.13), but the\n"
    "   proof's consumer needs only a weaker form: the same comparison for ONE common phased character off at most ρb positions\n"
    "   (written out in Z12.13), which is open and not shown false. So on paper existence at these bases follows from that one\n"
    "   statement (Z12.12 with the hypothesis of Z12.13; nothing about existence is proved). Targets, in order: (a) **the\n"
    "   common-character sparse comparison at b = 2ℓ**: directly at the consumer's budget e^(−100b) (any e^(−c₁b) with c₁ > ln 3\n"
    "   serves), or through the package's rows by the one open lemma of Z12.13 (an L¹ bound over the 2-adic small frequencies for\n"
    "   the inner digit word's coefficient; in digit form, many large base-b digits of ℓ^f·c for odd c < 2^f); (b) **a machine check\n"
    "   of the reduction**: the generalised proof compiled with the family replaced by these bases and the four sites as hypotheses,\n"
    "   with the consumers of the sparse step among the restated steps (it would also settle the one gap of the census); then the\n"
    "   paper replacements in Lean; (c) the parts read by nobody (the outside paper's §15 beyond line 1380, `SceneAG.lower/.upper/.cross`,\n"
    "   `choose_cut`); the per-step form of the transfer stays open and is not needed; (d) bases all of whose prime-power components\n"
    "   exceed e^(3·10^9), which the obstruction does not touch and nothing else has examined.\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 3 body", "new": "rewritten", "times": 1})
rep(OP, "(on paper existence at b = 2ℓ, ℓ ≢ 3 mod 5, follows from one open statement, the sparse comparison, which needs a new argument,\n  Z12.9; every other step is replaced on paper or needs nothing, Z12.10 to Z12.12;",
        "(on paper existence at b = 2ℓ, ℓ ≢ 3 mod 5, follows from one open statement, the common-character form of the sparse\n  comparison, Z12.13 (the proof's own form is false there); every other step is replaced on paper or needs nothing, Z12.9 to Z12.12;")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); a = t.index("- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9 to Z12.12).**"); z = t.index("`Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`.\n", a) + len("`Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`.\n")
files[DE] = t[:a] + (
"- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9 to Z12.13).** The package's sparse bridge needs one\n"
"  frequency set that is near every small frequency (for `restore_coeff`) and satisfies the large sieve's off-diagonal Gram bound at\n"
"  digit position ℓ (for `sample_l1`); at every even base that is not a power of 2, and every base with a small prime-power\n"
"  component, no such set exists under the bridge's own parameter relations (Propositions N6.2, N6.2′: the Gram entry of a forced\n"
"  pair is ≥ 2N/π > H²). The low-to-high transfer's two uniform lemmas (`low_pair_bound`, `low_grid_mixing`) are false at b = 2ℓ in\n"
"  the whole range the step needs (one explicit wave, Z12.10), so the route through them is closed; the step they serve is replaced\n"
"  on paper by a weighted bound (Z12.11), and the per-step statement stays open. Two further dead ends, proved: (1) proving the\n"
"  sparse comparison at b = 2ℓ as the package states it: it is false there (Z12.13: masks with a different 2-adic phase at each\n"
"  position give a quadratic Gauss sum of size 2^(−(G+1)/2) that the coprime spectrum cannot contain); (2) the route by decay of\n"
"  the middle word's coefficient at 2-adic frequencies: false even for the consumer's class (one exceptional position with mask\n"
"  (−1)^d gives coefficient 1 at frequency 1/2, Z12.13). Everything else on the path has a replacement on paper or needs none\n"
"  (Z12.12). What would reopen it: the common-character form of the sparse comparison ([`OPEN.md`](OPEN.md), high-value item 3).\n"
"  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`, `Z12/N8-LOW-TRANSFER.md`,\n"
"  `Z12/N8-REFEREE.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`, `Z12/N9-SPARSE-COMPARISON.md`, `Z12/N9-REFEREE.md`.\n") + t[z:]
LOG.append({"file": DE, "line": t[:a].count("\n") + 1, "old": "§3b item", "new": "rewritten", "times": 1})

RM = "PUBLIC/README.md"
rep(RM, "(why the same proof stops there: Z12.9, Z12.10; on paper existence at b = 2ℓ is reduced to one open statement: Z12.11, Z12.12)",
        "(why the same proof stops there: Z12.9, Z12.10; its sparse comparison is false at b = 2ℓ as stated; on paper existence there is reduced to one open statement, a weaker form that the proof's consumer needs: Z12.11 to Z12.13)")
RS = "PUBLIC/RESULTS.md"
rep(RS, "reduced on paper to one open statement: `Z12/N10-ASSEMBLY.md`)", "reduced on paper to one open statement: `Z12/N10-ASSEMBLY.md`, with the hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`)")
t = get(RS); new3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert new3 != t; files[RS] = new3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.13 recorded (ours; proved on paper; refereed once, repaired; not compiled): at b = 2ℓ the proof's sparse comparison is false as stated (a 2-adic Gauss-sum witness); Z12.12's conditional statement re-based on the weaker common-character form, open; nothing about existence proved).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 150):** Z12.13 recorded (N9: `BridgeInput` false at b = 2ℓ; Z12.12 re-based on the common-character form); pointers in Z12.12 (three), Z12.9 (two), Z12.10; OPEN, DEAD-ENDS, README, RESULTS current; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 150 done).** Z12.13 recorded; pointers Z12.12, Z12.9, Z12.10; OPEN (1(e), item 3, P13), DEAD-ENDS\n"
    "  §3b rewritten, README, RESULTS; COPY Z12.13 (two reports, n9, nine n9-ref files by name, not toyA.out); log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-27b.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r150_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
