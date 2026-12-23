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
TB5 = f"""## TB.5 Conjecture T at level 3 for the bases 2q, and for 2p² (ours; written; refereed once with an independent recount, repairs applied; the 2p² proof written by the referee and checked once by the author; not in Lean) ({DAY} 17:27, referee 17:47, repairs and the check of the 2p² proof 17:48 UTC; `W2/P1T-LEVEL3.md`, `W2/p1t/level3/`, `W2/REFEREE-P1T3.md`, `W2/p1t3-ref/`, `W2/REFEREE-P1T3-R4.md`)

- **Theorem E** (proved; refereed once, every step checked): for every prime q ≥ 79 and b = 2q, Σ_(r∈R₃(b)) (Lb(r) − 6) ≥ 0,
  hence R₃ is good and T₄(2q) ≤ (2q − 6)·T₃(2q). **Level 3 for b = 2q:** T₄(2q) ≤ (2q − 6)·T₃(2q) for every prime q ≥ 5 (q ≥ 79
  by Theorem E; 5 ≤ q ≤ 73 by exact count, recounted independently by the referee to q = 199, with every inequality of the
  proof checked on data at those 44 primes). With TB.4 (levels 1, 2, 4): T_k(2q) ≤ T₁(2q)·∏_(1≤i<k)(2q − 2i) for k ≤ 5.
- **The method:** the depth-2 PARENTS are flipped (by the translation p ↦ p + 2q², which keeps the letters), and the sibling
  families are bounded as a whole, not node by node; the tight class is the non-special (0,0) family with w₁ = 0, paired
  with its image, which sets the threshold 79 ((q − 79)·n₀₀ + (q − 23)·n₁₁).
- **b = 2p²** (written by the referee, checked once by the author line by line with his own class table and exact counts;
  not in Lean): for every prime p ≥ 13, T₄(2p²) ≤ (2p² − 6)·T₃(2p²) (the threshold from p² − 6p − 73); b = 50, 98, 242 by exact
  count, also 338. So level 3 holds for b = 2p² for every prime p ≥ 5 as well, and with TB.4 (the repaired report's §7):
  T_k(2p²) ≤ T₁(2p²)·∏_(1≤i<k)(2p² − 2i) for k ≤ 5 and every prime p ≥ 5.
- **Corrected judgements:** levels ≥ 5: the parent flip exists at every odd level (also 7) and is missing at every even
  level ≥ 6 (repair R5); the counts as functions of q: T₂(2q), T₃(2q) are not polynomials of degree ≤ 3 (resp. ≤ 4) on any
  residue class of q modulo a divisor of 24 (only what was tested, R6); "not quasi-polynomials" in general is a judgement.
  The author's first judgement on 2q² (an obstruction) was wrong (R4).
- **Not checked by the referee:** the author's programs as code (compared by output); levels ≥ 5; 2p² beyond p = 13 by
  computation.
- Conjecture T stays open in general: at levels ≥ 5 for these bases and at every level for every other composite base that is
  not a prime power.

"""
BX7 = f"""## BX.7 No further congruence: a theorem for every admissible base from 7,022 (ours; written; refereed once with independent exact recomputation, repairs applied; not in Lean; problem P6) ({DAY} 16:35, referee 17:38, repairs 17:39 UTC; `W2/P6-TEMPLATES.md`, `W2/p6b/` (certificate files not published yet), `W2/REFEREE-P6B.md`, `W2/p6b-ref/`)

- **Theorem P6\\*** (the referee's statement as it stands): let b ≥ 2 with b mod 5 ≠ 1, b mod 4 ≠ 3 and K := ⌊(b − 2)/5⌋ ≥ 1,404
  (equivalently b ≥ 7,022; the least such bases per b mod 5 = 2, 3, 4, 0 are 7,022, 7,028, 7,024, 7,025). Then for every r with
  r²(r + 1) ≡ b(b − 1)/2 (mod b − 1) and C = {{n ∈ I_b : n ≡ r (mod b − 1)}}, Λ_C = Λ_triv: BX.6's P6(b, C).
- **Proposition 1:** for every polynomial with nonnegative integer coefficients no cube coefficient is 2 or 5, and the numbers of
  cube coefficients ≡ 1 and ≡ 2 (mod 3) equal those of the coefficients; so every template vector is annihilated by four
  invariants, and the labels 2, 3, 5, 8 never get a pivot.
- **TC\\*:** three explicit families of template pairs (degree ≤ 13, large coefficients, on Sidon supports) give a unitriangular
  set of template vectors for every label t ≥ 9 and t = 4, 6, 7.
- **The slot lemma** with large windows places templates in roots of a given class above the thresholds K ≥ 640, 507 and 1,404;
  the 13-digit absorber never carries.
- **S8\\*:** five explicit vectors of Λ_C (three W-type, two Q-type) have images of determinant of absolute value 3 under the four
  invariants and the digit-sum map; the index-3 lattice is exactly the image of Λ_triv, so the conclusion is Λ_C = Λ_triv and
  not a sublattice.
- **The referee's recomputation:** 12 bases from 7,022 to 25,005 (every residue mod 5 and mod 3), all 68 classes, 11,380 template
  vectors and 340 W/Q vectors, 0 mismatches, determinant −3; the index of the span of all actual vectors exactly b − 1 in all
  classes of 7,022 and 7,029; Proposition 1 on 98,992 polynomials, 0 failures.
- **TC\\* and S8\\* replace the first referee's open pair TC′/S8 faithfully;** TC′ itself stays unproved (S8 is now a corollary for
  b ≥ 7,022).
- **OPEN:** the admissible bases 101 ≤ b ≤ 7,021 (4,152 bases, 29,288 classes), a finite computation. The report's method 2 for
  810 to 3,201 fails at 522 or more of its 1,435 bases (the referee), so no cost estimate for that range is sound. A
  computation for 3,202 to 7,021 has been run and awaits an independent check; no outcome is recorded.
- **Not checked by the referee:** the report's own programs, the class counts, the cost samples, the §9 variant.

"""
Z36 = f"""## Z3.6 The tail law made effective for primes: witnesses to 613 and an explicit theorem from 3·10²³ (ours; written; refereed once with independent exact recomputation, repairs applied; not in Lean; problem P2) ({DAY} 17:27, referee 17:35, repairs 17:36 UTC; `TL/EFFECTIVE.md`, `TL/e/`, `TL/REFEREE-TL.md`, `TL/e-ref/`)

- **A tail-nice residue is NOT a nice number:** it is an r mod b^((b−1)/2) whose square and cube end in b − 1 distinct digits; it
  says nothing about the leading digits, the length or the digit sum.
- **[V] Witnesses:** one tail-nice residue for every prime 5 ≤ b ≤ 613 (110 witnesses, each checked by two independent programs).
  The search cost (ln(nodes) ≈ 1.04·√b − 4.3) is a fit by eye; that the search ends near b ≈ 700 to 800 is a judgement.
- **Theorem** (the referee's statement as it stands): for every prime b ≥ e⁵⁴ (≈ 2.83·10²³; in particular every prime
  b ≥ 3·10²³) and every 1 ≤ k ≤ (b − 1)/2, |T_k(b)/(b^k·(b)₂ₖ/b^(2k)) − 1| ≤ 10⁻⁶; hence T_((b−1)/2)(b) ≥ (1 − 10⁻⁶)·b!/b^((b−1)/2)
  > 0 and a tail-nice residue exists for every such b. Written proof, refereed once, not in Lean.
- **Architecture:** the outside paper's Section 3 (sign trick, block step, centring, equidistribution of the offset), credited to
  the paper, with every constant explicit; the paper itself has no explicit threshold. The centring is exact for primes (the
  referee's proof). The finite part (depths 17 to 1500) is bounded by the referee's exact-integer computation: ≤ 1.366357·10⁻⁷
  (a factor 3.6 below its allowance); the tail beyond depth 1500 ≤ 2.18·10⁻¹⁸.
- **OPEN:** the primes 613 < b < 3·10²³. The method's limit near ln b ≈ 52 is a judgement: ln b > 52.07 by the author's `asym.py`,
  > 52.05 by the referee's float diagnostic.
- **Not checked by the referee:** the search program and the cost table, `energy_check.py`, the numbers for other kernels, the
  paper's Section 3 beyond reading it for faithfulness.

"""
C14 = f"""## C1.4 Conjecture 1 from the conditional existence theorem: the unused alphabet's bias proved, one estimate left (ours; written; refereed once with independent recounts, repairs applied; not in Lean; problem P15) ({DAY} 17:10, referee 17:24, repairs 17:25 UTC; `EX/P15-EXTERIOR.md`, `EX/p15/`, `EX/REFEREE-P15.md`, `EX/p15-ref/`)

- **Theorem P15** (conditional, as the repaired report and the referee state it): let b → ∞ through ℬ = {{2^k : k ≥ 3, 4 ∤ k}}.
  Assume H1 with any fixed K > 1 + 2.2 ln 2, H2, H3⁺ = H3 + the outside paper's §4 (1)–(2) + §10 (1), (1t), as written, and the
  open estimate EXT′ (an aggregated upper bound for the level-one exteriors with one or two repeated labels and their
  atypical-alphabet part) with C₁·64/125 + C₂·256/625 < 96/25. Then Q₁(b) ≤ (b/2)(b/2 − 1)·Q₀(b) for all sufficiently large b ∈ ℬ,
  the inequality of conjecture 1; the threshold is ineffective.
- **New against C1.3:** H4 is PROVED from the paper's §4 (1)–(2) and §8 (1) (C1.3's judgement that the paper gives too little
  there is withdrawn); Q₀ = (1 + o(1))·M₀; the distinct-exterior level-one roots number at most (4/25 + o(1))·M₁; EXT-b is proved
  from §10 (1), (1t); EXT-a and EXT-c are replaced by the one-sided aggregated EXT′. EXT′ follows from EXT-a⁺ (the paper's §4
  (1)–(2) for exteriors with r ≤ 2 prescribed doubled labels, as repaired: e^(o(b)) for lists up to b/20 + 2, a constant C_X for
  |W| ≤ 2); with the repaired constant e^(o(b)) the case of no doubled label is proved.
- **Reading depth:** the added statements were each re-derived once by a line-by-line reader of this program (§4 by H8 with the
  estimates it calls by H27; §10 (1), (1t) by H10 with its repair); a written outside proof, not machine-checked.
- **Recounts:** the referee's own program at b = 8 to 28 and 32: every count equal (|A_32| = 150,656,514; Q₀ = Q₁ = 0 at b = 32;
  Q₁ = 1, Q₀ = 0 at b = 8); the sign identity on 100,750 cases. Only b = 32 of the table lies in ℬ (20–30 are not prime powers); the
  measured constants 0.63–0.91 at the even bases 20–32 are no evidence for the family.
- **Not checked by the referee:** whether the outside Lean development contains §4 (2); the paper's §§2–3 and the pattern versions
  of §§2–4; §10 (1), (1t) themselves (H10 relied on); C1.3's Theorems B and C beyond the places changed; whether Proposition K's
  K > 2.3322 serves the upper bounds; H1.
- **Conditional on H1 (open), and EXT′ is open:** conjecture 1 stays OPEN; no status change.

"""
t = get(E); a = t.index("## TB.4 ")
files[E] = t[:a] + TB5 + BX7 + Z36 + C14 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TB.5, BX.7, Z3.6, C1.4 added above TB.4 (text in the file)", "times": 1, "mech": False})
rep(E, "  as a claim), applied by the author after the report. Open: H4 and EXT (P15).",
       "  as a claim), applied by the author after the report. Open: H4 and EXT (P15). [Superseded 2026-12-23: H4 is proved, see the correction below.]\n"
       f"- **Correction ({DAY} 17:25 UTC, C1.4):** the judgement that the outside paper controls atypical alphabets too little for H4 is\n"
       "  withdrawn: H4 is proved from the paper's §4 (1)–(2) and §8 (1); EXT-b is proved; what remains is the one estimate EXT′ (C1.4).")

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P15) "); b_ = t.index("\n- **(a) Conjecture 12", a); old = t[a:b_]
newP15 = ("- **(P15) The exterior with repeated labels (conjecture 1 beyond H1).** *Proved (C1.4; written, refereed once), the\n"
          "  referee's sentences:* \"Assume the open estimate H1 and the lemma H2 (checked once, not refereed twice), together with the\n"
          "  outside paper's statements §4 (1)–(2), §8 (1), (3a), §10 (1), (1t), (2e), (3e) and §17 (3)–(6) as written (each read line by\n"
          "  line once by this program, not machine-checked), and one further open estimate, EXT′, an aggregated upper bound with\n"
          "  constants C₁·64/125 + C₂·256/625 < 96/25 for level-one exteriors with one or two repeated labels; then conjecture 1 holds for\n"
          "  all sufficiently large b in its pinned family {2^k : k ≥ 3, 4 ∤ k}, with an ineffective threshold. Under the same hypotheses\n"
          "  without EXT′, the large-deviation statement H4 for the unused alphabet follows from the paper's §4 (2), so Q₀ = (1 + o(1))·M₀\n"
          "  and the level-one roots with distinct exterior number at most (4/25 + o(1))·M₁; nothing here is unconditional, and EXT′ is\n"
          "  open.\" *Open:* **EXT′** (as repaired, `EX/P15-EXTERIOR.md` §1): with 𝒫₂ = {({2a, 2c + 1}, {2a + 1, 2c}) : a ≠ c} and\n"
          "  𝒫₁ = {({2a}, {2a + 1, 2c}), ({2c + 1}, {2c, 2a + 1}) : a ≠ c}, there are constants C₁, C₂ ≥ 0 with C₁·64/125 + C₂·256/625 < 96/25\n"
          "  such that, for r = 1, 2, limsup_(b→∞, b∈ℬ) LHS_r(b)/Σ_((R,A)∈𝒫_r) ν(R, A) ≤ C_r, where LHS_r(b) := Σ_((R,A)∈𝒫_r)\n"
          "  [Pr(X^R ∩ {A ⊆ D}) + Λ_b·Pr(X^R ∩ {A ⊆ D} ∩ {bias(D) > ε₁/8})], n uniform on A_b, D the L + r labels absent from the exterior,\n"
          "  X^R the event that each label of R appears exactly twice among the exterior digits and every other at most once, ν(R, A) its\n"
          "  probability with A ⊆ D for independent uniform digits, and ε₁ = H2's constant. A sufficient form is EXT-a⁺ (the paper's\n"
          "  §4 (1)–(2) for exteriors with one or two prescribed doubled labels). An assignment on EXT′ is running; no outcome.\n"
          "  Files: `EX/P15-EXTERIOR.md`, `EX/REFEREE-P15.md`, `EX/C1-CONDITIONAL.md`.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP15, "times": 1, "mech": False})
files[O] = t[:a] + newP15 + t[b_:]
t = get(O); a = t.index("- **(P2) "); b_ = t.index("\n- **(P3)", a); old = t[a:b_]
newP2 = ("- **(P2) The tail law: answered for large prime powers; explicit for primes.** Section 3 of the outside proof of conjecture 3\n"
         "  (zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`; written, checked by our referee, not in Lean;\n"
         "  `Z3/REFEREE-P2.md`), with a one-line extension of ours, gives T_k(b) = bᵏ·(b)₂ₖ/b²ᵏ·(1 + O(b^(−1/2))) uniformly in 1 ≤ k ≤ ⌊b/2⌋\n"
         "  for every prime power b ≥ b₀. *For primes (Z3.6; the referee's sentences):* \"Tail-nice residues (an r mod b^((b−1)/2) whose\n"
         "  square and cube end in b − 1 distinct digits; these are not nice numbers) exist for every prime 5 ≤ b ≤ 613, by computation\n"
         "  (110 witnesses, each checked by two independent programs). For every prime b ≥ 3·10²³ a written proof (refereed once, not in\n"
         "  Lean), which makes every constant explicit along the architecture of Section 3 of the outside proof of conjecture 3, gives\n"
         "  |T_k(b)/(b^k(b)₂ₖ/b^(2k)) − 1| ≤ 10⁻⁶ for all 1 ≤ k ≤ (b − 1)/2 and hence a tail-nice residue; the primes 613 < b < 3·10²³\n"
         "  remain open.\" *Open:* those primes; for prime powers that are not primes an explicit b₀ (the explicit theorem covers primes\n"
         "  only; the outside constants give ln b₀ in the thousands).")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP2, "times": 1, "mech": False})
