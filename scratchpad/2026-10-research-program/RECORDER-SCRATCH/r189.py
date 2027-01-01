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
raw = (R/"RECORDER-SCRATCH/r189_entries.txt").read_text().replace("@DAY@", DAY)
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
def frep(p, old, new, n=1):
    t = get(p); pat = _re.escape(old).replace("\\ ", r"\s+")
    ms = list(_re.finditer(pat, t)); assert len(ms) == n, (p, old[:80], len(ms))
    LOG.append({"file": p, "line": t[:ms[0].start()].count("\n") + 1, "old": ms[0].group(0), "new": new, "times": n})
    files[p] = _re.sub(pat, lambda m: new, t)
CL = " (contributed by Lumen;"
REC = "under the build recipe of pull request 335 (`contrib/lumen/joint-imports/`; built here; the module name used twice stays in the tree)"
PTR = {
 "## C4.94 ": f"[{DAY}: its corner mean is the normalised area integral over the parent square for flat tests, in Lean, and display (5) holds there with the area average (C4.102; claim 333 delivered)]",
 "## C4.88 ": f"[{DAY}: its `average` is identified with the area integral over the parent square for flat tests, in Lean (C4.102)]",
 "## C4.96 ": f"[{DAY}: its `step`, stated for every alphabet, carries the ordinary transfer for alphabets with room (C4.104 `original`, ordinary only, above b > 2^8000); the hypothesis `increments` of C4.104 has its type with a free constant; the same estimate on the wide window [1/2, 199/200) is not in Lean]",
 "## C4.97 ": f"[{DAY}: its ordinary bound holds for every alphabet with b + 4d ≤ 2#Z + 2 (C4.104, ordinary only; the stable form not); three of its lemmas carry C4.103; with C4.95, C4.100 and C4.101 its statements stand in one Lean environment {REC}]",
 "## C4.95 ": f"[{DAY}: with C4.97, C4.100 and C4.101 its statements stand in one Lean environment {REC}]",
 "## C4.100 ": f"[{DAY}: with C4.95, C4.97 and C4.101 its statements stand in one Lean environment {REC}]",
 "## C4.101 ": f"[{DAY}: with C4.95, C4.97 and C4.100 its statements stand in one Lean environment {REC}]",
 "## C4.83 ": f"[{DAY}: under room, C4.104's `mass` gives the lower bound of the normaliser that `normalizer_lower` gives under 4#Z ≥ 3b]",
 "## C4.41 ": f"[{DAY}: of its §5, three conditional steps are in Lean (C4.103: from the lower count to `prefixCount` and the conclusion of `from_counts`, the lower count a hypothesis; C4.104: from a start and increments to the lower count; C4.105: the sizes and the link); the two analytic inputs are hypotheses and open; one referee's remark that no index is `admissible` for p ≤ 3 (nothing lost: its p is a large prime)]",
 "## C4.37 ": f"[{DAY}: display (5) holds in Lean with the area average for flat tests (C4.102); the ordinary form of (1) for alphabets with room (C4.104, above b > 2^8000); not in Lean: the record's convolution, the application of (1)]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 10, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.101 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.105 to C4.102 above C4.101", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); a = t.index("    # batch of 17:41 UTC on 2027-01-01"); b = t.index('"contrib-checks/compile-2027-01-01c/",\n', a) + len('"contrib-checks/compile-2027-01-01c/",\n')
blk = t[a:b]; assert blk.count("\n") == 3 and blk.count('"contrib-checks/pr3') == 5, blk.count("\n")
files[PP] = t[:a] + t[b:]
LOG.append({"file": PP, "line": t[:a].count("\n") + 1, "old": "(the batch comment and its two entry lines)", "new": "", "times": 1})
rep(PP, '"C4.100", "C4.101", "Z12.9"', '"C4.100", "C4.101", "C4.102", "C4.103", "C4.104", "C4.105", "Z12.9"', log=False)
LOG.append({"file": PP, "line": 0, "old": "IDs ... C4.101", "new": "IDs C4.102 to C4.105 added after C4.101", "times": 1})
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 335, 336, 338, 340 and 342"); b = t.index("In work here: nothing.", a)
NEW1 = ("Filed and not yet looked at here: pull requests 344, 346, 348, 350 and 352 and the claims 345, 347, 349, 351 and 353; "
        "nothing of them is merged, checked or recorded. Under check: nothing. ")
