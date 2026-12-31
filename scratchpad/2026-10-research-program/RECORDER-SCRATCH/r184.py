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
raw = (R/"RECORDER-SCRATCH/r184_entries.txt").read_text().replace("@DAY@", DAY)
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
 "## C4.89 ": f"[{DAY}: its `frozen` is used at the cells' left endpoints by C4.90, which adds the cost of freezing the time, the return to the sample times and the first Cauchy–Schwarz step, ending in a sampled form of display (6); its `grid_mean` carries the cost to the diagonal; display (6) as an integral is still not in Lean]",
 "## C4.88 ": f"[{DAY}: the second and third conclusions of `prepared_test` are, by unfolding one definition, the two hypotheses on the polynomial of C4.90 (`Small`, `Regular`); no Lean statement joins them (claimed, issue 313)]",
 "## C4.81 ": f"[{DAY}: its `regroup` with a family constant in z gives the exact identity `target_tags` of C4.90, and its `weighted_cs` the Cauchy–Schwarz step there]",
 "## C4.76 ": f"[{DAY}: its window count (`window_card`) is used by C4.91 for a bound of the sampled response at one frequency]",
 "## C4.74 ": f"[{DAY}: its lag identity (`total`, `reciprocal_sum`) is used by C4.91 for a bound of the sampled response at one frequency]",
 "## C4.73 ": f"[{DAY}: its second-derivative estimate (`small_span`) is used by C4.91 for a bound of the sampled response at one frequency]",
 "## C4.72 ": f"[{DAY}: its first-derivative estimate (`first_derivative`) is used by C4.91 for a bound of the sampled response at one frequency]",
 "## C4.37 ": f"[{DAY}: on a route that stays on the sample (not its passage to an integral over t) two further parts of its §3 are in Lean: the first Cauchy–Schwarz step, the cost of freezing and the return to the sample, ending in |E_j G·A|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) with sampled ρ_k (C4.90, the Lipschitz bound a hypothesis), and ρ ≤ 1/H + 832/√(HβK) at one frequency under the step condition 16HβK ≤ N (C4.91); the check of its parameters in these hypotheses and the assembly are claimed (issue 313); display (6) as an integral, its unfreezing, the translation of the sample, (5), (1), the identification of the Riemann-sum mean with the normalised integral and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), §2 of C4.37 and the cost of the stability requirement of §4 are in Lean (C4.72 to C4.83), and for §3 a finite alternative construction with its Fourier form, its low-frequency estimate and the translation average (C4.84 to C4.89) and, on the sample, the fourth paragraph and a bound for one sampled response (C4.90, C4.91); the estimate itself is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 9, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.89 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.91, C4.90 above C4.89", "times": 1})
PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr310/", "contrib-checks/pr312/",\n', "")
rep(PP, '"C4.88", "C4.89", "Z12.9"', '"C4.88", "C4.89", "C4.90", "C4.91", "Z12.9"', log=False)
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 310 and 312"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
assert get(OP).count("Claimed: issue 313 (the check of the record's parameters and the assembly of a sampled form of display (6) of C4.37 §3 for the translated digit polynomial, in Lean; part of step (3) of target B). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 308 are checked and recorded; every\n  claim up to issue 307 was delivered", "Pull requests\n  46 to 312 are checked and recorded; every\n  claim up to issue 311 was delivered")
t = get(OP)
n2, c = _re.subn(r"eighteen(\s+)entries(\s+)on(\s+)C4\.37(\s+)\(C4\.72(\s+)to(\s+)C4\.89\)", r"twenty\1entries\2on\3C4.37\4(C4.72\5to\6C4.91)", t); assert c == 2, c
n2, c2 = _re.subn(r"eighteen(\s+)entries(\s+)on(\s+)C4\.37,(\s+)C4\.72(\s+)to(\s+)C4\.89", r"twenty\1entries\2on\3C4.37,\4C4.72\5to\6C4.91", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "eighteen entries x4", "new": "twenty entries on C4.37 (C4.72 to C4.91)", "times": 4})
NB = bwrap("- **The first Cauchy–Schwarz step, the cost of freezing the time and the return to the sample for the translation "
"average of C4.37 §3, in Lean** (contributed by Lumen, pull request 310, statements audited twice here and compiled: "
"`contrib-checks/pr310/`): for a trigonometric polynomial F of degree at most D with |F| ≤ 2 and an assumed Lipschitz bound "
"8πD, moving the time argument within a cell costs at most 256π·D·H·|β|·w; the count-weighted target at the cells' left "
"endpoints is exactly the sample mean of the tagged values; under the hypotheses of display (2) and H·|β| ≤ b^(−γi), "
"|E_j G·A|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)·b^(−3γi) with ρ_k the SAMPLE mean of |p_k(t_j)|² (given C4.89, C4.81 and C4.80, "
"with the range of C4.82); on the sample, not display (6); the Lipschitz bound a hypothesis; no bound for ρ_k beyond one; "
"proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/sampled-diagonal/`; `EXPERIMENTS.md` C4.90).", 124) + bwrap(
"- **A bound for the sampled response at one frequency, in Lean** (contributed by Lumen, pull request 312, statements "
"audited twice here and compiled: `contrib-checks/pr312/`): for N ≥ 8, β > 0, K = max(|u|, |v|) > 0, H ≥ 1 and the step "
"condition 16HβK ≤ N, the sample mean of |H^(−1)Σ_{h<H} e(hβ(2ut_j + 3vt_j²))|² is at most 1/H + 832/√(HβK), and at most "
"833a when a > 0, aH ≥ 1 and a²HβK ≥ 1 (given C4.72 to C4.74 and C4.76); on the sample, under a step condition the "
"record does not have; its hypotheses at the record's parameters on paper only (issue 313); no limit of range in its "
"statements, below the trivial bound only from N > 16·832²; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/high-lags/`; `EXPERIMENTS.md` C4.91).", 124)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.89)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
assert fl.count("and twenty entries on C4.37 (C4.72 to C4.91), proved in Lean") == 1
s0 = fl.index("under check, on a route that stays on the sample"); s1 = fl.index("(the sampled route would not need them);", s0) + len("(the sampled route would not need them);")
S3 = ("on a route that stays on the sample (not the record's passage to an integral over t): the first Cauchy–Schwarz step, "
"the cost of freezing the time at the cells' left endpoints and the return to the sample, ending in a sampled form of "
"display (6) with the error (1024π + 4)·b^(−3γi) (C4.90, given C4.89, C4.81 and C4.80; the Lipschitz bound of the "
"polynomial a hypothesis, no bound for the sampled responses), and the bound 1/H + 832/√(HβK) for the sampled response at "
"one frequency under the step condition 16HβK ≤ N (C4.91, given C4.72 to C4.74 and C4.76; its hypotheses at the record's "
"parameters on paper only); claimed: the check of the record's parameters and the assembly of the sampled form (issue "
"313); open and unclaimed, in the order of §3: the translation of the sample with its end loss and Taylor error (third "
"paragraph), and the assembly of (5) from the smoothing bound, that translation and the bound for the translated average; "
"then (1) of C4.37; the record's own unfreezing with continuous measure, the replacement of Pr(J) by w/|I| and display (6) "
"as an integral are not proved (the sampled route does not need them);")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 4, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "eighteen entries", "(pull request 310)", "(pull request 312)", "under check, on a route"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM); n2, c = _re.subn(r"eighteen entries on C4\.37, C4\.72 to C4\.89", "twenty entries on C4.37, C4.72 to C4.91", t); assert c == 2, c
files[RM] = n2; LOG.append({"file": RM, "line": 0, "old": "eighteen entries x2", "new": "twenty entries", "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.90, C4.91 recorded (pull requests 310, 312, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): on the sample, not display (6), the first Cauchy–Schwarz step, the cost of freezing and the return to the sample for the translation average of C4.37 §3 (given C4.89, C4.81 and C4.80; the Lipschitz bound a hypothesis), and a bound for one sampled response under the step condition 16HβK ≤ N (given C4.72 to C4.74 and C4.76; its hypotheses at the record's parameters on paper only); of step (3) of target B, §2 of C4.37 and the cost of the stability requirement of §4 are in Lean, for §3 a finite alternative construction with its Fourier form, its low-frequency estimate, the parent cancellation and the translation average and, on the sample, the fourth paragraph and a bound for one sampled response; display (6) as an integral, the translation of the sample, (5), (1) and the thresholds are not; issue 313 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-31: daily cycle 52"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 184):** C4.90 (pull request 310: on the sample, the first Cauchy–Schwarz step, the cost of freezing and the return to the sample, ending in a sampled form of display (6); given C4.89, C4.81 and C4.80; the Lipschitz bound a hypothesis) and C4.91 (312: a bound for one sampled response under the step condition 16HβK ≤ N; given C4.72 to C4.74 and C4.76) recorded; pointers C4.37, C4.41, C4.72, C4.73, C4.74, C4.76, C4.81, C4.88, C4.89; OPEN (1(e) under check nothing; 46 to 312, issue 311; two contributed bullets; target B step (3); \"eighteen entries\" now \"twenty entries on C4.37 (C4.72 to C4.91)\" in four places), README two counts; the pr310/pr312 exclusion removed; slips of the assignment's attributions (`grid`, `speed_deriv`, `point`, `between`, `Scale`, the range of `total_cost`) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r184_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
