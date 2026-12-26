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
CH = "contributed by Lumen; written; checked twice here (referee A follows the text and recomputes every constant exactly, referee B starts from the foundations with its own code); not in Lean (the Lean file holds auxiliary lemmas only, compiled here unmodified, exit 0, the three standard axioms or a subset); asymptotic"
ENTRY = (
f"## TB.13 Conjecture T at the early levels 1 ≤ i ≤ ⌈ln b⌉ in every sufficiently large base, uniformly in the factorisation; with TL.6, Conjecture T at every level in every sufficiently large base ({CH}; NOTHING at any computable base) (2026-12-26; pull request 164, issue 163, `contrib/lumen/early-loss/`; checks `contrib-checks/pr164/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26.md`; Lean compile `contrib-checks/compile-2026-12-26/REPORT.md`)\n"
"\n"
"- **Limits first.** No threshold: the truncation G = ⌊b^0.001⌋ is 1 below b = 2^1000, so the written argument gives nothing\n"
"  below about 10^301, and uniformly in the shape of b it needs far more (referee B: ln ln b of order 2000 for highly composite\n"
"  b); **nothing at any computable base.** The implied constants of the Weyl, Fejér and coefficient-sum estimates were checked\n"
"  as proofs, not tested (no finite test reaches G ≥ 2). No per-node or per-gcd-class claim is made: the count averages over\n"
"  all parents. Not a statement about nice numbers. Not in Lean.\n"
"- **The statement** (both referees, PROVED AS STATED; referee B's words): \"For every ε > 0 there is b₀(ε) such that for every\n"
"  integer b ≥ b₀ and every integer i with 1 ≤ i ≤ ⌈ln b⌉, b·T_i − T_(i+1) ≥ (4i − ε)·b^i, where T_i counts residues r mod b^i whose\n"
"  i low digits of r² and of r³ (zero padding) are 2i distinct values.\" Hence Conjecture T, T_(i+1) ≤ (b − 2i)·T_i, at those levels\n"
"  for all sufficiently large b, uniformly in the factorisation of b (the claim is normalised by b^i, stronger than by T_i).\n"
"- **The junction** (in writing; each half checked twice; not effective; not in Lean). The ranges of TB.13 (1 ≤ i ≤ ⌈ln b⌉) and\n"
"  TL.6 (i ≥ ⌈ln b⌉) meet at i = ⌈ln b⌉, so **Conjecture T, T_(i+1) ≤ (b − 2i)·T_i, holds at every level in every sufficiently\n"
"  large base**, and with it the exact product bound T_k(b) ≤ T_1(b)·∏_(1≤i<k)(b − 2i) there. The larger threshold is about\n"
"  exp(exp(10^1238)) (TL.6). Open after it: every explicit threshold and every base below it. TB.4 to TB.12 stay the only\n"
"  statements at finite 2q and 2q², and the counts stay the only evidence at other finite composite bases.\n"
"- **Checks.** Directions of every correction (truncated counts only in lower bounds, overlaps only above, dead parents\n"
"  subtracted with an upper bound); the 16 exponent inequalities in exact fractions (B); the lemmas of §2 and §4, the congruence\n"
"  (4) and both expansions of Z/b (203,936 exact rational cases, A), the grid bound |avg − 1| ≤ g²/b and the counting identity on\n"
"  exact data at levels 1 to 4. Referee A's loss counts equal the notes' table (6612/33483, 17925/149940, 11869/124608, 612/6215);\n"
"  referee B's T_1 equals TB.3's formula b − ∏(p^⌊a/2⌋ + 1) at 1,506 bases. At finite bases the normalised loss passes 4i only\n"
"  from about b = 200 at level 1 (below 4b last at b = 180) and about b = 300 at level 2; at level 1 it is 1.23 to 2.00 times 4b at\n"
"  the bases 2310 to 32768 (1.23 at 19683 = 3⁹, 2.00 at 9240); at levels 3 to 5 it stays below 4i within reach (the dead fraction\n"
"  ≈ 2i²/b): consistent with the theorem, and no finite information. Conjecture T itself held at every base and level run.\n"
"- **Lean** (`Overlap.lean`, compiled here unmodified, exit 0, no warnings; axioms propext alone for `necessary`, the three\n"
"  standard ones otherwise): `necessary` (the congruence elimination (4)), `first` and `higher` (two ring identities over ℝ with\n"
"  free variables, saying nothing about floors), `grid` (injectivity of j ↦ kj mod m for coprime m, k). None states a count, an\n"
"  estimate or the theorem. The compile report was written by the director from the compiling agent's returned text; its logs\n"
"  are transcriptions.\n"
"- **Slips and breaches.** Two wording slips (B: the single-hit average is over all b^i parents, not per live parent; a\n"
"  boundary term of the partial summation), neither touching the argument. Referee A looked at its run once before the due\n"
"  time; referee B looked five times early, and its first build stored digits in 8 bits, so its rows for b ≥ 257 were discarded\n"
"  and rerun (the bad output kept, named as such: `B/out1_BAD_ge257.txt`).\n"
"\n"
f"## TL.6 The tail law at every sufficiently large base, whatever its factorisation, at every depth through saturation; hence Conjecture T at every level i ≥ ⌈ln b⌉ ({CH}; NOTHING at any computable base) (2026-12-26; pull request 162, issue 161, `contrib/lumen/all-tails/`; checks `contrib-checks/pr162/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26.md`; Lean compile `contrib-checks/compile-2026-12-26/REPORT.md`)\n"
"\n"
"- **Limits first.** b₀ is not computed; by the referees' estimates it is about exp(exp(10^1238)) (B; A: ln ln b₀ ≳ 84·2^4096·2838);\n"
"  **nothing at any computable base.** Proposition TV (TL.2) and TB.8 are used as recorded, not re-derived. §6's explicit\n"
"  alternative at 2q is conditional on TL.5 and was checked as arithmetic only: not recorded. Not a statement about nice numbers:\n"
"  T_⌊b/2⌋ > 0 gives a tail-nice residue, not a nice number. Not in Lean.\n"
"- **The statement** (both referees, PROVED AS STATED; referee B's words): \"There is an absolute b₀ (effective in principle, not\n"
"  computed …) such that for every integer b ≥ b₀ and every 1 ≤ d ≤ ⌊b/2⌋, with T_d and M_d = (b)_(2d)/b^d the objects of our TB/TL\n"
"  entries (no parity or gcd weights): |T_d/M_d − 1| ≤ C·⌈ln b⌉²·τ(b)²·c(b)/b with an absolute C (C = 13 suffices …);\n"
"  |T_d/M_d − T_D/M_D| ≤ b^(−10) for D = ⌈ln b⌉ ≤ d ≤ ⌊b/2⌋, saturation included, every shape of b; hence T_(i+1) ≤ (b − 2i)·T_i for\n"
"  every D ≤ i < b/2 (Conjecture T at the levels i ≥ ⌈ln b⌉), and T_⌊b/2⌋ > 0.\" Here τ is the divisor count and c(b) the largest\n"
"  integer whose square divides b. **The per-level step rests on the increment bound (4), error at most 2b^(−40) + b^(−15), not on\n"
"  the headline bound**: both referees checked exactly this. With TB.8 (Theorem H (a)–(c)), Conjecture T at every level for every\n"
"  b = 2q ≥ b₀. With TB.13 the ranges meet at i = ⌈ln b⌉: Conjecture T at every level in every sufficiently large base (see TB.13).\n"
"- **Checks.** Constants exact; frequency separation at 6,174,266 cases (B); the identity (3) in exact fractions; the survival\n"
"  bound at 84,167 primitive pairs (A); the budgets of §5 against exact T_d at 116 pairs (A); the contributor's count 108,095\n"
"  confirmed (A). Exact T_d at full depth for every 5 ≤ b ≤ 24, to depth 7 at b = 30 and depth 6 at b = 36, 48, 60 (B): Conjecture T\n"
"  at every level computed (tightest: level 1 at b = 60, 0.970), and ρ_d freezes after 3 to 5 levels through saturation at every\n"
"  shape (small bases cannot test b^(−10)).\n"
"- **Lean** (`Mixed.lean`, compiled here unmodified, exit 0, no warnings, standard axioms or a subset): `frequencies` (the\n"
"  distinctness of §3) and `step` (the one-line real inequality of §6). Neither proves the bounds, Proposition TV or the\n"
"  induction. Its import `Mathlib.Basic.Real.Basic` is the current name of the module of the reals in our Mathlib (the compile).\n"
"- **Slips and breaches.** §5's \"at most three solutions\" is one; §6 cites TB.8 for \"levels 1, 2, 4\" where Theorem H (c) gives\n"
"  1 to 4; harmless. Referee B looked at its batch once early and stopped it by recorded PIDs.\n"
"\n"
f"## TL.5 The tail law at b = 2q at every depth through saturation, with an explicit constant, for ln b ≥ 2760 ({CH} above an explicit threshold; NOTHING at any computable base) (2026-12-26; pull request 160, issue 159, `contrib/lumen/dyadic-tail/`; checks `contrib-checks/pr160/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26.md`; Lean compile `contrib-checks/compile-2026-12-26/REPORT.md`)\n"
"\n"
"- **Limits first.** Nothing at any computable base (b ≥ e^2760). Below the threshold an absolute constant exists only as a\n"
"  finite maximum nobody has computed: Conjecture TL2Q (a) is NOT recorded with a known constant there. §8 of the notes (a\n"
"  separate route for d ≤ b/5) is an asymptotic sketch, not effective at e^2760 (its bracket is about 1.59 there and below 1 only\n"
"  from about ln b = 7000), its last steps asserted: NOT recorded. A tail-nice residue is not a nice number. Not in Lean.\n"
"- **The statement** (both referees, PROVED AS STATED; referee A's words): \"For every prime q ≥ 5 with ln(2q) ≥ 2760, b = 2q, and\n"
"  every 1 ≤ d ≤ q simultaneously: |T_d/M_d − 1| ≤ 14,000,000/b, where T_d counts v mod b^d whose d low digits of v² and of v³ (zero\n"
"  padding included) are 2d distinct values and M_d = (b)_(2d)/b^d. Hence |T_d/M_d − (b − 4)/(b − 1)| ≤ 14,000,004/b, and T_q > 0.\" This\n"
"  is Conjecture TL2Q (a) of `W3/TL-2Q.md` §2 in that range. It is relative to our Proposition W (TL.3; with Proposition TV of TL.2\n"
"  and step (2) of Theorem R of TL.1) and Lemma Z (TL.1), each used within its hypotheses and not re-proved by the referees.\n"
"- **The new step.** The induction of (8) with one fixed a-priori bound R = b^0.55 over all admissible letter lists: the\n"
"  increments add, the constant does not grow with the depth, and only R is inherited, never the error. Constants recomputed\n"
"  (12·1080² = 13,996,800 against 14,000,000); the slip in §6 (r + 2 suffices for r + 3, and 12 modes for 16) is generous.\n"
"- **Exact data.** Full trees at b = 10, 14, 22 to d = q and b = 26 to depth 7: b·(T_d/M_d − 1) at saturation −3.94, −2.57, −3.84,\n"
"  at most 3.94, 3.23, 3.88 in absolute value over all depths, flat near −3.84 at b = 22 from d = 3 through d = q: an O(1/b) error\n"
"  at saturation, constant about 4 in the data. The chain (4), (5), (8), (9) held in 68 actual-tree cases (B); (8) exact in 48 of\n"
"  48 (B) and in 13 plus 20 cases (A), where a mutated normalisation fails 20 of 20.\n"
"- **Lean** (`Permanent.lean`, `Transfer.lean` on the contributed `Tree` of pull request 158; compiled here unmodified, exit 0, no\n"
"  warnings, the three standard axioms): the injectivity of frequencies, a second-moment identity for symmetrised sums, and the\n"
"  exchange identity (8) with a double-counting transfer inequality. None states the tail law or a tree count.\n"
"- **Breaches of the referees.** A looked at a finished run once early. B read the proof before writing its first note, and one\n"
"  waiting call was moved to the background by the harness and began a file under the temporary directory of ivory (stopped,\n"
"  the file deleted); B also ran its constants script on ivory (under a second; its report says so in its list of computations).\n"
"\n")
t = get(E); i = t.index("## SL.4 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries TB.13, TL.6, TL.5 inserted above SL.4", "times": 1})
P2Q = f" [{DAY}: at the same threshold the range is every d ≤ q, saturation included, TL.5 (contributed)]"
rep(E, "A partial range: d ≤ 0.085·b;", "A partial range: d ≤ 0.085·b" + P2Q + ";")
rep(E, "Depths d ≤ b/16 only.", "Depths d ≤ b/16 only." + P2Q)
rep(E, "- **OPEN:** the levels between about √(q/96) and q − 1 (the tree has q − 1 levels;",
       f"- **OPEN:** the levels between about √(q/96) and q − 1 [{DAY}: for b = 2q above an astronomical threshold every level follows from TL.6 with TB.8; open at every finite range] (the tree has q − 1 levels;")
