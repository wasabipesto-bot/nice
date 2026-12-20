import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-20"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

OLDWEAK_RE = re.compile(r"\(i\) the computations of C12\.16 for b − 1 = 3P.*?the bound of C12\.68, not those\)")
LEAN_SENT = ("the assembly of the chain is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.3): `conj12_of_remaining : Remaining → "
             "Niceness.conj12` derives Dan's statement, imported unchanged, from 17 recorded results taken as hypotheses, with "
             "Proposition V and C12.70 proved there; this is not a Lean proof of conjecture 12, and seven of the 17 hypotheses "
             "(the runs C12.1, C12.9, C12.44, and C12.15's Theorem E, C12.16, C12.13, the certificate of C12.65) contain "
             "computations that the designer judges beyond Lean's kernel, with parts of C12.37 and C12.59 too")
WEAK = ("Still weak: (i) below 16,000,000 everything rests on the exact runs, above all C12.44, one cluster run with partial "
        "re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with C12.1 (two programs) "
        "and C12.9 (one program, 5,309 bases re-run independently) below 10⁶; (ii) the whole is not in Lean (only its "
        "assembly is, and that is not a Lean proof of conjecture 12) and has not been read by a person; (iii) the monotonicity "
        "of the XII13 inequalities beyond their thresholds was spot-checked only (spot points to 10¹²). Strengthened since "
        "2026-12-19: the 3P computations of C12.16 (range A, the bridge and X₂) re-run in full by an independent program; its "
        "thresholds recomputed in rigorous interval arithmetic; the ledgers of C12.64, C12.66 and C12.67 recomputed a third "
        "time by fresh programs; the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)")
BASES = ("every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 (C12.1, C12.9, C12.44; the bases b ≡ 1 (mod 5) by Proposition V)")
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
          + BASES + "; every contributed step checked at least twice by independent AI referees; the chain read a third time "
          "as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; " + LEAN_SENT + "; separately every b ≥ 10^5,592,406 + 1 in "
          "Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the "
          "contributor Lumen (pull requests 60–106) on top of this program's XII-series. " + WEAK + ".")
CORR_BASES = (f"[Correction {DAY}: the exact runs C12.1, C12.9 and C12.44 covered every base 2 ≤ b ≤ 16,000,000 with b mod 5 ≠ 1 "
              "and no other base was skipped; the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).]")
REC73 = ("**C12.73 (2026-12-20, contributed by Lumen, pull request 108):** for every prime 1,890,000 ≤ P < 200,000,000 every "
         "digit of base 8P + 1 outside 𝒦₈ has J, K < 0.5994·P; with C12.30, (O8) of XII14 §6 holds for every prime P ≥ P₀(8). "
         "A: computed part verified in full by its own program (the contributor's program had no clean full run), written "
         "reduction proved; B: not refuted. Not needed for conjecture 12 (`contrib/lumen/o8/`).")
REC_C3 = ("**C3.1 (2026-12-20, contributed by Lumen, pull request 110; A: proved, with the gaps filled; B: proved as stated):** "
          "for every prime power b ≥ b₀ (ineffective; the proof's scales need at least log b > 3.5·10⁸) with b mod 5 ≠ 1, "
          "at least exp(−0.624b)·|A_b| roots have no middle letter in the exterior: the separation requirement of conjecture 3 "
          "alone, at more than the requested count. **Conjecture 3 stays open**: exterior distinctness jointly with separation "
          "is not shown (only about 2s ≈ 0.4b low letters are distinct); A remarks, as a model estimate and not a proof, that "
          "this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85) (`contrib/lumen/full-separation/`).")
REC_C102 = ("**C10.2 (2026-12-20, contributed by Lumen, pull request 112; both referees: proved, with the gaps filled):** in every "
            "large base b ≢ 1 (mod 5), the joint estimate, the interval local limit and the balanced-histogram law for the digits "
            "of n² and n³, uniformly in the residue class; asymptotic only (ineffective; no threshold may be quoted). C10's "
            "dyadic Lemma 6.2 fails in general bases and is replaced by a correct dichotomy (`contrib/lumen/interval-law/`).")
