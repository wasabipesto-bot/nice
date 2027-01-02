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
raw = (R/"RECORDER-SCRATCH/r190_entries.txt").read_text().replace("@DAY@", DAY)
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
def pat(s): return _re.escape(s).replace("\\ ", r"\s+")
def frep(p, old, new, n=1):
    t = get(p); P = pat(old)
    ms = list(_re.finditer(P, t)); assert len(ms) == n, (p, old[:80], len(ms))
    LOG.append({"file": p, "line": t[:ms[0].start()].count("\n") + 1, "old": ms[0].group(0), "new": new, "times": n})
    files[p] = _re.sub(P, lambda m: new, t)
CL = " (contributed by Lumen;"
PTR = {
 "## C4.38 ": f"[{DAY}: of its §2 and §3, in Lean: the first sentence of §2.2 (C4.110), a finite form of the weighted sentence of §2.3 for the parents of one scale and one fixed mask (C4.109, given C4.108 and C4.107), and the discretisation named in §3 (C4.106); not in Lean: §2.1, the rest of §2.2, the passage to §2.4 and its induction, so the positive start stays written only (claim 353 is on the moving thresholds of §2.1 and §2.2)]",
 "## C4.41 ": f"[{DAY}: of its §5, a fourth conditional step is in Lean (C4.106: the start on the shifted grid from a lower bound in continuous measure, and C4.105's link with that bound in place of the start on the grid); the continuous bound and the one-step increments are hypotheses and open]",
 "## C4.105 ": f"[{DAY}: the start on the grid that it assumes follows in Lean from a lower bound 2α in continuous measure with 8b^T ≤ αN (C4.106); that bound is a hypothesis]",
 "## C4.104 ": f"[{DAY}: the start on the grid that it assumes follows in Lean from a lower bound 2α in continuous measure with 8b^T ≤ αN (C4.106); that bound is a hypothesis]",
 "## C4.97 ": f"[{DAY}: its clean joint digit event is proved measurable, and its count on a shifted grid differs from N times its volume by at most 2b^T − 1 (C4.106)]",
 "## C4.72 ": f"[{DAY}: its `first_derivative` carries C4.107 (`pair`, one pair of columns at short separation), and through it C4.108 to C4.110]",
 "## C4.73 ": f"[{DAY}: its `second_derivative` carries C4.110 (the first sentence of C4.38 §2.2)]",
 "## C4.84 ": f"[{DAY}: its smoother lemmas (`weight`, `mass_one`, `nonnegative`, `tail`, `outside`, `Far`) carry the discrepancy inequality of C4.109]",
 "## C4.86 ": f"[{DAY}: four lemmas of its sub-modules (`line`, `tent`, `tent_bounds`, `complex_weight`) carry the discrepancy inequality of C4.109]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 9, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.105 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.110 to C4.106 above C4.105", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); a = t.index("    # batch of 2027-01-01 23:43 UTC"); e0 = '"contrib-checks/compile-2027-01-01d/",\n'; b = t.index(e0, a) + len(e0)
