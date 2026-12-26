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
def CH(n, extra=""):
    return (f"contributed by Lumen; pull request {n}; written; {extra or 'checked twice here (referee A follows the text and recomputes every constant exactly, referee B starts from the foundations with its own code)'}; "
            "not in Lean (the Lean file holds auxiliary lemmas only, compiled here unmodified, exit 0, no warnings, the three standard axioms or a subset)")
SRC = lambda n, d, extra="": (f"(2026-12-26; merged 11:41 UTC; `contrib/lumen/{d}/`; checks `contrib-checks/pr{n}/CHECK-A.md`, `CHECK-B.md`{extra}; "
                              "assignment `contrib-checks/ASSIGNMENTS-2026-12-26c.md`; Lean compile `contrib-checks/compile-2026-12-26c/REPORT.md`)")
OBJ = ("(W\\*) at e = 1 exactly: X ⊂ [B, bB), Y ⊂ [0, B), |Y| ≥ 2, the window ⌊(xB + y)³/(bB²)⌋ mod B constant on X for each y,\n"
       "  no fibre hypothesis, B = b^s")
ENTRY = (
f"## C4.26 Conjecture 4 at e = 1: the size bound at every base for block lengths 1 ≤ s ≤ 7 with an absolute constant K that the proof does not determine; with C4.23 and C4.25, the size bound at every base and every block length with constant max(1000, K) ({CH(174, 'three readings here (referee A follows the text, referee B from the foundations with its own code, a third reading by the referee of our own C4 line), each: PROVED AS STATED, non-effective')}; NEITHER a proof NOR a refutation of conjecture 4) {SRC(174, 'short-periods', ', `CHECK-C.md`')}\n"
"\n"
"- **Limits first.** Non-effective: the proof is a contradiction along a sequence of bases, with b^(o(1)) bookkeeping and a\n"
"  compactness choice of an exponent, so it gives no K, no κ and no threshold. In particular NOT 1000 and NOT 48,000 for s ≤ 7\n"
"  at b ≥ 210. The statement is empty at every fixed base (any large K works there); its whole content is uniformity as b\n"
"  grows, which no finite computation can test: only ingredients were tested, 0 failures. It uses the two general lemmas of\n"
"  C4.25 (its §2 covering lemma and its §3 consequence 1) and steps of C4.21 §§1–2 outside C4.21's recorded s ≥ 8 statement\n"
"  (referee A re-derived them). `Periods.lean` holds seven auxiliary integer statements, not the theorem. Nothing about the\n"
"  actual lists or conjecture 4. Not in Lean.\n"
f"- **The statement** (referee A's sentence; B's and C's agree): for every b ≥ 2 and 1 ≤ s ≤ 7, every {OBJ}, has\n"
"  |X|·|Y| ≤ K·b^(1/3)·B for an absolute constant K that the proof does not determine; at s = 1 there are κ > 0 and b₀ (not\n"
"  determined) with |X|·|Y| ≤ b^(4/3 − κ) for b ≥ b₀.\n"
"- **The junction** (the third reading's §5 is the fullest source; in writing; each part checked twice, this one three times;\n"
"  not in Lean; K not a number). C4.23 (2 ≤ b ≤ 209, every s, constant 1000), C4.25 (b ≥ 210, s ≥ 8, constant 1000) and C4.26\n"
"  (every b, 1 ≤ s ≤ 7, constant K) meet without a gap at b = 209/210 and at s = 7/8, so **for every base b ≥ 2 and every block\n"
"  length s ≥ 1 every (W\\*) rectangle at e = 1 with at least two columns has |X|·|Y| ≤ max(1000, K)·b^(1/3)·B**. The constant is\n"
"  1000 at 2 ≤ b ≤ 209 (every s) and at b ≥ 210, s ≥ 8; it is the undetermined K only in the strip b ≥ 210, 1 ≤ s ≤ 7. No pinned\n"
"  base lies in that strip (pinned s ≤ 7 means b ≤ 76), so at the pinned parameters the constant is 1000. Hence (M) at e = 1 and\n"
"  (MF) hold in full with that constant (with C4.10 at e = 0: at every pinned parameter), and P16 and P17 are answered. The\n"
"  size-bound statements of C4.18 to C4.21 are superseded; their lemmas remain as tools; nothing in them is contradicted.\n"
"  **What it does not give:** anything about the actual lists or about conjecture 4. C4.22: a yes to (Q) contradicts nothing;\n"
"  the conditional route still needs Proposition E and the Orthogonal Vectors conjecture; the proving side needs an\n"
"  algorithm, and C4.24 closes \"WQ as quantified\" under that conjecture. C4.5's conditional verdict now has the size bound\n"
"  at every base, and stays a conditional statement about one route.\n"
"- **Who re-derived what.** Referee A followed all 619 lines. The third reading (written before it opened A or B) checked the\n"
"  quantifier structure, every exponent gap, the s = 1 chain and, at the director's request, §4 line by line (its §8); its two\n"
"  constant corrections there (the determinant bound at line 347 is below 1/2, not 1/4; 12^(1/3) is rounded up to 3) change\n"
"  nothing. Referee B re-derived §5, §7, the one-digit case of §3 and §2, §4 and §6 at the level of exponents and o(1)\n"
"  bookkeeping, in about 13 minutes for 619 lines, and says its verdict should be weighed with that; A's exact recomputation is\n"
"  the deeper check. The third reading's verdict is conditional on C4.25's two lemmas (now checked twice) and C4.21 §§1–2.\n"
"- **Tests** (ingredients only; 0 failures; mutants fail). Referee B's exact maxima of |X|·|Y| over closed rectangles at s = 1\n"
"  for every b ≤ 200, s = 2 for b ≤ 24, s = 3 for b ≤ 9: largest ratio to b^(1/3)·B 0.9622 at (168, 1) (a 446 × 2 rectangle), so\n"
"  K ≥ 0.97 is forced by data; no drift upward is visible at s = 1. B's lemma tests: the §2 class count on 11,428,481 cases\n"
"  (the mutant without 3^ω fails 1,297,546 times), the identity (4), the §6 slope, the selector with weights ≤ 4^ω, the cited\n"
"  quadratic count, all 0 failures with mutants failing; its two-column test of (2) has little power (largest ratio 0.0135).\n"
"  Referee A: two-column fibres, the §2 and §3 counts, the selector at bases up to 510510, the grid step at 20,579 pairs, 0\n"
"  failures. None tests K.\n"
"- **Slips and breaches.** Of the text: A's five, B's four (wording; letters reused with different meanings), none changing a\n"
"  statement. Referee A ran two one-second computations on ivory (a cross-check and its constants), looked at two runs before\n"
"  their due times and read the clock while waiting; referee B wrote two clock times by hand before reading them (corrected\n"
"  within a minute).\n"
"\n"
f"## C4.25 Conjecture 4 at e = 1: the size bound for b ≥ 210 and s ≥ 8 with constant 1000, at every number of distinct prime factors and with no further condition on B ({CH(172)}; NEITHER a proof NOR a refutation of conjecture 4) {SRC(172, 'uniform-columns')}\n"
"\n"
"- **Limits first.** No instance is within computational reach (B ≥ 210⁸ ≈ 3.8·10¹⁸): the theorem is tested on no data, only its\n"
"  lemmas (the covering lemma, the counts of §3, the gcd identities, (6), the constants). Nothing for s ≤ 7. Not conjecture 4,\n"
"  nothing about the actual lists. `Uniform.lean` holds five auxiliary lemmas (`proportional` assumes the whole exclusion step).\n"
"  Not in Lean.\n"
f"- **The statement** (referee A's sentence; B's agrees): for every integer base b ≥ 210 and block length s ≥ 8, every {OBJ},\n"
"  has |X|·|Y| ≤ 1000·b^(1/3)·B, at every number of distinct prime factors of b and with no further condition on B. By-product:\n"
"  m ≤ 75·b^(1/3)·B for two columns. With C4.21 at S = 1 alone (32000·F, F ≤ 3/2 below 210): 48,000 for every b ≥ 2, s ≥ 8. The\n"
"  junction: with C4.23 and C4.26 the bound holds at every base and every block length with constant max(1000, K) (see C4.26).\n"
"- **Checks.** Referee A: 377 exact constant checks (worst margins at b = 210, s = 8), 32,490 gcd checks, (6) on 413,248 window\n"
"  triples, 2,119 quadratics, the covering lemma exhaustively for small cases, 0 failures; A ran no mutants (its own slip).\n"
"  Referee B: 27 chain inequalities at b = 210 to 9699690, s = 8, 9 (mutants s = 7, b = 30, b = 6 fail); its first larger run\n"
"  never started (a missing execute bit), the restarted one finished: the covering lemma on 8,315 cases, §3 on 3,978 quadratics,\n"
"  real windows at (30, 2) on 48.0 million triples and at (210, 1) on 44.2 million, 0 failures, mutants failing (for example the\n"
"  flat-triple mutant 1,207 times on quadratics); the case (210, 2) was cut at its time limit and is untested; its flat-triple\n"
"  check on real quadratics met no flat triple and so has no power there.\n"
"- **Slips and breaches.** Of the text: A's S1 to S4, B's five; none changes a statement or constant. Referee B wrote two clock\n"
"  times by hand before reading them (overwritten within minutes) and read the busy count twice in a call that also copied files.\n"
"\n"
f"## C4.24 Conjecture 4, the proving side: under the Orthogonal Vectors conjecture the hypothesis WQ of Theorem K is false at e = 1 even with the mask fixed to {{1}} or with the suffix fixed to y = b, at growing bases ({CH(170)}; NEITHER a proof NOR a refutation of conjecture 4) {SRC(170, 'query-barrier')}\n"
"\n"
"- **Limits first.** Conditional on the Orthogonal Vectors conjecture (deterministic form), like everything on this side.\n"
"  Theorem K (C4.3) stays a true implication; only its hypothesis is refuted, conditionally. A query restricted to the join's own\n"
"  classes, to alive suffixes (every gadget suffix has a repeat in E(y)) or to large arrays (the gadgets have |A| ≤ 2^d, far\n"
"  below b²·4^b) is untouched. Every pair of both gadgets fails the join test, so they say nothing about actual lists; nothing\n"
"  about the truth of conjecture 4; consistent with C4.22 (which concerns (Q) and the output-paying bound; this concerns WQ's\n"
"  per-query cost with zero output). Not in Lean.\n"
"- **The statement** (referee A's sentence): \"Under the Orthogonal Vectors conjecture (deterministic form), the hypothesis of\n"
"  Theorem K (`W3/C4-PROVE.md` §3.4 …) is false, and stays false when every query has the mask {1}, or when every query has the\n"
"  suffix y = b; the bases used grow with the dimension (b = 3c² + 9 with c ≈ 10d, resp. b = 40d + 102), e = 1, and the arrays\n"
"  have at most 2^d ≤ N entries.\" Each restriction gives a deterministic N^(2−δ₀/2)·polylog algorithm for Orthogonal Vectors in\n"
"  dimension C·log₂ N for every fixed C.\n"
"- **Checks.** Referee A: gadget 1 on every pair for d = 1 to 4 (340 pairs) and 288 random pairs at d = 6, 8; gadget 2 on every\n"
"  pair for d = 1 to 7 and 400 random pairs at d = 12; mutants break the answers. Referee B: 5,460 pairs (restriction 1, d = 1\n"
"  to 6) and 1,398,100 pairs (restriction 2, d = 1 to 10), 0 failures; three mutants fail (147, 142, 106 times).\n"
"- **Slips and breaches.** One citation slip: §3 cites C4.1's convention where `W3/C4-PROVE.md` §1 is meant (B); A's S1 to S4\n"
"  (wording). Referee B looked at its run before the due time (twice).\n"
"\n"
f"## C4.23 Conjecture 4 at e = 1: the size bound for 2 ≤ b ≤ 209 and every block length s ≥ 1 with constant 1000 (the chain gives 933) ({CH(168)}; NEITHER a proof NOR a refutation of conjecture 4) {SRC(168, 'short-windows')}\n"
"\n"
"- **Limits first.** A bound on the size of rectangles with equal windows, not conjecture 4 and nothing about the actual lists.\n"
"  The claim is empty where (b − 1)·b^s ≤ 1000·b^(1/3) (s ≤ 10 at b = 2, s ≤ 2 at b = 7 to 13, s = 1 at b = 14 to 63; referee A's\n"
"  list); the theorem as a whole is tested only where rectangles can be enumerated (referee B's exhaustive maxima).\n"
"  `Short.lean` holds three auxiliary inequalities; their links to the proof are hypotheses. Not in Lean.\n"
f"- **The statement** (referee B's sentence; A's agrees): for every base 2 ≤ b ≤ 209 and every block length s ≥ 1, every {OBJ},\n"
"  has |X|·|Y| ≤ 1000·b^(1/3)·B (the chain gives at most 933·b^(1/3)·B on this range). The \"cited consequence\" in the notes\n"
"  (pinned e = 1 at b ≥ 210 with at most two prime factors) is C4.21's result, not new. The junction: with C4.25 and C4.26 the\n"
"  bound holds at every base and every block length with constant max(1000, K) (see C4.26).\n"
"- **Checks.** Both referees re-derived every step and constant. Referee A: the selector on 202,522 column sets, 530,093 tests\n"
"  of (2) at exact windows (worst 0.60), 0 violations. Referee B: exact maxima at all 265 pairs (b, s) within reach (s = 1 every\n"
"  b ≤ 209; s = 2, b ≤ 30; s = 3, b ≤ 12; and further small cases), no violation of 1000·b^(1/3)·B and none even of\n"
"  1·b^(1/3)·B; largest ratio 0.962 at (168, 1) (a 446 × 2 rectangle); the mutant constant 0.5 fails, so the comparison can fail.\n"
"  B's lemma tests: (1) on every column pair at 26 (b, s), (2) on every prefix pair with d ≥ 400 at 20 (b, s), the selector on\n"
"  8,738,298 column sets, 0 failures, mutants failing; its test of uniqueness at one slope has no power (its mutant did not fail).\n"
"- **Slips and breaches.** Three wording slips (B). Both referees ran a one-second script on ivory (A an integer loop, B a\n"
"  constants script and a syntax-only compile); B tried one bounded waiting call, which the harness declined.\n"
"\n")
t = get(E); i = t.index("## Z12.6 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.26, C4.25, C4.24, C4.23 inserted at the top", "times": 1})
SUP = f"[{DAY}: superseded as size bounds by C4.23, C4.25, C4.26 (contributed): every base, every block length; its lemmas remain as tools; nothing in it is contradicted] "
t = get(E)
for a, z in [("## C4.21 ", "## C4.22 "), ("## C4.20 ", "## C4.19 "), ("## C4.19 ", "## C4.18 "), ("## C4.18 ", "## C4.17 ")]:
    ia = t.index(a); iz = t.index(z, ia); seg = t[ia:iz]
    o = "- **Limits first"; assert seg.count(o) == 1, (a, seg.count(o))
    seg = seg.replace(o, "- " + SUP + "**Limits first", 1); t = t[:ia] + seg + t[iz:]
    LOG.append({"file": E, "line": t[:ia].count("\n") + 1, "old": o, "new": SUP, "times": 1})
