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
raw = (R/"RECORDER-SCRATCH/r177_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 4 and "@DAY" not in ENT
CL = " (contributed by Lumen;"; OURS = " (ours; written; read by three referees here"
PTR = {
 "## C4.65 ": (CL, f"[{DAY}: its step of (6) is iterated in Lean: (7), (8) and the delayed bound (C4.66), with the schedule parameter at least the coefficient as its point (i) said; then the mass comparison of §7 (C4.67, C4.68); and the qualification of C4.68 `obstruction`: the extras are arbitrary `Ready` tests, and `Ready` alone does not keep D_j or the potential small]"),
 "## C4.63 ": (CL, f"[{DAY}: an extra test that is `Ready` can have deviation −1 on every path (the empty test with the ordinary centre, C4.68 `obstruction`), so the starting potential is bounded only for extras with a deficit condition (`Compatible`, C4.68)]"),
 "## C4.49 ": (CL, f"[{DAY}: its exceptional mass is bounded by A_j/exp(p^(1/4)/10) and its steps are summed from depth d to s for the indexed family, from thresholds beyond any computation (C4.67)]"),
 "## C4.36 ": (CL, f"[{DAY}: its (7), (8), the delayed bound and the starting potential of §6.2, and the sum of §7 as a comparison of masses, are in Lean for the indexed family from log p ≥ 100·coeff, beyond any computation (C4.66 to C4.68); the lower bound on the starting mass of §2 (so \"ν_s1 ≥ 1 − o(1)\") and the transfer are not]"),
 "## C4.44 ": (CL, f"[{DAY}: its extra tests have weighted centres, so their deficit is 0 and they meet the condition `Compatible` of C4.68. The three events its §5 sketches are written out with explicit errors and a joint failure probability, conditional on its estimate (3), not checked there (C4.69); the line of its §2 is proved there by two referees; six points of form, none an error]"),
 "## C4.60 ": (CL, f"[{DAY}: the other three events of C4.44 §5, which its point on §3 called still a sketch, are written out (C4.69, conditional on the sampler's estimate (3), not checked there), with Φ ≤ 1/2 as its §3 needs; its bounds (1) and (2) are unchanged]"),
 "## C4.55 ": (OURS, f"[{DAY}: the events behind D6's counted pairs (a good root and a matched seed satisfying C4.44 §5) are now written out (C4.60; C4.69, conditional on the sampler's estimate (3), not checked there); its level is unchanged: on paper, conditional, asymptotic, read here only]"),
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, (mk, P) in PTR.items():
        if l.startswith(key):
            assert l.count(mk) == 1, key
            j = l.index(mk); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 7, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.65 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.69, C4.68, C4.67, C4.66 above C4.65", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr264/",\n                    "contrib-checks/pr266/",\n                    "contrib-checks/pr268/",\n', "")
rep(PP, '"C4.64", "C4.65", "Z12.9"', '"C4.64", "C4.65", "C4.66", "C4.67", "C4.68", "C4.69", "Z12.9"', log=False)
t = get(PP); a = t.index('    ("W3/C4-FW.md", "W3/C4-FW.md"),'); b = t.index("\n", a) + 1
COPY = ('    # C4.69 (the report, its two referee reports, its folder whole with refA/ and refB/; not BRIEF-C4A2*.md)\n'
        '    ("W3/C4-A2.md", "W3/C4-A2.md"), ("W3/C4-A2-REFEREE-A.md", "W3/C4-A2-REFEREE-A.md"), ("W3/C4-A2-REFEREE-B.md", "W3/C4-A2-REFEREE-B.md"), ("W3/c4a2", "W3/c4a2"),\n')
files[PP] = t[:b] + COPY + t[b:]
LOG.append({"file": PP, "line": t[:b].count("\n") + 1, "old": "", "new": COPY, "times": 1})

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check (merged, not recorded; assignments `contrib-checks/ASSIGNMENTS-2026-12-30a.md`)"); b = t.index("Existence at prime powers is", a)
assert "In work here: the three remaining events" in t[a:b]
files[OP] = t[:a] + "Under check: nothing. In work here: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. In work here: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 262 are checked and recorded;", "Pull requests\n  46 to 268 are checked and recorded;")
rep(OP, "three events of C4.44 §5 remain a sketch;", "three events of C4.44 §5 are written out in C4.69 (conditional on the sampler's estimate (3), not checked here);")
NB = bwrap("- **The charge inequality (7), the recurrence (8) and the delayed bound of C4.36 §§6.1 to 6.2, in Lean, for the indexed "
"family** (contributed by Lumen, pull request 264, statements audited twice here and compiled: `contrib-checks/pr264/`): with the "
"schedule parameter K between max(1, the coefficient of (6)) and log p/100, A_m ≤ ((n + 1)U + 1)·exp(m·c) at every depth up to s, "
"given a starting bound U through depth d; from log p of about 10^777 at n = 800, beyond any computation; proved in Lean, "
"contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/delayed-budget/`; "
"`EXPERIMENTS.md` C4.66).", 124) + bwrap(
"- **The exceptional mass and the sum of the depth steps of C4.36 §7, in Lean, for the indexed family** (contributed by Lumen, "
"pull request 266, statements audited twice here and compiled: `contrib-checks/pr266/`): the exceptional mass of C4.49 at most "
"A_j/exp(p^(1/4)/10), and the mass at depth s at least the mass at depth d minus 1/(4p) given A_i ≤ p·N_* through depth d: a "
"comparison of masses, with no lower bound on the starting mass; from log p of about 10^777 at n = 800, beyond any computation; "
"proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/exceptional-sum/`; "
"`EXPERIMENTS.md` C4.67).", 124) + bwrap(
"- **The starting potential through the first depth, in Lean, and two end statements** (contributed by Lumen, pull request 268, "
"statements audited twice here and compiled: `contrib-checks/pr268/`): A_i ≤ e²·N_* through depth d for the indexed family with "
"extras of small deficit (`Compatible`), and with C4.66 and C4.67 the mass at depth s at least the mass at depth ⌈p^(2/5)⌉ minus "
"1/(4p) under arithmetic hypotheses only (vacant extras): a comparison of masses, with no lower bound on the starting mass "
"(claim 269), from log p of about 10^777 at n = 800, beyond any computation; without the deficit condition the starting bound "
"fails (`obstruction`); proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/initial-potential/`; `EXPERIMENTS.md` C4.68).", 124)
rep(OP, "`EXPERIMENTS.md` C4.65).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.65).\n" + NB + "\n## 2. Open and unclaimed")
TA = wrap("**A. The conditional refutation of conjecture 4: raising its level** (conjecture 4, item 1). What exists on paper: the "
"full-window joint trial with random public data (C4.55) and with it C4.44 §9's reduction for the pinned join: conjecture 4 "
"as pinned would contradict the Orthogonal Vectors conjecture (randomized form), conditional on the chain C4.36 to C4.44 and "
"on C4.55, asymptotic (L ≥ 24 on C4.44 §9's schedule), read here only, by no person; the finite identities of its Theorem D "
"are in Lean under a bin hypothesis, with the per-value form of the trial statement (C4.58, C4.59), and its bin statement and "
"D6 are written out in full (C4.60), and the other three events of C4.44 §5 with explicit errors (C4.69, conditional on the "
"sampler's estimate (3), not checked here). What would raise it, highest value first: (A1) **the finite identities of "
"Theorem D of `W3/C4-FW.md`**: in Lean under `Bins` (contributed, C4.58, C4.59), nothing left of it as a formalisation item; "
"(A2) **the events of C4.44 §5 and the bound of D6**: the bin statement with its counting core in Lean and D6 as one written "
"statement with explicit o(b) (contributed, read twice here, C4.60); the other three events "
"written out with errors 10ε, ε, 3ε and a joint failure probability (here, read twice here, conditional on the sampler's "
"estimate (3), not checked here, C4.69); nothing left of it as a written item; claimable in Lean: the matched law, the "
"good-shift count for every lower choice, C4.69's Lemmas 2 and 4; claimable on paper: "
"an independent check of the sampler's estimate (3) for the line and prefix triple tests (C4.44 §3: written, read twice here), "
"on which C4.69 rests; (A3) the chain behind it: target B; (A4) "
"Proposition E proper (fixed public data, a guarantee for every vector, the suffix alphabet inside the about 0.24·b letters of "
"C4.43's background, a separated family): not needed for the conditional refutation, it would remove the averaging over public "
"data; (A5) effective thresholds (the schedule needs L ≥ 24; the bin statement alone needs p ≥ 10^30) and a reading by a "
"person. Conjecture 4 stays open; a conditional refutation on paper is not a refutation.", 124)
t = get(OP); a = t.index("**A. The conditional refutation of conjecture 4"); b = t.index("paper is not a refutation.\n", a) + len("paper is not a refutation.\n")
old_a = t[a:b].count("\n"); assert TA.count("\n") <= old_a + 2, (TA.count("\n"), old_a)
files[OP] = t[:a] + TA + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TA, "times": 1})
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42) and twenty steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56, C4.57, "
"C4.61 to C4.68), proved in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: (1) "
"and its passage through the weights (C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed "
"draws at adjacent depths with one mass step (C4.49), the reference-law inputs as finite counts (C4.50), the continued draw "
"with the comparison per lower root (C4.51), the centre move with (6) reduced to a signed term T (C4.52), bounded for the "
"indexed family (C4.65) with the parts of that bound (C4.53, C4.54, C4.56, C4.57, C4.61 to C4.64), and the steps after (6) "
"(C4.66 to C4.68). Left, in order: (1) the bound on T is in Lean, for the indexed family of C4.63, whose word tests have the "
"ordinary centre λ_j^n; (2) in Lean one step of (6) (C4.65), (7), (8) and the delayed bound (C4.66), the exceptional mass and "
"the sum of the depth steps of §7 (C4.67), the starting potential through the first depth and, with them, the end statements "
"\"the mass at depth s is at least the mass at depth ⌈p^(2/5)⌉ minus 1/(4p)\" (C4.68), all for the indexed family (in the end "
"statements with vacant extras), all needing the schedule parameter at least the coefficient (about 10^775 at n = 800, so log "
"p of about 10^777, beyond any computation); left of step (2): the lower bound on the starting mass of §2 (claimed, issue "
"269), without which the end statements are a comparison of masses and not \"ν_s1 ≥ 1 − o(1)\"; (3) the transfer estimate of "
"C4.37; then effective thresholds and a reading by a person. Every constant so far is exp(O(n)) (about 10^486 at n = 800 for "
"(5), about 10^771 for the drift, about 10^775 for the coefficient of (6)), and the threshold for (8) and what follows it is "
"log p of about 10^777. Conjecture 4 is decided by nothing here.", 124)
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
old_b = t[a:b].count("\n"); assert TB.count("\n") <= old_b + 3, (TB.count("\n"), old_b)
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"seventeen(\s+)steps of C4\.36's sections 3 to 7, C4\.45 to C4\.54, C4\.56, C4\.57, C4\.61 to C4\.65", r"twenty\1steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68", t); assert c == 2, c
n2, c2 = re.subn(r"seventeen steps of C4\.36's sections 3 to 7 \(C4\.45 to C4\.54, C4\.56, C4\.57, C4\.61 to C4\.65\)", r"twenty steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68)", n2); assert c2 == 1, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "seventeen steps ... (3 places)", "new": "twenty steps ... C4.61 to C4.68", "times": 3})
t = get(OP); assert "seventeen" not in t and "still a sketch" not in t and "remain a sketch" not in t and "In work here: the" not in t
for prn in ("pull request 264 (", "pull request 266 (", "pull request 268 ("): assert prn not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "seventeen steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65 (with one step of (6) at the schedule temperatures, for the indexed family, from thresholds beyond any computation),",
        "twenty steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68 (with (6), (7), (8) and the sum of §7 as a comparison of masses, with no lower bound on the starting mass, for the indexed family, from thresholds beyond any computation),")
