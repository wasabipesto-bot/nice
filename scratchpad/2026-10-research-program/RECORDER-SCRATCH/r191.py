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
raw = (R/"RECORDER-SCRATCH/r191_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 10 and "@DAY" not in ENT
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
 "## C4.38 ": f"[{DAY}: of its §2, in Lean now: the first level (§2.1's phase conditions and long cells, C4.111 and C4.112; §2.2's count and forbidden digits with explicit constants, C4.113 and C4.114), the start at depth one in continuous measure (C4.115), and of §2.4 the local step for the children of one long portion outside exceptional rows and away from slope one (C4.116 to C4.120); not in Lean: the count of exceptional parents over the tree, the strip near the split (claim 373) and the induction, so the start at depth T > 1 stays written only]",
 "## C4.41 ": f"[{DAY}: the continuous lower bound that C4.106 puts in place of the start on the grid is in Lean at depth one only (C4.115); at the depth the assembly needs it is open]",
 "## C4.106 ": f"[{DAY}: its continuous lower bound holds in Lean at T = 1 (1/132, b ≥ 4.9·10^69: C4.115, depth one only); `continuous_input` needs it at depth ⌈100/γ⌉ and stays conditional]",
 "## C4.97 ": f"[{DAY}: its event at depth one has measure at least 3/800 for alphabets omitting at most 3b/10 letters, b ≥ 4.9·10^69 (C4.115)]",
 "## C4.109 ": f"[{DAY}: its `all_arcs` carries the slow-side and fast-side counts of one parent (C4.116, C4.117) and through them C4.118 to C4.120]",
 "## C4.110 ": f"[{DAY}: its `first_level` carries C4.111 and through it C4.112 to C4.115]",
 "## C4.107 ": f"[{DAY}: its `domain`, `powers` and `slope_ratio` carry C4.112's model of the power units]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 7, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.110 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.120 to C4.111 above C4.110", "times": 1})
PP = "PUBLIC/publish.py"
t = get(PP); a = t.index("    # batch of 2027-01-02 (pull requests 354 to 372)"); e0 = '"contrib-checks/compile-2027-01-02/",\n'; b = t.index(e0, a) + len(e0)
blk = t[a:b]; assert blk.count("\n") == 3 and blk.count('"contrib-checks/pr3') == 10, (blk.count("\n"), blk.count('"contrib-checks/pr3'))
files[PP] = t[:a] + t[b:]
LOG.append({"file": PP, "line": t[:a].count("\n") + 1, "old": "(the batch comment and its two entry lines)", "new": "", "times": 1})
rep(PP, '"C4.109", "C4.110", "Z12.9"', '"C4.109", "C4.110", "C4.111", "C4.112", "C4.113", "C4.114", "C4.115", "C4.116", "C4.117", "C4.118", "C4.119", "C4.120", "Z12.9"', log=False)
LOG.append({"file": PP, "line": 0, "old": "IDs ... C4.110", "new": "IDs C4.111 to C4.120 added after C4.110", "times": 1})
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 354, 356"); b = t.index("In work here: nothing.", a)
NEW1 = "Under check: nothing. "
files[OP] = t[:a] + NEW1 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NEW1, "times": 1})
assert get(OP).count("Claimed: issue 373 (for the positive start of C4.38 §2: a uniform gap of the slow slope below 1 along the tree of its §2.4, by a trim of the first level around the split at t = 2/3). Under check: nothing. In work here: nothing.") == 1
rep(OP, "Pull requests\n  46 to 352 are checked and recorded; every\n  claim up to issue 351 was delivered", "Pull requests\n  46 to 372 are checked and recorded; every\n  claim up to issue 371 was delivered")
t = get(OP)
P1 = pat("four finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.110)")
N1 = "fourteen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.120, the start at depth one among them)"
t, c = _re.subn(P1, lambda m: N1, t); assert c == 2, c
P2 = pat("four finite steps towards the written positive start of C4.38 §2, C4.107 to C4.110")
N2 = "fourteen finite steps towards the written positive start of C4.38 §2, C4.107 to C4.120, the start at depth one among them"
t, c2 = _re.subn(P2, lambda m: N2, t); assert c2 == 2, c2
files[OP] = t
LOG.append({"file": OP, "line": 0, "old": "four finite steps x4 (both spellings)", "new": N1, "times": 4})
frep(OP, "the continuous bound (the positive start of C4.38 §2, written only) and the one-step increments are hypotheses and open,",
     "the continuous bound (the positive start of C4.38 §2, in Lean at depth one only, C4.115) and the one-step increments are hypotheses and open,")
