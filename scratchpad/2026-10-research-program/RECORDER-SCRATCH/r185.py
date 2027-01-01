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
import textwrap
DAY = sys.argv[2]

HZ = re.compile(r"^\s*([-+*>]\s|\d+[.)]\s|#)")
def _safe(ls):
    for _ in range(50):
        bad = [k for k in range(1, len(ls)) if HZ.match(ls[k])]
        if not bad: return ls
        k = bad[0]; ind = ls[k][:len(ls[k]) - len(ls[k].lstrip())]
        pw = ls[k-1].rsplit(" ", 1); assert len(pw) == 2
        ls[k-1] = pw[0]; ls[k] = ind + pw[1] + " " + ls[k].lstrip()
    raise AssertionError("hazard")
def wrap(s, w=120): return "\n".join(_safe(textwrap.wrap(s, w, break_on_hyphens=False, break_long_words=False))) + "\n"
def bwrap(s, w=120, ind="  "): return "\n".join(_safe(textwrap.wrap(s, w, subsequent_indent=ind, break_on_hyphens=False, break_long_words=False))) + "\n"
raw = (R/"RECORDER-SCRATCH/r185_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 5 and "@DAY" not in ENT
import re as _re
def flat(s): return " ".join(s.split())
CL = " (contributed by Lumen;"
PTR = {
 "## C4.91 ": f"[{DAY}: the hypotheses of its `saving` hold in Lean at the record's parameters with a = b^(−3γi) for every frequency with b^(m/3) < |k|∞ ≤ D (C4.92); they were on paper until then]",
 "## C4.90 ": f"[{DAY}: its `on_sample` and `bounded_test` are used by C4.92 with the Lipschitz hypothesis discharged for the prepared polynomial of C4.88 (in Lean; claim 313 delivered); display (6) as an integral is still not in Lean]",
 "## C4.89 ": f"[{DAY}: its `meanShift` and `mean_bound` are used by C4.93 (the translation of the sample)]",
 "## C4.88 ": f"[{DAY}: the join with C4.90 is in Lean (C4.92), and its smoothing bound (the seventh conclusion of `prepared_test`) is the binding term of C4.94; the identification of its difference test with φ − Πφ is still on paper]",
 "## C4.87 ": f"[{DAY}: its `mem_radius` fixes the low/high boundary in C4.92]",
 "## C4.82 ": f"[{DAY}: its `coarse` is the strip bound of C4.93]",
 "## C4.46 ": f"[{DAY}: its `allowed`, `signs` and `Sep.transfer` carry the transfer to the clean indicator in C4.95, and its `digits` defines the digit words of C4.96]",
 "## C4.37 ": f"[{DAY}: on the sampled route its §3 is in Lean through display (5) in a corner-mean form (C4.92 to C4.94; the identification with the area average on paper) and its §4 down to the one-step recursion (C4.95, C4.96, given C4.94 and C4.46; the factor's identification with p_i/p_(i−1) on paper; the bounds weaker than the trivial one below b = 2^2000); (1), ordinary and stable, with a uniform threshold is claimed (issue 323); display (6) as an integral, its unfreezing, the identification of the Riemann-sum mean with the normalised integral and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), §2 of C4.37, a finite sampled route through §3 to a corner-mean form of (5) and §4 to its one-step recursion are in Lean (C4.72 to C4.96); (1) and the estimate itself are not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 9, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.91 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.96, C4.95, C4.94, C4.93, C4.92 above C4.91", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); a = t.index("    # batch 19 (2027-01-01)"); b = t.index('"contrib-checks/compile-2027-01-01/",\n', a) + len('"contrib-checks/compile-2027-01-01/",\n')
blk = t[a:b]; assert blk.count("\n") == 2 and blk.count('"contrib-checks/pr3') == 5, blk
files[PP] = t[:a] + t[b:]
LOG.append({"file": PP, "line": t[:a].count("\n") + 1, "old": blk, "new": "", "times": 1})
rep(PP, '"C4.90", "C4.91", "Z12.9"', '"C4.90", "C4.91", "C4.92", "C4.93", "C4.94", "C4.95", "C4.96", "Z12.9"')
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 314, 316, 318, 320 and 322"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
assert get(OP).count("Claimed: issue 323 (display (1) of C4.37, ordinary and stable, on the shifted grid with a uniform threshold, in Lean; the last part of step (3) of target B). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 312 are checked and recorded; every\n  claim up to issue 311 was delivered", "Pull requests\n  46 to 322 are checked and recorded; every\n  claim up to issue 321 was delivered")
rep(OP, "its hypotheses at the record's parameters on paper only (issue 313)", "its hypotheses at the record's parameters in Lean (C4.92)")
t = get(OP)
n2, c = _re.subn(r"twenty(\s+)entries(\s+)on(\s+)C4\.37(\s+)\(C4\.72(\s+)to(\s+)C4\.91\)", r"twenty-five\1entries\2on\3C4.37\4(C4.72\5to\6C4.96)", t); assert c == 2, c
n2, c2 = _re.subn(r"twenty(\s+)entries(\s+)on(\s+)C4\.37,(\s+)C4\.72(\s+)to(\s+)C4\.91", r"twenty-five\1entries\2on\3C4.37,\4C4.72\5to\6C4.96", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "twenty entries x4", "new": "twenty-five entries on C4.37 (C4.72 to C4.96)", "times": 4})
NB = bwrap("- **The record's scales and the assembly of the sampled form for the translated digit polynomial, in Lean** "
"(contributed by Lumen, pull request 314, statements audited twice here and compiled: `contrib-checks/pr314/`): at the "
"parameters of C4.37 §1 and §3 with the record's H = ⌊b^(−γi)/β⌋, β = b^(i−m)/N: H ≥ 1 and Hβ ≤ b^(−γi); every "
"hypothesis of `saving` of C4.91 at a = b^(−3γi) for the frequencies with b^(m/3) < |k|∞ ≤ D and of `on_sample` of "
"C4.90; hence, for the prepared polynomial of C4.88, Σ_k|a_k|²ρ_k ≤ (16π² + 833)·b^(−3γi) and E_j|A(t_j, Z_j)|² ≤ "
"(16π² + 1024π + 837)·b^(−3γi), and the same for |E_j U·A|² with any U bounded by one on the sample (given C4.78, C4.80, "
"C4.87, C4.88, C4.90 and C4.91); on the sample, not display (6): sample means ρ_k, the finite node-sum polynomial, the "
"step condition 16HβK ≤ N; the Lean difference test is the record's φ − Πφ on paper only; not the translation of the "
"sample, not (5), not (1); range from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed, "
"compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/translated-test/`; `EXPERIMENTS.md` "
"C4.92).", 124) + bwrap(
"- **The translation of the sample with its end loss, prefix stability and Taylor error, in Lean** (contributed by "
"Lumen, pull request 316, statements audited twice here and compiled: `contrib-checks/pr316/`): for any trigonometric "
"polynomial F of degree at most D with |F| ≤ 2 and the ASSUMED ℓ¹-Lipschitz bound 8πD, H ≥ 1 with H/N ≤ 1/4 and RH/N ≤ "
"ε, and U bounded by one at the realized floor pairs, the sample means of U·F(Z) and of U·A(t, Z) differ by at most "
"4H/#W + 40πDR(H/N)² + 4p, and at the record's parameters by at most (32 + 40π + 36π²)·b^(−γi) (given C4.76, C4.80, "
"C4.81, C4.82 and C4.89); the Lipschitz bound a hypothesis; F any polynomial with the two hypotheses, not the record's "
"convolution; that the record's H is at least 1 is not in it (it is in C4.92); not the smoothing error, not a bound for "
"the translated average, not (5), not (1); range of `translation` from b ≥ 500,010, no content at any reachable size; "
"proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/sample-shift/`; `EXPERIMENTS.md` C4.93).", 124) + bwrap(
"- **Display (5) of C4.37 §3 in a corner-mean form, in Lean** (contributed by Lumen, pull request 318, statements "
"audited twice here and compiled: `contrib-checks/pr318/`): the sample mean of U(k)·(φ(z) − the equal-weight mean of φ at "
"the b² lower-left child corners of the parent of z) is at most C₀·b^(−γi/2) in modulus, C₀ = 96 + 40π + 72π² + "
"√(16π² + 1024π + 837) < 997.18, for every φ bounded by one and constant on the squares of side b^(−m) and every U "
"bounded by one on the realized pairs (given C4.88, C4.92 and C4.93); that the corner mean is the record's area average "
"Πφ is a paper argument, not in Lean (both referees: exactly when m ≥ 1, the children closed on the left and bottom and "
"φ constant on them); nothing for tests not flat at b^(−m) or for multipliers that read a digit beyond the prefix; not "
"§4, not (1); range from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/paired-replacement/`; `EXPERIMENTS.md` C4.94).", 124) + bwrap(
"- **The transfer to the joint clean indicator at cost 4^i, in Lean** (contributed by Lumen, pull request 320, "
"statements audited twice here and compiled: `contrib-checks/pr320/`): for any finite alphabet, forbidden set and "
"decoders of the prefix floors and of the b^(−m) address into words of lengths n and l, the sample mean of the observed "
"clean indicator minus its b^(−2)-mean over the b² children of the same parent is at most 2^(n+l)·C₀·b^(−γi/2), and "
"4^i·C₀·b^(−γi/2) when n + l = 2i (given C4.94 and C4.46); C4.37 §4 from (5) up to, not including, the count of "
"extensions; weaker than the trivial bound below b = 2^2000 ≈ 10^602.06; not A_i, not the recursion, not (1); proved "
"in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/clean-redraw/`; "
"`EXPERIMENTS.md` C4.95).", 124) + bwrap(
"- **The one-step recursion of C4.37 §4 on the digit words, in Lean** (contributed by Lumen, pull request 322, "
"statements audited twice here and compiled: `contrib-checks/pr322/`): with A_j the fraction of the grid points of "
"[1/2, 3/4) whose first j fractional base-b digits of t² and of t³ are 2j pairwise distinct digits of Z and L = max(0, "
"#Z − 2(i − 1)), |A_i − (L·max(0, L − 1)/b²)·A_(i−1)| ≤ 4^i·C₀·b^(−γi/2) (given C4.95); the identity behind it is "
"exact; that the factor is the record's p_i/p_(i−1) is on paper (exactly when #Z ≥ 2i − 2); the error is absolute and "
"weaker than the trivial bound below b = 2^2000, and display (1) needs it relative to the main term: not (1), not its "
"division by p_i, not the stable form, no threshold (claimed, issue 323); proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/clean-step/`; `EXPERIMENTS.md` C4.96).", 124)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.91)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
assert fl.count("and twenty-five entries on C4.37 (C4.72 to C4.96), proved in Lean") == 1
o1 = "(C4.91, given C4.72 to C4.74 and C4.76; its hypotheses at the record's parameters on paper only)"
assert fl.count(o1) == 1; fl = fl.replace(o1, "(C4.91, given C4.72 to C4.74 and C4.76; its hypotheses at the record's parameters in Lean, C4.92)")
s0 = fl.index("under check (merged 2027-01-01, not yet refereed or recorded):"); s1 = fl.index("with a uniform threshold (issue 323);", s0) + len("with a uniform threshold (issue 323);")
S3 = ("on the same route, the record's scales and the assembly of the sampled form with the hypotheses of C4.90 and C4.91 "
"discharged (C4.92), the translation of the sample with its end loss and Taylor error (C4.93; the Lipschitz bound a "
"hypothesis there), display (5) in a corner-mean form with the constant C₀ < 997.18 (C4.94, given C4.88, C4.92 and "
"C4.93; its identification with the area average on paper), the transfer to the joint clean indicator at cost 4^i "
"(C4.95, given C4.94 and C4.46) and the one-step recursion of §4 on the digit words (C4.96, given C4.95; its factor is "
"p_i/p_(i−1) on paper; the error is absolute, and the bounds of C4.95 and C4.96 are weaker than the trivial bound for "
"every base below 2^2000); claimed: (1) of C4.37, ordinary and stable, with a uniform threshold (issue 323);")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 6, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "twenty entries", "under check (merged", "on paper only (issue 313)", "record's parameters on paper only", "finite parent-average form"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM); n2, c = _re.subn(r"twenty entries on C4\.37, C4\.72 to C4\.91", "twenty-five entries on C4.37, C4.72 to C4.96", t); assert c == 2, c
files[RM] = n2; LOG.append({"file": RM, "line": 0, "old": "twenty entries x2", "new": "twenty-five entries", "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.92 to C4.96 recorded (pull requests 314, 316, 318, 320, 322, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice; one chain, each link given the earlier ones): the record's scales and the assembly of the sampled form (C4.92), the translation of the sample (C4.93, the Lipschitz bound a hypothesis), display (5) in a corner-mean form (C4.94, given C4.88, C4.92 and C4.93), the transfer to the joint clean indicator at cost 4^i (C4.95, given C4.94 and C4.46) and the one-step recursion of §4 on the digit words (C4.96, given C4.95); of step (3) of target B, on the sampled route, §3 of C4.37 through a corner-mean form of display (5) and §4 down to the one-step recursion are in Lean; the corner-mean identification and the factor's identification with p_i/p_(i−1) on paper; the bounds of C4.95 and C4.96 weaker than the trivial bound below 2^2000; (1), display (6) as an integral and the thresholds are not; issue 323 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-01: daily cycle 53"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 185):** C4.92 to C4.96 recorded (pull requests 314, 316, 318, 320, 322: the record's scales and the assembly of the sampled form; the translation of the sample, the Lipschitz bound a hypothesis; display (5) in a corner-mean form, given C4.88, C4.92 and C4.93, the identification with the area average on paper; the transfer to the joint clean indicator at cost 4^i, given C4.94 and C4.46; the one-step recursion on the digit words, given C4.95, its factor's identification on paper; the last two bounds weaker than the trivial bound below 2^2000); pointers C4.37, C4.41, C4.46, C4.82, C4.87, C4.88, C4.89, C4.90, C4.91; OPEN (1(e) under check nothing; 46 to 322, issue 321; five contributed bullets; the C4.91 bullet and sentence made true (its hypotheses at the record's parameters in Lean, C4.92); target B step (3); \"twenty entries\" now \"twenty-five entries on C4.37 (C4.72 to C4.96)\" in four places), README two counts; the batch-19 exclusion removed; slips of the assignment (guessed namespaces; the mutant a = b^(−4γi) expected to fail at the record's parameters, which fails only in the generic `Params` form; 2 as the trivial bound for the clean kernel, where it is 1; `in_torus` and `empirical` not listed for 322) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r185_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