REC_C103 = ("**C10.3 (2026-12-20, contributed by Lumen, pull request 114; both referees: proved as stated):** conjecture 10's "
            "written cutoff lowered from k = 36369 to k = 353 at c = 0.79 (b = 2^k, 4 ∤ k); 353 is exactly the cutoff of this "
            "argument; nothing changes for the Lean theorem. Claim 115 (Lumen: a Lean proof of its §2) is open "
            "(`contrib/lumen/half-353/`).")

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
TF3 = f"""## F12S.3 Conjecture 12 in Lean: two of the 19 hypotheses of the assembly discharged, Proposition V (`propV_holds`) and the three residual triples (`c12_70_holds`), giving `conj12_of_remaining : Remaining → Niceness.conj12` with 17 hypotheses; audited CLEAN. This is not a Lean proof of conjecture 12 (2026-12-20 02:59–03:33 UTC; eventeo; `F12S/DESIGN-DISCHARGE.md`, `F12S/conj12s/`, `F12S/conj12s/AUDIT-DISCHARGE.md`, `F12S/conj12s-audit2/`)

- **What it is:** `F12S.propV_holds : ∀ b n, 2 ≤ b → 5 ∣ b − 1 ∨ (b − 1) % 4 = 2 → ¬Niceness.Nice b n` (Proposition V, XII14
  §5, `F12S/PropV.lean`, 161 lines, `NOTES-V.md`) and `F12S.C70.c12_70_holds` (C12.70's local statement in its ends form,
  from the contributed engines of pull request 104, `placed`, `translate8`, `shortTranslate8`, copied byte-identically into
  `F12S/conj12s/Lumen/`, with a bridge and the shape exhaustion proved here, `NOTES-C70.md`); hence
  `F12S.conj12_of_remaining : F12S.Remaining → Niceness.conj12`, where `Remaining` is the 17 other fields of `Inputs`.
- **Audit** (`AUDIT-DISCHARGE.md`, an independent auditor): **CLEAN**. Standard axioms only (`propext`,
  `Classical.choice`, `Quot.sound`); each discharged theorem's type is Expr-equal to its field, and each of the 17 fields of
  `Remaining` is Expr-equal to the field of the same name; rebuilt from sha256-identical sources. Remarks: the synthesis of
  104 §5 is not in this discharge; each copied contributed file keeps its contributor's header line (byte identity).
- **Not a Lean proof of conjecture 12:** the 17 remaining hypotheses are recorded results taken as true. By the designer's
  inventory (`F12S/DESIGN.md` §5), seven of them contain computations judged beyond Lean's kernel (`c12_1`, `c12_9`,
  `c12_44`, `c12_15E`, `c12_16`, `c12_13`, `c12_65b`), and `c12_37` and `c12_59` contain such parts too.
- **Trust:** Lean, audited (statements and discharges); the hypotheses carry the labels of their records.

"""
TF2 = f"""## F12S.2 Conjecture 12 in Lean as an ASSEMBLY: `conj12_of_inputs : Inputs → Niceness.conj12`, from 19 hypotheses, one per recorded result; Dan's statement imported byte-identically; audited CLEAN WITH REMARKS. This is not a Lean proof of conjecture 12 (2026-12-20 02:41–03:07 UTC; eventeo; `F12S/conj12s/`, `F12S/conj12s/AUDIT.md`, `F12S/conj12s-audit/`)

- **What it is:** the package `F12S/conj12s/` proves `F12S.conj12_of_inputs : F12S.Inputs → Niceness.conj12`, where `Inputs`
  is 19 hypotheses, each the statement of one recorded result (Proposition V, C12.1, C12.9, C12.44, C12.15 Theorem E,
  C12.16, C12.13, C12.32, C12.34, C12.37, C12.64, C12.65 (a) and (b), C12.67, C12.68, C12.69, C12.70, C12.59, C12.63) and
  `Niceness.conj12` is Dan's declaration compiled from files sha256-identical to his repository's. The joints between the
  records (ranges, conversions, the endpoints x = 0 and x = m) are proved in Lean (`NOTES-X.md`, `NOTES-Y.md`).
- **Audit** (`AUDIT.md`, an independent auditor who wrote none of it): **CLEAN WITH REMARKS**. Axioms `propext`,
  `Classical.choice`, `Quot.sound` only; no `sorry`; all 19 fields used, each where its hypotheses hold. Remarks (none
  affects soundness): `c12_70` takes Q : ℕ (weaker, harmless); `c12_59`'s premise covers x = 0, m, paid for by the proved
  `endpoints`; the K(m) convention has no effect; two deprecation warnings.
- **Statement audit** (`F12S/AUDIT-STATEMENTS.md`): no field is stronger than its record; eleven state their record exactly,
  seven are weaker in a harmless way; no field vacuous. Two corrections to the record came out of it: C12.66's wording
  (corrected under C12.66) and the bases of the runs below 16,000,000 (notes under C12.1, C12.9, C12.44).
- **Not a Lean proof of conjecture 12:** the 19 records are hypotheses, none proved in Lean here; two were discharged
  afterwards (F12S.3).
- **Trust:** Lean, audited; the hypotheses carry the labels of their records.

"""
TF1 = """## F12S.1 Conjecture 12 in Lean: the design of the assembly and an independent audit of its statements (2026-12-20 02:23–02:50 UTC; eventeo and the M4; `F12S/DESIGN.md`, `F12S/AUDIT-STATEMENTS.md`, `F12S/audit-z/`)

- **Design** (`DESIGN.md`, one designer): every recorded result on the path of C12.72 written as a Lean hypothesis against
  its record, the definitions type-checked, a case tree followed for every kind of base; no misfit on the path. Findings:
  C12.66's recorded sentence is false as worded; the runs below 16,000,000 covered only b mod 5 ≠ 1 (Proposition V(i) supplies
  b ≡ 1 mod 5); the K(m) convention. Inventory (§5): about seven of the 19 fields contain computations beyond Lean's kernel;
  in reach: the package, `propV`, `c12_70`, possibly `c12_65a`.
- **Statement audit** (`AUDIT-STATEMENTS.md`, an independent auditor, no proofs read): no defect; C12.66's wording confirmed
  false (counterexample m = 16,000,017 = 11·1,454,547, x = 11: g = d = 11, in no row) with a corrected sentence; all three
  runs below 16,000,000 covered exactly the bases b mod 5 ≠ 1 (from b = 2) and abut; a citation to fix in `c12_59`'s doc
  comment.
- **Trust:** design and audit documents; the Lean follows in F12S.2 and F12S.3.

"""
T73 = """## C12.73 Conjecture 12, b − 1 = 8P: (O8) of XII14 §6 for every prime 1,890,000 ≤ P < 200,000,000 (every digit outside 𝒦₈ has J, K < 0.5994·P), hence with C12.30 for every P ≥ P₀(8): a contributed written reduction with an exhaustive computation (Lumen, pull request 108), checked twice here, the computation verified in full here (2026-12-20; `contrib/lumen/o8/`, `contrib-checks/pr108/`)

- **Statement** (A): for every prime P with 1,890,000 ≤ P < 200,000,000, m = 8P, b = m + 1, every digit x outside
  𝒦₈ = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)} has J(x), K(x) < 0.5994·P (J only for x = 0). Since
  0.5994·P < L − P − 1029 and P₀(8) ≈ 1,892,381 > 1,890,000, this is (O8) for P₀(8) ≤ P < 2·10⁸; with C12.30, (O8) holds for
  every prime P ≥ P₀(8). Not needed for conjecture 12 (C12.72 does not use it).
- **Referee A** (`CHECK-A.md`): computed part VERIFIED IN FULL by an independent program (own C program, 128-bit): every
  prime of the range (10,937,599 primes), 229,692,487 ordinary instances plus 21,875,198 §4 digits, a square/cube collision
  inside the windows at both ends of every instance (503,135,370 certificates, each re-verified by a separate exact formula),
  0 without a certificate; every count of the contributor's table reproduced. This is the clean full run that the
  contribution lacked. Written reduction (§§1–4): PROVED, WITH THE REMARKS (no gap; the §2.1 sums checked in floating point
  only).
- **Referee B** (`CHECK-B.md`): NOT REFUTED (the reduction re-derived; the full finite run not re-run by B); 13 primes
  sampled: longest end outside 𝒦₈ 0.50376·P (the §4 digit 4P − 2), the ten rows at most 0.4765·P; inside 𝒦₈ ends reach P.
- **Not checked:** the E8/B8/XII5 machinery (cited); a rigorous proof of the §2.1 closed-form sums; the contributed programs.
- **Trust:** a written reduction by an outside contributor, read twice here, with one exhaustive computation by a
  referee's own program; Lean for the reflection criterion and the hit arithmetic only. Contributed by Lumen.

"""
TC3 = """## C3.1 Conjecture 3, the separation requirement alone at more than the requested count, for prime powers b ≥ b₀ (ineffective), b mod 5 ≠ 1: a contributed written proof (Lumen, pull request 110), checked twice here; conjecture 3 stays open (2026-12-20; `contrib/lumen/full-separation/`, `contrib-checks/pr110/`)

- **Statement** (the referees'): there is b₀ (not evaluated, ineffective; the proof's scales need at least log b > 3.5·10⁸)
  such that for every prime power b ≥ b₀ with b mod 5 ≠ 1, with L = ⌊(b+3)/5⌋, T = ⌈b/√log b⌉, s = L − 1 − T, there is an
  L-set M of labels, the same for every class, such that in every residue class r mod b − 1 at least
  exp(−0.624b)·#{n ∈ I_b : n ≡ r} roots have every middle cube digit in M, every other ordinary digit outside M, the low s
  digits of n² and n³ 2s-distinct, ≥ 0.5573b distinct exterior labels and ≥ 0.6838b in all. Hence for b = 2^k, 4 ∤ k, large:
  #{n ∈ A_b : no middle letter occurs in the exterior} ≥ exp(−0.624b)|A_b| > exp(−0.85b)|A_b|.
- **What it shows and what not:** the second conjunct of conjecture 3 (separation) alone, on the right sieve and family.
  **Conjecture 3 stays open**: the joint statement (the b − L exterior letters pairwise distinct AND separated) is not
  shown; counts of the two conjuncts separately do not combine. A's remark, a model estimate and not a proof: with M fixed
  the distinct exterior must be a permutation of the complement, model cost 1.300 > 0.85, so this route does not reach the
  joint statement; conjecture 3 needs the freedom in M.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (a wording slip in §5.2; the relative-error structure sound).
  **Referee B** (`CHECK-B.md`): PROVED AS STATED, conditional only on the cited G (pull request 28) and MA (pull request 30)
  in the forms their referees confirmed. Not checked: G and MA themselves; the contributed `check.js`.
- **Trust:** an asymptotic written proof by an outside contributor, read twice here; no Lean. Contributed by Lumen.

"""
TC102 = """## C10.2 The joint estimate, the interval local limit and the balanced-histogram law for the digits of n² and n³ in every large base b ≢ 1 (mod 5): a contributed written proof (Lumen, pull request 112), checked twice here; asymptotic only (2026-12-20; `contrib/lumen/interval-law/`, `contrib-checks/pr112/`)

- **Statement** (A): with δ = 1/1000, uniformly in the residue class of I_b mod b − 1 (or a union of classes, e.g. A_b), the
  partition and the interior tests, as b → ∞ with no explicit threshold: (3) the joint estimate (error ≤ b^(−A) p₀, with a
  common majorant for every interior string); (2) the interval local limit, sup_t |σ Pr(C = t) − φ((t − bp)/σ)| = o(1) for
  intervals with min(p, 1 − p) ≥ 2b^(−δ); (1) the balanced-histogram law Pr(C_i = m_i ∀i) = (1 + O((log b)² b^(−1+δ)))·
  (b!/b^b)·∏ m_i^(m_i)/m_i! for parts of size ≥ b^(1−δ).
- **Referees:** A: all three PROVED, WITH THE GAPS FILLED (omitted routine steps; no step fails); B: all three PROVED, WITH
  THE GAPS FILLED (gaps of exposition). Both: asymptotic only; "large b" is far out (A: the step G ≤ b^(1/900) alone needs
  ln b ≳ 1.1·10⁵), and no threshold may be quoted. C10's Lemma 6.2 (dyadic) fails in general bases (B: a denominator made of
  primes of b need not divide b^K) and is correctly replaced by a dichotomy with a logarithmic edge.
- **Trust:** an asymptotic written proof by an outside contributor, read twice here; no Lean. Contributed by Lumen.

"""
TC103 = """## C10.3 Conjecture 10's written cutoff lowered from k = 36369 to k = 353 at c = 0.79: a contributed written proof (Lumen, pull request 114), checked twice here; nothing changes for the Lean theorem (2026-12-20; `contrib/lumen/half-353/`, `contrib-checks/pr114/`)

- **Statement** (A): for b = 2^k with k ≥ 353 and 4 ∤ k, in every residue class r mod b − 1, at least 0.79·|A_r|/√b of the
  n ∈ A_r have exactly b/2 digits < b/2 among the ordinary digits of n² and n³; summing, #{n ∈ A_b : S(n) = b/2} ≥
  0.79·|A_b|/√b. Conjecture 10's written cutoff goes from k₀ = 36369 to 353; the Lean theorem (`Conj10.conj10_holds`) and its
  witnesses are unchanged.
- **Referees:** A: PROVED AS STATED; every margin at k = 353 in exact rational arithmetic; the one tight inequality (8),
  G⁴⁵ ≤ b, holds at k = 353 and fails at 351 and 352: **353 is exactly the cutoff of this argument**; monotone beyond.
  B: PROVED AS STATED; §§2–6 re-derived; the envelope never exceeded in its tests. Slips (A, none matters): the spacing
  lemma proves more than stated; two conservative bounds.
- **Claim 115** (Lumen: a Lean proof of its §2) is open and acknowledged.
- **Trust:** a written proof by an outside contributor, read twice here; no Lean. Contributed by Lumen.

"""
rep(E, HDR, HDR + TF3 + TF2 + TF1 + T73 + TC3 + TC103 + TC102)
# C12.66 correction
rep(E, "- **Statement** (the referees'): let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,\n  g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. Then (g, d) is one of",
    f"- **Statement** (the referees'; FALSE AS WORDED, superseded {DAY}: see the correction below): let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,\n  g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. Then (g, d) is one of")
