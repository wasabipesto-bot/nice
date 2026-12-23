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

CORR = ("Every proof of (Δ-H1_K) proves an unweighted single-copy bound |E_(I_b) 𝔉(X³(n))| ≤ e^(−Kb)/(2b) for unimodular\n"
        "  cube-window digit products with a flat block (Lemma P), and a proof of the four-independent-corner version (CT⁴_K), such as the\n"
        "  moment route through (SB_dig), would prove an f_J-weighted one at e^(−4Kb); so the identity of the four corners is not needed to\n"
        "  avoid a single-copy problem, and what it could buy is only precision (the exponent), which we judge not to change the kind of\n"
        "  problem.")

E = "EXPERIMENTS.md"
TB8 = f"""## TB.8 Conjecture T for b = 2q at every level up to about √(q/96), uniformly in the level (ours; written; refereed once with independent exact tests; no repair needed, four notes applied; not in Lean) ({DAY} 19:16–19:29, referee 19:36, notes 19:37 UTC; `W2/P1T-ALL-LEVELS.md`, `W2/p1t-all/`, `W2/REFEREE-P1T-ALL.md`, `W2/p1t-all-ref/`)

- **Theorem H:** for b = 2q, q prime, level i holds, i.e. T_{{i+1}}(2q) ≤ (2q − 2i)·T_i(2q), (a) for every odd i ≥ 3 and every prime
  q ≥ 36i² − 18i, (b) for every even i ≥ 6 and every prime q ≥ 96i² + 16i (the proof gives 96i² + 16i − 64), (c) at levels 1 to 4 for
  every prime q ≥ 5 (TB.4, TB.5).
- **Corollary H′:** T_k(2q) ≤ T₁(2q)·∏_(1≤i<k)(2q − 2i) for every k with 96(k − 1)² + 16(k − 1) ≤ q, and for every k ≤ 5 at every prime
  q ≥ 5; for example k ≤ 11 at q = 10⁴ and k ≤ 102 at q = 10⁶.
- **New:** a diagonal-balance lemma (the four caps force |m₀₀ − m₁₁| ≤ 2A − N ≤ E + 1 in every family) gives a closed family bound
  σq + κ, σ ∈ {{0, 1, 2}}, κ ≥ −6δ(E + 1); the zero-pattern lemmas, proved for every i, say which families have slope 0 and that they
  never meet in a pairing; for even i the class 3s ≡ −1 is paid through Lemma 4, whose proof is uniform in even i.
- **The thresholds are about 3 to 12 times the computed ones** of TB.6 and TB.7 (odd i: 36i² − 18i against 12i² − 10i + 1; i = 6, 8:
  3,552 and 6,272 against 293 and 521); TB.6 and TB.7 stay the sharper statements at the levels they cover; TB.8 does not replace them.
  The author's computed levels 10 and 12 (q ≥ 813, q ≥ 1169) are computed only, not refereed.
- **The referee's independent exact tests** (his own code; tests, not proof): family-bound LPs at i = 3, 5, 9, 11 (2,160 at i = 9 and
  3,344 at i = 11), grandparent LPs at i = 6, 10, 12 (672, 2,400, 1,824), the zero-pattern enumeration to i = 80: 0 failures. His tests
  share with the author's code the definitions of Lb and E.
- **OPEN:** the levels between about √(q/96) and q − 1 (the tree has q − 1 levels; the method sets a slope of order q against
  constants of order i² and stops near i ≈ √q: the last clause a judgement); level 5 at 41 ≤ q ≤ 139; the gaps below the thresholds at
  each level; every level ≥ 5 for b = 2q²; every level of every other composite base that is not a prime power. Conjecture T stays
  open in general.
- **Not checked by the referee:** the levels between √(q/96) and q/2 and above; the computed levels 10 and 12; the step from nice
  numbers to the tree; `closedtest.py` beyond its role; whether sharper closed constants are possible.

"""
EX16 = f"""## EX.16 The open statement behind H1 as an exact sum of squares, and as a bilinear statement sufficient for H1; the identity of the four corners gives no inequality in the needed direction (ours; written; refereed once with independent recomputation, repairs applied; the referee's label EX.Q13) ({DAY} 19:02–19:21, referee 19:28, repairs 19:29 UTC; `EX/Q-CORNERS.md`, `EX/q13/`, `EX/REFEREE-Q13.md`, `EX/q13-ref/`)

- **(Δ-H1_K) is NOT proved; nothing unconditional about existence follows.**
- **Theorem 1, Corollaries 1, 2** (proved as stated; the referee's own recomputation at (b, L, D) = (3,5,1), (3,6,1), (5,5,1) to
  1.1·10⁻¹⁵): the weighted average of 𝓑 is real and equals the sums of squares SOS1 and SOS2 (Schatten 4-norms of digit rectangles);
  the truncation to J(r,s) costs nothing; avg 𝓑 ≥ −1/(S − 1), so (Δ-H1_K) is an UPPER bound on a sum of squares.
- **(MS_K)** (the restatement): the mean square over r of the averages of f(n + r)·conj f(n) over b^D consecutive terms of n + b^μℤ is at
  most (e^(−4Kb)/(512b⁴))·Σ w_r. (MS_K) ⇒ (Δ-H1_K) at ε^Δ(1 + 2b^(−D)); (Δ-H1_K) ⇒ (MS_K) at ε^Δ + b^(−D), an ADDITIVE loss (the
  referee's repair), ε^Δ = e^(−4Kb)/(512b⁴).
- **The sandwich** (proved as stated), with θ_m the best correlation of f on a digit rectangle with a rank-one test function and
  E^π its weighted average: (E^π θ)² ≤ (avg 𝓑 + δ_D)/ρ ≤ E^π θ, ρ → 1, δ_D ≤ 3b^(−D). **The bilinear statement E^π θ ≤ ε^Δ/ρ is
  sufficient for H1 with no loss; E^π θ ≤ (2ε^Δ)^(1/2) is only necessary** (the referee confirmed; the sufficient statement is not
  trivially false).
- **Resampling:** 𝓓 = E_V 𝓑(f_V) (the common translate is an average of the same positive form); the constant block shift; **Lemma D″**
  (Theorem D for it, constant 5·(13π²/4)^(3/2) ≈ 908 ≤ 925) and (CT^(B,sh)_K)(h_b) ⇒ (Δ-H1_K) (proved by re-derivation).
- **Proposition 2** (the referee's wording): its instance is outside the class of (Δ-H1_K) (the n-weight is not a square-digit
  product); it refutes the principle "the true fibre is at most the fibre average plus ε" for positive identical-corner forms with an
  arbitrary weight; it does not contradict (Δ-H1_K). **Lemma T** (as repaired): the 16-term splitting leaves the same form evaluated at
  g = f − Pf, a wider class, not an instance of (Δ-H1_K). **N1 to N4** are all the function f ≡ 1 on J. **The two implications about
  single-copy bounds** (proved): (Δ-H1_K) gives an unweighted single-copy bound at e^(−Kb)/(2b) (Lemma P); (CT⁴_K) gives an
  f_J-weighted one at e^(−4Kb).
- **Computations:** the author's identities at b = 3 and 5 (to 1.5·10⁻¹⁵); the referee's own recomputation as above; exact in-class
  examples at b = 3 with both signs: L = 5 verified in exact rationals by the referee (±0.14); L = 6 (+436/6561, −503/6561) computed by
  the author, families now printed, not reproduced by the referee.
- **The author's judgement (recorded as a judgement):** what remains is cancellation along the cubic progressions, the Weyl-sum problem
  where Theorem L stops; nothing narrower than (Δ-H1_K) was found.
- **Not checked by the referee:** Lemma D″ numerically, the L = 6 and h = 2 rows, the unfrozen `mono` runs, `dsh_bound.py`, the case
  (3, 7, 2), one [J] of §2.3, anything of `EX/q12/`.

"""
t = get(E); a = t.index("## TB.7 ")
files[E] = t[:a] + TB8 + EX16 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TB.8, EX.16 added above TB.7 (text in the file)", "times": 1, "mech": False})
rep(E, "  use that the four corners carry the same function, or prove such a single-copy bound, is a JUDGEMENT.",
       "  use that the four corners carry the same function, or prove such a single-copy bound, is a JUDGEMENT. [Superseded 2026-12-23: vacuous as worded, see the update below.]")