rep(E, "- **Open:** the exact product bound for composite bases that are not prime powers. Conjecture 2 is unchanged.",
       f"- **Open:** the exact product bound for composite bases that are not prime powers [{DAY}: for every sufficiently large base, TB.13 with TL.6 (contributed); not effective]. Conjecture 2 is unchanged.")

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr160/", "contrib-checks/pr162/", "contrib-checks/pr164/", "contrib-checks/compile-2026-12-26/", "contrib-checks/ASSIGNMENTS-2026-12-26.md",   # batch of 2026-12-26, under check since 02:10 UTC\n', "", log=False)
rep(PP, '    (re.compile(r"justin@mayalaran"), "m4"),\n    (re.compile(r"/home/claude/"), "~/"),\n    (re.compile(r"/Users/justin/"), "~/"),\n]',
        '    (re.compile(r"justin@mayalaran"), "m4"),\n    (re.compile(r\'\\$3=="justin"\'), \'$3==USER\'),   # the M4 login in an awk filter (ASSIGNMENTS-2026-12-26.md)\n    (re.compile(r"/home/claude/"), "~/"),\n    (re.compile(r"/Users/justin/"), "~/"),\n]', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "exclusion line of the 2026-12-26 batch removed; HOME_RULES: awk login filter rewritten", "times": 1})