since(E, "## C12.66 ", f"""- **Correction ({DAY} {ST} UTC; `F12S/DESIGN.md` §0, `F12S/AUDIT-STATEMENTS.md` §4):** the statement above puts the seven
  (g, d) rows before the long-end hypothesis, so it reads as a claim about every non-unit digit, which is false: at
  m = 16,000,017 = 11·1,454,547 the digit x = 11 has g = d = 11, in no row. The rows come from XII15 Lemma B(c) (g ≤ 10) under
  the long-end hypothesis. Corrected sentence: "Let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,
  g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. If J(x) or K(x) ≥ ⌈m/10⌉, then (g, d) is one of (3,3), (4,4), (4,8), (7,7),
  (8,8), (9,9), (9,27), and (i) … or (ii) …." The same slip is in both referees' recordable statements of pull request 96.
  The summary copies in the READMEs, FINDINGS and OPEN already state the rows under the long-end hypothesis. C12.66 is not
  a hypothesis of the Lean assembly (it enters only through C12.67).""")
since(E, "## C12.64 ", f"- **Since** ({DAY} {ST} UTC): the ledger recomputed a third time by a fresh program that did not see the first referee's\n  code (`contrib-checks/pr92/RECOMP.md`): THE LEDGER HOLDS; every table reproduced, 865 phase cases; tightest (1,6), r = 1,\n  u₀ = 0, ratio in [0.97501282311, 0.97501282312]; holds at 14,440,000, fails at 13,690,000.")
since(E, "## C12.66 ", f"- **Since** ({DAY} {ST} UTC): the §5 ledger recomputed a third time by a fresh program (`contrib-checks/pr96/RECOMP.md`):\n  THE LEDGER HOLDS; all seven margins positive, tightest (9,27) in [.002019913777, .002019913778]; caps at or below the\n  contributor's; the ledger first fails just below m ≈ 1.0888·10⁷.")
since(E, "## C12.67 ", f"- **Since** ({DAY} {ST} UTC): the ledger of §5 and the inequality of §6 recomputed a third time by a fresh program\n  (`contrib-checks/pr98/RECOMP.md`): THE LEDGER HOLDS; all 2,665 triples and §6; minimum (4,8),(1,1,4) in\n  [.0008516541, .0008516542]; with the triples fixed the ledger first fails between 12.4·10⁶ and 12.5·10⁶.")
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC): the weakest-inputs list above is superseded by: {WEAK}. {LEAN_SENT}.")
since(E, "## C12.44 ", f"- **Correction** ({DAY} {ST} UTC): {CORR_BASES}")
since(E, "## C12.9 ", f"- **Correction** ({DAY} {ST} UTC): the run covered every base 100,002 … 1,000,000 with b mod 5 ≠ 1 (720,000 bases); the bases\n  b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).")
since(E, "## C12.1 ", f"- **Correction** ({DAY} {ST} UTC): \"every base ≤ 100,000\" is what the run plus Proposition V give: the run covered every base\n  2 ≤ b ≤ 100,000 with b mod 5 ≠ 1 (80,000 bases); the bases b ≡ 1 (mod 5) are settled by Proposition V (`F12S/AUDIT-STATEMENTS.md`).")
since(E, "## C12.23 ", f"- **Since** ({DAY} {ST} UTC): Proposition V is proved in Lean (`F12S.propV_holds`, F12S.3, audited).")
since(E, "## C12.70 ", f"- **Since** ({DAY} {ST} UTC): proved in Lean in its ends form (`F12S.C70.c12_70_holds`, F12S.3, audited).")
since(E, "## C12.30 ", f"- **Since** ({DAY} {ST} UTC): with C12.73, (O8) holds for every prime P ≥ P₀(8).")
rep(E, "## C12.44 Conjecture 12 verified in every base b ≤ 16,000,000:", "## C12.44 Conjecture 12 verified in every base b ≤ 16,000,000 with b mod 5 ≠ 1 (b ≡ 1 mod 5: Proposition V):")
# fix the stray continuation line under C12.16
rep(E, "\n  there; a full second run by an independent program started 12:41 UTC (`PUSH24/XII13/rangeA2/`).\n", "\n")
rep(E, "an input of C12.72 for 5,333,334 ≤ P ≤ 10,819,335 through range A, a named weak input\n",
    "an input of C12.72 for 5,333,334 ≤ P ≤ 10,819,335 through range A, a named weak input\n  there; a full second run by an independent program started 12:41 UTC (`PUSH24/XII13/rangeA2/`) [done: addendum below].\n")

