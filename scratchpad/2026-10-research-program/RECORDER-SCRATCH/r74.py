import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-19"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

OLD73 = ("Conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, and there only through three residual families of "
         "digits, (g, Q, t) = (3, 1, 6), (4, 1, 6), (9, 4, 3) (in (g; Q; |τ|) form (3; 1; 18), (4; 1; 24), (9; 4; 27)): "
         "either they are shown to have no long end in that range, or the reduction C12.59 is extended to them "
         "(claimed by Lumen, issue 103). Evidence, not proof: the referees' exact computations found no long end at "
         "those triples in the range (5,982 digits at 1,831 moduli).")
MARK = f" [superseded {DAY}: C12.70–C12.72, conjecture 12 settled]"
WEAK = ("(i) C12.16 for b − 1 = 3P with 5,333,334 ≤ P ≤ 10,819,335 rests on its range A, one run of this program's prober "
        "verified on samples by separate code (a full second run by an independent program was started 2026-12-19 12:41 UTC, "
        "`PUSH24/XII13/rangeA2/`, not yet in); (ii) below 16,000,000 everything rests on the exact run C12.44, one cluster "
        "run with partial re-runs by a second program (355 bases with all digits, 600 bases on every reported value), with "
        "C12.1, C12.7, C12.9, C12.27 below 10⁶; (iii) the ledgers of C12.64, C12.66 and C12.67 were each recomputed by one "
        "referee only (the third reading re-did the tightest line of C12.69 and the bound of C12.68, not those)")
LABEL = ("a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
         "b ≤ 16,000,000; every contributed step checked at least twice by independent AI referees; the computed parts above "
         "16,000,000 run by their authors and, except range A of C12.16 and the bridge of C12.16 (sampled), re-run in full "
         "by a referee's own program; the chain read a third time as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; "
         "parts in Lean (the lemmas named in the entries, and separately every b ≥ 10^5,592,406 + 1); not in Lean as a "
         "whole; not read by a person")
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: " + LABEL + ". The mathematics above 16,000,000 is mostly by the contributor Lumen (pull requests "
          "60–106) on top of this program's XII-series. Weakest inputs: " + WEAK + ".")
TABLE_OLD = "| open only for 1.6·10⁷ < b − 1 < 10⁹; settled above in writing (checked twice), verified below |"
TABLE_NEW = "| settled: written proof with computations (AI-checked, not in Lean as a whole); exact computation to 1.6·10⁷ |"
STATUS_OLD = "- **Status:** open only for 1.6·10⁷ < b − 1 < 10⁹; settled above in writing (checked twice), verified below."
STATUS_NEW = ("- **Status:** settled: written proof with computations for b − 1 > 16,000,000 (AI-checked, not in Lean as a "
              "whole); exact computation for b ≤ 16,000,000.")
REC70 = ("**C12.70 (2026-12-19, contributed by Lumen, pull request 104 §§1–4, checked twice):** for m = b − 1 > 16,000,000, "
         "5 ∤ m, m ≢ 2 (mod 4), a digit of one of the three residual triples (g; Q; |τ|) = (3; 1; 18), (4; 1; 24), "
         "(9; 4; 27) (no coprimality needed): outside the shapes 3P / 4P, 8P, 2^i / 9P of its row, every window of 49m/500 "
         "positions holds two equal cube labels, so J ≤ ⌈49m/500⌉ − 1 and K ≤ ⌈49m/500⌉ + 5, both below ⌈m/10⌉; the two "
         "engines in Lean (`placed`, `translate8`, `shortTranslate8`), the rest in writing (`contrib/lumen/three-residuals/`).")
