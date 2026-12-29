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
DAY = sys.argv[2]
PTR = {
 "## C4.49 ": f"[{DAY}: the continued draw on the same proposal tree and its identity with the killed draw at every cut are proved in Lean (C4.51); the passage left open here (\"the draw continued without killing\") is delivered except for the root average, which no theorem states]",
 "## C4.47 ": f"[{DAY}: the continued draw on the same proposal tree and its identity with the killed draw at every cut are proved in Lean (C4.51); its point (i) is delivered except for the root average, which no theorem states]",
 "## C4.44 ": f"[{DAY}: the reference-law inputs and the continued draw used in its §3.1 and §3.2 are proved in Lean (C4.50 as finite counts, C4.51 per lower root); the drift itself is not]",
 "## C4.40 ": f"[{DAY}: its interval estimate still rests on the top-string domination of C4.36 §4, which C4.50 does not put into Lean]",
 "## C4.37 ": f"[{DAY}: its block constants at A = 9 satisfy the size conditions of C4.50; C4.51's conditions hold there from p = 4521 (13559 for the rate bound over the whole block)]",
 "## C4.36 ": f"[{DAY}: its §4 counts, display (3), the two elementary estimates for single letters and repeats and the two reference-law sentences of §5.1 are proved in Lean as finite counts (C4.50), the top-string domination itself is not; its draw without killing, the dropping of the last pair's survival and the single-exponential bound of §6 per lower root are proved in Lean (C4.51)]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 6
files[E] = "\n".join(lines)

C51 = (
"## C4.51 Conjecture 4, the draw of C4.36 continued without killing, its identity with the killed draw at every cut, the inequality that drops the last pair's survival, and the comparison of two adjacent depths per lower root with the signed integrand of C4.36's §6, in Lean (contributed by Lumen; pull request 236, issue 235; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/continued-draw/`, merged `5d78b8d1`; checks `contrib-checks/pr236/CHECK-A.md`, `CHECK-B.md`; Lean compile `contrib-checks/compile-2026-12-29b/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-29b.md`)\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified (45 public theorems, namespace `Lumen.Continue`,\n"
"  all on the three standard axioms; no `sorry`; no primality hypothesis anywhere); built on C4.47 and C4.49; statements\n"
"  audited twice against the recorded text. Both referees: no error, no gap in what is claimed, no counterexample, no\n"
"  hypothesis that nothing satisfies, no difference from the recorded text. The comparison holds PER LOWER ROOT.\n"
"  Conjecture 4 is decided by nothing here. **Must not be read as:** that the root average, the density bound of §5.1, the\n"
"  centre move, the Taylor step, the drift (4), (5), the recurrence (6), the bound on the exceptional mass, §7, the chain or\n"
"  conjecture 4 is in Lean or advanced by this.\n"
"- **The statement.** The continued draw (`run`) is defined on the proposal tree of C4.47's killed draw, each letter\n"
"  uniform among the spare letters of its bin, the cube after the square, with no cap kill; it has mass one from a legal\n"
"  start with room 2h, in particular from a retained prefix when ⌊p/2⌋ + 2h + 1 ≤ p (`normalized`, `retained`; the\n"
"  condition is sharp: the example at p = 3 has mass 0); for every payoff, cut and start, the continued draw with the\n"
"  survival indicator after n pairs equals the killed draw through n pairs followed by the continued draw, with the\n"
"  starting mass and no division by a survival probability (`cut_at`, `weighted`); for payoffs of nonnegative real part,\n"
"  dropping the last pair's survival only increases the killed expectation (`drop_last`, `drop_paid`, starts of mass zero\n"
"  included); at each fixed lower root, under ⌊p/2⌋ + 2(n+1) + 1 ≤ p, the long projected expectation of F minus the short\n"
"  one of G (G a function of the shared letters, Re F ≥ 0) is at most the starting mass times the continued expectation of\n"
"  J_n(F − G) (`across`), and for the exponential tests the integrand is exactly J·e^(σtδ)(e^(σtZ) − 1) of C4.36 §6, both\n"
"  signs (`exponential`); each letter's rate is at most 3 over a block of l pairs when 3(⌊p/2⌋ + 2l) ≤ 2p (`at_most_three`).\n"
"- **What it replaces.** C4.36 §3.4's and §5's \"draws without killing\", the second sentence of §6 (\"drop just the last\n"
"  pair's survival requirement from the positive term\") for every payoff of nonnegative real part, and the\n"
"  single-exponential bound of §6 per lower root. This is the passage both reports on pull request 228 and both on 232\n"
"  listed as open.\n"
"- **Points for the record.** (i) `across` holds PER LOWER ROOT; that its two sides, averaged over the roots, are C4.47's\n"
"  `drawn` at the two depths for a general payoff is true by unfolding and stated by no theorem of this pull request\n"
"  (C4.49's `average` is for the payoff 1). (ii) The bound 3^(2n) of C4.36 §5.1 on the density of the first n pairs\n"
"  relative to two independent ordinary words is NOT a Lean statement: only the rate bound 3 per letter is, and nothing\n"
"  joins it to the classes of C4.50. (iii) The record's \"at least p − 1 − ⌊p/2⌋ choices\" becomes the explicit hypothesis\n"
"  ⌊p/2⌋ + 2h + 1 ≤ p; with h = n + 1 it holds for all p ≥ 3205 at n = 800 and p ≥ 4521 at n = 1129; the rate bound holds\n"
"  over n pairs from p = 9597 and 13545, over n + 1 pairs for all p ≥ 9611 and 13559; all follow from C4.49's\n"
"  20(n+1) ≤ p, so they hold on the recorded ranges (written arithmetic, recomputed exactly by both). (iv) `across` is a\n"
"  one-sided inequality on real parts; nothing in it uses the centre move. (v) Measured, exact rationals, own programs:\n"
"  referee B, `cut_at` at 904 cuts (391 starts above the cap, 275 illegal starts, 146 with a crossing inside the cut),\n"
"  `drop_last` in 416 cases (strict in 186), `across` at 565 roots (both splits, composite p = 15, R up to 6; strict at\n"
"  80), `old_value` an equality at all 565; referee A, `cut_at` 888, `weighted` 496, `drop_last` 257, `old_value` 184,\n"
"  `normalized` 207; every mutant of both failed; the notes' survival values at p = 9 and 11 reproduced. (vi) The\n"
"  contributed `check.py`: its two constructions of the free law are a real test, one comparison is circular, its\n"
"  \"killed\" law is not built from the per-letter kill rule, and it has no lower roots, so it does not exercise `across`.\n"
"\n")
C50 = (
"## C4.50 Conjecture 4, the reference-law inputs of C4.36's §4 and §5.1 as finite counts in Lean: the ordinary and narrow classes, the offset event, the bounds on single letters and repeats, and the loss from disjointness and avoidance (contributed by Lumen; pull request 234, issue 233; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/narrow-words/`, merged `64ead7aa`; checks `contrib-checks/pr234/CHECK-A.md`, `CHECK-B.md`; Lean compile `contrib-checks/compile-2026-12-29b/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-29b.md`)\n"
"\n"
"- **Limits first.** Proved in Lean, contributed, as finite counts; compiled here unmodified (36 public theorems, namespace\n"
"  `Lumen.Narrow`; 31 on the three standard axioms, `recover` and `later` on `propext` alone, `expand`, `split_bound`,\n"
"  `scale` on `propext` and `Quot.sound`; no `sorry`; the files import `Lifts` of C4.36's folder only); statements audited\n"
"  twice against the recorded text. Both referees: no error, no gap in what is stated, no counterexample, no hypothesis\n"
"  that nothing satisfies, no difference from the recorded text. The top-string domination of C4.36 §4 is NOT in Lean.\n"
"  Conjecture 4 is decided by nothing here. **Must not be read as:** that the top-string domination, the identification\n"
"  with the path law, the density of the draw relative to two reference words, the offset mass under the draw, the last\n"
"  letter and (5), the double hit, §5.2, the drift (4), the recurrence (6), the chain or conjecture 4 is in Lean or\n"
"  advanced by this.\n"
"- **The statement** (b = pR, p and R positive and coprime where said, digits read from the units, zero kept): the\n"
"  ordinary class modulo R^n below b^n has p^n words and a narrow class modulo R^(n+1) has p^n/R ± 1 (strict on both\n"
"  sides, empty classes included; `counts`, needing only R > 0); for a target C modulo R^(n+1) the next offset is unique,\n"
"  its letters are s + R·i, its event is exactly the narrow class of C − b^n·s, of proportion R^(−1)(1 ± R/p^n)\n"
"  (`unique_offset`, `completion`, `prescribed`, `offset_mass`); given the offset, the prefix is exactly uniform on that\n"
"  narrow class, for every predicate on the prefix, carries included (`fibres`); a prescribed letter at a position and a\n"
"  repeat at a pair of positions have probability at most 1/p in an ordinary class at every length (`ordinary_tests`) and\n"
"  at most 4/p in a narrow or conditioned class under four size conditions `Windows` (`narrow_tests`,\n"
"  `conditioned_tests`); `Windows` holds at (n, k, t) = (800, 8, 80) exactly for R ≤ p^8 and, for every A with R ≤ p^A, at\n"
"  k = A + 1, t = (A+1)k + A + 2, n = (A+1)t + A + 10 (`fixed_windows`, `growing_windows`; at A = 9: 10, 111, 1129, the\n"
"  block constants of C4.37 §2.1); internal repeats cost at most C·n²/p, avoidance of a set F at most C·n·|F|/p, and for a\n"
"  narrow and an ordinary word the loss from disjointness and avoidance of at most n letters is at most 6n²/p of the whole\n"
"  product, with nothing divided by the size of the restricted sets (`internal`, `avoidance`, `product_loss`).\n"
"- **What it replaces.** C4.36 §4's counts, its display (3), its two elementary estimates in their use for single letters\n"
"  and repeats, and §5.1's two reference-law sentences; the same at C4.37's block lengths and in the low-sampler notes\n"
"  §3.1 (C4.44).\n"
"- **Points for the record.** (i) The Lean bounds REPLACE the top-string domination of C4.36 §4 (\"the top 80 digits are\n"
"  dominated by three times the uniform law\"); the domination itself is not in Lean; neither referee found a later use of\n"
"  it in C4.36 §5 to §6.2, C4.37 §2.1 or the low-sampler notes; referee A found one in C4.40's interval estimate\n"
"  (`own-window` §3), which stays written. (ii) `fibres` gives the law of the prefix given the offset, not the joint law of\n"
"  prefix and last letter (not needed by the reference sentences). (iii) No Lean statement links these classes to the\n"
"  weighted path process, and the identification of the digit with that of C4.47's files is written. (iv) The division to\n"
"  probabilities and \"6n²/p when |F| ≤ n\" are written specialisations; 6n²/p needs the narrow word first (9n²/p\n"
"  otherwise; `clean` is symmetric, so either slot may carry the offset). (v) `Windows` at (800, 8, 80) covers R ≤ p^7,\n"
"  p^(15/2) and R² ≤ p^15, not A = 9 at n = 800; t = 79 fails at R = p^8. (vi) Measured (referee B, exact, own program):\n"
"  ordinary atom ratio exactly 1; under `Windows` the narrow ratios are at most 105/104; the bound 4 fails only where\n"
"  `Windows` fails (smallest case p = 5, R = 3, n = 1, ratio 5); 1,282,665 equalities for `fibres`; the notes' three\n"
"  numbers reproduced; this also settles the narrow repeat constant at positions n − 80 to n − 9 that check B of pull\n"
"  request 204 had left unverified. (vii) All six mutants failed where they can; one of the coordinator's (the restricted\n"
"  sets as denominator) cannot fail where the bound is at least 1. (viii) The contributed `check.py` is partly vacuous\n"
"  (its product check cannot fail in its one case; the narrow bound asserted in three cases; one part an identity).\n"
"\n")
t = get(E); i = t.index("## C4.49 "); files[E] = t[:i] + C51 + C50 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.51, C4.50 above C4.49", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr234/", "contrib-checks/pr236/", "contrib-checks/compile-2026-12-29b/",\n', "")
rep(PP, '"C4.48", "C4.49", "Z12.9"', '"C4.48", "C4.49", "C4.50", "C4.51", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull request 234 ("); b = t.index("pull request 238 (`contrib/lumen/moving-centres/`", a)
files[OP] = t[:a] + "Under check: " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: ", "times": 1})
rep(OP, "nothing about them is recorded before both reports on each are in.", "nothing about it is recorded before both reports on it are in.")
rep(OP, "Pull requests\n  46 to 232 are checked and recorded;", "Pull requests\n  46 to 236 are checked and recorded;")
NB = ("- **The reference-law inputs of C4.36's sections 4 and 5.1 in Lean, as finite counts** (contributed by Lumen, pull\n"
"  request 234, statements audited twice here and compiled: `contrib-checks/pr234/`): the counts of the ordinary and narrow\n"
"  classes, the offset event and its proportion, the prefix uniform on the narrow class given the offset, the bounds 1/p and\n"
"  4/p on single letters and repeats at the recorded block lengths, and the loss 6n²/p from disjointness and avoidance; the\n"
"  top-string domination of section 4 is not in Lean; proved in Lean, contributed, compiled here unmodified; conjecture 4\n"
"  is decided by nothing here (`contrib/lumen/narrow-words/`; `EXPERIMENTS.md` C4.50).\n"
"- **The draw continued without killing, and the comparison of two adjacent depths per lower root, in Lean** (contributed\n"
"  by Lumen, pull request 236, statements audited twice here and compiled: `contrib-checks/pr236/`): the continued draw,\n"
"  its identity with the killed draw at every cut, dropping the last pair's survival for payoffs of nonnegative real part,\n"
"  and per lower root the bound of the long minus the short side by the signed integrand of C4.36's section 6; the root\n"
"  average and the density bound of section 5.1 stay written; proved in Lean, contributed, compiled here unmodified;\n"
"  conjecture 4 is decided by nothing here (`contrib/lumen/continued-draw/`; `EXPERIMENTS.md` C4.51).\n")
rep(OP, "`EXPERIMENTS.md` C4.49).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.49).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
TB = ("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39,\n"
"`from_counts` C4.41, `realize` and `pair` C4.42) and seven steps of C4.36's sections 3 to 7, proved in Lean, contributed,\n"
"compiled here unmodified, statements audited twice against the recorded text: the projection estimate (1) (C4.45), the\n"
"passage through the cutoff weights (C4.46), the identification (2) in its killed form (C4.47), its error summed over the\n"
"recorded families and both signs at one depth above coarse thresholds on ln p (C4.48), the agreement of the killed draws\n"
"at adjacent depths with one depth step of the mass inequality, the exceptional term left as E_j (C4.49), the reference-law\n"
"inputs of §4 and §5.1 as finite counts (C4.50), and the draw continued without killing with the comparison of two adjacent\n"
"depths per lower root (C4.51). Left, in this order: (1) the root average of that comparison and moving the tests' centre\n"
"from the shorter depth to the longer (delivered as pull request 238, under check); (2) the drift (4): the density of the\n"
"first n pairs of the continued draw relative to two reference words (both bounds; in Lean only the rate bound 3 per\n"
"letter), its product with the offset mass and the product loss, the last letter and (5) with the double hit, and §5.2 (a\n"
"bound on the hits of the last pair is claimed, issue 239); (3) (6) to (8) and §6.2 with explicit constants, which bound\n"
"E_j, then the sum of the depth steps of §7 with the starting mass of §2; (4) the transfer estimate of C4.37; then effective\n"
"thresholds and a reading by a person. Conjecture 4 is decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"five analytic(\s+)steps of C4\.36's sections 3, 6 and 7(, | \()C4\.45 to C4\.49", r"seven\1steps of C4.36's sections 3 to 7\2C4.45 to C4.51", t); assert c == 3, c; files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "five analytic steps of C4.36's sections 3, 6 and 7 ... C4.45 to C4.49 (3 places)", "new": "seven steps of C4.36's sections 3 to 7 ... C4.45 to C4.51", "times": 3})
t = get(OP); assert "five analytic" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "five analytic steps of C4.36's sections 3, 6 and 7, C4.45 to C4.49, which decide nothing about conjecture 4;",
        "seven steps of C4.36's sections 3 to 7, C4.45 to C4.51, which decide nothing about conjecture 4;")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
OLD = "pull requests 234, 236 and 238 merged and under check (assignments `contrib-checks/ASSIGNMENTS-2026-12-29b.md`, `-29c.md`; on 234 both reports are in, no error)"
NEW = "pull requests 234 and 236 checked and recorded (C4.50, C4.51), pull request 238 merged and under check (assignments `contrib-checks/ASSIGNMENTS-2026-12-29c.md`)"
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        assert l.count(OLD) == 1
        l = l.replace(OLD, NEW)
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.50, C4.51 recorded (pull requests 234, 236, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the reference-law inputs of C4.36 §4 and §5.1 as finite counts, and the draw continued without killing with the comparison of two adjacent depths per lower root; pull request 238 under check; issue 239 claimed and open; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 169):** C4.50, C4.51 recorded (pull requests 234, 236); pointers C4.36, C4.37, C4.40, C4.44, C4.47, C4.49; OPEN (1(e): pull request 238 alone under check, 46 to 236, two contributed bullets, target B rewritten, \"five analytic steps\" now \"seven steps of C4.36's sections 3 to 7\" in three places), README one clause; pr234/pr236/compile-2026-12-29b exclusion removed, pr238/compile-2026-12-29c kept; LEDGER clause on 234/236/238 made true; plan line 4: pull requests 234 and 236 checked and recorded, 238 under check, issue 239 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r169_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