t = get(E); a = t.index("## EX.15 "); b_ = t.index("\n## ", a + 5)
upd = (f"- **Update ({DAY} 19:28 UTC; the referee of EX.16, `EX/REFEREE-Q13.md` §3 (c)):** the judgement above is vacuous as worded (its second\n"
       "  branch is always taken). Corrected sentence (the referee's; proved for the two implications, a judgement for the last clause): \""
       + CORR + "\"")
files[E] = t[:b_].rstrip("\n") + "\n" + upd + "\n" + t[b_:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(EX.15)", "new": upd, "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("*Odd and even levels for 2q (TB.6, TB.7; written,"); b_ = t.index("Conjecture T is verified by exact counts at i = 1, 2, 3 for", a); old = t[a:b_]
new = ("*All levels up to about √(q/96), and the sharper\n"
       "  thresholds (TB.6, TB.7, TB.8; written, each refereed once, not in Lean):* in the TB.8 referee's words, \"For b = 2q with q prime,\n"
       "  Conjecture T is proved at every level i ≤ ≈ √(q/96): at odd i ≥ 3 for every prime q ≥ 36i² − 18i and at even i ≥ 6 for\n"
       "  q ≥ 96i² + 16i (a written proof with closed-form constants, uniform in i; refereed once), so T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i)\n"
       "  whenever 96(k − 1)² + 16(k − 1) ≤ q.\" Sharper at the levels they cover: odd 3 ≤ i ≤ 17 for every prime q ≥ 12i² − 10i + 1 (TB.6),\n"
       "  levels 6 and 8 for q ≥ 293 and q ≥ 521 (TB.7), so the product bound holds for every k ≤ 9 and every prime q ≥ 521; level 5 also\n"
       "  for 7 ≤ q ≤ 37 (exact counts) and, by a referee bound not itself refereed, for q ≥ 149. *Open:* level 5 at the primes\n"
       "  41 ≤ q ≤ 139 (a count is running); the gaps below the thresholds at each level; \"the levels √q ≲ i ≤ q − 1 of the base-2q tree,\n"
       "  every level ≥ 5 for b = 2q², and every level of every other composite base that is not a prime power remain open.\" ")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": new, "times": 1, "mech": False})
files[O] = t[:a] + new + t[b_:]
rep(O, "  - *Narrowest open statement (EX.15, written, refereed once), the referee's sentences:*",
       "  - *The open statement behind H1, parked (EX.15, EX.16; written, each refereed once):* H1 follows from (Δ-H1_K), equivalently (MS_K)\n"
       "    (up to immaterial losses), and from the bilinear statement E^π θ ≤ ε^Δ/ρ, which is sufficient with no loss. In the EX.16\n"
       "    referee's words: \"with the four corners carrying the same function the twice-differenced average is exactly a sum of squares\n"
       "    (Schatten 4-norms of b^D × b^D digit rectangles of n), so the narrowest open statement (Δ-H1) is an upper bound on a mean square,\n"
       "    and it follows from a bound of order e^(−4Kb) on the average best correlation of the digit function along n with rank-one test\n"
       "    functions on those rectangles; positivity itself only gives the opposite (lower) bound. Every route to (Δ-H1), identical corners\n"
       "    or not, proves a single-copy bound along cubes of the kind still open in `Q-CUBES.md` (O1/O2), so the identity of the corners can\n"
       "    matter only for the precision, and the proved obstructions all reduce to digit functions that are identically 1 along the actual\n"
       "    cubes.\" Three provers stop at this statement; the line is parked there, and its next step is a consultation of an outside model\n"
       "    in January 2027. Nothing unconditional about existence follows.\n"
       "  - *Narrowest open statement (EX.15, written, refereed once), the referee's sentences:*")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "level 5 has a gap at 41 ≤ q ≤ 139, and the even levels ≥ 10 are open (TB.6, TB.7; each refereed once).",
        "level 5 has a gap at 41 ≤ q ≤ 139; and, in the referee's words, \"Conjecture T is now proved for b = 2q at every level up to about √(q/96), uniformly in the level (with sharper computed thresholds at levels ≤ 17), while deeper levels and other composite bases remain open\" (TB.6, TB.7, TB.8; each refereed once).")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