OP = "PUBLIC/OPEN.md"
rep(OP, "- **(e) Claims and checks.** No claim is open. Under check since 2026-12-26, each by two referees, nothing of them recorded:\n"
        "  pull requests 160 (for P13), 162 (for P2) and 164 (for P1); their claims (issues 159, 161, 163) were delivered and are\n"
        "  closed. Pull requests 46 to 158 are checked and recorded; every claim up to issue 156 was delivered and is closed,",
        "- **(e) Claims and checks.** No claim is open; under check: nothing. Pull requests 46 to 164 are checked and recorded; every\n"
        "  claim up to issue 163 was delivered and is closed,")
rep(OP, "  triples (C12.69) (`contrib/lumen/phase-box/`, `contrib/lumen/box-descent/`, `contrib/lumen/progression-grid/`).\n\n## 2.",
        "  triples (C12.69) (`contrib/lumen/phase-box/`, `contrib/lumen/box-descent/`, `contrib/lumen/progression-grid/`).\n"
        "- **The tail law at b = 2q through saturation** (contributed by Lumen, pull request 160, checked twice here: `contrib-checks/pr160/`):\n"
        "  |T_d/M_d − 1| ≤ 14,000,000/b for every depth 1 ≤ d ≤ q when ln b ≥ 2760; asymptotic, nothing at any computable base\n"
        "  (`contrib/lumen/dyadic-tail/`; `EXPERIMENTS.md` TL.5).\n"
        "- **The tail law at every large base** (contributed by Lumen, pull request 162, checked twice here: `contrib-checks/pr162/`):\n"
        "  for every base b ≥ b₀ of any factorisation and every depth d ≤ ⌊b/2⌋, |T_d/M_d − 1| ≤ 13·⌈ln b⌉²·τ(b)²·c(b)/b, with b₀ not\n"
        "  computed (about exp(exp(10^1238))); asymptotic, nothing at any computable base (`contrib/lumen/all-tails/`; `EXPERIMENTS.md` TL.6).\n"
        "- **Conjecture T at every level in every large base** (contributed by Lumen, pull requests 162 and 164, each checked twice\n"
        "  here: `contrib-checks/pr162/`, `contrib-checks/pr164/`): the levels i ≥ ⌈ln b⌉ (162) and 1 ≤ i ≤ ⌈ln b⌉ (164) meet, so\n"
        "  T_(i+1) ≤ (b − 2i)·T_i at every level for every b ≥ b₀ (not computed); asymptotic, nothing at any computable base\n"
        "  (`contrib/lumen/early-loss/`; `EXPERIMENTS.md` TB.13, TL.6).\n\n## 2.")