REC71 = ("**C12.71 (2026-12-19, contributed by Lumen, pull request 106, checked twice):** (P) at m = GP in the gap, "
         "G ∈ {3, 4, 8, 9}, every residual digit has both ends below ⌈m/10⌉, by an exhaustive computation over 88,334,944 "
         "digits run by the contributor and re-implemented and re-run in full by one referee; (H) with C12.70, C12.37 and "
         "C12.64–C12.69, every digit with a long end for 16,000,000 < m < 10⁹ (5 ∤ m, m ≢ 2 mod 4) lies in the eleven "
         "classes: the hypothesis of C12.59 in the whole gap (`contrib/lumen/prime-residuals/`).")
REC72 = ("**C12.72 (2026-12-19, contributed by Lumen, pull request 104 §5, proved as an implication by two referees; the "
         "chain in the gap read a third time):** for every base b with 16,000,000 < b − 1 < 10⁹ there is no nice two-run "
         "number; with C12.44 (b ≤ 16,000,000) and C12.63 (b − 1 ≥ 10⁹): **conjecture 12 holds in every base: the only "
         "nice root made of two constant runs of digits is 69 in base 10.** Weakest inputs: " + WEAK + ".")
RECS = [REC70, REC71, REC72]

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T72 = f"""## C12.72 Conjecture 12 holds in every base: no nice two-run number for 16,000,000 < b − 1 < 10⁹, and with C12.44 and C12.63 the only nice root made of two constant runs of digits is 69 in base 10: a synthesis (Lumen, pull request 104 §5), proved as an implication by two referees, the chain in the gap read a third time (2026-12-19; `contrib/lumen/three-residuals/`, `contrib-checks/pr104/`)

- **Statement** (`CHECK-C.md`): for every base b with 16,000,000 < b − 1 < 10⁹ there is no nice two-run number. With
  C12.44 (b ≤ 16,000,000) and C12.63 (b − 1 ≥ 10⁹), conjecture 12 holds in every base: the only nice root made of two
  constant runs of digits is 69 in base 10.
- **Verdicts:** A: (S) PROVED AS STATED, as an implication (the inputs are not vouched for); B: (S) PROVED AS STATED,
  as an implication; C (third reading): THE CHAIN IN THE GAP HOLDS AS STATED IN 104 §5: every base with
  16,000,000 < m < 10⁹ is closed by exactly one leaf, every leaf's hypotheses hold at the threshold, no conversion
  between notations loses a case, the joints at b = 16,000,000 and at m = 10⁹ are tight; no gap (conditional on (L),
  which A and B upheld: C12.70).
- **The chain** (C §1): leaf 0, Proposition V (5 | m or m ≡ 2 mod 4; also m = 16,000,000 and m = 10⁹); leaf 1, the
  whole-base families 3P (C12.16), 4P (C12.32), 8P (C12.34), 9P (C12.13), 2^i (C12.37, 24 ≤ i ≤ 29, its exhaustive part);
  leaf 2, every other base: units by C12.64 + C12.65, non-units by C12.66 → C12.67 → C12.68 → C12.69 to the eleven
  classes or a residual triple, a residual triple excluded by C12.70 there, the eleven classes closed by C12.59 (its
  own exception shapes closed by C12.41, C12.58, C12.35, C12.40, C12.38, C12.46 and the five families). C12.71 gives a
  second route at the four prime shapes (not needed by 104 §5).
- **Inputs with their evidence, as `CHECK-C.md` §6 lists them:**
  - Proposition V (XII14 §5): written, ours; elementary.
  - [C12] (XII2 §0, XII5 §0, XII16 §1 (E)): written, ours, read many times.
  - C12.64 (unit list): written; checked twice; ledger recomputed in interval arithmetic by A of 92.
  - C12.65 (unit residuals): written; checked twice; certificate run by the contributor and re-implemented and run by
    A of 94; inside it XII15 Lemma T and C12.60 (checked twice).
  - C12.66: written; checked twice; margins recomputed by A of 96.
  - C12.67: written; checked twice; ledger by A of 98.
  - C12.68: written; checked twice; calculation redone by A of 100.
  - C12.69: written; checked twice; ledger and certificate redone by A of 102.
  - 104 (L) = C12.70: Lean for `placed`, `translate8` and `shortTranslate8`; §§1 and 4 in writing.
  - C12.59: conditional reduction; derived by two referees; read a third time (pr76 C); its inputs C12.56 and C12.57
    (checked twice; pieces in Lean), C12.35 (3^e, e = 16–18 by computation re-run; checked three times), C12.38 (checked
    twice), C12.39 and C12.40 (9·2^i, 21 ≤ i ≤ 57 by computation re-run; checked twice), C12.41 (checked twice), C12.46
    (computation re-run in full; checked twice), C12.58 (computation re-run in full; checked twice), the five families.
  - C12.16 (3P): written; checked three times; rests on C12.15 (H) (written, checked twice plus a third reading); its
    computations: range A, the author's prober, one run, sampled re-check by separate code; the bridge and X₂, one run,
    audited by sample.
  - C12.32 (4P) and C12.34 (8P): contributed, written, checked twice.
  - C12.13 (9P): written; checked three times; computation X re-done by its checker; the bridge run and re-run in full.
  - C12.37 (2^i): checked three times; in the gap entirely by the exhaustive computation for e = 24–29, run by the
    contributor and re-run in full.
  - C12.63 (m ≥ 10⁹): checked twice; third reading pr88 C.
  - C12.44 with C12.1, C12.7, C12.9 and C12.27: exact computation (one cluster run; a different program re-ran 355
    bases with all digits and checked 600 bases on every reported value; below 10⁶ two programs to 10⁵, one program to
    10⁶ with 5,309 bases re-run independently).
- **A's table of ranges** (`CHECK-A.md` §4): C12.16 needed for P ≥ 5,333,334 (recorded P ≥ 3,700,000; 5.33–10.82·10⁶ in
  range A); C12.32 for P > 4,000,000 (recorded ≥ 4,000,000); C12.34 for P > 2,000,000 (recorded ≥ 2,000,000, pairs only);
  C12.13 for P ≥ 1,777,778 (recorded ≥ 10⁶; Theorems A, B and the bridge 1,777,778–4,775,436, Theorem C from 4,775,437);
  C12.37 for 24 ≤ e ≤ 29 (24–29 computed); C12.64 + C12.65, C12.66–C12.69, C12.59 and C12.63 (ii) in their recorded
  ranges; C12.44 for b ≤ 16,000,000.
- **Weakest inputs:** {WEAK}.
- **Wording slips in 104 §5** (A and C): the 3P row says "bridge" where range A of C12.16 is meant for
  5,333,334 ≤ P < 10,819,336; the list of computations below 10⁶ is incomplete (in full: C12.1, C12.7, C12.9, C12.27,
  C12.44, and Proposition V(i) for b ≡ 1 mod 5). No effect.
- **Spot recomputations by C:** the second test of C12.69 at (4,4,3,6), r = 3: margin .00336 (floating point with tail
  bounds; A's interval [.0026696, .0038613]); C12.68's largest bound 14,617,908 < 16,000,000 exact. Controls: 11,234
  digits at six real bases of the gap, exact ends, no long end.
- **Status of conjecture 12:** {STATUS}
- **Not checked by C:** the Lean statements of (L) and its §§2–3 (A's and B's part); the ledgers of 92, 96, 98; the cap
  r = 108 of 100; the certificates of 94 and 102; the whole-base theorems beyond their recorded statements; the cluster
  run's sieve completeness.
- **Trust:** {LABEL}.

"""
T71 = """## C12.71 Conjecture 12, the residual triples at m = GP, G ∈ {3, 4, 8, 9}, in the gap: every residual digit has both ends below ⌈m/10⌉ (an exhaustive computation over 88,334,944 digits), and the hypothesis of C12.59 in the whole gap: a contributed proof with an exhaustive computation (Lumen, pull request 106), checked twice here, the computation re-run in full here (2026-12-19; `contrib/lumen/prime-residuals/`, `contrib-checks/pr106/`)

- **(P)** (the referees' statement): for G ∈ {3, 4, 8, 9}, (g, Q, T) = (3, 1, 18), (4, 1, 24), (4, 1, 24), (9, 4, 27), every
  prime P with 16,000,000 < m = GP < 10⁹ and every 1 ≤ x < m with gcd(x², m) = g and Q·x³ ≡ ±T (mod g·m) (no condition on
  A): J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. A: PROVED AS STATED (its own C++ exhaustion reproduces every count of
  `expected.txt`: 44,172,276 prime rows, 88,334,944 digits, a witness at both ends of every digit, none without; probe
  counts differ, as they may; §2 tested by brute force for 4 ≤ b ≤ 126). B: NOT REFUTED (§2 proved from the definitions
  and tested for every b ≤ 1,700; primes and positive roots counted independently, equal; exact ends at 1,216 bases,
  2,284 residual digits, no long end, longest 0.0556·m (3P), 0.0832·m (4P), 0.0828·m (8P), 0.0373·m (9P); the full
  exhaustion not run by B).
- **(H)**: if C12.70 holds, then for every m with 16,000,000 < m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), every digit with a long
  end lies in the eleven classes (inputs C12.64, C12.65, C12.66–C12.69, C12.70, (P), C12.37): the hypothesis of C12.59
  in the whole gap. A and B: PROVED AS STATED, as an implication.
- **Lean:** `Check.lean` compiled by A (exit 0); the rejection step only (`reject`, `cube`).
- **Not checked:** the contributor's search procedure and `controls.py` (A); B did not run the exhaustion or compile.
- **Trust:** a proof with an exhaustive computation by an outside contributor, read twice here, the computation
  re-implemented and re-run in full by one referee; Lean for the rejection step; not read by a person. Contributed by
  Lumen.

"""
T70 = """## C12.70 Conjecture 12, the three residual triples (3; 1; 18), (4; 1; 24), (9; 4; 27) for b − 1 > 16,000,000: outside the shapes 3P / 4P, 8P, 2^i / 9P of its row, every window of 49m/500 positions holds two equal cube labels, so both ends are below ⌈m/10⌉: a contributed proof, engines in Lean (Lumen, pull request 104 §§1–4), checked twice here (2026-12-19; `contrib/lumen/three-residuals/`, `contrib-checks/pr104/`)

- **Statement (L)** (the referees'): let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,
  g = gcd(m, x²), and Q·X = g·m·A + τ (no coprimality) with (g; Q; |τ|) = (3; 1; 18), (4; 1; 24) or (9; 4; 27). Unless
  m = 3P (first), m ∈ {4P, 8P, 2^i} (second), m = 9P (third), P prime: for every integer a there are a ≤ i < j <
  a + 49m/500 with Z(i) = Z(j); hence J(x) ≤ ⌈49m/500⌉ − 1 and K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉. No upper bound on m.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; the statements of `placed`, `translate8`, `shortTranslate8` audited
  against the text (they match the written use exactly) and compiled with their imports (exit 0, standard axioms); the
  factor choice of §4 and the dictionary to ends checked line by line, every arithmetic claim recomputed exactly; tests
  of the engines at their edges and on real residual digits, no failure. Two wording slips in §4, no gap.
- **Referee B** (`CHECK-B.md`): PROVED AS STATED; §§2–4 and the dictionary re-derived independently as mathematics (Lean
  not compiled); controls: 69 moduli of every §4 shape off the exceptions, all 180 residual digits, about 1.5·10¹⁰
  windows, no window without a coincidence; longest end 0.0504·m; the exceptions are real (windows of m/9 … m/8).
- **Third reading** (`CHECK-C.md`, assembly): §4's case split and the dictionary checked; 11,234 digits at six bases of
  the gap, exact ends, no long end; the 14 residual digits' label runs ≤ ⌈49m/500⌉ − 1 over 6·10⁷ starts each.
- **In Lean:** the two engines (`placed`, `translate8`, `shortTranslate8`); **in writing:** the factor choices, the
  dictionary to ends and the exhaustion of shapes.
- **Trust:** a contributed proof read twice here, engines in Lean, the rest in writing; not read by a person.
  Contributed by Lumen.

"""
rep(E, HDR, HDR + T72 + T71 + T70)
since(E, "## C12.69 ", f"- **Since** ({DAY} {ST} UTC): the three residual triples are excluded in the gap by C12.70 (with C12.71 at the\n  prime shapes); conjecture 12 settled (C12.72).")
since(E, "## C12.59 ", f"- **Since** ({DAY} {ST} UTC): its hypothesis holds in the whole gap (C12.71 (H)); conjecture 12 settled (C12.72).")
since(E, "## C12.44 ", f"- **Since** ({DAY} {ST} UTC): one of the two pillars of C12.72 (conjecture 12 settled); it is a named weak input\n  there (one cluster run with partial re-runs).")
since(E, "## C12.16 ", f"- **Since** ({DAY} {ST} UTC): an input of C12.72 for 5,333,334 ≤ P ≤ 10,819,335 through range A, a named weak input\n  there; a full second run by an independent program started 12:41 UTC (`PUSH24/XII13/rangeA2/`).")