files[E] = t
rep(E, "Nothing here gives an algorithm or a lower\n  bound for the pinned statement.",
       f"Nothing here gives an algorithm or a lower\n  bound for the pinned statement. [{DAY}: the size bound with an absolute constant now holds at every base, constant max(1000, K)\n  (C4.23, C4.25, C4.26, contributed); this stays a conditional statement about one route, under its two modelling assumptions.]")
rep(E, "  **WQ is the open kernel of the dense regime.**",
       f"  **WQ is the open kernel of the dense regime.** [{DAY}: under the Orthogonal Vectors conjecture WQ fails at e = 1 even with the mask\n  fixed to {{1}} or the suffix fixed (C4.24, contributed); the implication stays true.]")
rep(E, "- **Limits first, and a correction.** Neither (Q) nor (Q_S) decides conjecture 4.",
       "- **Limits first, and a correction.** Neither (Q) nor (Q_S) decides conjecture 4 [2026-12-26: consistent with C4.24].")

PP = "PUBLIC/publish.py"
rep(PP, '    "contrib-checks/pr168/", "contrib-checks/pr170/", "contrib-checks/pr172/", "contrib-checks/pr174/", "contrib-checks/compile-2026-12-26c/", "contrib-checks/ASSIGNMENTS-2026-12-26c.md",   # third batch of 2026-12-26: under check\n', "", log=False)
rep(PP, '"C4.21", "C4.22", "Z12.6", "F12S.23"', '"C4.21", "C4.22", "Z12.6", "C4.23", "C4.24", "C4.25", "C4.26", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "third-batch exclusion line removed; IDs C4.23-C4.26", "times": 1})

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.22;", "- **Separated families (C4.5–C4.26;")
rep(RM, "whole rectangles are open (the statements (MF) and (F0), composite bases, s = 1);",
        "whole rectangles were open until the contributed results at the end of this paragraph;")
rep(RM, "The bound is now proved for every rectangle with at least two\n"
        "  columns at every base for block lengths s ≥ 8, with constant 1000·(3/2)^max(0, ω(b) − 2) once b^s ≥ 2⁶⁰·b^(19/3) and 32 times\n"
        "  that below (C4.21, contributed; at the program's parameters every base with e = 1 from 82 on, with the smaller constant from\n"
        "  152 on), after C4.19 (prime bases) and C4.20 (two prime factors); it is tested on no data, its constant grows with the number\n"
        "  of prime factors, and short blocks and the conjecture itself are open. No",
        "The bound is now proved for every rectangle with at least two\n"
        "  columns at every base and every block length (C4.23, C4.25, C4.26, contributed; written, each checked twice or three times;\n"
        "  not in Lean): constant 1000 at 2 ≤ b ≤ 209 and at b ≥ 210 with s ≥ 8, so at every pinned parameter, and an absolute K that\n"
        "  the proof does not determine in the strip b ≥ 210, 1 ≤ s ≤ 7; nothing at b ≥ 210 is tested on data, and it decides nothing\n"
        "  about conjecture 4. No")

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("- **(e) Claims and checks.**"); z = t.index("In work here since 2026-12-26: existence at odd admissible prime powers", a)
z2 = t.index("Pull requests 46 to 166 are checked and recorded; every\n  claim up to issue 165 was delivered and is closed,", a)
files[OP] = t[:a] + "- **(e) Claims and checks.** No claim is open; under check: nothing. " + t[z:z2] + \
    "Pull requests 46 to 174 are checked and recorded; every\n  claim up to issue 173 was delivered and is closed," + t[z2 + len("Pull requests 46 to 166 are checked and recorded; every\n  claim up to issue 165 was delivered and is closed,"):]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "(e) under-check sentence", "new": "no claim open; under check nothing; 46 to 174; issue 173", "times": 1})
