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

# constants of round 79 (LEAN79, MAP79, WEAK79, BASES)
src79 = (R/"RECORDER-SCRATCH/r79.py").read_text()
ns = {"DAY": DAY, "ST": "17:35", "R": R, "re": re}
exec(src79[src79.index("src75 = "):src79.index("NOTP = ")], ns)
LEAN79 = ns["LEAN"]; MAP79 = ns["MAP"]; WEAK79 = ns["WEAK"]; BASES = ns["BASES"]
L79c = LEAN79[0].upper() + LEAN79[1:]
MARK = f" [superseded {DAY} {ST} UTC: now 23 hypotheses, two narrowed, 16 statements proved, nine audits (F12S.12)]"

LEAN = ("the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.12; 118 files, "
        "nine audits): `conj12_of_remaining10 : Remaining10 → Niceness.conj12` derives Dan's statement, imported unchanged, from "
        "23 recorded results taken as hypotheses, two of them narrowed (C12.45 only for 3 ≤ i ≤ 10; C12.46 only at its 194 "
        "bases with i ≤ 10 or m < 10⁹), with 16 statements proved there; `c12_37` and `c12_58` are DERIVED in Lean from six "
        "other hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is NOT proved, it is no "
        "longer used; this is not a Lean proof of conjecture 12")
EXACT = ("`c12_37` and `c12_58` are DERIVED in Lean from six other hypotheses, which remain hypotheses; they are not proved "
         "outright. The written part and computation of C12.37 and the certifier run of C12.58 are no longer inputs of the main "
         "theorem; they remain an independent second route outside the package.")
SIX = "C12.64, C12.65 (b), C12.67, C12.68, C12.69 (below 10⁹) and C12.63 (i) (from 10⁹)"
MAP = ("By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a "
       "result), of the 23 hypotheses **11 are written mathematics** (in Round 5's ranking: C12.45 for 3 ≤ i ≤ 10, C12.62, "
       "C12.69, C12.64, C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34), each more than eight legs away and, for "
       "ranks 4 to 10, needing a certified evaluator, and **12 contain computations a kernel cannot replay** (C12.1, C12.9, "
       "C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b), C12.41, C12.35, C12.40, C12.38, C12.46 as narrowed).")
assert MAP79.count("C12.37, ") == 1 and MAP79.count("C12.58, ") == 1
WEAK = WEAK79.replace("with 14 statements proved there by now (F12S.3–F12S.11)", "with 16 statements proved there by now (F12S.3–F12S.12)")
assert WEAK != WEAK79
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
          + BASES + "; every contributed step checked at least twice by independent AI referees; the chain read a third time "
          "as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; " + LEAN + "; separately every b ≥ 10^5,592,406 + 1 in "
          "Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the "
          "contributor Lumen (pull requests 60–106) on top of this program's XII-series. " + WEAK + ". " + MAP)
NOTP = "This is not a Lean proof of conjecture 12."

