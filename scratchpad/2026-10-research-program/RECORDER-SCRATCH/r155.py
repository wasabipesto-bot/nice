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
C32 = (
"## C4.32 Conjecture 4, the proving side: restricted to the queries its proof issues, Theorem K's window query in amortised form is equivalent to the pinned bound on dense inputs (M ≥ b²·4^b), so that clause of Theorem K is a restatement; the gadgets of C4.24 consist of dead entries only and do not reach the restricted query; the pinned bound on range-free single-mask inputs with both sides at least (b·2^b)^(1−2δ) (SMK_≥) lies between conjecture 4 and the dense bound (ours; written, word model; one author, one referee who was asked to break it, five points found and repaired; not in Lean; the Orthogonal Vectors statements conditional; the line closed by its kill criterion; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-27; author 05:47–06:00 UTC, referee 06:01–06:14 UTC, repairs 06:15–06:17 UTC; `W3/C4-WQR.md`, files `W3/c4wqr/`; referee `W3/C4-WQR-REFEREE.md`, files `W3/c4wqr-ref/`)\n"
"\n"
"- **Limits first.** Ours: one author, one referee; the referee found one real error and four smaller points, all accepted and\n"
"  repaired. Written; every algorithmic statement is in the word model of `W3/C4-PROVE.md` §1 (operation counts in writing, no\n"
"  RAM program); not in Lean; computations at small parameters only (gadgets d ≤ 5, decomposition b ≤ 24). The statements about\n"
"  Orthogonal Vectors are conditional on that conjecture (deterministic form) and concern reductions, that is methods.\n"
"  Proposition A covers the amortised form after Hölder (the total over one join); a class-sensitive amortised budget before\n"
"  Hölder is NOT covered (the referee's item 2: the dense bound does not give it through the pinned program). Lemma T, Lemma\n"
"  P(b) and Lemma T′ cover pointwise reductions only; Lemma P(a) any reduction. No lemma toward the bound of SMK_≥ itself; no\n"
"  method toward its bound is in the record. No lower bound on the number of alive entries is in the record, so \"SMK_≥ is not\n"
"  empty at the dense bases\" is a model figure [J]. Unread by the author: C4.5's reports, `W3/C4-REFUTE.md` outside §§0 to 2 and\n"
"  §6.1, C4.1's notes, C4.24's Lean file and script, `W3/C4-QD-REFEREE.md`; by the referee: the checks of pull request 170,\n"
"  C4.24's Lean file and script, the author's gadget script, `W3/C4-QD.md` and its referee report, `W3/C4-REFUTE.md` outside\n"
"  §6.1, the EXPERIMENTS entries.\n"
"- **The kill criterion and the verdict.** Written before the leg: the line closes if (K1) the gadgets embed, or (K2) the\n"
"  remaining statement is equivalent to the pinned bound with no smaller kernel in between. (K1) not met; (K2) met for the\n"
"  amortised form; the statement found in between (SMK_≥) is not shown smaller and has no lemma toward its bound, so the line\n"
"  closes.\n"
"- **WQ\\*.** The query set Q\\* of Theorem K's proof: one query per alive suffix y and prefix class c with H_c ∩ G(y) = ∅ and a\n"
"  compatible residue, with mask F = H_c ∪ G(y), the range of (i) and the class array; its answers partition `joinOutput`. The\n"
"  per-query form (preprocessing c·b^k₀·|A_c|^(2−δ₀), each query c·b^k₀·(1 + |A_c|^(1−δ₀) + out)) and the amortised form (all\n"
"  answers of one dense input at total cost c·b^k₀·(1 + (b·2^b)^δ₀·M^(2−δ₀) + Z)); for its dense clause the proof needs only the\n"
"  amortised total. The large-array form needs only arrays with |A_c| ≥ (b·2^b)^(1−2δ₀) (Lemma S).\n"
"- **Proposition A** [P]: the amortised form gives the dense bound (Theorem K's proof), and the dense bound gives the amortised\n"
"  form (run the pinned program and group its output by query); so Theorem K's dense clause, read in that form, is a\n"
"  restatement. What Theorem K still gives: its per-query form is a sufficient condition stronger than the dense bound, not\n"
"  known to follow from conjecture 4.\n"
"- **The barrier of C4.24 does not reach it.** Lemma G [P]: for s ≥ 3 every prefix x with B ≤ x < B + b^(s−3) is dead (both\n"
"  squares begin 1, 0, 0); every gadget prefix and every gadget suffix of C4.24 is dead (the referee's exhaustive check: gadget\n"
"  1 at d ≤ 4, gadget 2 at d ≤ 5). Lemma T [P, conditional]: a pointwise reduction from Orthogonal Vectors to the restricted\n"
"  query is one to the pinned join itself, so it would refute conjecture 4. Lemma P [P]: a reduction to the amortised form or the\n"
"  dense bound needs b < log₂N, one to the large-array form b < (2 + o(1))·log₂N/(1 − 2δ₀); a pointwise one needs at least about\n"
"  5C(1 − 2δ₀) coordinates per prefix digit (for gadget 2 in the large-array form only when 20·C·(1 − 2δ₀) > 1, as repaired).\n"
"- **SMK and SMK_≥.** A valid input is single-mask if all its prefixes are alive with one digit set and one residue, all its\n"
"  suffixes likewise, compatibly; range-free if moreover every pair meets the range condition (i); there only the window against\n"
"  one fixed mask remains. SMK: the pinned bound on range-free single-mask inputs; SMK_≥: the same when both sides have at least\n"
"  τ_b = (b·2^b)^(1−2δ) entries. The chain as repaired: conjecture 4 ⇒ SMK ⇒ Theorem K's conclusion on every valid input; WQ\\* ⇒\n"
"  SMK ⇒ SMK_≥ ⇒ Theorem K\\*'s bound on every valid input ⇒ the dense bound ⟺ the amortised WQ\\*. Theorem K\\*: from SMK_≥, the\n"
"  pinned join on every valid input at cost C′·b^k′·(1 + (b·2^b)^δ·M^(2−δ) + τ_b·b·2^b·M + Z), and on dense inputs at\n"
"  C″·b^k″·(1 + M^(2−δ/2) + Z); it does not give Theorem K's bound below the dense size (the extra term). Lemma N (conjecture 4\n"
"  ⇒ SMK ⇒ SMK_≥), Lemma B (outside a band at most two prefixes meet the range), Lemma U (unbalanced lists by blocks), Lemma T′\n"
"  (a pointwise reduction to SMK_≥ needs an all-pass rectangle inside one key-class pair of side exponential in b).\n"
"- **What is known about SMK_≥ against the dense bound** (the referee's item 5, [P] there): padding with dead suffixes gives it\n"
"  from the dense bound on single-mask inputs above about (b·2^b)^(2−η), 2 − η = (8 − 4δ′)/(4 − δ′); no black-box use of a dense\n"
"  program reaches the smaller ones; so SMK_≥ is the dense bound together with the pinned bound on single-mask inputs between\n"
"  τ_b and that size; whether that follows from the dense bound is open. SMK_≥ is empty up to b = 646, 366, 86, 26, 16 for\n"
"  δ = 0.05, 0.1, 0.25, 0.4, 0.45.\n"
"- **Side facts by computation** (the author; recomputed by the referee with exact integer checks at 28 bases): dense inputs\n"
"  first exist at b = 1,048,752 and fail for the last time at 1,048,861, so Theorem K's dense clause says nothing below\n"
"  1,048,752; padding the suffixes works from 1,048,937 (the referee: padding the prefixes works at every base with a dense input).\n"
"- **Errors found by the referee and repaired.** (1) The chain's middle link \"SMK_≥ ⇒ Theorem K's conclusion on every valid\n"
"  input\" was unproved (Theorem K\\* adds a term not absorbed below the dense size); repaired as above. (2) \"Strictly smaller\n"
"  kernel\" withdrawn: neither strictness nor \"smaller\" is proved, and SMK_≥ implies the dense bound. (3) Lemma P: gadget 2 is\n"
"  excluded by part (a) in the large-array form only under the added condition. (4) Theorem K's proof uses the query sum and the\n"
"  preprocessing sum; the amortised form covers the dense clause, not the bound on every valid input. (5) The author's\n"
"  decomposition test does not run Theorem K\\*'s algorithm; the referee's program does.\n"
"- **Computations.** The author: the gadgets (every entry dead, d ≤ 3 and d ≤ 4), the class-pair decomposition against the\n"
"  pinned join at ten bases up to 20, the padding thresholds up to 4·10⁶. The referee: `kstar.py` runs Theorem K\\*'s algorithm as\n"
"  written and equals the brute-force join at nine complete bases up to 20 and on a 3,000 × 576 input at b = 24; at these bases\n"
"  one-key classes have at most 3 entries, so the size steps are tested as bookkeeping only; Lemma G exhaustively at b = 52, 53,\n"
"  54; the vacuity bounds and the thresholds.\n"
"- **Two tests that could change the picture** (open statements): a proof that the dense bound gives SMK_≥ below\n"
"  (b·2^b)^(2−η) by other means than padding (then SMK_≥ is a restatement too); a single-mask all-pass rectangle with sides at\n"
"  least 2^(c·b) at infinitely many b (necessary for any pointwise Orthogonal Vectors refutation, Lemma T′).\n"
"- **Slips.** The referee edited one of its own files once with a Python one-liner outside the `timeout 20` wrapper\n"
"  (instantaneous); none reported by the author.\n"
"\n")
t = get(E); i = t.index("## C4.31 "); files[E] = t[:i] + C32 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.32 above C4.31", "times": 1})
rep(E, "the dense regime reduced to one open window query, and explicit families", f"the dense regime reduced to one open window query [{DAY}: in the amortised form its proof needs, the window query is equivalent to the pinned bound on dense inputs, C4.32], and explicit families")
rep(E, "below b²·4^b) is untouched.", f"below b²·4^b) is untouched [{DAY}: examined in C4.32: the gadgets do not reach it; in amortised form it is the pinned bound on dense inputs].")
rep(E, "candidate, on paper, read as text, not compiled: every sufficiently large such b has a nice number (ours;",
       f"candidate, on paper, read as text, not compiled: every sufficiently large such b has a nice number [{DAY}: second readings, each referee on the other's half: every lemma and substitution confirmed, no new error; `Z12/N12-CROSS-A.md`, `Z12/N12-CROSS-B.md`] (ours;")
