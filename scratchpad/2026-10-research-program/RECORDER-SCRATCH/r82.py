import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-21"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:80], c); files[p] = t.replace(old, new)
def block(p, start, end, new):
    """replace text from `start` (inclusive) to `end` (exclusive), both unique after start"""
    t = get(p); assert t.count(start) == 1, (p, start[:60], t.count(start)); i = t.index(start); j = t.index(end, i + len(start))
    files[p] = t[:i] + new + t[j:]
def section(p, head):
    t = get(p); i = t.index(head); j = min([x for x in (t.find("\n### ", i + 5), t.find("\n## ", i + 5), t.find("\nLog (newest first):", i + 5)) if x > 0] + [len(t)])
    return t, i, j

# constants of round 80 (still current: the package is unchanged this round)
src80 = (R/"RECORDER-SCRATCH/r80.py").read_text()
ns = {"DAY": "2026-12-20", "ST": "19:08", "R": R, "re": re}
exec(src80[src80.index("src79 = "):src80.index('\nNOTP = "This')], ns)
LEAN, MAP, WEAK80, BASES, EXACT = ns["LEAN"], ns["MAP"], ns["WEAK"], ns["BASES"], ns["EXACT"]
OLDSTATUS = ns["STATUS"]
WEAK = WEAK80.replace("(355 bases with all digits, 600 bases on every reported value)",
                      "(355 bases with all digits, 600 bases on every reported value; a second full run with an independent program "
                      "was prepared (C12.81) and will not be run; a random 1 % of the bases is being run with it on a local machine)")
assert WEAK != WEAK80
STATUS = OLDSTATUS.replace(WEAK80, WEAK); assert STATUS != OLDSTATUS
NOTP = "This is not a Lean proof of conjecture 12."
SIX = "C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹)"
INTEG = "being integrated into the Lean package (round INT10, not yet built or audited); the package is unchanged: 23 hypotheses."

# ---------------------------------------------------------------- EXPERIMENTS
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
def ent(ident, pr, d, title, body):
    return (f"## {ident} {title} ({DAY}; pull request {pr}, `contrib/lumen/{d}/`; checks `contrib-checks/pr{pr}/CHECK-A.md`, "
            f"`CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-21a.md`)\n\n" + body.strip("\n") + "\n\n")
