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
raw = (R/"RECORDER-SCRATCH/r187_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## Z12.22 ") == 1 and "@DAY" not in ENT
import re as _re
def flat(s): return " ".join(s.split())
def frep(p, old, new, n=1):
    t = get(p); pat = _re.escape(old).replace("\\ ", r"\s+")
    ms = list(_re.finditer(pat, t)); assert len(ms) == n, (p, old[:80], len(ms))
    LOG.append({"file": p, "line": t[:ms[0].start()].count("\n") + 1, "old": ms[0].group(0), "new": new, "times": n})
    files[p] = _re.sub(pat, lambda m: new, t)
L22 = "a Lean theorem with two named hypotheses (audited), each proved on paper and refereed by AI referees; not a Lean proof of existence; no person has read the paper parts; no effective threshold"
S22 = "in Lean from two hypotheses that are proved on paper only (AI referees)"
L21 = "proved on paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean"
PTR = {
 "## Z12.21 ": (" (ours, on a route sketched", f"[{DAY}: used as hypothesis (H1) of Z12.22 ({S22}); its major arcs now refereed twice; third repair round, no statement changed]"),
 "## Z12.11 ": (" (ours; written; refereed once with every lemma", f"[{DAY}: refereed a second time, stands as stated; used as hypothesis (H2) of Z12.22 ({S22})]"),
 "## Z12.12 ": (" (ours; a census", f"[{DAY}: the conditional statement is now a Lean theorem with two named hypotheses, Z12.22 ({L22})]"),
 "## Z12.13 ": (" (ours; proved on paper; refereed once", f"[{DAY}: the conditional statement is now a Lean theorem with two named hypotheses, Z12.22 ({L22})]"),
 "## Z12.10 ": (" (ours; an assessment with proofs on paper", f"[{DAY}: the transfer-rate predicate is false at every b = 2ℓ at every rate, by a proposition on paper with brute-force checks at small bases, Z12.22; the exterior step is restated in Lean to take the weighted bound as a hypothesis]"),
 "## Z12.20 ": (" (ours, on contributed Lean;", f"[{DAY}: a first base family with a small whole component, b = 2ℓ, is reached conditionally, Z12.22 ({S22})]"),
 "## Z12.19 ": (" (ours, on contributed Lean;", f"[{DAY}: a first base family with a small whole component, b = 2ℓ, is reached conditionally, Z12.22 ({S22})]"),
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, (anc, P) in PTR.items():
        if l.startswith(key):
            assert l.count(anc) == 1, key
            j = l.index(anc); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 7, done
files[E] = "\n".join(lines)
# Z12.21 heading and body
rep(E, "the major arcs refereed once, the minor arcs and the assembly twice, each referee with", "the major arcs, the minor arcs and the assembly each refereed twice, each referee with")
rep(E, "the consumer's restatement in work, not refereed; NOTHING about", "the consumer's restatement compiled in Lean and audited, Z12.22; NOTHING about")
frep(E, "Proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean; read by no person;", "Proved on paper; refereed by AI referees (the major arcs, the minor arcs and the assembly each twice); not in Lean; read by no person;")
frep(E, "restatement with a budget parameter is NOT refereed or compiled (a first draft on paper is in work); so nothing here discharges the consumer's hypothesis.",
 f"restatement with a budget parameter is compiled in Lean and audited in Z12.22, whose theorem takes the field of this entry as its hypothesis (H1) (Z12.22: {L22}); this entry itself is not in Lean.")
frep(E, "**The major arcs (one referee):**", "**The major arcs (the first referee; the second in the last bullet):**")
t = get(E); a = t.index("## Z12.21 "); s = t.index("- **Slips.** The first author made one instantaneous", a)
NB = bwrap(f"- **{DAY}: the second referee of the major arcs** (`Z12/S2L-A1-REFEREE-2.md`, files `Z12/s2l-a1-ref2/`; 09:02–09:19 UTC; fresh, independent of the author and of the three earlier referees, whose reports it opened only after its own was written; its own derivations first and its own programs): Theorem 3 and Corollary 3A stand as stated at the parameters of Theorem 20′; Lemmas 1 to 4 and 9 to 13 proved; corrections in proofs only (C-L9a, C-L9b: Lemma 9(i)'s printed inequality in two cases; C-S4: two missing factors in Step 4; G3: an unnamed second term of Step 4 in Corollary 3A, bounded, total unchanged), and it does not accept the first referee's reading of Lemma 9's printed constants (a correction to a proof, not to a statement); toy tests of every inequality of the chain on actual boxes with θ ≠ 0, top digits and offsets. Third repair round 09:21–09:22 (two parentheses added as well; the coordinator read the diff and re-did the arithmetic; no statement and no condition changed). The level of this entry is now: {L21}. Used as hypothesis (H1) of Z12.22.")
files[E] = t[:s] + NB + t[s:]
LOG.append({"file": E, "line": t[:s].count("\n") + 1, "old": "", "new": NB, "times": 1})
t = get(E); i = t.index("## Z12.21 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.22 above Z12.21", "times": 1})
# publish.py
PP = "PUBLIC/publish.py"
rep(PP, '    ("Z12/s2l-a2-refB", "Z12/s2l-a2-refB"),\n', '    ("Z12/s2l-a2-refB", "Z12/s2l-a2-refB"),\n'
 '    # Z12.22 (the existence report and its referee, the second referees of Z12.11 and of the major arcs, the audit of the Lean increment, their folders; not the before-repairs copy, not BRIEF-*.md, not S2L-C1-CHAIN.md, not E2L-LEAN-LOG.md, not Z12/e2l)\n'
 + "".join(f'    ("Z12/{n}", "Z12/{n}"),\n' for n in ["S2L-E1-EXISTENCE.md", "s2l-e1", "S2L-E1-REFEREE.md", "s2l-e1-ref", "N8-REFEREE-2.md", "n8-ref2", "S2L-A1-REFEREE-2.md", "s2l-a1-ref2", "AUDIT-E2L.md", "audit-e2l"]))