rep(RM, "D6 as one written statement, conditional on cited estimates, C4.60)",
        "D6 as one written statement, conditional on cited estimates, C4.60; the other three events of C4.44 §5 are written out with explicit errors, conditional on the sampler's estimate (3), not checked here, C4.69)")
rep(RM, "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.65)", "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68)")
rep(RM, "its bin statement and D6 written out in full, conditional on cited estimates (C4.60),",
        "its bin statement and D6 written out in full, conditional on cited estimates (C4.60), the other three events of C4.44 §5 written out, conditional on the sampler's estimate (3), not checked here (C4.69),")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.66, C4.67, C4.68 recorded (pull requests 264, 266, 268, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): (7), (8), the delayed bound, the exceptional mass, the sum of §7 and the starting potential for the indexed family, the end statements a comparison of masses with no lower bound on the starting mass, from log p of about 10^777, beyond any computation; C4.69 recorded (ours: the three events of C4.44 §5 written out, read twice here, conditional on the sampler's estimate (3), not checked here; on paper; no Lean); nothing under check; issue 269 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-30: daily cycle 51"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 177):** C4.66 (pull request 264: (7), (8), the delayed bound), C4.67 (266: the exceptional mass and the sum of §7), C4.68 (268: the starting potential and the end statements, a comparison of masses with no lower bound on the starting mass), all for the indexed family from log p of about 10^777; C4.69 (ours: the three events of C4.44 §5, read twice here, conditional on the sampler's estimate (3), not checked here) recorded; pointers C4.36, C4.44, C4.49, C4.55, C4.60, C4.63, C4.65; OPEN (1(e) under check nothing, in work here nothing, 46 to 268, three contributed bullets, C4.60's bullet; targets A and B rewritten; \"seventeen steps\" now \"twenty steps (… C4.61 to C4.68)\" in three places), README four clauses; publish.py: pr264/266/268 exclusions removed, four COPY entries for C4.69; plan line 4: nothing under check, issue 269 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r177_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TA", TA.count("\n"), "TB", TB.count("\n"))