T = []
T.append(ent("C4.1", 152, "window-ov", "Conjecture 4, a conditional lower bound for a relative: Orthogonal Vectors reduces to listing pairs that avoid one common forbidden set in the cube window (contributed by Lumen; PROVED for the relative, conditional on the OV conjecture; nothing about conjecture 4 itself)", f"""
- **Statement (for the relative problem, stated precisely by the referees):** the modified problem keeps Dan's lists
  (`JoinInput`), the cube window and A_b, but replaces the pair-dependent forced digits and their distinctness (`Nodup`)
  by avoidance of one common forbidden set S of d digits. For every d ≥ 1 there are b = Θ(d²) and injective maps
  u ↦ x(u), v ↦ y(v) on {{0,1}}^d giving legal lists with every n in A_b, such that a pair is listed iff ⟨u, v⟩ = 0. So,
  under the Orthogonal Vectors conjecture, the modified problem has no poly(b)·(1 + M^(2−δ) + Z) algorithm for any δ > 0.
- **Referees:** A: "PROVED AS STATED — for the relative problem, once stated precisely, and conditional on OVC"
  (every pair for d = 1 to 6 checked in exact arithmetic against the pinned definitions). B: "PROVED, WITH THE GAPS
  FILLED" (the gaps are in the statement of the modified problem and of the cost model, not in the mathematics; every
  pair for d = 1 to 5 and 200 random pairs at d = 8 reproduced).
- **What it does not say:** every constructed pair fails `JoinPasses` (through the dropped distinctness), so neither an
  algorithm nor a lower bound for conjecture 4 follows; an algorithm for conjecture 4 must use the forced digits or the
  structure of the lists. Stronger (any δ) and closer to conjecture 4 than the recorded Hopcroft relative (δ > 2/3).
"""))
T.append(ent("C3.2", 150, "alphabet-entropy", "Conjecture 3, a limit of the Fourier route in the uniform-word model: few sets are near a set of small Wiener norm (exp(0.2123·b)), and certifying the middle by one of them has probability at most exp(−0.8828·b + o(b)) (contributed by Lumen; PROVED AS STATED by both; nothing about actual roots)", """
- **Statement 1 (code bound, every b ≥ 1):** the sets T ⊆ ℤ/b within b/200 of some S with A(S) = Σ_j |Ŝ(j)| ≤ √b/100
  number at most exp(0.2123·b); with K(b) = o(√b) and r(b) = o(b), exp(o(b)).
- **Statement 2 (uniform-word model):** with b independent uniform letters, b − L exterior and L = ⌊(b + 3)/5⌋ middle, the
  probability that the exterior letters are distinct and some such T contains every middle letter and no exterior letter
  is at most exp(−0.8828·b + o(b)), and exp(−1.095·b + o(b)) for any family of exp(o(b)) sets; both are below the
  exp(−0.85·b) conjecture 3 asks.
- **Referees:** A and B: both statements "PROVED AS STATED" (B: the constant 0.2123 can be lowered to 0.2003, and the
  method gives −0.911 or −0.924 with sharpenings).
- **What it is:** a statement about one method in a model: nothing about actual roots; C3.1 is unchanged; conjecture 3
  stays open.
"""))
T.append(ent("C1.2", 148, "pair-rigidity", "Conjecture 1, pair rigidity: the label-pair record of the top digits of n² and n³ determines the root (`rigid`, `diameter`, `family`; contributed by Lumen; PROVED AS STATED, in Lean on Dan's definitions)", """
- **Statement:** for every base b ≥ 64 with 5 ∤ b, L = ⌊(b + 3)/5⌋, and x, y in I_b (Dan's `I b`): if ⌊dig_i(x²)/2⌋ =
  ⌊dig_i(y²)/2⌋ for every i ≥ L − 2 and ⌊dig_i(x³)/2⌋ = ⌊dig_i(y³)/2⌋ for every i ≥ 2L − 3, then x = y (`rigid`); with both
  cutoffs raised by r, |x − y| < b^r (`diameter`); `family` is `rigid` on A_b for b = 2^k (k ≥ 3, 4 ∤ k), b ≥ 64.
- **Consequence:** no relabelling within label pairs at fixed positions maps a root to another root; in particular no
  level-one root of conjecture 1 becomes a level-zero root that way (A made it a two-line Lean corollary).
- **Referees:** A: "PROVED AS STATED (in Lean; compiled here, standard axioms only)". B: "PROVED AS STATED" (by an
  own, slightly sharper proof). Their strengthenings, in writing, not in Lean: the cutoffs L − 1 and 2L − 2 suffice, and
  raising either by one more fails at many bases (A); it holds for every b with 5 ∤ b in everything checked (every b ≤ 24
  exhaustively) and is proved for every b ≥ 15 by B's argument.
- **What it does not say:** nothing about the counts Q₀ and Q₁ or their ratio, nor about switchings that move letters
  between positions or pairs; conjecture 1 stays open.
"""))
T.append(ent("C2.2", 146, "joint-count", "Conjecture 2, exact joint counts of a fixed number of digit tests along a progression in H^(1−δ) (contributed by Lumen; written, the short-step lemma in Lean; PROVED, with a narrower statement; does not reopen conjecture 2)", """
- **Statement (A's, with the cost model named):** on a deterministic RAM with O(B)-bit words in the logarithmic cost
  model, for every b ≥ 2, a, s ≥ 0, H ≥ 1 and a FIXED list of k tests (e_i, p_i, w_i), 1 ≤ e_i ≤ 3, the exact histogram of
  (⌊n^{e_i}/b^{p_i}⌋ mod b^{w_i})_i over n = a + sj, 0 ≤ j < H, is computed in O_k(Σ_i b^{w_i}·H^(1−δ)·poly(B))
  operations, δ the product over the tests of 1/2, 1/42, 1/4200 (degree 1, 2, 3). For one square and one cube test
  δ = 1/176400, and δ = 1/1008 for s = 1 (an interval); this includes the collision count of a square digit and a cube
  digit. Exact and unconditional. Only the short-step lemma (§2) is in Lean.
- **Referees:** A: "PROVED, WITH A NARROWER STATEMENT" (the statement must name the cost model and say that the saving
  multiplies per test, so it is a fixed power only for a fixed number of tests). B: "PROVED AS STATED", with one sentence
  of NOTES §1 overreaching: a saving "as b grows" exists only when L > 1/δ (L ≥ 176401, or L ≥ 1009 on an interval).
- **Size:** no saving is visible at reachable sizes: H^δ beats even one factor of log H only when H > 10^4175 (interval)
  or H > 10^1161867 (general).
- **For conjecture 2 (C2.1):** it refutes, as literally worded, the assessment's judgment that no exact sublinear
  pair-collision count exists, and meets reopening condition R1 only in that weakest sense. Conjecture 2 is not
  reopened: a decision needs about b simultaneous tests, and with k tests δ ≤ 2^(−k).
"""))
T.append(ent("C12.85", 144, "shift-progressions", "Conjecture 12, a partial compression of the ordinary certificate of C12.65 (b) by shift progressions (contributed by Lumen; written and computed, partial; Lean only for the step identities; no field discharged)", f"""
- **Statement (B's):** for 16,000,000 ≤ m < 10⁹, a unit digit x, Z ∈ {{±1, ±2}} with h = m/gcd(m, x − Z) in the ordinary
  caps (|Z| = 1: 10 ≤ h ≤ 100; |Z| = 2: 2 ≤ h ≤ 64) and h ∤ x + Z: if the key (h, |Z|, sA mod h, sB mod h, gcd(e, h))
  passes the covering in both directions, neither end of x is long.
- **Referees:** A: "PROVED, WITH THE GAPS FILLED BELOW, as a partial and conditional result" (no gap changes a constant;
  the accounting reproduced exactly: 57,471 keys, 58,557,904 rows in keys; on 100 random keys A's own implementation
  accepts 78, against the claimed rate 79.0 %). B: the written reduction "PROVED AS STATED"; the computation
  "CONFIRMED IN KIND" by an own exact program, which accepts 45,526 keys against the claimed 45,382.
- **Limits:** the list of accepted keys (`passed.txt`) is not in the repository, so membership was not checked key by
  key; about 12,000 keys (12,089 claimed) fail and stay with the original certificate. Lean proves only the step
  identities and two integer arc lemmas. No field of the package is discharged. {NOTP}
"""))
T.append(ent("C12.84", 142, "unit-pairs", "Conjecture 12, units with cube-root congruences have no long end for 65 ≤ H ≤ 231 (|Z| = 1) or 65 ≤ H ≤ 159 (|Z| = 2) (`Lumen.UnitPairs.wide`, `no_long`; contributed by Lumen; PROVED IN LEAN AS STATED); the field `c12_65b` follows from the narrower `Ordinary`", f"""
- **Statement:** for every m ≥ 16,000,000, 1 ≤ x < m with gcd(x, m) = 1, Z ∈ {{±1, ±2}} with m | x³ − Z³ and
  H = m/gcd(m, x − Z): if 65 ≤ H ≤ 231 (|Z| = 1) or 65 ≤ H ≤ 159 (|Z| = 2), neither end of x in base m + 1 is long. No
  upper bound on m; no use of C12.62, C12.64 or any field of the package. In Lean: `Ordinary → Remaining10.c12_65b`,
  where `Ordinary` is the field with its two cube-congruence disjuncts deleted and nothing else changed (so the
  coverage of C12.65 (b) by the two parts is checked in Lean).
- **Referees:** A: "PROVED AS STATED (in Lean)" (compiled against the full package unmodified, standard axioms; the
  derived type is syntactically the field's). B: "PROVED AS STATED" (as mathematics; 2.69 million ends on real moduli
  and 230,400 with random X: the four-pair lemma never failed).
- **Use:** {INTEG} {NOTP}
"""))
T.append(ent("C12.83", 140, "four-three", "Conjecture 12, the row b − 1 = 4·3^j, j ≥ 14, in Lean from six recorded results (`Lumen.FourThree.c12_38`; contributed by Lumen; PROVED IN LEAN, given the six; one qualification)", f"""
- **Statement:** for every j ≥ 14 and m = 4·3^j, no digit of base m + 1 has an end ≥ ⌈m/10⌉, so base 4·3^j + 1 has no
  nice two-run number, provided {SIX} hold as typed in the package. Exactly the type of the field `c12_38`; standard
  axioms; its cone contains no `c12_38` other than itself, no conclusion of pull request 138, no `c12_70_holds`, no
  `smooth_big`.
- **Referees:** A: "PROVED AS STATED (in Lean, assuming the six field types), with one qualification on what was
  compiled". B: "PROVED, WITH THE GAP FILLED": the reduction to 24 digits is complete; no long end among all 19,131,875
  digits at j = 14; the 24 listed digits short at j = 14 to 19 exactly and by certified repeats up to j = 300.
- **Qualification:** the generated `OddCert.lean` (made by the contributed `odd.py`, which referees do not run) is not in
  the pull request. Both referees filled it independently: A compiled the contribution on top of an `OddCert.lean` from
  its own generator; B proved twelve own certificates for every j ≥ 14 by exact polynomial inequalities. The contributor's
  own file was not compiled; the contributor was asked to add the generated files.
- **Use:** {INTEG} {NOTP}
"""))
T.append(ent("C12.82", 138, "mixed-list", "Conjecture 12, the mixed rows 2^i·3^j left in the package: `c12_46r`, `c12_45r` (and `c12_46`) in Lean from six recorded results (`Lumen.Mixed`; contributed by Lumen; PROVED IN LEAN, given the six; one qualification)", f"""
- **Statement:** provided {SIX} hold as typed in the package: no nice two-run number at the 591 bases m = 2^i·3^j,
  i, j ≥ 3, 16,000,000 < m < 10¹⁶ (`c12_46`; the narrowed field `c12_46r` adds a hypothesis that the proof does not use),
  and for 3 ≤ i ≤ 10, j ≥ 3, m ≥ 10¹⁶ (`c12_45r`). Exactly the types of the two narrowed fields; cone clean.
- **Referees:** A: "PROVED AS STATED (in Lean, given the six field types)", with one qualification. B: "PROVED AS STATED
  (conditional on the six fields), as far as B can judge without compiling": the reduction is complete, and B's own exact
  digits give a certified repeat at both ends for every candidate digit at all 591 bases and in a sample of the upper row.
- **Qualification:** the finite part imports a generated `MixedLedger.lean` that is not in the pull request (made by the
  contributed `generate.py`, which referees do not run). A compiled the ten contributed files unmodified on top of a
  ledger from its own certificate finder, every certificate checked by `decide +kernel`; the contributor's ledger was not
  compiled; the contributor was asked to add the generated files.
- **Against the record:** C12.45 and C12.46 state more (digit-level end bounds); this gives the no-nice conclusions only.
- **Use:** {INTEG} {NOTP}
"""))
rep(E, HDR, HDR + "".join(T))
# C2.1: corrected in its text (current-state rule; the history is the JOURNAL line)
rep(E, "- **Verdict: PARKED AS A JUDGMENT** (no method in hand that escapes the classes below; it does not need angle G closed).",
    "- **Verdict: PARKED AS A JUDGMENT** (no method in hand that escapes the classes below; it does not need angle G closed).\n"
    "  One judgment of the assessment is refuted as literally worded: an exact sublinear pair-collision count does exist for a\n"
    "  fixed number of digit tests along a progression (C2.2, pull request 146: H^(1−δ) up to factors, δ = 1/176400 for one\n"
    "  square and one cube test, 1/1008 on an interval). This meets reopening condition R1 only in its weakest sense, and\n"
    "  conjecture 2 is not reopened: a decision needs about b simultaneous tests, and with k tests δ ≤ 2^(−k).")