rep(OP, "  s < 8; tested on no data (`contrib/lumen/column-fibres/`; `EXPERIMENTS.md` C4.21).\n",
        "  s < 8; tested on no data (`contrib/lumen/column-fibres/`; `EXPERIMENTS.md` C4.21).\n"
        "- **The size bound at e = 1 for 2 ≤ b ≤ 209 and every block length** (contributed by Lumen, pull request 168, checked twice here:\n"
        "  `contrib-checks/pr168/`): |X||Y| ≤ 1000·b^(s+1/3) for every (W\\*) rectangle with at least two columns; a bound on rectangles,\n"
        "  nothing about the actual lists (`contrib/lumen/short-windows/`; `EXPERIMENTS.md` C4.23).\n"
        "- **WQ is hard even when restricted** (contributed by Lumen, pull request 170, checked twice here: `contrib-checks/pr170/`):\n"
        "  under the Orthogonal Vectors conjecture the hypothesis of Theorem K fails at e = 1 even with the mask fixed to {1} or the\n"
        "  suffix fixed; conditional, and the implication stays true (`contrib/lumen/query-barrier/`; `EXPERIMENTS.md` C4.24).\n"
        "- **The size bound at e = 1 for b ≥ 210 and s ≥ 8, free of the number of prime factors** (contributed by Lumen, pull request\n"
        "  172, checked twice here: `contrib-checks/pr172/`): constant 1000 with no further condition on B; tested on no data, nothing\n"
        "  for s ≤ 7 (`contrib/lumen/uniform-columns/`; `EXPERIMENTS.md` C4.25).\n"
        "- **The size bound at e = 1 for block lengths 1 to 7 at every base** (contributed by Lumen, pull request 174, checked three\n"
        "  times here: `contrib-checks/pr174/`): an absolute constant K that the proof does not determine; non-effective. With 168 and\n"
        "  172: every base and every block length, constant max(1000, K) (`contrib/lumen/short-periods/`; `EXPERIMENTS.md` C4.26).\n")
