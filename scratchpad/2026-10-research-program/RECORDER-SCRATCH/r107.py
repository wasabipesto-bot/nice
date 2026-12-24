import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
SL4 = f"""## SL.4 Single labels prescribed once: the count is within 7·b^(−δ/2) of the model for up to b^(1/3−δ) labels, and the averaged statement (TBA) holds with the constant 6 (ours; a written proof; refereed once, two defects in the size conditions found by the referee and repaired, the repaired places read again by the referee; not in Lean; problem P4) ({DAY} 04:02–06:21 UTC, referee to 06:39 UTC with its confirmation of the repairs, a remark of §4.4 corrected by the director at 06:41 UTC; `W3/P4-TBA.md`, `W3/pa/`, `W3/REFEREE-P4-TBA.md` (its final table, section "Confirmation of the repairs", is the authority), `W3/pa-ref/`)

- **Corollary U4** (proved as stated): for every δ ∈ (0, 1/3) there is an effective b₅(δ) such that for every b ≥ b₅(δ) with b mod 5 ≠ 1
  (composite b: also 6^ω(b) ≤ b^(δ/2), 14·3^ω(b) ≤ b^δ, as in Corollary B1) and every J with |J| ≤ b^(1/3−δ):
  |#E(J, 1_J)/(#I_b·P_b(1_J)) − 1| ≤ 7b^(−δ/2). The upper bound is new (Theorem U4); the lower bound is the record's Corollary B1 (SL.1).
- **Theorem U4** (proved as stated, under (S₄) (i)–(viii); (viii), μ* ≥ ε/3, is the repair of defect 1). **Theorem TBA** (proved as
  stated, for b ≥ b₆(δ)), and **"(TBA) of P4T §5.1 holds with C_A = 6", for b ≥ b_A(δ)** (proved as stated). **Proposition 5.1**: its
  first display under (S₄) (i)–(viii) and "≤ 3b^(−δ/2)·P_b(1_J) for b ≥ b₅(δ)" proved as stated; the weighted form after it is [J],
  not proved and not used. Also proved as stated: Lemma AC with Remark (M), Lemma AC′, the marks (ψ1)–(ψ4), Proposition X′ (on line
  E's Proposition X), Lemma ME with its Claim, Lemma EN, Lemma TOP-k′, Lemma TOP-low, Lemma PL with its addendum.
- **The two defects** (found by the referee, repaired, the repairs confirmed): (1) (S₄) did not give μ* > 0: the referee's
  counterexample to Theorem U4 as first written (b = 2^(10^14 + 1), δ = 2.46·10⁻¹³, an integer q near b^(1/3−δ): (S₄)(i)–(vii) true,
  μ* = −2.4931·10⁻⁵); it lies below b₅(δ), so Corollary U4 was not touched. (2) (S₅) was false for small q (its clause ρ₂′ ≤ ρ₂ fails
  for q = 1..6 to 1..39 at δ = 0.3 to 0.05) and was not what the proof of Theorem TBA uses; replaced by its two uses and by the two
  conditions (B1), (B2) of b₆(δ).
- **What it rests on** (the referee): the record's lemmas taken with their referees' verdicts: line E's Lemmas B, F, Proposition X (its
  proof read, not re-derived), Lemma 1.1 and D3, D4 (`PUSH24/E/PROOF.md`, `LEAN610/BLUEPRINT-6.md`; `PUSH24/E/CHECK.md`: correct, with
  its remark G1); Lemma W, Lemma G, Lemma LOW, Lemma TOP and Corollary B1 (`W2/P4-SINGLE-LABELS.md`, refereed); Lemma TOP-k
  (`W2/P4T2-BAND-JOINT.md`, refereed); (TBA) and Theorem S (`W2/P4T-TOP-BAND.md`, refereed); two Lean statements, `invTop` and
  `linear_sum_bound` (`LEANC/weyl-top/`, audited), whose source the referee read. "No open hypothesis"; "Nothing is used more strongly
  than it is stated and refereed."
- **The computations** [computed, the referee's `W3/pa-ref/`]: exact chains of the exponents and constants (Lemma AC from the Lean
  exponents, the sizes of §4.4 and §5.3; "all equal to the text"); toy-size tests of two mechanisms (Lemma AC at toy size; the
  mechanism of Lemma ME at b = 6), which support only the shape: the lemmas are empty below X = 2^226 and b = 2^100. No numerical test
  of Theorem U4 or Theorem TBA. The author's table of §3.5 is recorded as a table only.
- **The thresholds** are effective, not numbers. The referee's computed sizes: (S₄) holds on a grid of q from log₂ b = 24.07/δ on
  (δ ≤ 0.2); the conditions of §5.3 and b_A from log₂ b = 1090, 2110, 7657, 30813 at δ = 0.3, 0.2, 0.1, 0.05. In the corrected form,
  b₅(δ) = exp(O(δ⁻¹ ln(1/δ) + (1 − 3δ)⁻¹)) (a remark, not a numbered statement).
- **Not covered by the referee:** the weighted form after Proposition 5.1; the Lean build (not re-run; its audit relied on); the
  thresholds b₅, b₆ beyond grids of q and a few δ; any numerical test of Theorem U4 or Theorem TBA themselves.
- **Open after this** (the author's §6): the same two-sided count for b^(1/3−δ) < |J| ≤ b^(1/2−δ) (the author's (N), the narrowest
  open statement; the exponent 1/3 comes from three losses of the method, each with a named repair, none done); multiplicities ≥ 2
  ((BM)). The outside Lean proof of conjecture 1 neither contains nor implies (TBA) (the author's §9).
- **Conjectures 1, 2, 4:** no claim about the existence of nice numbers; conjecture 4 stays open.

"""
TB12 = f"""## TB.12 The product bound of Conjecture T for b = 2q at every depth for every prime 5 ≤ q ≤ 61, hence, with TB.11, for EVERY prime q ≥ 5 (ours; a written proof plus exact integers per prime; refereed once, the integers recounted by the referee's own program; not in Lean) ({DAY} 05:35–06:13 UTC, referee 06:15–06:43 UTC; `W3/P1T-SMALL-PRIMES.md`, `W3/pt2/`, `W3/REFEREE-P1T-SMALL-PRIMES.md`, `W3/pt2-ref/`)

- **Theorem 3** (the referee: "proved, resting on Proposition H [P] and the 5 + 3 integers per prime [C] counted by three programs"):
  T_k(2q) ≤ T_1(2q)·∏_(1≤i<k)(2q − 2i) for every prime 5 ≤ q ≤ 61 and every 1 ≤ k ≤ q (for k > q both sides vanish). **Corollary 4**
  (follows from Theorem 3 and TB.11's Theorem 1): the product bound for b = 2q at every depth for every prime q ≥ 5; at q = 47, 53, 59,
  61 both proofs apply.
- **The verdicts:** Lemma D (a), (b) (including the node-dependent mixed pattern) and Proposition H: proved as stated, no error and no
  gap; the §2.3 table (144 integers, 16 primes) confirmed exactly by the referee's own program; B°_k ≤ T_1·P_k for 5 ≤ k ≤ q
  confirmed exactly at all 16 primes. Largest ratio B°_k/(T_1P_k) at the nine primes 13 to 43 (rounded up): 0.9198, 0.8815, 0.8711,
  0.8721, 0.8923, 0.8937, 0.9081, 0.9183, 0.9165, each at k = q; least room at q = 61 (0.9416) and, among the nine, q = 13 and 41
  (about 8 %).
- **What it rests on** (the referee's §7): written proof: Lemma D and Proposition H, with P1T Lemma 1, Lemma 2, Lemma 3′ (a), (b) and
  Theorem C from the refereed record (Theorem C used only at 2m + 3 ≤ j ≤ k − 1 < q); exact computation: per prime the eight
  integers T_1 … T_4, U_4, |X_(4,1)| … |X_(4,4)|, counted by three programs with no shared code (the author's `tally.c` and `cert.py`,
  the referee's `rref.c`; for q ≤ 17 also TB.11's referee's `rt.c`), and the exact evaluation of B°_k ≤ T_1P_k by two programs (the
  author's `hybrid.py`/`cert_check.py`, the referee's `beval.py`); nothing in Lean. Proposition H was also tested part by part
  against exact full trees (b = 10, 14, 22, 26; 596 comparisons, 0 parts below the true count).
- **The level-by-level inequality T_(i+1) ≤ (b − 2i)·T_i is NOT part of this entry**, except at b = 26, where the full exact tree is
  counted: T_1 … T_13 = 22, 477, 8,501, 124,182, 1,460,388, 13,485,392, 94,382,112, 479,208,297, 1,658,857,420, 3,572,862,338,
  4,122,356,277, 1,902,776,240, 146,416,039. By the referee's table: T_1, T_2 from the record and three programs (rt.c, ptree,
  rref), T_3, T_4 also from tally.c and cert.py; T_5 … T_8 from the record and three programs; T_9 from three programs (rt.c, ptree,
  rref); T_10 … T_13 from two (ptree, rref); the 90 class sizes of depth ≤ 12 equal. So at b = 26 the product bound and
  T_(i+1) ≤ (b − 2i)T_i for 1 ≤ i ≤ 12 hold by two independent counts.
- **Lemmas V, W, W4** (unit nodes; the twin rule and the rule mod 4): proved as stated (full reading). Theorem 3 does not use them.
  The author's computed remark (§3.4, floating point, not refereed numerically): with W4 the accounting (4.1) of TB.11 closes at eight
  of the nine primes and fails at q = 13. §3.4 is not part of this entry.
- **Not covered** (the referee): P1T Lemma 2, Lemma 3′, Theorem C and TB.11's Theorem 1 not re-derived; the author's per-node tests
  (`wtest.c`, `xcheck.py`) not re-run, `acc41.py` and the figures of §3.4 not re-evaluated, §4's cost estimates for q ≥ 17 not
  checked; no second referee of §2.
- **Open:** the per-level form (Conjecture T itself) for 2q outside the computed ranges; 2q² beyond level 4; other composite bases.
  Nothing is claimed about nice numbers; no status of the twelve conjectures changes.

"""
t = get(E); a = t.index("## TB.11 ")
files[E] = t[:a] + SL4 + TB12 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "SL.4, TB.12 added above TB.11", "times": 1})
t = get(E); i = t.index("## TB.11 "); j = t.index("- **Open:** the product bound at q = 13, 17,", i); k = t.index("\n- **", j + 5)
old = t[j:k]; new = old + f" [Superseded {DAY} by TB.12: the product bound holds at every depth for every prime 5 ≤ q ≤ 61, so for every prime q ≥ 5.]"
files[E] = t[:j] + new + t[k:]
LOG.append({"file": E, "line": t[:j].count("\n")+1, "old": old, "new": new, "times": 1})
SUPT = f" [Superseded {DAY} by SL.4: (TBA) holds with C_A = 6 for every q ≤ b^(1/3−δ), b ≥ b_A(δ).]"
rep(E, "  remains, the edge moment bound (BM). (TBA) and (TB*) are well posed and OPEN.",
       "  remains, the edge moment bound (BM). (TBA) and (TB*) are well posed and OPEN." + SUPT)