rep(E, "- **Reopening conditions (§5):** R1, an exact evaluation in |P|^(1−δ) operations of a non-trivial digit-product sum along\n  squares, or of a pair-collision count for (n², n³);",
    "- **Reopening conditions (§5):** R1, an exact evaluation in |P|^(1−δ) operations of a non-trivial digit-product sum along\n  squares, or of a pair-collision count for (n², n³) (met only in its weakest sense, for a fixed number of tests: C2.2);")

# ---------------------------------------------------------------- READMEs
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
rep(P, "It is updated as the work continues. **Last update: @DATE@.**\n",
    "It is updated as the work continues. **Last update: @DATE@.**\n\n**Results in brief, for a reader with five minutes:** [`RESULTS.md`](RESULTS.md).\n")
for p in (P, D):
    rep(p, "| 2 | all nice numbers of a base listed in b^((1/2−ε)L) operations | open |", "| 2 | all nice numbers of a base listed in b^((1/2−ε)L) operations | open; assessed, parked |")
    t, i, j = section(p, "### Conjecture 2:"); s = t[i:j].replace("- **Status:** open.\n", "- **Status:** open; assessed 2026-12-20 and parked (C2.1).\n", 1)
    assert s != t[i:j]; files[p] = t[:i] + s + t[j:]

C2REC = ("**C2.1 (2026-12-20): an assessment, PARKED AS A JUDGMENT; status open.** Refereed: Lemma 2 (certificates of exact "
         "character sums plus one modulus bound per other character are closed by proof; an exact part must carry more than half "
         "of the ℓ¹ mass), Lemma 2b (phase-blind aggregate bounds are no better than per-mode ones), Lemma 3 (two wording "
         "repairs), Lemma 4 (b ≥ 4); angle G undecided by its pre-set criterion, not pursued; reopening conditions R1–R6, of "
         "which R1 is met only in its weakest sense by C2.2 (the assessment's judgment that no exact sublinear pair-collision "
         "count exists is refuted as literally worded; not reopened)")
