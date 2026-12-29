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
 "## C4.51 ": f"[{DAY}: the root average its comparison left unstated is proved in Lean for the exponential tests (C4.52)]",
 "## C4.48 ": f"[{DAY}: its family allows a test with the ordinary centre and a deadline at or below the depth, which the record never uses; the bound on the signed term of C4.52 will have to exclude it (C4.52, point (iii))]",
 "## C4.44 ": f"[{DAY}: the deterministic part of its §3.2 (the weighted product with deadlines across a step, error of order k²(n+1)/b²) is proved in Lean (C4.52)]",
 "## C4.36 ": f"[{DAY}: the centre's change across a depth step, the last change of the centred test and the reduction of (6) to a signed term T are proved in Lean (C4.52); T is not bounded there]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4
files[E] = "\n".join(lines)

C52 = (
"## C4.52 Conjecture 4, the update of both test centres across a depth step with a two-sided first-order estimate, the exact loss of the actual test, and the recurrence (6) of C4.36 reduced to a signed term T plus two projection errors, in Lean; T is not bounded (contributed by Lumen; pull request 238, issue 237; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/moving-centres/`, merged `0e31e8e8`; checks `contrib-checks/pr238/CHECK-A.md`, `CHECK-B.md`; Lean compile `contrib-checks/compile-2026-12-29c/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-29c.md`)\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified (37 public theorems, namespace `Lumen.Moving`, all\n"
"  on the three standard axioms; no `sorry`); built on C4.48 (`Family.Test`, `Family.center`, imported, not copied), C4.49\n"
"  and C4.51; statements audited twice against the recorded text. Both referees: no error, no gap in what is claimed, no\n"
"  counterexample, no hypothesis that nothing satisfies, no difference from the recorded text. The recurrence (6) is\n"
"  reduced to a signed term T, which is not bounded. Conjecture 4 is decided by nothing here. **Must not be read as:** that\n"
"  T is bounded, or that (4), (5), the Taylor step, the recurrence (6), (8), §6.2, §7, the chain or conjecture 4 is in Lean\n"
"  or advanced by this; that the root average holds in Lean for a general payoff.\n"
"- **The statement.** Index: the notes and the Lean files write i for the SHORTER depth (step i → i + 1, j = i − n); the\n"
"  record (C4.36 §5 and §6, C4.44 §3.2) writes i for the longer (step i − 1 → i); this bullet uses the notes' index. With\n"
"  b = pR, λ_d = 1 − 2d/b, k the arity, W the centre's amplitude (1, resp. the mass w), a the number of moving factors\n"
"  (a = k for the ordinary centre, the number of deadlines beyond the step for the weighted one): the exact update\n"
"  u_(i+1) = u_i·(λ_(i+1)/λ_i)^a (`ratio`); 0 ≤ u_i − u_(i+1) ≤ 2Wa/b and 0 ≤ u_j − u_i ≤ 2Wk(i−j)/b (`first_step`,\n"
"  `block_bound`); the two-sided estimate (1): 0 ≤ 2a·u_j/(b·λ_j) − (u_i − u_(i+1)) ≤ 4Wa(k−1)(i+1−j)/b² under 2(i+1) ≤ b\n"
"  (`correction`); on every path the mass of the actual test falls across the step by exactly the mass of the tuples hit\n"
"  by the new square or cube, a double hit counted once (`exact_loss`), so the centred test changes by\n"
"  Z = (u_i − u_(i+1)) − L_i (`actual_change`, `sandwich`); the exponential test at its terminal depth carries the centre\n"
"  of that depth and the shorter test depends only on the shared letters (`payoff_eq`, `dev_eq`); for the exponential tests\n"
"  the comparison of C4.51 averaged over the lower roots is the difference of C4.47's two expectations (`as_paid`,\n"
"  `one_root`, `draw_step`); summed over all slots and both signs on the original weighted roots,\n"
"  V_(i+1) − V_i ≤ T + the two projection errors of C4.48, each side with its own centre, inverse and width (`slot_step`,\n"
"  `signed_step`), where T is the sum of the root averages of M·E[J_n·e^(σtδ_i)(e^(σtZ) − 1)] on the continued draw; with\n"
"  C4.48's bounds, V_(i+1) ≤ V_i + T + 2E with E ≥ 0 and E^1000 ≤ p^(−i) at n = 800 for R² ≤ p^15 above ln p ≥ 76,140,000\n"
"  (`fixed_estimate`), and the same with exponent 1000(A+1) for R ≤ p^A at C4.48's block length above\n"
"  ln p ≥ 10⁴(A+1)²(n+46) (`variable_estimate`).\n"
"- **What it replaces.** In C4.36 §5 and §6 and the low-sampler notes §3.2 (C4.44): the deterministic part of the drift (the\n"
"  centre's first-order change with an error of order k²(n+1)/b², uniform in k), the identity for the last change of the\n"
"  centred test, and the reduction of the recurrence (6) to its middle term T, which is not bounded. It delivers, for the\n"
"  exponential tests, the root average that C4.51 left unstated.\n"
"- **Points for the record.** (i) **T is NOT bounded**: the hits (4) and (5), the Taylor step and (6) itself are not\n"
"  delivered. (ii) The only density bound is λ_j ≥ 2/b: enough for (1), not where (4) and (5) divide by b·λ_j (the record\n"
"  uses λ_j ≥ 3/4 there, 0.8 in C4.44), so the step that bounds T must add it. (iii) **The ordinary centre and early\n"
"  deadlines**: for a test with the ordinary centre every coordinate counts as active while the membership test uses the\n"
"  deadlines (C4.48's convention, unchanged); (1), the loss identity and the comparison hold for every family, but a test\n"
"  with the ordinary centre and a deadline at or below the depth would drift by about (k − k′)/b a step with no\n"
"  compensating loss, and the Lean family does not exclude it; the record has no such test (its ordinary tests have\n"
"  deadline s); the bound on T will need the hypothesis that every test with the ordinary centre has all deadlines beyond\n"
"  the step and that the slots with deadlines carry the weighted centre; neither report on pull request 230 had flagged\n"
"  this. (iv) `as_paid` gives the root average for the exponential test payoffs only. (v) `ratio` needs only 2i < b and\n"
"  `block_bound` 2i ≤ b with j ≤ i, less than the notes assume. (vi) The constant 4 of (1) is sharp (at arity 2 and lower\n"
"  depth 0 the ratio of error to bound is (2i+1)/(2i+2)). (vii) Measured, exact, own programs: referee B 2,243,636 centre\n"
"  evaluations and the loss on every path of length at most 4 over 6 letters; referee A 1,262,745 centre cases and 531,828\n"
"  path cases; no failure; every mutant failed except where it equals the original (the coordinator's \"ordinary centre\n"
"  made to respect deadlines\" cannot fail on any test of the record's kind). (viii) The thresholds recomputed (76,140,000;\n"
"  1,175,000,000 at A = 9); the hypotheses can be met together and contain the record's ranges; in both estimates the\n"
"  lower depth is at least 15,227,200; they are vacuous at every size a computation reaches. (ix) The contributed\n"
"  `check.py`: its 7,680 wrong updates are 1,960 distinct rows counted once per lower depth, and its signed identity check\n"
"  is circular.\n"
"\n")
t = get(E); i = t.index("## C4.51 "); files[E] = t[:i] + C52 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.52 above C4.51", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr238/", "contrib-checks/compile-2026-12-29c/",\n', "")
rep(PP, '"C4.50", "C4.51", "Z12.9"', '"C4.50", "C4.51", "C4.52", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull request 238 ("); b = t.index("In work here:", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 236 are checked and recorded;", "Pull requests\n  46 to 238 are checked and recorded;")
NB = ("- **The centre move across a depth step, and the recurrence (6) reduced to a signed term T, in Lean** (contributed by\n"
"  Lumen, pull request 238, statements audited twice here and compiled: `contrib-checks/pr238/`): the exact update of both\n"
"  test centres with a two-sided first-order estimate, the exact loss of the actual test across the step, the root average\n"
"  of the comparison of C4.51 for the exponential tests, and the recurrence (6) of C4.36 reduced to a signed term T, which\n"
"  is not bounded, plus two projection errors; proved in Lean, contributed, compiled here unmodified; conjecture 4 is\n"
"  decided by nothing here (`contrib/lumen/moving-centres/`; `EXPERIMENTS.md` C4.52).\n")
rep(OP, "`EXPERIMENTS.md` C4.51).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.51).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
TB = ("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39,\n"
"`from_counts` C4.41, `realize` and `pair` C4.42) and eight steps of C4.36's sections 3 to 7, proved in Lean, contributed,\n"
"compiled here unmodified, statements audited twice against the recorded text: (1) and its passage through the weights\n"
"(C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed draws at adjacent depths with one\n"
"depth step of the mass inequality, E_j left open (C4.49), the reference-law inputs as finite counts (C4.50), the continued\n"
"draw with the comparison per lower root (C4.51), and the centre move with (6) reduced to a signed term T, which is not\n"
"bounded (C4.52). Left, in order: (1) the bound on T, that is the drift (4): the density of the first n pairs of the\n"
"continued draw relative to two reference words (both bounds; in Lean only the rate bound 3 per letter), its product with the\n"
"offset mass and the product loss, the last letter and (5) with the double hit, §5.2, the Taylor step, under λ_j ≥ 3/4 and\n"
"with every ordinary-centred test's deadlines beyond the step (a bound on the hits of the last pair is claimed, issue 239);\n"
"(2) (6) to (8) and §6.2 with explicit constants, which bound E_j, then the sum of the depth steps of §7 with the starting\n"
"mass of §2; (3) the transfer estimate of C4.37; then effective thresholds and a reading by a person. Conjecture 4 is\n"
"decided by nothing here.\n")
assert TB.count("\n") == 13
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"seven(\s+)steps of C4\.36's sections 3 to 7(, | \()C4\.45 to C4\.51", r"eight\1steps of C4.36's sections 3 to 7\2C4.45 to C4.52", t); assert c == 3, c; files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "seven steps of C4.36's sections 3 to 7 ... C4.45 to C4.51 (3 places)", "new": "eight steps ... C4.45 to C4.52", "times": 3})
t = get(OP); assert "C4.45 to C4.51" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "seven steps of C4.36's sections 3 to 7, C4.45 to C4.51, which decide nothing about conjecture 4;",
        "eight steps of C4.36's sections 3 to 7, C4.45 to C4.52, which decide nothing about conjecture 4;")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.52 recorded (pull request 238, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the centre move across a depth step, and the recurrence (6) of C4.36 reduced to a signed term T, which is not bounded; nothing under check; issue 239 claimed and open; the own leg on the full window of target A in work, nothing recorded from it; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 170):** C4.52 recorded (pull request 238); pointers C4.36, C4.44, C4.48, C4.51; OPEN (1(e): under check nothing, 46 to 238, one contributed bullet, target B rewritten, \"seven steps\" now \"eight steps of C4.36's sections 3 to 7\" in three places), README one clause; pr238/compile-2026-12-29c exclusion removed; plan line 4: pull request 238 checked and recorded, nothing under check, issue 239 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r170_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