rep(OP, "   per-suffix window query at cost |A|^(1−δ₀) + output), which would give the pinned bound on every input with M ≥ b²·4^b. On",
        "   per-suffix window query at cost |A|^(1−δ₀) + output), which would give the pinned bound on every input with M ≥ b²·4^b; under\n"
        "   the Orthogonal Vectors conjecture WQ as quantified fails, and so do its two restricted forms with the mask or the suffix\n"
        "   fixed (C4.24). On")
rep(OP, "2. **The size bound for rectangles at e = 1 where our route stops** (P16 and P17; 2(g), 4). It stands at every base for\n"
        "   s ≥ 8 with constant 1000·F, F = (3/2)^max(0, ω(b) − 2), for long blocks (b^s ≥ 2⁶⁰·b^(19/3); C4.21, contributed), after C4.19\n"
        "   and C4.20. Wanted: the short blocks (P17, claimed) and a constant free of the number of prime factors.",
        "2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length (C4.23, C4.25,\n"
        "   C4.26, contributed; P16 and P17 answered). What is open and worth most on this line, in this order: (i) **an explicit constant\n"
        "   in the strip b ≥ 210, 1 ≤ s ≤ 7** (make the contradiction argument of C4.26 effective, or extend C4.25's argument below\n"
        "   s = 8); (ii) **a Lean proof of the size bound in a range** (C4.23's chain is explicit at 2 ≤ b ≤ 209; its three inequalities\n"
        "   are compiled, the links are not); (iii) on the proving side, **a query statement that C4.24 leaves open** (restricted to the\n"
        "   join's own classes, to alive suffixes or to large arrays), since WQ as quantified is closed under that conjecture. None of\n"
        "   this decides conjecture 4, which stays the one open conjecture of the twelve.")