files[OP] = t[:a] + NEW1 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NEW1, "times": 1})
assert get(OP).count("with an explicit error). " + NEW1 + "In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 332 are checked and recorded; every\n  claim up to issue 331 was delivered", "Pull requests\n  46 to 342 are checked and recorded; every\n  claim up to issue 341 was delivered")
t = get(OP)
n2, c = _re.subn(r"thirty(\s+)entries(\s+)on(\s+)C4\.37(\s+)\(C4\.72(\s+)to(\s+)C4\.101\)", r"thirty-one\1entries\2on\3C4.37\4(C4.72\5to\6C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103 to C4.105)", t); assert c == 2, c
n2, c2 = _re.subn(r"thirty(\s+)entries(\s+)on(\s+)C4\.37,(\s+)C4\.72(\s+)to(\s+)C4\.101", r"thirty-one\1entries\2on\3C4.37,\4C4.72\5to\6C4.102, and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "thirty entries x4", "new": "thirty-one entries on C4.37 (C4.72 to C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103 to C4.105)", "times": 4})
frep(OP, "that the corner mean is the record's area average Πφ is a paper argument, not in Lean (both referees: exactly when m ≥ 1,", "that the corner mean is the record's area average Πφ is in Lean for flat tests (C4.102; both referees of C4.94: exactly when m ≥ 1,")
frep(OP, "not the corner-mean identification of C4.94 (issue 333);", "not the corner-mean identification of C4.94 (that is C4.102, for flat tests);")
frep(OP, "its module `CRRecord` has the name of a module of C4.95, so as the tree stands it and C4.101 cannot be imported into one Lean environment with C4.97 until one is renamed;",
     "its module `CRRecord` has the name of a module of C4.95, and the name is still used twice in the tree; under the contributed build recipe (pull request 335, `contrib/lumen/joint-imports/`, checked twice and built here: `contrib-checks/pr335/`) the statements of C4.95, C4.97, C4.100 and C4.101 stand in one environment, identical to the recorded printouts;")
W = 124
NB = bwrap("- **The corner mean of C4.94 as the area average, for flat tests, in Lean** (contributed by Lumen, pull request 336, statements audited "
"twice here and compiled: `contrib-checks/pr336/`): for P, b ≥ 1, every node u of the P-grid and every complex φ constant on the half-open "
"cells of side 1/(Pb) in the unit square (no bound, measurability or continuity assumed), φ is integrable on the half-open parent and its "
"normalised Lebesgue integral there equals the equal-weight mean over the b² child corners (C4.88's `average`), exactly, with no error "
"term; with it display (5) in the form of C4.94 holds with the area average over the floor parent of side b^(1−m), under the same "
"hypotheses and with the same constant C₀ (given C4.94, C4.88 and C4.85); for flat tests and the finite smoother only, not the record's "
"convolution; not §4, not (1), not the count of heads; range of (5) from b ≥ 500,010, no content at any reachable size; proved in Lean, "
"contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/parent-integral/`; `EXPERIMENTS.md` C4.102).", W) + bwrap(
"- **From good grid points to the prefix count of C4.41 §5, conditional, in Lean** (contributed by Lumen, pull request 338, statements "
"audited twice here and compiled: `contrib-checks/pr338/`): for b = pQ = 10s with s > 0, if for every Z ⊆ {0, …, b − 1} with #Z ≥ 7s and "
"every real ξ ∈ [0, 1) at least L integers j have t = (j + ξ)/N in [1/2, 199/200) with the first s digits of t² and of t³ pairwise distinct "
"and in Z, N = b^s/((b − 1)p^(2s)), then C4.41's `prefixCount` holds for every finite S, and with p coprime to Q, S nonempty of admissible "
"indices and L > 0 the conclusion of `from_counts` (given C4.41, three lemmas of C4.97 and C4.76's `sample`); the lower count is a "
"hypothesis, not shown to hold at any size and false at every small size decided (with L ≥ 1 and p ≥ 2 at every b = 10s ≤ 100 with p | b "
"except p = 2 at b = 60 to 100 and p = 3 at b = 90, and at (110, 5); with p = 1 at b = 10 and 20); one referee finds no admissible index "
"for p ≤ 3, so the hypotheses of the rectangle step can hold together only for p ≥ 4, and no instance of them is known (the record's p is a "
"large prime); no content at any reachable size; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing "
"here (`contrib/lumen/grid-rows/`; `EXPERIMENTS.md` C4.103).", W) + bwrap(
"- **The ordinary transfer of C4.97 for alphabets with room, and from a start and one-step increments to the lower count, conditional, in "
"Lean** (contributed by Lumen, pull request 340, statements audited twice here and compiled: `contrib-checks/pr340/`): C4.97's ordinary "
"bound |A_d/p_d − A_T/p_T| ≤ 2C₀/b^25 on [1/2, 3/4) for every Z ⊆ {0, …, b − 1} with b + 4d ≤ 2#Z + 2 in place of 4#Z ≥ 3b, ordinary only, "
"above b > 2^8000; and, for b = 10s, N ≥ 5 and b ≥ max(⌈16^(4/γ)⌉, ⌈(4MC₀/δ)^(1/25)⌉): if for every alphabet of at least 7s digits and "
"every shift the share of good grid points of [1/2, 199/200) has normalised start ≥ δ at depth T and one-step increments of the type of "
"C4.96's step with a constant M, then the lower count of C4.103 holds with L = ⌊δN/(8·4^s)⌋ (given C4.96, C4.97, C4.83, C4.76 and the "
"definitions of C4.103); the start and the increments are hypotheses, proved nowhere; L = 0 unless δN ≥ 8·4^s; in the record's regime "
"nothing below 2^8000; the stable form on the wider alphabets not offered; no content at any reachable size; proved in Lean, contributed, "
"compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/wide-count/`; `EXPERIMENTS.md` C4.104).", W) + bwrap(
"- **The choice of sizes of C4.41 §5 (3) and (8), and the link to the prefix count, conditional, in Lean** (contributed by Lumen, pull "
"request 342, statements audited twice here and compiled: `contrib-checks/pr342/`): for δ, α > 0, ε = 1/8 − 1/(8 + δ), c = 1/4 − ε/2, "
"γ = ε/100, T = ⌈100/γ⌉, b = pQ = 10s, Q ≥ p^(7+δ) and s ≥ max(T, ⌈8/α⌉): the record's conditions on c and γ hold, b^((1−c+6γ)s) ≤ "
"b^((3/4+ε)s) ≤ N = b^s/((b − 1)p^(2s)), N ≥ 5 and L = ⌊αN/(8·4^s)⌋ ≥ max(1, αN/(16·4^s)); conditional on the start and the increments of "
"C4.104 (start α, constant M), `prefixCount` with this positive L for every finite S (given C4.103 and C4.104); the start and the "
"increments are hypotheses and open; the link says nothing below b ≥ ⌈16^(400/ε)⌉ > 2^12800 (2^115200 at δ = 1) and is not composed with "
"the rectangle; the size theorems hold from s ≥ T > 80,000 and feed no proved count; no content at any reachable size; proved in Lean, "
"contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/grid-size/`; `EXPERIMENTS.md` C4.105).", W)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.101)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
for o, n in [("(C4.94, given C4.88, C4.92 and C4.93; its identification with the area average on paper)",
              "(C4.94, given C4.88, C4.92 and C4.93; its identification with the area average in Lean for flat tests, C4.102)")]:
    assert fl.count(o) == 1, o; fl = fl.replace(o, n)
