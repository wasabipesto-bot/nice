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
CC = "Lean compile `contrib-checks/compile-2026-12-28c/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-28c.md`"
PTR = {
 "## C4.44 ": f"[{DAY}: the projection with deadlines of its §3.1 at a growing exponent, which R4 derived on paper, is proved in Lean as `rateA` and `deadlineA` (C4.45, C4.46), under R4's condition by one written substitution; R4's points (b) to (d), the law, the centre and the summation stay written]",
 "## C4.41 ": f"[{DAY}: its Input 1 now has two analytic steps in Lean, the projection estimate (1) of C4.36's §3.2 on its range (`rate400`, C4.45) and the passage through the cutoff weights (C4.46); the rest of the chain stays written]",
 "## C4.37 ": f"[{DAY}: the projection step of its §2.1 at A = 9 is proved in Lean (`rate4000`, C4.45), and so is the passage through the weights (C4.46); its transfer estimate stays written]",
 "## C4.36 ": f"[{DAY}: its §3.2 (1) is proved in Lean on three ranges (C4.45) and the separation step of its §3.3 at cost 100^i (C4.46); still written: §3.1 at its own block length (no longer used), §3.4 with (2), §4 to §7; check A of pull request 204 said (1) from depth 160,600: in Lean from 160,900]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4
files[E] = "\n".join(lines)

C46 = (
"## C4.46 Conjecture 4, the passage through the cutoff weights of C4.36's §3.3 in Lean, at cost 100^i instead of 1024^i, for fixed-set tests and for exponential tests with deadlines (contributed by Lumen; pull request 225, issues 224 and 226; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/bin-signs/`; checks `contrib-checks/pr225/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified on top of C4.45's modules (44 public theorems,\n"
"  standard axioms only: 42 on propext, Classical.choice, Quot.sound, two on fewer); statements audited twice here (K_U is\n"
"  the weight of C4.36's §2, used in its §3.3, also C4.44's §2, letter by letter, with no constant and no factor that\n"
"  depends on the strings; `delta` is C4.36's comparison): no error, no gap, no counterexample, no unsatisfiable hypothesis,\n"
"  no difference. Conjecture 4 is decided by nothing here. **Not claimed / must not be read as:** that C4.36's §3.4 with\n"
"  its identification (2), §4 to §7, the drift (4), R4's points (b) to (d), the law, the centre or the summation of C4.44,\n"
"  any running time, a pinned statement or conjecture 4 is in Lean or advanced; that U ∋ 0 is covered as C4.36's test; that\n"
"  the budget condition is formal or effective; that the bounds hold at depths below C4.45's cutoffs.\n"
"- **The statement** (referee B's section (j) with referee A's): for positive p, R, b = pR, the kernel K_U of two digit\n"
"  strings (zero if the combined strings contain a zero, a digit of U or a repeat; otherwise the product over the bins\n"
"  c mod R of p^k/(m_c)_k at the bin's combined count k ≤ ⌊p/2⌋ and zero above; m₀ = p − 1, m_c = p otherwise) divided by\n"
"  100^i is an exact finite average of products g(lower)·f(upper) of real factors bounded by one, whatever the number of\n"
"  bins. Hence, on top of C4.45, for p ≥ 5 prime, R prime to p, any unit class of the root and every set U of nonzero digits\n"
"  (U = ∅ for mass): the weighted score minus the same score on the path whose top l pairs are refreshed (two independent\n"
"  class refreshes, fresh counts and fresh repeat checks) satisfies |Δ|^(400N) ≤ (100^i)^(400N)·p^(−i) on the three ranges\n"
"  of C4.45 (N = 1, 10, A + 1; `weighted400`, `weighted4000`, `weightedA`); the same with the extra factor e^(2|t|) for\n"
"  exponential tests K·exp(t(H − u)), H = Σ w_j·A_j, w_j ≥ 0 of total at most one, each A_j the indicator of a predicate of\n"
"  the lower string and a predicate of the upper string, any real t, |u| ≤ 1 (`exponential`), in particular tuples of\n"
"  digits with deadlines fixed before the root is sampled (`timed`, `deadline400`, `deadlineA`); and, by one substitution\n"
"  into `absorb` (stated for any complex number), |Δ| ≤ p^(−i/(1000N)) when 100^(2000N) ≤ p³, that is ln p ≥ 3070.12·N;\n"
"  for L tests when (L·100^i·e^(2|t|))^(2000N) ≤ p^(3i) (`budget`). The written cost of C4.36's §3.3 is\n"
"  4^i·16^(2i) = 1024^i.\n"
"- **Points for the record** (none a defect). (i) For 0 ∈ U the Lean quantity means \"avoid U ∪ {0}\" while the literal\n"
"  test U ⊆ S of C4.36 is identically zero (the notes disclose it): hence \"U of nonzero digits\". (ii) `paired` is a\n"
"  definition; \"K_U/100^i is an exact average\" is proved inside `fixedSet` and `exponential`, not as a theorem of its own.\n"
"  (iii) `absorb` and `budget` are stated for an arbitrary complex number: their use on `delta` or `timed` is one\n"
"  substitution outside Lean; there is no `deadline4000` (`deadlineA` at A = 9 covers it). (iv) The absorption condition is\n"
"  implied by the record's hypotheses: p → ∞ in C4.36 and C4.37, and R4's ln p ≥ 4621·(A+1) implies ln p ≥ 3070.12·(A+1)\n"
"  in C4.44 (below the record's own 4620.98·N for the written cost). (v) That `respects` is the deadline event of C4.44's\n"
"  §3.1 was checked by exhaustion (definition level), not proved in Lean; that C4.44's test family meets `budget`'s\n"
"  condition under R4's hypothesis was decided by both referees on paper (large p, no effective threshold): not a Lean\n"
"  statement. (vi) The named inequalities are vacuous at every size a program reaches; the identities beneath them were\n"
"  tested.\n"
"- **Programs** (referee B, own code, exact rationals): the averaging tree built from the notes' recipe equals\n"
"  K_U/10^(n+m′) on 605,695 pairs of strings, the largest leaf factor exactly 1; C4.36's construction equals a\n"
"  transcription of `delta` on every root of 288 small cases (and 552 more); the notes' three table values (0, −7/40,\n"
"  −5/256); 6,881,280 deadline comparisons with no disagreement; every required mutant fails. Referee A: F ≤ 2^k for every\n"
"  p ≤ 400, the row identity exact, rigorous bounds for the logarithms.\n"
"- **Rule notes of the checks.** Referee A: its in-script memory bound may not be enforced on that machine; it read the\n"
"  bodies of C4.45's rate theorems. Referee B: NINE looks at its run folder before the due time (polling, against the\n"
"  one-look rule); a relaunch after a lost execute bit; one process of its own stopped by a PID taken from the process\n"
"  list. The coordinator: a wrong pointer in the assignments file (corrected there). The compile: ivory's load above the\n"
"  rule's limit at its start (nothing computed there); one small output written under /tmp by a mistaken redirection,\n"
"  deleted in the next call; its write of the report declined by the harness and recorded by the coordinator.\n"
"\n")
C45 = (
"## C4.45 Conjecture 4, the projection estimate (1) of C4.36's §3.2 in Lean, on three ranges, with its own unweighted joint-law estimate (contributed by Lumen; pull request 223, issues 221 and 222; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/line-energy/`; checks `contrib-checks/pr223/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified (`Lifts`, `Lines` and the thirteen modules;\n"
"  Lean 4.36.0, Mathlib `fc4f59e5`, warnings as errors; 74 public theorems, standard axioms only: 66 on the three, 8 on\n"
"  fewer); the named statements audited twice here against the recorded text (referee A hypothesis by hypothesis with every\n"
"  constant of the proof guide in exact arithmetic; referee B with the objects rebuilt from the CRT definition by its own\n"
"  programs): no error, no gap, no counterexample, no difference between a named Lean statement and the text it replaces.\n"
"  The method: one orthogonality inequality (`localized`) used at two scales. Conjecture 4 is decided by nothing here.\n"
"  **Not claimed / must not be read as:** that C4.36's §3.3 (C4.46), §3.4 with its identification (2), §4 to §7, C4.36's\n"
"  theorem, C4.37's transfer, C4.38, C4.44's sampler, the chain, any threshold's effectivity, a pinned statement or\n"
"  conjecture 4 is in Lean; that (1) is in Lean at every depth or from depth 160,600; that §3.1 at m = ⌊i/100⌋ with exponent\n"
"  1/20 is in Lean; that \"checked by the author\" is a check here.\n"
"- **The statement** (referee A's section (j), with referee B's closing section): for every prime p ≥ 5 and every R ≥ 1\n"
"  prime to p, b = pR, the quantity (1) of C4.36 §3.2 with C4.36's own objects (the root uniform on any unit class a₀ mod p,\n"
"  a₀ = 2 included; the lower test any function of the whole lower root y mod p^r bounded by one; the two CRT words\n"
"  R^i·(R^(−i)·y^e mod p^i), e = 2, 3, divided by b^r, m digits; two independent refreshes of the top l digits within their\n"
"  classes mod R^l; any complex test of the words bounded by one) is bounded in Lean on three ranges: `rate400`:\n"
"  R ≤ p^(15/2), m = ⌊i/100⌋, 1 ≤ l ≤ 801, i ≥ 160,900, |(1)| ≤ p^(−i/400) (the range of C4.36 and of reading R1);\n"
"  `rate4000`: R ≤ p⁹, m = ⌊i/1000⌋, 1 ≤ l ≤ 1130, i ≥ 2,267,000, p^(−i/4000) (C4.37 §2.1 at A = 9, reading R2); `rateA`:\n"
"  any natural A, R ≤ p^A, m = ⌊i/(100(A+1))⌋, l ≥ 1, 2l + 7 ≤ m, p^(−i/(400(A+1))) (C4.44 §3.1, the third reading R4: the\n"
"  exponent R4 derived, not a weaker one). Also in Lean: the unweighted word error per root class (L¹ distance from uniform\n"
"  of the two words given the root's class), Δ_a ≤ 22/p^g when b^m·p^g ≤ p^d, d = ⌊(⌊i/2⌋ − m)/5⌋ (`word_error`), and\n"
"  Δ_a ≤ p^(−i/20) when R ≤ p^A and 100(A+1)m ≤ i (`wide_error`); |C|² ≤ 89/p^k (`projection_bound`).\n"
"- **Points for the record** (none a defect). (i) Both depth cutoffs are exact (first failures of the arithmetic at\n"
"  i = 160,899 and 2,266,999); check A of pull request 204 says (1) from depth 160,600: at Lean level it is 160,900; the\n"
"  record's range i ≥ ⌈p^(2/5)⌉ meets the first cutoff once p ≥ 10,384,446,717,987, and R2's and R4's own thresholds are\n"
"  stronger than the other two. (ii) C4.36's §3.1 AS WRITTEN (exponent 1/20 at m = ⌊i/100⌋) is not in Lean (the notes say\n"
"  so; at that block length Lean gives about p^(−9i/500) at R ≤ p⁷); both referees listed every use of §3.1 in C4.36 to\n"
"  C4.44: each goes through (1), so (1) no longer rests on the written §3.1 and nothing else does. (iii) From the compiled\n"
"  statements: `projection_bound` is stated for `correl`, equal to `original` through `alignment` (needs a₀ < p);\n"
"  `word_error` and `wide_error` carry p prime (> 3, resp. ≥ 5), m > 0, a and c prime to p, and need neither gcd(p, R) = 1\n"
"  nor the CRT condition. (iv) The inequality also holds for tied refreshes, so that the two refreshes are independent rests\n"
"  on the definition `redraw` (read by both, rebuilt from the digits by referee B). (v) R4's corrected threshold\n"
"  i ≥ 200(A+1)(h+4) meets `rateA`'s m ≥ 2l + 7; the uncorrected form with h + 2 does not; both are dominated by i ≥ d₀.\n"
"  (vi) The three rates, `word_error`, `wide_error` and the 89/p^k form are vacuous at every size a program reaches and are\n"
"  untested numerically; tested exactly: the objects, the constants (X² + XY ≤ 1 + 11Y, 22, 89), `localized` (holds on every\n"
"  block, fails across two blocks and on a block with non-units, as the notes' obstruction at p = 5, m = 3 says); a small\n"
"  exact case (p = 5, R = 1, i = 6) where the worst |C|² = 0.2435 exceeds p^(−k), so the error term is not removable there;\n"
"  referee B's detached run (R > 1, up to 9,765,625 roots): every test of every case holds.\n"
"- **Rule notes of the checks.** Referee A: the second machine refused the in-script memory bound and the sub-second script\n"
"  ran without one. Referee B: one file edit on ivory without the wrapper; a first run on the second machine without an\n"
"  effective bound; one wrong mutant formula corrected and rerun. The compile: as in C4.46.\n"
"\n")
t = get(E); i = t.index("## C4.44 "); files[E] = t[:i] + C46 + C45 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.46, C4.45 above C4.44", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr223/", "contrib-checks/pr225/", "contrib-checks/compile-2026-12-28c/",\n', "")
rep(PP, '"C4.43", "C4.44", "Z12.9"', '"C4.43", "C4.44", "C4.45", "C4.46", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 223 and 225"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 220 are checked and recorded;", "Pull requests\n  46 to 225 are checked and recorded;")
NB = ("- **The projection estimate (1) of C4.36's section 3.2 in Lean** (contributed by Lumen, pull request 223, statements\n"
"  audited twice here and compiled: `contrib-checks/pr223/`): with C4.36's own objects, on three ranges (R ≤ p^(15/2) from\n"
"  depth 160,900; R ≤ p⁹ from depth 2,267,000; R ≤ p^A with m ≥ 2l + 7), with the exponents of C4.36, C4.37 at A = 9 and\n"
"  C4.44; also an unweighted word-error estimate per root class; proved in Lean, contributed, compiled here unmodified;\n"
"  conjecture 4 is decided by nothing here (`contrib/lumen/line-energy/`; `EXPERIMENTS.md` C4.45).\n"
"- **The passage through the cutoff weights of C4.36's section 3.3 in Lean** (contributed by Lumen, pull request 225,\n"
"  statements audited twice here and compiled: `contrib-checks/pr225/`): the cutoff weight divided by 100^i is an exact\n"
"  average of bounded products, so the estimate of C4.45 passes to the weighted fixed-set tests (U a set of nonzero digits)\n"
"  and to exponential tests with deadlines at cost 100^i (the written cost was 1024^i); proved in Lean, contributed,\n"
"  compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/bin-signs/`; `EXPERIMENTS.md` C4.46).\n")
rep(OP, "`EXPERIMENTS.md` C4.44).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.44).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("`realize` and `pair` (C4.42).\n", a) + len("`realize` and `pair` (C4.42).\n")
TB = ("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (the\n"
"selection step, C4.39; `from_counts`, C4.41; `realize` and `pair`, C4.42) and two analytic steps of C4.36's section 3,\n"
"proved in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: the projection\n"
"estimate (1) on three ranges (C4.45) and the passage through the cutoff weights for fixed-set and deadline tests (C4.46).\n"
"What is left, in this order: (1) C4.36's §3.4, the identification (2) of the projected law (the class structure of the\n"
"refreshed words and the reweighted draw, killed at the cap); (2) the absorption and the summation over the tests as Lean\n"
"statements at the record's parameters (now one substitution and a written count); (3) the drift (4) and §5 to §7\n"
"(potential, mass); (4) the transfer estimate of C4.37; then effective thresholds and a reading by a person. Conjecture 4\n"
"is decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"nothing formalised(\s+)beyond(\s+)finite steps", r"in Lean only finite steps and two analytic\1steps of C4.36's section 3, C4.45 and C4.46", t); assert c == 3, c; files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "nothing formalised beyond finite steps (3 places)", "new": "in Lean only finite steps and two analytic steps of C4.36's section 3, C4.45 and C4.46", "times": 3})
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "nothing formalised beyond finite steps, no effective threshold)",
        "in Lean only finite steps and two analytic steps of C4.36's section 3, C4.45 and C4.46, which decide nothing about conjecture 4; no effective threshold)")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.45, C4.46 recorded (pull requests 223, 225, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the projection estimate (1) of C4.36's §3.2 on three ranges and the passage through the cutoff weights of its §3.3 at cost 100^i; §3.4 and onward stay written; no claim open; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = f"## {DAY}: daily cycle 49"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 166):** C4.45, C4.46 recorded (pull requests 223, 225); pointers C4.36, C4.37, C4.41, C4.44; OPEN (1(e), 46 to 225, contributed bullets, target B rewritten, \"nothing formalised beyond finite steps\" made true in three places), README one clause; pr223/pr225/compile-2026-12-28c exclusion removed; plan line 4: pull requests 223 and 225 checked and recorded, no claim open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r166_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
