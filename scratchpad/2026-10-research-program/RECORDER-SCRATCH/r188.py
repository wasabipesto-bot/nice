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
raw = (R/"RECORDER-SCRATCH/r188_entries.txt").read_text().replace("@DAY@", DAY)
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
def frep(p, old, new, n=1):
    t = get(p); pat = _re.escape(old).replace("\\ ", r"\s+")
    ms = list(_re.finditer(pat, t)); assert len(ms) == n, (p, old[:80], len(ms))
    LOG.append({"file": p, "line": t[:ms[0].start()].count("\n") + 1, "old": ms[0].group(0), "new": new, "times": n})
    files[p] = _re.sub(pat, lambda m: new, t)
CL = " (contributed by Lumen;"
PTR = {
 "## C4.96 ": f"[{DAY}: its factor is p_i/p_(i−1) in Lean in the range, and its one-step bound is divided by p_i and summed into display (1), ordinary and stable, with an explicit threshold above 2^8000 (C4.97, given C4.96 and C4.83; claim 323 delivered)]",
 "## C4.94 ": f"[{DAY}: unchanged by this round; its identification with the area average is still on paper (claim 333 open); C4.98 is about the mean of trigonometric polynomials, not about the corner mean]",
 "## C4.92 ": f"[{DAY}: the same left side has the smaller bound of C4.101 on the route through the integral, for the prepared polynomial of C4.88; the chain to (5) still uses C4.92's]",
 "## C4.91 ": f"[{DAY}: averaged over an auxiliary shift it gives the continuous response without the step condition, for trigonometric pulses (C4.100)]",
 "## C4.90 ": f"[{DAY}: the passage to continuous time that it avoided is in Lean under the same hypotheses, the Lipschitz bound a hypothesis, with the constant 512π + 1 (C4.99), and display (6) as an identity of integrals is in Lean for trigonometric polynomials (C4.101)]",
 "## C4.89 ": f"[{DAY}: used by C4.99 (its `frozen` at the cells' centres) and C4.101 (`power_poly`, `power_dc`), for trigonometric polynomials]",
 "## C4.88 ": f"[{DAY}: its `prepared_test` supplies the hypotheses of C4.101's end bound (the prepared polynomial has the two hypotheses of C4.99); its difference test as φ − Πφ is still on paper]",
 "## C4.83 ": f"[{DAY}: its `normalizer_lower` and `normalized_loss` carry the division and the stable form of (1) in C4.97 (\"not the stable form of (1)\" stays true of C4.83 itself)]",
 "## C4.81 ": f"[{DAY}: its `torusMean` is the Lebesgue integral for trigonometric polynomials and display (4) holds with the integral (C4.98; claim 325 delivered)]",
 "## C4.37 ": f"[{DAY}: display (1), ordinary and stable, is in Lean for b ≥ ⌈16^(4/γ)⌉ > 2^8000 on the sampled route (C4.97, given C4.96 and C4.83, and through them C4.72 to C4.96); on its own route the integral of (4), the passage to continuous time, the continuous response and display (6) as an identity of integrals are in Lean for trigonometric polynomials (C4.98 to C4.101); not in Lean: its convolution, the identification of the corner mean of C4.94 with the area average (claimed, issue 333), the application of (1)]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), display (1) of C4.37 is in Lean with an explicit threshold above 2^8000 (C4.97); its application, the assembly, (b) and (Q) are not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 11, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.96 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.101 to C4.97 above C4.96", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); a = t.index("    # batch of 2027-01-01 11:44 UTC"); b = t.index('"contrib-checks/compile-2027-01-01b/",\n', a) + len('"contrib-checks/compile-2027-01-01b/",\n')