E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T12 = f"""## F12S.12 Conjecture 12 in Lean, round INT9: `c12_37` and `c12_58` derived from six other hypotheses (`conj12_of_remaining10`, 23 hypotheses, two of them narrowed); 16 statements proved; 118 files; the ninth audit. {NOTP} (2026-12-20 18:21–19:02 UTC; eventeo; `F12S/conj12s/NOTES-INT9.md`, `AUDIT-INT9.md`, `README.md`, `build-all.log`)

- **What it is:** the eleven Lean files of pull requests 134 (`dyadic-row`, C12.79) and 136 (`seven-row`, C12.80) copied
  byte-identical into `Lumen/` (11 of 11 identical by `cmp`). `F12S/C37C58.lean`: `c12_37_of_six` and `c12_58_of_six`,
  each the contributed theorem (`Lumen.Dyadic.c12_37`, `Lumen.Seven.c12_58`) applied to the six fields `c12_64`, `c12_65b`,
  `c12_67`, `c12_68`, `c12_69`, `c12_63i`. `F12S/Remaining10.lean`: `Remaining10` = `Remaining9` without the fields
  `c12_37` and `c12_58` (23 fields); `remaining9_of_remaining10`, `remaining10_of_remaining9`;
  `conj12_of_remaining10`. 23 named hypotheses, two of them narrowed (`c12_45r`, `c12_46r`, as in F12S.11): 11 written,
  12 others (the designers' grouping; both removed fields were in the "others" group).
- **Exact wording:** {EXACT} The six are {SIX}; they are unchanged and still hypotheses.
- **Build:** full rebuild from empty, 118 of 118 files exit 0, no `sorry`, 41 of 41 axiom lines exactly [propext,
  Classical.choice, Quot.sound] (integrator 18:25:33–18:40:31 UTC; the auditor's own rebuild from empty also 118 of 118).
- **Audit verdict (verbatim):** "**NO DEFECT IN THE LEAN, IN THE COPIES OR IN THE RECORD-LEVEL DEPENDENCY. ONE WORDING DEFECT IN `README.md`.** Remarks (§9) are not defects."
  The auditor found `Remaining10`'s 23 fields Expr-identical to those of `Remaining9`, the two derivations' binders and
  conclusions Expr-identical to the six fields and to `c12_37`, `c12_58`, and checked circularity at the Lean level (no
  constant in the cones of the two derivations takes either type as a hypothesis) and at the record level (none found for
  any of the six: each recorded proof is stated for every m in its range and none cites C12.37 or C12.58; C12.63 (ii)
  does rest on C12.55 and so on C12.37 at 2^i, but only part (i) is a field: remark R5). The wording defect: the README
  sentence about C12.58 said more than is derived (C12.58's bar .092m is not derived; the Lean gives no end ≥ ⌈m/10⌉
  and the field). Remark R2: the trust of `conj12_of_remaining10` does not grow (the six were already hypotheses); the
  old proofs remain a second route. The defect and two remarks were corrected by the director in
  `int-tools/gen_readme10.py`; README regenerated 19:02 UTC. Not covered: the truth of the 23 hypotheses; a line-by-line
  reading of the six proofs (about 2,700 lines), so an unnamed use of the two rows inside an argument is not excluded by
  the auditor; the earlier audited files; the kernel and Mathlib.
- **Integrator's deviations (`NOTES-INT9.md` §7):** `CheckAll` also prints `remaining10_of_remaining9` (41 lines rather
  than 40); `int-tools/CheckInt9.lean` is a tool outside the build list. None in the Lean.
- {NOTP} Nine audits now.

"""
TC2 = f"""## C2.1 Conjecture 2, an assessment before any fifth round: PARKED AS A JUDGMENT; the status stays open (2026-12-20 18:12–18:49 UTC; `DAN12/C2/ASSESSMENT.md` (amended 18:43 UTC), `DAN12/C2/CHECK-LEMMA2.md`, `DAN12/C2/CHECK-AMENDMENT.md`, `DAN12/C2/G/PLAN.md`, `DAN12/C2/G/RESULTS.md`, `DAN12/C2/check/`)

- **What it is:** an assessment by one assessor; the problem was not attempted. One independent referee wrote two reports
  (`CHECK-LEMMA2.md`: Lemmas 2 and 3; `CHECK-AMENDMENT.md`: Lemma 2b, Lemma 4, angle G). Where they differ, the
  referee's strength is recorded here: `CHECK-AMENDMENT.md` §1 lists the sentences of the assessment that still say more
  than is shown.
- **Verdict: PARKED AS A JUDGMENT** (no method in hand that escapes the classes below; it does not need angle G closed).
- **Lemma 2 (referee: PROVED AS STATED):** for any finite abelian group and any map of the candidates into it, a
  certificate made of exact values of the character sums on a set of characters plus ONE upper bound on the modulus of
  each other character sum has value at least the count it bounds on the annihilator of that set; with no exact part
  it is at least 1. It closes only those certificates. With an exact part it gives necessary conditions, and what blocks
  is the mass condition (the exact part must carry more than half of the ℓ¹ mass), not the view. That evaluating half
  the mass costs as much as the trees is a judgment; the measurement behind it (X4.3: 10³–10⁹ sums per candidate) is
  for the square-only event on a few subtrees at bases 12–20 and did not measure the half-mass condition.
- **Lemma 2b (referee: PROVED AS STATED,** with the reading "valid for every vector with those moduli"**):** a remainder
  bound blind to the phases of the coefficients, or of the sums, is no better than the per-mode one. The assessment's
  sentence after it goes further than the lemma.
- **Lemma 3 (referee: PROVED, with two wording repairs):** 0 ≤ r < b^k; the fibre clause holds only for k ≤ p < f.
- **Lemma 4 (referee: PROVED, narrower by one hypothesis):** in the uniform model a smoothed count (a majorant of the
  event that is a sum of functions of at most d positions, 2 ≤ d ≤ b) has average at least (b − 1)(b − 2)/b^d; the
  corollary "at least 1" needs b ≥ 4 (it fails at b = 3).
- **Angle G (aggregate or phase-sensitive error bounds), in the referee's wording:** undecided by its pre-set criterion
  (K2, K3 hold; K1 fails only at bases 12–14, where the certificates interpolate fewer candidates than weights; no
  survival clause met). In the two measured families of smoothed counts the value is a fixed share of the set and the
  order needed grows with the base (bases 12–29, measured); phase-blind aggregate bounds are no better than per-mode
  ones (Lemma 2b); smoothed counts of order ≤ L + 1 fail in the uniform model (Lemma 4, b ≥ 4). The general class is
  open with no candidate method. Not pursued. **The file times cannot confirm that the criterion was written before the
  results** (`G/PLAN.md` was last written 4 ms after `G/RESULTS.md`); that rests on the assessor's statement alone.
- **The new tools** (Theorem S, the conjecture 10 laws, conjectures 5 and 6), by the assessment: they give nothing for
  listing (they bound sizes or assert uniformity; a judgment). The practical question, a constant factor of 2 at bases
  60 to 100: no (the measured ceilings of the pairing are ×1.99 for a free and perfect skip test, ×1.18 for the best
  exact variant, ×1.36 with free auxiliary data: CEIL.1, BX.2a). Lemma 1 (a model statement, not a proof): above
  b ≈ 2.2·10⁴ the literal statement fails under the uniform model.
- **Reopening conditions (§5):** R1, an exact evaluation in |P|^(1−δ) operations of a non-trivial digit-product sum along
  squares, or of a pair-collision count for (n², n³); R2, an algorithm or lower bound for listing pairs under a sparse
  test on an interior block of a product (watch items O3, O5); R3, a new exact necessary condition readable from a
  partial view that passes the overlap-exchange benchmark; R4, a local law at single labels with an explicit error;
  R5, a measured structural gain of ×1.3 or more on the pairing; R6, a valid upper bound for the count within a factor
  1/μ of the model by an argument using the phases of coefficients and sums together, not a smoothed count of bounded
  order.
- **Trust:** one assessor, one referee. The referee recomputed angle G's two sets at base 12 in exact arithmetic and V_CS
  at base 29; not checked: the confirmation numbers at bases 28 and 29 and the rest of `G/RESULTS.md`, the ridge
  minimisation of `G/gcert.c`, angle C. The referee's runs on eventeo, the experiment on the M4.

"""
T13 = f"""## F12S.13 Conjecture 12 in Lean, layer I: can the kernel check the sinc/π ledgers? A feasibility study with a proof of concept (an assessment, not a result about conjecture 12) (2026-12-20 16:33–17:34 UTC; eventeo; `F12S/DESIGN-LAYER-I.md`; its Lean files are not published)

- **The answer in short (the designer's):** GO against its two kill criteria. The rows can be checked by the kernel through
  a checker on natural numbers whose soundness is proved once ("if the function returns `true` on (L, N, r, u₀), the
  row's real-number inequality holds"); each row is closed by `decide +kernel`; only the standard axioms [propext,
  Classical.choice, Quot.sound]; no `native_decide`, no `sorry`.
- **Done:** five real rows of the C12.62 ledger proved (the smallest-margin case at 1.6 % room, and four of other kinds),
  25 to 29 s of wall time per compile and about 8.3 to 8.6 GB peak each.
- **Not done:** a C12.55s row (field `c12_55s`) is not proved: its statement compiles and the kernel evaluated its
  computational core in 73.5 s (12.6 GB), but the soundness theorem for its error bound was not written.
- **Kernel time per ledger, extrapolated:** times per row are measured for `c12_62` and `c12_55s` and otherwise scaled;
  the row sizes of `c12_63i`, `c12_67`, `c12_68`, `c12_69`, `c12_39` were not measured. Estimates: `c12_62` 1 to 2.5 h;
  `c12_64` about 1.7 h; `c12_63i` 50 to 75 h; `c12_67` 11 to 30 h; `c12_68` about 180 to 480 single-core hours.
  Proof-producing arithmetic (`norm_num` per row) is a no-go for these ledgers (137 ms per sine enclosure, about 40 min
  per row).
- **Legs (the designer's estimate):** about 5 to the 354 cases of `c12_62`, 7 to 8 for its whole ledger, against a kill
  threshold of 15.
- **What it does not do:** the evaluator alone discharges no hypothesis; the analytic layers that reduce a field to its
  rows stay separate work.
- **Trust:** a study by one designer; its Lean compiled on eventeo; not refereed. Whether to build on it is with the user.

"""
def pr_entry(ident, pr, d, title, body):
    return f"## {ident} {title} (2026-12-20; pull request {pr}, `contrib/lumen/{d}/`; checks `contrib-checks/pr{pr}/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-20d.md`)\n\n" + body + "\n"
