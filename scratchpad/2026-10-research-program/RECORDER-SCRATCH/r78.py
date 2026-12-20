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

src76 = (R/"RECORDER-SCRATCH/r76.py").read_text()
ns = {"DAY": DAY, "re": re, "ST": "x"}
src75 = (R/"RECORDER-SCRATCH/r75.py").read_text()
exec(src75[src75.index("OLDWEAK_RE ="):src75.index("CORR_BASES =")], ns)
BASES = ns["BASES"]; WEAK75 = ns["WEAK"]
ns76 = {}
exec(src76[src76.index("LEAN = ("):src76.index("WEAK = WEAK75")], ns76)
LEAN76 = ns76["LEAN"]; MAP76 = ns76["MAP"]
WEAK76 = WEAK75.replace("the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)",
                        "the assembly checked in Lean (F12S.2), with eleven statements proved there by now (F12S.3–F12S.7)")
MARK = f" [superseded {DAY} {ST} UTC: now 26 hypotheses, twelve statements proved, seven audits (F12S.9)]"

LEAN = ("the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.9; 99 files, "
        "seven audits): `conj12_of_remaining7 : Remaining7 → Niceness.conj12` derives Dan's statement, imported unchanged, from "
        "26 recorded results taken as hypotheses, with twelve statements proved there (Proposition V; the reduction [C12]; "
        "C12.56; C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, "
        "from C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; C12.65 (a), discharged by contributed Lean (pull "
        "request 130 on top of 124, `Denominator` of 126, and 128) checked by two AI referees and an independent audit of the "
        "integration, read by no person; the endpoints x = 0 and x = m); this is not a Lean proof of conjecture 12")
MAP = ("By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 26 hypotheses "
       "**12 are written mathematics that could enter Lean only after two layers that do not exist** (the projection "
       "framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, "
       "C12.62, C12.63 (i), C12.64, C12.67, C12.68, C12.69, C12.32, C12.34; and **14 contain computations a kernel cannot "
       "replay**: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, "
       "C12.40, C12.38, C12.46.")
WEAK = WEAK75.replace("the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)",
                      "the assembly checked in Lean (F12S.2), with twelve statements proved there by now (F12S.3–F12S.9)")
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
          + BASES + "; every contributed step checked at least twice by independent AI referees; the chain read a third time "
          "as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; " + LEAN + "; separately every b ≥ 10^5,592,406 + 1 in "
          "Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the "
          "contributor Lumen (pull requests 60–106) on top of this program's XII-series. " + WEAK + ". " + MAP)