# ================= READMEs, FINDINGS =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"
def fix_bases(p):
    t = get(p)
    t = t.replace("So conjecture 12 is verified in every base b ≤ 16,000,000", "So conjecture 12 is verified in every base b ≤ 16,000,000 with b mod 5 ≠ 1, and by Proposition V in the others " + CORR_BASES)
    files[p] = t
for p in [P, D, F]:
    fix_bases(p)
rep(P, "every base ≤ 16,000,000 (next bullet)", "every base ≤ 16,000,000 with b mod 5 ≠ 1, the others by Proposition V (next bullet)")
rep(D, "#12 verified in every base ≤ 16,000,000 (cluster run", "#12 verified in every base ≤ 16,000,000 (b mod 5 ≠ 1; the others by Proposition V) (cluster run")
for p in [P, D]:
    t = get(p); i = t.index("- **Where it stands"); j = t.index("\n", i)
    files[p] = t[:i] + f"- **Where it stands ({DAY}, updated {ST} UTC):** " + STATUS + f" [The wording of 2026-12-19 is superseded; until C12.72 the conjecture was open for 16,000,000 < b − 1 < 10⁹.]" + t[j:]
    t = get(p)
    t2, n = OLDWEAK_RE.subn(lambda m: m.group(0) + f" [this list superseded {DAY}: see Where it stands]", t)
    assert n >= 1, (p, n); files[p] = t2
