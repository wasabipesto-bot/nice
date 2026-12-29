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
# ---- pointers
PTR = [
 ("## C4.52 ", f"[{DAY}: two parts of the bound on T are proved in Lean (C4.53, C4.54); T is still not bounded]"),
 ("## C4.51 ", f"[{DAY}: the upper density against C4.50's words that check A of pull request 236 had noted as missing is proved in Lean (C4.53, `compare_blocks`)]"),
 ("## C4.44 ", f"[{DAY}: the coarse sentences of its §3.2 (density as an upper bound, single and double hit) and the density with both bounds under a per-bin hypothesis are proved in Lean (C4.53, C4.54)]"
               f" [{DAY}: its window restriction is removed on paper (C4.55: all s positions for one fixed pair with random public data on a deeper suffix family, read three times here, conditional); with it its §9's reduction applies to the pinned join; conjecture 4 stays open]"
               f" [{DAY}: its own transfer in §7 holds on §9's schedule from L ≥ 9, not at L = 8 (log_p Q ≈ 7 against 7.354; the third reader of C4.55; eventual, harmless)]"),
 ("## C4.43 ", f"[{DAY}: its use at the prefix modulus p^(2s)·Q^(2δ) was read twice (C4.55): the modulus enters only through N and the offset, and the transfer needs log_p Q ≥ 22.063 there]"),
 ("## C4.41 ", f"[{DAY}: on its family no window position can be set in step with the low words and shift-shallow schemes pass with probability at most .4^(s−k) (C4.55, Proposition H of the report); the full window is reached by leaving the family (C4.55)]"),
 ("## C4.36 ", f"[{DAY}: the coarse sentences of its §5.1 (the density 3^(2n) as an upper bound, the single hit, the double hit) are proved in Lean (C4.53), and the density with both bounds and \"no cap can intervene\" under a per-bin hypothesis (C4.54); (5), (4) and the bound on T are not]"),
]
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR:
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
    if l.startswith("## C4.5 "):
        j = l.index(" (ours; written; four reports"); lines[k] = l[:j] + " " + f"[{DAY}: Theorem I's conclusion is reached on paper without Proposition E, through C4.44 §9 at full window width (C4.55; conditional, random public data, read here only); Proposition E itself stays open; conjecture 4 stays open]" + l[j:]; done += 1
assert done == 7, done
files[E] = "\n".join(lines)
ENT = (R/"RECORDER-SCRATCH/r171_entries.txt").read_text().replace("@DAY@", DAY)
t = get(E); i = t.index("## C4.52 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.55, C4.54, C4.53 above C4.52", "times": 1})

# ---- publish.py
PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr240/", "contrib-checks/compile-2026-12-29d/",\n                    "contrib-checks/pr242/", "contrib-checks/compile-2026-12-29e/",\n', "")
AP = '    ("W3/C4-AP.md", "W3/C4-AP.md"), ("W3/C4-AP-REFEREE.md", "W3/C4-AP-REFEREE.md"), ("W3/c4ap", "W3/c4ap"), ("W3/c4ap-ref", "W3/c4ap-ref"),\n'
rep(PP, AP, AP + '    # C4.55\n    ("W3/C4-FW.md", "W3/C4-FW.md"), ("W3/C4-FW-REFEREE-A.md", "W3/C4-FW-REFEREE-A.md"), ("W3/C4-FW-REFEREE-B.md", "W3/C4-FW-REFEREE-B.md"), ("W3/C4-FW-REFEREE-C.md", "W3/C4-FW-REFEREE-C.md"), ("W3/c4fw", "W3/c4fw"),\n')
rep(PP, '"C4.51", "C4.52", "Z12.9"', '"C4.51", "C4.52", "C4.53", "C4.54", "C4.55", "Z12.9"', log=False)

