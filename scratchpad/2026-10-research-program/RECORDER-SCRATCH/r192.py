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
raw = (R/"RECORDER-SCRATCH/r192_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 3 and "@DAY" not in ENT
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
 "## C4.38 ": f"[{DAY}: of its §2, in Lean now in addition: a fixed trim at the split with a slope gap kept along the tree (C4.121, in place of the shrinking strip of §2.4), the count of exceptional parents at one level with the passage to the next (C4.122) and the induction through a fixed depth as a count of nodes (C4.123); not in Lean: that the histories are the written digits, the lengths, and the measure at depth T > 1 (claim 379)]",
 "## C4.106 ": f"[{DAY}: its continuous lower bound is in Lean at T = 1 only (C4.115); the tree of fixed depth (C4.123) is a count of nodes and not that bound; `continuous_input` stays conditional]",
 "## C4.41 ": f"[{DAY}: the tree of fixed depth of C4.38 §2.4 (C4.123) is a count of nodes, not the continuous bound that C4.106 needs, which is in Lean at depth one only (C4.115)]",
 "## C4.120 ": f"[{DAY}: its `branching` carries C4.122's `exceptions` (K = 1000 from C4.121), and its `Descendant` is the edge of C4.123's tree]",
 "## C4.119 ": f"[{DAY}: its K-condition holds with K = 1000 on every guarded portion at B ≥ 10^5 (C4.121)]",
 "## C4.114 ": f"[{DAY}: its pool and `unique_labels` carry C4.121's seeds and C4.122's roots]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 6, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.120 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.123 to C4.121 above C4.120", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); a = t.index("    # second batch of 2027-01-02 (pull requests 374, 376, 378)"); e0 = '"contrib-checks/compile-2027-01-02b/",\n'; b = t.index(e0, a) + len(e0)