frep(OP, "not the passage to §2.4; proved in Lean,", "not the passage to §2.4 (the slow-side and fast-side counts of one parent build on it, C4.116 and C4.117); proved in Lean,")
frep(OP, "the first sentence of §2.2 only (not the long cells, the moving thresholds, the forbidden digits or the same-pair repeat);",
     "the first sentence of §2.2 only (the moving thresholds, the long cells and the forbidden digits of the first level are C4.111 to C4.114);")
W = 124
def B_(s): return bwrap(s, W)
NB = (B_("- **Thresholds that move with the slope, at the first level, in Lean** (contributed by Lumen, pull request 354, statements audited "
"twice here and compiled: `contrib-checks/pr354/`): for K ≥ 1, b ≥ (700K⁸)², a window b/8 ≤ A, A + (n − 1) ≤ b, q = 3/2 or 2/3, any "
"monotone slopes a_i ∈ [2/3, 1] and |z| ≤ 1/10, the number of first-level phases passing the two weak tests of C4.38 §2.1 (cutoffs "
"shifted by z) is within 50b/K of Σ(p(a_i) + 2z) (given C4.110); an arbitrary monotone slope sequence, not tied in Lean to the curve; "
"the mesh rule of claim 353 met as 50b/K at each fixed K, o(b) on paper only; no content at any reachable size (from b of about "
"10^34 to 6·10^36); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/moving-thresholds/`; `EXPERIMENTS.md` C4.111).")
+ B_("- **The long cells of level one on the power graphs, in Lean** (contributed by Lumen, pull request 356, statements audited twice here "
"and compiled: `contrib-checks/pr356/`): the long-cell indicator of C4.38 §2.1 (both kinds of left end, the cutoff at the cell's left "
"end, half-open) lies between the phase tests at ∓2ε, ε = 16/b for the power units (from b ≥ 320, tested there); the number of units "
"with a long cell is within 50b/K + 64 of Σp(a) for b ≥ (700K⁸)² (given C4.111); level one, the fast coordinate only; the count has "
"no content at any reachable size (from b of about 2.6·10^35); proved in Lean, contributed, compiled here unmodified; conjecture 4 is "
"decided by nothing here (`contrib/lumen/curved-units/`; `EXPERIMENTS.md` C4.112).")
+ B_("- **The first-level count against the record's integral, in Lean** (contributed by Lumen, pull request 358, statements audited twice "
"here and compiled: `contrib-checks/pr358/`): on the two pieces of the band, the whole fast units with a long cell number at least "
"(337879303/540000000)·b − 100b/K − 146 (the coefficient, about 0.6257, the exact integral of C4.38 §2.2), and at least 0.615b from "
"b ≥ 4.9·10^69 (given C4.112); a sum of two cardinalities, a lower bound at level one only; no content at any reachable size (from b "
"of about 9·10^40); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/first-mass/`; `EXPERIMENTS.md` C4.113).")
+ B_("- **The forbidden digits and the unique labels of the first level, in Lean** (contributed by Lumen, pull request 360, statements "
"audited twice here and compiled: `contrib-checks/pr360/`): for b ≥ 10000, on the pool of long cells the cube digit is below the "
"square digit, each label injective across the split, a mask D costs at most 2#D (attained); for #D ≤ 3b/10 and b ≥ 4.9·10^69 at "
"least 0.015b clean long cells (given C4.113 and C4.112); counts, not measure; long cells inside whole fast units; the count has no "
"content below 4.9·10^69, the local statements tested from b = 10000; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/first-clean/`; `EXPERIMENTS.md` C4.114).")
+ B_("- **The start at depth one in continuous measure, in Lean** (contributed by Lumen, pull request 362, statements audited twice here and "
"compiled: `contrib-checks/pr362/`): for b ≥ 4.9·10^69 and alphabets omitting at most 3b/10 letters, the depth-one event of C4.97 on "
"[1/2, 199/200) has measure at least 3/800 (1/132 of the band) and at least 1/200 of every shifted grid with N ≥ 3200b (given C4.114, "
"C4.106, C4.103 and C4.97); depth one only: it does not discharge the continuous bound of C4.106's `continuous_input`, which is needed "
"at depth above 80,000; nothing proved below 4.9·10^69; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided "
"by nothing here (`contrib/lumen/first-volume/`; `EXPERIMENTS.md` C4.115).")
+ B_("- **The slow side of one parent: supporting slow units, one fixed mask, in Lean** (contributed by Lumen, pull request 364, statements "
"audited twice here and compiled: `contrib-checks/pr364/`): for one mask fixed first and (32T⁴)⁵ ≤ b ≤ B, outside at most B/(4T²) "
"parents, the weighted number of complete slow units that support a long portion is at most (p_a/a)·weight + 12b/T + 128/5 for every "
"cut and every reference slope in the parent, and for w = 1_D at most (p_a/a)#D + 12b/T + 128/5 (given C4.109 and C4.112); supporting "
"units, not long children; complete units only; no content at any reachable size (from b of about 2.15·10^42); proved in Lean, "
"contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/slow-children/`; `EXPERIMENTS.md` "
"C4.116).")
+ B_("- **The fast side of one parent and the subtraction as a comparison of two counts, in Lean** (contributed by Lumen, pull request "
"366, statements audited twice here and compiled: `contrib-checks/pr366/`): for D fixed first, outside at most B/(4T²) parents the "
"long children with allowed fast digit on a cut with slopes in [2/3, 1] number at least p_a(v − u − #D) − 12b/T − 64; with a second "
"row, T ≥ 60000, #D ≤ 3b/10 and v − u ≥ b·d(a) − 2, they exceed C4.116's slow-side count by 0.006b off E, F with 2T²(#E + #F) ≤ B "
"(given C4.116, C4.112, C4.111 and C4.109); two cardinalities compared, no matching; the exceptional parents of order B at fixed T; no "
"content at any reachable size (from b of about 4.06·10^31, the comparison from 1.2268·10^103); proved in Lean, contributed, compiled "
"here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/fast-children/`; `EXPERIMENTS.md` C4.117).")
+ B_("- **The matching of the fast and slow lists of one cut, in Lean** (contributed by Lumen, pull request 368, statements audited twice "
"here and compiled: `contrib-checks/pr368/`): on a covered cut the slow labels of the kept children are the actual floors, below b and "
"strictly increasing, the rejected ones inject into the supporting forbidden units of the whole slow row, #both ≥ #kept − #bad, and "
"with C4.117's comparison at least 0.006b children have both digits allowed off the exceptional rows (given C4.117, C4.116, C4.114 and "
"C4.112); the covered cut, its length and the common reference are hypotheses; no content of the count at any reachable size (from b "
"of about 1.2268·10^103); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/child-match/`; `EXPERIMENTS.md` C4.118).")
+ B_("- **The same-pair repeats and the history of one cut, away from slope one, in Lean** (contributed by Lumen, pull request 370, "
"statements audited twice here and compiled: `contrib-checks/pr370/`): on a covered cut with K·slope ≤ K − 1, at most K children repeat "
"their digit within the pair, a history H costs at most 2#H, and at least 0.005b fresh children remain off the exceptional rows when "
"1000(K + 2#H) ≤ b (given C4.118); away from slope one: near t = 2/3 no admissible K exists, the strip and its count are not proved "
"(claim 373); no content of the count at any reachable size (from b of about 1.2268·10^103); proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/child-repeats/`; `EXPERIMENTS.md` C4.119).")
+ B_("- **The local step of §2.4 for one long portion, in Lean** (contributed by Lumen, pull request 372, statements audited twice here and "
"compiled: `contrib-checks/pr372/`): the inward-rounded cut of a long portion is covered with length at least b·d(a) − 2, and off the "
"exceptional rows it holds at least 0.005b children with two new distinct digits outside D ∪ H, each again a long portion at the next "
"scale inside its parent (given C4.119 and C4.118); a local step away from slope one (K ≥ 4 forced): no induction, no count of "
"exceptional rows over the tree, no measure statement at depth above one; no content at any reachable size (from b of about "
"1.2268·10^103); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/long-portions/`; `EXPERIMENTS.md` C4.120)."))
t = get(OP); k = t.index("\n\n## 2. Open and unclaimed"); assert t[:k].endswith("C4.110)."); files[OP] = t[:k+1] + NB + t[k+1:]
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
s0 = fl.index("(ii) The positive uniform start in continuous measure (C4.38 §2, written only)"); e0 = "the induction of §2.4 through a fixed depth**"; s1 = fl.index(e0, s0) + len(e0)
S3 = ("(ii) The positive uniform start in continuous measure (C4.38 §2, written only beyond depth one): in Lean, the first sentence of its "
"§2.2 (C4.110), a finite form of the weighted sentence of its §2.3 for the parents of one scale and one fixed mask (C4.109, given C4.108 "
"and C4.107), the first level with the thresholds that move with the slope, the count of long cells, the forbidden digits and the "
"unique labels (C4.111 to C4.114), the start at depth one (C4.115: at least 1/132 of the band, from b ≥ 4.9·10^69), and the local step "
"of §2.4 for the children of one long portion outside exceptional rows and away from slope one (C4.116 to C4.120: at least 0.005b "
"clean long children that are again long portions, from b ≥ 1.2268·10^103), none with content at a reachable size; claimed, the slope "
"gap along the tree near the split at t = 2/3 (issue 373); unclaimed: the count of exceptional parents over the tree, the join of the "
"first level to the local step, and the induction of §2.4 through a fixed depth, which together would give the start at depth T > 1 "
"that C4.106 assumes**")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, W)
print("TBlen", len(fl2), TB.count("\n"), old.count("\n"))
assert TB.count("\n") <= old.count("\n") + 10, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check: pull requests", "under check and not recorded", "four finite steps", "46 to 352", "issue 351 was", "pull requests 354 to 372, see", "C4.38 §2, written only)"]:
    assert bad not in flat(t), bad