P16o = OP
t = get(OP); a = t.index("- **(P16) "); z = t.index("- **(P17) ", a); z2 = t.index("- **(a) Conjecture 12: settled", z)
files[OP] = t[:a] + (
    "- **(P16) The size bound at e = 1 at bases with three or more distinct prime factors: answered** (contributed, C4.25 and C4.26):\n"
    "  for s ≥ 8 with constant 1000, free of the number of prime factors (C4.25, b ≥ 210; C4.23 below); for s ≤ 7 with the absolute\n"
    "  constant K that C4.26 does not determine (conjecture 4, 2(g); definitions: `W3/C4-Q.md` §1, `W3/C4-M8.md`, `W3/C4-M16.md`).\n"
    "- **(P17) The size bound at e = 1 for short blocks: answered** (contributed, C4.23 and C4.26): constant 1000 at every b ≤ 209\n"
    "  and every block length (C4.23), so at every pinned base; beyond 209 at s ≤ 7 only the undetermined K (C4.26). What stays:\n"
    "  an explicit constant in the strip b ≥ 210, 1 ≤ s ≤ 7 (high-value item 2).\n") + t[z2:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "P16, P17 bodies", "new": "P16, P17 answered (two items, in place)", "times": 1})
rep(OP, "Open: (M) at e = 1, where the bound is proved only inside one\n    fibre",
        f"[{DAY}: (M) at e = 1 and (MF) now hold at every base and every block length with constant max(1000, K), K undetermined\n    in the strip b ≥ 210, 1 ≤ s ≤ 7 (C4.23, C4.25, C4.26, contributed); what follows is the state before them.] Open: (M) at e = 1, where the bound is proved only inside one\n    fibre")