C2NEW = ("**C2.2 (2026-12-21, contributed by Lumen, pull request 146; A: proved, with a narrower statement; B: proved as stated, "
         "one sentence overreaching):** for a FIXED list of k digit tests of n, n², n³ along a progression of H terms, the exact "
         "joint histogram in O_k(Σ b^w·H^(1−δ)·poly(B)) operations, δ the product of per-test factors: δ = 1/176400 for one "
         "square and one cube test, 1/1008 on an interval; only the short-step lemma in Lean. No saving at reachable sizes "
         "(H^δ beats one factor of log H only beyond H > 10^4175 on an interval); no power saving for about b simultaneous "
         "tests (δ ≤ 2^(−k)); conjecture 2 is not reopened")
t, i, j = section(P, "### Conjecture 2:"); s = t[i:j]
a = s.index("- **Assessment (2026-12-20):**"); b_ = s.index("\n", a)
s = s[:a] + "- **Assessment:** " + C2REC + " ([`C2/`](C2/)).\n- **Contributed (2026-12-21):** " + C2NEW + "." + s[b_:]
files[P] = t[:i] + s + t[j:]
t, i, j = section(D, "### Conjecture 2:"); s = t[i:j]
a = s.index("  - **C2.1 (2026-12-20)"); b_ = s.index("\n", a)
s = s[:a] + "  - " + C2REC + " (`DAN12/C2/ASSESSMENT.md` §5)\n  - " + C2NEW + s[b_:]
a = s.index("- **Angles tried:**"); b_ = s.index("\n", a)
s = s[:b_] + "; exact joint counts of a fixed number of digit tests on progressions (C2.2: a saving H^δ per fixed list of tests, δ ≤ 2^(−k))" + s[b_:]
s2 = re.sub(r" \[replaced 2026-12-20 19:08 UTC; before: [^\]]*\]", "", s); assert s2 != s; s = s2
files[D] = t[:i] + s + t[j:]

C1NEW = ("**C1.2 (2026-12-21, contributed by Lumen, pull request 148; both referees: proved as stated; in Lean on Dan's "
         "definitions):** for every base b ≥ 64 with 5 ∤ b, the label-pair indices of the digits of n² at positions ≥ L − 2 and "
         "of n³ at positions ≥ 2L − 3 determine n among the roots I_b, so no relabelling within pairs at fixed positions maps a "
         "root to another root (no level-one root becomes a level-zero root that way). Stronger, in writing (the referees): "
         "the cutoffs L − 1 and 2L − 2 suffice and are sharp; proved for every b ≥ 15 with 5 ∤ b by referee B's argument. "
         "Nothing about the counts Q₀, Q₁; conjecture 1 stays open")
t, i, j = section(P, "### Conjecture 1:"); s = t[i:j]
a = s.index("- **Open:** base 32"); b_ = s.index("- **Read:**", a)
s = (s[:a] + "- **Contributed (2026-12-21):** " + C1NEW + ".\n- **Open:** the conjecture is a statement for large b = 2ᵏ; the "
     "counts at bases 30 and 32 (C8.1, C1.1) show no penalty, and a few percent is not excluded.\n" + s[b_:])
files[P] = t[:i] + s + t[j:]
t, i, j = section(D, "### Conjecture 1:"); s = t[i:j]
a = s.index("- **Angles tried:**"); s = s[:a] + "  - " + C1NEW + "\n" + s[a:]
a = s.index("- **Angles tried:**"); b_ = s.index("\n", a)
s = s[:b_] + "; relabelling within pairs at fixed positions (C1.2: the pair record determines the root, nothing to switch)" + s[b_:]
s2 = s.replace("- **Angles not yet tried:** base 32 for (n, n²) being counted (C1.0; about 1,600 exact hits expected by the frozen prediction) [moved to tried 2026-12-16: C1.1]; an arithmetic identity tying the two missing labels to n (the H4 result says statistics cannot do it)",
               "- **Angles not yet tried:** an arithmetic identity tying the two missing labels to n (the H4 result says statistics cannot do it); switchings that move letters between positions or pairs")
assert s2 != s; s = s2
files[D] = t[:i] + s + t[j:]

C3NEW = ("**C3.2 (2026-12-21, contributed by Lumen, pull request 150; both referees: proved as stated):** for every b ≥ 1 the "
         "sets within b/200 of a set of Wiener norm ≤ √b/100 number at most exp(0.2123·b); in the uniform-word model the event "
         "that such a set certifies the middle has probability ≤ exp(−0.8828·b + o(b)) (exp(−1.095·b + o(b)) for any family of "
         "exp(o(b)) sets), below the exp(−0.85·b) the conjecture asks: a limit of the Fourier route in the model; nothing "
         "about actual roots; C3.1 unchanged")
t, i, j = section(P, "### Conjecture 3:"); s = t[i:j]; a = s.index("- **Computed:** exhaustive counts")
s = s[:a] + "- **Contributed (2026-12-21):** " + C3NEW + ".\n" + s[a:]; files[P] = t[:i] + s + t[j:]
t, i, j = section(D, "### Conjecture 3:"); s = t[i:j]; a = s.index("- **Angles tried:**"); s = s[:a] + "  - " + C3NEW + "\n" + s[a:]
a = s.index("- **Angles tried:**"); b_ = s.index("\n", a)
s = s[:b_] + "; the Fourier certification of the middle in the uniform model (C3.2: below the requested rate)" + s[b_:]
files[D] = t[:i] + s + t[j:]

C4NEW = ("**C4.1 (2026-12-21, contributed by Lumen, pull request 152; A: proved as stated for the relative problem, conditional "
         "on the OV conjecture; B: proved, with the gaps in the statement filled):** under the Orthogonal Vectors conjecture, the "
         "relative in which the pair-dependent forced digits and their distinctness are replaced by one common forbidden set of "
         "d = Θ(√b) digits in the cube window has no M^(2−δ)·poly(b) + Z algorithm for any δ > 0. Nothing about conjecture 4 "
         "itself (every constructed pair fails `JoinPasses`): an algorithm for it must use the forced digits or the structure "
         "of the lists")