blk = t[a:b]; assert blk.count("\n") == 2 and blk.count('"contrib-checks/pr3') == 5, blk
files[PP] = t[:a] + t[b:]
LOG.append({"file": PP, "line": t[:a].count("\n") + 1, "old": blk, "new": "", "times": 1})
rep(PP, '"C4.95", "C4.96", "Z12.9"', '"C4.95", "C4.96", "C4.97", "C4.98", "C4.99", "C4.100", "C4.101", "Z12.9"')
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 324, 326, 328, 330 and 332"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
assert get(OP).count("Claimed: issue 333 (the identification, in Lean, of the average over child corners in C4.94 with the normalised integral over the parent square). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 322 are checked and recorded; every\n  claim up to issue 321 was delivered", "Pull requests\n  46 to 332 are checked and recorded; every\n  claim up to issue 331 was delivered")
t = get(OP)
n2, c = _re.subn(r"twenty-five(\s+)entries(\s+)on(\s+)C4\.37(\s+)\(C4\.72(\s+)to(\s+)C4\.96\)", r"thirty\1entries\2on\3C4.37\4(C4.72\5to\6C4.101)", t); assert c == 2, c
n2, c2 = _re.subn(r"twenty-five(\s+)entries(\s+)on(\s+)C4\.37,(\s+)C4\.72(\s+)to(\s+)C4\.96", r"thirty\1entries\2on\3C4.37,\4C4.72\5to\6C4.101", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "twenty-five entries x4", "new": "thirty entries on C4.37 (C4.72 to C4.101)", "times": 4})
frep(OP, "that the factor is the record's p_i/p_(i−1) is on paper (exactly when #Z ≥ 2i − 2);", "that the factor is the record's p_i/p_(i−1) is in Lean in the range of C4.97 (it is, exactly when #Z ≥ 2i − 2);")
frep(OP, "not (1), not its division by p_i, not the stable form, no threshold (offered in pull request 324, merged, under check: not recorded);", "not (1), not its division by p_i, not the stable form, no threshold (those are C4.97, above b > 2^8000);")
frep(OP, "its equality with the normalised integral is on paper;", "its equality with the normalised integral is in Lean for trigonometric polynomials (C4.98);")
NB = bwrap("- **Display (1) of C4.37, ordinary and stable, in Lean, above b > 2^8000** (contributed by Lumen, pull request 324, statements audited "
"twice here and compiled: `contrib-checks/pr324/`): under the record's hypotheses with 4#Z ≥ 3b and T = ⌈100/γ⌉ ≤ d ≤ b/10, for b ≥ "
"⌈16^(4/γ)⌉ (above 2^8000 always), |A_d/p_d − A_T/p_T| ≤ K/b^25 and the same for the stable A_d^(s), s ≥ 2d, K = 2C₀ + 9π² < 2083.18, "
"both below η once b ≥ max(2, ⌈16^(4/γ)⌉, ⌈(2K/η)^(1/25)⌉) (given C4.96 and C4.83); the factor of C4.96 is p_i/p_(i−1) in Lean "
"there; nothing stated below ⌈16^(4/γ)⌉, no content at any reachable size; display (1) on the digit event only, not its application, "
"not (b), not (Q); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/uniform-transfer/`; `EXPERIMENTS.md` C4.97).", 124) + bwrap(
"- **The mean of display (4) as a Lebesgue integral, for trigonometric polynomials, in Lean** (contributed by Lumen, pull request 326, "
"statements audited twice here and compiled: `contrib-checks/pr326/`): for every trigonometric polynomial of coordinate degree at most "
"L, C4.81's `torusMean` equals the integral over [0, 1)², the constant coefficient; the q × q grid mean equals it for every such "
"polynomial exactly when q > L; display (4) holds with the integral under the hypotheses of C4.81's `equation_four` (given C4.81); not "
"a Riemann-sum theorem beyond polynomials, not the corner-mean identification of C4.94 (issue 333); range from b ≥ 500,010, no content "
"at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/integral-mean/`; `EXPERIMENTS.md` C4.98).", 124) + bwrap(
"- **The passage from the sample to continuous time, for trigonometric polynomials, in Lean** (contributed by Lumen, pull request 328, "
"statements audited twice here and compiled: `contrib-checks/pr328/`): under the hypotheses of C4.90's `on_sample`, the sample mean of "
"|A|² is within (512π + 1)·b^(−3γi) of S = 4∫_[1/2,3/4) Σ_k|a_k|²|p_k(t)|² dt, and |E_j G·A|² ≤ S + (512π + 1)·b^(−3γi): the "
"unfreezing with continuous measure and the replacement of Pr(J) by w/|I| (given C4.76 to C4.78, C4.80, C4.81, C4.85, C4.89 and "
"C4.90); the Lipschitz bound a hypothesis; not the record's convolution; no bound for S, not (6) as an identity; range from b ≥ "
"500,010, no content at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing "
"here (`contrib/lumen/continuous-time/`; `EXPERIMENTS.md` C4.99).", 124) + bwrap(
"- **The continuous response at one frequency, for trigonometric pulses, in Lean** (contributed by Lumen, pull request 330, "
"statements audited twice here and compiled: `contrib-checks/pr330/`): Q = 4∫_[1/2,3/4)|H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|² dt ≤ 1/H "
"+ 832/√(HβK) with no step condition, ≤ 833a under C4.91's conditions on a, and Q ≤ 3·b^(−4γi) at the record's parameters for every k "
"with |k|∞ > b^(m/3) (given C4.91, C4.92, C4.87 and C4.80); one response only, not the sum over k, not (6); nothing changes on a "
"discrete grid; range of the last from b ≥ 2, i ≥ 50,001, no content at any reachable size; its module `CRRecord` has the name of a "
"module of C4.95, so as the tree stands it and C4.101 cannot be imported into one Lean environment with C4.97 until one is renamed; "
"proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/continuous-response/`; "
"`EXPERIMENTS.md` C4.100).", 124) + bwrap(
"- **Display (6) as an identity of Lebesgue integrals, for trigonometric polynomials, in Lean** (contributed by Lumen, pull request "
"332, statements audited twice here and compiled: `contrib-checks/pr332/`): 4∫_I∫_[0,1)²|A(t, z)|² dz dt = Σ_k|a_k|²·4∫_I|p_k(t)|² dt "
"for every trigonometric polynomial, real β and H; for the prepared polynomial of C4.88, |E_j U·A|² ≤ 16π²G^(−10) + 3G^(−4) + "
"(512π + 1)G^(−3), G = b^(γi), strictly below C4.92's bound for the same left side (given C4.98 to C4.100, C4.88, C4.89, C4.90 and "
"C4.92); the finite smoother, not the record's convolution; nothing carries it into (5) (C₀ and K unchanged); range of the end bound "
"from b ≥ 500,010, no content at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by "
"nothing here (`contrib/lumen/integral-six/`; `EXPERIMENTS.md` C4.101).", 124)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.96)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
for o, n in [("(C4.83; not the stable form of (1))", "(C4.83; not itself the stable form of (1), that is C4.97)"),
             ("its factor is p_i/p_(i−1) on paper;", "its factor is p_i/p_(i−1) in Lean, C4.97;")]:
    assert fl.count(o) == 1, o; fl = fl.replace(o, n)