rep(E, "- **Slips.** The author's first T1 run hit its own 20-second cap and was rerun smaller; neither referee reports a slip.\n",
    "- **Second readings** (each referee on the other's half; the census and G1 not part of them; the level does not change).\n"
    "  Referee A (`Z12/N12-CROSS-A.md`, files `Z12/n12-refA/cross/`): N12.2 derived from N2's Lemma 2.7 itself (at b = pq every gcd\n"
    "  is 1), tested exhaustively at b = 35, 55, 77, 85, 143, 221, the per-step bound 2|D| + 1 attained exactly at b = 35; N12.3\n"
    "  (Proposition TV used inside its proved range; total below 2^(−4880); \"Z12.11 is not needed\" right); the substitutions (N7.3\n"
    "  needs only q ≳ b^0.31; `small_rate` is the one place that needs q > √b). Referee B (`Z12/N12-CROSS-B.md`, files\n"
    "  `Z12/n12-refB/cross/`): N12.1 with E1 (E2 accepted, not re-derived, not load-bearing); height⁴⁰ ≤ b^a available from the\n"
    "  declarations' statements; the bridge (it can read four facts of the family; three hold, the fourth is read only where N12.1\n"
    "  replaces it: a stronger form of E4); the family and its infinitude; its own test \"small ⇒ NearGrid\" at b = 65, 77, 33\n"
    "  (0 failures where clearing holds, failures exactly at the boundary H = p^(a+1); it cannot reach the bridge's regime); a\n"
    "  wording point on §3.2's \"not small\" branch (\"not small, or small through a rational with denominator at most the height and\n"
    "  then cleared\"). Every item CONFIRMED, no new error, no difference of substance. Still unread: TV's proof, the further\n"
    "  consumers of N7.3/N7.4, N8.2's identities beyond the one-pair case, the compiled raw bounds for non-small frequencies beyond\n"
    "  their statements, E2's size computation. Slips: referee A made one inline Python edit without the wrapper, and read\n"
    "  referee B's report after deriving but before its test (as its report says); none by B.\n"
    "- **Slips.** The author's first T1 run hit its own 20-second cap and was rerun smaller; neither referee reports a slip.\n")