# ================= READMEs, FINDINGS =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"
for p in [P, D, F]:
    rep(p, TABLE_OLD, TABLE_NEW)
for p in [P, D]:
    rep(p, STATUS_OLD, STATUS_NEW)
    t = get(p); i = t.index("- **Where it stands"); j = t.index("\n", i)
    old = t[i:j]; assert "updated 06:34 UTC" in old
    files[p] = t[:i] + f"- **Where it stands ({DAY}, updated {ST} UTC):** " + STATUS + f" [Superseded {DAY}: until C12.72 the conjecture was open only for 16,000,000 < b − 1 < 10⁹, and from 06:34 UTC only through three residual triples.]" + t[j:]
t = get(P); k = t.index("- **The non-unit half from 16,000,000"); k2 = t.index(OLD73, k); files[P] = t[:k2] + OLD73 + MARK + t[k2 + len(OLD73):]
NEWB = ("- **The residual triples and the synthesis: conjecture 12 settled (contributed by Lumen, 2026-12-19; checks "
        "`contrib-checks/pr104/`, `contrib-checks/pr106/`):** " + " ".join(RECS) + "\n")
t = get(P); i = t.index("- **The non-unit half from 16,000,000"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "  to `contrib-checks/pr102/`.", "  to `contrib-checks/pr106/`.")
rep(P, "[`contrib/lumen/progression-grid/`](contrib/lumen/progression-grid/); checks:",
    "[`contrib/lumen/progression-grid/`](contrib/lumen/progression-grid/),\n  [`contrib/lumen/three-residuals/`](contrib/lumen/three-residuals/), [`contrib/lumen/prime-residuals/`](contrib/lumen/prime-residuals/); checks:")