T80 = pr_entry("C12.80", 136, "seven-row",
 "Conjecture 12, the row b − 1 = 7·2^i, 22 ≤ i ≤ 43, in Lean from six recorded results (`Lumen.Seven.c12_58`; contributed by Lumen; PROVED IN LEAN, given the six)",
 f"""- **Statement:** for every i with 22 ≤ i ≤ 43, base 7·2^i + 1 has no nice two-run number, and no digit has an end
  ≥ ⌈m/10⌉, provided {SIX} hold as typed in the package. `Lumen.Seven.c12_58` applied to the six projections has
  exactly the type of the field `c12_58`; its cone contains none of `c12_58`, `c12_55s`, `c12_55f`, `In55`,
  `c12_70_holds`; it does not use pull request 134's conclusion.
- **Referees:** A: "PROVED AS STATED (in Lean, assuming the six field types)" (compiled against the full package
  unmodified, standard axioms; 44 `decide +kernel` certificates; 308 certificates (44 × 7) recounted). B: "PROVED AS
  STATED" (as mathematics): the digit list, derived three ways (own derivation before reading the proof, a literal
  application of the six statements at i = 22 to 26 and 28, and the ledger), equals the certified one, 308 digits;
  every one of the 616 certified repeats recomputed; largest exact end among those computed 0.089733·m.
- **Weaker than the recorded C12.58:** the derived statement uses the bar m/10, not C12.58's 0.092·m, and is conditional
  on the six; it gives exactly the field, which does not need the 0.092 bound.
- **Use:** in the package as `c12_58_of_six` (F12S.12). {NOTP}""")
T79 = pr_entry("C12.79", 134, "dyadic-row",
 "Conjecture 12, the row b − 1 = 2^e, e ≥ 24, in Lean from six recorded results (`Lumen.Dyadic.c12_37`; contributed by Lumen; PROVED IN LEAN, given the six)",
 f"""- **Statement:** for every e ≥ 24 and m = 2^e, no digit 0 ≤ x ≤ m has an end ≥ ⌈m/10⌉, so base 2^e + 1 has no nice
  two-run number, provided {SIX} hold as typed in the package. `Lumen.Dyadic.c12_37` applied to the six projections
  has exactly the type of the field `c12_37`; cone clean.
- **Referees:** A: "PROVED AS STATED (in Lean, conditional on the six fields)" (compiled against the full package
  unmodified, standard axioms). B: "PROVED AS STATED (conditionally on the six fields, as claimed)": the reduction is
  complete, read from the foundations. Both recomputed the eight rows of the table and the twelve kernel-checked
  witnesses (24 ≤ e ≤ 29). B also checked ALL 16,777,215 digits at e = 24: none long (so base 2²⁴ + 1 is settled
  without the six fields).
- **Same statement as the recorded C12.37; its support changes** (from a written proof for e ≥ 30 and an exhaustive
  computation for 24 ≤ e ≤ 29 to a Lean derivation from six other hypotheses; the old proof remains a second route).
- **Use:** in the package as `c12_37_of_six` (F12S.12). {NOTP}""")
T78 = pr_entry("C12.78", 132, "cube-pair",
 "Conjecture 12, the class (4; 2; 16) at moduli with an odd divisor t ≥ 7 of m/2: no long end (`Lumen.CubePair.no_long`, `fours`, `shape`; contributed by Lumen; PROVED IN LEAN AS STATED); no effect on the package",
 f"""- **Statement (`no_long`):** for naturals m, x, t, an integer A and ε = ±1: if 1 ≤ x < m, x³ = 2mA + 8ε, t is odd,
  t ≥ 7, 2t ∣ m and m ≥ 10⁶·t², then neither end of x in base m + 1 reaches ⌈m/10⌉. No condition on A, admissibility or
  gcd(x², m). The Lean statement's hypothesis m ≥ 16,000,000 is redundant (10⁶·t² ≥ 4.9·10⁷).
- **`fours`:** the class (4; 2; 16) has no long digit at m ≥ 9·10¹² when m has an odd t with 7 ≤ t ≤ 3000 and 2t ∣ m (at
  t = 3000 the cutoff is exactly 10⁶·t² = 9·10¹²). **`shape`:** at m = 4RP with R odd, R ≤ 3000, R ≠ 5 (and 3 ∣ P if
  R = 3), a long end forces R = 1. The binding margin is 1/100 + 1/9 < 1/8 (room 7/1800).
- **Referees:** A: "PROVED AS STATED (in Lean, against our full package, unmodified)". B: "PROVED AS STATED (as
  mathematics)": every root at 28 moduli satisfying the hypothesis tested exactly, no long end; the size hypothesis is
  needed in kind (long ends at m = 4P and 8P with t = P, at every modulus tried), but its constant is far from sharp.
- **No effect on the package:** A proved in Lean (`checkA132_disjoint`) that for m ≥ 9·10¹² no such t exists at
  m = 4P, 8P, 2^i, 3·2^i, the four shapes to which `c12_55f_of_shapes` reduces the field `c12_55f`; `fours` gives the
  field only at moduli with such a t. `c12_55f` stays NOT proved and unused (F12S.11). {NOTP}""")
