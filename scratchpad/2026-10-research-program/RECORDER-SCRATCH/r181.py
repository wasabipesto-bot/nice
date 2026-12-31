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
def wrap(s, w=120): return "\n".join(textwrap.wrap(s, w, break_on_hyphens=False, break_long_words=False)) + "\n"
def bwrap(s, w=120, ind="  "): return "\n".join(textwrap.wrap(s, w, subsequent_indent=ind, break_on_hyphens=False, break_long_words=False)) + "\n"
raw = (R/"RECORDER-SCRATCH/r181_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 2 and "@DAY" not in ENT
import re as _re
def flat(s): return " ".join(s.split())
CL = " (contributed by Lumen;"
PTR = {
 "## C4.79 ": f"[{DAY}: its `twice_cutoff`, `upper` and `depth` are evaluated at the record's parameters in C4.80, which gives the right side of display (2) under the hypotheses printed there]",
 "## C4.77 ": f"[{DAY}: its weights and its partition of I are the weights and the selector of the two averages of C4.81]",
 "## C4.37 ": f"[{DAY}: its display (2), for the parameters of its §1, is in Lean with the constant one (C4.80, given C4.79), and its display (4) for trigonometric polynomial tests of degree at most 2D and sup norm at most one, chosen per interval, with the mean of each test defined by Riemann sums (C4.81, given C4.80); the two strip estimates of its §2.4 are claimed (issue 293); (1), (5), the identification of that mean with the normalised integral and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), the resonance count of C4.37 §2.2, its §2.3 up to display (2) and display (4) of its §2.4 for polynomial tests are in Lean (C4.72 to C4.81); the estimate itself is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.79 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.81, C4.80 above C4.79", "times": 1})
PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr290/", "contrib-checks/pr292/",\n', "")
rep(PP, '"C4.78", "C4.79", "Z12.9"', '"C4.78", "C4.79", "C4.80", "C4.81", "Z12.9"', log=False)
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check, merged and not yet refereed or recorded: pull requests 290"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
assert get(OP).count("Claimed: issue 293 (the two boundary-strip probabilities of C4.37 §2.4, in Lean; part of step (3) of target B). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 288 are checked and recorded", "Pull requests\n  46 to 292 are checked and recorded")
t = get(OP)
n2, c = _re.subn(r"eight(\s+)entries(\s+)on(\s+)C4\.37(\s+)§2(\s+)\(C4\.72(\s+)to(\s+)C4\.79\)", r"ten\1entries\2on\3C4.37\4§2\5(C4.72\6to\7C4.81)", t); assert c == 2, c
n2, c2 = _re.subn(r"eight(\s+)entries(\s+)on(\s+)C4\.37(\s+)§2,(\s+)C4\.72(\s+)to(\s+)C4\.79", r"ten\1entries\2on\3C4.37\4§2,\5C4.72\6to\7C4.81", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "eight entries on C4.37 §2 (C4.72 to C4.79) x4", "new": "ten entries ... C4.81", "times": 4})
t = get(OP); a = t.index("- **The sum over the dyadic frequency shells of C4.37 §2.3, in Lean**"); b = t.index("`EXPERIMENTS.md` C4.79).", a) + len("`EXPERIMENTS.md` C4.79).")
old79 = t[a:b]; fl = flat(old79)
o = "display (2) itself, its saving and the derivation of the hypotheses from the record's parameters are not in Lean (delivered in pull request 290, under check);"
assert fl.count(o) == 1
fl = fl.replace(o, "display (2) itself, its saving and the derivation of the hypotheses from the record's parameters are not part of it (they are C4.80);")
new79 = bwrap(fl, 124).rstrip("\n")
files[OP] = t[:a] + new79 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old79, "new": new79, "times": 1})
NB = bwrap("- **Display (2) of C4.37 in Lean for the parameters of its §1, with the constant one** (contributed by Lumen, pull request "
"290, statements audited twice here and compiled: `contrib-checks/pr290/`): for integers b ≥ 2, reals c, γ > 0 with 100γ < "
"min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d) and any shift, with m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉ "
"and I cut into ⌈b^(m+3γi)/4⌉ equal half-open intervals, Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² ≤ b^(−10γi); given C4.79; under "
"displayed finite hypotheses, which force i ≥ ⌈100/γ⌉ > 50,000 and b ≥ 10i, so no base in any computed range satisfies them "
"and no bound has content at a reachable size; not display (4), not the transfer estimate; proved in Lean, contributed, "
"compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/finite-saving/`; `EXPERIMENTS.md` C4.80).", 124) + bwrap(
"- **Display (4) of C4.37 §2.4 in Lean for trigonometric polynomial tests** (contributed by Lumen, pull request 292, statements "
"audited twice here and compiled: `contrib-checks/pr292/`): on any grid of C4.78 and for any shift, for complex trigonometric "
"polynomials, one per interval, with frequencies in the closed box |k|∞ ≤ L and modulus at most one, the squared difference "
"between the grid mean of the tests along the curve and Σ_J Pr(J)·(the constant coefficient) is at most the weighted mean "
"square of (2) over 0 < |k|∞ ≤ L, with no factor for the number of intervals or of modes; with C4.80 at the parameters of "
"§1 the difference is at most b^(−5γi), this last given C4.80; polynomial tests only; the mean of a test is defined by "
"Riemann sums and proved equal to the constant coefficient, its equality with the normalised integral is on paper; not the "
"strip estimates of §2.4 (claimed, issue 293), not the transfer estimate; proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/polynomial-tests/`; `EXPERIMENTS.md` C4.81).", 124)
rep(OP, "`EXPERIMENTS.md` C4.79).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.79).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
assert fl.count("and ten entries on C4.37 §2 (C4.72 to C4.81), proved in Lean") == 1
k0 = "(C4.78) and the sum over the dyadic shells up to an inclusive cutoff, which bounds the left side of display (2) by a finite expression (C4.79), each under displayed finite hypotheses; delivered in pull requests 290 and 292, under check, not recorded:"
s0 = fl.index(k0); s1 = fl.index("and its thresholds;", s0) + len("and its thresholds;")
S3 = ("(C4.78), the sum over the dyadic shells up to an inclusive cutoff, which bounds the left side of display (2) by a finite "
"expression (C4.79), display (2) itself for the parameters of §1 with the constant one (C4.80) and display (4) of §2.4 for "
"trigonometric polynomial tests of degree at most 2D and sup norm at most one chosen per interval, the mean of a test defined "
"by Riemann sums (C4.81), each under displayed finite hypotheses; claimed: the two strip estimates of §2.4 (issue 293); open: "
"(1) and (5) of C4.37, the identification of the Riemann-sum mean with the normalised integral (written in the notes, not in "
"Lean), the passage from polynomial tests to the tests the later sections use, and its thresholds;")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 3, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check, merged", "under check, not recorded", "eight entries on C4.37", "pull request 290, under check", "pull requests 290 and 292"]:
    assert bad not in flat(t), bad
assert "claim up to issue 291 was delivered" in t
n2 = _re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
rep(RM, "and eight entries on C4.37 §2, C4.72 to C4.79 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, summed over one shell and over the dyadic shells up to a cutoff, under displayed finite hypotheses),",
        "and ten entries on C4.37 §2, C4.72 to C4.81 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, summed over one shell and over the dyadic shells up to a cutoff, its display (2) for the parameters of its §1 and its display (4) for polynomial tests, under displayed finite hypotheses),")
rep(RM, "eight entries on C4.37 §2, C4.72 to C4.79)", "ten entries on C4.37 §2, C4.72 to C4.81)")
assert "eight entries" not in get(RM)
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.80, C4.81 recorded (pull requests 290, 292, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): display (2) of C4.37 for the parameters of its §1 with the constant one (given C4.79) and display (4) of its §2.4 for trigonometric polynomial tests, the mean defined by Riemann sums (given C4.80), both from b ≥ 500,010 and i ≥ 50,001, no content at a reachable size; of step (3) of target B the resonance count, §2.3 up to display (2) and display (4) for polynomial tests are in Lean, the strip estimates, (1), (5) and the thresholds are not; issue 293 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-30: daily cycle 51"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 181):** C4.80 (pull request 290: display (2) of C4.37 for the parameters of its §1, constant one, given C4.79), C4.81 (292: display (4) of its §2.4 for polynomial tests, given C4.80) recorded; pointers C4.37, C4.41, C4.77, C4.79; OPEN (1(e) under check nothing; 46 to 292; two contributed bullets; the C4.79 bullet made true; target B step (3); \"eight entries\" now \"ten entries on C4.37 §2 (C4.72 to C4.81)\" in four places), README two clauses; pr290/pr292 exclusion removed; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r181_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