XII15 = ("XII15 (Theorem S's text) §2 (Lemma A, Corollary A, Lemma B), §3 Lemma C and §4 (Lemma D, Corollary D) are in Lean, "
         "contributed (pull requests 124, 126, 128) and checked by two AI referees each (C12.74–C12.76); two remarks for whoever "
         "formalises further: Proposition 1 uses Corollary D on a mixture of phases, covered literally by neither the written "
         "nor the Lean corollary (it follows from `pointwise`); and `Window.forbidden` alone does not give test (1) of the "
         "chain, while `long` + `lemmaA` + `lift` + `Window.disjoint` do (referee A's `test_one` in `contrib-checks/pr128/A/`)")

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
NOTP = "This is not a Lean proof of conjecture 12."
TF9 = f"""## F12S.9 Conjecture 12 in Lean, round INT7: the hypothesis C12.65 (a) discharged by contributed Lean (`c12_65a_holds`), giving `conj12_of_remaining7 : Remaining7 → Niceness.conj12` with 26 hypotheses and twelve statements proved; 30 byte-identical copies; 99 files; the seventh audit. {NOTP} (2026-12-20 14:49–15:24 UTC; eventeo; `F12S/conj12s/NOTES-INT7.md`, `F12S/conj12s/AUDIT-INT7.md`, `F12S/conj12s/README.md`, `F12S/conj12s/build-all.log`)

- **What it is:** `F12S.c12_65a_holds` is filled by the bare contributed constant `Lumen.FiniteSquare.c12_65a` (pull
  request 130, C12.77, on top of 124, `Denominator` of 126, and 128); `Remaining7` has 26 fields (`Remaining6`'s 27 minus
  `c12_65a`). 30 byte-identical copies: 20 contributed files into `Lumen/` and 10 of our own (`WeylTop/` from
  `LEANC/weyl-top/`, `F12/{{Defs,Digits,Forms,Expsum}}` from `F12/conj12p/`), with `Lumen/SHA256SUMS` and `DEPS-SHA256SUMS`.
  Full rebuild from empty: 99 of 99 files, 21 of 21 axiom lines exactly [propext, Classical.choice, Quot.sound]
  (integrator 14:49:45–15:01:41 UTC; the auditor's own rebuild 15:08:16–15:20:13 UTC).
- **Audit verdict (verbatim):** "**NO DEFECT IN THE LEAN OR IN THE COPIES. ONE WORDING DEFECT IN `README.md`.** Remarks in §7
  are not defects." The wording defect (the README said "two referees" without saying AI referees, read by no person) was
  corrected by the director in `int-tools/gen_readme7.py` and the README regenerated (15:23 UTC). Remarks: the build calls
  bare `lean`, so `autoImplicit` is not set to false as the lakefile says (the statements checked are unaffected);
  `CheckAll.lean`'s doc comment still says "seven forms".
- **The map** (the README, from the designer's assessment): of the 26, 12 need the two layers and 14 are computations.
- {NOTP} Seven audits now (AUDIT, AUDIT-DISCHARGE, AUDIT-NEXT, AUDIT-C0-C57, AUDIT-C55, AUDIT-C43, AUDIT-INT7).

"""
T77 = """## C12.77 Conjecture 12, units with a small square: `small_square` (m ≥ 16·10⁶, unit x, 1 ≤ |d| ≤ 10, x² ≡ d (mod m), t₀ ≥ 20 ⟹ no long end), stronger than C12.65 (a), proved in Lean and filling the package's `c12_65a`: a contributed proof (Lumen, pull request 130), checked twice here (2026-12-20; `contrib/lumen/finite-square/`, `contrib-checks/pr130/`)

- **Statement** (A): for m ≥ 16,000,000 and 1 ≤ x < m with gcd(x, m) = 1, an integer d with 1 ≤ |d| ≤ 10 and x² ≡ d (mod m),
  and t₀ = min(x³ mod m, m − x³ mod m) ≥ 20: neither end of x is long in base m + 1 (J(x), K(x) < ⌈m/10⌉, the package's
  conventions). `c12_65a` is the case |d| ≤ 5, t₀ ≥ 21; its type is exactly the package's field (equal by `rfl`).
- **Referee A** (`CHECK-A.md`): PROVED IN LEAN, AND `c12_65a` FILLS THE FIELD IN THE FULL PACKAGE: 31 files against our
  unmodified sources and the full package, exit 0, standard axioms; `{ R with c12_65a := Lumen.FiniteSquare.c12_65a }`
  typechecks. Margins exact: the upper side 100267/17,000,000 (33/17,000,000 below 59/10000); the lower side
  ≥ 47799761/8000019500, smallest at m = 16,000,039.
- **Referee B** (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED (gcd(d, m) = 1 used but unstated; Lemma C only cited, re-derived
  by B through Gauss sums); slips listed. Remark: t₀² ≡ d³ (mod m), so below t₀ = 4000 only x ≡ ±1, ±2, ±3 occur. The two
  sides cross near m ≈ 1.55·10⁷. 445 real pairs, no long end (longest 4.23·10⁻⁴·m).
- **Trust:** Lean, compiled against the package and audited at integration (F12S.9); two AI referees; read by no person.
  Contributed by Lumen.

"""
T76 = """## C12.76 XII15 §2 in Lean: Lemma A, Corollary A and Lemma B (a)–(d), on the package's own definitions: a contributed Lean proof (Lumen, pull request 128), checked twice here (2026-12-20; `contrib/lumen/square-address/`, `contrib-checks/pr128/`)

- **What it is:** `Address`, `Labels`, `Windows`, `Arc`, compiled against the full package `F12S/conj12s/` on its own
  `F12S.Long`, `JGe`, `KGe`, `LowOK`, `HighOK`, `Niceness.dig`: Lemma A (stronger), Corollary A (stronger), Lemma B (a)–(d)
  (`long` weaker in one respect: an existential cube window; `high`, `low` give the exact ones).
- **Referees:** A: PROVED IN LEAN, WITH REMARKS (exit 0, standard axioms). B: every statement holds, nothing refuted; exact
  tests on every digit of every base 3 … 3000 (4,495,501 digits) and 1.43·10⁹ in-situ instances of Lemma A, 0 failures.
- **Remarks (both):** `Window.forbidden` alone does NOT give test (1) of `unit-residuals` (a counterexample in both
  reports; the written Corollary A has the same loss; the chain cites Lemma A); `long` + `lemmaA` + `lift` +
  `Window.disjoint` do: referee A's `test_one` (`contrib-checks/pr128/A/`) proves (1) against the full package. The low
  square formula needs κ ≥ 2 (at κ = 1 it fails exactly when b | x²), as in XII15.
- **Trust:** Lean, compiled and statement-audited by two AI referees; read by no person. Contributed by Lumen.

"""
T75 = """## C12.75 XII15 §4 in Lean: Lemma D (i)–(iv) and Corollary D: a contributed Lean proof (Lumen, pull request 126), checked twice here (2026-12-20; `contrib/lumen/off-line/`, `contrib-checks/pr126/`)

- **What it is:** Lemma D (i)–(iv) exact or stronger; Corollary D with the summability of Σ|c(v)||v|^(1/2) added (it holds in
  every use, ≤ B₁; without it the written right side is +∞).
- **Referees:** A: PROVED IN LEAN WITH REMARKS (on 124 and our `LEANC/weyl-top/`, `F12/conj12p/`, unmodified; standard
  axioms). B: every statement holds, each XII15 §4 as written or stronger; 102,504 exact instances (m ≤ 10⁷), 0 failures.
- **Remark (A):** Proposition 1 uses the corollary on a convex mixture of phases (Lemma F (i)); neither the written nor the
  Lean corollary covers that literally; `pointwise` and `finite_bound` give it in a few lines.
- **Trust:** Lean, compiled and statement-audited by two AI referees; read by no person. Contributed by Lumen.

"""
T74 = """## C12.74 XII15 §3 Lemma C in Lean (`lemmaC`, `rho_le`): a contributed Lean proof (Lumen, pull request 124), checked twice here (2026-12-20; `contrib/lumen/fejer-all/`, `contrib-checks/pr124/`)

- **What it is:** `lemmaC` is XII15 §3 Lemma C exactly (any r, T ≥ 1, any centre, any β, γ); `rho_le` its last sentence
  (ϱ_T(r) ≤ 1/√r + √r/T). Proof in Lean by energy and Cauchy–Schwarz.
- **Referees:** A: PROVED IN LEAN AS STATED (against our unmodified `LEANC/weyl-top/` and `F12/conj12p`, standard axioms).
  B: `lemmaC` is exactly Lemma C as written; the Lean proof read as mathematics; about 1.46 million evaluations, no
  violation, the bound attained at T = r. Not covered: the Gauss expansion.
- **Trust:** Lean, compiled and statement-audited by two AI referees; read by no person. Contributed by Lumen.

"""
T107 = """## C10.7 The distinct-digit central limit theorem conditional on balanced histograms, in every large base b ≢ 1 (mod 5): a contributed written proof (Lumen, pull request 122), checked twice here; a refinement on the settled conjecture 10 (2026-12-20; `contrib/lumen/balanced-clt/`, `contrib-checks/pr122/`)

- **Statement** (the referees'): for fixed K ≥ 1, 0 ≤ δ < 1/20, large b ≢ 1 (mod 5), the root uniform on any nonempty union
  of classes mod b − 1 (the sieve included), any partition with J_i·b/m_i ≤ K·b^δ and E the exact histogram event: Pr(E) > 0
  and the conditional distribution function of (D − ab)/√(vb) is within C·b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4) of
  normal. Not effective: the threshold is not computed (doubly exponential with the constants as written: B, log log b
  beyond about 1.5·10⁹·K²).
- **Conditional:** GIVEN pull request 118 §§2–5 as re-run in 120 §§2–3 (C10.5, C10.6) and the recorded CLT lemmas (CLT.2).
  The high scale uses 120's method beyond the range its referees checked (U ≤ b^(2/5)); the new §1 replaces each use,
  every one checked by both referees.
- **Referees:** A: PROVED AS STATED, GIVEN; B: PROVED, GIVEN, WITH THE SLIPS. Slips: d_L is of order t³/l (not t²/l);
  c_K = 1/(2304K²) unstated; (5b)^j should be (4b)^j; "Hoeffding" is bounded differences. None changes the statement.
- **Trust:** an asymptotic written proof by an outside contributor, read twice here, conditional as said. No status changes.
  Contributed by Lumen.

"""
rep(E, HDR, HDR + TF9 + T77 + T76 + T75 + T74 + T107)
since(E, "## C12.65 ", f"- **Since** ({DAY} {ST} UTC): part (a) is proved in Lean in a stronger form (C12.77, `small_square`, filling the\n  package's `c12_65a`, F12S.9); part (b) unchanged; the written proof remains the record of the argument.")
since(E, "## C12.42 ", f"- **Since** ({DAY} {ST} UTC): {XII15}.")
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC): {LEAN}. {MAP}")
since(E, "## C10.6 ", f"- **Since** ({DAY} {ST} UTC): used by C10.7 (the CLT conditional on balanced histograms), whose high scale goes beyond\n  the range checked here (U ≤ b^(2/5)), replaced there by its §1.")