rep(E, HDR, HDR + T12 + TC2 + T13 + T80 + T79 + T78)

S6 = f"- **Since** ({DAY} {ST} UTC): one of the six hypotheses of the Lean package from which `c12_37` and `c12_58` are derived (C12.79, C12.80, F12S.12); unchanged, and still a hypothesis: nothing proves it in Lean."
since(E, "## C12.37 ", f"- **Since** ({DAY} {ST} UTC): the same statement is derived in Lean from six other recorded results taken as hypotheses ({SIX}) by the contributed `Lumen.Dyadic.c12_37` (pull request 134, C12.79); in the package it is DERIVED, not proved outright (F12S.12). The support changes; this entry's written part and computation are no longer inputs of the main theorem and remain an independent second route. Referee B of 134 checked all 16,777,215 digits at e = 24: none long.")
since(E, "## C12.58 ", f"- **Since** ({DAY} {ST} UTC): a WEAKER statement (bar m/10, not 0.092·m) is derived in Lean from six other recorded results taken as hypotheses ({SIX}) by the contributed `Lumen.Seven.c12_58` (pull request 136, C12.80); it gives exactly the field `c12_58`, which is DERIVED in the package, not proved outright (F12S.12). This entry's certifier run is no longer an input of the main theorem and remains an independent second route; its sharper bar 0.092·m is not derived.")
since(E, "## C12.55 ", f"- **Since** ({DAY} {ST} UTC): pull request 132 (C12.78) proves in Lean that the class (4; 2; 16) has no long digit at m ≥ 9·10¹² when m/2 has an odd divisor 7 ≤ t ≤ 3000; none of the four shapes m = 4P, 8P, 2^i, 3·2^i left of C12.55b's field has one, so C12.55b stays NOT proved in Lean and unused there.")
for h in ["## C12.64 ", "## C12.65 ", "## C12.67 ", "## C12.68 ", "## C12.69 "]:
    since(E, h, S6)
