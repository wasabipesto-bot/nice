import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-21"; USAGE = sys.argv[2]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:80], c); files[p] = t.replace(old, new)
def block(p, start, end, new):
    t = get(p); assert t.count(start) == 1, (p, start[:60], t.count(start)); i = t.index(start); j = t.index(end, i + len(start))
    files[p] = t[:i] + new + t[j:]
def section(p, head):
    t = get(p); i = t.index(head); j = min([x for x in (t.find("\n### ", i + 5), t.find("\n## ", i + 5), t.find("\nLog (newest first):", i + 5)) if x > 0] + [len(t)])
    return t, i, j

E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
TTB = f"""## TB.1 An upper bound on the number of nice numbers in a prime base: the digit tree has at most (b − 2)·∏(b − 2i) nodes at depth k (ours; written, re-proved by one referee; not in Lean) ({DAY} 07:43–08:17 UTC; `AGENDA/AGENDA-2026-12-21.md` line B (i), `AGENDA/CHECK-B.md`, `AGENDA/check-B/`, `AGENDA/treecount.py`, `AGENDA/probe_out_tree.txt`)

- **Statement (the referee's, which the record carries):** "For every prime b ≥ 3 and every 1 ≤ k ≤ (b + 1)/2:
  T_1(b) = b − 2 and T_k(b) ≤ (b − 2)·∏_{{i=1}}^{{k−1}}(b − 2i). Hence the number of nice numbers in a prime base b is at most
  (b − 2)·∏_{{i=1}}^{{L−1}}(b − 2i) = b^L·e^(−c·b + O(1)) = |I_b|·e^(−c·b + β_b·ln b + O(1)), with L = ⌊(b + 3)/5⌋,
  c = ½(0.4 + 0.6·ln 0.6) = 0.0467523…, and β_b = 1/3, 1/2, 2/3, 0 for b ≡ 4, 3, 2, 0 (mod 5) (for b ≡ 1 (mod 5) there is
  nothing to count)." Here T_k(b) = #{{r mod b^k : the low k digits of r² and of r³ are 2k distinct values}}.
- **Proof (three lines):** the digit at position i of (r + t·bⁱ)² is (c + 2r₀t) mod b, a bijection in t when b is odd and
  r₀ a unit, and it must avoid the 2i letters already used; at level 1 the survivors are r₀ ∉ {{0, 1}} (the only place the
  cube digit is used), so every surviving r₀ is a unit. A nice n lies in [0, b^L) and its residue mod b^L is counted by
  T_L, each nice n once.
- **Narrowings by the referee** of the agenda's statement: a range of k is needed (the literal product turns negative for
  some k ≥ (b + 3)/2 while T_k = 0); the product in the corollary runs over 1 ≤ i ≤ L − 1 (one line of the agenda writes
  ∏_{{i<L}}, which with i = 0 is b times larger); "N_b ≈ b^L" is off by b^(−β_b), so the error term against |I_b| is
  O(log b) and one-signed; the cube digit enters at level 1 only.
- **Size:** the bound is above |I_b| (vacuous) at every prime 5 ≤ b ≤ 53 with b ≢ 1 (mod 5), and below it at every such
  prime from 59 to 400 and at 1009 (and for all large b). The exponent is 4.7 % of the heuristic one.
- **Trust:** a three-line proof by the agenda's designer, re-proved by one independent referee ("PROVED, WITH A NARROWER
  STATEMENT"); exact counts at the primes 7 to 37 never exceed it, and no node at a prime base has more than b − 2i
  children; not in Lean (asked for: problem P1 of `PUBLIC/OPEN.md`). New to our record: earlier entries have lower bounds
  on the same tree only (W1 of `PUSH24/III/NOTES.md`, C6E.1).
- **Not proved for composite b or b = 2^m:** the per-node step fails, first at b = 10 (the node r = 82 has 8 children
  against 6) and, among powers of two, at b = 16 (r = 6 has 16 children against 14). Observation: the total bound
  T_k ≤ (b − 2)·∏(b − 2i) held in every count made (every composite b ≤ 36 and b = 39, 40, 45, 49, 64, at every depth
  computed). Open question: does it hold for every b?
- **Data (observation):** T_k divided by the uniform model b^k·∏_{{j<2k}}(1 − j/b) stays between 0.90 and 1.02 at every depth
  computed for the primes 11 to 37 (to full depth at 11, 13, 17, 19, 23).

"""
TAG = f"""## AG.1 Research agenda of 2026-12-21: conjectures 1 to 4 behind one wall, ranked lines A to E with kill criteria, problems P1–P7 posed to the contributor (a plan and judgments, not results) ({DAY} 07:59 UTC; `AGENDA/AGENDA-2026-12-21.md`, by one design agent; its line B checked in `AGENDA/CHECK-B.md`)

- **One wall (a judgment):** conjectures 1 to 4 are all blocked by single-label resolution on the 3L = 0.6·b middle-regime
  output digits (those that depend on both ends of n); its counting face is (H) and its listing face (O) of
  `DAN12/C2/ASSESSMENT.md` §1.2. This morning's contributions (C1.2, C2.2, C3.2, C4.1) map the wall; none moves it.
- **The search at bases 60 to 100:** no line here moves it (measured ceilings on the join ×1.18, ×1.36, ×1.99; CEIL.1,
  BX.2a). Every line is for the mathematics.
- **The lines, ranked, each with a kill criterion fixed in advance:** A, designed roots (the tiling of the alphabet in the
  block-reset construction of conjecture 6; ours, in progress); B, the two ends as theorems (the bound TB.1 and a tail law;
  posed as P1–P3); C, single labels by the product method (posed as P4); D, no further congruence (posed as P6); E, a
  benchmark for the dense-list claim of issue 153 (only when it delivers).
- **Line A's probe is a MODEL** (`AGENDA/lanepack.c`, a model of §7(a) of `C6A/PROOF.md`): it reproduces 5/6 at the canonical
  member; the value 13/15 for other lane counts was found by a model probe and is unchecked; the side conditions of the
  construction were not verified for those members.
- **Discarded, with reasons:** an upper bound from the histogram and pattern laws (sub-exponential only); three runs and
  periodic roots (thin families, cost); small-base or effective versions of the laws (they assert uniformity, prune
  nothing); a cheap necessary condition from a partial view (four rounds; the untested kind is line D); populated relatives
  as calibration of conjecture 1 (done by the conjectures' author); a second nice number by design or lottery (CX stands);
  existence through an L² or sup-norm hypothesis on the histogram torus (restates R4); lower thresholds for the
  digit-sum theorems (watch item, not a line).
- **Trust:** one design agent; line B (i) re-proved by one referee (TB.1); the rest unchecked.

"""
rep(E, HDR, HDR + TTB + TAG)
t = get(E); a = t.index("## CMP.1 "); b_ = t.index("\n## ", a + 5) + 1
files[E] = t[:a] + f"""## CMP.1 A second kernel for our Lean proofs: replay with lean4export and nanoda, two rounds (a verification log) ({DAY} 05:24–06:36 and 07:16–07:26 UTC; eventeo; `TOOLS/CMP/REPORT.md`, `TOOLS/CMP/REPORT-2.md`, each recorded by the director from the replay agent's returned text; helper scripts in `TOOLS/CMP/`; exports on eventeo only)

- **Tools:** lean4export `cd26dd8cde59` and nanoda `7aa17cf6d5ac`, built on eventeo after their sources were read;
  nanoda run with exactly the three axioms permitted.
- **Accepted, each with exactly `propext`, `Classical.choice`, `Quot.sound`:** `F12S.conj12_of_remaining11` (the conjecture
  12 package as it is now, 20 fields; a derivation from hypotheses, not a Lean proof of conjecture 12; round 1 accepted it
  at `Remaining10`); the `LEANC` packages, including the two headline corollaries; `DigitSum.digit_sum_local_limit_pow2_best`;
  `Edge.LLN`, `Edge.E1`; `conj10`; `conj6` (existence); `conj5` (F5, F5B, `F5C.conj5_holds`); `conj7`; `conj12p`, `conj12b`,
  `conj12c`. The 591 `decide +kernel` proofs of `MixedLedger` take nanoda 18.6 s and 134 MiB (Lean: 135 s, 9.4 GiB).
- **Coverage:** with both rounds, the main theorem of every Lean package cited in `PUBLIC/RESULTS.md` has been accepted,
  except the full `Conj6Full.conj6constructive` (52.6 GB of compiled files; its reduction theorem was replayed and accepted).
  That sentence is the director's reading of the two reports; not checked separately: that the names cited for `F12` and
  `F12C` (`F12.conj12_prime`, `F12C.conj12_ge`) are the theorems replayed in round 1, and whether `F12S.propV_holds` lies in
  the closure of the conjecture 12 package's main theorem.
- **Statements:** on every shared declaration, identical with Dan's pinned file. A negative control (one literal of a
  `decide +kernel` certificate changed) was rejected.
- **Comparator:** `leanprover/comparator` was not built; the toolchain's own `lake comparator` accepted the nine
  conjecture theorems on exports.
- **Trust:** one agent; the harness declined its writes of the two reports, which the director wrote from its returned text.

""" + t[b_:]

