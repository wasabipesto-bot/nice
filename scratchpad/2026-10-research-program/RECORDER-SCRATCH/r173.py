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
# entries
raw = (R/"RECORDER-SCRATCH/r173_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"):
        out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.5") == 2 and "@DAY" not in ENT
PTR = {
 "## C4.36 ": (" (contributed by Lumen;", f"[{DAY}: (5) of its §5.1 is proved in Lean for each slot under `Balanced`, `WordTests` and `Windows` as hypotheses, with a constant of about 10^486 at n = 800 (C4.57)]"),
 "## C4.44 ": (" (contributed by Lumen;", f"[{DAY}: the single-hit estimate its §3.2 uses is in Lean in the same form, under the same hypotheses (C4.57)]"),
 "## C4.54 ": (" (contributed by Lumen;", f"[{DAY}: its `transfer` at t = 2(n + 1) is the density step of C4.57]"),
 "## C4.56 ": (" (contributed by Lumen;", f"[{DAY}: the identification of its `event` and its count H with the legal path event and the proposal mass on legal endpoints is proved in Lean (`identify`, `proposal`, C4.57)]"),
 "## C4.55 ": (" (ours; written; read by three referees here", f"[{DAY}: the finite part of its Theorem D (Lemma W, D1 to D5 and the two counts under a bin hypothesis) is proved in Lean (C4.58); the seed concentration, the prefix trial, D6 and the reduction are not; one wording slip in D5 is noted in the report; the statement and its level are unchanged]"),
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, (mk, P) in PTR.items():
        if l.startswith(key):
            assert l.count(mk) == 1, key
            j = l.index(mk); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 5, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.56 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.58, C4.57 above C4.56", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr246/", "contrib-checks/pr248/", "contrib-checks/compile-2026-12-29g/",\n', "")
rep(PP, '"C4.55", "C4.56", "Z12.9"', '"C4.55", "C4.56", "C4.57", "C4.58", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check (merged, not recorded): pull request 246"); b = t.index("In work here:", a)
assert "ASSIGNMENTS-2026-12-29g.md`. " in t[a:b]
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 244 are checked and recorded;", "Pull requests\n  46 to 248 are checked and recorded;")
NB = bwrap("- **The estimate (5) of C4.36 §5.1 in Lean for either last slot, under hypotheses** (contributed by Lumen, pull request 246, "
"statements audited twice here and compiled: `contrib-checks/pr246/`): under the continued square-first draw from any legal history, "
"|b·u·P − 1| ≤ K_n(D + 1/p) for the hit of the chosen slot with earlier avoidance, under `Balanced`, `WordTests` and `Windows` as "
"hypotheses that Lean does not derive, with K_n = exp(O(n)), about 10^486 at n = 800; with it the identification of the legal path "
"event and of the proposal mass with the full-word count of C4.56; proved in Lean, contributed, compiled here unmodified; conjecture 4 "
"is decided by nothing here (`contrib/lumen/avoidance-law/`; `EXPERIMENTS.md` C4.57).", 124) + bwrap(
"- **The finite part of Theorem D of C4.55 in Lean, under a bin hypothesis** (contributed by Lumen, pull request 248, statements "
"audited twice here against our report and compiled: `contrib-checks/pr248/`): Lemma W, D1 and D2 (the window of the pinned join as a "
"readout, both low words), the exact one-bin sweeps of D3 and D4, the parameter and size statements of D5, and the two counts under "
"`Bins` (at least L^m suffix values, each with at least L^(3δ) of the exactly p^(3δ) shifts of a fibre passing); the per-value form of "
"the trial statement is not a stated theorem; proved in Lean, contributed, compiled here unmodified; C4.55 stays on paper, conditional, "
"asymptotic, read here only, and conjecture 4 is decided by nothing here (`contrib/lumen/deep-window/`; `EXPERIMENTS.md` C4.58).", 124)
rep(OP, "`EXPERIMENTS.md` C4.56).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.56).\n" + NB + "\n## 2. Open and unclaimed")
TA = wrap("**A. The conditional refutation of conjecture 4: raising its level** (conjecture 4, item 1). What exists on paper: the "
"full-window joint trial with random public data (C4.55) and with it C4.44 §9's reduction for the pinned join: conjecture "
"4 as pinned would contradict the Orthogonal Vectors conjecture (randomized form), conditional on the chain C4.36 to "
"C4.44 and on C4.55, asymptotic (L ≥ 24 on C4.44 §9's schedule), read here only, by no person; the finite identities of its "
"Theorem D are in Lean under a bin hypothesis (C4.58). What would raise it, highest value first: (A1) **the finite identities of "
"Theorem D of `W3/C4-FW.md`**: in Lean under the bin hypothesis `Bins` (Lemma W, D1 to D5 and the two counts; contributed, C4.58); "
"left of it, claimable: the per-value form of the trial statement (for every suffix value below p^(3s−3δ) with e ≡ a and zone-L "
"digits in A, one u with the pass for every shift of the class), which follows from the stated lemmas and is not a stated "
"theorem; (A2) **the per-bin concentration of "
"C4.44 §5 written out in full** (used at all s positions; a sketch in its notes) and the joint bound of D6 as one written "
"statement with explicit o(b); (A3) the chain behind it: target B; (A4) Proposition E proper (fixed public data, a "
"guarantee for every vector, the suffix alphabet inside the about 0.24·b letters of C4.43's background, a separated "
"family): not needed for the conditional refutation, it would remove the averaging over public data; (A5) effective "
"thresholds (the schedule needs L ≥ 24) and a reading by a person. Conjecture 4 stays open; a conditional refutation on "
"paper is not a refutation.", 124)
assert TA.count("\n") <= 15, TA.count("\n")
t = get(OP); a = t.index("**A. The conditional refutation of conjecture 4"); b = t.index("paper is not a refutation.\n", a) + len("paper is not a refutation.\n")
assert t[a:b].count("\n") == 14, t[a:b].count("\n")
files[OP] = t[:a] + TA + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TA, "times": 1})
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42) and twelve steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56 and C4.57), proved "
"in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: (1) and its passage through "
"the weights (C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed draws at adjacent depths "
"with one mass step, E_j left open (C4.49), the reference-law inputs as finite counts (C4.50), the continued draw with the "
"comparison per lower root (C4.51), the centre move with (6) reduced to a signed term T, which is not bounded (C4.52), and "
"four parts of the bound on T listed in step (1), the twelfth (5) of §5.1 under `Balanced`, `WordTests` and `Windows` as hypotheses (C4.57). "
"Left, in order: (1) the bound on T: in Lean the coarse hits (C4.53), the density (C4.54), the reference count (C4.56) and (5) for "
"each slot with the identification (C4.57); claimed §5.2, the tuple loss of the last pair (issue 249); then: `Balanced` and the two "
"word tests derived from an indexed test family, the Taylor step, the bound on T itself under λ_j ≥ 3/4 and with every "
"ordinary-centred test's deadlines beyond the step; every constant so far is exp(O(n)) (about 10^486 at n = 800 for (5)); (2) (6) to "
"(8) and §6.2 with explicit constants, which bound E_j, then the sum of the depth steps of §7 with the starting mass of §2; (3) "
"the transfer estimate of C4.37; then effective thresholds and a reading by a person. Conjecture 4 is decided by nothing here.", 124)
assert TB.count("\n") <= 14, TB.count("\n")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"eleven(\s+)steps of C4\.36's sections 3 to 7, C4\.45 to C4\.54 and C4\.56", r"twelve\1steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56 and C4.57", t); assert c == 2, c
n2, c2 = re.subn(r"eleven steps of C4\.36's sections 3 to 7 \(C4\.45 to C4\.54 and C4\.56\)", r"twelve steps of C4.36's sections 3 to 7 (C4.45 to C4.54, C4.56 and C4.57)", n2); assert c2 == 1, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "eleven steps ... C4.45 to C4.54 and C4.56 (3 places)", "new": "twelve steps ... C4.45 to C4.54, C4.56 and C4.57", "times": 3})
t = get(OP); assert "eleven steps" not in t and "eleven\n" not in t.replace("eleven classes", "")
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "eleven steps of C4.36's sections 3 to 7, C4.45 to C4.54 and C4.56, which decide nothing about conjecture 4;",
        "twelve steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56 and C4.57, which decide nothing about conjecture 4;")
