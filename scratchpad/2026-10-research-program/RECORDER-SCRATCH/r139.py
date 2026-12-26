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
"## C4.21 Conjecture 4 at e = 1: the size bound for (W\\*) rectangles with at least two columns at EVERY base for block lengths s ≥ 8: |X||Y| ≤ 1000·(32/S)·F·b^(1/3)·B for B = b^s ≥ S¹²·b^(19/3), 1 ≤ S ≤ 32, F = (3/2)^max(0, ω(b) − 2); so 32000·F for every b ≥ 2, s ≥ 8, and 1000·F once B ≥ 2⁶⁰·b^(19/3) (contributed by Lumen; pull request 166, issue 165; written; checked three times here: referee A follows the text and recomputes every constant exactly, referee B starts from the definition with its own programs, a third reading by the referee of our own chain checks every use of our reports; each: PROVED AS STATED; not in Lean (the Lean file holds five auxiliary lemmas, compiled here unmodified, exit 0, no warnings, the three standard axioms); NEITHER a proof NOR a refutation of conjecture 4) (2026-12-26; merged 05:44 UTC; `contrib/lumen/column-fibres/`; checks `contrib-checks/pr166/CHECK-A.md`, `CHECK-B.md`, `CHECK-C.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26b.md`; Lean compile `contrib-checks/compile-2026-12-26b/REPORT.md`)\n"
"\n"
"- **Limits first.** e = 1 and at least two columns only. s ≥ 8 only: nothing for s < 8 (s ≥ 8 is used for bT³ ≤ B in §2, the\n"
"  binding use, and for J ≥ 2); at the program's parameters that is the 30 pinned bases with e = 1 below 82. The constant grows\n"
"  with the number of distinct prime factors: F = (3/2)^max(0, ω(b) − 2) is unbounded as b runs through bases with many prime\n"
"  factors, so the bound is uniform only along families of bounded ω (the primes, ω ≤ 2), NOT the uniform form C4.5's conditional\n"
"  verdict asks for at every base (in general a loss of b^(o(1)), the third reading). The theorem is empty at every size that can\n"
"  be enumerated (m ≤ (b − 1)·B always; at |Y| = 2, S = 1 it says nothing below b ≈ 2·10⁶), so **it is tested on no data**: what\n"
"  was tested is its intermediate statements. The cited steps of our C4.16 to C4.20 reports are used inside their hypotheses,\n"
"  except the Fejér and trapezoid steps of C4.19's report (§1), whose transfer to the combined phase (a weighted sum of up to ω\n"
"  column differences, any real linear coefficient, an arc of half-width b²/B) is stated in one sentence and not written out;\n"
"  the third reading checked it (true), and referee B recomputed the sum over the grid points. Nothing about (MF) in full, the\n"
"  actual lists or conjecture 4. Not in Lean.\n"
"- **The statement** (referee B's sentence; referee A's is the same up to notation): \"For integers b ≥ 2 and s ≥ 8, B = b^s,\n"
"  F = (3/2)^max(0, ω(b) − 2), and real 1 ≤ S ≤ 32 with B ≥ S¹²·b^(19/3): if X ⊂ [B, bB) and Y ⊂ [0, B) are sets of integers with\n"
"  |Y| ≥ 2 such that, for each y ∈ Y, ⌊(xB + y)³/(bB²)⌋ mod B is constant on X (the window condition (W\\*) at e = 1, any\n"
"  constants, no fibre hypothesis), then |X|·|Y| ≤ (32000/S)·F·b^(1/3)·B; in particular ≤ 32000·F·b^(1/3)·B for every s ≥ 8, and\n"
"  ≤ 1000·F·b^(1/3)·B when B ≥ 2⁶⁰·b^(19/3).\" By-product (A): at s ≥ 8 every (W\\*) rectangle with two columns has\n"
"  |X| ≤ 48·F·b^(1/3)·B.\n"
"- **The new steps.** §1, the selector: for every prime p of q = bB/G a column y_p with p ∤ u_(y_p)/G and the weights\n"
"  b/p^(v_p(b)), so that ONE weighted sum of at most ω column differences has gcd with bB exactly G = gcd(bB, 3(y − y₀) over Y),\n"
"  caps included (the place where the first version of C4.20's report had a false identity; here the cap is built into G and\n"
"  q, all three readers say so); the estimate (1): m ≤ 20F·r²/√q + 24r and m² ≤ 4096F²·r²·M with r = √(bB), all of Y in one class\n"
"  modulo M = G/gcd(3, G). §2, two columns: a progression and grid step, then the lowest common denominator T of the offsets\n"
"  with bT³ ≤ B, so both cubes are fixed modulo bT³; the count of simultaneous cube congruences (local fibres at 2, 3 and\n"
"  non-unit targets paid: 3p^(2j) per prime), giving (2): m ≤ 48F·b^(1/3)·B. §3, the assembly: many prefixes (Lemma X3 on a triple\n"
"  of columns, ≤ 133H), few prefixes (Corollary PC″ in the class modulo M, ≤ 946H; clusters and Proposition A2, ≤ 576H) and\n"
"  three exceptions, all ≤ 1000H. Constants: all recomputed exactly by A, 0 failures; closest margins 2π² = 19.74 against 20\n"
"  and Γ/(4F) ≤ 0.952.\n"
"- **What it means inside the line** (the third reading, part 3). Wherever s ≥ 8 it supersedes C4.19 and C4.20: at ω ≤ 2, F = 1\n"
"  and the constant is 1000 from B ≥ 2⁶⁰·b^(19/3) (against 8.9·10²¹ and 1.49·10²⁴ there), with no ceiling on b, and three or\n"
"  more prime factors are included with 1000·F. At the program's parameters it applies from b = 82 (s = 8, constant about\n"
"  17,300 at ω ≤ 2) and gives 1000·F from b = 152 (s = 15); up to 3000 it covers 1,460 of the 1,490 pinned bases with e = 1 and\n"
"  s ≥ 2 (all from 82), 807 of them with constant 1000, and 624 of the 626 with ω ≥ 3 (all but 42 and 66). Still open: the 30\n"
"  pinned bases with e = 1 below 82 (claimed: P17, issue 167), a constant free of ω, (MF) in full, and conjecture 4 itself\n"
"  (nothing about it follows: the line derives no statement about conjecture 4 from (M)).\n"
"- **Tests** (own programs of each reader, from the definition; all 0 failures). Referee A: the selector and one class at\n"
"  1,535,761 sets (exhaustive over pairs where B ≤ 1500, random and structured above); the local two-offset cube count at\n"
"  54,518 cases and the CRT count at 888, both bounds attained (so the mutant 2p^(2j) fails); real two-column window classes,\n"
"  exhaustive at (b, 1) for b ≤ 13, (b, 2) for b ≤ 7 and (6, 3): 451,667 classes, where the mutant \"one class mod D\" fails in\n"
"  220. Referee B: all pairs at (2, 8) and (2, 9), where the mutant of the cube rigidity fails on 168 of 168 and 73 of 74\n"
"  classes; all pairs at (2, 10), (2, 11), (2, 12) (the theorem's range of s; 9.1 million joint classes), the rigidity mutant\n"
"  failing on 2,984 of 2,984; the selector at 1,129,000 sets over 17 bases (exhaustive pairs and triples at eight); at (30, 2)\n"
"  the progression mutant fails 1,040 times and the combined-arc mutant 569 times; Γ ≤ 4F, 2·3^ω ≤ 48F·t and F ≤ t at every\n"
"  2 ≤ b ≤ 10⁶; the constants of (1) far from binding (worst ratios 0.020 and 0.035 to 0.057; within a factor of about 6 at\n"
"  (10, 3), (12, 3)). Reader C: the pinned count (`C/pin.c`). None of these is a test of the theorem, which is empty there.\n"
"- **Lean and the script.** `Fibres.lean` (compiled here unmodified, exit 0, no warnings, the three standard axioms) states the\n"
"  selector identity gcd(G·q, Σ weight·G·a(p)) = G with Σ weight ≤ b², a unit lift (x³ ≡ (x + h)³ mod p^k ⇒ p^k | 3h), and three\n"
"  real inequalities with free variables (`inverse`, `resolution`, `rotation`); it does not state the phase estimate (1), the\n"
"  cube count, §3 or the theorem. `check.py` and `reproduce.sh` were read, not run. The compile report was written by the\n"
"  director from the compiling agent's returned text; its logs are copies.\n"
"- **Slips and breaches.** Of the text (none changes a statement): A's S1 to S5 (the case b = 2, s = 8 ends without its\n"
"  conclusion; a compressed use of F = 1; \"three\" grid points where two suffice; 12B²/M where 8B²/M follows; a crude Σc_p ≤ b²);\n"
"  B's three (PC″ stated for M ≥ 2 and applied at M = 1, where Corollary PC is stronger; a redundant condition; the same b = 2,\n"
"  s = 8 case). Readers: A read the M4 busy count once in the same call as a file copy, then again in a call of its own; C put\n"
"  the compile and the program into one background list, so its recorded PID is the list's.\n"
"\n"
"## C4.22 Conjecture 4, the refuting side: a yes to (Q) contradicts nothing (the pinned bound pays for the output); the counting statement (Q_S) on Proposition F's families: the suffix side is a tree with branching P (Lemma D), forced cases at P = 2 and P = 3, exact counts close to the model; a chain of five lemmas to (Q_S) of which three are open; the line is CLOSED as a route to conjecture 4 (ours; written; one author, one referee with its own programs; a NEGATIVE result about a route and a correction of our own wording; nothing about the truth of conjecture 4; not in Lean) (2026-12-26; author 05:51–06:11 UTC, referee to 06:17 UTC, the author's notes 06:17 UTC; `W3/C4-QD.md`, files `W3/c4qd/`; referee `W3/C4-QD-REFEREE.md`, files `W3/c4qd-ref/`)\n"
"\n"
"- **Limits first, and a correction.** Neither (Q) nor (Q_S) decides conjecture 4. The pinned statement (the referee read the\n"
"  pinned Lean text, `Statements.lean` lines 116 to 122) bounds the cost by C·b^k·(1 + max(|X|, |Y|)^(2−δ) + Z), with Z the number of\n"
"  passing pairs: on an all-pass rectangle Z = |X||Y| and the trivial join meets the bound, so a yes to (Q), at any size,\n"
"  contradicts nothing. (Q) is only a NECESSARY condition for a pointwise reduction from Orthogonal Vectors (Lemma R, C4.4); a\n"
"  refutation needs the Orthogonal Vectors conjecture and a sampler (Proposition E with Theorem I, C4.5), which (Q_S) does not\n"
"  give. **The director's brief for this leg and one line of `PUBLIC/OPEN.md` (the high-value block, 02:15 to 06:13 UTC on\n"
"  2026-12-26) said that (Q) would decide the conjecture: that was wrong, and is corrected.** The line was not closed by a\n"
"  counting obstruction (a forced repeat empties P = 2 only). The counts are at small bases with Z = ∅ and no window. No\n"
"  mutation tests were run by the author. Not in Lean.\n"
"- **Proved [P], refereed** (`W3/C4-QD.md` §2, §3 with its notes). e = 1 forces 0 into the window list. **Lemma D:** on\n"
"  Proposition F's families (b = PQ, gcd(P, Q) = 1, Q^γ | y, 2γ ≥ s) the s low digits of y² are the first s base-b digits of\n"
"  w/P^s; each digit is c_k + Q·a_k with an offset c_k fixed by the parent and a quotient a_k ∈ [0, P) (the same for y³ when\n"
"  3γ ≥ s). **(D1)** with the hypothesis \"P prime, P ∤ 6\" (the referee's one-word repair; false as first written at P = 2, 3):\n"
"  the new P-adic digit moves the quotient bijectively. **(D2)** P = 2 forces a repeat in every E(y), so Y_Z is empty. **(D3)**\n"
"  P = 3 forces y ≡ 2 (mod 3) at level 0 and leaves the cube labels without a free digit. **Lemma BL:** inside a block of up to K\n"
"  levels above level K the labels are affine in the new digits. **Lemma X2** (e = 0, s even): the prefix square list is the\n"
"  s-digit expansion of P^(3s)·j² (a real test only at b = 141: at b = 57 and 60 the samples repeat at most five cases).\n"
"  **Lemma PB** (b ≥ 100): product targets of duplicate-free tuples give less than one entry in the model (the degenerate case\n"
"  of an empty A_i noted).\n"
"- **[computed].** The P-ary suffix tree, exhaustive: the ratio to the model P^d·(b)_(2d)/b^(2d) is 0.40 to 0.56 at P = 3 (seven\n"
"  bases, 57 to 150, to d = s) and 0.68 to 0.72 at P = 5 (three bases), flat after the forced level 0 (ratio 1/3, resp. 3/5);\n"
"  the referee reproduced four entries exactly with its own program (T_d = 118, 108, 3,417, 1,415). Lemma D, (D2), (D3) and BL\n"
"  checked on samples by both. The reading \"freezes as in TL.6\" is [J] on seven and three small bases.\n"
"- **The design and why it closes.** Five lemmas: L1 (the lemmas above) [P]; L2, a P-adic tail law (method: TL.6 transferred,\n"
"  [J]), L3, a window count (Weyl sums against one interval per digit), and L4, the prefix count, are open; L5, the assembly,\n"
"  [P] given the others. For L4 the record has no method that reaches a positive proportion of the labels: the top-digit\n"
"  methods of SL.3, LEAN610.6 and EX.12 reach about (ln b)³/ln ln b labels at best (the referee's wording; the author's \"no\n"
"  method\" is read so). The kill criterion written before the leg (continue only with a chain of at most six lemmas of which\n"
"  at most two are open with a named method; close on a forced repetition or a counting obstruction) is not met in either\n"
"  direction literally; the referee agrees with closing the (Q_S) line as a route to conjecture 4, since even a proof of (Q_S)\n"
"  would not bear on it. Closing does not forbid L2, a P-adic tail law, which would be a result in its own right. The\n"
"  referee's sentence for the record: \"(Q) and (Q_S) do not decide conjecture 4 … The (Q_S) line is closed as a route to\n"
"  conjecture 4.\"\n"
"- **Slips.** The author: one quoting error on the M4 (nothing ran), its first state line nine minutes in, no mutation tests,\n"
"  and a literature sentence from memory, now marked unchecked (in the record Mauduit–Rivat appears only in EX.12; the other\n"
"  work named is in none of our files). The referee: one early look at its run, and a busy count read in a call shared with a\n"
"  file edit (read again on its own before the start).\n"
"\n")
t = get(E); i = t.index("## TB.13 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.21, C4.22 inserted above TB.13", "times": 1})
PTR = f" [{DAY}: for s ≥ 8 superseded by C4.21 (contributed): every base, constant 1000·F from B ≥ 2⁶⁰·b^(19/3)]"
rep(E, "e = 1 only. At most two distinct prime factors. b ≤ 10⁸:", "e = 1 only. At most two distinct prime factors" + PTR + ". b ≤ 10⁸:")
rep(E, "- **What is open, exactly:** bases with three or more distinct prime factors; composite bases above 10⁸ with constant 1000;",
       "- **What is open, exactly:** bases with three or more distinct prime factors; composite bases above 10⁸ with constant 1000" + PTR + ";")