t = get(F)
# DANQ occurrences: "the weakest inputs, OLD;" -> new list
t, n1 = re.subn(r"the weakest inputs, " + OLDWEAK_RE.pattern + ";", lambda m: "the weakest inputs (rewritten " + DAY + "): " + WEAK + ";", t)
t, n2 = OLDWEAK_RE.subn(lambda m: m.group(0) + f" [this list superseded {DAY}: " + WEAK + "]", t)
assert n1 >= 1 and n2 >= 1, (n1, n2); files[F] = t
rep(P, "| d = 2, 5, 6, 10 | every P: no nice number at all | written (Proposition V), checked twice |",
    "| d = 2, 5, 6, 10 | every P: no nice number at all | written (Proposition V), checked twice; in Lean since 2026-12-20 (F12S.3) |")
NEWB = (f"- **In Lean, the assembly ({DAY}):** " + LEAN_SENT[0].upper() + LEAN_SENT[1:] + ". Records: F12S.1, F12S.2, F12S.3. "
        "Also: C12.73 (pull request 108, (O8) for every prime P ≥ P₀(8); not needed for conjecture 12). " + CORR_BASES + "\n")
t = get(P); i = t.index("- **The residual triples and the synthesis: conjecture 12 settled"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "  to `contrib-checks/pr106/`.", "  to `contrib-checks/pr114/`.")
rep(P, "[`contrib/lumen/prime-residuals/`](contrib/lumen/prime-residuals/); checks:",
    "[`contrib/lumen/prime-residuals/`](contrib/lumen/prime-residuals/), [`contrib/lumen/o8/`](contrib/lumen/o8/),\n  [`F12S/`](F12S/); checks:")