rep(P, " All fifty contributed by Lumen.",
    "; conjecture 12, the three residual triples (`contrib/lumen/three-residuals/`, with the synthesis C12.72) and their"
    " prime shapes (`contrib/lumen/prime-residuals/`), each checked twice here: with them conjecture 12 is settled"
    " (C12.72). All fifty-two contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.70–C12.72 recorded: #12 SETTLED**: the only nice two-run root in any base is 69 in base 10 (written proof with computations above 16,000,000, exact computation below; AI-checked, not in Lean as a whole, not read by a person; weakest inputs named). Claim: issue 107 ((O8) individual bound).\n")
# FOR-DAN: count, status bullet, paragraph, identifiers
rep(F, "Six of the twelve are settled here and none is disproved: conjectures 5,",
    f"Seven of the twelve are settled here and none is disproved [six until {DAY}]: conjectures 5,")
rep(F, "conjectures 8 and 9 by exhaustive counts.",
    "conjectures 8 and 9 by exhaustive counts; and, since 2026-12-19, conjecture 12 by a written proof with computations "
    "for every base with b − 1 > 16,000,000 and an exact computation below, checked by AI referees, not in Lean as a whole "
    "and not read by a person (its bullet below and C12.72).")
rep(F, "- **Conjecture 12 (roots made of two constant runs).** Status: open;",
    f"- **Conjecture 12 (roots made of two constant runs).** Status: **settled {DAY}** (written proof with computations above "
    "16,000,000, exact computation below; AI-checked; not in Lean as a whole; see the end of this bullet). Earlier status: open;")