rep(PP, 'EXCLUDE_PREFIXES = (\n', 'EXCLUDE_PREFIXES = (\n    # Z12.22: the before-repairs copy of the existence report is not published\n    "Z12/s2l-e1/S2L-E1-EXISTENCE.before-repairs",\n')
rep(PP, '"Z12.20", "Z12.21", "F12S.23"', '"Z12.20", "Z12.21", "Z12.22", "F12S.23"')
# OPEN
OP = "PUBLIC/OPEN.md"
frep(OP, "In work here: the passage from Z12.21 to existence at b = 2ℓ (the consumer's restatement and the exterior step, each written, with referees; second referees of Z12.11 and of the major arcs of Z12.21); nothing about existence there is recorded.", "In work here: nothing.")
frep(OP, "at b = 2ℓ the proof's sparse comparison for one common character is proved on paper at the budget its consumer needs (Z12.21; proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean; nothing about existence);",
 f"at b = 2ℓ (ℓ ≢ 3 mod 5) every large base has a nice number as {L22} (Z12.22), the hypotheses being Z12.21 ({L21}) and Z12.11 (proved on paper, refereed twice, not in Lean);")
frep(OP, "(b = 2ℓ first, unless K ≤ 2, which the statement neither asserts nor excludes; at b = 2ℓ the proof's sparse comparison for one common character is proved on paper at the consumer's budget, Z12.21, proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean, and nothing about existence there is proved),",
 f"(unless K ≤ 2, which the statement neither asserts nor excludes; at b = 2ℓ, ℓ ≢ 3 mod 5, reached conditionally: Z12.22, {L22}; still open there: the two hypotheses in Lean, and every other base with a small component),")
