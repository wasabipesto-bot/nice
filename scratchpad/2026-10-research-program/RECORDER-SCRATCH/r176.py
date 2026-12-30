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
raw = (R/"RECORDER-SCRATCH/r176_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 3 and "@DAY" not in ENT
CL = " (contributed by Lumen;"
LIM = "the passage from (6) to (8) is not in Lean and needs a larger threshold"
PTR = {
 "## C4.52 ": f"[{DAY}: its signed term T is bounded in Lean for the indexed family (C4.65, with C4.63 and C4.64), and with it one step of (6) on both projection schedules, at the schedule temperatures, from thresholds beyond any computation; (7), (8) and the iteration remain]",
 "## C4.62 ": f"[{DAY}: its three estimates hold for every slot of the indexed family with the family's own discrepancy and no hypothesis of `Balanced`, `WordTests` or a deviation bound (C4.63); its absolute inputs are used in the Taylor step for one slot (C4.64)]",
 "## C4.61 ": f"[{DAY}: the hypotheses `Balanced` and `WordTests` are derived from the indexed family for D_j ≤ D ≤ 1/10 (C4.63); `Windows`, legality, the cap and the budget stay hypotheses]",
 "## C4.57 ": f"[{DAY}: the hypotheses `Balanced` and `WordTests` are derived from the indexed family for D_j ≤ D ≤ 1/10 (C4.63); `Windows`, legality, the cap and the budget stay hypotheses]",
 "## C4.48 ": f"[{DAY}: its `Family.Tests` is instantiated by the indexed family of C4.63, and its schedule is used in the two records of C4.65]",
 "## C4.36 ": f"[{DAY}: its (6) is in Lean for one step at the schedule temperatures, for the indexed family of C4.63, from thresholds beyond any computation (C4.65); the passage to (8) is not, and needs a larger threshold (C4.65 (i))]",
 "## C4.44 ": f"[{DAY}: the word tests of the Lean family have the ordinary centre λ_j^n, not this entry's w·∏λ (C4.63 (i))]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 7, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.62 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.65, C4.64, C4.63 above C4.62", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr258/",\n                    "contrib-checks/pr260/",\n                    "contrib-checks/pr262/",\n', "")
rep(PP, '"C4.61", "C4.62", "Z12.9"', '"C4.61", "C4.62", "C4.63", "C4.64", "C4.65", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check (merged, not recorded; assignments `contrib-checks/ASSIGNMENTS-2026-12-29j.md`)"); b = t.index("In work here:", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 256 are checked and recorded;", "Pull requests\n  46 to 262 are checked and recorded;")
rep(OP, "reduced to a signed term T, which\n  is not bounded, plus two projection errors;", "reduced to a signed term T\n  (bounded for the indexed family in C4.65) plus two projection errors;")
NB = bwrap("- **The inputs of the three estimates of (4) derived in Lean from one indexed test family** (contributed by Lumen, pull "
"request 258, statements audited twice here and compiled: `contrib-checks/pr258/`): bins at every deadline, the ordinary and "
"narrow word classes and arbitrary extras in one family; with D_j its own largest deviation, `Balanced` and `WordTests` are "
"derived for D_j ≤ D ≤ 1/10 and the three estimates of C4.62 hold for every slot with no hypothesis on a deviation; the word "
"tests have the ordinary centre λ_j^n (not C4.44's w·∏λ); nothing bounds D_j; proved in Lean, contributed, compiled here "
"unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/indexed-tests/`; `EXPERIMENTS.md` C4.63).", 124) + bwrap(
"- **The Taylor step for one signed slot at one lower root, in Lean** (contributed by Lumen, pull request 260, statements "
"audited twice here and compiled: `contrib-checks/pr260/`): the masked first-order estimate with error (4n + 1)t²(P/p)E|Z|, "
"and the contribution of one slot of C4.52 bounded by its mass times e^(±tδ_j) times K(1 + |t|D)/b, K about 10^775 at "
"n = 800; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/masked-taylor/`; `EXPERIMENTS.md` C4.64).", 124) + bwrap(
"- **The bound on T and one step of (6), in Lean, for the indexed family** (contributed by Lumen, pull request 262, statements "
"audited twice here and compiled: `contrib-checks/pr262/`): the signed term T of C4.52 bounded by (C/b)·ν_j[(1 + |t|D_j)V_j] "
"with no multiplier for slots or signs, and one step of (6) on both projection schedules, at the schedule temperatures, from "
"thresholds beyond any computation (log p ≥ 76,140,000 or more), with no hypothesis on T, on small discrepancy or on a "
"projection error; these are not thresholds for (8), which needs log p of about 10^777; proved in Lean, contributed, compiled "
"here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/signed-average/`; `EXPERIMENTS.md` C4.65).", 124)
rep(OP, "`EXPERIMENTS.md`\n  C4.62).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md`\n  C4.62).\n" + NB + "\n## 2. Open and unclaimed")
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42) and seventeen steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56, C4.57, "
"C4.61 to C4.65), proved in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: (1) "
"and its passage through the weights (C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed "
"draws at adjacent depths with one mass step, E_j left open (C4.49), the reference-law inputs as finite counts (C4.50), the "
"continued draw with the comparison per lower root (C4.51), the centre move with (6) reduced to a signed term T (C4.52), now "
"bounded for the indexed family (C4.65), with the parts of that bound (C4.53, C4.54, C4.56, C4.57, C4.61 to C4.64). Left, in "
"order: (1) the bound on T is in Lean (C4.53, C4.54, C4.56, C4.57, C4.61 to C4.65), for the indexed family of C4.63, whose word "
"tests have the ordinary centre λ_j^n; (2) the recurrence: in Lean one step of (6) on both projection schedules, at the schedule "
"temperatures, for the indexed family, from thresholds beyond any computation (C4.65); claimed (7) with the signed maximum and "
"the passage from (6) to (8) (issue 263), for which the thresholds of C4.65 do not suffice (the schedule parameter must be at "
"least the coefficient, about 10^775 at n = 800, so log p of about 10^777); then §6.2, which bounds E_j, and the sum of the depth "
"steps of §7 with the starting mass of §2; (3) the transfer estimate of C4.37; then effective thresholds and a reading by a "
"person. Every constant so far is exp(O(n)) (about 10^486 at n = 800 for (5), about 10^771 for the drift, about 10^775 for the "
"coefficient of (6)). Conjecture 4 is decided by nothing here.", 124)
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
old_n = t[a:b].count("\n"); assert TB.count("\n") <= old_n + 3, (TB.count("\n"), old_n)
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"fourteen(\s+)steps of C4\.36's sections 3 to 7, C4\.45 to C4\.54, C4\.56, C4\.57, C4\.61 and C4\.62", r"seventeen\1steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65", t); assert c == 2, c
n2, c2 = re.subn(r"fourteen steps of C4\.36's sections 3 to 7 \(C4\.45 to C4\.54, C4\.56, C4\.57, C4\.61 and C4\.62\)", r"seventeen steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65)", n2); assert c2 == 1, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "fourteen steps ... (3 places)", "new": "seventeen steps ... C4.61 to C4.65", "times": 3})
t = get(OP); assert "fourteen steps" not in t and "fourteen\n" not in t and "which is not bounded" not in t
for prn in ("pull request 258 (", "pull request 260 (", "pull request 262 ("): assert prn not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "fourteen steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 and C4.62, which decide nothing about conjecture 4;",
        "seventeen steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65 (with one step of (6) at the schedule temperatures, for the indexed family, from thresholds beyond any computation), which decide nothing about conjecture 4;")
rep(RM, "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 and C4.62)", "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65)")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.63, C4.64, C4.65 recorded (pull requests 258, 260, 262, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the inputs of (4) from the indexed test family, the Taylor step for one slot, and the bound on T with one step of (6) at the schedule temperatures, for the indexed family, from thresholds beyond any computation (not thresholds for (8)); nothing under check; issue 263 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 176):** C4.63 (pull request 258: the inputs of (4) from the indexed test family), C4.64 (pull request 260: the Taylor step for one slot) and C4.65 (pull request 262: the bound on T and one step of (6) at the schedule temperatures, for the indexed family, from thresholds beyond any computation; not thresholds for (8)) recorded; pointers C4.36, C4.44, C4.48, C4.52, C4.57, C4.61, C4.62; OPEN (1(e): under check nothing, 46 to 262, three contributed bullets, the C4.52 bullet's T clause; target B rewritten; \"fourteen steps\" now \"seventeen steps (… C4.61 to C4.65)\" in three places), README two clauses; pr258/pr260/pr262 exclusion lines removed; plan line 4: nothing under check, issue 263 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r176_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"))
