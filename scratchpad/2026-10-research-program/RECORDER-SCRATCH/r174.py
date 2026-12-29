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
raw = (R/"RECORDER-SCRATCH/r174_entries.txt").read_text().replace("@DAY@", DAY)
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
 "## C4.58 ": (CL, f"[{DAY}: the gap of form of its point (i) is closed: the per-value form of the trial statement is proved in Lean, under the bin hypothesis (C4.59)]"),
 "## C4.55 ": (" (ours; written; read by three referees here", f"[{DAY}: the per-value form of its suffix trial statement is in Lean under the bin hypothesis (C4.59); the bin statement behind Input S is written out in full with its counting core in Lean, and D6 is written as one statement with explicit o(b) terms, conditional on the cited estimates (C4.60); the statement and its level are unchanged]"),
 "## C4.44 ": (CL, f"[{DAY}: the bins bullet of its §5 is written out in full, with the exact law under a match and a tail bound whose counting core is in Lean; it needs the single-bin accuracy .001, which (3) supplies for p ≥ 10^30; the other three bullets of §5 remain a sketch (C4.60)]"),
 "## C4.43 ": (CL, f"[{DAY}: the grid inequality N ≥ b^(0.7606·s) at the modulus p^(2s)·Q^(2δ) is in Lean for Q ≥ p^23 and s ≥ 700 at the least split (C4.60); the transfer at that modulus stays cited]"),
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, (mk, P) in PTR.items():
        if l.startswith(key):
            assert l.count(mk) == 1, key
            j = l.index(mk); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.58 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.60, C4.59 above C4.58", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '"contrib-checks/pr250/", "contrib-checks/pr252/", "contrib-checks/pr254/", "contrib-checks/compile-2026-12-29h/",\n', '"contrib-checks/pr250/",\n')
rep(PP, '"C4.57", "C4.58", "Z12.9"', '"C4.57", "C4.58", "C4.59", "C4.60", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index(", pull request 252 (`contrib/lumen/every-suffix/`"); b = t.index("; assignments `contrib-checks/ASSIGNMENTS-2026-12-29h.md`", a)
assert t[a:b].count("pull request 254") == 1
files[OP] = t[:a] + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "", "times": 1})
rep(OP, "Pull requests\n  46 to 248 are checked and recorded;", "Pull requests\n  46 to 248, 252 and 254 are checked and recorded;")
rep(OP, "the per-value form of the trial statement is not a stated theorem; proved in Lean,", "the per-value form of the trial statement is in Lean too (C4.59); proved in Lean,")
NB = bwrap("- **The per-value form of the trial statement of C4.58 in Lean, under the bin hypothesis** (contributed by Lumen, pull request 252, "
"statements audited twice here against our report and compiled: `contrib-checks/pr252/`): under `Bins`, for every suffix value e "
"below p^(3s−3δ) in the class of a whose lowest s − 3δ window digits at h₀ lie in A, exactly one u < b − 1 with the pass of C4.58 "
"for every shift of the class; the converse for L > 0 and the count L^(s−3δ); proved in Lean, contributed, compiled here "
"unmodified; C4.55 stays on paper, conditional, asymptotic, read here only, and conjecture 4 is decided by nothing here "
"(`contrib/lumen/every-suffix/`; `EXPERIMENTS.md` C4.59).", 124) + bwrap(
"- **The bin statement of C4.44 §5 written out in full, and D6 of C4.55 as one written statement** (contributed by Lumen, pull "
"request 254, the sixteen theorems audited twice here and compiled, the written part read twice here: `contrib-checks/pr254/`): "
"under a match the letters of T ∖ E form a uniform subset of the exterior, and on a good root whose single-bin tests are accurate "
"to .001 every bin modulo Q holds between .03p and .056p of them except with probability at most 2Q·(199/200)^⌊p/1000⌋, with the "
"counting core in Lean; in Lean also the grid inequality N ≥ b^(0.7606·s) for Q ≥ p^23, an averaging inequality and the full "
"pinned output equivalence; the joint bound of D6 as one written statement with explicit o(b) terms, conditional on the cited "
"estimates of C4.43 and C4.44, asymptotic; the other three events of C4.44 §5 remain a sketch; C4.55 stays on paper, "
"conditional, asymptotic, read here only, and conjecture 4 is decided by nothing here (`contrib/lumen/matched-bins/`; "
"`EXPERIMENTS.md` C4.60).", 124)
rep(OP, "`EXPERIMENTS.md` C4.58).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.58).\n" + NB + "\n## 2. Open and unclaimed")
TA = wrap("**A. The conditional refutation of conjecture 4: raising its level** (conjecture 4, item 1). What exists on paper: the "
"full-window joint trial with random public data (C4.55) and with it C4.44 §9's reduction for the pinned join: conjecture "
"4 as pinned would contradict the Orthogonal Vectors conjecture (randomized form), conditional on the chain C4.36 to "
"C4.44 and on C4.55, asymptotic (L ≥ 24 on C4.44 §9's schedule), read here only, by no person; the finite identities of its "
"Theorem D are in Lean under a bin hypothesis, with the per-value form of the trial statement (C4.58, C4.59), and its bin "
"statement and D6 are written out in full (C4.60). What would raise it, highest value first: (A1) **the finite identities of "
"Theorem D of `W3/C4-FW.md`**: in Lean under `Bins` (Lemma W, D1 to D5, the two counts and the per-value form; contributed, "
"C4.58, C4.59), nothing left of it as a formalisation item; (A2) **the bin statement of C4.44 §5 and the joint bound of D6**: "
"the bin statement written out in full with its counting core in Lean, and the joint bound of D6 as one written statement with "
"explicit o(b) (contributed, the written part read twice here, C4.60); left of it, claimable: the other three events of C4.44 §5 "
"(line fractions for the four type pairs, remaining-type counts, prefix triple tests), still a sketch; the matched law and the "
"count of good shifts for every lower choice as Lean statements; (A3) the chain behind it: target B; (A4) "
"Proposition E proper (fixed public data, a guarantee for every vector, the suffix alphabet inside the about 0.24·b letters "
"of C4.43's background, a separated family): not needed for the conditional refutation, it would remove the averaging over "
"public data; (A5) effective thresholds (the schedule needs L ≥ 24; the bin statement alone needs p ≥ 10^30) and a reading by a "
"person. Conjecture 4 stays open; a conditional refutation on paper is not a refutation.", 124)
t = get(OP); a = t.index("**A. The conditional refutation of conjecture 4"); b = t.index("paper is not a refutation.\n", a) + len("paper is not a refutation.\n")
old_n = t[a:b].count("\n"); assert TA.count("\n") <= old_n + 2, (TA.count("\n"), old_n)
files[OP] = t[:a] + TA + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TA, "times": 1})
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
assert "pull request 252 (" not in get(OP) and "pull request 254 (" not in get(OP)