since(E, "## C12.63 ", S6.replace("one of the six", "part (i) is one of the six") + " Part (ii) rests on C12.55 and so on C12.37 at 2^i (audit INT9, remark R5); only part (i) is a field.")
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC): {LEAN}. {EXACT} {MAP}")

P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
for p in [P, D]:
    t = get(p); i = t.index("- **Where it stands (2026-12-20, updated 17:35 UTC):**"); j = t.index("\n", i)
    files[p] = t[:i] + f"- **Where it stands ({DAY}, updated {ST} UTC):** " + STATUS + " [The wording of 17:35 UTC is superseded.]" + t[j:]
nmark = 0
for p in [P, D, F, O, E]:
    t = get(p); n0 = t.count(MARK)
    t = t.replace(L79c + ".", L79c + MARK + ".").replace(LEAN79 + ";", LEAN79 + MARK + ";").replace(LEAN79 + ".", LEAN79 + MARK + ".")
    nmark += t.count(MARK) - n0; files[p] = t
print("marks", nmark)
NEWB = (f"- **In Lean, since {DAY} {ST} UTC:** " + LEAN[0].upper() + LEAN[1:] + ". " + EXACT + " Records: C12.78–C12.80 (pull "
        "requests 132, 134, 136; 132 has no effect on the package), F12S.12 (INT9), F12S.13 (the layer-I study: GO against its "
        "kill criteria, five C12.62 rows proved by the kernel through a checker whose soundness is proved once; it discharges "
        "no hypothesis; whether to build on it is with the user). " + MAP + "\n")