# ---------------- READMEs and FOR-DAN
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
OLDK = "A second kernel (nanoda) accepted the package's main theorem as it stood at `Remaining10`, and the other conjecture packages, with the three standard axioms (CMP.1)."
NEWK = ("A second kernel (nanoda) accepted the package's main theorem at `Remaining11` and the main theorems of the other "
        "conjecture packages, with the three standard axioms (CMP.1; the full constructive form of conjecture 6 only through "
        "its reduction theorem).")
for p in (P, D, F):
    rep(p, OLDK, NEWK)
WALL = {P: "(a judgment, `AGENDA/AGENDA-2026-12-21.md` §0): conjectures 1 to 4 share one obstruction, single-label resolution on the "
           "3L = 0.6·b middle-regime output digits (those that depend on both ends of n); its counting face is (H) and its "
           "listing face (O) of [`C2/ASSESSMENT.md`](C2/ASSESSMENT.md) §1.2.",
        D: "(a judgment, `AGENDA/AGENDA-2026-12-21.md` §0): conjectures 1 to 4 share one obstruction, single-label resolution on the "
           "3L = 0.6·b middle-regime output digits (those that depend on both ends of n); its counting face is (H) and its "
           "listing face (O) of `DAN12/C2/ASSESSMENT.md` §1.2."}