# ---- OPEN
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check, all three parts of step (1): "); b = t.index("Existence at prime powers is", a)
seg = t[a:b]; c0 = seg.index("pull request 244 ("); c1 = seg.index("; nothing about any of them")
new = "Under check: " + seg[c0:c1] + "; nothing about it is recorded before both reports on it are in. In work here: nothing; a claim on target A is welcome. "
files[OP] = t[:a] + new + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": seg, "new": new, "times": 1})
rep(OP, "Pull requests\n  46 to 238 are checked and recorded;", "Pull requests\n  46 to 242 are checked and recorded;")
G1 = ("- **(g) Conjecture 4: a conditional route on paper (ours).** On a deeper suffix family a joint trial with random public\n"
"  data puts all s window positions of the pinned join in the allowed alphabet for one fixed pair at cost 2^(−o(b)) (Theorem\n"
"  D of `W3/C4-FW.md`); with it the reduction of C4.44 §9 applies to the pinned join, so conjecture 4 as pinned would\n"
"  contradict the randomized Orthogonal Vectors conjecture. Ours, written, read three times here and by no person;\n"
"  conditional on C4.43 and C4.44 and on the chain C4.36 to C4.44 behind them; asymptotic; not Proposition E. Conjecture 4\n"
"  stays open and is decided by nothing here (`EXPERIMENTS.md` C4.55; target A in section 2).\n")
rep(OP, "  down to 10¹⁴. Theorem S itself: `PUSH24/XII15/` (C12.42).\n\n### Contributed results", "  down to 10¹⁴. Theorem S itself: `PUSH24/XII15/` (C12.42).\n" + G1 + "\n### Contributed results")
NB = ("- **Coarse bounds on the hits of the last pair in Lean** (contributed by Lumen, pull request 240, statements audited twice\n"
"  here and compiled: `contrib-checks/pr240/`): the continued draw as a rate-weighted proposal average, its domination by 9^l\n"
"  times two independent ordinary words, a single hit at most 2·9^(n+1)/b and a double hit at most 4·9^(n+1)/b²; one-sided\n"
"  bounds only; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here\n"
"  (`contrib/lumen/final-hits/`; `EXPERIMENTS.md` C4.53).\n"
"- **The density of the continued draw with both bounds in Lean, under a bin hypothesis** (contributed by Lumen, pull\n"
"  request 242, statements audited twice here and compiled: `contrib-checks/pr242/`): given a bound on the spare fraction of\n"
"  every bin (`Balanced`, a hypothesis), no cap can intervene and the draw is within a relative error 4((3/2)^t − 1)(D + t/p)\n"
"  of the proposal on legal endpoints; the constant is exp(O(n)); proved in Lean, contributed, compiled here unmodified;\n"
"  conjecture 4 is decided by nothing here (`contrib/lumen/fine-density/`; `EXPERIMENTS.md` C4.54).\n")
rep(OP, "`EXPERIMENTS.md` C4.52).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.52).\n" + NB + "\n## 2. Open and unclaimed")
rep(OP, "### High-value targets (2026-12-28; a judgement, highest first)", f"### High-value targets ({DAY}; a judgement, highest first)")
TA = wrap("**A. The conditional refutation of conjecture 4: raising its level** (conjecture 4, item 1). What exists on paper: the "
"full-window joint trial with random public data (C4.55) and with it C4.44 §9's reduction for the pinned join: conjecture 4 as "
"pinned would contradict the Orthogonal Vectors conjecture (randomized form), conditional on the chain C4.36 to C4.44 and on "
"C4.55, asymptotic (L ≥ 24 on C4.44 §9's schedule), read here only, by no person. What would raise it, highest value first: "
"(A1) **in Lean, the finite identities of Theorem D of `W3/C4-FW.md`**: Lemma W (the window as ⌊Q^(s−3δ)·ζ³/p^(2s)⌋ mod b^s, "
"independent of t), the low-word substitution (D2), the in-step sweep of one bin by one base-p digit of η (D3), the sweep of "
"the top 3δ positions by the shift's digits (D4) and the parameter inequalities (D5): exact finite statements of the kind of "
"C4.39 and of `cube-lifts`, claimable; (A2) **the per-bin concentration of C4.44 §5 written out in full** (used at all s "
"positions; a sketch in its notes) and the joint bound of D6 as one written statement with explicit o(b); (A3) the chain "
"behind it: target B; (A4) Proposition E proper (fixed public data, a guarantee for every vector, the suffix alphabet inside "
"the about 0.24·b letters of C4.43's background, a separated family): not needed for the conditional refutation, it would "
"remove the averaging over public data; (A5) effective thresholds (the schedule needs L ≥ 24) and a reading by a person. "
"Conjecture 4 stays open; a conditional refutation on paper is not a refutation.")
assert TA.count("\n") <= 16, TA.count("\n")
t = get(OP); a = t.index("**A. The constructive half of Proposition E: the full window**"); b = t.index("CONDITIONAL refutation, nothing more.\n", a) + len("CONDITIONAL refutation, nothing more.\n")
files[OP] = t[:a] + TA + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TA, "times": 1})
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42) and ten steps of C4.36's sections 3 to 7, proved in Lean, contributed, "
"compiled here unmodified, statements audited twice against the recorded text: (1) and its passage through the weights "
"(C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed draws at adjacent depths with one "
"mass step, E_j left open (C4.49), the reference-law inputs as finite counts (C4.50), the continued "
"draw with the comparison per lower root (C4.51), the centre move with (6) reduced to a signed term T, which is not bounded "
"(C4.52), the coarse bounds on the hits of the last pair (C4.53) and the density with both bounds under a bin hypothesis "
"(C4.54). Left, in order: (1) the bound on T: in Lean the coarse hits (C4.53) and the two-sided density relative to the "
"proposal on legal endpoints under `Balanced` (C4.54); under check the reference count with a final hit (pull request 244); "
"claimed the assembly of (5) (issue 245); then: the proposal on legal endpoints identified with the two reference "
"words, `Balanced` derived from an indexed test family, §5.2, the Taylor step, the bound on T itself under λ_j ≥ 3/4 and with "
"every ordinary-centred test's deadlines beyond the step; every constant so far is exp(O(n)) (about 10^282 at n = 800); (2) "
"(6) to (8) and §6.2 with explicit constants, which bound E_j, then the sum of the depth steps of §7 with the starting mass of "
"§2; (3) the transfer estimate of C4.37; then effective thresholds and a reading by a person. Conjecture 4 is decided by "
"nothing here.", 124)
assert TB.count("\n") <= 14, TB.count("\n")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("decided by nothing here.\n", a) + len("decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); a = t.index("which needs a sampler as well (Proposition E of C4.5)"); b = t.index(" Results about methods in a model do not count.", a)
I1 = ("which needs a sampler as well (Proposition E of C4.5) or a joint\n"
"   trial for one fixed pair: the prefix half is on paper with fixed public data on a separated family (C4.43); the full\n"
"   window is reached on paper with random public data for one fixed pair on a deeper suffix family (C4.55, ours, read three\n"
"   times here, conditional, asymptotic), and with it the reduction of C4.44 §9 applies to the pinned join: conjecture 4 as\n"
"   pinned would contradict the randomized Orthogonal Vectors conjecture, on paper, read by no person (target A above).\n"
"   Proposition E is no longer the only route; conjecture 4 stays open.")
files[OP] = t[:a] + I1 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": I1, "times": 1})
rep(OP, "uncovered); no reduction from Orthogonal Vectors was found, the window clause is where it fails, and replication reaches only\n    a bounded dimension. *Open:*",
        "uncovered); no reduction from Orthogonal Vectors was found there, the window clause is where it fails, and replication reaches only\n    a bounded dimension (one is on paper through C4.44 §9 at full window width: C4.55, ours, conditional, read here only;\n    conjecture 4 stays open). *Open:*")
t = get(OP); a = t.index("Orthogonal Vectors conjecture (Theorem I); of its samplers"); b = t.index("Proposition E is ruled out on separated families", a)
G2 = ("Orthogonal Vectors conjecture (Theorem I); of its samplers, PRE is on paper with fixed public data on family G (C4.43,\n"
"    contributed, conditional); with random public data the full window is reached on paper for one fixed pair on a deeper\n"
"    suffix family (C4.55, ours, read three times here, conditional), and with it C4.44 §9's reduction applies to the pinned\n"
"    join, so Theorem I's conclusion is reached on paper without Proposition E (conjecture 4 stays open); ")
files[OP] = t[:a] + G2 + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": G2, "times": 1})
t = get(OP); n2, c = re.subn(r"eight(\s+)steps of C4\.36's sections 3 to 7(, | \()C4\.45 to C4\.52", r"ten\1steps of C4.36's sections 3 to 7\2C4.45 to C4.54", t); assert c == 3, c; files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "eight steps ... C4.45 to C4.52 (3 places)", "new": "ten steps ... C4.45 to C4.54", "times": 3})
t = get(OP); assert "C4.45 to C4.52" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