t, i, j = section(P, "### Conjecture 4:"); s = t[i:j]; a = s.index("- **Read:**")
s = s[:a] + "- **Contributed (2026-12-21):** " + C4NEW + ".\n" + s[a:]; files[P] = t[:i] + s + t[j:]
t, i, j = section(D, "### Conjecture 4:"); s = t[i:j]; a = s.index("- **Angles tried:**"); s = s[:a] + "  - " + C4NEW + "\n" + s[a:]
a = s.index("- **Angles tried:**"); b_ = s.index("\n", a)
s = s[:b_] + "; an Orthogonal Vectors reduction to a relative with one fixed forbidden set (C4.1: a conditional bound for the relative only)" + s[b_:]
files[D] = t[:i] + s + t[j:]

# conjecture 12: one current Lean bullet, one current second-run bullet, current "Where it stands"
LEANB = (LEAN[0].upper() + LEAN[1:] + ". " + EXACT + " Checked on 2026-12-21 and being integrated (not yet in the package): "
         "`c12_45r`, `c12_46r` and `c12_38` derived from the same six hypotheses (C12.82, C12.83, pull requests 138, 140), and "
         "`c12_65b` from a narrower field (C12.84, pull request 142); C12.85 (pull request 144) compresses part of C12.65 (b)'s "
         "certificate and discharges no field. " + MAP + " Separately in Lean: every b ≥ 10^5,592,406 + 1 (C12.24) and b − 1 "
         "prime with b ≥ 2²⁴. No Lean pilot of the ledgers is planned here (F12S.13 found it feasible); contributed Lean is "
         "checked, integrated and audited as it comes. Records: F12S.1–F12S.13, C12.74–C12.80, C12.82–C12.84.")
RUN2 = ("a second program sharing no code with the first, reviewed over four versions, and a tested cluster package (about "
        "7,000 core-hours) are in `PUSH24/XII6/run2/`; it will not be run on the cluster (no defect is known in the first "
        "program); a random 1 % of the bases (about 120,000) is being run with it on a local machine and compared with the "
        "first run, as a search for a defect. Below 16,000,000 the record rests on one full run (C12.44).")
t, i, j = section(P, "### Conjecture 12:"); s = t[i:j]
a = s.index("- **Where it stands (2026-12-20, updated 19:08 UTC):**"); b_ = s.index("\n", a)
s = s[:a] + "- **Where it stands:** " + STATUS + s[b_:]
s2 = re.sub(r" \[superseded in range 2026-12-18: C12\.\d+\]", "", s); assert s2 != s; s = s2
assert s.count(" [the first\n    part superseded in range 2026-12-18: C12.53];") == 1
s = s.replace(" [the first\n    part superseded in range 2026-12-18: C12.53];", ";")
s, n1 = re.subn(r" Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits[^\[]*\[superseded 2026-12-19: C12\.67–C12\.69\]", "", s)
s, n2 = re.subn(r" Conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, and there only through three residual[^\[]*\[superseded 2026-12-19: C12\.70–C12\.72, conjecture 12 settled\]", "", s)
assert n1 == 1 and n2 == 1, (n1, n2)
o = (" smaller P not all run (the primes below each threshold are open except where the exact runs reach). [2026-12-16: for\n"
     "  d = 1, 3, 4, 7, 8, 9 every prime below the threshold is inside the exact run to 1.6·10⁷ (C12.44), so these cofactors are\n"
     "  closed for every prime; with d = 2, 5, 6, 10 every d ≤ 10 is closed; d ≥ 11 as stated.]")
assert s.count(o) == 1
s = s.replace(o, " for\n  d = 1, 3, 4, 7, 8, 9 every prime below the threshold is inside the exact run to 1.6·10⁷ (C12.44), so these cofactors are\n"
                 "  closed for every prime; with d = 2, 5, 6, 10 every d ≤ 10 is closed; d ≥ 11 as in the table.")
s = s.replace(" [done 2026-12-16: C12.44]", "")
o = (" Claimed by the contributor:\n  a uniform treatment of 2^i·3^j [delivered 2026-12-18: C12.45, C12.46]. Open: every other mixed row 2^i·3^j and smooth\n  bases in general.")
assert s.count(o) == 1; s = s.replace(o, " The whole family 2^i·3^j: next bullet.")
a = s.index(" What is left of the\n  heavy-smooth family above 2·10¹⁷:"); b_ = s.index("families remain open [superseded 2026-12-18: C12.53].", a)
s = s[:a] + s[b_ + len("families remain open [superseded 2026-12-18: C12.53]."):]
a = s.index("- **In Lean, the assembly (2026-12-20):**"); b_ = s.index("- **Open:** [superseded", a)
s = s[:a] + "- **In Lean:** " + LEANB + "\n- **Second exact run below 16,000,000 (C12.81):** " + RUN2 + "\n" + s[b_:]
a = s.index("- **Open:** [superseded"); b_ = s.index("the bars below 1/10.\n", a) + len("the bars below 1/10.\n")
s = (s[:a] + "- **Open:** nothing in the statement (settled on the record, C12.72). Open around it: a Lean proof of the whole (the 23 "
     "hypotheses of the package), a reading by a person, and the bars below 1/10 inside the proof's own list (`OPEN.md` "
     "2(u)–(y)).\n" + s[b_:])
assert "[superseded" not in s and "[done 2026" not in s and "[delivered" not in s, [m.group(0) for m in re.finditer(r"\[(superseded|done|delivered)[^\]]*", s)]
files[P] = t[:i] + s + t[j:]

t, i, j = section(D, "### Conjecture 12:"); s = t[i:j]
a = s.index("- **Where it stands (2026-12-20, updated 19:08 UTC):**"); b_ = s.index("\n", a)
s = s[:a] + "- **Where it stands:** " + STATUS + s[b_:]
a = s.index("  - **F12S.1–F12S.3 (2026-12-20)"); b_ = s.index("- **Angles tried:**", a)
s = (s[:a] + "  - **In Lean (F12S.1–F12S.13, C12.74–C12.80; C12.82–C12.85 checked 2026-12-21):** " + LEANB.replace("**", "") + "\n"
     "  - **Second exact run below 16,000,000 (C12.81):** " + RUN2 + "\n" + s[b_:])
files[D] = t[:i] + s + t[j:]