# ================= READMEs, FINDINGS, OPEN =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
for p in [P, D]:
    t = get(p); i = t.index("- **Where it stands (2026-12-20, updated 05:08 UTC):**"); j = t.index("\n", i)
    files[p] = t[:i] + f"- **Where it stands ({DAY}, updated {ST} UTC):** " + STATUS + " [The wording of 05:08 UTC is superseded.]" + t[j:]
for p in [P, D, F, O, E]:
    t = get(p); L76c = LEAN76[0].upper() + LEAN76[1:]
    t = t.replace(L76c, L76c + MARK)
    # avoid touching the new LEAN (different text)
    t = t.replace(LEAN76 + ";", LEAN76 + MARK + ";").replace(LEAN76 + ".", LEAN76 + MARK + ".")
    files[p] = t
NEWB = (f"- **In Lean, since {DAY} {ST} UTC:** " + LEAN[0].upper() + LEAN[1:] + ". Records: F12S.9, C12.74–C12.77. " + XII15[0].upper() + XII15[1:] + ". " + MAP + "\n")
t = get(P); i = t.index("- **In Lean, since 2026-12-20 05:08 UTC:**"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/),",
    "- **Since 2026-12-20 (later):** **C10.7 (contributed by Lumen, pull request 122; proved, given C10.5, C10.6 and CLT.2):** the "
    "distinct-digit central limit theorem conditional on balanced histograms, in every large base b ≢ 1 (mod 5), rate "
    "b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4); not effective. A refinement; the status does not change.\n- **Read:** [`LEAN610/conj10/`](LEAN610/conj10/),")