t = get(P); i = t.index("- **In Lean, since 2026-12-20 17:35 UTC:**"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "(`contrib/lumen/balanced-clt/`); each checked twice here. All sixty-four contributed by Lumen.",
    "(`contrib/lumen/balanced-clt/`); each checked twice here.; conjecture 12: the class (4; 2; 16) at moduli with an odd "
    "divisor 7 ≤ t ≤ 3000 of m/2 (`contrib/lumen/cube-pair/`; no effect on the Lean package), and in Lean, from six recorded "
    "results taken as hypotheses, the rows 2^e, e ≥ 24 (`contrib/lumen/dyadic-row/`) and 7·2^i, 22 ≤ i ≤ 43 "
    "(`contrib/lumen/seven-row/`); each checked twice here. All sixty-seven contributed by Lumen.")
C2LINE = ("**C2.1 (2026-12-20): an assessment, PARKED AS A JUDGMENT; status open.** Refereed: Lemma 2 (certificates of exact "
          "character sums plus one modulus bound per other character are closed by proof; an exact part must carry more "
          "than half of the ℓ¹ mass), Lemma 2b (phase-blind aggregate bounds are no better than per-mode ones), Lemma 3 (two "
          "wording repairs), Lemma 4 (b ≥ 4); angle G undecided by its pre-set criterion, not pursued; reopening conditions "
          "R1–R6")
rep(P, "  [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/`.\n",
    "  [`BX/`](BX/), [`N5/`](N5/), `PUSH24/X/`.\n- **Assessment (2026-12-20):** " + C2LINE + " ([`C2/`](C2/)).\n")
