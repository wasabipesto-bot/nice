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
CC = "Lean compile `contrib-checks/compile-2026-12-29a/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-29a.md`"
PTR = {
 "## C4.47 ": f"[{DAY}: its `drawn` is the short side of C4.49's `deadlines`, and its open passage to the draw continued without killing is no longer needed for the mass (C4.49), only for the tests]",
 "## C4.44 ": f"[{DAY}: the last sentence of its §3.1 is proved in Lean for the killed draws, and one depth step of the mass inequality at a growing exponent, the exceptional term left as E_j (C4.49); its §3.2 and §3.3 stay written]",
 "## C4.37 ": f"[{DAY}: the same depth step of the mass inequality, the exceptional term left as E_j, holds in Lean on its range (`variable_step` at A = 9, n = 1129, C4.49); its transfer estimate stays written]",
 "## C4.36 ": f"[{DAY}: the first sentence of its §6 (the killed draws at adjacent depths agree through the shared pairs) and one depth step of §7's mass inequality with the exceptional term left as E_j are proved in Lean (C4.49); still written in §5 to §7: the draw continued without killing and its last pair, the drift (4), (6) to (8), §6.2, the bound on the exceptional mass and the sum over the depths]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4
files[E] = "\n".join(lines)

C49 = (
"## C4.49 Conjecture 4, the killed draws at adjacent depths agree through the shared pairs, per lower root and for any splits, and one depth step of the mass inequality of C4.36's §7 with the exceptional term left as the single-bin lower-tail mass E_j, in Lean (contributed by Lumen; pull request 232, issue 231; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/adjacent-draws/`; checks `contrib-checks/pr232/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified on top of the 44 modules built before (Lean\n"
"  4.36.0, Mathlib `fc4f59e5`, warnings as errors; 43 public theorems, standard axioms only: 42 on the three, `same_low` on\n"
"  two); built on C4.45 to C4.47 (37 imported modules); the named statements audited twice here against the recorded text:\n"
"  no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies. Conjecture 4 is decided by\n"
"  nothing here. The depth step is NOT the mass conclusion of §7: its exceptional term is left as E_j. **Not claimed / must\n"
"  not be read as:** that the draw continued without killing, its last pair, or \"drop the last pair's survival\n"
"  requirement\" for the exponential tests is in Lean; that C4.36 §6 as a whole, the drift (4), the recurrence (6), §6.1,\n"
"  §6.2, the bound on the exceptional mass, the mass conclusion ν_s 1 ≥ 1 − o(1) of §7 over all depths, C4.37's transfer,\n"
"  C4.44's (4), the chain, a pinned statement or conjecture 4 is in Lean or advanced; that any step theorem was tested by\n"
"  computation.\n"
"- **The statement** (referee A's section (i), with referee B's): for positive coprime p, R, b = pR, any lower root (any\n"
"  integer y), any splits with r + k = r′ + k′ = j, m = k + n + 1, m′ = k′ + n (so both block-width cases of the record, the\n"
"  floor change included), any inverses of R^i mod p^i and R^q mod p^q with i = j + n + 1, q = j + n: the killed draw (2) at\n"
"  (i, n+1) stopped after its first n pairs, weighted by M_j, and the killed draw (2) at (q, n) give the same weighted\n"
"  expectation of every complex function of the 2q shared letters (`adjacent`; `prefix_law` for earlier stops); averaged\n"
"  over the roots a₀ + p·h, with deadline payoffs clipped at q, the short side is literally C4.47's `drawn` at depth q\n"
"  (`deadlines`). For mass: one pair preserves the mass exactly on the allowed branch and erases it otherwise (`both`); per\n"
"  root the loss Z = (short mass) − (long mass) is the mass through n pairs of the histories failing the cap test at the\n"
"  last pair (`exit_mass`, `difference`), 0 ≤ Z ≤ M_j, and Z = 0 when every bin count at depth j satisfies\n"
"  k_v + 2(n+1) ≤ ⌊p/2⌋ (`conditional`, `live_eq`). With E_j = ν_j{∃ bin s: λ_j − H_s ≥ 1/10} (`exceptional`; H_s the\n"
"  unused nonzero letters of bin s over p, λ_j = 1 − 2j/b): if λ_j ≥ 3/4 and 20(n+1) ≤ p then\n"
"  0 ≤ projected(short) − projected(long) ≤ E_j (`loss`) and ν_(q+1) 1 ≥ ν_q 1 − E_j − (e_q + e_(q+1)) (`observed_loss`);\n"
"  with C4.47's rates, ν_(q+1) 1 ≥ ν_q 1 − E_j − 2ε for an ε ≥ 0 with ε^(1000N) ≤ p^(−q), on N = 1 (R² ≤ p^15, widths\n"
"  ⌊a/100⌋, n = 800, q ≥ 160,900; `fixed_step`) and N = A + 1 (R ≤ p^A, widths ⌊a/(100(A+1))⌋ at a = q and q + 1\n"
"  separately, n ≥ 1, short width ≥ 2n + 7, long width ≥ 2n + 9; `variable_step`), for p ≥ 5 prime, a₀ < p prime to p,\n"
"  100^(2000N) ≤ p³.\n"
"- **What it replaces.** The first sentence of C4.36 §6 (\"(2) at (i, h) and (i − 1, n) have the same lower depth j; their\n"
"  draw processes agree through the first n pairs, including the cap rule\") and the last sentence of C4.44 §3.1, for the\n"
"  KILLED draws; C4.36 §7's displayed step ν_i 1 ≥ ν_(i−1) 1 − (exceptional mass) − 2ε_(i−1) at one depth, with E_j in place\n"
"  of the record's bound on ν_j{D ≥ 1/10} (ε is exactly the record's ε_(i−1)), on the original range, on C4.37's (A = 9:\n"
"  n = 1129, least q = 2,266,999) and on C4.44's under its size condition.\n"
"- **Points for the record** (none a defect; the notes disclose (i) to (iii) as outside the proof). (i) **The long side.**\n"
"  It is the killed long draw stopped after n of its n + 1 pairs (`paid` takes n steps whatever m − k is), not C4.47's\n"
"  `drawn` at depth i. It is tied to ν_i in Lean only for the payoff 1 (`difference`, `average`, `observed_loss`); its\n"
"  deadline payoffs are clipped at q, and moving the payoff's centre from depth q to depth i is a separate step. (ii) **The\n"
"  draw continued without killing is defined nowhere in these files**, nor its last-pair kernel (`roll` is the unweighted\n"
"  proposal average, neither law). So the second sentence of C4.36 §6 (\"drop just the last pair's survival requirement\n"
"  from the positive term\") is in Lean only for the payoff 1 (`exit_mass`, `actual_live`); for the exponential tests at\n"
"  the longer depth nothing new is proved. The passage of C4.47's point (i) stays open in a narrower form: for the mass it\n"
"  is no longer needed. Referee B: that C4.47's `drawn` at depth i with payoff 1 equals the average of `paid` with the last\n"
"  pair's `allowed` indicator follows in two rewrites from three stated theorems and is not stated as one. (iii) **E_j** is\n"
"  the mass of the single-bin lower tail; that its event lies in the record's {D_j ≥ 1/10} is one written line (the\n"
"  single-bin tests are item 1 of C4.36 §4; the same for C4.37's and C4.44's families). The bound on E_j, the sum over the\n"
"  depth steps and the starting mass of C4.36 §2 stay written. (iv) That the record's depths meet the hypotheses is written\n"
"  arithmetic, recomputed by both: λ_j ≥ 3/4 up to the pinned depth for every base b ≥ 12 (C4.44: ≥ 4/5); at the least p of\n"
"  the size condition 20·801 ≤ p and the depth cutoff exceeds 160,900; C4.37's own depth bound is above 2,266,999; C4.44's\n"
"  size condition implies 100^(2000N) ≤ p³ and its widths. (v) The slack 2(n+1) is needed and sharp: with n + 1 in its\n"
"  place the statement fails (p = 7, R = 1, j = 1, n = 0: Z = M_1 = 49/30). (vi) `adjacent`, `deadlines` and `conditional`\n"
"  assume neither p prime nor a condition on a₀ nor j ≥ 1 (the notes' \"as used for j ≥ 1\" is not a Lean hypothesis); M_j\n"
"  and the counts are read on the depth-j path with any inverse at that depth, the same object on both sides. (vii) The\n"
"  step theorems are vacuous at every size a program reaches (p ≥ 10^1333) and are untested by computation. (viii) Two\n"
"  mutants of the coordinator's assignment cannot fail `loss` (the bin of zero normalised by p − 1; λ_j = 1 − j/b):\n"
"  `enough` uses only that the density is at least 3/4; the second does break the written inclusion of (iii). The other\n"
"  four fail wherever they can. (ix) The contributed `check.py` (read, not run) uses a₀ = 2 only; it tests the unweighted\n"
"  truncation count and the all-or-nothing property of the last pair, not the Lean recursion, E_j, the gaps or any rate.\n"
"- **Programs.** Referee B computed both measures from its own code on 55 cases (10 without positive mass; p = 5, 7, 9, 11,\n"
"  13, 23, R = 1 to 7, j = 1, 2, n = 0, 1, 2; every lower root, every split, the literal transcription of `paid` included):\n"
"  0 differing paths; all eight rows of the notes' table reproduced; `loss` and `observed_loss` hold exactly at\n"
"  (p, R, j, n) = (23, 2, 4, 0), (23, 2, 5, 0) (a positive loss on 54 roots, all exceptional) and (41, 2, 1, 1). Referee A:\n"
"  eleven cases, seven rows. Issue 231's kill rules are all met.\n"
"- **Rule notes of the checks.** Referee A: one run on the second machine stopped on the integer-printing limit, its error\n"
"  file deleted and the run redone. Referee B: two short runs after one busy-count read. The compile: a scratch file in its\n"
"  `eventeo/` folder left and deleted after use; its write of the report declined by the harness and recorded by the\n"
"  coordinator. Nothing declined otherwise.\n"
"\n")
t = get(E); i = t.index("## C4.48 "); files[E] = t[:i] + C49 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.49 above C4.48", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr232/", "contrib-checks/compile-2026-12-29a/",\n', "")
rep(PP, '"C4.47", "C4.48", "Z12.9"', '"C4.47", "C4.48", "C4.49", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull request 232 ("); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 230 are checked and recorded;", "Pull requests\n  46 to 232 are checked and recorded;")
NB = ("- **The killed draws at adjacent depths, and one depth step of the mass inequality, in Lean** (contributed by Lumen, pull\n"
"  request 232, statements audited twice here and compiled: `contrib-checks/pr232/`): the killed draws of C4.36's (2) at\n"
"  adjacent depths agree through the shared pairs, per lower root and for any splits, with deadline payoffs clipped at the\n"
"  shorter depth; and one depth step of the mass inequality of C4.36's section 7, with the exceptional term left as the\n"
"  single-bin lower-tail mass E_j (not the mass conclusion of section 7); proved in Lean, contributed, compiled here\n"
"  unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/adjacent-draws/`; `EXPERIMENTS.md` C4.49).\n")
rep(OP, "`EXPERIMENTS.md` C4.48).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.48).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
TB = ("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39,\n"
"`from_counts` C4.41, `realize` and `pair` C4.42) and five analytic steps of C4.36's sections 3, 6 and 7, proved in Lean,\n"
"contributed, compiled here unmodified, statements audited twice against the recorded text: the projection estimate (1)\n"
"(C4.45), the passage through the cutoff weights (C4.46), the identification (2) in its killed form (C4.47), its error summed\n"
"over the recorded families and both signs at one depth above coarse thresholds on ln p (C4.48), and the agreement of the\n"
"killed draws at adjacent depths with one depth step of the mass inequality, the exceptional term left as E_j (C4.49). Left,\n"
"in this order: (1) the draw continued without killing: its definition, the identity with the killed draw and the partial\n"
"survival indicator, its last pair, and dropping the last pair's survival for nonnegative payoffs (in Lean only for the\n"
"payoff 1); (2) moving the tests' centre from the shorter depth to the longer; (3) the drift (4) with the atom bounds of §4\n"
"(its reference-law input is claimed, issue 233); (4) (6) to (8) and §6.2 with explicit constants, which bound E_j, then the\n"
"sum of the depth steps of §7 with the starting mass of §2; (5) the transfer estimate of C4.37; then effective thresholds\n"
"and a reading by a person. Conjecture 4 is decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
rep(OP, "part of step (3) of target B. Under check: nothing.", "part of step (3) of target B. Under check: nothing.", log=False)
rep(OP, "and four analytic steps of C4.36's section 3 (C4.45 to C4.48)", "and five analytic steps of C4.36's sections 3, 6 and 7 (C4.45 to C4.49)")
t = get(OP); n2, c = re.subn(r"four analytic(\s+)steps of C4\.36's section 3, C4\.45 to C4\.48", r"five analytic\1steps of C4.36's sections 3, 6 and 7, C4.45 to C4.49", t); assert c == 2, c; files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "four analytic steps ... C4.45 to C4.48 (2 places)", "new": "five analytic steps of C4.36's sections 3, 6 and 7, C4.45 to C4.49", "times": 2})
t = get(OP); assert "four analytic" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "four analytic steps of C4.36's section 3, C4.45 to C4.48, which decide nothing about conjecture 4;",
        "five analytic steps of C4.36's sections 3, 6 and 7, C4.45 to C4.49, which decide nothing about conjecture 4;")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.49 recorded (pull request 232, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the killed draws at adjacent depths agree through the shared pairs, and one depth step of §7's mass inequality with the exceptional term left as E_j; nothing under check; issue 233 claimed and open; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-28: daily cycle 49"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 168; belongs to the watch firing of 23:41 UTC on 2026-12-28, recorded on {DAY}):** C4.49 recorded (pull request 232); pointers C4.36, C4.37, C4.44, C4.47; OPEN (1(e): under check nothing, 46 to 232, contributed bullet, target B rewritten, \"four analytic steps\" now five in three places), README one clause; pr232/compile-2026-12-29a exclusion removed; plan line 4: pull request 232 checked and recorded, nothing under check, issue 233 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r168_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
