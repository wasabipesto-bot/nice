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
raw = (R/"RECORDER-SCRATCH/r182_entries.txt").read_text().replace("@DAY@", DAY)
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
 "## C4.81 ": f"[{DAY}: its `equation_four`, applied to a single character on every interval, gives the mode bound from which the two strip estimates of §2.4 are proved in C4.82; its `block_zero` is the orthogonality behind the finite Parseval identity of C4.84]",
 "## C4.74 ": f"[{DAY}: its count is the counting step of the strip estimates of C4.82 (in the rescaled coordinate), and its kernel is the kernel of the finite weights of C4.84]",
 "## C4.37 ": f"[{DAY}: the two strip estimates of its §2.4 are in Lean with the constant 9π² (C4.82, given C4.81) and the cost of the stability requirement of its §4 after division by p_d (C4.83, given C4.82; not the stable form of (1)); for the first step of its §3 a finite smoothing construction that is not its convolution is in Lean with the three estimates of the first two paragraphs (C4.84, C4.85); the Fourier representation of that construction is claimed (issue 301); (1), (5), the rest of §3, the identification of the Riemann-sum mean with the normalised integral and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), §2 of C4.37 through its strip estimates and the cost of the stability requirement of §4 are in Lean (C4.72 to C4.83), and a finite alternative for the first step of §3 (C4.84, C4.85); the estimate itself is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.81 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.85, C4.84, C4.83, C4.82 above C4.81", "times": 1})
PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr294/", "contrib-checks/pr296/", "contrib-checks/pr298/", "contrib-checks/pr300/",\n', "")
rep(PP, '"C4.80", "C4.81", "Z12.9"', '"C4.80", "C4.81", "C4.82", "C4.83", "C4.84", "C4.85", "Z12.9"', log=False)
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check (merged on 2026-12-31, not refereed, not recorded): pull requests 294"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
assert get(OP).count("Claimed: issue 301 (the Fourier representation of the finite smoother offered for C4.37 §3, in Lean; part of step (3) of target B). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 292 are checked and recorded", "Pull requests\n  46 to 300 are checked and recorded")
t = get(OP)
n2, c = _re.subn(r"ten(\s+)entries(\s+)on(\s+)C4\.37(\s+)§2(\s+)\(C4\.72(\s+)to(\s+)C4\.81\)", r"fourteen\1entries\2on\3C4.37\5(C4.72\6to\7C4.85)", t); assert c == 2, c
n2, c2 = _re.subn(r"ten(\s+)entries(\s+)on(\s+)C4\.37(\s+)§2,(\s+)C4\.72(\s+)to(\s+)C4\.81", r"fourteen\1entries\2on\3C4.37,\5C4.72\6to\7C4.85", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "ten entries on C4.37 §2 (C4.72 to C4.81) x4", "new": "fourteen entries on C4.37 (C4.72 to C4.85)", "times": 4})
t = get(OP); a = t.index("- **Display (4) of C4.37 §2.4 in Lean for trigonometric polynomial tests**"); b = t.index("C4.81).", a) + len("C4.81).")
old81 = t[a:b]; fl = flat(old81)
assert fl.count("(pull request 294, under check)") == 1
fl = fl.replace("(pull request 294, under check)", "(those are C4.82)")
new81 = bwrap(fl, 124).rstrip("\n")
files[OP] = t[:a] + new81 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old81, "new": new81, "times": 1})
NB = bwrap("- **The two strip estimates below display (4) of C4.37 §2.4, in Lean** (contributed by Lumen, pull request 294, statements "
"audited twice here and compiled: `contrib-checks/pr294/`): under the hypotheses of display (2) (C4.80), the share of the sample "
"points of [1/2, 3/4) at which some coordinate of (R_*t², R_*t³) mod 1 lies within b^(−m−γi/2) of b^(−m)ℤ is at most "
"9π²·b^(−γi/2), and within 4b^(−γi) of ℤ at most 9π²·b^(−γi), closed strips, the union over both coordinates; given C4.81; "
"by single characters and a one-variable Fejér count, not the record's smoothed indicator; its hypotheses force "
"i ≥ ⌈100/γ⌉ > 50,000 and b ≥ 10i, so no base in any computed range satisfies them; not the convolution sentence of §2.4, not "
"the transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/boundary-strips/`; `EXPERIMENTS.md` C4.82).", 124) + bwrap(
"- **The cost of the stability requirement of C4.37 §4, in Lean** (contributed by Lumen, pull request 296, statements audited "
"twice here and compiled: `contrib-checks/pr296/`): for any event A on t, the grid probabilities of A and of A together with "
"the stability of the first d digits of t² and t³ on the closed [t, t + b^(−s)], s ≥ 2d, differ after division by p_d by at "
"most 9π²(4/b^(γ/2))^d, and by at most η from an explicit base on; given C4.82; the same range from b ≥ 500,010, the bound "
"below 1 only above about 10^602 and the explicit base at η = 1, γ = 1/501 about 10^2561, from sizes beyond any computation; "
"not the stable form of (1), which needs (1); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided "
"by nothing here (`contrib/lumen/stable-endpoint/`; `EXPERIMENTS.md` C4.83).", 124) + bwrap(
"- **A finite Fejér smoother in one variable, in Lean** (contributed by Lumen, pull request 298, statements audited twice here "
"and compiled: `contrib-checks/pr298/`): for 1 ≤ D ≤ q the weights F_D(x − j/q)/q on q nodes are nonnegative and sum to one, "
"move by at most 4πD|x − y| in ℓ¹, and put at most min(1, 8/(Dρ)) on the nodes at circle distance at least ρ from x; a sum "
"over nodes, not the record's convolution, offered for the first step of §3; it replaces no sentence of the record; no limit "
"of range (every b ≥ 2) and no theorem of C4.80 or C4.81 beyond `block_zero`; proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/finite-smoothing/`; `EXPERIMENTS.md` C4.84).", 124) + bwrap(
"- **The product of that smoother on the square, with the three estimates of the first two paragraphs of C4.37 §3, in Lean** "
"(contributed by Lumen, pull request 300, statements audited twice here and compiled: `contrib-checks/pr300/`): for the finite "
"node sum F of any f with |f| ≤ 2, |F| ≤ 2 and |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|); for f constant on the half-open "
"squares of side b^(−m), under the hypotheses of display (2), the grid means of G·F and G·f differ by at most "
"(64 + 36π²)·b^(−γi/2) for every multiplier of modulus at most one, this last given C4.82 and C4.84; a different function from "
"the record's F: that it is a trigonometric polynomial, its coefficients, Σ|F̂|² ≤ 4 and the later steps of §3 are not proved "
"for it (claimed, issue 301); the range of its end statements as C4.82; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/product-smoothing/`; `EXPERIMENTS.md` C4.85).", 124)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.81)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
assert fl.count("and fourteen entries on C4.37 (C4.72 to C4.85), proved in Lean") == 1
k0 = "the mean of a test defined by Riemann sums (C4.81), each under displayed finite hypotheses; under check (merged, not refereed, not recorded):"
s0 = fl.index(k0); s1 = fl.index("and its thresholds;", s0) + len("and its thresholds;")
S3 = ("the mean of a test defined by Riemann sums (C4.81), the two strip estimates of §2.4 with the constant 9π² (C4.82) and the "
"cost of the stability requirement of §4 after division by p_d (C4.83; not the stable form of (1)), each under displayed finite "
"hypotheses; besides, for the first step of §3, a finite smoothing construction that is not the record's convolution: Fejér "
"weights on a grid of nodes (C4.84) and their product with a sup bound, a Lipschitz bound and the change of the weighted grid "
"mean (C4.85, given C4.82 and C4.84); claimed: the Fourier representation of that construction (issue 301); open: (1) and (5) "
"of C4.37, the rest of §3 for either construction, the identification of the Riemann-sum mean with the normalised integral "
"(written in the notes, not in Lean) and its thresholds;")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 4, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check (merged", "under check (merged", "ten entries on C4.37", "pull request 294, under check", "pull requests 294"]:
    assert bad not in flat(t), bad
assert "claim up to issue 299 was delivered" in t
n2 = _re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
rep(RM, "and ten entries on C4.37 §2, C4.72 to C4.81 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, summed over one shell and over the dyadic shells up to a cutoff, its display (2) for the parameters of its §1 and its display (4) for polynomial tests, under displayed finite hypotheses),",
        "and fourteen entries on C4.37, C4.72 to C4.85 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, summed over one shell and over the dyadic shells up to a cutoff, its display (2) for the parameters of its §1, its display (4) for polynomial tests, the two strip estimates of its §2.4 and the cost of the stability requirement of its §4, under displayed finite hypotheses),")
rep(RM, "ten entries on C4.37 §2, C4.72 to C4.81)", "fourteen entries on C4.37, C4.72 to C4.85)")
assert "ten entries" not in get(RM)
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.82 to C4.85 recorded (pull requests 294, 296, 298, 300, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the two strip estimates of C4.37 §2.4 with 9π² (given C4.81), the cost of the stability requirement of its §4 after division by p_d (given C4.82; not the stable form of (1); below 1 only above about 10^602), and a finite Fejér smoothing construction that is not the record's convolution, with the three estimates of the first two paragraphs of §3 (C4.84, C4.85; the end statements of C4.85 given C4.82 and C4.84); of step (3) of target B, §2 of C4.37 through its strip estimates and the cost of the stability requirement of §4 are in Lean, and a finite alternative for the first step of §3; (1), (5), the rest of §3 and the thresholds are not; issue 301 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-31: daily cycle 52"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 182):** C4.82 (pull request 294: the two strip estimates of C4.37 §2.4, given C4.81), C4.83 (296: the cost of the stability requirement of §4, given C4.82; not the stable form of (1)), C4.84 (298: a finite Fejér smoother, not the record's convolution), C4.85 (300: its product with the three estimates of §3's first two paragraphs; end statements given C4.82 and C4.84) recorded; pointers C4.37, C4.41, C4.74, C4.81; OPEN (1(e) under check nothing; 46 to 300; four contributed bullets; the C4.81 bullet; target B step (3); \"ten entries\" now \"fourteen entries on C4.37 (C4.72 to C4.85)\" in four places), README two clauses; the pr294 to pr300 exclusion removed; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r182_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