rep(OP, "   on the family 2^k; the tail law for the primes 613 < b < 3·10²³ (P2); the digit-sum theorems (2(f)).",
        "   on the family 2^k; the tail law for the primes 613 < b < 3·10²³ (P2); the digit-sum theorems (2(f)); the tail law and\n"
        "   Conjecture T in every large base (TL.6, TB.13: about exp(exp(10^1238))) and the tail law at 2q (TL.5: e^2760).")
rep(OP, "\nUnder check since 2026-12-26 02:10 UTC, not recorded and not to be built on yet: the tail law at b = 2q through the last\n"
        "level (pull request 160, for P13), the tail law at every large base (162, for P2) and the early levels of Conjecture T at\n"
        "every large base (164, for P1).\n", "")
# P1
rep(OP, "- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing); every base with an explicit constant (in\n"
        "  writing); the exact product for every 2q, q ≥ 5 prime (in writing).**",
        "- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing); every base with an explicit constant (in\n"
        "  writing); the exact product for every 2q, q ≥ 5 prime (in writing); Conjecture T for every sufficiently large base\n"
        "  (contributed, in writing, not effective).**")
rep(OP, "*Open:* **Conjecture T:** T_{i+1}(b) ≤ (b − 2i)·T_i(b) for every b ≥ 3 and every i ≥ 1 (hence the exact product with\n"
        "  first factor T_1(b)); verified",
        "*Conjecture T in every sufficiently large base (TB.13 with TL.6; contributed by Lumen, pull requests 162 and 164,\n"
        "  each checked twice here; in writing, not in Lean):* T_{i+1}(b) ≤ (b − 2i)·T_i(b) at every level for every b ≥ b₀, b₀ not\n"
        "  computed (about exp(exp(10^1238))); nothing at any computable base. *Open:* **Conjecture T:** T_{i+1}(b) ≤ (b − 2i)·T_i(b) for every b ≥ 3 and every i ≥ 1 (hence the exact product with\n"
        "  first factor T_1(b)), with an explicit threshold and at every base below it; verified")
