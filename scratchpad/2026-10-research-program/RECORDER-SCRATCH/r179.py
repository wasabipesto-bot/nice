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
raw = (R/"RECORDER-SCRATCH/r179_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 4 and "@DAY" not in ENT
CL = " (contributed by Lumen;"
PTR = {
 "## C4.73 ": f"[{DAY}: its `second_derivative` is used once in the Fourier step (C4.74), and its `grid_sum` in the outer pieces of the near-vertex estimate (C4.76) and on every far interval (C4.77)]",
 "## C4.72 ": f"[{DAY}: its `shifted_grid` is used on each side of the vertex off the resonance condition (C4.76)]",
 "## C4.37 ": f"[{DAY}: of its §2.2 the count of resonant vertices of one shell is in Lean, at most 525π²K^(5/3) for every K ≥ 1 and 0 < β ≤ 1 (C4.74, C4.75); of its §2.3 the near-vertex estimates on one interval (C4.76) and the weighted sum over the intervals at one frequency (C4.77); the sum over one frequency shell is claimed (issue 285); the sum over the dyadic scales, (1), (2), (5), the derivation of the hypotheses from the record's parameters and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), the resonance count of C4.37 §2.2 and the estimates of its §2.3 at one frequency are in Lean (C4.72 to C4.77); the estimate itself is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.73 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.77, C4.76, C4.75, C4.74 above C4.73", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr278/", "contrib-checks/pr280/", "contrib-checks/pr282/", "contrib-checks/pr284/",\n', "")
rep(PP, '"C4.72", "C4.73", "Z12.9"', '"C4.72", "C4.73", "C4.74", "C4.75", "C4.76", "C4.77", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check, merged and not yet refereed or recorded: pull requests 278"); b = t.index("In work here: a second independent audit of the Lean theorems of Z12.19 and Z12.20", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 276 are checked and recorded; every\n  claim up to issue 275 was delivered", "Pull requests\n  46 to 284 are checked and recorded; every\n  claim up to issue 283 was delivered")
t = get(OP)
n2, c = re.subn(r"two(\s+)estimates(\s+)of(\s+)C4\.37(\s+)§2(\s+)\(C4\.72,(\s+)C4\.73\)", r"six\1entries\2on\3C4.37\4§2\5(C4.72\6to C4.77)", t); assert c == 2, c
n2, c2 = re.subn(r"two(\s+)estimates(\s+)of(\s+)C4\.37(\s+)§2,(\s+)C4\.72,(\s+)C4\.73", r"six\1entries\2on\3C4.37\4§2,\5C4.72\6to C4.77", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "two estimates of C4.37 §2 (C4.72, C4.73) (4 places)", "new": "six entries on C4.37 §2 (C4.72 to C4.77)", "times": 4})
NB = bwrap("- **The Fourier step of C4.37 §2.2 for one fixed v, in Lean** (contributed by Lumen, pull request 278, statements audited "
"twice here and compiled: `contrib-checks/pr278/`): a Fejér count, at most (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|) phases within 1/(2H) "
"of an integer, and its quadratic and vertex forms with the explicit bound (π²/4)(n/H + 8M√(HL) + 36/√(HL)); a step of the count "
"of C4.37 §2.2 for one v, not the count of a shell or the transfer estimate; proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/fejer/`; `EXPERIMENTS.md` C4.74).", 124) + bwrap(
"- **The count of resonant vertices of one shell of C4.37 §2.2, in Lean** (contributed by Lumen, pull request 280, statements "
"audited twice here and compiled: `contrib-checks/pr280/`): for every integer K ≥ 1 and 0 < β ≤ 1, at most 525π²K^(5/3) pairs "
"(u, v) of the shell with a vertex in [1/4, 1] and an integer within 2·min(β, K^(−1/3)) of βu²/(3v), at most 105π²K^(2/3) for "
"each v; given C4.74; the constants are about 460 times the largest count seen, so the bound has no content at a reachable "
"size; the count of §2.2 for one shell, not the transfer estimate; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/vertex-shell/`; `EXPERIMENTS.md` C4.75).", 124) + bwrap(
"- **The two near-vertex estimates of C4.37 §2.3 on one interval, in Lean** (contributed by Lumen, pull request 282, statements "
"audited twice here and compiled: `contrib-checks/pr282/`): off the resonance condition (3) the cubic sum within 2w of the "
"vertex is at most 4/(πδ) when 24βKw² ≤ δ, and with or without (3) at most 1 + 28Na when 96βKw² ≤ 1 (RKa³ = 1); averaged over "
"a window, 4D/(Rw) and 57a/w; estimates on one interval at one frequency under displayed finite hypotheses, not the sum over "
"the intervals or over a shell, not the transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 "
"is decided by nothing here (`contrib/lumen/near-vertex/`; `EXPERIMENTS.md` C4.76).", 124) + bwrap(
"- **The weighted sum over the intervals of C4.37 §2.3 at one frequency, in Lean** (contributed by Lumen, pull request 284, "
"statements audited twice here and compiled: `contrib-checks/pr284/`): with I = [1/2, 3/4) cut into m half-open pieces of "
"length w, ΣP_i|S_i|² ≤ 2704/(w²RK) without a vertex in [1/4, 1], and otherwise ≤ (2704 + 16224·H_m)/(w²RK) + 36w·T² with "
"T = 4D/(Rw) off (3) or T = 57a/w, these two given C4.76; one frequency under displayed finite hypotheses, the sums computed at "
"least four orders of magnitude below the bounds; not the sum over a shell (claimed, issue 285), not the transfer estimate; "
"proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/far-intervals/`; "
"`EXPERIMENTS.md` C4.77).", 124)
rep(OP, "`EXPERIMENTS.md` C4.73).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.73).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; assert " ".join(old.split()).endswith("Conjecture 4 is decided by nothing here."); flat = " ".join(old.split("\n")).strip()
assert flat.count("and six entries on C4.37 §2 (C4.72 to C4.77), proved in Lean") == 1
s0 = flat.index("(3) the transfer estimate of C4.37:"); s1 = flat.index("its thresholds;", s0) + len("its thresholds;")
S3 = ("(3) the transfer estimate of C4.37: in Lean its two estimates of §2.1 and the single-piece bound of §2.3 (C4.72, C4.73), "
"the count of resonant vertices of one shell of §2.2 (C4.74, C4.75), the two near-vertex estimates on one interval (C4.76) and "
"the weighted sum over the intervals at one frequency (C4.77), each under displayed finite hypotheses; claimed: the sum over one "
"frequency shell (issue 285); open: the sum over the dyadic scales, (1), (2) and (5) of C4.37, the derivation of the hypotheses "
"from the record's parameters (written in the notes and the reports, not in Lean) and its thresholds;")
flat2 = flat[:s0] + S3 + flat[s1:]
TB = wrap(flat2, 124)
assert TB.count("\n") <= old.count("\n") + 4, (TB.count("\n"), old.count("\n"))
assert t[b:].startswith("\n**C. A second nice number")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check, merged", "under check, not recorded", "two estimates of C4.37", "delivered in pull\nrequests 278", "issue 277"]:
    assert bad not in t, bad
assert t.count("In work here: a second independent audit of the Lean theorems of Z12.19 and Z12.20") == 1
assert "Claimed: the sum of the mean square of C4.37 §2.3 over one frequency shell in Lean (issue 285)" in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "and two estimates of C4.37 §2, C4.72, C4.73, which decide nothing about conjecture 4;",
        "and six entries on C4.37 §2, C4.72 to C4.77 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, under displayed finite hypotheses), which decide nothing about conjecture 4;")
rep(RM, "two estimates of C4.37 §2, C4.72, C4.73)", "six entries on C4.37 §2, C4.72 to C4.77)")
assert "two estimates of C4.37" not in get(RM)

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.74 to C4.77 recorded (pull requests 278, 280, 282, 284, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the Fejér step for one v and the count of resonant vertices of one shell of C4.37 §2.2 (at most 525π²K^(5/3), given C4.74), the two near-vertex estimates of §2.3 on one interval and the weighted sum over the intervals at one frequency (its end statements given C4.76), each under displayed finite hypotheses; of step (3) of target B the resonance count and the estimates at one frequency are in Lean, the sum over the dyadic scales, (1), (2), (5) and the thresholds are not; nothing under check; issue 285 claimed and open; in work here the second audit of Z12.19 and Z12.20; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-30: daily cycle 51"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 179):** C4.74 (pull request 278: the Fejér step of C4.37 §2.2 for one v), C4.75 (280: the count of resonant vertices of one shell, given C4.74), C4.76 (282: the two near-vertex estimates of §2.3 on one interval), C4.77 (284: the weighted sum over the intervals at one frequency, its end statements given C4.76) recorded; pointers C4.37, C4.41, C4.72, C4.73; OPEN (1(e) under check nothing, the audit sentence of Z12.19/Z12.20 unchanged, 46 to 284, issue 283; four contributed bullets; target B step (3) rewritten; \"two estimates of C4.37 §2\" now \"six entries on C4.37 §2 (C4.72 to C4.77)\" in four places), README two clauses; pr278/280/282/284 exclusion removed; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r179_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