t = get(OP); a = t.index("3. **A nice number in every large base that is not a prime power"); b = t.index("\n4. **The middle digits**", a) + 1
old = t[a:b]; fl = flat(old)
k0 = fl.index("At b = 2ℓ (ℓ ≢ 3 mod 5) the same proof uses"); k1 = fl.index("At the Lean statement's own budget") if "At the Lean statement's own budget" in fl else None
k1 = fl.index("the Lean statement's own budget e^(−100b) the comparison stays out of reach")
k1 = fl.rindex("At", 0, k1)
A1 = ("At b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) every sufficiently large base has a nice number, with at least 11/25 of the main "
"term, as " + L22 + " (Z12.22): (H1) the sparse comparison for ONE common phased character off at most ρb positions at the budget "
"the restated consumer needs, proved on paper as Z12.21 (rate 2^(−κG), κ < 5/32; " + L21 + "; the passage to the Lean hypothesis "
"refereed once); (H2) the weighted low-to-high drift bound, Theorem N8 of Z12.11 (proved on paper, refereed twice, given "
"Proposition TV; not in Lean). The Lean part restates the consumer with a budget parameter and the exterior step with the drift "
"bound as hypothesis (the compiled transfer-rate predicate is false at every b = 2ℓ) and assembles them with the band and upper "
"sites; the proof's sparse comparison as the proof states it stays false there (Z12.13). Targets, in order: (a) **the two "
"hypotheses of Z12.22**: a reading by a person of Z12.21 (with the passage to the Lean hypothesis, Part 2 of "
"`Z12/S2L-E1-EXISTENCE.md`) or of Z12.11; or either in Lean (for Z12.21 that needs Theorem A of `DAN12/C10U/PROOF.md` at d = 2, 3 "
"first; for Z12.11 Proposition TV); either would raise the level of existence at b = 2ℓ. Not in work here; ask in an issue before "
"starting. ")
fl = fl[:k0] + A1 + fl[k1:]
ob = ("(b) **a machine check of the reduction**: done as far as the four hypotheses go (Z12.19): the generalised proof takes its family "
"as a parameter and the four places as the fields of one structure; at b = 2ℓ the band and the upper estimate now hold by machine (they "
"hold for every family), and the clearing and the exterior are the two that stop there;")
assert fl.count(ob) == 1
fl = fl.replace(ob, "(b) **a machine check of the reduction**: done (Z12.19, Z12.22): the generalised proof takes its family as a parameter and "
"the four places as the fields of one structure; at b = 2ℓ the band and the upper estimate hold by machine (they hold for every family), "
"and the clearing and the exterior are taken in Lean as the two hypotheses of Z12.22;")
s0 = fl.index("Open: (d2) **a whole component below the constant K**"); s1 = fl.index("(d3) **an effective threshold**", s0)
D2 = ("Open: (d2) **a whole component below the constant K**, the open case for existence at large admissible bases: at b = 2ℓ "
"(ℓ ≢ 3 mod 5) reached conditionally (Z12.22, " + S22 + "), so what is asked there is the two hypotheses in Lean; and every other "
"base with a whole component below K, every other b with v₂(b) = 1 first (unless K ≤ 2, which the statement neither asserts nor "
"excludes). In the proof's terms what is missing at those is the clearing (the bridge hypothesis at small η), the transfer (it uses "
"every component at least 2^1024) and, where no odd component q has b ≤ q^10, the low start, while the band and the upper estimate are free; ")
fl = fl[:s0] + D2 + fl[s1:]
e0 = "the statements and the audits are public, the sources are not."
assert fl.count(e0) == 1
fl = fl.replace(e0, e0[:-1] + "; (e) **the next family** (not examined here): which steps of Z12.21, of Z12.11 and of the start lemma use that b is "
"exactly 2ℓ? The second referee of Z12.11 found by mutants that its proof needs v₂(b) = 1 and a large odd prime factor at least 5 "
"(it fails at b = 12, 16, 20 and at ℓ = 3); 2ℓ with ℓ ≡ 3 mod 5 is excluded for a reason (b ≡ 1 mod 5).")
fl = fl.replace("3. **", "", 1)
T3 = "3. **" + wrap(fl, 124).replace("\n", "\n   ")[:-3]
files[OP] = t[:a] + T3 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": T3, "times": 1})
grow3 = T3.count("\n") - old.count("\n")
frep(OP, "(on paper existence at b = 2ℓ, ℓ ≢ 3 mod 5, would follow from the common-character form of the sparse comparison, Z12.13, with the consumer's lemmas restated; that form is proved on paper at the consumer's budget, Z12.21 (proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean), the restatement is in work and not refereed, and nothing about existence there is proved (",
 f"(at b = 2ℓ, ℓ ≢ 3 mod 5, every large base has a nice number as {L22}, Z12.22; its hypotheses are the common-character form of the sparse comparison, Z12.13, proved on paper at the consumer's budget, Z12.21 ({L21}), and the weighted transfer, Z12.11 (proved on paper, refereed twice, not in Lean) (")
frep(OP, "(a whole component below the constant, b = 2ℓ first, stays open)", "(a whole component below the constant stays open, except at b = 2ℓ, ℓ ≢ 3 mod 5, where Z12.22 reaches it " + S22 + ")")
t = get(OP)
for bad in ["the major arcs once", "in work and not refereed", "in work here since 2027-01-01", "the restatement is in work"]:
    assert bad not in flat(t), bad