assert t.index("**A. ") < t.index("**B. Raising") < t.index("**C. A second")
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
RM = "PUBLIC/README.md"
t = get(RM)
o = "four finite steps towards the written positive start of C4.38 §2, C4.107 to C4.110"; assert t.count(o) == 2
t = t.replace(o, N2); assert "four finite steps" not in t
files[RM] = t; LOG.append({"file": RM, "line": 0, "old": "four finite steps x2", "new": N2, "times": 2})
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.111 to C4.120 recorded (pull requests 354 to 372, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): of target B, four conditional steps of the assembly of C4.41 §5 (C4.103 to C4.106) and fourteen finite steps towards the written start of C4.38 §2 (C4.107 to C4.120), with the start at depth one (C4.115) and the local step of §2.4 (C4.116 to C4.120), none with content at a reachable size; open: the one-step estimate on the wide window, and of the start the count of exceptional parents over the tree, the strip near the split and the induction; issue 373 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-02: daily cycle 54"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 191):** C4.111 to C4.120 recorded (pull requests 354 to 372: the first level of C4.38 §2 with moving thresholds, long cells, the count against the integral, the forbidden digits and unique labels; the start at depth one in continuous measure (depth one only, not the input of C4.106); the local step of §2.4 for one long portion: supporting slow units, the fast side and a comparison of two counts, the matching, the repeats away from slope one, the cut and the children as portions; none with content at a reachable size); pointers C4.38, C4.41, C4.97, C4.106, C4.107, C4.109, C4.110; OPEN (1(e): claimed issue 373, under check nothing; 46 to 372, issue 371; ten bullets; the C4.106, C4.109 and C4.110 bullets made true; target B's open input (ii); the count now \"fourteen finite steps towards the written positive start of C4.38 §2 (C4.107 to C4.120, the start at depth one among them)\" in four places), README two counts; the batch exclusion removed; slips of the assignment (the slope at the split of 358, `moving` of 354, the length, lemmas and range for 362, the outside imports of 356, the content of 364 and 366, `lower`, `Block` and the second row of 366, `Cover` of 368, `survivors` of 370 and K + O(1), `from_inside` of 372, the scripts from 362 on) noted in the log, the assignment not edited; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r191_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