# ---- README
RM = "PUBLIC/README.md"
rep(RM, "| 4 | end-passing pairs listed in M^(2−δ) + Z operations | open; its claimed payoff does not follow |",
        "| 4 | end-passing pairs listed in M^(2−δ) + Z operations | open; its claimed payoff does not follow; on paper it fails under the Orthogonal Vectors conjecture (C4.55: conditional, read here only) |")
rep(RM, "eight steps of C4.36's sections 3 to 7, C4.45 to C4.52, which decide nothing about conjecture 4;",
        "ten steps of C4.36's sections 3 to 7, C4.45 to C4.54, which decide nothing about conjecture 4;")
rep(RM, "Of the samplers of Proposition E, the prefix half is on paper with fixed public data on a separated family (C4.43, contributed, read twice, conditional) and the suffix half only with random public data and o(b) window positions (C4.44, same level); the full window is open, and (Q) by itself contradicts nothing (C4.22).",
        "The prefix half of a sampler is on paper with fixed public data on a separated family (C4.43, contributed, read twice, conditional); on the suffix half the full window is reached on paper with random public data for one fixed pair (C4.55, ours, read three times here, conditional), and with C4.44 §9 the pinned statement would contradict the Orthogonal Vectors conjecture (on paper, asymptotic, read by no person); (Q) by itself contradicts nothing (C4.22).")
