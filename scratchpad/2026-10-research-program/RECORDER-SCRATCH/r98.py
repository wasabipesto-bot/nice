import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
TB6 = f"""## TB.6 Conjecture T for b = 2q at the odd levels 3 to 17, and level 5 up to a finite gap (ours; written; refereed once with independent recounts; the referee's repair checked by the author; not in Lean) ({DAY} 18:06, referee 18:40, repairs 18:42 UTC; `W2/P1T-LEVEL5.md`, `W2/p1t/level5/`, `W2/REFEREE-P1T5.md`, `W2/p1t5-ref/`)

- **Theorem F** (as it now stands): for every odd i with 3 ≤ i ≤ 17 and every prime q ≥ q₀(i) = 12i² − 10i + 1, with no congruence
  condition, T_{{i+1}}(2q) ≤ (2q − 2i)·T_i(2q). Thresholds 79, 251, 519, 883, 1343, 1899, 2551, 3299 for i = 3, 5, …, 17. At i = 3 it is
  Theorem E of TB.5 with the same 79.
- **Its two parts and their standing:** the author's proof (Lemma 6′, Steps 1 to 5, and a finite exact computation per i,
  `oddtable.py`), refereed once, the threshold re-derived by hand and by the referee's own script for every odd i ≤ 17; and the
  classes where ord_q(3s) divides i − 2, covered by the referee's two-cap argument (his §3: both caps on the bad diagonal give
  Φ ≥ 4N − 6A ≥ q − 16i + 9), checked line by line by the author and on 88,942 families (q = 7, 13, 19, 31 at i = 5, least margin 10).
  For i ≥ 19 the last step was not run (a judgement that the pattern continues).
- **Level 5:** proved for q ≥ 251 (Theorem F); holds for 149 ≤ q < 251 by the referee's exact four-cap linear program (thresholds
  49, 143, 285 for i = 3, 5, 7; the referee's computation, confirmed at the three thresholds by an exact script of the author;
  NOT refereed as a proof); exact counts for 7 ≤ q ≤ 37 (the author's to 31, the referee's independent counter throughout and at
  37); OPEN at the primes 41 ≤ q ≤ 139 (a count is running; no outcome is recorded).
- **Recounts:** every count of the author reproduced by the referee's own counter; every family inequality checked on data at
  q = 7 to 37, no violation.
- **OPEN:** every even level i ≥ 6 for 2q (the flip is missing at the members and at their parents; with the referee's four-cap
  family bound only the class 3s ≡ −1 still fails at i = 6, a computation at one q; level 6 verified only at q = 7, 11, 13, 17);
  every level ≥ 5 for 2q²; every level for other composite bases that are not prime powers.
- **Conjecture M** (a conjecture): the consecutive ratios r_i = T_{{i+1}}/((b − 2i)T_i) are non-increasing in i for i ≥ 2; it rests on
  about 270 pairs (not 864: R5).
- **Not checked by the referee:** the author's code, i ≥ 19, the even-level linear program, 2q².

"""
t = get(E); a = t.index("## EX.14 ")
files[E] = t[:a] + TB6 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TB.6 added above EX.14 (text in the file)", "times": 1, "mech": False})
# pointer in TB.5
t = get(E); a = t.index("## TB.5 "); b_ = t.index("\n## ", a + 5)
ptr = f"- **Pointer ({DAY}):** level 3 for 2q is the case i = 3 of Theorem F (TB.6), with the same threshold 79."
files[E] = t[:b_].rstrip("\n") + "\n" + ptr + "\n" + t[b_:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(end of TB.5)", "new": ptr, "times": 1, "mech": False})
# C1.5 update
rep(E, "  O(b^(−1/2)) (Pr·√b = 1.41, 2.0, 2.83, 4.0, 5.66, 8.0 at k = 3 to 18). The paper's own results are unaffected (line 254 uses the low\n  failure only for A = ∅). In the report this part is replaced by Lemma Θ.",
       "  O(b^(−1/2)) (Pr·√b = 1.41, 2.0, 2.83, 4.0, 5.66, 8.0 at k = 3 to 18). The paper's own results are unaffected (line 254 uses the low\n  failure only for A = ∅). In the report this part is replaced by Lemma Θ. [Superseded 2026-12-23: see the correction in the update below.]")
rep(E, "- **Proved outright:** Proposition S (the sign identity for prescribed labels), Lemmas T, F, Θ. **A step-by-step correspondence to\n  the paper's proof, checked once:** Theorem J^R (the pattern version of §4 (1)–(2)) and the §8 chain.",
       "- **Proved outright:** Proposition S (the sign identity for prescribed labels), Lemmas T, F, Θ. **A step-by-step correspondence to\n  the paper's proof, checked once:** Theorem J^R (the pattern version of §4 (1)–(2)) and the §8 chain. [Superseded 2026-12-23: checked by two referees, see the update below.]")
t = get(E); a = t.index("## C1.5 "); b_ = t.index("\n## ", a + 5)
upd = (f"- **Update ({DAY} 18:42 UTC; second referee, `EX/REFEREE-P16-SECOND.md`, `EX/p16-ref2/`; the report repaired, R8 to R11):**\n"
       "  Theorem P16 is proved with repairs, conditionally, no mathematical gap found; the pattern argument has been \"checked by two\n"
       "  referees at the depth of a step-by-step correspondence with the paper\" (the second referee's wording). The hypothesis list as\n"
       "  the repaired report states it: H1 (open), H2 (checked once), H3⁺ = H3 + §4 (1)–(2) + §10 (1), (1t), and H3^int′ completed by\n"
       "  R9 = the paper's lines 117, 71–75, 164 (with the Cauchy step of 170–172), the collision part of 182, §2's continuous estimates\n"
       "  through depth c with unequal word lengths (lines 50 and 248), §4.1's set-up (lines 224–232), (4) at 216, (5) at 236–240 (family\n"
       "  size as a parameter), 244, §5 (1) with 266 and 307, §6 (1), §7 (1), and §8's separation of the outside tests (lines 627, 638,\n"
       "  640), each for lists of size ≤ b/20 + 4: statements of the paper used within their stated scope, read by H8 or H27; the R9\n"
       "  additions are not new assumptions. **Correction of the earlier sentence on the paper's line 182:** the line is false as written\n"
       "  (confirmed by direct count: Pr(n³ ≡ 0 mod 2^k) = 2^(−⌈k/3⌉) for k = 3 to 20), and the paper itself states and proves the right\n"
       "  rate at its line 751 (§9.1, the report's Lemma Θ) and uses the low start with a nonempty list at line 749; the earlier wording\n"
       "  that this case was read by nobody is withdrawn. R10: the e^(−4b) of the report's §3.4 step 1 needs G larger than the paper\n"
       "  needs; R11: the factor e^(0.3) holds for r + |W| ≤ 5, which covers EXT-a⁺ (ii). Q₁ ≤ (676/625 + o(1))·M₁ unchanged.\n"
       "  The second referee reproduced the small-base tests with his own programs (b = 32 depths 1 to 5, b = 64 depths ≤ 4; Proposition S\n"
       "  on 2,576 word pairs). Not checked by either referee: the H3^int′ displays beyond scope and wording (read once by this\n"
       "  program), H1, H2, b = 64 at depth 5, the outside Lean development. Conjecture 1 stays OPEN: H1 is open.")
files[E] = t[:b_].rstrip("\n") + "\n" + upd + "\n" + t[b_:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(C1.5)", "new": upd, "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P15) "); b_ = t.index("\n- **(a) Conjecture 12", a); old = t[a:b_]
newP15 = ("- **(P15) The exterior with repeated labels (conjecture 1 beyond H1): done conditionally.** *Proved (C1.4, C1.5; written, not\n"
          "  in Lean), the second referee's sentences:* \"Assuming the open estimate H1, a lemma H2 of this program, and statements of the\n"
          "  outside paper on conjecture 3 (zeolite311/Nice3-proof @ 389b0ab, Sections 2–8 and 10, used within their stated scope, each\n"
          "  read line by line once by this program, not machine-checked), the paper's own transfer argument, run with the counts of one\n"
          "  or two prescribed doubled labels carried as a state, shows that exteriors with one or two repeated labels occur at the model\n"
          "  rate up to a factor 1 + o(1), and with Theorem P15 this gives conjecture 1 for all sufficiently large b in\n"
          "  {2^k : k ≥ 3, 4 ∤ k}, in the form Q₁ ≤ (676/625 + o(1))·M₁, with an ineffective threshold. This pattern argument has been\n"
          "  checked by two referees at the depth of a step-by-step correspondence with the paper, and H1 is open, so conjecture 1 remains\n"
          "  open.\" *What remains:* H1, which is P13. A Lean formalisation of the pattern argument (Theorem J^R and the §8 chain of\n"
          "  `EX/P16-EXT.md`) would raise its standing beyond the two referees' readings; it would not change the dependence on H1.\n"
          "  Files: `EX/P15-EXTERIOR.md`, `EX/P16-EXT.md` and their referee reports.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP15, "times": 1, "mech": False})
files[O] = t[:a] + newP15 + t[b_:]
rep(O, "Conjecture T is\n  verified by exact counts at i = 1, 2, 3 for every b ≤ 200 and at i = 1, 2 for every b ≤ 600; it remains open at every level\n  i ≥ 5 for these bases and at every level for every other composite base that is not a prime power. ",
       "*Odd levels (TB.6; the\n  referee's sentences):* \"For b = 2q, q ≥ 5 prime, Conjecture T is proved at every odd level 3 ≤ i ≤ 17 for all primes\n"
       "  q ≥ 12i² − 10i + 1 (a written proof plus a finite exact computation for each i; refereed once, with a referee's repair that removes\n"
       "  the author's congruence condition; not in Lean). Level 5 also holds for 7 ≤ q ≤ 37 (exact counts) and, by a sharper referee bound\n"
       "  that has not itself been refereed, for every prime q ≥ 149, so it is open only at 41 ≤ q ≤ 139; every even level i ≥ 6 is open for\n"
       "  b = 2q (verified at level 6 only for q = 7, 11, 13, 17), every level ≥ 5 is open for b = 2q², and Conjecture T is open at every\n"
       "  level for every other composite base that is not a prime power.\" Conjecture T is verified by exact counts at i = 1, 2, 3 for\n"
       "  every b ≤ 200 and at i = 1, 2 for every b ≤ 600. ")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
old = get(RD)[get(RD).index("**C1.4, C1.5** (ours;"):get(RD).index(" Exact counts by two programs: b = 8 has Q₀ = 0")]
rep(RD, old, "**C1.4, C1.5** (ours; written, not in Lean): assuming the open estimate H1, a lemma H2 of this program, and statements of the outside paper on conjecture 3 (Sections 2–8 and 10, used within their stated scope, each read line by line once here, not machine-checked), the paper's own transfer argument, run with the counts of one or two prescribed doubled labels carried as a state, shows that exteriors with one or two repeated labels occur at the model rate up to a factor 1 + o(1), and with it conjecture 1 holds for all sufficiently large b in {2^k : k ≥ 3, 4 ∤ k}, with an ineffective threshold. This pattern argument has been checked by two referees at the depth of a step-by-step correspondence with the paper, and H1 is open, so conjecture 1 remains open ([`OPEN.md`](OPEN.md) P15, P13).")
rep(RD, "so that T_k(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) for k ≤ 5 there (TB.4, TB.5, ours; written, each proof checked once; the level-3 proof for 2q² written by a referee and checked by the author).",
        "so that T_k(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) for k ≤ 5 there (TB.4, TB.5, ours; written, each proof checked once; the level-3 proof for 2q² written by a referee and checked by the author); for b = 2q it is also proved at every odd level i ≤ 17 once q ≥ 12i² − 10i + 1, level 5 has a gap at 41 ≤ q ≤ 139, and the even levels ≥ 6 are open (TB.6).")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '                    "F12S/DESIGN-ROUND8.md", "F12S/design8-work/", "TL/BRIEF.md",   # running or unrefereed',
        '                    "F12S/DESIGN-ROUND8.md", "F12S/design8-work/", "F12S/BRIEF-LEG8.md", "F12S/r8-work/", "TL/BRIEF.md",   # running or unrefereed\n'
        '                    "W2/P1T-EVEN.md", "W2/p1t-even",   # running', log=False)
rep(PP, '"EX/BRIEF-3.md", "EX/Q-CT.md", "EX/q11", "EX/Q-CT-ADVERSARY.md", "EX/q12", "W2/P1T-LEVEL5.md", "W2/p1t/level5",',
        '"EX/BRIEF-3.md", "EX/Q-CT.md", "EX/q11", "EX/Q-CT-ADVERSARY.md", "EX/q12",', log=False)
rep(PP, '    ("EX/P16-EXT.md", "EX/P16-EXT.md"),',
    '    ("EX/REFEREE-P16-SECOND.md", "EX/REFEREE-P16-SECOND.md"), ("EX/p16-ref2", "EX/p16-ref2"),\n'
    '    ("W2/P1T-LEVEL5.md", "W2/P1T-LEVEL5.md"), ("W2/REFEREE-P1T5.md", "W2/REFEREE-P1T5.md"), ("W2/p1t5-ref", "W2/p1t5-ref"),   # W2/p1t/level5 comes with W2/p1t\n'
    '    ("EX/P16-EXT.md", "EX/P16-EXT.md"),', log=False)
rep(PP, '"C1.5", "BX.8", "EX.14",', '"C1.5", "BX.8", "EX.14", "TB.6",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C1.5 updated (a second referee; the sentence on the paper's line 182 corrected: the paper states the right "
            "rate itself at line 751), TB.6 (Conjecture T for 2q at odd levels 3–17; level 5 open at 41 ≤ q ≤ 139) recorded; P1, P15 rewritten; no "
            "status changes. Subagent tokens: not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 98):** round 97 published at 18:32 UTC and synced at 18:33 UTC. The Lean line: "
    "rounds 6 and 7 at their milestone M2, waiting for two soundness proofs of the row checker and the kernel run of the rows; round 8 (field "
    "`c12_55s`, track S) started at 18:35 UTC with three builders. No hypothesis discharged; the package remains a Lean check of the assembly from "
    "20 hypotheses, not a Lean proof of conjecture 12; nothing of rounds 6 to 8 is published. The third round of line EX (a prover and a numerical "
    "adversary on (CT_K)) runs since 18:21 UTC, no outcome. The P6 gap: the pre-check of parts A and B (not published) and the runs in progress, "
    "no outcome. Recorded: the second referee of C1.5, with a dated correction of round 97's sentence on the paper's line 182 (the paper states and "
    "proves the right rate itself at line 751); TB.6.\n\n") + t[j+1:]

# mechanical
B = "brief 2 of line EX (not published)"
fs = ["EX/REFEREE-P16-SECOND.md","EX/P16-EXT.md","W2/P1T-LEVEL5.md","W2/REFEREE-P1T5.md"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`EX/BRIEF-3.md`","brief 3 of line EX (not published)"),("`W2/BRIEF.md`","the wave-2 brief (not published)"),
         ("the read-only clone `2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`","the read-only clone, `paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof`"),
         ("justin@mayalaran","<M4>"),("-u justin","-u <M4 user>"),("for justin","for the M4 user")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r98_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