rep(OP, "every level ≥ 5 for b = 2q²; every level of every other composite\n  base that is not a prime power.",
        "every level ≥ 5 for b = 2q²; every level of every other composite\n  base that is not a prime power below the (unknown) threshold of TB.13, where the counts are the only evidence.")
# P2
rep(OP, "- **(P2) The tail law: answered for large prime powers; explicit for primes.**",
        "- **(P2) The tail law: answered for every sufficiently large base (contributed, not effective); explicit for primes and for\n"
        "  b = 2q with ln b ≥ 2760.** *Every large base (TL.6; contributed by Lumen, pull request 162, checked twice here; in writing):*\n"
        "  |T_d/M_d − 1| ≤ 13·⌈ln b⌉²·τ(b)²·c(b)/b for every d ≤ ⌊b/2⌋ and every b ≥ b₀, b₀ not computed (about exp(exp(10^1238))).\n"
        "  *b = 2q (TL.5; contributed, pull request 160, checked twice here; in writing):* |T_d/M_d − 1| ≤ 14,000,000/b for every\n"
        "  1 ≤ d ≤ q when ln b ≥ 2760.")
rep(OP, "*Open:* those primes; for prime powers that are not primes an explicit b₀ (the explicit theorem covers primes\n  only; the outside constants give ln b₀ in the thousands).",
        "*Open:* those primes; explicit thresholds elsewhere (for prime powers that are not primes the outside constants give\n  ln b₀ in the thousands; for other bases TL.6 gives none).")
