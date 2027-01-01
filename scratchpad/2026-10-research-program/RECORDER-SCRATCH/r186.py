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
raw = (R/"RECORDER-SCRATCH/r186_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## Z12.21 ") == 1 and "@DAY" not in ENT
import re as _re
def flat(s): return " ".join(s.split())
LV = "proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean"
PTR = {
 "## Z12.13 ": (" (ours; proved on paper; refereed once", f"[{DAY}: its open form, CommonSparse, is proved on paper at the budget the consumer needs, Z12.21 ({LV}); existence at b = 2ℓ is not]"),
 "## Z12.14 ": (" (ours; written; refereed once, the referee with its own programs", f"[{DAY}: the statement is reached by another route, full-word major and minor arcs, Z12.21 ({LV}); the route through the package's rows stays blocked and the digit statement stays open]"),
 "## Z12.12 ": (" (ours; a census", f"[{DAY}: its hypothesis as re-based by Z12.13 is proved on paper at the consumer's budget, Z12.21 ({LV}); the consumer's restatement is not written; nothing about existence]"),
 "## C10U.1 ": (" (2026-12-11 14:45–15:22 UTC;", f"[{DAY}: its Theorem A is used at d = 2, 3 in Z12.21]"),
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, (anc, P) in PTR.items():
        if l.startswith(key):
            assert l.count(anc) == 1, key
            j = l.index(anc); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## Z12.20 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.21 above Z12.20", "times": 1})
# publish.py
PP = "PUBLIC/publish.py"
rep(PP, '    ("Z12/AUDIT-FAM2.md", "Z12/AUDIT-FAM2.md"), ("Z12/audit-fam2", "Z12/audit-fam2"),\n',
 '    ("Z12/AUDIT-FAM2.md", "Z12/AUDIT-FAM2.md"), ("Z12/audit-fam2", "Z12/audit-fam2"),\n'
 '    # Z12.21 (the reading of the consumer, the two reports, the three referee reports, the authors\' and the referees\' folders; not the before-repairs copies, not BRIEF-S2L-*.md, not S2L-C1-CHAIN.md)\n'
 + "".join(f'    ("Z12/{n}", "Z12/{n}"),\n' for n in ["S2L-R1-CONSUMER.md", "S2L-A1-MAJOR.md", "s2l-a1", "S2L-A1-REFEREE.md", "s2l-a1-ref", "S2L-A2-MINOR.md", "s2l-a2", "S2L-A2-REFEREE-A.md", "s2l-a2-refA", "S2L-A2-REFEREE-B.md", "s2l-a2-refB"]))
rep(PP, '    ("ADVISOR/2026-12-23-exist-tests", "ADVISOR/2026-12-23-exist-tests"),\n',
 '    ("ADVISOR/2026-12-23-exist-tests", "ADVISOR/2026-12-23-exist-tests"),\n    # Z12.21: the consultation\'s tests\n    ("ADVISOR/2027-01-01-s2l-tests", "ADVISOR/2027-01-01-s2l-tests"),\n')
rep(PP, 'EXCLUDE_PREFIXES = (\n', 'EXCLUDE_PREFIXES = (\n    # Z12.21: the before-repairs copies of the two reports are not published\n    "Z12/s2l-a1/S2L-A1-MAJOR.before-repairs", "Z12/s2l-a2/S2L-A2-MINOR.before-repairs",\n')
rep(PP, '    ".reply-1201-1.txt", ".reply-1201-2.txt",', '    # Z12.21: the consultation (not the hidden .reply-*.json files)\n    "2027-01-01-s2l.md", "2027-01-01-s2l.prompt.txt", "2027-01-01-s2l.reply2.txt", "2027-01-01-s2l.astra63-1.txt",\n    "2027-01-01-s2l.astra63-2.txt",\n    ".reply-1201-1.txt", ".reply-1201-2.txt",')
rep(PP, '"Z12.19", "Z12.20", "F12S.23"', '"Z12.19", "Z12.20", "Z12.21", "F12S.23"')
# OPEN
OP = "PUBLIC/OPEN.md"
rep(OP, "Under check: nothing. In work here: nothing. Existence at prime powers is", "Under check: nothing. In work here: a reading of what existence at b = 2ℓ still needs after Z12.21. Existence at prime powers is")
rep(OP, "why the same proof stops at bases that are not prime powers is recorded as Z12.9 to Z12.14;", f"why the same proof stops at bases that are not prime powers is recorded as Z12.9 to Z12.14; at b = 2ℓ the proof's sparse comparison for one common character is proved on paper at the budget its consumer needs (Z12.21; {LV}; nothing about existence);")
t = get(OP); a = t.index("3. **A nice number in every large base that is not a prime power"); b = t.index("\n4. **The middle digits**", a) + 1
old = t[a:b]; fl = flat(old)
s0 = fl.index("(written out in Z12.13), which is open and not shown false."); e0 = "base-2ℓ digits away from any common value;"; s1 = fl.index(e0, s0) + len(e0)
NEW3 = ("(written out in Z12.13). That form is proved on paper at the budget the consumer needs (Z12.21: rate 2^(−κG), κ < 5/32, "
"ρ ≤ 2·10⁻⁶η; " + LV + "). The consumer's lemmas are stated in Lean at a larger budget and their restatement with a budget parameter "
"is not written, so nothing about existence at these bases is proved. Targets, in order: (a) **from the sparse comparison "
"to existence at b = 2ℓ**: restate the consumer (`near_bound` and its callers) "
"with a budget parameter, on paper with a referee or in Lean, and check that nothing else on the path needs more (in work "
"here: that reading); a reading of Z12.21 by a person, or Lean. At the Lean statement's own budget e^(−100b) the "
"comparison stays out of reach: the route through the package's rows needs the open lemma of Z12.13, which (up to a "
"factor b⁶H³) is a worst-case statement at every 2-adic small frequency; no averaged form is weaker. The best results "
"read here give order log f (Stewart for pure powers; arXiv 2511.15850, Theorem 3, for all multiples of ℓ^f), so that "
"route is blocked, not refuted; restricting to odd n leaves the same statement on the mixed diagonal (Z12.14). The digit "
"statement is a target of its own, since a proof of it would reopen the route: for every odd c < 2^f, a < f ≤ f* = O(b), "
"c·ℓ^f has of order b/ln b base-2ℓ digits away from any common value;")
fl = fl[:s0] + NEW3 + fl[s1:]
o2 = "In the proof's terms what is missing there is the clearing (the bridge hypothesis at small η)"
assert fl.count(o2) == 1
fl = fl.replace(o2, o2 + f" (at b = 2ℓ its common-character form is proved on paper at the consumer's budget, Z12.21, {LV}; the restatement is not written)")
fl = fl.replace("3. **", "", 1)
T3 = "3. **" + wrap(fl, 124).replace("\n", "\n   ")[:-3]
assert T3.endswith("\n"), T3[-20:]
files[OP] = t[:a] + T3 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": T3, "times": 1})
grow3 = T3.count("\n") - old.count("\n")
rep(OP, "(d2) **a whole component below K** (b = 2ℓ first, unless K ≤ 2, which the statement neither asserts nor excludes),",
 f"(d2) **a whole component below K** (b = 2ℓ first, unless K ≤ 2, which the statement neither asserts nor excludes; at b = 2ℓ the proof's sparse comparison for one common character is proved on paper at the consumer's budget, Z12.21, {LV}, and nothing about existence there is proved),")
rep(OP, "(on paper existence at b = 2ℓ, ℓ ≢ 3 mod 5, follows from one open statement, the common-character form of the sparse\n  comparison, Z12.13 (",
 f"(on paper existence at b = 2ℓ, ℓ ≢ 3 mod 5, would follow from the common-character form of the sparse\n  comparison, Z12.13, with the consumer's lemmas restated; that form is proved on paper at the consumer's budget, Z12.21 ({LV}), the restatement is not written, and nothing about existence there is proved (")
t = get(OP)
for bad in ["which is open and not shown false. So on paper existence", "follows from one open statement, the common-character", "In work here: nothing."]:
    assert bad not in flat(t), bad
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
# DEAD-ENDS
DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); a = t.index("(5) the route through the package's rows: blocked"); b = t.index("high-value item 3).", a) + len("high-value item 3).")
old = t[a:b]; fl = flat(old)
o = "Everything else on the path has a replacement on paper or needs none (Z12.12). What would reopen it: the common-character form of the sparse comparison, or the digit statement ([`OPEN.md`](OPEN.md), high-value item 3)."
assert fl.count(o) == 1
fl = fl.replace(o, f"Everything else on the path has a replacement on paper or needs none (Z12.12), and the common-character form of the sparse comparison is now proved on paper by another route, full-word major and minor arcs, at the budget the consumer needs (Z12.21; {LV}; the consumer's restatement is not written; nothing about existence at b = 2ℓ is proved); the five routes above stay closed or blocked as written. What is left on this path for existence at b = 2ℓ: the consumer's restatement; the digit statement would reopen route (5) ([`OPEN.md`](OPEN.md), high-value item 3).")
ind = "  "
TD = wrap(fl, 128).replace("\n", "\n" + ind)[:-len(ind)]
assert TD.endswith("\n"); TD = TD[:-1]
files[DE] = t[:a] + TD + t[b:]
LOG.append({"file": DE, "line": t[:a].count("\n") + 1, "old": old, "new": TD, "times": 1})
# RESULTS
RS = "PUBLIC/RESULTS.md"
t = get(RS); a = t.index("reduced on paper to one open statement: `Z12/N10-ASSEMBLY.md`"); b = t.index("`Z12/N11-ODD-FAMILY.md`)", a) + len("`Z12/N11-ODD-FAMILY.md`)")
old = t[a:b]; fl = flat(old)
NR = ("reduced on paper to one statement: `Z12/N10-ASSEMBLY.md`, with the hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`; "
"the one route found to it through the package's rows blocked: `Z12/N11-ODD-FAMILY.md`; that statement proved on paper by "
"another route at the budget the consumer needs, the consumer's restatement not written, so nothing about existence there "
f"follows: `Z12/S2L-A2-MINOR.md`, Z12.21, {LV})")
assert flat(old).startswith("reduced on paper to one open statement: `Z12/N10-ASSEMBLY.md`, with the hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`; the one route found to it blocked: `Z12/N11-ODD-FAMILY.md`)"), flat(old)
pre = t[:a]; col = a - (pre.rfind("\n") + 1)
TR = "\n".join(textwrap.wrap(" " * col + NR, 124, subsequent_indent="  ", break_on_hyphens=False, break_long_words=False))[col:]
files[RS] = t[:a] + TR + t[b:]
LOG.append({"file": RS, "line": t[:a].count("\n") + 1, "old": old, "new": TR, "times": 1})
# README
RM = "PUBLIC/README.md"
rep(RM, "on paper existence there is reduced to one open statement, a weaker form that the proof's consumer needs: Z12.11 to Z12.13; the one route found to that statement is blocked by a worst-case digit statement: Z12.14)",
 f"on paper existence there is reduced to a weaker form that the proof's consumer needs: Z12.11 to Z12.13; the one route found to it through the package's rows is blocked by a worst-case digit statement: Z12.14; that form is proved on paper by another route at the budget the consumer needs, the consumer's restatement not written, so nothing about existence there is proved: Z12.21, {LV})")