t = get(D); i = t.index("### Conjecture 2:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - " + C2LINE + " (`DAN12/C2/ASSESSMENT.md` §5)\n" + t[j:]
t = get(D); i = t.index("### Conjecture 2:"); j = t.index("- **Angles tried:**", i); k = t.index("\n", j)
files[D] = t[:k] + (f"; {DAY} (C2.1): certificates with per-mode size bounds (closed by Lemma 2), phase-blind aggregate bounds "
           "(Lemma 2b), smoothed counts of bounded order (two families measured at bases 12–29 scale against; Lemma 4 in the "
           "uniform model)") + t[k:]
rep(D, "- **Angles not yet tried:** a decision or counting method that never lists pairs (hull stepping is out); structure of the lists (see #4)",
    f"- **Angles not yet tried:** none with a candidate method; the general class of phase-sensitive aggregate upper bounds (angle G) is open with no candidate; reopening conditions R1–R6 in `DAN12/C2/ASSESSMENT.md` §5 [replaced {DAY} {ST} UTC; before: a decision or counting method that never lists pairs (hull stepping is out); structure of the lists (see #4)]")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **C12.78–C12.80, F12S.12, F12S.13 (" + DAY + "): " + LEAN + ". " + EXACT.replace("**", "") + " " + MAP.replace("**", "") + " Pull request 132 (C12.78) has no effect on the package; F12S.13 is a feasibility study for layer I (an assessment).**\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.78–C12.80, F12S.12, F12S.13, C2.1 recorded**: #12's assembly: `c12_37`, `c12_58` derived from six other hypotheses (pull requests 134, 136); 23 hypotheses, two narrowed, 16 statements proved, nine audits (not a Lean proof of #12); pull request 132 no effect on the package; layer-I study GO against its kill criteria (an assessment); #2 assessed and parked as a judgment (status open).\n")
t = get(F); i = t.index("**Since 2026-12-20 17:35 UTC: 25 hypotheses, two narrowed, 14 statements proved.**"); j = t.index("\n\n", i)
files[F] = (t[:j] + f"\n\n**Since {DAY} {ST} UTC: 23 hypotheses, two narrowed, 16 statements proved.** " + LEAN[0].upper() + LEAN[1:] + ". "
            + EXACT + " " + MAP.replace("**", "") + " Conjecture 12's status and the count of settled conjectures (seven) do not change." + t[j:])
rep(F, "F12S.9, F12S.10, F12S.11,", "F12S.9, F12S.10, F12S.11, F12S.12, F12S.13, C12.78, C12.79, C12.80, C2.1,")

rep(O, "3·2^i; at 2^i a proof would still give the written part of C12.37 from e = 44 (lead L2).]",
    "3·2^i; at 2^i a proof would still give the written part of C12.37 from e = 44 (lead L2).] [" + DAY + " " + ST + " UTC: claims 131, 133 and 135\n"
    "  delivered (pull requests 132, 134, 136; C12.78–C12.80): 132 proves the class (4; 2; 16) only at moduli where m/2 has an\n"
    "  odd divisor 7 ≤ t ≤ 3000, which none of the four shapes has, so `c12_55f` stays bypassed, not proved; 134 and 136 derive\n"
    "  `c12_37` and `c12_58` in Lean from six other hypotheses, which remain (F12S.12).] **Claimed: a common Lean reduction for\n"
    "  C12.45 and C12.46 on the mixed powers 2^i·3^j (issue 137, the contributor Lumen, acknowledged 17:42 UTC with a note that\n"
    "  `smooth_big` already covers i ≥ 11 at m ≥ 10⁹ (F12S.11), so what is open there is 3 ≤ i ≤ 10 at m ≥ 10⁹ and the bases of\n"
    "  C12.46 below 10⁹).**")
rep(O, "121, 123, 125, 127 and 129 were delivered and are closed.", "121, 123, 125, 127, 129, 131, 133 and 135 were delivered and are closed.")
t = get(O); i = t.index("- **(x3) Then the 13 written hypotheses"); j = t.index("\n- **(x4)", i)
files[O] = t[:j] + f" [{DAY} {ST} UTC: the package now has 23 hypotheses (F12S.12): the same 11 written, and 12 others; `c12_37` and `c12_58` are derived from six of the remaining hypotheses (C12.64, C12.65 (b), C12.67, C12.68, C12.69, C12.63 (i)), which remain hypotheses.]" + t[j:]
rep(O, "  shape 2^i (would give the written part of C12.37 from e = 44); L3, walls for the table of C12.68 (at least 15 legs).",
    f"  shape 2^i (would give the written part of C12.37 from e = 44); L3, walls for the table of C12.68 (at least 15 legs). [{DAY} {ST} UTC:\n  `c12_37` is now derived from six other hypotheses (F12S.12).]")
rep(O, "  per field from 7 to 43,456; margins down to 1.6 % relative and 1.56·10⁻⁵ absolute). Unclaimed.",
    "  per field from 7 to 43,456; margins down to 1.6 % relative and 1.56·10⁻⁵ absolute). Unclaimed. [" + DAY + " " + ST + " UTC: a feasibility\n"
    "  study is in (F12S.13, `F12S/DESIGN-LAYER-I.md`): a checker on natural numbers with soundness proved once, rows by\n"
    "  `decide +kernel`, standard axioms; five real C12.62 rows proved (25–29 s, about 8.4 GB each); a C12.55s row not proved;\n"
    "  kernel time per ledger extrapolated; the evaluator alone discharges no hypothesis. Whether to build on it is with the user.]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

PP = "PUBLIC/publish.py"
t = get(PP); t, n = re.subn(r'\n[ ]*"F12S/DESIGN-LAYER-I.md",[^\n]*', "", t); assert n == 1
t, n = re.subn(r'\n[ ]*"contrib-checks/pr132/", "contrib-checks/pr134/", "contrib-checks/pr136/",[^\n]*', "", t); assert n == 1
files[PP] = t
rep(PP, '"F12S/audit7-work/", "F12S/audit8-work/",   # the INT7/INT8 auditors\' evidence',
    '"F12S/audit7-work/", "F12S/audit8-work/", "F12S/audit9-work/",   # the INT7/INT8/INT9 auditors\' evidence\n'
    '                    "contrib-checks/pr132/B/elines_hits.txt",   # 3.8 MB raw hit list (referee B, pull request 132)')
rep(PP, '"F12S.9", "F12S.10", "F12S.11",', '"F12S.9", "F12S.10", "F12S.11", "F12S.12", "F12S.13",')
rep(PP, '("DAN12/C10D", "C10D"), ("DAN12/C10U", "C10U"), ("DAN12/C12", "C12"),',
    '("DAN12/C10D", "C10D"), ("DAN12/C10U", "C10U"), ("DAN12/C12", "C12"), ("DAN12/C2", "C2"),')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| F12S |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.78–C12.80 (pull requests 132, 134, 136) and F12S.12 (INT9): `conj12_of_remaining10`, 23 hypotheses, two narrowed, 16 statements proved, 118 files, nine audits; `c12_37`, `c12_58` derived from six other hypotheses, which remain; 132 no effect on the package. Not a Lean proof of #12. F12S.13: the layer-I feasibility study (GO against its kill criteria; an assessment; whether to build on it is with the user). Since round 79 about seventeen agent runs (six referees, integrator, auditor, the reviewer and the packager of the second program, its implementer twice, one design-level assessor twice on the larger model, a referee twice). Usage estimate 16 % / 15 % at 19:02 UTC.** |"; hit += 1
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: conjecture 2 assessed (C2.1, `DAN12/C2/`): parked as a judgment, status open; Lemmas 2, 2b, 3, 4 refereed (3 with two wording repairs, 4 for b ≥ 4); angle G undecided by its criterion, not pursued; reopening conditions R1–R6.** |"; hit += 1
assert hit == 2
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-20"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.78–C12.80 (pull requests 132, 134, 136: 132 proved in Lean as stated, no effect on the package; 134 and 136 proved in Lean given six fields, 136 weaker than the recorded C12.58), F12S.12 (INT9: `conj12_of_remaining10`, 23 hypotheses, two narrowed, 16 statements proved, 118 of 118 files, 41 axiom lines standard; audit: no defect in the Lean, the copies or the record-level dependency, one README wording defect, corrected with two remarks in `gen_readme10.py`, README regenerated 19:02 UTC), F12S.13 (the layer-I feasibility study, GO against its kill criteria; whether to build on it is with the user), C2.1 (conjecture 2 parked as a judgment, status open; the referee's strength recorded where it differs from the assessment). Not a Lean proof of conjecture 12. Referees' rule notes: A132 read the notes before writing its first file; B132: one ssh call over the limit was moved to the background by the harness with its output under /tmp on ivory, killed by recorded PIDs and re-run; A136: `/usr/bin/time` missing on eventeo, own wrapper used. Integrator's deviations (`NOTES-INT9.md` §7): `CheckAll` also prints `remaining10_of_remaining9` (41 lines rather than 40); `int-tools/CheckInt9.lean` is a tool outside the build list; none in the Lean. Usage estimate 16 % / 15 % at 19:02 UTC.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