t = get(E); a = t.index("## C4.19 "); z = t.index("## C4.18 ")
seg = t[a:z]; old = "three or more prime factors stay open]"; assert seg.count(old) == 2, seg.count(old)
seg = seg.replace(old, old + PTR); files[E] = t[:a] + seg + t[z:]
LOG.append({"file": E, "line": t[:a].count("\n") + 1, "old": old, "new": old + PTR, "times": 2})

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.20;", "- **Separated families (C4.5–C4.22;")
rep(RM, "(Q) inside one\n  family is the single-entry statement (Q_S), open (the model predicts large rectangles only from about b ≈ 3,000 [J]).",
        "(Q) inside one\n  family is the single-entry statement (Q_S), open (the model predicts large rectangles only from about b ≈ 3,000 [J]); a yes to\n  (Q) contradicts nothing by itself, since the pinned bound pays for the output, and the (Q_S) line is closed as a route (C4.22).")
rep(RM, "At prime bases the bound with an absolute constant (1000) is now\n"
        "  proved for every rectangle with at least two columns when the block length is above an explicit threshold depending on the\n"
        "  base (C4.19; at the program's parameters, every prime base with e = 1 from 193 on), and likewise at bases up to 10⁸ with at\n"
        "  most two distinct prime factors (C4.20; at the program's parameters, every such base with e = 1 from 172 on); the thresholds\n"
        "  lie far above every enumerable set, so this is tested on no data, and bases with three or more prime factors, short blocks\n"
        "  and the conjecture itself are open. No",
        "The bound is now proved for every rectangle with at least two\n"
        "  columns at every base for block lengths s ≥ 8, with constant 1000·(3/2)^max(0, ω(b) − 2) once b^s ≥ 2⁶⁰·b^(19/3) and 32 times\n"
        "  that below (C4.21, contributed; at the program's parameters every base with e = 1 from 82 on, with the smaller constant from\n"
        "  152 on), after C4.19 (prime bases) and C4.20 (two prime factors); it is tested on no data, its constant grows with the number\n"
        "  of prime factors, and short blocks and the conjecture itself are open. No")

OP = "PUBLIC/OPEN.md"
rep(OP, "- **(e) Claims and checks.** Claimed: **P17** (the short pinned cases of the size bound at e = 1), by Lumen, issue 167,\n"
        "  2026-12-26. Under check since 2026-12-26 05:44 UTC, by two referees and a third reading, nothing of it recorded: pull\n"
        "  request 166 (for P16: a size bound at e = 1 at every base for s ≥ 8; its claim, issue 165, was delivered and is closed).\n"
        "  In work here since 2026-12-26: (Q_S), the counting statement behind (Q) of item 2(g), 4 (an assessment; nothing recorded).\n"
        "  Pull requests 46 to 164 are checked and recorded; every\n"
        "  claim up to issue 163 was delivered and is closed,",
        "- **(e) Claims and checks.** Claimed: **P17** (the short pinned cases of the size bound at e = 1), by Lumen, issue 167,\n"
        "  2026-12-26. Under check: nothing. Pull requests 46 to 166 are checked and recorded; every\n"
        "  claim up to issue 165 was delivered and is closed,")
rep(OP, "  (`contrib/lumen/early-loss/`; `EXPERIMENTS.md` TB.13, TL.6).\n",
        "  (`contrib/lumen/early-loss/`; `EXPERIMENTS.md` TB.13, TL.6).\n"
        "- **The size bound at e = 1 at every base for s ≥ 8** (contributed by Lumen, pull request 166, checked three times here:\n"
        "  `contrib-checks/pr166/`): every (W\\*) rectangle with at least two columns has |X||Y| ≤ 1000·(32/S)·F·b^(s+1/3) when\n"
        "  b^s ≥ S¹²·b^(19/3), 1 ≤ S ≤ 32, F = (3/2)^max(0, ω(b) − 2); the constant grows with the number of prime factors; nothing for\n"
        "  s < 8; tested on no data (`contrib/lumen/column-fibres/`; `EXPERIMENTS.md` C4.21).\n")
rep(OP, "It stands with constant 1000 at\n"
        "   prime bases for long blocks (C4.19). Wanted: bases with three or more distinct prime factors (P16); the short blocks and\n"
        "   the nine pinned prime bases below the threshold (P17). It also stands, for long\n"
        "   blocks, at bases up to 10⁸ with at most two distinct prime factors (C4.20).",
        "It stands at every base for\n"
        "   s ≥ 8 with constant 1000·F, F = (3/2)^max(0, ω(b) − 2), for long blocks (b^s ≥ 2⁶⁰·b^(19/3); C4.21, contributed), after C4.19\n"
        "   and C4.20. Wanted: the short blocks (P17, claimed) and a constant free of the number of prime factors.")
rep(OP, "[2026-12-26: a contributed answer, pull request 166, is under check; not recorded]",
        "[2026-12-26: answered for s ≥ 8 with a constant depending on ω, as allowed here (C4.21, contributed); what stays: s < 8 at\n  three or more prime factors, and a constant free of ω]")
rep(OP, "[claimed by Lumen, issue 167, 2026-12-26]",
        "[claimed by Lumen, issue 167, 2026-12-26; C4.21 covers every pinned base with e = 1 from 82 on, so the short pinned cases are\n  the 30 bases with e = 1 below 82]")
rep(OP, "and the block lengths below the thresholds (every\n"
        "    enumerable set among them; at the pinned parameters the 51 composite bases up to 152 with at most two prime factors and the\n"
        "    nine prime bases below 193), where",
        "and the block lengths below the thresholds (every\n"
        "    enumerable set among them; at the pinned parameters the 51 composite bases up to 152 with at most two prime factors and the\n"
        "    nine prime bases below 193) [2026-12-26: for s ≥ 8 all three are covered by C4.21 (contributed) with constant 1000·F,\n"
        "    F = (3/2)^max(0, ω(b) − 2), from b^s ≥ 2⁶⁰·b^(19/3); what is left at e = 1 is s < 8 (the 30 pinned bases below 82) and a\n"
        "    constant free of ω], where")
rep(OP, "*The two open statements:* WQ, and (Q): are there c > 0 and infinitely many bases b with valid lists X, Y\n"
        "    of at least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`? (`W3/C4-PROVE.md`, `W3/C4-REFUTE.md`.)",
        "*The two open statements:* WQ, and (Q): are there c > 0 and infinitely many bases b with valid lists X, Y\n"
        "    of at least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`? (`W3/C4-PROVE.md`, `W3/C4-REFUTE.md`.)\n"
        "    A yes to (Q) contradicts nothing by itself (the pinned bound pays for the output); (Q_S) was assessed and its line closed\n"
        "    as a route to the conjecture (C4.22).")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "- [C] **One class modulo a large modulus at bases with three or more prime factors (C4.20).**",
    "- [P] **(Q_S) and large all-pass rectangles as a route to refute conjecture 4 (C4.22).** They do not bear on the pinned\n"
    "  statement at all: its bound C·b^k·(1 + max(|X|, |Y|)^(2−δ) + Z) pays for the output Z, so an all-pass rectangle of any size\n"
    "  contradicts nothing; (Q) is only necessary for a pointwise reduction from Orthogonal Vectors. As a counting problem (Q_S)\n"
    "  needs three open lemmas, and for the prefix count no method in the record reaches a positive proportion of the labels\n"
    "  (closing is a judgement). `W3/C4-QD.md`, `W3/C4-QD-REFEREE.md`.\n"
    "- [C] **One class modulo a large modulus at bases with three or more prime factors (C4.20).**")

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr166/", "contrib-checks/compile-2026-12-26b/", "contrib-checks/ASSIGNMENTS-2026-12-26b.md",   # second batch of 2026-12-26, under check since 05:44 UTC\n', "", log=False)
C = ["W3/C4-QD.md", "W3/C4-QD-REFEREE.md", "W3/c4qd", "W3/c4qd-ref"]
rep(PP, '("W3/c4m17-aud", "W3/c4m17-aud"),', '("W3/c4m17-aud", "W3/c4m17-aud"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"TL.5", "TL.6", "TB.13", "F12S.23"', '"TL.5", "TL.6", "TB.13", "C4.21", "C4.22", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "second batch exclusion removed; 4 COPY entries (C4.22); IDs C4.21, C4.22", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.21 recorded (contributed by Lumen, pull request 166: the size bound at e = 1 at every base for s ≥ 8, constant 1000·(3/2)^max(0, ω(b) − 2) for long blocks; written, checked three times, not in Lean; tested on no data). C4.22 recorded (ours: (Q) contradicts nothing by itself; (Q_S) assessed, three open lemmas, the line closed; written, refereed once, not in Lean; a correction of our wording). Conjecture 4 open both ways.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 139):** C4.21 (pull request 166, three readings: the size bound at every base for s ≥ 8, constant growing with ω) and C4.22 "
    "((Q) decides nothing by itself; the (Q_S) line closed) recorded; pointers in C4.20, C4.19; README, OPEN, DEAD-ENDS; the second batch's exclusion removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 139 done).** C4.21, C4.22 recorded; pointers in C4.20 (two), C4.19 (two); README (two\n"
    "  sentences), OPEN (1(e), contributed results, block item 2, P16, P17, 2(g)), DEAD-ENDS (one item); 4 COPY entries; exclusion of\n"
    "  the second batch removed; log `RECORDER-SCRATCH/clerk-2026-12-26d.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r139_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