rep(P, "(`contrib/lumen/seven-row/`); each checked twice here. All sixty-seven contributed by Lumen.",
    "(`contrib/lumen/seven-row/`); each checked twice here.; conjecture 12 in Lean from six recorded results, the mixed rows "
    "2^i·3^j left in the package (`contrib/lumen/mixed-list/`) and 4·3^j, j ≥ 14 (`contrib/lumen/four-three/`), a narrower "
    "hypothesis for C12.65 (b) (`contrib/lumen/unit-pairs/`) and a partial compression of its certificate "
    "(`contrib/lumen/shift-progressions/`); conjecture 2, exact joint counts on progressions (`contrib/lumen/joint-count/`); "
    "conjecture 1, pair rigidity (`contrib/lumen/pair-rigidity/`); conjecture 3, a limit of the Fourier route in the uniform "
    "model (`contrib/lumen/alphabet-entropy/`); conjecture 4, an Orthogonal Vectors bound for a relative "
    "(`contrib/lumen/window-ov/`); each checked twice here. All seventy-five contributed by Lumen.")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.82–C12.85, C2.2, C1.2, C3.2, C4.1 recorded** (pull requests 138–152, each checked twice): #12 `c12_45r`, `c12_46r`, `c12_38` in Lean from six fields and `c12_65b` from a narrower field (being integrated; the package unchanged at 23 hypotheses; not a Lean proof of #12); #2 exact joint counts for a fixed number of tests (C2.1 corrected, not reopened); #1 pair rigidity; #3 a limit of the Fourier route in the model; #4 an OV bound for a relative. #2 status \"open; assessed, parked\".\n")

# ---------------------------------------------------------------- FOR-DAN (FINDINGS.md)
rep(F, "B₀(2) = e^151.38, B₀(3) = e^946.23, B₀(4) = e^5650.73 (in general", "B₀(2) ≤ e^151.38, B₀(3) ≤ e^946.23, B₀(4) ≤ e^5650.73 (in general")
o = F_OLD = None
t = get(F); a = t.index("- **`conj12`** is not proved. In Lean, audited:"); b_ = t.index("\n- **`conj5`**", a)
files[F] = (t[:a] + "- **`conj12`** is recorded as settled since 2026-12-19 (C12.72): a written proof with computed parts for every base "
            "with b − 1 > 16,000,000 and an exact computation below, every contributed step checked at least twice by independent AI "
            "referees; not read by a person and not proved in Lean as a whole. In Lean, audited: `F12.conj12_prime` (b ≥ 2²⁴ with "
            "b − 1 prime), `F12B.conj12_above` (every b ≥ 10^(10⁹) + 1) and `F12C.conj12_ge` (every b ≥ 10^5,592,406 + 1), with "
            "which `conj12` reduces in Lean to the bases 2 ≤ b ≤ 10^5,592,406 (`audit_conj12_reduction`, "
            "`F12C/conj12c/audit/Audit.lean`); and `F12S.conj12_of_remaining10` (`F12S/conj12s/`) derives `conj12`, imported "
            "unchanged, from 23 named hypotheses that are recorded results. That derivation is not a Lean proof of conjecture 12." + t[b_:])
rep(F, "F12S.13, C12.78, C12.79, C12.80, C2.1, C12.81,", "F12S.13, C12.78, C12.79, C12.80, C2.1, C12.81, C12.82, C12.83, C12.84, C12.85, C2.2, C1.2, C3.2, C4.1,")

# ---------------------------------------------------------------- OPEN.md (current state for the items touched)
block(O, "- **(b) Conjecture 12, exact computations: done to 16,000,000**", "- **(c) Conjecture 1.**",
      "- **(b) Conjecture 12, exact computations: done to 16,000,000** (C12.44, 2026-12-16: every base ≤ 16,000,000 merged and\n"
      "  verified, none nice; with the recorded theorems every base with b − 1 = P, 3P, 4P, 7P, 8P, 9P and the five power rows\n"
      "  are closed). The prime run 10⁶ < b − 1 < 6,880,923 on a second machine agrees with the cluster run base by base at all\n"
      "  390,565 bases. A second full run with an independent program (C12.81, `PUSH24/XII6/run2/`) is prepared and will not be\n"
      "  run on the cluster; a random 1 % of the bases is being run with it on a local machine, as a search for a defect. Program:\n"
      "  `PUSH24/XII6/bridge.c`.\n")
block(O, "- **(d) Conjecture 12: done 2026-12-19", "- **(e) Under check here:**",
      "- **(d) Conjecture 12: settled on the record since 2026-12-19** (C12.72: the only nice two-run root in any base is 69 in\n"
      "  base 10; a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for\n"
      "  b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above\n"
      "  16,000,000 run by their authors and re-run in full by a referee's own program; the chain read a third time as one\n"
      "  argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; in Lean: the lemmas named in the entries, every b ≥ 10^5,592,406 + 1, and\n"
      "  the assembly from 23 named hypotheses, which is not a Lean proof of conjecture 12 (item 2(u)); not in Lean as a whole;\n"
      "  not read by a person).\n")
block(O, "- **(e) Under check here:**", "- **(f) Conjecture 12, the layer above Theorem S",
      "- **(e) Claims and checks.** **Claimed: output-sensitive listing on dense lists for a linear fraction of the window,\n"
      "  toward conjecture 2's reopening condition R2 and conjecture 4 (issue 153, the contributor Lumen, acknowledged 05:17 UTC).**\n"
      "  Under check: nothing; pull requests 138, 140 and 142 are checked and being integrated into the Lean package (2(x)).\n"
      "  Pull requests 46 to 152 are checked and recorded; every odd-numbered issue from 39 to 151 was delivered and is closed.\n"
      "  Third readings done: the chain in the gap (`contrib-checks/pr104/CHECK-C.md`), at 10⁹ (`contrib-checks/pr88/CHECK-C.md`),\n"
      "  at 9·10¹² (`contrib-checks/pr76/CHECK-C.md`), the whole chain at 10¹⁴ (`contrib-checks/pr72/CHECK-C.md`), and pull\n"
      "  request 60's analytic inputs (C12.45).\n")
