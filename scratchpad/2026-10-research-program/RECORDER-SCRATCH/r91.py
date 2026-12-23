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

H3NOW = ("§§8 and 10 read line by line by one reader each (EX.4; one repair of substance in §10, R1, which the paper's own "
         "method supplies); five estimates they call (§2's real mixing estimate, §3's offset energy bound, §4.2's use of §2 "
         "beyond its stated range, §6's equidistribution step, §7's smoothing cost) read but not re-derived")
L1SCOPE = ("ℓ¹ methods cannot reach H1 as stated (arbitrary bounded factors at the other positions, a positive proportion of "
           "flat positions): a single-digit function of flatness F has Fourier ℓ¹ mass ≥ 1/F, and quadratic phases have "
           "exactly √b; the pure case (all other factors equal to 1) with few flat positions is a separate matter, under check")

# ---------- EXPERIMENTS ----------
E = "EXPERIMENTS.md"
EX4 = f"""## EX.4 The outside paper's Sections 8 and 10 read line by line (hypothesis H3 of EX.3): quotations match, every numbered step correct, one repair of substance in §10 (one reader per section, by reading and re-derivation) ({DAY} 14:55 and 14:58 UTC; `EX/H3-SECTION8.md`, `EX/h8/`, `EX/H3-SECTION10.md`, `EX/h10/`)

- **Quotations:** §8 (1), §8 (3a), §10 (2e) and §10 (3e) as `EX/CONDITIONAL.md` quotes them match the paper, hypotheses and
  uniformities included ((3e) as quoted is a special case of the paper's and equals its §17 (2)); the consequence
  Pr(D ∈ 𝒟 | X) = 1 − O(b^(−A₀)) drawn from (3a) is correct.
- **Section 8:** every numbered step correct as written (one count loose, harmless; two points of §8.4 (2a) written out by
  the reader); the calls §7 (1), §6 (1), §5 (1), §4 (1), (2) re-derived; the possible circularity between §5's guard length
  and §4's inclusion constant is not one (§4's constant depends only on the fixed depths). Exact identities checked by
  computation; exhaustive small-base counts (b = 13 to 32) contradict nothing and cannot test the asymptotic regime
  (b^(−1/9) is 0.68 at b = 32).
- **Section 10:** every numbered step correct, with repair R1: in the smoothing step the boundary exponential sums are
  said to be exp(−ω(b)), which is not enough when E is as large as N^(10⁻⁹) (allowed in (1t) and (3e), used by §17's shells);
  the explicit Weyl bounds of the paper's Section 7 method give the needed ≪ E^(−2). R2 (the class-character coefficient
  sum is ≤ b − 1, not 1) is cosmetic. The reader supplied the details of the sketch's §§4–5. 37 exact checks pass
  (`EX/h10/checks.py`).
- **Limits:** one reader per section; in §10 the details supplied for §§4–5 have no second reader. Read but not
  re-derived: §2's real mixing estimate, §3's offset energy bound, §7's smoothing cost, §4.2's use of §2 beyond its stated
  range, §6's equidistribution step (order of magnitude only). Unread: §§9, 11–16, and §17's own proofs beyond what earlier
  readers did. Nothing here is in Lean for prime powers.
- **H3's standing now:** {H3NOW}. §17 (3), (5) and the proofs of (4), (6) as in EX.3.

"""
EX5 = f"""## EX.5 The literature on digit functions along squares and cubes, read against H1: a survey with four facts proved in the report, no result on H1 (one agent, by reading; no computation) ({DAY} 14:58 UTC; `EX/Q-LITERATURE.md`)

- **What was read, and how deeply** (the report's §1 table): 21 items, at depths from "full" (Drmota–Mauduit–Rivat 2011
  §§2–3; Adamczewski–Drmota–Müllner 2022 §§7–8; the window step of Drmota–Mauduit–Rivat's paper on squares) to
  "statements", "abstract" or "secondary" (known only through another paper's quotation). Not obtained: Mauduit–Rivat
  2009 and Mauduit–Rivat 2018 (the squares paper, the key one for route 1), and Swaenepoel's papers; the degree-lowering
  content of Peluse and Peluse–Prendiville is from memory.
- **Answer:** no published method gives H1 or Lemma Q for cubes, and none gives Lemma Q for squares with the base growing.
- **Facts proved in the report, not refereed:** (P1) bounded factors reduce to unimodular ones; (P2) products of
  single-digit functions have the carry property with constant 1, uniformly in the base, and their Fourier property on a
  window is the product of H1's F over the flat positions in it; (P3) a single-digit function of flatness F has Fourier ℓ¹
  mass ≥ 1/F, and quadratic phases have exactly √b; (P5) for squares the alternating sum over the four shifted values is the
  constant 2rs′, for cubes it is 6rs′n + const, and after two van der Corput steps the cube window is longer than n.
- **Verdict per method:** {L1SCOPE}. The sup-norm (L∞) method along squares (Mauduit–Rivat 2018; Adamczewski–Drmota–Müllner
  2022, Theorem 8.5) is the one published method of the right kind; it breaks for cubes at the named step (P5). Gowers-norm
  routes are excluded by EX.1.
- **Ranked routes** (four): a uniform re-proof of the squares method; for cubes, a linearisation followed by an averaged-slope
  L² lemma; control of the cube's twisted box by its nonlinearity (degree lowering); a carry-free test bed over F_p[t].
  Routes 1 and 3 are separate assignments; no outcome is recorded here.

"""
C13 = f"""## C1.3 Conjecture 1 against the conditional existence theorem: what H1 gives and what conjecture 1 still needs (ours; written, refereed once, six repairs applied; not in Lean) ({DAY} 14:58, referee 15:08, repairs applied 15:11 UTC; `EX/C1-CONDITIONAL.md`, `EX/c1h/`, `EX/REFEREE-C1H.md`, `EX/c1h-ref/`)

- **The statement:** the pinned Lean statement and definitions read and restated (ℬ = {{2^k : k ≥ 3, 4 ∤ k}}, Q_j = roots whose
  word is pair-balanced at level j, M₀ = (b − 1)·b!/b^b·|A_b|, M₁ = (m(m − 1)/4)·M₀, m = b/2). Conjecture 1 says
  Q₁/Q₀ ≤ 4·M₁/M₀: at most a fourfold penalty against the model.
- **What H1 gives:** with H2 and H3 (EX.3) the lower bound Q₀ ≥ (1 − o(1))·M₀, but not the upper bound for Q₁ that
  conjecture 1 needs: about 87 % of level-one roots have one or two repeated labels in the exterior (model shares 0.4608 and
  0.4096), and the outside paper counts only distinct exteriors.
- **Proved as conditional statements:** Lemma M (H2 for arrangements of multisets with at most two doubled labels);
  Theorem B (under H1–H3 and a new hypothesis H4, a large-deviation bound for the unused alphabet's bias: Q₀ = (1 + o(1))·M₀,
  and the level-one roots with distinct exterior number at most (4/25 + o(1))·M₁); Theorem C (under H1–H4 and a new exterior
  count EXT with constant C_X < 25/6: conjecture 1). In the uniform model C_X = 1.
- **Proposition R** (no H1; to the standard of the paper's Theorem 1, which rests on the same dense estimate): on typical
  alphabets an exterior-distinct root whose middle leaves the unused alphabet at exactly one position is completed at the
  fair rate p/(L(1 − p)).
- **Exact counts, two independent programs:** b = 8: |A_b| = 2, Q₀ = 0, Q₁ = 1 (so "sufficiently large" is needed);
  b = 10: |A_b| = 24, Q₀ = 1 (n = 69), Q₁ = 1 (n = 63); b = 12: |A_b| = 33, Q₀ = Q₁ = 0; b = 32: |A_b| = 150,656,514,
  Q₀ = Q₁ = 0 (pair-balanced roots only at levels 3, 3, 4, 4, 4, 6; agrees with C1.1, which counts (n, n²)). The referee also
  reproduced b = 14, 18, 20.
- **On existence (the referee's corrected wording):** conjecture 1 gives no information at a base where Q₁ = 0; a
  derivation of existence from it also needs Q₁(b) > 0 for all large b in the family, which is open.
- **Checked by:** one independent referee: nothing wrong; Lemma M and Theorems B and C proved as conditional statements;
  Proposition R proved to the standard stated; all counts reproduced; six repairs (R1, R2 cosmetic; R3 a claim about
  existence that was labelled proved and is not; R4 EXT-b's uniformity written out; R5 a label; R6 a judgement that read
  as a claim), applied by the author after the report. Open: H4 and EXT (P15).

"""
S231 = f"""## S23.1 New ideas for the search itself: none above an order of magnitude (one agent; arithmetic on the record's measured costs; no experiment run) ({DAY} 14:54 UTC; `S23/DESIGN.md`, `S23/s1/`)

- **Verdict:** no idea changes the search by an order of magnitude at bases 60 to 70, and none changes which bases are
  reachable; nothing ranked.
- **What ×10 is worth** (arithmetic on the cost-probability curve and measured middle-out costs): each further live base
  costs ×5 to ×12 more in odds per card-year; ×10 buys about one more base, +λ ≈ 3·10⁻⁴ to 1.9·10⁻³.
- **Thirteen directions dropped**, each with its nearest earlier item: obstructions from residues, ends, parity and
  quadratic residues; further congruences (mod (b − 1)², b + 1, b² + b + 1, b^r ± 1, per-power digit sums); exact counting or
  sampling without listing; a search organised around the cube's middle digits or designed roots; lattices, Coppersmith,
  p-adic lifting; SAT and ILP; testing fewer pairs; testing 64 of 65 digits at base 65; near misses as a stopping signal;
  shared work across bases; re-searching single-pass bases; Grover; compute sourcing.
- **A sketch, unchecked:** the conditions on n mod b − 1, on n mod b^k and on the leading digits are jointly independent
  (CRT and scale separation), so a new empty base must come from the middle digits or a global identity.
- **Side item:** the public cost curve still prices bases past 64 with the old stride model (LEDGER).

"""
t = get(E); a = t.index("## EX.3 ")
files[E] = t[:a] + S231 + C13 + EX5 + EX4 + t[a:]
LOG.append({"file": E, "line": a, "old": "(none)", "new": "EX.4, EX.5, C1.3, S23.1 added above EX.3 (text in the file)", "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
rep(O, "§17 (3), (5) and the proofs of (4), (6), read line by line\n  here; §8 (1), §8 (3a), §10 (2e) and §10 (3e), read once here, not line by line; none is in Lean for prime powers.",
       "§17 (3), (5) and the proofs of (4), (6), read line by line\n  here; " + H3NOW + "; none is in Lean for prime powers.")
rep(O, "H1 cannot be proved by the outside\n  paper's dense estimate (EX.1); exact tests at b ≤ 29 show no resonance. Also open: a line-by-line reading (or Lean) of the\n  paper's §§8 and 10; effective thresholds.",
       "H1 cannot be proved by the outside\n  paper's dense estimate (EX.1); exact tests at b ≤ 29 show no resonance. Methods (EX.5): " + L1SCOPE +
       ". The sup-norm method along squares is the one published method of the right kind; it breaks for cubes at a named step (after two\n  van der Corput steps the cube window is longer than n, and the alternating sum over four shifted cubes is 6rs′n + const, not\n  constant). Also open: a re-derivation of the five estimates above and second readers for §§8 and 10; effective thresholds.")
P15 = ("- **(P15) The exterior with repeated labels (conjecture 1 beyond H1).** Under H1–H3 the conditional theorem gives\n"
       "  Q₀ ≥ (1 − o(1))·M₀ (M₀ = (b − 1)·b!/b^b·|A_b|, M₁ = (m(m − 1)/4)·M₀), but conjecture 1 also needs Q₁ ≤ (4 − δ)·M₁, and about 87 % of\n"
       "  level-one roots have one or two repeated exterior labels, which the outside paper does not count (C1.3). Two statements close\n"
       "  the gap. **H4:** for every fixed ε > 0, Λ_b·Pr(bias(D) > ε | X) → 0 as b → ∞ through admissible prime powers (D the unused\n"
       "  alphabet, bias(D) = max_(1≤h<b)|mean_(d∈D) e(hd/b)|, log Λ_b = O(b log log b/log b) the projection loss of EX.3). **EXT:** for\n"
       "  R ⊆ [b] with |R| = r ∈ {1, 2}, let X^R be the event that each label of R appears exactly twice among the b − L exterior digits\n"
       "  and every other label at most once, D the L + r labels absent from the exterior, and ν(R, A) the probability of\n"
       "  X^R ∩ {A ⊆ D} for b − L independent uniform digits; there is a constant C_X such that, uniformly over r ∈ {1, 2}, R and |A| = 2:\n"
       "  (EXT-a) Pr(X^R ∩ {A ⊆ D}) ≤ (C_X + o(1))·ν(R, A); (EXT-b) for every w ∈ [.01L, .03L] and every test 0 ≤ Ψ ≤ 1 of (D, W) with\n"
       "  |D| = L + r, E[1_(X^R)Ψ(D, W)] = E[1_(X^R)Ψ(D, W*)] + e^(−ω(b)), uniformly in r, R, w and Ψ, and for e^b ≤ E ≤ N^(10⁻⁹) and\n"
       "  H(κ) > E^50000, |E[1_(X^R)Φ(D, V)e(κM/A)]| ≤ b^(O(1))4^b/E with the O(1) uniform in r, R; (EXT-c) Λ_b·Pr(X^R ∩ {A ⊆ D} ∩\n"
       "  {bias(D) > ε}) = o(ν(R, A)) for every fixed ε > 0. With H1–H3 they give conjecture 1 when C_X < 25/6 (Theorem C; C_X = 1 in\n"
       "  the uniform model). *Kill criterion* (from the report's dead-end paragraph): the route stops if no exterior count with one\n"
       "  or two prescribed coincidences, with §10 (2e)/(3e) on those events, can be had (EXT), or if atypical alphabets cannot be\n"
       "  controlled beyond the paper's O(b^(−A₀)) against the projection loss e^(Θ(b log log b/log b)) (H4). Files: `EX/C1-CONDITIONAL.md`,\n"
       "  `EX/REFEREE-C1H.md`.\n")
t = get(O); a = t.index("- **(P14) "); b_ = t.index("\n- **", a + 5) + 1
files[O] = t[:b_] + P15 + t[b_:]
LOG.append({"file": O, "line": t[:b_].count("\n") + 1, "old": "(none)", "new": "P15 added after P14 (text in the file)", "times": 1, "mech": False})
rep(O, "P13 and P14 on 2026-12-23 from the\nreadings of the outside proof of conjecture 3 (`Z3/`). Claim one as `claim: P1` etc. Contributions on items 2(x)–(x5) are checked after those on P1–P14.",
       "P13 and P14 on 2026-12-23 from the\nreadings of the outside proof of conjecture 3 (`Z3/`), P15 the same day from `EX/`. Claim one as `claim: P1` etc. Contributions on items 2(x)–(x5) are checked after those on P1–P15.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "(in large prime-power bases existence is reduced, conditionally (written proof, refereed once, resting on an outside written proof), to one open analytic statement, Lemma F′",
        "(in large prime-power bases existence is reduced, conditionally (written proof, refereed once, resting on an outside written proof whose Sections 8 and 10 were read line by line here, one reader each), to one open analytic statement, Lemma F′")
rep(RD, "- **Open:** the conjecture is a statement for large b = 2ᵏ; the counts at bases 30 and 32 (C8.1, C1.1) show no penalty, and a few percent is not excluded.",
        "- **Against the conditional existence theorem:** **C1.3 (ours; written, refereed once, six repairs applied; not in Lean):** the open statement H1 of that theorem, with its other two hypotheses, gives the lower bound Q₀ ≥ (1 − o(1))·M₀ but not the upper bound for Q₁, because about 87 % of level-one roots repeat an exterior label and the outside proof counts only distinct exteriors. Two further statements, H4 (the unused alphabet's bias) and EXT (exteriors with one or two repeated labels, constant C_X < 25/6), would give conjecture 1 ([`OPEN.md`](OPEN.md) P15). Exact counts by two programs: b = 8 has Q₀ = 0, Q₁ = 1 (so \"sufficiently large\" is needed); b = 10 has Q₀ = Q₁ = 1; b = 12 and b = 32 have Q₀ = Q₁ = 0, where the conjecture says nothing.\n"
        "- **Open:** the conjecture is a statement for large b = 2ᵏ; the counts at bases 30 and 32 (C8.1, C1.1) show no penalty, and a few percent is not excluded.")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
S23P = ("- [J] **New ideas for the search itself (S23.1).** Thirteen directions were examined against the record and dropped, none\n"
        "  above an order of magnitude at bases 60 to 70: obstructions from residues, ends, parity and quadratic residues; further\n"
        "  congruences (mod (b − 1)², b + 1, b² + b + 1, b^r ± 1, per-power digit sums); exact counting or sampling without listing; a\n"
        "  search around the cube's middle digits or designed roots; lattices, Coppersmith, p-adic lifting; SAT and ILP; testing fewer\n"
        "  pairs; testing 64 of 65 digits at base 65; near misses as a stopping signal; shared work across bases; re-searching\n"
        "  single-pass bases; Grover; compute sourcing. A factor of ten buys about one more base (`S23/DESIGN.md`).\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", S23P + "## 2. Building a nice or nearly nice root instead of searching", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §1)", "new": "S23.1 paragraph added", "times": 1, "mech": False})
QD = ("- [P, proved in the report, not refereed; R] **ℓ¹ methods for H1 and Lemma Q** (Mauduit–Rivat 2009; Drmota–Mauduit–Rivat\n"
      "  2011; Drmota–Müllner–Rivat 2026; Maynard's large-base theorems; Drmota–Rivat 2025; our digit-sum theorem). They bound a\n"
      "  Fourier ℓ¹ sum of the digit window against an exponential-sum saving and need ℓ¹ ≤ b^η per digit with η small. For\n"
      "  unimodular φ, ℓ¹(φ̂) ≥ 1/F(φ) (Parseval), and quadratic phases have ℓ¹ = √b exactly, so these methods cannot reach H1 as\n"
      "  stated (arbitrary bounded factors at the other positions, a positive proportion of flat positions); the condition fails by\n"
      "  a constant in the exponent, not by a log. The pure case (all other factors equal to 1) with few flat positions is a separate\n"
      "  matter, under check (EX.5).\n"
      "- [P, proved in the report, not refereed; R] **Mauduit–Rivat's L∞ squares method (2018) transferred to cubes as it stands.**\n"
      "  For cubes no shift r ≥ 1 leaves the digits below position 2L − 2 alone ((n + r)³ − n³ ≥ 3b^(2L−2)·r), and the bottom cut is at\n"
      "  most L. Two van der Corput truncations leave a window longer than n (for shifts r ≥ b^(ρ−1), ρ ≥ 4: length ≥ L + ρ − 3), which\n"
      "  the sum over n cannot equidistribute, and the box defect 6rs′n varies with n. Every published cube method pays for this with\n"
      "  ℓ¹ (large bases) or with iterated elimination ending in a Gowers norm of order 4(L + 1) (Spiegelhofer); both are out of\n"
      "  reach for quadratic digit phases (EX.1, EX.5).\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", QD + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §3b)", "new": "two paragraphs of EX/Q-LITERATURE.md §7 added, with the ℓ¹ scope", "times": 1, "mech": False})
rep(D, "## 5. Conjectures 1 and 8: shortfalls that turned out not to be there, and one that is undecided",
       "## 5. Conjectures 1 and 8: shortfalls that turned out not to be there; conjecture 1 from H1")
rep(D, "- **Undecided:** the last step at base 30 is 2.1σ below the edge model (866 exact hits against 926.9). The\n  base-32 count (`C1/`) is running to decide whether that is a penalty of a few percent or a fluctuation.\n",
       "- **The last step at base 30** is 2.1σ below the edge model (866 exact hits against 926.9). [M] At base 32 there is no\n  deficit at the level measured: 1,640 against 1,594.03 (1.0288 ± 0.0247); pooled with base 30, 0.9941 ± 0.0200 (C1.1, `C1/`).\n"
       "- [P, conditional; refereed once] **Conjecture 1 from H1 (C1.3).** H1 with H2 and the outside paper's §§8, 10, 17 gives\n"
       "  Q₀ ≥ (1 − o(1))·M₀, and with one large-deviation statement H4 also Q₀ ~ M₀. Conjecture 1 additionally needs Q₁ ≤ (4 − δ)·M₁.\n"
       "  The comparison is two-sided, but it lives on the exterior-distinct event X, and level-one roots with distinct exterior are\n"
       "  only about 13 % of Q₁ in the model (at most 4/25 of M₁ by Theorem B). The other 87 % have one or two repeated labels in the\n"
       "  exterior, and no statement of the outside paper counts such exteriors. The route stops at EXT, an exterior count with one\n"
       "  or two prescribed coincidences with §10 (2e)/(3e) on those events, and at H4, because the paper controls atypical alphabets\n"
       "  only to O(b^(−A₀)) against a projection loss e^(Θ(b log log b/log b)). With both, conjecture 1 follows for C_X < 25/6\n"
       "  (Theorem C; `OPEN.md` P15). Conjecture 1 gives no information at a base where Q₁ = 0 (Q₁(32) = Q₀(32) = 0, verified);\n"
       "  deriving existence from it also needs Q₁(b) > 0 for all large b in the family, which is open (`EX/C1-CONDITIONAL.md`).\n")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '("EX/LEMMA2-SECOND.md", "EX/LEMMA2-SECOND.md"), ("EX/e", "EX/e"),   # line EX (not BRIEF.md)',
    '("EX/LEMMA2-SECOND.md", "EX/LEMMA2-SECOND.md"), ("EX/e", "EX/e"),\n'
    '    ("EX/H3-SECTION8.md", "EX/H3-SECTION8.md"), ("EX/h8", "EX/h8"), ("EX/H3-SECTION10.md", "EX/H3-SECTION10.md"), ("EX/h10", "EX/h10"),\n'
    '    ("EX/Q-LITERATURE.md", "EX/Q-LITERATURE.md"), ("EX/C1-CONDITIONAL.md", "EX/C1-CONDITIONAL.md"), ("EX/REFEREE-C1H.md", "EX/REFEREE-C1H.md"),\n'
    '    ("EX/c1h", "EX/c1h"), ("EX/c1h-ref", "EX/c1h-ref"),   # line EX (not BRIEF*.md; never EX/q1/ (downloaded papers); binaries qcount, qref skipped)\n'
    '    ("S23/DESIGN.md", "S23/DESIGN.md"), ("S23/s1", "S23/s1"),   # new ideas for the search (not BRIEF.md)', log=False)
rep(PP, '"AG.3", "EX.1", "EX.2", "EX.3",', '"AG.3", "EX.1", "EX.2", "EX.3", "EX.4", "EX.5", "C1.3", "S23.1",', log=False)

# ---------- mechanical edits in the reports ----------
ZC = "a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md`"
DC = "a local clone of `github.com/danstoyell/nice_numbers_research`, `conjectures/lean/NicenessConjectures/Statements.lean`"
for p, o, n_ in [
    ("EX/C1-CONDITIONAL.md", "the read-only clone\n`2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`", "the read-only clone, " + ZC),
    ("EX/C1-CONDITIONAL.md", "`2026-11-external/dan-1214/conjectures/lean/NicenessConjectures/Statements.lean`", DC),
    ("EX/REFEREE-C1H.md", "the read-only clone\n`2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`", "the read-only clone, " + ZC),
    ("EX/REFEREE-C1H.md", "`2026-11-external/dan-1214/conjectures/lean/NicenessConjectures/Statements.lean`", DC),
    ("EX/H3-SECTION8.md", "the read-only clone `2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`", "the read-only clone, " + ZC),
    ("EX/H3-SECTION10.md", "read-only clone `2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`", "read-only clone, " + ZC),
    ("S23/DESIGN.md", "The user tabled N2", "The maintainer tabled N2"),
    ("S23/DESIGN.md", "The user ruled out", "The maintainer ruled out"),
    ("EX/Q-LITERATURE.md", "(`PUBLIC/DEAD-ENDS.md` §7)", "(`DEAD-ENDS.md` §7)"),
]:
    t = get(p)
    if o not in t:
        # tolerate the variant without the line break
        o2 = o.replace("\n", " ")
        assert o2 in t, (p, o[:60]); o = o2
    rep(p, o, n_, mech=True)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: EX.4 (the outside paper's §§8 and 10 read line by line, one reader each; one repair in §10; five called estimates read, not re-derived), EX.5 (literature against H1: no method gives H1; four facts proved in the report, not refereed), C1.3 (conjecture 1 needs H4 and EXT beyond H1–H3; refereed once, six repairs), S23.1 (no search idea above ×10) recorded; P13 updated, P15 added. Subagent tokens: not given to the recorder.** |"; hit += 1
    if l.startswith("| L19 |"):
        lines[i] = l + "\n| S23a | Re-price the public cost-probability curve past base 64 from the measured middle-out costs (it still uses the old stride model there; S23.1) | bookkeeping | open, not this week; changes the chart's statement of what is reachable, not the odds |"; hit += 1
assert hit == 2; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 91):** the holiday window (the user's message of 14:13 UTC: usage counts half until "
    "2027-01-04, a continuous relay to the user's reset, and the wish to use the newest model). That model's safeguards stopped every agent "
    "launched on it (21 in three attempts); the director then rerouted the work to the previous model without asking, stopped that "
    "within a minute, and put the question to the user, who chose the previous model as the fallback (`DECIDED.md`). Wave 1 relaunched at "
    "14:43 UTC; the M4 counting rule (a niced-process count that always printed 0) corrected at 15:10 UTC. Recorded: EX.4 (§§8 and 10 of the "
    "outside paper read line by line), EX.5 (literature against H1), C1.3 (conjecture 1 needs H4 and EXT beyond H1; P15), S23.1 (no search "
    "idea above an order of magnitude). Not yet recorded: `W2/C24-ASSESSMENT.md` (with its referee).\n\n") + t[j+1:]

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r91_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