blk = t[a:b]; assert blk.count("\n") == 3 and blk.count('"contrib-checks/pr3') == 3, (blk.count("\n"), blk.count('"contrib-checks/pr3'))
files[PP] = t[:a] + t[b:]
LOG.append({"file": PP, "line": t[:a].count("\n") + 1, "old": "(the batch comment and its two entry lines)", "new": "", "times": 1})
rep(PP, '"C4.119", "C4.120", "Z12.9"', '"C4.119", "C4.120", "C4.121", "C4.122", "C4.123", "Z12.9"', log=False)
LOG.append({"file": PP, "line": 0, "old": "IDs ... C4.120", "new": "IDs C4.121 to C4.123 added after C4.120", "times": 1})
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 374, 376 and 378"); b = t.index("In work here: nothing.", a)
NEW1 = "Under check: nothing. "
files[OP] = t[:a] + NEW1 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NEW1, "times": 1})
assert get(OP).count("by identifying the histories with the written digits of both powers and summing disjoint intervals). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 372 are checked and recorded; every\n  claim up to issue 371 was delivered", "Pull requests\n  46 to 378 are checked and recorded; every\n  claim up to issue 377 was delivered")
t = get(OP)
P1 = pat("fourteen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.120, the start at depth one among them)")
N1 = "seventeen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.123, the start at depth one and a tree of fixed depth among them)"
t, c = _re.subn(P1, lambda m: N1, t); assert c == 2, c
P2 = pat("fourteen finite steps towards the written positive start of C4.38 §2, C4.107 to C4.120, the start at depth one among them")
N2 = "seventeen finite steps towards the written positive start of C4.38 §2, C4.107 to C4.123, the start at depth one and a tree of fixed depth among them"
t, c2 = _re.subn(P2, lambda m: N2, t); assert c2 == 2, c2
files[OP] = t
LOG.append({"file": OP, "line": 0, "old": "fourteen finite steps x4 (both spellings)", "new": N1, "times": 4})
frep(OP, "the strip and its count are not proved (claim 373);", "the record's strip and its count are not proved (C4.121 replaces the strip by a fixed trim at level one with a slope gap that every descendant keeps);")
frep(OP, "no induction, no count of exceptional rows over the tree, no measure statement at depth above one;", "no induction and no count of exceptional rows over the tree here (those are C4.122 and C4.123, as a count of nodes), no measure statement at depth above one;")
W = 124
def B_(s): return bwrap(s, W)
NB = (B_("- **A fixed trim at the split with a slope gap that the tree keeps, in Lean** (contributed by Lumen, pull request 374, statements "
"audited twice here and compiled: `contrib-checks/pr374/`): the units within 1/1000 in t of the split at t = 2/3 are removed once, at "
"level one, at a cost of at most B/200 of C4.114's clean cells, leaving at least B/100 seeds for B ≥ 4.9·10^69 and #D ≤ 3B/10; every "
"seed is a long portion of C4.120 with a guard that every descendant keeps, under which the slope stays at most 2000/2003, so the "
"condition of the local step holds with K = 1000 at every depth from B ≥ 10^5 (given C4.120, C4.118, C4.114, C4.113 and C4.112); a "
"fixed trim, not the record's shrinking strip; the count has no content at any reachable size (from b of about 4.9·10^69); proved in "
"Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/split-gap/`; `EXPERIMENTS.md` "
"C4.121).")
+ B_("- **The exceptional parents of one level and the passage to the next, in Lean** (contributed by Lumen, pull request 376, statements "
"audited twice here and compiled: `contrib-checks/pr376/`): for T ≥ 60000, (32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10 and the history budget, label "
"sets fixed before the nodes exclude at most B/(2T²) parents, every other live node has at least b/200 children, and the children of a "
"family form a family at the next scale with at least (#X − B/(2T²))·(b/200) distinct nodes; at b ≥ 4.9·10^69 one orientation starts "
"with at least b/200 roots (given C4.121, C4.120, C4.118, C4.116 and C4.114); one step and the first level, no induction; the loss at "
"most B/(2T²), not o(b^j); the histories a set of the right size only; counts of nodes, not a measure; the step has no content at any "
"reachable size (from b of about 1.2268·10^103); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by "
"nothing here (`contrib/lumen/parent-count/`; `EXPERIMENTS.md` C4.122).")
+ B_("- **A tree of fixed depth as a count of nodes, in Lean** (contributed by Lumen, pull request 378, statements audited twice here and "
"compiled: `contrib-checks/pr378/`): for every n, with T = max(60000, 20^(n−1)) and b above a threshold that grows with n, and #D ≤ "
"3b/10, in one orientation every level j ≤ n of an actual tree is a family with at least b^j/(2·200^j) + b^j/400^j nodes, each with an "
"actual parent in the level before (given C4.122); the histories are not identified with the written digits of t² and t³; no length, "
"no measure; not the hypothesis of C4.106's `continuous_input` (claim 379); no content at any reachable size at any depth (from b of "
"about 1.2268·10^103; a number of 2,081,656 digits at the depth C4.106 needs); proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/fixed-depth/`; `EXPERIMENTS.md` C4.123)."))
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.120)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
s0 = fl.index("and the local step of §2.4 for the children"); e0 = "the start at depth T > 1 that C4.106 assumes**"; s1 = fl.index(e0, s0) + len(e0)
S3 = ("the local step of §2.4 for the children of one long portion outside exceptional rows and away from slope one (C4.116 to C4.120: "
"at least 0.005b clean long children that are again long portions, from b ≥ 1.2268·10^103), a fixed trim of the first level around the "
"split at t = 2/3 with a slope gap that every descendant keeps (C4.121), the count of exceptional parents at one level with the passage "
"to the next and the join of the first level to the local step (C4.122), and the induction of §2.4 through a fixed depth as a count of "
"nodes whose histories are not identified with the written digits (C4.123: at every level j ≤ n at least b^j/(2·200^j) + b^j/400^j "
"nodes, from a threshold that grows with n), none with content at a reachable size; claimed (issue 379): the transfer of the tree of "
"fixed depth to the continuous start, which would give the start at depth T > 1 that C4.106 assumes**")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, W)
print("TBlen", len(fl2), TB.count("\n"), old.count("\n"))
assert TB.count("\n") <= old.count("\n") + 6, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "under check and not recorded", "fourteen finite steps", "46 to 372", "issue 371 was", "(claim 373)"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM)
o = "fourteen finite steps towards the written positive start of C4.38 §2, C4.107 to C4.120, the start at depth one among them"; assert t.count(o) == 2
t = t.replace(o, N2); assert "fourteen finite steps" not in t
files[RM] = t; LOG.append({"file": RM, "line": 0, "old": "fourteen finite steps x2", "new": N2, "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.121 to C4.123 recorded (pull requests 374, 376, 378, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): of target B, four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and seventeen finite steps towards the written start of C4.38 §2 (C4.107 to C4.123), with the start at depth one (C4.115), the local step of §2.4 (C4.116 to C4.120) and a tree of fixed depth as a count of nodes (C4.121 to C4.123), none with content at a reachable size; open: the one-step estimate on the wide window, and of the start the transfer of the tree to the continuous measure; issue 379 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-02: daily cycle 54"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 192):** C4.121 to C4.123 recorded (pull requests 374, 376, 378: a fixed trim at the split with a slope gap every descendant keeps, at least b/100 seeds; the exceptional parents of one level, at most B/(2T²), and the passage to the next, one step and the first level; the induction through a fixed depth as a count of nodes, histories not identified with the written digits, not the input of C4.106; none with content at a reachable size); compiled after the referees' reading, agreeing with it; pointers C4.38, C4.41, C4.106, C4.114, C4.119, C4.120; OPEN (1(e): claimed issue 379, under check nothing; 46 to 378, issue 377; three bullets; the C4.119 and C4.120 bullets made true; target B's input (ii); the count now \"seventeen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.123, the start at depth one and a tree of fixed depth among them)\" in four places), README two counts; the batch exclusion removed; slips of the assignment (376's offsets, `power q` and the span in `advance`; 378's `accounting` with a general T; 374's 1997/2000 not stated) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r192_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