rep(D, "Route (d) shows that a proof must use, in the report's\n  judgement, the identity of the four corner functions, which no tool in our record uses (N5 proves only that an\n  independent-corner proof yields an f_J-weighted single-copy bound), and more about the square weight than |w| ≤ 1 (N4), and it\n  must use the per-digit factorisation (blocks shorter than L, N3) (`EX/Q-CT.md` §6.6).",
       "Route (d) shows that a proof must use more about the\n  square weight than |w| ≤ 1 (N4) and the per-digit factorisation (blocks shorter than L, N3). On the four corners (EX.16's referee):\n  \"" + CORR + "\" (`EX/Q-CT.md` §6.6).\n"
       "- [P/J] **Positivity and resampling for (Δ-H1_K) (EX.16; nearest earlier items: EX.15's dead ends).** With identical corners the\n"
       "  twice-differenced average is exactly a sum of squares, so (Δ-H1_K) is an upper bound on a mean square; positivity gives only the\n"
       "  lower bound and convexity (the form of the resampled function is at most the resampled form), the opposite of the needed\n"
       "  comparison of the true fibre with the fibre average, which fails for positive forms with an arbitrary weight (Proposition 2, an\n"
       "  instance outside the class of (Δ-H1_K)) and has both signs in exact in-class examples at b = 3. The 16-term splitting returns the\n"
       "  same bound for g = f − Pf, a wider class (Lemma T). What remains is an arithmetic upper bound: cancellation along the cubic\n"
       "  progressions, the Weyl-sum problem where Theorem L stops (a judgement) (`EX/Q-CORNERS.md` §5).")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"EX/BRIEF-3.md", "EX/Q-CT-ADVERSARY.md", "EX/q12", "EX/Q-CORNERS.md", "EX/q13",',
        '"EX/BRIEF-3.md", "EX/Q-CT-ADVERSARY.md", "EX/q12", "W2/P4-SINGLE-LABELS.md", "W2/p4", "W2/P1T-HIGH-LEVELS.md", "W2/p1t-high",', log=False)