# conjecture 3 and 10 sections
rep(P, "- **Computed:** exhaustive counts at b ≤ 32 cannot calibrate it.",
    "- **Contributed (2026-12-20):** " + REC_C3 + "\n- **Computed:** exhaustive counts at b ≤ 32 cannot calibrate it.")
rep(P, "- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/), [`PUSH24/L/ladder/`](PUSH24/L/ladder/), [`C10/PROOF.md`](C10/PROOF.md).",
    "- **Contributed (2026-12-20):** " + REC_C103 + " " + REC_C102 + "\n- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/), [`PUSH24/L/ladder/`](PUSH24/L/ladder/), [`C10/PROOF.md`](C10/PROOF.md), [`contrib/lumen/half-353/`](contrib/lumen/half-353/), [`contrib/lumen/interval-law/`](contrib/lumen/interval-law/).")
rep(P, " All fifty-two contributed by Lumen.",
    "; (O8) for b − 1 = 8P, every P ≥ P₀(8) (`contrib/lumen/o8/`); conjecture 3, the separation requirement alone"
    " (`contrib/lumen/full-separation/`; conjecture 3 stays open); conjecture 10, the interval law in every large base"
    " (`contrib/lumen/interval-law/`) and the written cutoff 353 (`contrib/lumen/half-353/`), each checked twice here."
    " All fifty-six contributed by Lumen.")
for c, recs in [("3", [REC_C3]), ("10", [REC_C103, REC_C102]), ("12", [REC73])]:
    t = get(D); i = t.index(f"### Conjecture {c}:"); j = t.index("- **Angles tried:**", i)
    extra = "" if c != "12" else "  - **F12S.1–F12S.3 (" + DAY + "): " + LEAN_SENT + ".**\n"
    files[D] = t[:j] + "".join("  - " + r + "\n" for r in recs) + extra + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.73, C3.1, C10.2, C10.3, F12S.1–F12S.3 recorded**: (O8) every P ≥ P₀(8); #3 separation alone (#3 stays open); #10 interval law (asymptotic) and written cutoff 353; #12's assembly checked in Lean with Proposition V and C12.70 proved (not a Lean proof of #12); ledgers of C12.64, C12.66, C12.67 recomputed a third time; C12.66's wording corrected; the runs below 16,000,000 cover b mod 5 ≠ 1.\n")
# FOR-DAN: conj 3 and 10 sections, conj 12 paragraph, ids
def append_section(p, head, para):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:j].rstrip("\n") + "\n\n" + para + "\n" + t[j:]
append_section(F, "## Conjecture 3: a contributed partial result, not the conjecture",
               "**The separation requirement alone (contributed by Lumen, pull request 110, each read twice; 2026-12-20).** " + REC_C3.replace("**", ""))
append_section(F, "## Conjecture 10 is proved, in writing and in Lean",
               "**The written cutoff 353 and the interval law in large bases (contributed by Lumen, pull requests 114 and 112, each read twice; 2026-12-20).** " + REC_C103.replace("**", "") + " " + REC_C102.replace("**", ""))
t = get(F); i = t.index("**Conjecture 12 settled (contributed by Lumen, pull requests 104 and 106"); j = t.index("\n\n", i)
files[F] = (t[:j] + f"\n\n**Since {DAY}: the assembly in Lean, the third recomputations, two corrections.** " + LEAN_SENT[0].upper() + LEAN_SENT[1:] + ". "
            "The ledgers of C12.64, C12.66 and C12.67 were recomputed a third time by fresh programs: all hold. " + CORR_BASES +
            " C12.66's recorded sentence was false as worded (the seven rows are stated under the long-end hypothesis; corrected in EXPERIMENTS). "
            "Current status and weak points: " + STATUS.replace("**", "") + " " + REC73.replace("**", "") + t[j:])
