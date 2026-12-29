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
raw = (R/"RECORDER-SCRATCH/r175_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 2 and "@DAY" not in ENT
CL = " (contributed by Lumen;"
PTR = {
 "## C4.57 ": f"[{DAY}: (5) is applied to every live coordinate of a tuple in C4.61 (the tuple loss of §5.2 and the drift for small discrepancy, under the same hypotheses)]",
 "## C4.53 ": f"[{DAY}: its coarse bound gives the absolute mean and the second moment of the change of a test (C4.62) and the double-hit term of the tuple loss (C4.61, under the hypotheses of C4.57)]",
 "## C4.52 ": f"[{DAY}: of the bound on its signed term T, the tuple loss with the masked drift for small discrepancy under `Balanced`, `WordTests` and `Windows` (C4.61) and the three estimates of (4) for one test in both regimes, the small one under the same hypotheses (C4.62) are in Lean; T itself is not bounded: the indexed family, the Taylor step and the sum over tests remain]",
 "## C4.36 ": f"[{DAY}: its §5.2 with the deadlines of C4.44, and its three inequalities (4) for one test, are in Lean under hypotheses on the frozen history that Lean does not derive (C4.61, C4.62)]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.60 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.62, C4.61 above C4.60", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr250/",\n                    "contrib-checks/pr256/",\n', "")
rep(PP, '"C4.59", "C4.60", "Z12.9"', '"C4.59", "C4.60", "C4.61", "C4.62", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check (merged, not recorded): pull request 250"); b = t.index("In work here:", a)
assert "ASSIGNMENTS-2026-12-29i.md`). " in t[a:b]
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 248, 252 and 254 are checked and recorded;", "Pull requests\n  46 to 256 are checked and recorded;")
NB = bwrap("- **The tuple loss of the last pair of C4.36 §5.2 and the drift of one test for small discrepancy, in Lean, under hypotheses** "
"(contributed by Lumen, pull request 250, statements audited twice here and compiled: `contrib-checks/pr250/`): under the continued "
"draw from any legal history, the expected loss of a test at the last pair is 2A·H_j/(bu) up to 2A·K_n(D + 1/p)/(bu) + 4A²·9^(n+1)/b², "
"with A the coordinates whose deadline lies beyond the step, and the masked drift of one test is at most C_n(D + 1/p)/b, under "
"`Balanced`, `WordTests` and `Windows` as hypotheses that Lean does not derive, with C_800 about 10^771; proved in Lean, contributed, "
"compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/tuple-loss/`; `EXPERIMENTS.md` C4.61).", 124) + bwrap(
"- **The three estimates of (4) of C4.36 for one test, in Lean** (contributed by Lumen, pull request 256, statements audited twice "
"here and compiled: `contrib-checks/pr256/`): along the continued draw, |Z| ≤ 2a(M + 1)/p on every path under a mass bound per "
"coordinate and letter, E|Z| ≤ (2 + 4·9^(n+1))a/b, and the masked drift at most G(D + 1/p)/b, for D ≥ 1/10 with nothing more and "
"for D < 1/10 under `Balanced`, `WordTests` and `Windows` as hypotheses (C4.61); with the earlier-block bound and the second moment, "
"the absolute inputs of the Taylor step; constants exp(O(n)); proved in Lean, contributed, compiled here unmodified; conjecture 4 "
"is decided by nothing here (`contrib/lumen/absolute-drift/`; `EXPERIMENTS.md` C4.62).", 124)
rep(OP, "`EXPERIMENTS.md` C4.60).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.60).\n" + NB + "\n## 2. Open and unclaimed")
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42) and fourteen steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56, C4.57, C4.61 "
"and C4.62), proved in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: (1) and "
"its passage through the weights (C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed "
"draws at adjacent depths with one mass step, E_j left open (C4.49), the reference-law inputs as finite counts (C4.50), the "
"continued draw with the comparison per lower root (C4.51), the centre move with (6) reduced to a signed term T, which is not "
"bounded (C4.52), and six parts of the bound on T listed in step (1), among them (5) of §5.1 and the tuple loss of §5.2 under "
"`Balanced`, `WordTests` and `Windows` as hypotheses (C4.57, C4.61) and the three estimates of (4) for one test, the "
"small-discrepancy branch under the same hypotheses (C4.62). Left, in order: (1) the bound on T: in Lean the coarse hits (C4.53), "
"the density (C4.54), the reference count (C4.56), (5) for each slot with the identification (C4.57), the tuple loss of the last "
"pair with the drift for small discrepancy (C4.61) and the three estimates of (4) for one test in both regimes (C4.62); claimed "
"`Balanced` and the two word tests derived from an indexed test family (issue 257); then the Taylor step (its four absolute "
"inputs are in Lean, C4.62) and the bound on T itself under λ_j ≥ 3/4 and with every ordinary-centred test's deadlines beyond "
"the step; every constant so far is exp(O(n)) (about 10^486 at n = 800 for (5), about 10^771 for the drift); (2) (6) to (8) and "
"§6.2 with explicit constants, which bound E_j, then the sum of the depth steps of §7 with the starting mass of §2; (3) the "
"transfer estimate of C4.37; then effective thresholds and a reading by a person. Conjecture 4 is decided by nothing here.", 124)
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
old_n = t[a:b].count("\n"); assert TB.count("\n") <= old_n + 2, (TB.count("\n"), old_n)
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"twelve(\s+)steps of C4\.36's sections 3 to 7, C4\.45 to C4\.54, C4\.56 and C4\.57", r"fourteen\1steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 and C4.62", t); assert c == 2, c
n2, c2 = re.subn(r"twelve steps of C4\.36's sections 3 to 7 \(C4\.45 to C4\.54, C4\.56 and C4\.57\)", r"fourteen steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56, C4.57, C4.61 and C4.62)", n2); assert c2 == 1, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "twelve steps ... (3 places)", "new": "fourteen steps ... C4.61 and C4.62", "times": 3})
t = get(OP); assert "twelve steps" not in t and "twelve\n" not in t
assert "pull request 250 (" not in t and "pull request 256 (" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "twelve steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56 and C4.57, which decide nothing about conjecture 4;",
        "fourteen steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 and C4.62, which decide nothing about conjecture 4;")
rep(RM, "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56 and C4.57)", "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 and C4.62)")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.61 and C4.62 recorded (pull requests 250 and 256, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the tuple loss of C4.36 §5.2 with the drift for small discrepancy under `Balanced`, `WordTests` and `Windows` as hypotheses, and the three estimates of (4) for one test in both regimes; T not bounded; nothing under check; issue 257 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 175):** C4.61 (pull request 250: the tuple loss of §5.2 and the drift for small discrepancy in Lean under hypotheses) and C4.62 (pull request 256: the three estimates of (4) for one test in both regimes) recorded; pointers C4.36, C4.52, C4.53, C4.57; OPEN (1(e): under check nothing, 46 to 256, two contributed bullets; target B rewritten; \"twelve steps\" now \"fourteen steps (… C4.61 and C4.62)\" in three places), README two clauses; pr250/pr256 exclusion lines removed; plan line 4: nothing under check, issue 257 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r175_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"))