s0 = fl.index("offered and under check: the identification of the corner mean of C4.94"); e0 = "then effective thresholds and a reading by a person."; s1 = fl.index(e0, s0) + len(e0)
S3 = ("in Lean for flat tests, the corner mean of C4.94 as the area integral over the parent, so "
"display (5) holds with the area average (C4.102; the chain to (1) does not need it); "
"next, the assembly (C4.36 §8 and C4.41 written, not Lean): in Lean, three conditional steps: from a lower count of good "
"grid points on the wide window to the prefix count and, through `from_counts`, the rectangle (C4.103, given C4.41; the lower count a "
"hypothesis, false at every small size decided); from a positive start and one-step increments on that window "
"to the lower count, with C4.97's ordinary transfer widened to alphabets with b + 4d ≤ 2#Z + 2 (C4.104; "
"both hypotheses); the sizes of §5 (3) and (8) and the link to the prefix count "
"(C4.105; nothing below b > 2^12800); **open and unclaimed, the two inputs they assume: the one-step "
"estimate on [1/2, 199/200) for alphabets with 7s of 10s digits, and the positive uniform "
"start in continuous measure**; claimed, the discretisation of the start (issue 343); then effective thresholds and a reading by a person.")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, W)
print("TBlen", len(fl2), TB.count("\n")); assert TB.count("\n") <= old.count("\n") + 8, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "thirty entries", "offered and under check", "pull requests 338, 340, 342)", "until one is renamed", "area average on paper", "is a paper argument", "(issue 333)", "claim 333"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM)
o1 = "thirty entries on C4.37, C4.72 to C4.101 (its two estimates of §2.1,"; assert t.count(o1) == 1
o1e = "under displayed finite hypotheses), which decide nothing about conjecture 4;"; assert t.count(o1e) == 1 and t.index(o1) < t.index(o1e)
t = t.replace(o1, "thirty-one entries on C4.37, C4.72 to C4.102 (its two estimates of §2.1,").replace(o1e, "under displayed finite hypotheses), and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105, which decide nothing about conjecture 4;")
o2 = "thirty entries on C4.37, C4.72 to C4.101)"; assert t.count(o2) == 1
t = t.replace(o2, "thirty-one entries on C4.37, C4.72 to C4.102, and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105)")
assert "thirty entries" not in t
files[RM] = t; LOG.append({"file": RM, "line": 0, "old": "thirty entries x2", "new": "thirty-one entries ... and three conditional steps (line 131: the new clause placed after the parenthesis)", "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.102 to C4.105 recorded (pull requests 336, 338, 340, 342, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice; 335 a build recipe, no entry): of target B, the corner-mean identification in Lean for flat tests (C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103 to C4.105), their two analytic inputs (the one-step estimate on the wide window, the uniform start) open; issue 343 claimed and open; pull requests 344 to 352 and claims 345 to 353 filed and not yet looked at; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-01: daily cycle 53"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 189):** C4.102 to C4.105 recorded (pull requests 336, 338, 340, 342: the corner mean of C4.94 as the area integral for flat tests, display (5) with the area average; from a lower count of good grid points to the prefix count and the rectangle, the lower count a hypothesis and false at every small size decided; the ordinary transfer of C4.97 for alphabets with room, ordinary only, and from a start and increments to the lower count, both hypotheses; the sizes of C4.41 §5 (3), (8) and the link, conditional, nothing below 2^12800); 335 a build recipe, pointers only; pointers C4.37, C4.41, C4.83, C4.88, C4.94 to C4.97, C4.100, C4.101; OPEN (1(e): 344 to 353 filed and not looked at, under check nothing; 46 to 342, issue 341; four bullets; the C4.94, C4.98 and C4.100 bullets made true; target B step (3); the count now \"thirty-one entries on C4.37 (C4.72 to C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103 to C4.105)\" in four places), README two counts; the batch exclusion removed; slips of the assignment (`lowerCount` without Z ⊆ range b, \"173 modules\", `average` as C4.94's, missing b ≥ 2, γ, M, δ > 0 for 340, \"above 2^8000\" literal only for `original`, five mutants that cannot fail, `bound` in `UTBound`) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r189_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