rep(RM, "for one fixed pair (C4.55, ours, read three times here, conditional), and with C4.44 §9",
        "for one fixed pair (C4.55, ours, read three times here, conditional; its finite identities are in Lean under a bin hypothesis, C4.58), and with C4.44 §9")
rep(RM, "with parts of C4.36 in Lean (C4.45 to C4.54 and C4.56) and thresholds beyond any computation; what would change its standing is Lean for its finite parts,",
        "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56 and C4.57), the finite identities of C4.55's Theorem D in Lean under a bin hypothesis (C4.58) and thresholds beyond any computation; what would change its standing is its remaining parts written out and in Lean,")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.57 and C4.58 recorded (pull requests 246 and 248, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): (5) of C4.36 §5.1 under `Balanced`, `WordTests` and `Windows` as hypotheses, and the finite part of Theorem D of C4.55 under a bin hypothesis (C4.55 stays on paper, conditional, asymptotic, read here only); nothing under check; issue 249 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 173):** C4.57 (pull request 246: (5) of C4.36 §5.1 in Lean under hypotheses) and C4.58 (pull request 248: the finite part of Theorem D of C4.55 in Lean under a bin hypothesis) recorded; pointers C4.36, C4.44, C4.54, C4.55, C4.56; OPEN (1(e): under check nothing, 46 to 248, two contributed bullets; target A item A1 as delivered with the per-value form left; target B rewritten; \"eleven steps\" now \"twelve steps (C4.45 to C4.54, C4.56 and C4.57)\" in three places), README three clauses; pr246/pr248/compile-2026-12-29g exclusion removed; plan line 4: nothing under check, issue 249 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r173_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TA", TA.count("\n"), "TB", TB.count("\n"))