rep(P, "  to `contrib-checks/pr114/`.", "  to `contrib-checks/pr130/`.")
rep(P, " All fifty-nine contributed by Lumen.",
    "; conjecture 12 in Lean: XII15 §3 Lemma C (`contrib/lumen/fejer-all/`), §4 Lemma D and Corollary D"
    " (`contrib/lumen/off-line/`), §2 Lemmas A, B and Corollary A (`contrib/lumen/square-address/`) and C12.65 (a) in a stronger"
    " form (`contrib/lumen/finite-square/`); conjecture 10, the central limit theorem conditional on balanced histograms"
    " (`contrib/lumen/balanced-clt/`); each checked twice here. All sixty-four contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **F12S.9, C12.74–C12.77 (" + DAY + "): " + LEAN + ". " + MAP.replace("**", "") + "**\n" + t[j:]
t = get(D); i = t.index("### Conjecture 10:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **C10.7 (" + DAY + ", contributed by Lumen, pull request 122, checked twice): the distinct-digit CLT conditional on balanced histograms, large b ≢ 1 (mod 5); given C10.5, C10.6, CLT.2; not effective.**\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.74–C12.77, F12S.9, C10.7 recorded**: XII15 §§2–4 lemmas in Lean (contributed); C12.65 (a) in Lean, stronger; #12's assembly now 26 hypotheses, twelve proved, seven audits (not a Lean proof of #12); #10 conditional CLT. Claim: issue 131.\n")
t = get(F); i = t.index("**Since 2026-12-20 05:08 UTC: eleven statements proved in Lean"); j = t.index("\n\n", i)
files[F] = (t[:j] + f"\n\n**Since {DAY} {ST} UTC: twelve statements proved in Lean, 26 hypotheses.** " + LEAN[0].upper() + LEAN[1:] + ". "
            + XII15[0].upper() + XII15[1:] + ". " + MAP.replace("**", "") + " Conjecture 12's status and the count of settled conjectures (seven) do not change." + t[j:])
t = get(F); i = t.index("**The cutoff 125, §2 in Lean, explicit thresholds"); j = t.index("\n\n", i)
files[F] = t[:j] + "\n\n**The central limit theorem conditional on balanced histograms (contributed by Lumen, pull request 122, read twice; 2026-12-20).** For fixed K ≥ 1, 0 ≤ δ < 1/20 and large b ≢ 1 (mod 5), on any nonempty union of classes and any partition with J_i·b/m_i ≤ K·b^δ, the number of distinct digits conditional on the exact histogram is normal within C·b^(−1/4+δ/2)(ln b)^(3/4)(ln ln b)^(−1/4); given C10.5, C10.6 and CLT.2; not effective (C10.7). A refinement on the settled conjecture 10." + t[j:]
rep(F, "C10.5, C10.6,", "C10.5, C10.6, C10.7, C12.74, C12.75, C12.76, C12.77, F12S.9,")
rep(O, "**Claimed: item 2(f), the distinct-digit central limit theorem on residue classes\n  and after conditioning (issue 121, the contributor Lumen, acknowledged).**",
    f"[Delivered {DAY}: issue 121, C10.7; issues 125, 127, 129, C12.74–C12.77 (with 123).] **Claimed: a direct Lean exclusion for the\n  class (4; 2; 16), aimed at the hypothesis `c12_55f` (issue 131, the contributor Lumen, acknowledged).**")
rep(O, "115, 117 and 119 were delivered and are closed.", "115, 117, 119, 121, 123, 125, 127 and 129 were delivered and are closed.")
rep(O, "- **(x3) Then the 13 written hypotheses that need (x1) and (x2):** C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i),\n  C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34. Unclaimed.",
    f"- **(x3) Then the 13 written hypotheses that need (x1) and (x2):** C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i),\n  C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34. Unclaimed. [{DAY} {ST} UTC: C12.65 (a) is discharged (C12.77, F12S.9);\n  the package now has 26 hypotheses, 12 written ones here; C12.55b is aimed at by claim 131; for (x1), XII15 §§2–4's lemmas\n  are in Lean (C12.74–C12.76).]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
t = get(PP); t, n = re.subn(r'\n[ ]*"contrib-checks/pr122/", "contrib-checks/pr124/", "contrib-checks/pr126/", "contrib-checks/pr128/", "contrib-checks/pr130/",[^\n]*', "", t); assert n == 1; files[PP] = t
rep(PP, '"F12S/l0c-work/", "F12S/l0d-work/", "F12S/l0e-work/", "F12S/c43-l0b-work/", "F12S/c57e-work/",   # provers\' work directories\n',
    '"F12S/l0c-work/", "F12S/l0d-work/", "F12S/l0e-work/", "F12S/c43-l0b-work/", "F12S/c57e-work/",   # provers\' work directories\n'
    '                    "F12S/audit7-work/",   # the INT7 auditor\'s evidence (not published, by the practice for this round)\n'
    '                    "PUSH24/XII6/run2/",   # an assessment in progress; not published\n')
rep(PP, '"C10.5", "C10.6",', '"C10.5", "C10.6", "C10.7", "C12.74", "C12.75", "C12.76", "C12.77", "F12S.9",')
rep(PP, 'NEVER_TRANSFORM_DIRS = ("F12S/conj12s/Lumen/",', 'NEVER_TRANSFORM_DIRS = ("F12S/conj12s/Lumen/", "F12S/conj12s/WeylTop", "F12S/conj12s/F12/",')

# ================= LEDGER, JOURNAL =================
Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| F12S |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: INT7 (F12S.9): `conj12_of_remaining7`, 26 hypotheses, twelve statements proved (C12.65 (a) by contributed Lean, C12.77), 99 files, seven audits; XII15 §§2–4 lemmas in Lean (C12.74–C12.76). Not a Lean proof of #12. About 13 agent runs since 14:15 UTC (ten referees, integrator, auditor, one assessor still running); usage estimate 3 % / 3 % at 14:48 UTC.** |"; hit += 1
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: #10: C10.7 (conditional CLT); #12: assembly at 26 hypotheses.** |"; hit += 1
assert hit == 2
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-19"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** pull requests 122, 124, 126, 128, 130 (ten referees, none negative) and the integration INT7: C12.74 (XII15 Lemma C in Lean), C12.75 (Lemma D, Corollary D), C12.76 (Lemma A, Corollary A, Lemma B, on the package's definitions), C12.77 (`small_square`, filling `c12_65a`), F12S.9 (`conj12_of_remaining7`, 26 hypotheses, twelve statements proved, 99 files, seven audits; the README's wording defect corrected; not a Lean proof of conjecture 12), C10.7 (conditional CLT). Claims 121, 125, 127, 129 delivered; claim 131. The referees' rule notes: A of 124, `sleep` inside ssh calls on eventeo (two ivory calls of about 3 minutes); B of 126, a test process ran about five minutes past its call's timeout on the M4, stopped by its PIDs; A of 122 and B of 124, one quick python3 text edit each on ivory; B of 128, a 2-second overlap of two processes on the M4; A of 130, one hash file written briefly in `contrib-checks/` and moved at once. The integrator's deviations (`NOTES-INT7.md` §7): the map named `remaining6_of_remaining7` at namespace `F12S`, no `in55` analogue; `CheckAll`'s doc comment left as it was; `toposort.py` extended with backups `*.prev7`; nothing under `/tmp`. About 13 agent runs since 14:15 UTC; usage estimate 3 % / 3 % at 14:48 UTC.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