rep(RM, "Vectors conjecture); its hypothesis is ruled out on separated families under two modelling assumptions [J]. The size bound holds",
        "Vectors conjecture); its hypothesis is ruled out on separated families under two modelling assumptions [J]; Theorem I's\n  conclusion is reached on paper without Proposition E, on a translated progression with random public data (C4.55, ours,\n  conditional, read here only; conjecture 4 stays open). The size bound holds")
t = get(RM); a = t.index("- **A judgement of the director:** the pinned statement asserts an algorithm."); b = t.index("\n", a)
JD = ("- **A judgement of the director:** the pinned statement asserts an algorithm. A refutation would be a lower bound for every program of the pinned machine, and no route gives one. A CONDITIONAL refutation under the Orthogonal Vectors conjecture exists on paper (C4.41 to C4.44 contributed, C4.55 ours): every link a written argument read here by referees and by no person, with parts of C4.36 in Lean (C4.45 to C4.54) and thresholds beyond any computation; what would change its standing is Lean for its finite parts, the chain of target B, and a reading by a person. On the proving side every route we have loses a factor e^(Θ(b)) at the window digits. No further attack is running.")
files[RM] = t[:a] + JD + t[b:]
LOG.append({"file": RM, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": JD, "times": 1})

# ---- DEAD-ENDS
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  One scheme for the suffix side, an independent shared shift with a public bin check, costs exp(−Θ(b)) at full window\n  width (C4.44, its §8; a statement about that scheme only).\n",
        "  One scheme for the suffix side, an independent shared shift with a public bin check, costs exp(−Θ(b)) at full window\n  width for suffixes independent of the shift (C4.44, its §8; a statement about that scheme only); a suffix trial that\n  reads the shift reaches the full window on paper (C4.55).\n")
DI = ("- [P] **Full-window schemes that stay on C4.41's family, read the shift only in part, work from both ends, or use many\n"
"  shifts (C4.55; nearest earlier item: C4.5 above).** On C4.41's family no window position can be set in step with the low\n"
"  words, and the window determines the suffix up to three values; a scheme whose suffix law reads only k digits of the\n"
"  shared shift passes the remaining window positions with probability at most .4^(s−k) (Proposition H of `W3/C4-FW.md`);\n"
"  a two-ended scheme controls at most r·log_b p + 1 top positions with r top digits (Lemma T); a zero carry forces at most\n"
"  B^(1/3) prefixes; 2^(o(b)) independent shifts give exp(−Θ(b)) for one witness. Ours, written; Proposition H and Lemma T\n"
"  read by two referees here, the zero-carry count by one, the bound for many shifts by none. These classes do not contain\n"
"  the scheme of C4.55, which leaves the family. `W3/C4-FW.md` §§2–4.\n")
rep(DE, "- [C] **At e = 1 beyond one class: the per-triple chain on a fibre", DI + "- [C] **At e = 1 beyond one class: the per-triple chain on a fibre")

# ---- LEDGER, JOURNAL
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.53, C4.54 recorded (pull requests 240, 242, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): coarse hits of the last pair, and the density with both bounds under a bin hypothesis; C4.55 recorded (ours, written, read by three referees here, by no person): the full window of the pinned join on paper with random public data, so that through C4.44 §9 conjecture 4 as pinned would contradict the randomized Orthogonal Vectors conjecture, conditional and asymptotic, not Proposition E; pull request 244 under check; issue 245 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 171):** C4.53, C4.54 recorded (pull requests 240, 242); C4.55 recorded (`W3/C4-FW.md`, three referees: the full window on paper, conditional route from the pinned conjecture 4 to a contradiction with the randomized Orthogonal Vectors conjecture; conjecture 4 stays open); pointers C4.5, C4.36, C4.41, C4.43, C4.44 (three), C4.51, C4.52; OPEN (1(e): 244 alone under check, nothing in work, 46 to 242; 1(g) for C4.55; two contributed bullets; targets A and B rewritten; item 1 and 2(g); \"eight steps\" now ten in three places), README (table row 4, conjecture-4 section, director's judgement), DEAD-ENDS (one item, one clause); publish.py (240/242 exclusions removed, C4.55 COPY line, three IDs); not pushed.\n- **Recorder, {DAY} {ST} UTC (round 171, plan line 4):** pull requests 240 and 242 checked and recorded; the full-window leg ended with C4.55; pull request 244 under check; issue 245 claimed and open.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r171_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TA", TA.count("\n"), "TB", TB.count("\n"))