t = get(F); n = t.count(OLD73); assert n == 2
i1 = t.index(OLD73); i2 = t.index(OLD73, i1 + 10)
DANQ = (" **Does this close conjecture 12 as stated on the conjectures page?** The statement is that the only nice root "
        "made of two constant runs is 69. C12.72 with C12.44 and C12.63 gives exactly that, in every base, so it closes "
        "the conjecture as stated if its inputs hold; it is not a Lean proof of the repository's `conj12` (in Lean only every "
        "b ≥ 10^5,592,406 + 1 is done, `F12C/`). A reader who doubts it should check first the weakest inputs, " + WEAK +
        "; then the local statement C12.70 and the exhaustion C12.71, and the ledgers of C12.64–C12.69.")
t = t[:i2] + OLD73 + MARK + t[i2 + len(OLD73):]
t = t[:i1] + OLD73 + MARK + " " + STATUS + DANQ + t[i1 + len(OLD73):]
files[F] = t
t = get(F); i = t.index("**The non-unit half from 16,000,000 (contributed by Lumen"); j = t.index("\n\n", i)
files[F] = (t[:j] + "\n\n**Conjecture 12 settled (contributed by Lumen, pull requests 104 and 106, each read twice, and a third reading of the chain in the gap; 2026-12-19).** "
            + " ".join(r.replace("**", "") for r in RECS) + " " + STATUS.replace("**", "") + DANQ.replace("**", "") + t[j:])