files[O] = t[:a] + newP2 + t[b_:]
t = get(O); a = t.index("- **(P6) "); b_ = t.index("\n- **(P7)", a); old = t[a:b_]
newP6 = ("- **(P6) No further congruence.** For every admissible b ≥ b₀ and every root class C of A_b (n ≡ r mod b − 1): an integer\n"
         "  weighting w of the labels for which Σ_{digits of n², n³} w(d) is constant modulo some M on C is of the form α + β·d with\n"
         "  (b − 1)β ≡ 0. *Proved and verified (BX.6, BX.7), the referee's sentences:* \"For every admissible base b ≥ 7,022 and every\n"
         "  root class, the digit histogram of n² and n³ carries no congruence beyond the digit sum mod b − 1 (P6); this rests on a\n"
         "  written proof by explicit polynomial templates, refereed once by an agent of this program with independent exact\n"
         "  recomputation, and is not formalised in Lean. P6 is verified by computation for every admissible 12 ≤ b ≤ 100 and fails\n"
         "  below 12 (the classes are too small); the admissible bases 101 ≤ b ≤ 7,021 (4,152 bases, 29,288 classes) remain open, a\n"
         "  finite computation\" (a computation for 3,202 to 7,021 has been run and awaits an independent check; method 2 of the report\n"
         "  for 810 to 3,201 fails at 522 or more bases). *Open:* that finite range.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP6, "times": 1, "mech": False})
files[O] = t[:a] + newP6 + t[b_:]
rep(O, " The\n  sufficient open statement for level 3 of 2q is in `W2/REFEREE-P1T.md`. Also open: the prime-power bound in Lean.",
       "\n  *Level 3 (TB.5):* \"Level 3 of Conjecture T, T₄(b) ≤ (b − 6)·T₃(b), holds for every base b = 2q with q ≥ 5 prime (ours: a written\n"
       "  proof for q ≥ 79, refereed once, not in Lean; exact counts for 5 ≤ q ≤ 73, recounted independently to q ≤ 199), so\n"
       "  T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for k ≤ 5\"; for b = 2p² the referee wrote a proof for p ≥ 13 (exact counts at p = 5, 7, 11),\n"
       "  checked once by the author, not in Lean, so the same holds for b = 2p², p ≥ 5 prime. \"Conjecture T remains open at every level\n"
       "  i ≥ 5 for these bases and at every level for every other composite base that is not a prime power.\" Also open: the\n"
       "  prime-power bound in Lean.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "Two further statements, H4 (the unused alphabet's bias) and EXT (exteriors with one or two repeated labels, constant C_X < 25/6), would give conjecture 1 ([`OPEN.md`](OPEN.md) P15).",
        "**C1.4** (ours; written, refereed once): under H1 and H2, with the outside paper's statements as written, the large-deviation statement H4 for the unused alphabet follows from the paper's §4 (2), so Q₀ = (1 + o(1))·M₀ and the level-one roots with distinct exterior number at most (4/25 + o(1))·M₁; with one further open estimate, EXT′ (an aggregated upper bound for level-one exteriors with one or two repeated labels), conjecture 1 would follow for all sufficiently large b in its pinned family ([`OPEN.md`](OPEN.md) P15). Nothing here is unconditional.")
rep(RD, "for b = 2q and b = 2q² (q ≥ 5 prime) it is proved at the levels 1, 2 and 4, so that T_3(b) ≤ T_1(b)(b − 2)(b − 4) there (TB.4, ours; written, refereed once).",
        "for b = 2q and b = 2q² (q ≥ 5 prime) it is proved at the levels 1, 2, 3 and 4, so that T_k(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) for k ≤ 5 there (TB.4, TB.5, ours; written, each proof checked once; the level-3 proof for 2q² written by a referee and checked by the author).")

# ---------- DEAD-ENDS (current state) ----------
D = "PUBLIC/DEAD-ENDS.md"
rep(D, "  Q₀ ≥ (1 − o(1))·M₀, and with one large-deviation statement H4 also Q₀ ~ M₀. Conjecture 1 additionally needs Q₁ ≤ (4 − δ)·M₁.",
       "  Q₀ ≥ (1 − o(1))·M₀, and with the large-deviation statement H4 (proved from the paper's §4 (2), C1.4) also Q₀ ~ M₀. Conjecture 1\n  additionally needs Q₁ ≤ (4 − δ)·M₁.")
rep(D, "The route stops at EXT, an exterior count with one\n  or two prescribed coincidences with §10 (2e)/(3e) on those events, and at H4, because the paper controls atypical alphabets\n  only to O(b^(−A₀)) against a projection loss e^(Θ(b log log b/log b)). With both, conjecture 1 follows for C_X < 25/6\n  (Theorem C; `OPEN.md` P15).",
       "The route stops at one estimate, EXT′, an aggregated upper\n  count for exteriors with one or two prescribed coincidences (C1.4; H4 and the comparison part EXT-b are proved); with it,\n  conjecture 1 follows on the family (`OPEN.md` P15).")
rep(D, "What survives: templates with coefficients up to 2 (labels 9–81 covered by degree 8) and the open\n  statements TC′ and S8 (`OPEN.md` P6; `W2/P6-CONGRUENCE.md` §5).",
       "What works instead: templates with large coefficients on Sidon supports, with five explicit vectors for the labels 2, 3,\n  5, 8, prove P6 for every admissible b ≥ 7,022 (BX.7); every cube-only template misses those four labels (`OPEN.md` P6;\n  `W2/P6-CONGRUENCE.md` §5, `W2/P6-TEMPLATES.md` §2).")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"F12S/design7-work/", "F12S/DESIGN-ROUND7.md", "F12S/BRIEF-LEG7.md",   # the Lean line of 2026-12-23, still running',
        '"F12S/design7-work/", "F12S/DESIGN-ROUND7.md", "F12S/BRIEF-LEG7.md", "F12S/r7-work/",   # the Lean line of 2026-12-23, still running\n'
        '                    "W2/p6b/cert_", "W2/p6b/parta", "W2/p6b/RUNNING", "W2/p6b-ref/cert",   # P6 certificates and the running gap work, until verified\n'
        '                    "EX/p16", "EX/P16-EXT.md", "EX/REFEREE-P16.md", "EX/q10", "EX/Q-CUBES-TWOSIDED.md", "TL/BRIEF.md",   # running or unrefereed', log=False)
rep(PP, '    ("W2/P12-MOMENT.md", "W2/P12-MOMENT.md"),',
    '    ("EX/P15-EXTERIOR.md", "EX/P15-EXTERIOR.md"), ("EX/REFEREE-P15.md", "EX/REFEREE-P15.md"), ("EX/p15", "EX/p15"), ("EX/p15-ref", "EX/p15-ref"),\n'
    '    ("TL/EFFECTIVE.md", "TL/EFFECTIVE.md"), ("TL/REFEREE-TL.md", "TL/REFEREE-TL.md"), ("TL/e", "TL/e"), ("TL/e-ref", "TL/e-ref"),   # never TL/BRIEF.md\n'
    '    ("W2/P6-TEMPLATES.md", "W2/P6-TEMPLATES.md"), ("W2/REFEREE-P6B.md", "W2/REFEREE-P6B.md"), ("W2/p6b", "W2/p6b"), ("W2/p6b-ref", "W2/p6b-ref"),   # cert_ files excluded until verified\n'
    '    ("W2/P1T-LEVEL3.md", "W2/P1T-LEVEL3.md"), ("W2/REFEREE-P1T3.md", "W2/REFEREE-P1T3.md"), ("W2/REFEREE-P1T3-R4.md", "W2/REFEREE-P1T3-R4.md"), ("W2/p1t3-ref", "W2/p1t3-ref"),   # W2/p1t/level3 comes with W2/p1t\n'
    '    ("W2/P12-MOMENT.md", "W2/P12-MOMENT.md"),', log=False)
rep(PP, '"MB.2", "TB.4",', '"MB.2", "TB.4", "C1.4", "Z3.6", "BX.7", "TB.5",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C1.4 (conjecture 1 conditional: H4 proved, one estimate EXT′ open), Z3.6 (tail law explicit for primes from "
            "3·10²³; witnesses to 613; gap open), BX.7 (P6 proved for every admissible b ≥ 7,022; 101–7,021 open, a run for 3,202–7,021 awaits its check), "
            "TB.5 (Conjecture T level 3 for 2q and 2p²) recorded; P1, P2, P6, P15 rewritten; no status changes. Subagent tokens: not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 96):** round 95 published at 17:18 UTC and synced at 17:19 UTC. The Lean line: round 6 "
    "(target `c12_69`): legs 9 and 11 in by 17:39 UTC; the design's gap found there (J3 not provable from the frozen `Ledger69`) decided by a fifth "
    "ledger field `lines_cover` (`Ledger69'`), guarded by `1 ≤ cap` after builder B found three cap-0 survivors not of the form (1, −N) (17:47 UTC); "
    "seven frozen statements corrected under primed names (A5, D3, D4, E3, E4, J1 `row_sound'`, H1 `fixed_line'`); the 22 retests proved by the "
    "kernel (`decide +kernel`, 19.7 s each, 7.9 GB peak per file of four, smallest margin 2.660·10⁻³ by float estimate). Round 7 (target `c12_63i`, "
    "derived from `c12_67` and `c12_68`, which stay hypotheses): the design handed in at 17:44 UTC (about 11 legs, about 12 minutes of kernel "
    "time), builders E and F launched. No hypothesis discharged; the package remains a Lean check of the assembly from 20 hypotheses, not a "
    "Lean proof of conjecture 12; nothing of rounds 6 and 7 is published. Recorded: C1.4, Z3.6, BX.7 (the computation below 7,022 not recorded "
    "as a result; its certificate files not published), TB.5.\n\n") + t[j+1:]

# mechanical edits on the new reports
B = "brief 2 of line EX (not published)"
fs = ["EX/P15-EXTERIOR.md","EX/REFEREE-P15.md","TL/EFFECTIVE.md","TL/REFEREE-TL.md","W2/P6-TEMPLATES.md","W2/REFEREE-P6B.md","W2/P1T-LEVEL3.md","W2/REFEREE-P1T3.md","W2/REFEREE-P1T3-R4.md"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/RESULTS.md`","`RESULTS.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`W2/BRIEF.md`","the wave-2 brief (not published)"),("`TL/BRIEF.md`","the brief of line TL (not published)"),
         ("the read-only clone `2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`","the read-only clone, `paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof`"),
         ("`2026-11-external/dan-1214/conjectures/lean/NicenessConjectures/Basic.lean`","`conjectures/lean/NicenessConjectures/Basic.lean` of a local clone of `github.com/danstoyell/nice_numbers_research`")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r96_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