PP = "PUBLIC/publish.py"
t = get(PP); a = t.index('("Z12/n12-refA/toyp.out"'); e = t.index("\n", a) + 1
files[PP] = t[:e] + ("    # C4.32 (the report, its referee's report, both folders whole; not BRIEF-C4WQR*.md); Z12.15's second readings (both reports, referee A's cross files by name: not Z12/n12-refA whole, port.py stays out; referee B's cross/ comes with Z12/n12-refB)\n"
    '    ("W3/C4-WQR.md", "W3/C4-WQR.md"), ("W3/C4-WQR-REFEREE.md", "W3/C4-WQR-REFEREE.md"), ("W3/c4wqr", "W3/c4wqr"), ("W3/c4wqr-ref", "W3/c4wqr-ref"),\n'
    '    ("Z12/N12-CROSS-A.md", "Z12/N12-CROSS-A.md"), ("Z12/N12-CROSS-B.md", "Z12/N12-CROSS-B.md"), ("Z12/n12-refA/cross/n122x.py", "Z12/n12-refA/cross/n122x.py"), ("Z12/n12-refA/cross/n122x.out", "Z12/n12-refA/cross/n122x.out"),\n') + t[e:]
rep(PP, '"C4.30", "C4.31", "Z12.9"', '"C4.30", "C4.31", "C4.32", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "In work here: an assessment of the window query restricted to what\n  Theorem K asks for (the join's own classes, alive suffixes, large arrays: high-value item 1 and item 2(iii)), and a second\n  reading of Lemmas N12.1 to N12.3 and of the substitutions of Z12.15 (high-value item 3, target (d4)).", "In work here: nothing.")
t = get(OP); a = t.index("1. **Conjecture 4, the only one of the twelve still open: a statement about actual lists** (2(g), 4)."); z = t.index("2. **After the size bound**", a)
files[OP] = t[:a] + ("1. **Conjecture 4, the only one of the twelve still open: a statement about actual lists** (2(g), 4). On the proving side:\n"
    "   Theorem K (C4.3) gives the pinned bound on every input with M ≥ b²·4^b from a per-suffix window query WQ; as quantified WQ\n"
    "   fails under the Orthogonal Vectors conjecture, and so do its forms with the mask or the suffix fixed (C4.24). Restricted to\n"
    "   what Theorem K's proof issues, the gadgets of C4.24 consist of dead entries only, any pointwise Orthogonal Vectors reduction\n"
    "   to the restricted query is one to the pinned join itself, and in amortised form the query is equivalent to the pinned bound\n"
    "   on inputs with M ≥ b²·4^b, so Theorem K gives no reduction there (C4.32; proved in the word model, the Orthogonal Vectors\n"
    "   part conditional). What stands as statements: the per-query form (a sufficient condition, stronger than the dense bound);\n"
    "   SMK, the pinned bound on range-free single-mask inputs (one digit set and one residue on each side, every pair in range),\n"
    "   and SMK_≥, the same when both sides have at least (b·2^b)^(1−2δ) entries: both lie between conjecture 4 and the dense bound,\n"
    "   and whether SMK_≥ is easier than the dense bound, or follows from it, is open. Open and takeable: (a) whether the dense\n"
    "   bound gives SMK_≥ on single-mask inputs below about (b·2^b)^(2−η) (padding gives it above); (b) a single-mask all-pass\n"
    "   rectangle with sides at least 2^(c·b) at infinitely many b, or a bound on the largest one; (c) any lemma toward the bound of\n"
    "   SMK_≥ (no method toward it is in the record). On the refuting side nothing is known without a hardness assumption: the\n"
    "   pinned bound pays for the output, so (Q) (infinitely many bases with valid lists of at least 2^(b^c) entries each, every\n"
    "   pair passing) contradicts nothing by itself; it is only necessary for a pointwise reduction from Orthogonal Vectors, which\n"
    "   would need a sampler as well (Proposition E of C4.5). Results about methods in a model do not count.\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "high-value item 1", "new": "rewritten", "times": 1})
rep(OP, "(iii) on the proving side, **a query statement that C4.24 leaves open** (restricted to the\n   join's own classes, to alive suffixes or to large arrays), since WQ as quantified is closed under that conjecture. None of",
        "(iii) on the proving side, the open statements (a) to (c) of item 1. None of")
rep(OP, "statements proved for these b, each checked by one referee (two for two of them);", "statements proved for these b, each read by two referees;")
rep(OP, "   included (the low start N12.2 uses b odd and prime to 3); (d4) an independent reading of Lemmas N12.1 to N12.5 and of the\n   substitutions (each has one referee so far).\n",
        "   included (the low start N12.2 uses b odd and prime to 3).\n")
rep(OP, "*The two open statements:* WQ, and (Q):", "*Open:* WQ in its per-query form (as quantified it fails under the Orthogonal Vectors\n    conjecture, C4.24; restricted to what Theorem K's proof issues, in amortised form it is the pinned bound on dense inputs,\n    C4.32), SMK_≥ (C4.32, between conjecture 4 and the dense bound), and (Q):")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "unless that conjecture fails; a query restricted to the join's own classes, alive suffixes or large arrays is not touched.\n  Contributed, checked twice (`contrib-checks/pr170/`).",
        "unless that conjecture fails. Restricted to what Theorem K's proof issues the gadgets do not reach the query (their entries\n  are all dead, C4.32). Contributed, checked twice (`contrib-checks/pr170/`).\n"
        "- [P] **Theorem K as a route to the pinned bound on dense inputs (C4.32).** In the amortised form its proof needs, the window\n"
        "  query restricted to what that proof issues is equivalent to the pinned bound on inputs with M ≥ b²·4^b (word model), so the\n"
        "  route is circular there; what the proof does reduce the dense bound to is SMK_≥ (the pinned bound on range-free single-mask\n"
        "  inputs with both sides at least (b·2^b)^(1−2δ)), which conjecture 4 implies and which is not shown easier than the dense\n"
        "  bound. `W3/C4-WQR.md`, `W3/C4-WQR-REFEREE.md`.")