s0 = fl.index("under check and not recorded: (1) of C4.37, ordinary and stable,"); e0 = "also open: its thresholds;"; s1 = fl.index(e0, s0) + len(e0)
S3 = ("display (1) of C4.37, ordinary and stable, on the shifted grid with the constant K < 2083.18 and the threshold ⌈16^(4/γ)⌉ > 2^8000 "
"(C4.97, given C4.96 and C4.83; the factor of C4.96 is p_i/p_(i−1) in Lean there; not its application); beside the sampled route, for "
"trigonometric polynomials, the record's own route through an integral over the time: the mean of display (4) as a Lebesgue integral "
"(C4.98, given C4.81), the unfreezing with continuous measure and the replacement of Pr(J) by w/|I| (C4.99, given C4.90 and what it "
"rests on; the Lipschitz bound a hypothesis there), the continuous response without the step condition (C4.100, given C4.91 and C4.92) "
"and display (6) as an identity of integrals with the end bound for the prepared polynomial of C4.88 (C4.101, given C4.98 to C4.100); "
"not in Lean: the record's convolution (the Lean chain to (1) uses the finite smoother and does not need it); claimed: the "
"identification of the corner mean of C4.94 with the area integral (issue 333; the chain to (1) does not need it either);")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 8, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "twenty-five entries", "under check and not recorded", "under check: not recorded", "offered in pull request"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM); n2, c = _re.subn(r"twenty-five entries on C4\.37, C4\.72 to C4\.96", "thirty entries on C4.37, C4.72 to C4.101", t); assert c == 2, c
files[RM] = n2; LOG.append({"file": RM, "line": 0, "old": "twenty-five entries x2", "new": "thirty entries", "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.97 to C4.101 recorded (pull requests 324, 326, 328, 330, 332, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): of step (3) of target B, display (1) of C4.37, ordinary and stable, in Lean with a threshold above 2^8000 (C4.97, given C4.96 and C4.83) and, for trigonometric polynomials, the record's route through the integral up to display (6) as an identity (C4.98 to C4.101); the record's convolution and the corner-mean identification not in Lean; the application of (1) and the assembly not; issue 333 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-01: daily cycle 53"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 188):** C4.97 to C4.101 recorded (pull requests 324, 326, 328, 330, 332: display (1) of C4.37, ordinary and stable, above b > 2^8000, given C4.96 and C4.83; for trigonometric polynomials the integral of (4), the passage to continuous time with the Lipschitz bound a hypothesis, the continuous response and display (6) as an identity with the end bound for the prepared polynomial of C4.88); pointers C4.37, C4.41, C4.81, C4.83, C4.88 to C4.92, C4.94, C4.96; OPEN (1(e) under check nothing; 46 to 332, issue 331; five bullets; the C4.96 and C4.81 bullets made true; target B step (3); \"twenty-five\" now \"thirty entries on C4.37 (C4.72 to C4.101)\" in four places), README two counts; the batch exclusion removed; slips of the assignment (the range of 330's `high`, C4.88's `Small`, `edge` a definition, one compile folder, \"8 definitions\" for 324; the load above the limit at the launch of ten referees) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r188_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
