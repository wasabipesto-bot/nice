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
raw = (R/"RECORDER-SCRATCH/r183_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 4 and "@DAY" not in ENT
import re as _re
def flat(s): return " ".join(s.split())
CL = " (contributed by Lumen;"
PTR = {
 "## C4.85 ": f"[{DAY}: of the list \"what the later steps of §3 need of F and is not proved here\", the polynomial form and periodicity of F, its coefficients (triangular factors times the sampled coefficients of the node values) and the energy bound are in Lean (C4.86), the low-frequency bound for those coefficients under cancellation on parents (C4.87), and that cancellation for the difference test together with \"Πφ keeps the cell condition\" (C4.88); the translation average, the Taylor step and identity (6) for this F are not]",
 "## C4.81 ": f"[{DAY}: its `parseval` on the parent grid is the Bessel step of C4.87 and the grid mean of C4.89; its `equation_four` applied to |A(τ_s, ·)|²/4 is `frozen` of C4.89]",
 "## C4.37 ": f"[{DAY}: for the finite smoothing construction of C4.84 and C4.85 (not its convolution) four further parts of its §3 are in Lean: the Fourier form with sampled coefficients and the bound Σ|c|² ≤ 4 (C4.86), the low-frequency estimate of the fifth paragraph with the total 64π²·b^(2−4m/3) under a cancellation hypothesis (C4.87), that cancellation for the difference of a digit test and its parent average (C4.88), and, for any trigonometric polynomial bounded by two, the translation average, its square as a test of degree 2D with its mean, and display (4) at arbitrary frozen times (C4.89; not the freezing step); the cost of freezing is claimed (issue 309); the first Cauchy–Schwarz step, the unfreezing, the translation of the sample, the high modes, (6), (5), (1), the identification of the Riemann-sum mean with the normalised integral and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), §2 of C4.37 and the cost of the stability requirement of §4 are in Lean (C4.72 to C4.83), and for §3 a finite alternative construction with its Fourier form, its low-frequency estimate and the translation average (C4.84 to C4.89); the estimate itself is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.85 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.89, C4.88, C4.87, C4.86 above C4.85", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); ln = [l for l in t.split("\n") if '"contrib-checks/pr302/"' in l]; assert len(ln) == 1
assert all(x in ln[0] for x in ['"contrib-checks/pr304/"', '"contrib-checks/pr306/"', '"contrib-checks/pr308/"']) and ln[0].count('"contrib-checks/') == 4
rep(PP, ln[0] + "\n", "")
rep(PP, '"C4.84", "C4.85", "Z12.9"', '"C4.84", "C4.85", "C4.86", "C4.87", "C4.88", "C4.89", "Z12.9"', log=False)
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 302, 304, 306 and 308"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
assert get(OP).count("Claimed: issue 309 (the cost of freezing the time argument in the translation average of C4.37 §3 and the reduction to display (6) on the sample, in Lean; part of step (3) of target B). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 300 are checked and recorded; every\n  claim up to issue 299 was delivered", "Pull requests\n  46 to 308 are checked and recorded; every\n  claim up to issue 307 was delivered")
t = get(OP)
n2, c = _re.subn(r"fourteen(\s+)entries(\s+)on(\s+)C4\.37(\s+)\(C4\.72(\s+)to(\s+)C4\.85\)", r"eighteen\1entries\2on\3C4.37\4(C4.72\5to\6C4.89)", t); assert c == 2, c
n2, c2 = _re.subn(r"fourteen(\s+)entries(\s+)on(\s+)C4\.37,(\s+)C4\.72(\s+)to(\s+)C4\.85", r"eighteen\1entries\2on\3C4.37,\4C4.72\5to\6C4.89", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "fourteen entries ... C4.85 x4", "new": "eighteen entries on C4.37 (C4.72 to C4.89)", "times": 4})
t = get(OP); a = t.index("- **The product of that smoother on the square"); b = t.index("C4.85).", a) + len("C4.85).")
old85 = t[a:b]; fl = flat(old85)
o = "that it is a trigonometric polynomial, its coefficients, Σ|F̂|² ≤ 4 and the later steps of §3 are not proved for it (under check, pull request 302);"
assert fl.count(o) == 1
fl = fl.replace(o, "the later steps of §3 (the translation average and (6) for this F) are not proved for it (the polynomial form, the coefficients and the energy bound are C4.86);")
new85 = bwrap(fl, 124).rstrip("\n")
files[OP] = t[:a] + new85 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old85, "new": new85, "times": 1})
NB = bwrap("- **The Fourier form of the finite product smoother of C4.85, in Lean** (contributed by Lumen, pull request 302, "
"statements audited twice here and compiled: `contrib-checks/pr302/`): the node sum F is, at every real point, the "
"trigonometric polynomial Σ_{|k|∞≤D} c(k)e(k·z) with c(k) = (triangular factor)·(triangular factor)·s_q(k), s_q the "
"SAMPLED coefficient of the node values of f; c vanishes at the edge of the box, |c| ≤ |s_q|, c(0) is the node mean, and "
"for 1 ≤ D ≤ q the squares of the coefficients sum to at most the node mean square of f (at most 4 when |f| ≤ 2); given "
"C4.85, C4.84 and C4.81; the finite node sum with sampled coefficients, not the record's F̂ (the record's comparison with f̂ "
"is false for it); no limit of range; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by "
"nothing here (`contrib/lumen/smoother-spectrum/`; `EXPERIMENTS.md` C4.86).", 124) + bwrap(
"- **The low-frequency estimate of the fifth paragraph of C4.37 §3 for that smoother, under cancellation on parents, in "
"Lean** (contributed by Lumen, pull request 304, statements audited twice here and compiled: `contrib-checks/pr304/`): if "
"the samples of f sum to zero on every parent square of side 1/P (a hypothesis), Σ_{|k|∞≤T}|c(k)|² ≤ (4πT/P)²·(node mean "
"square) and |c(k)| ≤ 8π|k|∞/P for |f| ≤ 2; on the mesh of C4.85 the weighted low sum is at most 64π²·b^(2−4m/3), a "
"smaller total than the record's O(b^(2−2m/3)); given C4.86 and C4.81; for the finite construction, not the record's F̂; "
"no limit of range, the record's own range beyond any computation; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/parent-cancellation/`; `EXPERIMENTS.md` C4.87).", 124) + bwrap(
"- **The cancellation on parents for the difference of a digit test and its parent average, and a prepared test for C4.37 "
"§3, in Lean** (contributed by Lumen, pull request 306, statements audited twice here and compiled: "
"`contrib-checks/pr306/`): for φ bounded by one and constant on the cells, f = φ minus the equal-weight mean of its child "
"values keeps the cells, its node values sum to zero on every parent of every aligned mesh, and its node mean square is at "
"most one; for the smoothed F, a(0, 0) = 0, Σ|a|² ≤ 1 and the low sum at most 16π²·b^(2−4m/3) (given C4.86 and C4.87); "
"`prepared_test` puts these together with the sup, Lipschitz and smoothing bounds of C4.85 (those given C4.85) under the "
"hypotheses of display (2), with the range of C4.82; the Lean difference test is the record's f = φ − Πφ on paper, not in "
"Lean; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/digit-centering/`; `EXPERIMENTS.md` C4.88).", 124) + bwrap(
"- **The translation average of C4.37 §3 for a trigonometric polynomial, its square and display (4) at arbitrary frozen "
"times, in Lean** (contributed by Lumen, pull request 308, statements audited twice here and compiled: "
"`contrib-checks/pr308/`): for any trigonometric polynomial F of degree at most D, the average A(t, z) = "
"H^(−1)Σ_{h<H} F(z + hβ(2t, 3t²)) has the coefficients a_k·p_k(t), |A(t, ·)|² is a polynomial of degree 2D with mean "
"Σ_k|a_k|²|p_k(t)|², and for |F| ≤ 2, under the hypotheses of display (2), display (4) applied to |A(τ_s, ·)|²/4 with any "
"reals τ_s gives an error at most 4·b^(−5γi) (`frozen`, given C4.81, with the range of C4.82); any polynomial bounded by two, "
"not the record's convolution; `frozen` is display (4) at arbitrary frozen times and not the freezing step; proved in Lean, "
"contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/translation-square/`; "
"`EXPERIMENTS.md` C4.89).", 124)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.85)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
assert fl.count("and eighteen entries on C4.37 (C4.72 to C4.89), proved in Lean") == 1
s0 = fl.index("besides, for the first step of §3, a finite smoothing construction"); s1 = fl.index("and its thresholds;", s0) + len("and its thresholds;")
S3 = ("besides, for §3, a finite construction that is not the record's convolution: Fejér weights on nodes "
"(C4.84), their product with the three estimates of the first two paragraphs of §3 (C4.85, given C4.82 and "
"C4.84), its Fourier form with sampled coefficients and energy bound (C4.86), the low-frequency estimate of the fifth "
"paragraph under cancellation on parents (C4.87, given C4.86 and C4.81), that cancellation and a prepared test for "
"the difference of a digit test and its parent average (C4.88, given C4.85 to C4.87), and, for any trigonometric polynomial "
"bounded by two, the translation average, its square with its mean, and display (4) at "
"arbitrary frozen times (C4.89, given C4.81; not the freezing step); claimed: the cost of freezing and the "
"reduction to display (6) on the sample (issue 309); open and unclaimed, in the order of §3: the translation of the sample "
"with its end loss and Taylor error (third paragraph), the first Cauchy–Schwarz step, the unfreezing and the replacement "
"of Pr(J) by w/|I| (fourth paragraph), the high-mode estimate (sixth paragraph), the assembly of display (6) and of (5); then "
"(1) of C4.37; also open: the identification of the Riemann-sum mean with the normalised integral (on paper) "
"and its thresholds;")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 6, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "fourteen entries", "(pull request 302)", "pull requests 304, 306, 308", "under check, pull"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM); n2, c = _re.subn(r"fourteen entries on C4\.37, C4\.72 to C4\.85", "eighteen entries on C4.37, C4.72 to C4.89", t); assert c == 2, c
files[RM] = n2; LOG.append({"file": RM, "line": 0, "old": "fourteen entries x2", "new": "eighteen entries", "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.86 to C4.89 recorded (pull requests 302, 304, 306, 308, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): for the finite smoothing construction of C4.84 and C4.85 (not the record's convolution) its Fourier form with sampled coefficients and energy bound, the low-frequency estimate under cancellation on parents (given C4.86 and C4.81), that cancellation for the difference of a digit test and its parent average (the record's f on paper), and for any trigonometric polynomial bounded by two the translation average, its square and display (4) at arbitrary frozen times (not the freezing step); of step (3) of target B, §2 of C4.37 and the cost of the stability requirement of §4 are in Lean, and for §3 a finite alternative construction with its Fourier form, its low-frequency estimate, the parent cancellation and the translation average; the freezing step, (6), (5), (1) and the thresholds are not; issue 309 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-31: daily cycle 52"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 183):** C4.86 (pull request 302: the Fourier form of the finite smoother, sampled coefficients, energy ≤ 4), C4.87 (304: the low-frequency estimate under cancellation on parents, given C4.86 and C4.81), C4.88 (306: that cancellation for the difference test and a prepared test, given C4.86 and C4.87), C4.89 (308: the translation average, its square and display (4) at arbitrary frozen times, `frozen` given C4.81; not the freezing step) recorded; pointers C4.37, C4.41, C4.81, C4.85; OPEN (1(e) under check nothing; 46 to 308, issue 307; four contributed bullets; the C4.85 bullet; target B step (3) with the open parts in the order of §3; \"fourteen entries\" now \"eighteen entries on C4.37 (C4.72 to C4.89)\" in four places), README two counts; the pr302 to pr308 exclusion removed; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r183_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