block(O, "- **(g) Conjectures 1–4.**", "- **(h) Conjecture 6, existence form.**",
      "- **(g) Conjectures 1–4.** Open. Read `DEAD-ENDS.md` §1 first.\n"
      "  - 1: the calibration counts show no penalty at bases 30 and 32, and a few percent is not excluded; relabelling within\n"
      "    label pairs at fixed positions is ruled out as a route (C1.2: the pair record determines the root). Not yet tried:\n"
      "    an arithmetic identity tying the two missing labels to n (statistics cannot do it); switchings that move letters\n"
      "    between positions or pairs.\n"
      "  - 2: assessed and parked (C2.1): no method below exhaustive search; certificates with per-mode size bounds are closed by\n"
      "    proof; exact joint counts exist for a fixed number of digit tests on a progression (C2.2) but save nothing at\n"
      "    reachable sizes and no power for about b tests. Reopening conditions R1–R6 in `C2/ASSESSMENT.md` §5. Dense lists:\n"
      "    claimed (issue 153, item 1(e)).\n"
      "  - 3: assessed as out of reach of the tools here (`PUSH24/III/NOTES.md`). The separation requirement alone holds, at more\n"
      "    than the requested count, for prime powers b ≥ b₀ with b mod 5 ≠ 1 (C3.1, ineffective); exterior distinctness jointly\n"
      "    with separation stays open, and a model estimate (not a proof) says the fixed-M route cannot reach it; the Fourier\n"
      "    certification of the middle falls below the requested rate in the uniform model (C3.2); C6E.2 gives neither clause in\n"
      "    full. Not yet tried: a count at small bases as calibration. The interval-like variant looks provable by the method of\n"
      "    conjecture 10.\n"
      "  - 4: mis-accounted as stated; Hopcroft-hard for arbitrary lists; under the Orthogonal Vectors conjecture its relative\n"
      "    with one fixed forbidden set has no M^(2−δ) algorithm (C4.1), so an algorithm must use the forced digits or the\n"
      "    structure of the lists. Not yet tried: a join that walks both prefix-closed digit trees and prunes on the interior\n"
      "    block over a subtree (a p-adic or mixed bound); dense lists are claimed (issue 153, item 1(e)).\n")
block(O, "- **(u) A Lean proof of the whole chain for conjecture 12**", "- **(v) A reading of the proof of conjecture 12 by a person.**",
      "- **(u) A Lean proof of the whole chain for conjecture 12** (C12.72 and its inputs). In Lean today: every\n"
      "  b ≥ 10^5,592,406 + 1 (C12.24), local lemmas, and the assembly `F12S/conj12s/` (`conj12_of_remaining10`: Dan's statement\n"
      "  from 23 named hypotheses, 16 statements proved there, nine audits; not a Lean proof of conjecture 12). What remains is to\n"
      "  discharge the 23 hypotheses, items (x)–(x5). Unclaimed.\n")
block(O, "- **(x) Discharge in Lean the 17 remaining hypotheses", "- **(x1) Lean, layer F:",
      "- **(x) The 23 remaining hypotheses of `F12S/conj12s/` (`Remaining10`).** By the designers' grouping (an assessment,\n"
      "  `F12S/DESIGN-ROUND5.md` §2.4, `F12S/DESIGN-ROUND4.md` Part 1): 11 written (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10,\n"
      "  C12.62, C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34) and 12 containing computations a\n"
      "  kernel cannot replay (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b), C12.41, C12.35, C12.40,\n"
      "  C12.38, C12.46 as narrowed); what is trusted in place of those computations is listed in `F12S/DESIGN-ROUND4.md` Part 1.\n"
      "  Checked on 2026-12-21 and being integrated (not yet in the package): `c12_45r`, `c12_46r` and `c12_38` from six of the\n"
      "  others (C12.82, C12.83), and `c12_65b` from a narrower field (C12.84). Open to contributions.\n")
block(O, "- **(x3) Then the 13 written hypotheses", "- **(x4) Three leads",
      "- **(x3) The 11 written hypotheses** need (x1) and (x2) (`F12S/DESIGN-ROUND5.md` §2.4: each more than eight legs away;\n"
      "  ranks 4 to 10 need a certified evaluator). Unclaimed.\n")
block(O, "- **(x4) Three leads", "- **(x5) A certified evaluator",
      "- **(x4) Three leads of the round-5 design** (`F12S/DESIGN-ROUND5.md` §3.3; open, unclaimed): L1, an engine for many small\n"
      "  walls (its targets `c12_45r`, `c12_46r` and `c12_38` are derived from six other hypotheses by C12.82 and C12.83, being\n"
      "  integrated); L2, `c12_55f` at the shape 2^i (the field is no longer used by the package); L3, walls for the table of\n"
      "  C12.68 (at least 15 legs).\n")
block(O, "- **(x5) A certified evaluator", "- **(y) A third reading",
      "- **(x5) A certified evaluator for the ledgers** (layer I): its requirement list is `F12S/DESIGN-ROUND5.md` Part 4 (π, sin,\n"
      "  sinc and roots at rational arguments with outward rounding; sums of up to 8,192 terms with tails; block maxima; rows\n"
      "  per field from 7 to 43,456; margins down to 1.6 % relative and 1.56·10⁻⁵ absolute). A feasibility study\n"
      "  (F12S.13, `F12S/DESIGN-LAYER-I.md`) found it possible: a checker on natural numbers with soundness proved once, rows by\n"
      "  `decide +kernel`, standard axioms; five real C12.62 rows proved (25–29 s, about 8.4 GB each); kernel time per ledger\n"
      "  extrapolated; the evaluator alone discharges no hypothesis. No pilot is planned here; open to contributions.\n")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|2[01]) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------------------------------------------------------------- publish.py