rep(PP, '    ("EX/Q-CT.md", "EX/Q-CT.md"),',
    '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"), ("EX/REFEREE-Q13.md", "EX/REFEREE-Q13.md"), ("EX/q13", "EX/q13"), ("EX/q13-ref", "EX/q13-ref"),\n'
    '    ("W2/P1T-ALL-LEVELS.md", "W2/P1T-ALL-LEVELS.md"), ("W2/REFEREE-P1T-ALL.md", "W2/REFEREE-P1T-ALL.md"), ("W2/p1t-all", "W2/p1t-all"), ("W2/p1t-all-ref", "W2/p1t-all-ref"),\n'
    '    ("EX/Q-CT.md", "EX/Q-CT.md"),', log=False)
rep(PP, '"EX.15", "TB.7",', '"EX.15", "TB.7", "EX.16", "TB.8",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: EX.16 ((Δ-H1_K) as an exact sum of squares (MS_K); the bilinear form sufficient; positivity gives the wrong "
            "direction; not proved) and the update of EX.15 (the four-corner judgement corrected), TB.8 (Conjecture T for 2q at every level up to about "
            "√(q/96)) recorded; P1, P13 updated; the H1 line parked at (MS_K) until a consultation in January; no status changes. Subagent tokens: not "
            "given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 100):** round 99 published and synced at 19:17 and 19:18 UTC. Decisions of 19:31 UTC: "
    "no further prover on H1 in this window (three provers stop at the same statement; the line is parked at (MS_K), its next step a consultation "
    "in January); P4 launched (single labels at the model rate); no further Lean builders (the lock on eventeo is the bottleneck). The Lean line: "
    "round 6, all proof files built, the kernel run of the 199 rows under way with every file so far passing, M3 not reached, nothing audited; the "
    "link from the rounds' fields to the package's fields being compiled; round 7, its three own facts built, waiting for round 6; round 8, legs "
    "S0, S1, S2, S5, S11, S12 built against hypotheses. No hypothesis discharged; the package remains a Lean check of the assembly from 20 "
    "hypotheses, not a Lean proof of conjecture 12; nothing of rounds 6 to 8 is published. Recorded: EX.16, the update of EX.15, TB.8.\n\n") + t[j+1:]

# mechanical
B = "brief 2 of line EX (not published)"
fs = ["EX/Q-CORNERS.md","EX/REFEREE-Q13.md","W2/P1T-ALL-LEVELS.md","W2/REFEREE-P1T-ALL.md"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`EX/BRIEF-3.md`","brief 3 of line EX (not published)"),("`W2/BRIEF.md`","the wave-2 brief (not published)"),
         ("justin@mayalaran","<M4>"),("-u justin","-u <M4 user>"),("for justin","for the M4 user")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r100_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