# LEDGER, JOURNAL
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.21 recorded (ours, on a route sketched by an outside model; {LV}; read by no person): at b = 2ℓ the sparse comparison for one common character is proved on paper at the budget the consumer needs (rate 2^(−κG), κ < 5/32, ρ ≤ 2·10⁻⁶η); existence beyond prime powers: at b = 2ℓ the consumer's restatement is not written and existence there is open; in work here: the reading of what existence at b = 2ℓ still needs; conjecture 4 open, untouched).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-01: daily cycle 53"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 186):** Z12.21 recorded (at b = 2ℓ the sparse comparison for one common character at the consumer's budget; {LV}; a route sketched by an outside model, the sketch a lead, its reduction a lead, not refereed; the consumer's restatement not written; nothing about existence at b = 2ℓ); pointers Z12.12, Z12.13, Z12.14, C10U.1; OPEN (stamp; 1(e) in work here: the reading; item 3 with target (a) rewritten, (d2) and two other sentences made true), DEAD-ENDS (the b = 2ℓ item's last sentences), RESULTS (the not-claimed clause), README (the clause on b = 2ℓ in the bullet beyond the family); publish.py: the Z12.21 files, the consultation, its tests, the before-repairs exclusion, the ID; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r186_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "item3 growth", grow3)