rep(OP, "`W3/C4-M16.md`, `W3/C4-M17.md`.)", "`W3/C4-M16.md`, `W3/C4-M17.md`; contributed: `contrib/lumen/short-windows/`, `uniform-columns/`, `short-periods/`, `query-barrier/`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "- [P] **(Q_S) and large all-pass rectangles as a route to refute conjecture 4 (C4.22).**",
    "- [P] **Supplying WQ as quantified, or with the mask or the suffix fixed, as the proving route through Theorem K (C4.24).**\n"
    "  Under the Orthogonal Vectors conjecture each form gives a subquadratic Orthogonal Vectors algorithm, so none can be supplied\n"
    "  unless that conjecture fails; a query restricted to the join's own classes, alive suffixes or large arrays is not touched.\n"
    "  Contributed, checked twice (`contrib-checks/pr170/`).\n"
    "- [P] **(Q_S) and large all-pass rectangles as a route to refute conjecture 4 (C4.22).**")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.23–C4.26 recorded (contributed by Lumen, pull requests 168, 170, 172, 174; each written, checked twice, 174 three times, not in Lean): the size bound at e = 1 at every base and every block length, constant max(1000, K), K undetermined in the strip b ≥ 210, s ≤ 7 (1000 at every pinned parameter); WQ OV-hard even restricted (conditional). Conjecture 4 open both ways.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 141):** C4.23 (168), C4.24 (170), C4.25 (172), C4.26 (174, with the junction) recorded: the size bound at every base and block length "
    "with constant max(1000, K); WQ OV-hard even restricted; pointers in C4.18–C4.21, C4.5, C4.3, C4.22; README, OPEN, DEAD-ENDS; the third batch's exclusion removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 141 done).** C4.23–C4.26 recorded; pointers in C4.18–C4.21, C4.5, C4.3, C4.22; README (two\n"
    "  sentences), OPEN (1(e), four contributed lines, block items 1 and 2, P16, P17, 2(g)), DEAD-ENDS (one item); exclusion line of the\n"
    "  third batch removed; log `RECORDER-SCRATCH/clerk-2026-12-26f.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r141_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