RM = "PUBLIC/README.md"
rep(RM, "- **Where each side stops:** the window query WQ (C4.3) and the statement (Q) (C4.4):",
        "- **The window query after C4.24 (C4.32; ours, written, refereed once, repaired):** restricted to what Theorem K's proof issues, in the amortised form that proof needs, the window query is equivalent to the pinned bound on inputs with M ≥ b²·4^b, so that clause of Theorem K is a restatement; the gadgets of C4.24 consist of dead entries only; the pinned bound on range-free single-mask inputs with both sides at least (b·2^b)^(1−2δ) (SMK_≥) lies between conjecture 4 and the dense bound and is not shown easier than it.\n"
        "- **Where each side stops:** the per-query window query and SMK_≥ (C4.3, C4.32) and the statement (Q) (C4.4):")
rep(RM, "(C4.5–C4.31;", "(C4.5–C4.32;")
rep(RM, "replaced by statements proved for these b; read as text, not compiled, not a theorem of the record (Z12.15).",
        "replaced by statements proved for these b, each read by two referees; read as text, not compiled, not a theorem of the record (Z12.15).")
RS = "PUBLIC/RESULTS.md"
rep(RS, "for b = p·q with both primes large (q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5) a candidate on paper, read as text, not compiled, not a result:",
        "for b = p·q with both primes large (q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5) a candidate on paper, each lemma read by two referees, read as text, not compiled, not a result:")
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.32 recorded (ours; written, word model; refereed once, five points repaired; line closed by its kill criterion): Theorem K's window query restricted and amortised = the pinned bound on dense inputs; gadgets dead; SMK_≥ between conjecture 4 and the dense bound. Z12.15 lemmas read twice each (no new error; still a candidate, not compiled).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 155):** C4.32 recorded; pointers C4.3, C4.24; Z12.15 second readings (bracket and bullet); OPEN (1(e), item 1, 2(iii), 3(d), 2(g)), DEAD-ENDS (C4.24 item, new C4.32 item), README, RESULTS; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 155 done).** C4.32 recorded; Z12.15 second readings; OPEN, DEAD-ENDS, README, RESULTS; COPY\n"
    "  C4-WQR (+ referee, both folders), N12-CROSS-A/B, n12-refA/cross by name; log `RECORDER-SCRATCH/clerk-2026-12-27g.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r155_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