blk = t[a:b]; assert blk.count("\n") == 3 and blk.count('"contrib-checks/pr3') == 5, blk.count("\n")
files[PP] = t[:a] + t[b:]
LOG.append({"file": PP, "line": t[:a].count("\n") + 1, "old": "(the batch comment and its two entry lines)", "new": "", "times": 1})
rep(PP, '"C4.104", "C4.105", "Z12.9"', '"C4.104", "C4.105", "C4.106", "C4.107", "C4.108", "C4.109", "C4.110", "Z12.9"', log=False)
LOG.append({"file": PP, "line": 0, "old": "IDs ... C4.105", "new": "IDs C4.106 to C4.110 added after C4.105", "times": 1})
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("from the first-level counts offered in pull request 352). Under check: pull requests 344"); b = t.index("In work here: nothing.", a)
NEW1 = "from the first-level counts of C4.110). Under check: nothing. "
files[OP] = t[:a] + NEW1 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NEW1, "times": 1})
assert get(OP).count("Claimed: issue 353 (for the positive start of C4.38 §2: the count of first-level cells against thresholds that move with the slope, its §2.1 and §2.2, from the first-level counts of C4.110). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 342 are checked and recorded; every\n  claim up to issue 341 was delivered", "Pull requests\n  46 to 352 are checked and recorded; every\n  claim up to issue 351 was delivered")
t = get(OP)
P1 = pat("thirty-one entries on C4.37 (C4.72 to C4.102) and three conditional steps of the assembly of C4.41 §5 (C4.103 to C4.105)")
N1 = "thirty-one entries on C4.37 (C4.72 to C4.102), four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and four finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.110)"
t, c = _re.subn(P1, lambda m: N1, t); assert c == 2, c
P2 = pat("thirty-one entries on C4.37, C4.72 to C4.102, and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105")
N2 = "thirty-one entries on C4.37, C4.72 to C4.102, four conditional steps of the assembly of C4.41 §5, C4.103 to C4.106, and four finite steps towards the written positive start of C4.38 §2, C4.107 to C4.110"
t, c2 = _re.subn(P2, lambda m: N2, t); assert c2 == 2, c2
files[OP] = t
LOG.append({"file": OP, "line": 0, "old": "count phrase x4 (both spellings)", "new": N1, "times": 4})
frep(OP, "the start and the increments are hypotheses, proved nowhere;", "the start and the increments are hypotheses (the start follows from a continuous lower bound, itself a hypothesis, by C4.106; the increments are proved nowhere);")
frep(OP, "the start and the increments are hypotheses and open;", "the start and the increments are hypotheses and open (the start follows from a continuous lower bound, itself a hypothesis and open, by C4.106);")
W = 124
NB = bwrap("- **The start on the shifted grid from a bound in continuous measure, in Lean** (contributed by Lumen, pull request 344, statements "
"audited twice here and compiled: `contrib-checks/pr344/`): for b ≥ 1, any T, finite Z, real shift and real N > 0, the clean joint digit "
"event of C4.97 at depth T on [1/2, 199/200) is measurable and its number of grid points differs from N times its volume by at most "
"2b^T − 1; for N ≥ 5 the proportion differs from vol/(99/200) by at most 8b^T/N; so a continuous lower bound 2α with 8b^T ≤ αN gives "
"the normalised start α that C4.104 and C4.105 assume (these three unconditional, with content at small sizes and tested there); and "
"C4.105's link with the continuous bound in place of the start on the grid, conditional: the continuous bound (the positive start of "
"C4.38 §2, written only) and the one-step increments are hypotheses and open, nothing below b > 2^12800, not composed with the rectangle "
"(given C4.97, C4.103, C4.104 and C4.105); only the lower half of \"bounded above and away from zero\"; proved in Lean, contributed, "
"compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/grid-start/`; `EXPERIMENTS.md` C4.106).", W) + bwrap(
"- **Two digit columns along parents, one pair at short separation, in Lean** (contributed by Lumen, pull request 346, statements audited "
"twice here and compiled: `contrib-checks/pr346/`): for reals b, B > 0, h ≠ 0, q = 3/2 or 2/3, 0 ≤ r < s ≤ b with 32|h|(s − r) ≤ B, "
"B/8 ≤ A and A + n ≤ B, m = bB, the sum over n consecutive parents of e(h·m·((b(A + j) + s)/m)^q) times the conjugate of the same with r "
"is at most 10B/(π|h|(s − r)) (given C4.72); exact curved phases, the first level B = b included, where it covers only s − r ≤ "
"b/(32|h|); one pair of columns, no weights, no maximum over digit intervals, no interval of the circle, no exceptional set; no sentence "
"of C4.38 §2.3; parents in B/8 ≤ A (one slow parent of the record below it, charged on paper); content within reach (from B of about "
"117) and tested there; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/parent-phases/`; `EXPERIMENTS.md` C4.107).", W) + bwrap(
"- **The weighted digit sums over parents in mean square, one fixed mask, in Lean** (contributed by Lumen, pull request 348, statements "
"audited twice here and compiled: `contrib-checks/pr348/`): for one weight sequence |w_r| ≤ 1 fixed before the parents, 1 ≤ |h|, "
"32|h| ≤ D, D⁵ ≤ b ≤ B and the parents in [B/8, B), with P_j the largest digit-interval sum of w_r·e(h·m·((b(A + j) + r)/m)^q) over the "
"cuts chosen per parent: D²·Σ_j P_j² ≤ 64·B·b² and at most 64B/(D²ε²) parents with P_j ≥ εb (given C4.107); with a mask that follows "
"the parent the bound fails; no content at any reachable size (b ≥ 32⁵ and more than 7·10^13 terms at the smallest instance); the "
"exceptional count against B, not n; no counts in intervals of the circle; not the record's route; proved in Lean, contributed, "
"compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/weighted-parents/`; `EXPERIMENTS.md` C4.108).", W) + bwrap(
"- **Phases in every circular interval for all but few parents of one scale, one fixed mask, in Lean** (contributed by Lumen, pull "
"request 350, statements audited twice here and compiled: `contrib-checks/pr350/`): for one mask 0 ≤ w_r ≤ 1 fixed first, T ≥ 1 and "
"(32T⁴)⁵ ≤ b ≤ B, there is a set E of at most B/(4T²) parents such that for every other parent of the range, every digit interval and "
"every arc (any endpoint values) the weighted count of the phases is l times the weight of the interval up to 12b/T; in general form "
"(2ρ + 1/D + 8/(Dρ) + η)·b outside E with P²·#E·η² ≤ 256D²B, which meets the claim's rule on the exceptional cost at fixed tolerance "
"(the form with T does not); and a discrepancy inequality for nonnegative weights (given C4.108 and the finite smoother of C4.84 and "
"C4.86); E depends on the mask; the error absolute against b; no content at any reachable size (from b of about 6.4·10^29; 2.4·10^19 in "
"the general form); not the passage to §2.4; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing "
"here (`contrib/lumen/phase-intervals/`; `EXPERIMENTS.md` C4.109).", W) + bwrap(
"- **The first sentence of C4.38 §2.2, in Lean** (contributed by Lumen, pull request 352, statements audited twice here and compiled: "
"`contrib-checks/pr352/`): for b ≥ 1, b/8 ≤ A, A + (n − 1) ≤ b, q = 3/2 or 2/3 and T ≥ 1, the count of the phases b((A + j)/b)^q, j < n, "
"in every circular arc of length l differs from l·n by at most 11n/T + 700T³√b, and by at most 12b/T once b ≥ (700T⁴)²; no exceptional "
"index (given C4.109, C4.107, C4.72 and C4.73); the first sentence of §2.2 only (not the long cells, the moving thresholds, the "
"forbidden digits or the same-pair repeat); the rate b^(7/8) on paper only; no content at any reachable size (from b of about 10^14; "
"5.4·10^15 to 3.2·10^20 on the record's four pieces); the error absolute; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/first-level/`; `EXPERIMENTS.md` C4.110).", W)
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.105)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
for o, n in [("in Lean, three conditional steps: from", "in Lean, four conditional steps: from"),
             ("(C4.105; nothing below b > 2^12800);", "(C4.105; nothing below b > 2^12800); the start on the shifted grid from a lower bound in continuous measure, with the discretisation error 2b^T − 1 (C4.106, given C4.97, C4.104 and C4.105; the continuous bound a hypothesis);")]:
    assert fl.count(o) == 1, o; fl = fl.replace(o, n)