# P13
rep(OP, "at b = 2q (q prime) the weak tail law is proved for every depth\n"
        "  d ≤ 0.085·b when ln b ≥ 2,760 (|T_d/M_d − 1| ≤ 3·q^(−1/6) for d ≤ b/16, TL.2; ≤ 4·q^(−0.0158) for d ≤ 0.085·b, TL.3; the exact one-step law of the tree: TL.4); open: the range\n"
        "  0.085·b < d ≤ b/5, for example from the hypothesis (B‴) of `W3/TL-2Q-BP.md` §8.2, \"#{v ∈ N_j : |u₀ − u₁| > q/50, or I_2(S(v)) > q^(0.7),\n"
        "  or I_3(S(v)) > q^(0.7)} ≤ q^(−3)·M_j for ⌊0.066·b⌋ − n < j ≤ 0.4q − n\", or by any other route (the sequential-measure route stops at the\n"
        "  inequality (SPLIT) of `W3/TL-2Q-JC.md` §5 and would reach 0.109·b at best with the crude overlap [J]); small b; the tail law in form (a));",
        "at b = 2q (q prime) the weak tail law holds at every depth\n"
        "  1 ≤ d ≤ q, saturation included, when ln b ≥ 2,760 (|T_d/M_d − 1| ≤ 14,000,000/b, TL.5, contributed; earlier ranges TL.2, TL.3; the\n"
        "  exact one-step law of the tree: TL.4), and for every sufficiently large 2q by TL.6; open: small b; the tail law in form (a) with a\n"
        "  known constant below the threshold; existence of a nice number at 2q, which no tail law touches);")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

RM = "PUBLIC/README.md"
rep(RM, "the exact product bound for other composite bases (Conjecture T) holds in every count made and is open in general;",
        "the exact product bound for other composite bases (Conjecture T) holds in every count made, is proved at every level for every sufficiently large base (TB.13 with TL.6, contributed, written, checked twice; not effective, nothing at any computable base), and is open at every finite base outside the families below;")
rep(RM, "two-sided, at b = 2q, the weak tail law for every depth d ≤ 0.085·b at large bases (ln b ≥ 2,760) only (TL.1 to TL.3; written, refereed; the range up to b/5 is open).",
        "two-sided, at b = 2q, the weak tail law at every depth through saturation at large bases (ln b ≥ 2,760) only (TL.1 to TL.3, ours; TL.5, contributed, written, checked twice), and at every sufficiently large base of any shape (TL.6, contributed; not effective).")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: TL.5, TL.6, TB.13 recorded (contributed by Lumen, pull requests 160, 162, 164; each written, checked twice, not in Lean; asymptotic, nothing at any computable base): the tail law at 2q through saturation for ln b ≥ 2760; the tail law at every large base; Conjecture T at every level in every large base (thresholds about exp(exp(10^1238))); no nice number in a new base).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 138):** TL.5, TL.6, TB.13 recorded (pull requests 160, 162, 164, each checked twice; asymptotic: "
    "the tail law at 2q through saturation, the tail law in every large base, Conjecture T at every level in every large base); pointers in TL.2, TL.3, TB.8, TB.2; README, OPEN; "
    "the batch's exclusion removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 138 done).** TL.5, TL.6, TB.13 recorded; pointers in TL.3, TL.2, TB.8, TB.2; README (one\n"
    "  sentence, two clauses), OPEN (1(e), contributed results, item 6, block paragraph deleted, P1, P2, P13); exclusion of the batch\n"
    "  removed, one login rule added; log `RECORDER-SCRATCH/clerk-2026-12-26c.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r138_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
