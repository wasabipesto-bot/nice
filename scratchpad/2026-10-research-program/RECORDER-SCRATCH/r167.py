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
CC = "Lean compile `contrib-checks/compile-2026-12-28d/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-28d.md`"
PTR = {
 "## C4.46 ": f"[{DAY}: its `delta` and `timed` are identified with observed minus the killed draw in C4.47, and its `budget` is discharged for the recorded families in C4.48]",
 "## C4.44 ": f"[{DAY}: the comparison (2) of its §3.1 \"to mass and to the signed potential\" at a growing exponent is proved in Lean in its killed form (C4.47, C4.48), the size conditions through `sufficient` for constants chosen in writing; its §3.2 and §3.3 stay written]",
 "## C4.37 ": f"[{DAY}: the identification (2), in its killed form, and the summed error at A = 9 are proved in Lean (`fixedA`, `timedA`, C4.47; `growing` at n = 1129 above ln p ≥ 1,175,000,000, C4.48); its transfer estimate stays written]",
 "## C4.36 ": f"[{DAY}: its §3.4 (2) is proved in Lean in its killed form with the error ε_i on two ranges (C4.47), and the error summed over its family of tests and both signs at one depth above ln p ≥ 76,140,000 (C4.48); still written in section 3: the passage to the draw continued without killing, §3.1 at its own block length (no longer used); then §4 to §7]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4
files[E] = "\n".join(lines)

C48 = (
"## C4.48 Conjecture 4, the sum of the error of (2) over the recorded families of tests and both signs in Lean, at one depth, above explicit thresholds on ln p, on the original range and with a growing exponent (contributed by Lumen; pull request 230, issue 229; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/signed-sums/`; checks `contrib-checks/pr230/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified (22 public theorems, standard axioms only: 21 on\n"
"  propext, Classical.choice, Quot.sound, `atNine` on none); six modules build on C4.46 alone, `ViaDraw` on C4.47; the named\n"
"  statements audited twice here against the recorded text: no error, no gap, no counterexample, no hypothesis that nothing\n"
"  satisfies, no difference, on the three recorded ranges. Conjecture 4 is decided by nothing here. **Not claimed / must not\n"
"  be read as:** that (6) itself, (7), (8), the delayed summation of §6.2, the drift (4), the comparison of the draws at\n"
"  adjacent depths, mass (§7), C4.44 §3.2 and §3.3's potential argument, any theorem of C4.36, C4.37 or C4.44, the chain, a\n"
"  pinned statement or conjecture 4 is in Lean or advanced; that the thresholds are the record's, sharp, or effective for\n"
"  the whole argument; that the bound holds below them.\n"
"- **The statement** (referee A's section (k), with referee B's): for p ≥ 5 prime, R ≥ 1 prime to p, b = pR, any unit class\n"
"  a₀ < p of the root, s ≤ b, every depth i with ⌈p^(2/5)⌉ ≤ i and 2i ≤ b, |t| ≤ p^(26/100), and EVERY assignment of a\n"
"  test (any arity, finitely many atoms with weights ≥ 0 of total at most one, a deadline per coordinate, either centre\n"
"  λ_i^a or w·∏λ_(min(i, d_q)), λ_j = 1 − 2j/b) to each of the R(s+1) + R^n + R^(n+1) + b^40 indices: the sum over all\n"
"  indices and both signs of the absolute differences between the cutoff-weighted expectation of exp(±t(H_i − u_i)) on the\n"
"  original roots and on the path with the two top words independently refreshed is at most p^(−i/(1000N)), when either\n"
"  N = 1, R² ≤ p^15, n = 800, m = ⌊i/100⌋, 1 ≤ l ≤ 801, ln p ≥ 76,140,000 (`original`) or N = A + 1, R ≤ p^A, any n,\n"
"  m = ⌊i/(100(A+1))⌋, 1 ≤ l ≤ n + 1, ln p ≥ 10⁴·(A+1)²·(n+46) (`growing`; 1,175,000,000 at A = 9, n = 1129 = `block 9`).\n"
"  With C4.47 the same for observed minus the killed draw at the temperatures t_j = p^(1/4)·(1 + K/b)^(s−j),\n"
"  0 ≤ K ≤ (ln p)/100 (`signed_original`, `signed_variable`, `schedule_ok`). `sufficient`: with X = ln ln p, the growing\n"
"  row's size condition and K ≤ (ln p)/100 follow from (A+1)^10 ≤ M·X, (640100 + 4096·C)^5·M³ ≤ X², K ≤ exp(C·n²).\n"
"- **What it replaces.** The error term of (2) as C4.36 uses it for the potential (the charge 2ε in its (6)), the same at\n"
"  C4.37 §2.1 at A = 9, and the \"sum over signed tests\" of C4.44 §3.1 with e_i = p^(−i/(1000(A+1))), at the record's family\n"
"  sizes, depth cutoff, lengths and temperatures. Both referees counted the recorded families from the record (C4.36 §4;\n"
"  C4.37 §2.1; C4.44 §3 and §3.1): each fits in the slot type. Both centres are the recorded ones; 2i ≤ b holds wherever\n"
"  the record uses the estimate (s is about b/10); the depth cutoff is exactly ⌈p^(2/5)⌉, the first step of (6) included;\n"
"  both lengths of (6), (i, n+1) and (i − 1, n), lie inside 1 ≤ l ≤ n + 1; one temperature serves both depths.\n"
"- **Points for the record** (none a defect). (i) The thresholds on ln p are sufficient conditions of this proof, not the\n"
"  record's own and far from sharp: the same C4.46 lemmas give the per-test budget from about ln p ≥ 3070.12·N (the first\n"
"  row's 76,140,000 is about 24,800 times that); \"p sufficiently large\" meets them. (ii) That each recorded list of tests is\n"
"  such an assignment is a written step, checked by both referees at the level of the definitions, not a Lean statement;\n"
"  from the compiled statements a `Test` has one arity and one deadline per coordinate for all its atoms, so a written\n"
"  family whose atoms carry different deadlines is split over several slots. (iii) C4.44's growing regime reaches the\n"
"  hypotheses only through `sufficient`, for fixed M and C chosen in writing; the passage from O-notation to constants, the\n"
"  factor C_* and the choice of K stay written; on that route referee B finds ln ln p of about 3.3·10^14. (iv) \"Summation\"\n"
"  here is over tests and signs at one depth, not the delayed summation of C4.36 §6.2. (v) `signed_original` and\n"
"  `signed_variable` are the conjunction with C4.47 and inherit its killed form of the draw; C4.47's point (i) carries over\n"
"  unchanged. (vi) All rate theorems are vacuous at every size a program reaches; the arithmetic of the chain was tested\n"
"  exactly instead. (vii) The contributed `check.py` (read, not run) checks arithmetic only; nothing in it evaluates `term`.\n"
"- **Programs.** Referee B: `term` evaluated exactly on 8 small cases (1,478 test-sign pairs) against its own construction\n"
"  and against observed minus killed draw; the index set built and counted on 270 cases; the count against p^D on 5,376;\n"
"  `block` against C4.44's recursion for A = 0 to 100; eight mutants fail as they must. Referee A: every link of the\n"
"  arithmetic re-derived (grids of 19,656, 1,424 and 812 exact cases).\n"
"- **Rule notes of the checks.** Referee A: its script tried an in-script address-space limit, which the second machine\n"
"  refused. Referee B: one busy count read in a call together with a copy and a removal (a fresh count in a call of its own\n"
"  before the run); two failed first runs whose outputs held a traceback path and were deleted or overwritten. The compile:\n"
"  its write of the report declined by the harness and recorded by the coordinator.\n"
"\n")
C47 = (
"## C4.47 Conjecture 4, the identification (2) of C4.36's §3.4 in Lean, in its killed form: the projected law is the weighted shorter root followed by square-first draws without replacement, killed at the cap; with the error ε_i for fixed-set and deadline tests on two ranges (contributed by Lumen; pull request 228, issue 227; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/projected-draw/`; checks `contrib-checks/pr228/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified on top of the twenty-five merged modules (Lean\n"
"  4.36.0, Mathlib `fc4f59e5`, warnings as errors; 60 public theorems, standard axioms only: 48 on the three, 12 on fewer);\n"
"  the named statements audited twice here against the recorded text: no error, no gap in what is claimed, no\n"
"  counterexample, no hypothesis that nothing satisfies. Built on C4.45 and C4.46. Conjecture 4 is decided by nothing here.\n"
"  **Not claimed / must not be read as:** \"(2) of C4.36 is proved in Lean\" without the words \"in its killed form\"; that the\n"
"  draw continued without killing, the comparison of the draws at adjacent depths, the drift (4), the potential (6), §6.1,\n"
"  §6.2, mass (§7), the summation over tests (that is C4.48), C4.37's transfer, the chain, a pinned statement or\n"
"  conjecture 4 is in Lean or advanced; that any rate was tested by computation.\n"
"- **The statement** (referee A's section (j), with referee B's): for positive coprime p, R, b = pR, any a₀, any c with\n"
"  R^i·c ≡ 1 mod p^i, i = r + m, 0 ≤ k ≤ m, l = m − k, j = r + k ≥ 1 and any complex payoff F of the whole digit path: the\n"
"  expectation of M_i·F after the two independent refreshes of the top l pairs within their classes mod R^l (weight and\n"
"  payoff both on the refreshed words) equals the expectation over the roots mod p^j of M_j times the killed, unnormalised\n"
"  draw D_l F (`identify_draw`; exact; p need not be prime, a₀ need not be a unit). The draw: at each letter the bin is\n"
"  fixed by the next divisibility condition, the letter is uniform among the remaining nonzero letters of that bin and is\n"
"  deleted, the branch is killed when the bin's count is already ⌊p/2⌋, the square is exposed before the cube; no\n"
"  division by a survival probability. With `fixed_gap`, `timed_gap` and C4.46: |ν_i f − ν_j E_draw[1_survive·f]| ≤\n"
"  p^(−i/(1000N)) for f = 1[U ⊆ S_i] (U a set of nonzero digits; U = ∅ is the mass) and for the exponential tests with\n"
"  deadlines (weights w ≥ 0 of total at most one, |u| ≤ 1, any real t), on two ranges: N = 1 (R² ≤ p^15, m = ⌊i/100⌋,\n"
"  1 ≤ l ≤ 801, i ≥ 160,900; `fixed400`, `timed400`) and N = A + 1 (R ≤ p^A, m = ⌊i/(100(A+1))⌋, l ≥ 1, 2l + 7 ≤ m;\n"
"  `fixedA`, `timedA`; A = 9 covers C4.37's range, l ≤ 1130 from i ≥ 2,267,000), for p ≥ 5 prime and a₀ < p prime to p,\n"
"  under the explicit size conditions 100^(2000N) ≤ p³ (ln p ≥ 3070.12·N), resp. (L·100^i·e^(2|t|))^(2000N) ≤ p^(3i) for\n"
"  L tests.\n"
"- **Points for the record** (none a defect; the notes disclose the first as not covered). (i) **The killed form.** C4.36\n"
"  states (2) for the draw continued to the end without killing, with the survival indicator, and its §5 to §7 and C4.44's\n"
"  §3.2 use that law with a PARTIAL indicator (survival through n pairs, the last pair not killed). Lean has the killed\n"
"  recursion. Both referees wrote the short pathwise argument that the two agree on every payoff (the same step weights\n"
"  until the first full bin, zero after it; the unkilled law is a probability law once no bin can run out, e.g.\n"
"  p ≥ 4h + 4), and referee B checked it in all 135 cases; but the passage, and its partial-indicator form, is not a Lean\n"
"  statement: a step target B must list. (ii) That D_l is \"each letter uniform among the spare letters of the indicated\n"
"  bin\" is the composition of one-step lemmas (`full_bin`, `distinct`, `probability`, `order`, `indicated`) by a written\n"
"  induction, not one theorem. (iii) From the compiled statements: `drawn` reads the lower string and the words from the\n"
"  shorter root with the ORIGINAL inverse c; the inverse R^l·c at depth j enters through `lower_root`, for the weight; both\n"
"  referees take this to be the record's object (for a unit a₀ the lower root is a function of the first j pairs; for\n"
"  p | a₀ the mass is zero). (iv) 0 ∉ U is needed (with 0 ∈ U the literal gap is zero while C4.46's `delta` is not); no\n"
"  recorded use needs 0 ∈ U. (v) There is no separate A = 9 row; `fixedA` at A = 9 loses nothing. (vi) That the record's\n"
"  depths meet 2l + 7 ≤ m and the size conditions is written (true for large p; R4's ln p ≥ 4621·(A+1) implies the first\n"
"  size condition). (vii) The four rates are vacuous at every size a program reaches (p ≥ 10^1333) and are untested by\n"
"  computation. (viii) Two mutants of the coordinator's assignment cannot fail and were wrong tests: the cube exposed\n"
"  before the square gives the same measure; one offset for both words gives the same measure whenever 3a₀ ≢ 2 mod p (it\n"
"  fails at 3a₀ ≡ 2). (ix) The contributed `check.py` (read, not run) uses a₀ = 2 only, tests no rate and no Lean\n"
"  definition; its row (5, 3, 2, 1) is vacuous.\n"
"- **Programs.** Referee B computed both sides of `identify_draw` from its own code as measures on entire paths in 135\n"
"  cases (76 with positive mass; R = 1 to 9, composite p included, k = 0, l = 0, l = m, r = 0), referee A in 12 cases; both\n"
"  reproduced the six rows of the notes' table; every mutant that can fail fails.\n"
"- **Rule notes of the checks.** Referees A and B each had a first run on the second machine fail on a bug of their own,\n"
"  with a traceback that held a path of that machine in an output file; both overwrote it before any copy reached ivory;\n"
"  nothing declined. The compile: its write of the report declined by the harness and recorded by the coordinator.\n"
"\n")
t = get(E); i = t.index("## C4.46 "); files[E] = t[:i] + C48 + C47 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.48, C4.47 above C4.46", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr228/", "contrib-checks/pr230/", "contrib-checks/compile-2026-12-28d/",\n', "")
rep(PP, '"C4.45", "C4.46", "Z12.9"', '"C4.45", "C4.46", "C4.47", "C4.48", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull request 228 ("); b = t.index("pull request 232 (`contrib/lumen/adjacent-draws/`", a)
files[OP] = t[:a] + "Under check: " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: ", "times": 1})
rep(OP, "nothing about any of them is recorded before both reports on it are in.", "nothing about it is recorded before both reports on it are in.")
rep(OP, "Pull requests\n  46 to 225 are checked and recorded;", "Pull requests\n  46 to 230 are checked and recorded;")
NB = ("- **The identification (2) of C4.36's section 3.4 in Lean, in its killed form** (contributed by Lumen, pull request 228,\n"
"  statements audited twice here and compiled: `contrib-checks/pr228/`): the projected law equals the weighted shorter root\n"
"  followed by the draw without replacement killed at the cap, exactly, for every payoff; with C4.46 the error ε_i for\n"
"  fixed-set and deadline tests on two ranges, under explicit size conditions on ln p; the passage to the draw continued\n"
"  without killing stays written; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing\n"
"  here (`contrib/lumen/projected-draw/`; `EXPERIMENTS.md` C4.47).\n"
"- **The error of (2) summed over the recorded families of tests and both signs in Lean** (contributed by Lumen, pull\n"
"  request 230, statements audited twice here and compiled: `contrib-checks/pr230/`): at one depth, for every assignment of\n"
"  tests to the recorded index set, above explicit and coarse thresholds on ln p (76,140,000 on the original range;\n"
"  10⁴·(A+1)²·(n+46) with a growing exponent); with C4.47, for (2) in its killed form; proved in Lean, contributed, compiled\n"
"  here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/signed-sums/`; `EXPERIMENTS.md` C4.48).\n")
rep(OP, "`EXPERIMENTS.md` C4.46).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.46).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("is decided by nothing here.\n", a) + len("is decided by nothing here.\n")
TB = ("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (the\n"
"selection step, C4.39; `from_counts`, C4.41; `realize` and `pair`, C4.42) and four analytic steps of C4.36's section 3,\n"
"proved in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: the projection\n"
"estimate (1) on three ranges (C4.45), the passage through the cutoff weights (C4.46), the identification (2) of the\n"
"projected law in its killed form (C4.47), and the error of (2) summed over the recorded families and both signs at one\n"
"depth, above explicit and coarse thresholds on ln p (C4.48). What is left, in this order: (1) the passage from the killed\n"
"draw to the draw continued without killing, with the partial survival indicator that §5 to §7 use (short; written out in\n"
"both reports on pull request 228); (2) the comparison of the draws at adjacent depths and the mass step of §7 (delivered\n"
"as pull request 232, under check); (3) the drift (4) with the atom bounds of §4 (its reference-law input is claimed,\n"
"issue 233); (4) the recurrence (6) to (8) and the delayed summation of §6.2 with explicit constants, then the mass\n"
"conclusion of §7; (5) the transfer estimate of C4.37; then effective thresholds (those of C4.48 are far from sharp) and a\n"
"reading by a person. Conjecture 4 is decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
rep(OP, "and two analytic steps of C4.36's section 3 (C4.45, C4.46)", "and four analytic steps of C4.36's section 3 (C4.45 to C4.48)")
t = get(OP); n2, c = re.subn(r"two analytic(\s+)steps of C4\.36's section 3, C4\.45 and C4\.46", r"four analytic\1steps of C4.36's section 3, C4.45 to C4.48", t); assert c == 2, c; files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "two analytic steps ... C4.45 and C4.46 (2 places)", "new": "four analytic steps ... C4.45 to C4.48", "times": 2})
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "in Lean only finite steps and two analytic steps of C4.36's section 3, C4.45 and C4.46, which decide nothing about conjecture 4;",
        "in Lean only finite steps and four analytic steps of C4.36's section 3, C4.45 to C4.48, which decide nothing about conjecture 4;")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.47, C4.48 recorded (pull requests 228, 230, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the identification (2) of C4.36's §3.4 in its killed form, and its error summed over the recorded families and both signs at one depth above explicit thresholds; pull request 232 under check; issue 233 claimed and open; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-28: daily cycle 49"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 167; belongs to the watch firing of 23:41 UTC on 2026-12-28, recorded on {DAY}):** C4.47, C4.48 recorded (pull requests 228, 230); pointers C4.36, C4.37, C4.44, C4.46; OPEN (1(e): pull request 232 alone under check, 46 to 230, contributed bullets, target B rewritten, \"two analytic steps\" now four in three places), README one clause; pr228/pr230/compile-2026-12-28d exclusion removed, pr232/compile-2026-12-29a kept; plan line 4: pull requests 228 and 230 checked and recorded, 232 under check, issue 233 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r167_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