s0 = fl.index("**open and unclaimed, the two inputs they assume"); e0 = "then effective thresholds and a reading by a person."; s1 = fl.index(e0, s0) + len(e0)
S3 = ("**open, the two inputs these steps assume. (i) The one-step estimate on the wide window [1/2, 199/200) for alphabets with 7s of 10s "
"digits (C4.96 has it on [1/2, 3/4)): unclaimed. (ii) The positive uniform start in continuous measure (C4.38 §2, written only): in Lean, "
"the first sentence of its §2.2 (C4.110) and a finite form of the weighted sentence of its §2.3 for the parents of one scale and one "
"fixed mask (C4.109, given C4.108 and C4.107), none with content at a reachable size; claimed, the thresholds that move with the slope "
"in §2.1 and §2.2 (issue 353); unclaimed: the count of long cells, the forbidden digits and the same-pair repeat of §2.2, the passage "
"from C4.109 to §2.4 (which parents are long and their count against the exceptional set, finitely many masks and both orders, the "
"boundary cells), and the induction of §2.4**; then effective thresholds and a reading by a person.")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, W)
print("TBlen", len(fl2), TB.count("\n"), old.count("\n"))
assert TB.count("\n") <= old.count("\n") + 10, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "offered and under check", "three conditional steps", "46 to 342", "issue 341 was", "proved nowhere;", "pull request 344)", "counts offered in pull request 352"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM)
o1 = "under displayed finite hypotheses), and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105, which decide nothing about conjecture 4;"; assert t.count(o1) == 1
t = t.replace(o1, "under displayed finite hypotheses), four conditional steps of the assembly of C4.41 §5, C4.103 to C4.106, and four finite steps towards the written positive start of C4.38 §2, C4.107 to C4.110, which decide nothing about conjecture 4;")
o2 = "thirty-one entries on C4.37, C4.72 to C4.102, and three conditional steps of the assembly of C4.41 §5, C4.103 to C4.105)"; assert t.count(o2) == 1
t = t.replace(o2, N2 + ")")
assert "three conditional steps" not in t
files[RM] = t; LOG.append({"file": RM, "line": 0, "old": "three conditional steps x2", "new": "four conditional steps ... and four finite steps (line 131: after the parenthesis, as in round 189)", "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.106 to C4.110 recorded (pull requests 344, 346, 348, 350, 352, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): of target B, a fourth conditional step of the assembly of C4.41 §5 (C4.106: the start on the grid from a continuous lower bound, which is a hypothesis) and four finite steps towards the written start of C4.38 §2 (C4.107 to C4.110; three of them without content at a reachable size); the one-step estimate on the wide window and the positive start in continuous measure open; issue 353 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-01: daily cycle 53"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 190):** C4.106 to C4.110 recorded (pull requests 344, 346, 348, 350, 352: the start on the shifted grid from a lower bound in continuous measure with the error 2b^T − 1, the link conditional; one pair of digit columns at short separation; the weighted digit sums in mean square over parents, one fixed mask; phases in every circular interval for all but B/(4T²) parents, one fixed mask; the first sentence of C4.38 §2.2; the last three without content at a reachable size); pointers C4.38, C4.41, C4.72, C4.73, C4.84, C4.86, C4.97, C4.104, C4.105; OPEN (1(e): claimed issue 353, under check nothing; 46 to 352, issue 351; five bullets; the C4.104 and C4.105 bullets made true; target B's step on the assembly and its two open inputs; the count now \"thirty-one entries on C4.37 (C4.72 to C4.102), four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and four finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.110)\" in four places), README two counts; the batch exclusion removed; the changed statement \"b ≤ B dropped\" of 348 recorded as failing by referee A's exact instance; slips of the assignment (ρ = 2/T for 350 and 352, \"nowhere within reach\" for 346's `pair`, 344's finite statements and 348's inner steps, the large base of 350's `one_frequency` and `total_sq`, three mutants that cannot fail, 352 standing also on 346, the spectral bounds of C4.86, 348's block step, the controls of 348 below D = 32) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r190_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