for p in (P, D):
    for c in (1, 2, 3, 4):
        t, i, j = section(p, f"### Conjecture {c}:"); s = t[i:j]
        a = s.index("- **Status:**"); b_ = s.index("\n- **", a) + 1
        s = s[:b_] + "- **Shared obstruction** " + WALL[p] + "\n" + s[b_:]
        files[p] = t[:i] + s + t[j:]
TBL = ("**An upper bound on the count (TB.1, ours; re-proved by one referee; not in Lean):** for prime b ≥ 3 there are at most "
       "(b − 2)·∏_{i=1}^{L−1}(b − 2i) = b^L·e^(−c·b + O(1)) nice numbers, c = ½(0.4 + 0.6·ln 0.6) = 0.04675…, which is below "
       "|I_b| from the prime 59 on; not proved for composite b or b = 2^m (the per-node step fails first at b = 10, and at 16 "
       "among powers of two), though the total bound held in every count made")
for p in (P, D):
    t, i, j = section(p, "### Conjecture 2:"); s = t[i:j]
    a = s.index("- **Shared obstruction**"); b_ = s.index("\n", a) + 1
    s = s[:b_] + "- " + TBL + ".\n" + s[b_:]
    files[p] = t[:i] + s + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **TB.1, AG.1 recorded; CMP.1 extended**: an upper bound (b − 2)·∏(b − 2i) on the number of nice numbers in a prime base (ours, re-proved by one referee); the agenda (a plan: #1–#4 behind one wall, lines A–E, problems P1–P7 posed); nanoda accepted the #12 package at `Remaining11` (not a Lean proof of #12).\n")
rep(F, "C4.1, F12S.14, CMP.1,", "C4.1, F12S.14, CMP.1, TB.1, AG.1,")

# ---------------- RESULTS.md: one sentence after the definition of Lean
rep("PUBLIC/RESULTS.md", "and its few definitions; as far as we know, only AI agents have.",
    "and its few definitions; as far as we know, only AI agents have. The main theorem of each Lean package cited here was "
    "also accepted by an independent checker (nanoda), except the full constructive form of conjecture 6, where only its "
    "reduction theorem was.")

# ---------------- OPEN.md
PROB = """### Problems posed to the contributor (2026-12-21)

Posed on 2026-12-21 from the research agenda (`AGENDA/AGENDA-2026-12-21.md` §3; order = priority). Claim one as
`claim: P1` etc. Contributions on items 2(x)–(x5) are checked after those on P1–P7.

- **(P1) The tree bound, in Lean.** For prime b ≥ 5 and 1 ≤ k ≤ (b − 1)/2: T_k(b) ≤ (b − 2)·∏_{i=1}^{k−1}(b − 2i). On the
  pinned definitions: for prime b ≥ 5, #{n ∈ I b : n nice} ≤ (b − 2)·∏_{i=1}^{L−1}(b − 2i). Then the best such bound for
  b = 2ᵏ (the square digit is 2-to-1 there and half the residues are even) and for general b. *Done:* the two Lean
  theorems; the 2ᵏ and general forms in writing with exact counts at b = 32 (`PUSH24/III/out_tree_32.txt`). The prime
  case is proved in writing (`EXPERIMENTS.md` TB.1; the referee's statement holds for prime b ≥ 3 and 1 ≤ k ≤ (b + 1)/2):
  a Lean proof of it is asked for. Open question: for composite b and b = 2^m the per-node step fails (first at b = 10;
  at b = 16 among powers of two), while the total bound held in every count made (`AGENDA/CHECK-B.md` §3).
- **(P2) The tail law.** T_k(b) = bᵏ·exp(b·G(2k/b) + o(b)) uniformly in k ≤ (b − 1)/2 for prime b; existence of a
  tail-nice residue for every prime b ≥ 5. Data and the handle: line B (ii), (iii) of the agenda. *Done:* a written
  proof. *Partial credit:* any exponent at k = L above −0.1195 from below (the greedy bound ∏(b − 4i − 1), valid off the
  class r₀ ≡ 2/3) or below −0.0467 from above; tail-nice residues exhibited for every prime up to the largest feasible.
  (G(z) = −z − (1 − z)·ln(1 − z); a tail-nice residue is an r mod b^((b−1)/2) whose square and cube end in b − 1
  distinct digits.)
- **(P3) Both ends.** The same for the leading digits (state the carry convention), and for k + k′ ≤ L the number of
  n ∈ I_b whose 2(k + k′) end letters are distinct: N_b·exp(b·G(2(k + k′)/b) + o(b)). Then the first overlap layers,
  k + k′ = L + o with o fixed, at finite b (the record has small overlaps only through `E3`, b ≥ 2^100).
- **(P4) Single labels.** For any set J of at most b^c labels: the number of roots in which each label of J occurs
  exactly once (more generally with prescribed multiplicities) is (1 + o(1)) times the multinomial model, with c
  explicit; one paragraph on what stops c.
- **(P5) The simple skeleton, sharp.** For the family of `C6A/PROOF.md` §1 with general lane counts: (i) an explicit
  member with D(n) ≥ (13/15 − o(1))·b for b = 2ᵏ, k ≥ k₀; (ii) D(n) ≤ (13/15 + o(1))·b for every member, whatever its
  lane counts and phases; (iii) a member whose exterior digits take (4/5 − o(1))·b distinct values. The table of line A is
  a model's output and may be wrong off the canonical member: side conditions are to be re-derived. *Done:* written,
  with the digit formulas equal to big-integer digits at every used position at two exponents; Lean on `F6A`/`F6X`
  optional.
- **(P6) No further congruence.** For every admissible b ≥ b₀: an integer weighting w of the labels for which
  Σ_{digits of n², n³} w(d) is constant modulo some M on a class of A_b is of the form α + β·d with (b − 1)β ≡ 0;
  exact verification at 12 ≤ b ≤ 32.
- **(P7) Conjecture 1, rigidity sharp.** In Lean: C1.2 with the cutoffs L − 1 and 2L − 2 for every b ≥ 15 with 5 ∤ b
  (written by the referees of pull request 148, not formalised), and the list of bases where one more digit fails.

"""
rep(O, "## 2. Open and unclaimed, nearest first (a judgement)\n\n", "## 2. Open and unclaimed, nearest first (a judgement)\n\n" + PROB)
block(O, "- **(a) Conjecture 12, b − 1 = 8·prime", "- **(b) Conjecture 6, constructive form",
      "- **(a) Conjecture 12: settled; left are Lean ((u), (x)–(x5)) and a reading by a person ((v)).**\n")
for s0, s1 in [("- **(c) Conjecture 12, b − 1 = 2^i·3^j.**", "- **(d) Conjecture 12, the finite range."),
               ("- **(d) Conjecture 12, the finite range.", "- **(e) Conjecture 5."),
               ("- **(k) Explicit constants for the bounded-runs theorem**", "- **(l) A smaller constant"),
               ("- **(l) A smaller constant in the run-growth bound**", "- **(m) Conjecture 12, the cofactors"),
               ("- **(m) Conjecture 12, the cofactors d = 4, 7, 8", "- **(n) Lean for Theorem U"),
               ("- **(r) Conjecture 12, the heavy-smooth forms", "- **(s) A Lean formalisation of the walls"),
               ("- **(t) Sharper thresholds for Corollary 12:**", "- **(u) A Lean proof of the whole chain"),
               ("- **(w) Third recomputations of the ledgers", "- **(x) The 20 remaining hypotheses")]:
    block(O, s0, s1, "")
block(O, "- **(g) Conjectures 1–4.**", "- **(h) Conjecture 6, existence form.**",
      "- **(g) Conjectures 1–4.** Open; by judgment all four stand behind one obstruction (`AGENDA/AGENDA-2026-12-21.md` §§0–1,\n"
      "  the map). Read `DEAD-ENDS.md` §1 first. What is wanted are statements about actual roots or actual lists: results about\n"
      "  methods in a model, and conditional ones, map the obstruction well enough already.\n"
      "  - 1: C1.2 closed every relabelling within label pairs at fixed positions (the pair record of the top digits determines\n"
      "    the root); counts show no penalty in every populated relative, and statistics cannot exclude a few percent. First\n"
      "    open rung: one pair-balanced root in every large base 2ᵏ; then the ratio of two adjacent single-label counts. P7.\n"
      "  - 2: assessed and parked (C2.1). Reopening condition R1 now reads: an exact evaluation for about b simultaneous digit\n"
      "    tests; C2.2 gives exact joint counts for a fixed number k of tests (δ ≤ 2^(−k)), and at base 64 nothing is saved\n"
      "    from 7 tests on. Dense lists: claimed (issue 153, item 1(e)).\n"
      "  - 3: the open core is the exterior clause: the two digit trees produce 2L of the 4L exterior letters, and for the\n"
      "    other 2L there is no lower bound of any kind (not e^(−Cb)·|A_b| for any C, nor one root with all 4L exterior letters\n"
      "    distinct in a large base). The separation clause alone holds for prime powers b ≥ b₀ (C3.1, ineffective); the\n"
      "    Fourier certification of the middle falls below the requested rate in the uniform model (C3.2). P1–P3, P5 (iii).\n"
      "  - 4: Hopcroft-hard for arbitrary lists; under the Orthogonal Vectors conjecture its relative with one fixed forbidden\n"
      "    set has no M^(2−δ) algorithm (C4.1), so an algorithm must use the forced digits or the lists' structure. Dense lists\n"
      "    are claimed (issue 153); a delivered method is priced against the record's benchmark (k certified digits per low\n"
      "    entry for less than b^⌈k/2⌉, `DEAD-ENDS.md` §1).\n")
block(O, "- **(h) Conjecture 6, existence form.**", "- **(i) Conjecture 10.**",
      "- **(h) Conjecture 6, existence form.** Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); on\n"
      "  b = 2ᵏ the designed roots of `C6A/PROOF.md` (its Theorem 7.1) already give θ → 5/6, above 0.7793 there. Remaining:\n"
      "  an explicit threshold for the contributed constants, any of them in Lean, constants above 0.6405 from an explicit\n"
      "  base such as 2^100, and a written, human-readable account of the equidistribution argument that exists in Lean\n"
      "  (`PUSH24/E/edge/`; θ above 0.64053 needs it when the prescribed part of the root is longer than the free part). The\n"
      "  simple skeleton made sharp: P5.\n")
block(O, "- **(d) A replay of the Lean packages through an independent kernel**", "- **(e) Re-verification of published witnesses",
      "- **(d) A replay of the Lean packages through an independent kernel**: done for the main theorem of every package cited\n"
      "  in `RESULTS.md` (CMP.1: nanoda, three standard axioms; the full constructive form of conjecture 6 only through its\n"
      "  reduction theorem). Still wanted: `leanprover/comparator` itself against the pinned statement files.\n")
rep(O, "changes to it in an issue or in a pull request's description. Last update: 2026-12-15.",
    "changes to it in an issue or in a pull request's description.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|2[01]) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------------- publish.py
PP = "PUBLIC/publish.py"
rep(PP, '"AGENDA/", "PUSH24/XII6/run2/sample1pct/",   # in progress',
    '"PUSH24/XII6/run2/sample1pct/",   # in progress (AGENDA/ is not copied except the files listed in COPY)')
rep(PP, '    ("TOOLS/CMP", "TOOLS/CMP"),',
    '    ("TOOLS/CMP", "TOOLS/CMP"),\n'
    '    ("AGENDA/AGENDA-2026-12-21.md", "AGENDA/AGENDA-2026-12-21.md"), ("AGENDA/CHECK-B.md", "AGENDA/CHECK-B.md"),\n'
    '    ("AGENDA/check-B", "AGENDA/check-B"), ("AGENDA/lanepack.c", "AGENDA/lanepack.c"), ("AGENDA/treecount.py", "AGENDA/treecount.py"),\n'
    '    ("AGENDA/probe_out_tree.txt", "AGENDA/probe_out_tree.txt"), ("AGENDA/probe_out_lcm36.txt", "AGENDA/probe_out_lcm36.txt"),\n'
    '    ("AGENDA/probe_out_ext24.txt", "AGENDA/probe_out_ext24.txt"), ("AGENDA/probe_out_q12_firstrun.txt", "AGENDA/probe_out_q12_firstrun.txt"),\n'
    '    ("AGENDA/probe_out_12_12.txt", "AGENDA/probe_out_12_12.txt"),   # the agenda and its check; LINE-A-* and newer files stay out')
rep(PP, '"F12S.14", "CMP.1",', '"F12S.14", "CMP.1", "TB.1", "AG.1",')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: TB.1 (an upper bound (b − 2)·∏(b − 2i) on nice numbers in a prime base; ours, re-proved by one referee; not in Lean; open for composite b); AG.1 (the agenda: a plan and judgments; line A in progress; P1–P7 posed in `OPEN.md`); CMP.1 extended (nanoda accepted the #12 package at `Remaining11`, F5C, the digit-sum headline, Edge). Since round 83: the replay agent's second round, the agenda's designer (larger model; resumed for line A), one referee. Usage estimate {USAGE}.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("\n## ") + 1; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** TB.1 (the tree bound for prime bases, ours, re-proved by one referee with "
    "narrowings; not in Lean; open for composite b), AG.1 (the research agenda, recorded as a plan and judgments; line A's probe is a model; "
    "line A in progress), CMP.1 extended with the replay's second round. `OPEN.md`: problems P1–P7 posed; 2(g), 2(h) rewritten; the finished "
    "conjecture 12 items 2(a), (c), (d), (k), (l), (m), (r), (t), (w) retired into one line; 3(d) now done. `RESULTS.md`: one sentence on the "
    "second kernel. The harness again declined the replay agent's write of its report; the director wrote `TOOLS/CMP/REPORT-2.md` from the "
    "returned text. Since round 83: the replay agent's second round, the agenda's designer (larger model; resumed for line A), one referee. "
    f"Usage estimate {USAGE}.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