rep(F, "C12.71, C12.72,", "C12.71, C12.72, C12.73, C3.1, C10.2, C10.3, F12S.1, F12S.2, F12S.3,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
rep(O, "  as done. **Claimed: item 2(a), the individual bound (O8) for primes P₀(8) ≤ P < 200,000,000 (issue 107, the\n  contributor Lumen, acknowledged).** **In progress here:** a full second run of C12.16's range A by an independent\n  program (started 2026-12-19 12:41 UTC, `PUSH24/XII13/rangeA2/`).",
    f"  as done. [{DAY}: issue 107 (item 2(a), (O8)) delivered, C12.73; the second run of C12.16's range A is done\n  (addendum under C12.16).] **Claimed: a Lean proof of §2 of `contrib/lumen/half-353/` (issue 115, the contributor\n  Lumen, acknowledged).** " + LEAN_SENT[0].upper() + LEAN_SENT[1:] + ".")
t = get(O); t2, n = OLDWEAK_RE.subn(lambda m: m.group(0) + f" [superseded {DAY}: " + WEAK + "]", t); files[O] = t2
rep(O, "Pull requests 46 to 106 are checked and recorded (C12.35 to C12.72).", "Pull requests 46 to 114 are checked and recorded (C12.35 to C12.73, C3.1, C10.2, C10.3).")
rep(O, "99, 101, 103 and 105 were delivered and are closed.", "99, 101, 103, 105, 107, 109, 111 and 113 were delivered and are closed.")
rep(O, "- **(a) Conjecture 12, b − 1 = 8·prime: (O8) below 200,000,000.** [Claimed 2026-12-19: issue 107, Lumen, section 1(d).]",
    f"- **(a) Conjecture 12, b − 1 = 8·prime: (O8) below 200,000,000.** [Done {DAY}: C12.73, (O8) for every prime P ≥ P₀(8) with C12.30; contributed, checked twice, the computation verified in full by a referee's own program.]")
rep(O, "- **(g) Conjectures 1–4.** Open.",
    "- **(g) Conjectures 1–4.** Open. [" + DAY + ", conjecture 3: C3.1 gives the separation requirement alone, at more than the requested count, for prime powers b ≥ b₀ (ineffective), b mod 5 ≠ 1; exterior distinctness jointly with separation stays open, and a model estimate (not a proof) says the fixed-M route cannot reach it.]")
rep(O, "- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2).\n  Anything below k = 36369.",
    "- **(i) Conjecture 10.** Odd bases, and even bases with b ≡ 1 mod 5. Intervals of digit values other than [0, b/2).\n  Anything below k = 36369. [" + DAY + ": the written cutoff is now k = 353 (C10.3; exact for that argument); intervals and every large base b ≢ 1 (mod 5), asymptotically (C10.2, no threshold). Claimed: a Lean proof of C10.3's §2 (issue 115, Lumen). Open: below k = 353; an explicit threshold for C10.2.]")
rep(O, "- **(u) A Lean proof of the whole chain for conjecture 12** (C12.72 and its inputs; today only every b ≥\n  10^5,592,406 + 1 and local lemmas are in Lean). Unclaimed.",
    "- **(u) A Lean proof of the whole chain for conjecture 12** (C12.72 and its inputs; today only every b ≥\n  10^5,592,406 + 1 and local lemmas are in Lean). Unclaimed. [" + DAY + ": the assembly is in Lean (F12S.2, F12S.3; not a Lean\n  proof of conjecture 12). What remains is to discharge its 17 hypotheses, item (x).]")
rep(O, "- **(w) Third recomputations of the ledgers of C12.64, C12.66 and C12.67** (each recomputed by one referee only).\n  Unclaimed.",
    "- **(w) Third recomputations of the ledgers of C12.64, C12.66 and C12.67** (each recomputed by one referee only).\n  Unclaimed. [Done " + DAY + ": all three hold (`contrib-checks/pr92/RECOMP.md`, `pr96/RECOMP.md`, `pr98/RECOMP.md`).]\n"
    "- **(x) Discharge in Lean the 17 remaining hypotheses of `F12S/conj12s/` (`Remaining`).** Unclaimed. The designer's\n"
    "  first guesses (`F12S/DESIGN.md` §5; † = contains computations judged beyond Lean's kernel, dischargeable only by a\n"
    "  verified checker with a certificate, or not at all): `c12_1` † (10⁵ bases); `c12_9` † (720,000 bases); `c12_44` † (a\n"
    "  cluster run); `c12_15E` † (136,035,453 witnesses; analytic part unknown, several legs); `c12_16` † (range A, bridge, X,\n"
    "  X₂; written part ≥ 10 legs); `c12_13` † (written part ≥ 10 legs); `c12_32` (Fourier-analytic, 5–15 legs); `c12_34`\n"
    "  (as `c12_32`); `c12_37` (written part unknown; the computed part e = 24–29 beyond the kernel); `c12_64` (a\n"
    "  transcendental ledger, 5–10 legs); `c12_65a` (written, 2–4 legs); `c12_65b` † (68,027,880-row certificate); `c12_67`\n"
    "  (≥ 5 legs, transcendental ledger); `c12_68` (may fit the kernel only with a checker); `c12_69` (certificate maybe\n"
    "  kernel-sized; margins transcendental); `c12_59` (computed rows beyond the kernel; the logic 1–2 legs); `c12_63` (many legs;\n"
    "  10⁹ … 10^5,592,406 is the obstacle).\n"
    "- **(y) A third reading of C12.73's written reduction, and a rigorous (interval) proof of its §2.1 sums.** Unclaimed.")
rep(O, "- **(d) Conjecture 12, the finite range.**", "- **(d) Conjecture 12, the finite range.** " + CORR_BASES)
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
rep(O, "every base ≤ 16,000,000 by computation (C12.44)", "every base ≤ 16,000,000 by computation (C12.44; b mod 5 ≠ 1, the others by Proposition V)")

# ================= publish.py =================
PP = "PUBLIC/publish.py"
t = get(PP)
t, n1 = re.subn(r'\n[ ]*"contrib-checks/pr92/R/", "contrib-checks/pr92/RECOMP.md",[^\n]*', "", t)
t, n2 = re.subn(r'\n[ ]*"contrib-checks/pr108/", "contrib-checks/pr110/", "contrib-checks/pr112/", "contrib-checks/pr114/",[^\n]*', "", t)
assert n1 == 1 and n2 == 1, (n1, n2); files[PP] = t
rep(PP, '    ("F12C", "F12C"),', '    ("F12C", "F12C"),\n    ("F12S", "F12S"),   # the assembly of conjecture 12 in Lean (F12S.1–F12S.3); without BRIEF-DESIGN.md, BRIEF-LEG.md, sketch/, DESIGN-NEXT.md: EXCLUDE_PREFIXES')
rep(PP, '                    "contrib-checks/BRIEF-RECOMP.md",\n', '                    "contrib-checks/BRIEF-RECOMP.md",\n                    "F12S/BRIEF-DESIGN.md", "F12S/BRIEF-LEG.md", "F12S/sketch/", "F12S/DESIGN-NEXT.md",   # design briefs, sketches with sorry, work in progress\n')
rep(PP, '"C12.71", "C12.72",', '"C12.71", "C12.72", "C12.73", "C3.1", "C10.2", "C10.3", "F12S.1", "F12S.2", "F12S.3",')
rep(PP, 'NEVER_TRANSFORM_DIRS = ("LEAN7/pkg/",', 'NEVER_TRANSFORM_DIRS = ("F12S/conj12s/Lumen/", "LEAN7/pkg/",')

# ================= LEDGER, JOURNAL =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: the assembly of conjecture 12 checked in Lean (F12S.2; Proposition V and C12.70 discharged, F12S.3; not a Lean proof of #12); ledgers of C12.64, C12.66, C12.67 recomputed a third time; the 3P computations of C12.16 re-run in full and its thresholds recomputed (2026-12-19); C12.73 ((O8) every P ≥ P₀(8)); corrections: C12.66's wording, runs below 16,000,000 cover b mod 5 ≠ 1.** |"; hit += 1
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: #3 separation alone (C3.1; #3 open); #10 written cutoff 353 (C10.3) and interval law asymptotically (C10.2); #12's assembly in Lean (F12S.2–F12S.3; not a Lean proof).** |"; hit += 1
        dan = i
assert hit == 2
lines.insert(dan + 1, f"| F12S | **Conjecture 12 in Lean, the assembly** (`F12S/`): `conj12_of_inputs : Inputs → Niceness.conj12` from 19 recorded results; two discharged (Proposition V, C12.70), `conj12_of_remaining` with 17 | T3 theory (DAN12) | active | discharge further hypotheses where in reach; not a Lean proof of #12 | eventeo, Lean legs; hold file `keep-up.f12s` | stop if a field is found stronger than its record | {DAY} {ST} UTC: F12S.1 (design, statement audit), F12S.2 (assembly, CLEAN WITH REMARKS), F12S.3 (propV, c12_70, CLEAN); `DESIGN-NEXT.md` in progress |")
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-19"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** the night of 2026-12-20 (the user's order about 02:15 UTC to start the referees at once and work to the end of the week's allowance): twelve agents at 02:22 UTC, then the Lean legs; eventeo on since 02:20 UTC, hold file `keep-up.f12s` in place for Lean work in progress. Recorded: C12.73 (pull request 108, (O8) for every P ≥ P₀(8); referee A's own full run is the clean run the contribution lacked), C3.1 (110; conjecture 3 stays open), C10.2 (112; asymptotic), C10.3 (114; written cutoff 353; claim 115), the third recomputations of the ledgers of C12.64, C12.66, C12.67 (all hold), F12S.1–F12S.3 (the assembly of conjecture 12 in Lean, Proposition V and C12.70 discharged; not a Lean proof of conjecture 12), and two corrections (C12.66's wording; the runs below 16,000,000 cover b mod 5 ≠ 1, the rest by Proposition V). The verifier jobs of 2026-12-19 on C12.16 (`PUSH24/XII13/rangeA2/REPORT.md`, `bridge2/REPORT.md`, `thresholds2/REPORT.md`) are recorded as addenda under C12.16; those three report files were written by the director from the returned texts because the harness declined the verifier's writes. Deviations as reported: B of 108, two idle bash wrappers beside two compute processes for about 3 minutes on the M4 (killed by PID) and one seconds-long python3 text edit on ivory; B of 110, two of its processes on the M4 for a few minutes, and a timing note (launched before the reset named in the assignment file); A of 112, one trivial python edit on ivory; B of 112, one run not detached that kept running about 2.5 minutes after an ssh timeout (stopped by PID). Findings posted 02:42 (114), 02:44 (112), 02:46 (110), 03:24 UTC (108). The two-day contributions watch ended at 02:45 UTC; its task is paused. Usage at 03:24 UTC: 84 % / 73 % (estimates; budgets 100 % until the reset by the user's word).\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