n2 = _re.sub(r"Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
# DEAD-ENDS
DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); a = t.index("(5) the route through the package's rows: blocked"); b = t.index("high-value item 3).", a) + len("high-value item 3).")
old = t[a:b]; fl = flat(old); c0 = fl.index("Everything else on the path")
fl = fl[:c0] + ("Everything else on the path has a replacement on paper or needs none (Z12.12); the five routes above stay closed or blocked as "
"written. The proof was restated at the two places instead (Z12.22: " + L22 + "): the consumer with a budget parameter and the "
"common-character form of the comparison as a hypothesis, proved on paper by full-word major and minor arcs (Z12.21; " + L21 + "), and "
"the exterior step with the weighted transfer as a hypothesis, proved on paper (Z12.11, refereed twice; the compiled transfer-rate predicate "
"is false at every b = 2ℓ). The digit statement would reopen route (5) ([`OPEN.md`](OPEN.md), high-value item 3).")
TD = wrap(fl, 128).replace("\n", "\n  ")[:-2]; assert TD.endswith("\n"); TD = TD[:-1]
files[DE] = t[:a] + TD + t[b:]
LOG.append({"file": DE, "line": t[:a].count("\n") + 1, "old": old, "new": TD, "times": 1})
# RESULTS
RS = "PUBLIC/RESULTS.md"
frep(RS, "any base with a whole prime-power component below K, b = 2ℓ first (why the same proof stops there:", "any base with a whole prime-power component below K unconditionally, b = 2ℓ first (why the same proof stops there:")
frep(RS, "that statement proved on paper by another route at the budget the consumer needs, the consumer's restatement in work and not refereed, so nothing about existence there follows: `Z12/S2L-A2-MINOR.md`, Z12.21, proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean)",
 f"that statement proved on paper by another route at the budget the consumer needs and used as the first hypothesis of the conditional statement above: `Z12/S2L-A2-MINOR.md`, Z12.21, {L21})")
t = get(RS); k = t.index("\n- **Problem.** The outside Lean proof of Stoyell's conjecture 1")
IT = bwrap("- **At b = 2ℓ, conditionally (Z12.22).** There is a B such that every b = 2ℓ ≥ B (ℓ an odd prime, ℓ ≢ 3 mod 5) has a nice "
"number, and at least 11/25 of M(b) many, IF two named hypotheses hold: the common-character sparse comparison at the budget the "
"restated consumer needs (Z12.21, `Z12/S2L-A2-MINOR.md`) and the weighted low-to-high drift bound (Theorem N8, Z12.11, "
"`Z12/N8-LOW-TRANSFER.md`). Lean: `Niceness.Audit.Corollaries.every_large_base_F2`, `many_nice_F2`; " + L22 + " (audited once, by an "
"AI agent that took no part in the work: the two modules recompiled on the second family audit's build, the three standard axioms, "
"nanoda \"Checked 60058 declarations with no errors\"). Of the hypotheses: Z12.21 " + L21 + "; Z12.11 proved on paper, refereed twice, "
"not in Lean. The sources are not published. [`Z12/AUDIT-E2L.md`](Z12/AUDIT-E2L.md), "
"[`Z12/S2L-E1-EXISTENCE.md`](Z12/S2L-E1-EXISTENCE.md).", 124)
files[RS] = t[:k+1] + IT + t[k+1:]
LOG.append({"file": RS, "line": t[:k].count("\n") + 2, "old": "", "new": IT, "times": 1})
# README
RM = "PUBLIC/README.md"
frep(RM, "that form is proved on paper by another route at the budget the consumer needs, the consumer's restatement in work and not refereed, so nothing about existence there is proved: Z12.21, proved on paper; refereed by AI referees (the major arcs once, the minor arcs and the assembly twice); not in Lean)",
 f"that form is proved on paper by another route at the budget the consumer needs: Z12.21, {L21}; with it and the weighted transfer of Z12.11, every large b = 2ℓ (ℓ ≢ 3 mod 5) has a nice number as {L22}: Z12.22)")
# LEDGER, JOURNAL
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.22 recorded: at b = 2ℓ, ℓ ≢ 3 mod 5, every large base has a nice number (and 11/25 of the main term) as {L22}; the hypotheses are Z12.21 (its major arcs now refereed twice) and Z12.11 (refereed twice); existence beyond prime powers: at b = 2ℓ conditional on those two paper results, elsewhere below K open; in work here: nothing; conjecture 4 open, untouched).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2027-01-01: daily cycle 53"
i = t.index(hd); assert t.index("\n## ") + 1 == i; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 187):** Z12.22 recorded ({L22}; the hypotheses Z12.21 and Z12.11); Z12.21's level words now \"each refereed twice\", its restatement phrase made true, a dated bullet for the second referee of its major arcs; pointers Z12.10, Z12.11, Z12.12, Z12.13, Z12.19, Z12.20, Z12.21; OPEN (stamp; in work here nothing; item 3 rewritten with target (a) the two hypotheses and a new target (e), the next family; 3(d2) and two other sentences made true), DEAD-ENDS, RESULTS (one item, the not-claimed clause), README (the bullet beyond the family); publish.py: the Z12.22 files, the before-repairs exclusion, the ID; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r187_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "item3 growth", grow3)