RM = "PUBLIC/README.md"
rep(RM, "conditional; its finite identities are in Lean under a bin hypothesis, C4.58)",
        "conditional; its finite identities are in Lean under a bin hypothesis with the per-value form of the trial statement, C4.58, C4.59; its bin statement is written out in full with its counting core in Lean and D6 as one written statement, conditional on cited estimates, C4.60)")
rep(RM, "the finite identities of C4.55's Theorem D in Lean under a bin hypothesis (C4.58) and",
        "the finite identities of C4.55's Theorem D in Lean under a bin hypothesis (C4.58, C4.59), its bin statement and D6 written out in full, conditional on cited estimates (C4.60), and")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.59 and C4.60 recorded (pull requests 252 and 254, Lumen): the per-value form of the trial statement in Lean under the bin hypothesis (proved in Lean, contributed, compiled here unmodified, statements audited twice), and the bin statement of C4.44 §5 written in full with its counting core in Lean and D6 as one written statement (the sixteen theorems in Lean, audited twice; the written part read twice here; (1) conditional on cited estimates, asymptotic); C4.55 stays on paper, conditional, asymptotic, read here only; pull request 250 merged, under check, not recorded; issue 255 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 174):** C4.59 (pull request 252: the per-value form of the trial statement in Lean under the bin hypothesis) and C4.60 (pull request 254: the bin statement of C4.44 §5 written in full with its counting core in Lean, D6 as one written statement, conditional) recorded; pointers C4.43, C4.44, C4.55, C4.58; OPEN (1(e): under check pull request 250 alone, 46 to 248, 252 and 254, two contributed bullets, the C4.58 bullet's per-value clause; target A: A1 closed, A2 in part, A5 with p ≥ 10^30), README two clauses; pr252/pr254/compile-2026-12-29h exclusion removed, pr250 kept; plan line 4: pull request 250 under check, issue 255 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r174_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TA", TA.count("\n"))