rep(E, "- **Open:** \"(TBA) for c₁(ln b)³/ln ln b ≤ |J| ≤ b^(1/3−δ) (the narrowest open statement), and for multiplicities ≥ 2 also (BM).\"",
       "- **Open:** \"(TBA) for c₁(ln b)³/ln ln b ≤ |J| ≤ b^(1/3−δ) (the narrowest open statement), and for multiplicities ≥ 2 also (BM).\"" + SUPT)

# OPEN P4
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P4) Single labels"); b_ = t.index("\n- **(P5)", a); old = t[a:b_]
newP4 = ("- **(P4) Single labels: two-sided for up to b^(1/3−δ) labels prescribed once; (TBA) proved.** For a set J of labels and\n"
         "  prescribed multiplicities, the number of roots in which each label of J occurs as prescribed, against the multinomial model.\n"
         "  *State:* for labels prescribed once (SL.4; written, refereed once, repairs confirmed by the referee, not in Lean): for every\n"
         "  δ ∈ (0, 1/3) and b ≥ b₅(δ) (effective) with b mod 5 ≠ 1, every J with |J| ≤ b^(1/3−δ) has\n"
         "  |#E(J, 1_J)/(#I_b·P_b(1_J)) − 1| ≤ 7b^(−δ/2), and the averaged top-band statement (TBA) holds with C_A = 6 for b ≥ b_A(δ). It\n"
         "  rests on the record's refereed lemmas (line E's, checked once; SL.1–SL.3's) and two audited Lean statements; no open\n"
         "  hypothesis. The lower bound for prescribed multiplicities, #E(J, m) ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for M ≤ b^(1/3−δ), is SL.1's;\n"
         "  for bounded multiplicities ≥ 2 the ratio lies in [1 − 2ε, 1 + 5ε] for M ≤ ε·log₃ b (SL.1). *Open:* the same two-sided count for\n"
         "  b^(1/3−δ) < |J| ≤ b^(1/2−δ) (the narrowest open statement of `W3/P4-TBA.md` §6; the exponent 1/3 comes from three losses of the\n"
         "  method, each with a named repair, none done); multiplicities ≥ 2 beyond SL.1 (the edge moment bound (BM)). Nothing moves for\n"
         "  conjectures 1, 2, 4. Files: `W2/P4-SINGLE-LABELS.md`, `W2/P4T-TOP-BAND.md`, `W2/P4T2-BAND-JOINT.md`, `W3/P4-TBA.md`.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP4, "times": 1})
files[O] = t[:a] + newP4 + t[b_:]
# OPEN P1
rep(O, "writing); the exact product for 2q, q ≥ 47 (in writing).**", "writing); the exact product for every 2q, q ≥ 5 prime (in writing).**")
rep(O, "at q = 61, k = 7; the record's exact count at level 3 under the depths 4 and 5 for 47 ≤ q ≤ 73); for q = 5, 7, 11 the bound holds at\n  every depth by exact counts.",
       "at q = 61, k = 7; the record's exact count at level 3 under the depths 4 and 5 for 47 ≤ q ≤ 73); and for every prime 5 ≤ q ≤ 61 (TB.12;\n"
       "  written, refereed once, not in Lean): Proposition H with five exact integers per prime, counted by three programs, so the product\n"
       "  bound holds at every depth for every prime q ≥ 5.")
rep(O, "*Open:* the product bound at q = 13, 17, 19, 23, 29, 31, 37, 41, 43 for depths 6 to q;\n  level 5", "*Open:* level 5")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# README
RM = "PUBLIC/README.md"
rep(RM, "refereed once, not in Lean) and for q = 5, 7, 11 by exact counts; it is open at q = 13 to 43 for depths 6 to q.",
        "refereed once, not in Lean) and for every prime 5 ≤ q ≤ 61 (TB.12, ours; written proof plus exact integers per prime, refereed once, not in Lean), so for every prime q ≥ 5.")

# DEAD-ENDS
D = "PUBLIC/DEAD-ENDS.md"
rep(D, "(d) Nothing in the record implies (TB) or (TBA):\n  line E's E3 conditions only",
       "(d) Nothing in the record before SL.4 implied (TB) or (TBA) (SL.4 proves (TBA) by another route: marks on the top positions and a\n  ladder in the top discard):\n  line E's E3 conditions only")

# publish.py
PP = "PUBLIC/publish.py"
rep(PP, '"W3/P4-TBA", "W3/pa", "W3/REFEREE-P4-TBA", "W3/P1T-SMALL-PRIMES", "W3/pt2", "Z12/",',
        '"W3/REFEREE-C4-PROVE", "W3/TL-2Q", "W3/tl2q", "Z12/",', log=False)
rep(PP, '("W3/pt-ref", "W3/pt-ref"),   # TB.11 (the rest of W3/ is not copied)',
        '("W3/pt-ref", "W3/pt-ref"),   # TB.11 (the rest of W3/ is not copied)\n'
        '    ("W3/P4-TBA.md", "W3/P4-TBA.md"), ("W3/REFEREE-P4-TBA.md", "W3/REFEREE-P4-TBA.md"), ("W3/pa", "W3/pa"), ("W3/pa-ref", "W3/pa-ref"),   # SL.4\n'
        '    ("W3/P1T-SMALL-PRIMES.md", "W3/P1T-SMALL-PRIMES.md"), ("W3/REFEREE-P1T-SMALL-PRIMES.md", "W3/REFEREE-P1T-SMALL-PRIMES.md"), ("W3/pt2", "W3/pt2"), ("W3/pt2-ref", "W3/pt2-ref"),   # TB.12', log=False)
rep(PP, '"Z12.1", "TB.11",', '"Z12.1", "TB.11", "SL.4", "TB.12",', log=False)

# LEDGER JOURNAL PLAN
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: SL.4 (single labels once: two-sided to b^(1/3−δ); (TBA) with C_A = 6; written, refereed once, "
            "repairs confirmed); TB.12 (product bound for 2q at every depth for 5 ≤ q ≤ 61, so for every prime q ≥ 5; written + exact integers, "
            "refereed once); P1, P4, README tree clause, DEAD-ENDS (d) updated; C4.3 not recorded (not ready). Nothing moves for the twelve.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 107):** round 106 published (`cbcc309`) and synced. SL.4 recorded (single labels "
    "prescribed once: two-sided count up to b^(1/3−δ) labels and (TBA) with C_A = 6; written, refereed once, repairs confirmed); TB.12 recorded "
    "(the product bound of Conjecture T for 2q at every depth for every prime 5 ≤ q ≤ 61, so with TB.11 for every prime q ≥ 5). C4.3 not "
    "recorded (its referee's final word is not in).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 107 done).** SL.4 and TB.12 recorded; C4.3 not (not ready); OPEN.md P1, P4; README tree clause; DEAD-ENDS\n"
    "  (d); superseded notes in TB.11, SL.2, SL.3; log `RECORDER-SCRATCH/clerk-2026-12-24e.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r107_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