rep(F, "C12.68, C12.69,", "C12.68, C12.69, C12.70, C12.71, C12.72,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
t = get(O); i = t.index("- **(d) Conjecture 12, the three residual triples"); j = t.index("\n- **(e)", i)
old_d = t[i:j]
new_d = ("- **(d) Conjecture 12: done 2026-12-19 (C12.72: settled; the only nice two-run root in any base is 69 in base 10;\n"
         "  " + LABEL + ").** Issues 99, 103 and 105 delivered and closed (C12.68–C12.71); items 2(d) and 2(t) leave this section\n"
         "  as done. **Claimed: item 2(a), the individual bound (O8) for primes P₀(8) ≤ P < 200,000,000 (issue 107, the\n"
         "  contributor Lumen, acknowledged).** **In progress here:** a full second run of C12.16's range A by an independent\n"
         "  program (started 2026-12-19 12:41 UTC, `PUSH24/XII13/rangeA2/`).\n  [Earlier text of this item, superseded " + DAY + ": " + old_d[6:].replace("\n  ", " ") + "]")
files[O] = t[:i] + new_d + t[j:]
rep(O, "Pull requests 46 to 102 are checked and recorded (C12.35 to C12.69).", "Pull requests 46 to 106 are checked and recorded (C12.35 to C12.72).")
rep(O, "89, 91, 93, 95, 97 and 101 were delivered and are closed; issue 99 stays open (partly delivered).",
    "89, 91, 93, 95, 97, 99, 101, 103 and 105 were delivered and are closed.")
rep(O, "The chain at 16,000,000 (C12.64–C12.69) will be read as one argument\n  when the residual triples are settled.",
    "The chain in the gap was read a third time as one argument (`contrib-checks/pr104/CHECK-C.md`, 2026-12-19: it holds\n  as stated).")
rep(O, "**What is open now:** " + OLD73, "**What is open now:** " + OLD73 + MARK + f"\n  **[{DAY}] Done:** " + STATUS)
t = get(O); i = t.index("- **(t) Sharper thresholds for Corollary 12:"); j = t.index("\n## 3.", i)
NEW2 = (f"\n- **(u) A Lean proof of the whole chain for conjecture 12** (C12.72 and its inputs; today only every b ≥\n"
        "  10^5,592,406 + 1 and local lemmas are in Lean). Unclaimed.\n"
        "- **(v) A reading of the proof of conjecture 12 by a person.** Unclaimed.\n"
        "- **(w) Third recomputations of the ledgers of C12.64, C12.66 and C12.67** (each recomputed by one referee only).\n"
        "  Unclaimed.\n")
files[O] = t[:j].rstrip("\n") + "\n" + NEW2 + t[j:]
rep(O, "- **(a) Conjecture 12, b − 1 = 8·prime: (O8) below 200,000,000.**",
    "- **(a) Conjecture 12, b − 1 = 8·prime: (O8) below 200,000,000.** [Claimed 2026-12-19: issue 107, Lumen, section 1(d).]")
rep(O, "- **(d) Conjecture 12, the finite range.**", f"- **(d) Conjecture 12, the finite range.** [Done {DAY}: C12.72, conjecture 12 settled; section 1(d).]")
rep(O, "- **(t) Sharper thresholds for Corollary 12:**", f"- **(t) Sharper thresholds for Corollary 12:** [Done {DAY} for conjecture 12: C12.72.]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[6789] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
t = get(PP); t2, n = re.subn(r'\n[ ]*"contrib-checks/pr104/", "contrib-checks/pr106/",[^\n]*', "", t); assert n == 1; files[PP] = t2
rep(PP, '"C12.68", "C12.69",', '"C12.68", "C12.69", "C12.70", "C12.71", "C12.72",')

# ================= LEDGER, JOURNAL =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: CONJECTURE 12 SETTLED (C12.72; C12.70, C12.71; Lumen, PRs 104, 106; five referees incl. a third reading of the chain in the gap): written proof with computations above 16,000,000, exact computation below; AI-checked, not in Lean as a whole, not read by a person; weakest inputs: range A of C12.16, the exact run C12.44, the one-referee ledgers of C12.64, C12.66, C12.67. Second run of range A in progress. eventeo on 11:46–12:11 UTC, then off; the M4 for B and C.** |"; hit += 1
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: the residual triples closed (C12.70, C12.71): the classification of long ends holds in the whole gap; conjecture 12 settled (C12.72).** |"; hit += 1
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: #12 settled (C12.72; written with computations, AI-checked, not in Lean as a whole): seven of twelve settled here.** |"; hit += 1
assert hit == 3, hit
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-19"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** **conjecture 12 settled** (C12.70–C12.72; Lumen, pull requests 104 and 106; five referees, none negative, including the third reading of the chain in the gap; findings posted 12:16 (106) and 12:40 UTC (104)): the only nice two-run root in any base is 69 in base 10. Written proof with computations above 16,000,000, exact computation below; AI-checked, not in Lean as a whole, not read by a person; weakest inputs named (range A of C12.16, C12.44, the one-referee ledgers of C12.64, C12.66, C12.67). Second run of range A started 12:41 UTC. Claim: issue 107. Machines: eventeo on 11:46–12:11 UTC, then off; the M4 for B and C. Deviations as reported: B of 106, one call past its timeout (the harness wrote a small file under /tmp on ivory) and two sub-second text edits by python on ivory; B of 104, a sub-second input generator on ivory; A of 104, one sub-second script on ivory; A of 106 read NOTES.md in full before writing FIRST.md. Usage at 12:40 UTC: 78 % / 68 % (estimates).\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