PP = "PUBLIC/publish.py"
t = get(PP); t, n = re.subn(r'\n[ ]*"contrib-checks/pr138/", "contrib-checks/pr140/",[^\n]*', "", t); assert n == 1; files[PP] = t
rep(PP, '                    "contrib-checks/pr132/B/elines_hits.txt",',
    '                    "contrib-checks/pr132/B/elines_hits.txt",\n'
    '                    "contrib-checks/pr138/B/certify591.out", "contrib-checks/pr138/B/upper.out",   # raw outputs, 1.9 MB, 2.1 MB\n'
    '                    "contrib-checks/pr144/B/out/e20k.out", "contrib-checks/pr144/B/out/keyw.txt",   # raw outputs, 1.8 MB, 2.9 MB\n'
    '                    "contrib-checks/pr144/B/out/r20k.out", "contrib-checks/pr144/B/out/cov_all2.txt",   # raw outputs, 1.8 MB, 1.1 MB')
rep(PP, '    ("L7/2026-12-11.md", "L7/2026-12-11.md"), ("L7/2026-12-18.md", "L7/2026-12-18.md"),',
    '    ("L7/2026-12-11.md", "L7/2026-12-11.md"), ("L7/2026-12-18.md", "L7/2026-12-18.md"),\n'
    '    ("L7/PLATFORMS-2026-12-21.md", "L7/PLATFORMS-2026-12-21.md"),   # the report only; its raw web copies are not published')
rep(PP, '    shutil.copy2(SRC / "PUBLIC/OPEN.md", stage / "OPEN.md")\n',
    '    shutil.copy2(SRC / "PUBLIC/OPEN.md", stage / "OPEN.md")\n'
    '    shutil.copy2(SRC / "PUBLIC/RESULTS.md", stage / "RESULTS.md")   # RESULTS-CHECK.md, RESULTS-SOURCES.md, results-check/ stay unpublished\n')

# ---------------------------------------------------------------- LEDGER, JOURNAL
Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| F12S |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.82–C12.85 (pull requests 138–144): `c12_45r`, `c12_46r`, `c12_38` in Lean from six fields (generated ledger files not in the pull requests; referees supplied their own); `c12_65b` from a narrower field; 144 partial, no field. 138, 140, 142 being integrated (INT10, not built or audited); the package stays at 23 hypotheses. Not a Lean proof of #12.** |"; hit += 1
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C2.2 (#2 exact joint counts for a fixed number of tests; C2.1 corrected; not reopened), C1.2 (#1 pair rigidity, Lean), C3.2 (#3 a limit of the Fourier route in the model), C4.1 (#4 OV bound for a relative); all four stay open. Results page `RESULTS.md` for outside readers; platform check: no listed problem matches. Since round 81 about twenty-four agent runs (sixteen referees, the platform check, the page's writer on the larger model and its fact-checker, an integrator, a sampler and a second-kernel replay still running). Usage estimate 28 % / 25 % at 06:10 UTC.** |"; hit += 1
assert hit == 2
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("\n## ") + 1
entry = (f"## {DAY}, {ST} UTC: the user's notes; batch 2026-12-21a, the results page and the platform check recorded (recorder round 82)\n\n"
         f"- **The user's notes of {DAY}** (`DECIDED.md`): no more \"tell Dan\" prompts, for any result; Lean prioritisation is the "
         "director's, and there is no pilot of the Lean layers (the budget goes to new research on the open conjectures; contributed "
         "Lean is checked, integrated and audited as it comes); no second cluster run below 16,000,000 (the package C12.81 stays "
         "where it is; a random 1 % of the bases runs with the second program on the M4 instead, as a search for a defect); "
         "`DECISIONS.md` rewritten to current-state form, and status documents show only the current state from now on (history "
         "stays in EXPERIMENTS and here); the second kernel (lean4export, nanoda, comparator) approved and running.\n"
         "- **Recorded:** C12.82–C12.85, C2.2, C1.2, C3.2, C4.1 (pull requests 138–152, each checked twice; findings posted). "
         "138, 140, 142 are being integrated (INT10, not built or audited); the Lean package stays at 23 hypotheses and "
         "`Remaining10`; not a Lean proof of conjecture 12. Status table: conjecture 2 \"open; assessed, parked\".\n"
         "- **C2.1 corrected in its text:** its judgment that no exact sublinear pair-collision count exists is refuted as literally "
         "worded by pull request 146 (for a fixed number of tests); R1 met only in that weakest sense; conjecture 2 not reopened "
         "(about b simultaneous tests needed; δ ≤ 2^(−k)).\n"
         "- **Results page** `PUBLIC/RESULTS.md` (a summary for outside readers, not a result; written on the larger model, fact-"
         "checked in `PUBLIC/RESULTS-CHECK.md`): published at the repository root as `RESULTS.md`, linked near the top of the README; "
         "its checker's two prerequisites done in `FOR-DAN.md` (the `conj12` bullet of the Lean-statements section brought up to "
         "date; B₀ \"≤\"). `RESULTS-CHECK.md`, `RESULTS-SOURCES.md` and `results-check/` stay unpublished.\n"
         "- **Platform check** (`L7/PLATFORMS-2026-12-21.md`): no platform lists a problem that our results solve; no submission "
         "prepared. The report is published, its raw web copies are not.\n"
         "- **Status documents** brought to the current-state rule where touched this round: the conjecture 1–4 and 12 sections of "
         "both READMEs (one current Lean bullet, one current second-run bullet, \"Where it stands\" without dated stacks), "
         "`OPEN.md` items 1(b), 1(d), 1(e), 2(g), 2(u), 2(x)–(x5), and the `conj12` bullet of `FOR-DAN.md`.\n"
         "- **Referees' rule notes (from their hand-backs):** A146: two processes at once for 14 seconds; B150, B152 (as B132 "
         "earlier): an ssh call moved to the background by the harness with its output under /tmp on ivory; A140: `sleep` inside "
         "ssh calls and one text edit on ivory; A138: two text edits on ivory; B148: a PID file briefly outside its directory; "
         "A148: one probe without `-I`; the platform agent: four pages fetched before reading a no-machines notice, and GitHub "
         "reads through the program's account.\n"
         "- Since round 81 about twenty-four agent runs (sixteen referees, the platform check, the page's writer on the larger "
         "model and its fact-checker, an integrator, a sampler and a second-kernel replay still running). Usage estimate 28 % / "
         "25 % at 06:10 UTC.\n\n")
files[J] = t[:i] + entry + t[i:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
