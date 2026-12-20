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

src = (R/"RECORDER-SCRATCH/r75.py").read_text()
ns = {"DAY": DAY, "re": re}
exec(src[src.index("OLDWEAK_RE ="):src.index("CORR_BASES =")], ns)
L75 = ns["LEAN_SENT"]; L75c = L75[0].upper() + L75[1:]; WEAK75 = ns["WEAK"]
MARK = f" [superseded {DAY} {ST} UTC: the assembly now has 27 hypotheses and eleven statements proved in Lean (F12S.4–F12S.8)]"

LEAN = ("the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.7): "
        "`conj12_of_remaining6 : Remaining6 → Niceness.conj12` derives Dan's statement, imported unchanged, from 27 recorded "
        "results taken as hypotheses, with eleven statements proved there (Proposition V; the reduction [C12]; C12.56; "
        "C12.57; C12.70; XII16 Theorem L₀ with Proposition L′; the assemblies C12.59 and C12.63; C12.55's statement, from "
        "C12.62 and C12.63 (i) in place of C12.54 (a), (b); C12.55a; the endpoints x = 0 and x = m); this is not a Lean "
        "proof of conjecture 12")
MAP = ("By the designer's assessment (`F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a result), of the 27 hypotheses "
       "**13 are written mathematics that could enter Lean only after two layers that do not exist** (the projection "
       "framework of XII15, and certified interval evaluation of the sinc/π ledgers): C12.55b, C12.55c, C12.45, C12.39, "
       "C12.62, C12.63 (i), C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34; and **14 contain computations a "
       "kernel cannot replay**: C12.65 (b), C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.37, C12.41, "
       "C12.58, C12.35, C12.40, C12.38, C12.46.")
WEAK = WEAK75.replace("the assembly checked in Lean (F12S.2); Proposition V and C12.70 proved in Lean (F12S.3)",
                      "the assembly checked in Lean (F12S.2), with eleven statements proved there by now (F12S.3–F12S.7)")
assert WEAK != WEAK75
STATUS = ns["STATUS"] if "STATUS" in ns else None
BASES = ns["BASES"]
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
          + BASES + "; every contributed step checked at least twice by independent AI referees; the chain read a third time "
          "as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; " + LEAN + "; separately every b ≥ 10^5,592,406 + 1 in "
          "Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the "
          "contributor Lumen (pull requests 60–106) on top of this program's XII-series. " + WEAK + ". " + MAP)
def lean_label(file_, audit):
    return f"proved in Lean in `F12S/conj12s/` ({file_}), audited ({audit}); the written proof remains the record of the argument"

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
NOTP = "This is not a Lean proof of conjecture 12."
TF8 = f"""## F12S.8 Conjecture 12 in Lean: the map of what remains after F12S.7 (the designer's assessment, not a result) (2026-12-20 04:09–04:15 UTC; `F12S/DESIGN-ROUND4.md` Part 1)

- **What it is:** for each hypothesis left, a judgment of what discharging it in Lean would take. It is an assessment by
  one designer, not a result. Two layers recur that do not exist in Lean: **(F)** the projection framework of XII15
  (Lemmas A–H: exponential sums of the labels, Fejér/tent kernels, the address/arc tests) as Lean theorems with explicit
  constants; **(I)** certified interval evaluation of the ledgers (sin, π and sinc sums with explicit tails).
- **Written mathematics needing (F) and (I) (13):** `c12_55f` (C12.55b), `c12_55s` (C12.55c), `c12_45`, `c12_39`, `c12_62`,
  `c12_63i`, `c12_64`, `c12_65a`, `c12_67`, `c12_68`, `c12_69` (its certificate alone is kernel-sized, its margins are not),
  `c12_32` (plus XII5's classification), `c12_34`.
- **Computations a kernel cannot replay (14), with what is trusted instead, in the table's words:** `c12_65b`: the
  certificate, run by the contributor and re-implemented and run by referee A of pr94; `c12_1`: two programs (C12.1, C12.7);
  `c12_9`: one program; 5,309 bases re-run by a second (C12.27); `c12_44`: one run, merged and checksummed; 355 bases re-run
  by a different program; `c12_15E`: `wit.c`/`wver.c`/`merge.py` run (the analytic part LATER F, I); `c12_16`: range A and
  the bridge, each run twice in full by independent programs (the written part LATER); `c12_13`: the bridge run and re-run
  in full (the written part LATER); `c12_37`: exhaustive runs by the contributor and our own program (e ≥ 30 LATER);
  `c12_41`: certifier run by two referees' programs; `c12_58`: full re-run by referee A's own certifier; `c12_35`: re-runs by
  independent programs (e ≥ 19 LATER); `c12_40`: re-run at all 37 exponents; `c12_38`: NEVER for j = 14–18, which the gap
  needs (j ≥ 19 LATER (F, I)); `c12_46`: full re-run.
- **The designer's conclusion:** the layers F and I are the decisive investment; F is "several days of legs, and unknown".
  (Written before `c12_43L0` was discharged, which it judged the one field to do now.)
- {NOTP}

"""
TF7 = f"""## F12S.7 Conjecture 12 in Lean: XII16 Theorem L₀ with Proposition L′ proved (`c12_43L0_holds`, about 1,500 lines, five provers), giving `conj12_of_remaining6 : Remaining6 → Niceness.conj12` with 27 hypotheses; audited CLEAN. {NOTP} (2026-12-20 04:15–05:06 UTC; eventeo; `F12S/DESIGN-ROUND4.md` Part 2, `F12S/conj12s/F12S/C43/`, `F12S/conj12s/NOTES-C43.md`, `F12S/conj12s/AUDIT-C43.md`, `F12S/conj12s-audit6/`)

- **What it is:** `F12S.C43.c12_43L0_holds` (C12.43's wall part: for m ≥ 1.02·10¹⁰, an admissible base, a long digit in one
  of the eleven classes lies in the table of Theorem L₀ with Proposition L′'s constants), in `F12S/C43/` (Final 45,
  ClassesA 245, ClassesB 397, StepsS1 297, ExclI 265, ExclH 145, Engines 80 lines); `Remaining6` has 27 fields.
- **Audit verdict (verbatim):** "**CLEAN.** `conj12_of_remaining6 : Remaining6 → Niceness.conj12` with the standard
  axioms, and `c12_43L0_holds` is exactly its discharged field, proved by a sound re-derivation of XII16 §6. The remarks in
  §7 are about dead lemmas, probes and notes; none is a defect."
- **What the audit says of the route:** a sound re-derivation of XII16 §6 (Steps 0–5 with Proposition L′'s table) with the
  engines' constants, the same table for the same range; two exclusion lemmas of the blueprint were too narrow, and general
  forms, which are XII16 Lemma 8(c) and B′(iv) as written, were proved beside them (the frozen statements unchanged).
- **The whole package** (`build-all.sh`): rebuilt from empty, 67 of 67 files exit 0, no `sorry`; `CheckAll`: 18 of 18
  axiom lines exactly [propext, Classical.choice, Quot.sound] (`build-all.log`, 05:01 UTC).
- {NOTP} Its 27 hypotheses are recorded results taken as true; F12S.8 maps them.

"""
TF6 = f"""## F12S.6 Conjecture 12 in Lean: the level above 9·10¹² — C12.55's statement proved (`c12_55_holds`), and its g = 9 re-proof (`c12_55n_holds`); `Remaining4` (29 fields), `Remaining5` (28); the integration files; audited CLEAN WITH REMARKS. {NOTP} (2026-12-20 03:59–04:52 UTC; eventeo; `F12S/DESIGN-C55.md`, `F12S/AUDIT-STATEMENTS-C55.md`, `F12S/conj12s/F12S/C55/`, `NOTES-C55.md`, `NOTES-C55n.md`, `NOTES-INT.md`, `F12S/conj12s/AUDIT-C55.md`, `F12S/conj12s-audit5/`)

- **What it is:** `F12S.C55.c12_55_holds` (Assembly 113, Table 227, Smooth 105, Defs 90 lines). In the auditor's words:
  "It is C12.55's statement, proved in Lean from C12.62 and C12.63 (i) (from 10⁹) in place of C12.54 (a), (b), with the
  other inputs as recorded (C12.43 L₀ + L′, C12.39, C12.45, the three re-proofs recorded inside C12.55, the rows and
  cofactor theorems, Proposition V, [C12]). It is not a formalisation of pull request 76's synthesis as written." And
  `F12S.C55.N.c12_55n_holds` (C12.55a, from the contributed `nine` of `Hit.lean`; C55n 156 lines, `Lumen/Hit.lean` 266).
  The integration files: `build-all.sh` (the whole package rebuilds from empty), `CheckAll.lean`, `Lumen/SHA256SUMS`.
- **Statements audit** (`AUDIT-STATEMENTS-C55.md`): "No defect. No field is stronger than or different from its record."
  It proposed record entries for the three re-proofs inside C12.55 (now C12.55a–c) and the trust label of Theorem L₀ with
  Proposition L′ (now under C12.43).
- **Audit verdict (verbatim):** "**CLEAN WITH REMARKS.** None of the remarks is a defect in a Lean statement or proof. They
  concern doc comments and the README (§6)."
- {NOTP}

"""
TF5 = f"""## F12S.5 Conjecture 12 in Lean: the reduction [C12] (`c12_0_holds`) and C12.57 (`c12_57_holds`) proved; `Remaining3` (24 fields); audited CLEAN WITH REMARKS. {NOTP} (2026-12-20 03:38–04:18 UTC; eventeo; `F12S/DESIGN-C57.md`, `F12S/conj12s/F12S/Next/C0.lean`, `F12S/conj12s/F12S/C57/`, `NOTES-C0.md`, `NOTES-C57.md`, `F12S/conj12s/AUDIT-C0-C57.md`, `F12S/conj12s-audit4/`)

- **What it is:** `F12S.Next.c12_0_holds` (XII2 §0 [C12], for every b ≥ 3: a nice two-run word has u + v = L, v ≤ J(c),
  u ≤ K(a); `C0.lean`, 511 lines; the case a = m, where XII2's forced-digit sentence fails, closed separately) and
  `F12S.C57.c12_57_holds` (C12.57, the six classes with g = 3, 4, 7, 8; Final 45, Cases37 264, Cases48 279, Engines 207
  lines, with the contributed `Lumen/Short.lean`, 213).
- **Audit verdict (verbatim):** "**CLEAN WITH REMARKS.** The remarks are about scope and the probes; none is a defect."
- {NOTP}

"""
TF4 = f"""## F12S.4 Conjecture 12 in Lean: the next level — the assemblies C12.59 and C12.63 proved (`c12_59_holds`, `c12_63_holds`) from twelve more primitive hypotheses, and C12.56 proved (`c12_56_holds`); `Remaining2` (27 fields); audited CLEAN. {NOTP} (2026-12-20 03:35–04:01 UTC; eventeo; `F12S/DESIGN-NEXT.md`, `F12S/AUDIT-STATEMENTS-NEXT.md`, `F12S/conj12s/F12S/Next/`, `NOTES-NEXT.md`, `NOTES-C56.md`, `F12S/conj12s/AUDIT-NEXT.md`, `F12S/conj12s-audit3/`)

- **What it is:** `F12S.Next.c12_59_holds` (Assembly59 95, Shapes59 176, Fields 62, Defs 36 lines) and
  `F12S.Next.c12_63_holds` (Assembly63, 33 lines): the two hypotheses of F12S.3 that were assemblies, now proved from
  twelve more primitive ones; `F12S.Next.C56.c12_56_holds` (C12.56 from the contributed `nine_translates`; C56 161 lines
  with `Lumen/Large.lean` 190 and `Lumen/Combine.lean` 47).
- **Statements audit** (`AUDIT-STATEMENTS-NEXT.md`): "No defect. No field is stronger than or different from its record."
  It found XII2 §0's forced-digit sentence false at a = m (a correction under C12.2).
- **Audit verdict (verbatim):** "**CLEAN.** `F12S.conj12_of_remaining2 : F12S.Remaining2 → Niceness.conj12` depends on
  exactly `propext`, `Classical.choice` and `Quot.sound`."
- {NOTP}

"""
SUB = """## C12.55{x} {title} (recorded inside C12.55, now with an entry of its own, 2026-12-20; `contrib/lumen/divisor-ranks/` §{sec}, `contrib-checks/pr76/`, `F12S/AUDIT-STATEMENTS-C55.md` §3)

- **Statement** (the statements audit's wording): {stmt}
- **Trust:** as C12.55 (contributed by Lumen, pull request 76; checked by pr76 A, B and C as said). {lean}

"""
T55a = SUB.format(x="a", title="Conjecture 12, g = 9 at 7 ≤ m₆ ≤ 10,560 from 9·10¹²: two equal cube digits in every window of m/20 (the re-proof §5.1 of C12.55)", sec="5.1",
    stmt="For m = b − 1 ≥ 9·10¹² with m₆ = H, 7 ≤ H ≤ 10,560, every digit x with gcd(x², m) = 9 in one of the five g = 9 relations Q·x³ = 9mA ± 27 or ± 54 (no coprimality needed) has two equal cube digits Z(l) = Z(l + 2R), R = m/(9H), in every window of m/20 positions, hence no end ≥ ⌈m/10⌉. In Lean as `Hit.lean` `nine` (compiled by pr76 A, standard axioms). Its hypotheses at the use (R ≥ 7,000H ⟺ m ≥ 63,000H², true to H = 11,952) were checked in exact arithmetic by pr76 A, B and C.",
    lean="Since 2026-12-20 also `c12_55n_holds`, " + lean_label("`F12S/C55/C55n.lean`", "F12S.6") + ".")
T55b = SUB.format(x="b", title="Conjecture 12, the class (4; 2; 16) with A odd has no end ≥ ⌈m/10⌉ from 9·10¹² (the re-proof §5.2 of C12.55)", sec="5.2",
    stmt="For every m ≥ 9·10¹², a digit 1 ≤ x < m with gcd(x², m) = 4 and 2x³ = 4mA ± 16, A odd, has J(x), K(x) < ⌈m/10⌉. The zero-mode test (r ≤ 21) and every size use of C12.47's sweep at N = 3·10⁶ were checked in exact arithmetic by pr76 A, B and C (tightest 9·98/N = 2.94·10⁻⁴ < 3·10⁻⁴). C12.47 §§1.2–4 and its §4.1 table are cited as checked under C12.47; pr76 C re-derived §1.2.",
    lean="Not in Lean (a hypothesis `c12_55f` of the package).")
T55c = SUB.format(x="c", title="Conjecture 12, b − 1 = 7·2^i, i ≥ 41: a nice two-run number has no run ≥ m/10 of a digit with gcd(x², m) = 7 (the re-proof §5.3 of C12.55; a statement about pairs)", sec="5.3",
    stmt="For m = 7·2^i, i ≥ 41, no nice two-run number [a]^u[c]^v in base m + 1 has a run of length ≥ m/10 whose digit x has gcd(x², m) = 7 (a statement about pairs). All seven numerical rows and the span conditions were checked at 9·10¹² by pr76 A, B and C (tightest row β, Q ≥ 4: ratio ≥ 1.04 at 9·10¹², ≥ 1.30 at 7·2⁴¹, where it is used). C12.49 §§1–5 are cited as checked under C12.49; pr76 C re-derived the partner gcds, parity and the sign step.",
    lean="Not in Lean (a hypothesis `c12_55s` of the package).")
rep(E, HDR, HDR + TF8 + TF7 + TF6 + TF5 + TF4 + T55c + T55b + T55a)
since(E, "## C12.2 ", f"""- **Correction ({DAY} {ST} UTC; `F12S/AUDIT-STATEMENTS-NEXT.md` §2, `F12S/conj12s/AUDIT-C0-C57.md`):** XII2 §0's reduction [C12]
  says the forced high digits are digits of n², n³; that sentence is false at the digit a = m ((a/m)² = 1). [C12] itself
  still holds there: a nice word with a = m has u ≤ 2 (`DAN12/C12/SKETCH.md`), so u ≤ K(a) by the convention K ≥ 7. The
  Lean proof `c12_0_holds` closes that case separately. Note: `PUSH24/XII2/CORRECTION-2026-12-20.md`. [C12] is now
  {lean_label("`F12S/Next/C0.lean`", "F12S.5")}.""")
since(E, "## C12.43 ", f"""- **Correction ({DAY} {ST} UTC; `F12S/AUDIT-STATEMENTS-C55.md` §0):** for Theorem L₀ and Proposition L′ as statements the
  label is "checked twice (XII16 readings A, B), with a third reading that tested them on data" (the third reading certified
  Corollary 12 and tested the table with the L′ constants on exact ends at 1.02·10¹⁰–10¹²); "three times" in the title holds
  for Corollary 12. Since {DAY}: Theorem L₀ with Proposition L′ (the wall part) is {lean_label("`F12S/C43/`", "F12S.7")}.""")
since(E, "## C12.56 ", f"- **Since** ({DAY} {ST} UTC): {lean_label('`F12S/Next/C56.lean`, from the contributed `nine_translates`', 'F12S.4')}.")
since(E, "## C12.57 ", f"- **Since** ({DAY} {ST} UTC): {lean_label('`F12S/C57/`', 'F12S.5')}.")
since(E, "## C12.59 ", f"- **Since** ({DAY} {ST} UTC): the assembly is {lean_label('`F12S/Next/Assembly59.lean`', 'F12S.4')}, from its inputs taken as hypotheses.")
since(E, "## C12.63 ", f"- **Since** ({DAY} {ST} UTC): the assembly (ii) is {lean_label('`F12S/Next/Assembly63.lean`', 'F12S.4')}, from its inputs taken as hypotheses.")
since(E, "## C12.55 ", f"- **Since** ({DAY} {ST} UTC): the three re-proofs have entries of their own (C12.55a–c). C12.55's STATEMENT is proved in Lean in `F12S/conj12s/` (`F12S/C55/Assembly.lean`), audited (F12S.6), from C12.62 and C12.63 (i) in place of C12.54 (a), (b), with the other inputs as recorded; not a formalisation of the recorded synthesis as written; the written proof remains the record of the argument.")
since(E, "## C12.70 ", f"- **Note** ({DAY} {ST} UTC): the file is `F12S/C70/Final.lean` (with `Bridge.lean`, `Shapes.lean`); the written proof remains the record of the argument.")
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC): {LEAN}. {MAP}")

# ================= XII2 correction note =================
cfile = R / "PUSH24/XII2/CORRECTION-2026-12-20.md"
assert not cfile.exists()
files["PUSH24/XII2/CORRECTION-2026-12-20.md"] = f"""# Correction to §0 of `PROOF.md` (2026-12-20)

Recorded {DAY} {ST} UTC by the recorder from `F12S/AUDIT-STATEMENTS-NEXT.md` §2 and `F12S/conj12s/AUDIT-C0-C57.md`.
`PROOF.md` is not edited.

**What is wrong.** §0 ([C12]) says that the forced high digits are digits of n² and n³. At the leading digit a = m this
sentence is false: (a/m)² = 1 has fractional digits 0, while n² begins with m m … .

**What still holds.** [C12] itself (for a nice n = [a]^u[c]^v: u + v = L, v ≤ J(c), u ≤ K(a)) holds at a = m. If u ≥ 3,
then n ≥ b^L − b^v gives b^(2L) − n² ≤ 2b^(2L−u) ≤ b^(2L−2), so n² starts with two digits m and n is not nice. So u ≤ 2,
and u ≤ K(a) by the convention K ≥ 7 (`DAN12/C12/SKETCH.md` records this case).

**In Lean.** `F12S.Next.c12_0_holds` (`F12S/conj12s/F12S/Next/C0.lean`, audited in `F12S/conj12s/AUDIT-C0-C57.md`) proves
[C12] for every b ≥ 3 and closes the case a = m separately. Record: `EXPERIMENTS.md` C12.2 and F12S.5.
"""

# ================= READMEs, FINDINGS, OPEN =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
for p in [P, D]:
    t = get(p); i = t.index("- **Where it stands (2026-12-20, updated 03:39 UTC):**"); j = t.index("\n", i)
    files[p] = t[:i] + f"- **Where it stands ({DAY}, updated {ST} UTC):** " + STATUS + " [The wording of 03:39 UTC is superseded.]" + t[j:]
for p in [P, D, F, O, E]:
    t = get(p)
    t = t.replace(L75c, L75c + MARK).replace(L75, L75 + MARK)
    files[p] = t
rep(P, "On top of it (written, checked three times, 2026-12-16; not in Lean)",
    f"On top of it (written, checked three times, 2026-12-16; not in Lean) [correction {DAY}: for Theorem L₀ and Proposition L′ as statements, checked twice with a third reading that tested them on data; since {DAY} Theorem L₀ with Proposition L′ is proved in Lean, F12S.7]")
NEWB = (f"- **In Lean, since {DAY} {ST} UTC:** " + LEAN[0].upper() + LEAN[1:] + ". Records: F12S.4–F12S.8, C12.55a–c. "
        "The written proofs remain the record of the arguments. " + MAP + " Corrections: [C12]'s forced-digit sentence is "
        "false at a = m (the result holds; C12.2, `PUSH24/XII2/CORRECTION-2026-12-20.md`); C12.43's label for Theorem L₀ "
        "and Proposition L′ as statements is checked twice with a third reading that tested them on data.\n")
t = get(P); i = t.index("- **In Lean, the assembly (2026-12-20):**"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **F12S.4–F12S.8 (" + DAY + "): " + LEAN + ". " + MAP.replace("**", "") + "** C12.55a–c: the three re-proofs inside C12.55 recorded on their own.\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **F12S.4–F12S.8, C12.55a–c recorded**: #12's assembly in Lean now from 27 hypotheses with eleven statements proved (not a Lean proof of #12); the designer's map: 13 need two missing layers, 14 are computations beyond a kernel; corrections to [C12] at a = m and to C12.43's label for L₀, L′.\n")
t = get(F); i = t.index("**Since 2026-12-20: the assembly in Lean, the third recomputations, two corrections.**"); j = t.index("\n\n", i)
files[F] = (t[:j] + f"\n\n**Since {DAY} {ST} UTC: eleven statements proved in Lean, and the map of what remains.** " + LEAN[0].upper() + LEAN[1:] + ". "
            "The written proofs remain the record of the arguments. " + MAP.replace("**", "") + " Corrections from these audits: XII2 §0's forced-digit sentence is false at a = m, while [C12] holds there (C12.2); "
            "C12.43's label for Theorem L₀ and Proposition L′ as statements is checked twice with a third reading that tested them on data. Current status: " + STATUS.replace("**", "") + t[j:])
rep(F, "F12S.1, F12S.2, F12S.3,", "F12S.1, F12S.2, F12S.3, F12S.4, F12S.5, F12S.6, F12S.7, F12S.8, C12.55a, C12.55b, C12.55c,")
rep(O, "- **(x) Discharge in Lean the 17 remaining hypotheses of `F12S/conj12s/` (`Remaining`).** Unclaimed.",
    f"- **(x) Discharge in Lean the 17 remaining hypotheses of `F12S/conj12s/` (`Remaining`).** [Superseded {DAY} {ST} UTC: the package is now at `Remaining6` with 27 hypotheses and eleven statements proved (F12S.4–F12S.7); the open items for Lean are (x1)–(x3) below.] Unclaimed.")
rep(O, "- **(y) A third reading of C12.73's written reduction",
    "- **(x1) Lean, layer F: the projection framework of XII15** (Lemmas A–H: exponential sums of the labels, Fejér/tent\n"
    "  kernels, the address/arc tests) as Lean theorems with explicit constants. Unclaimed. (`F12S/DESIGN-ROUND4.md` Part 1, the\n"
    "  designer's assessment: \"several days of legs, and unknown\".)\n"
    "- **(x2) Lean, layer I: certified interval evaluation** of the sinc/π ledgers (hundreds to tens of thousands of rows).\n"
    "  Unclaimed.\n"
    "- **(x3) Then the 13 written hypotheses that need (x1) and (x2):** C12.55b, C12.55c, C12.45, C12.39, C12.62, C12.63 (i),\n"
    "  C12.64, C12.65 (a), C12.67, C12.68, C12.69, C12.32, C12.34. Unclaimed. The other 14 hypotheses (C12.65 (b), C12.1, C12.9,\n"
    "  C12.44, C12.15 Theorem E, C12.16, C12.13, C12.37, C12.41, C12.58, C12.35, C12.40, C12.38, C12.46) contain computations a\n"
    "  kernel cannot replay; what is trusted instead is listed in `F12S/DESIGN-ROUND4.md` Part 1 and `EXPERIMENTS.md` F12S.8.\n"
    "- **(y) A third reading of C12.73's written reduction")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|20) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
t = get(PP)
t, n1 = re.subn(r'\n[ ]*"F12S/conj12s/F12S/Next/", "F12S/conj12s/F12S/Remaining2.lean",[^\n]*', "", t)
assert n1 == 1
old = '"F12S/BRIEF-DESIGN.md", "F12S/BRIEF-LEG.md", "F12S/sketch/", "F12S/DESIGN-NEXT.md",   # design briefs, sketches with sorry, work in progress\n'
assert t.count(old) == 1
t = t.replace(old, '"F12S/BRIEF-DESIGN.md", "F12S/BRIEF-LEG.md", "F12S/BRIEF-C43.md", "F12S/sketch/",   # design briefs, sketches with sorry\n'
              '                    "F12S/l0c-work/", "F12S/l0d-work/", "F12S/l0e-work/", "F12S/c43-l0b-work/", "F12S/c57e-work/",   # provers\' work directories\n')
files[PP] = t
rep(PP, '"F12S.1", "F12S.2", "F12S.3",', '"F12S.1", "F12S.2", "F12S.3", "F12S.4", "F12S.5", "F12S.6", "F12S.7", "F12S.8", "C12.55a", "C12.55b", "C12.55c",')

# ================= LEDGER, JOURNAL =================
Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| F12S |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: F12S.4–F12S.7: `conj12_of_remaining6` with 27 hypotheses, eleven statements proved, four audits (CLEAN, CLEAN WITH REMARKS ×2, CLEAN); F12S.8: the designer's map (13 need layers F and I, 14 beyond a kernel). Not a Lean proof of #12.** |"; hit += 1
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: in Lean now: [C12], C12.56, C12.57, C12.70, Proposition V, XII16 L₀ + L′, the assemblies C12.59, C12.63, C12.55's statement (F12S.4–F12S.7); C12.55a–c recorded; corrections to [C12] at a = m and to C12.43's label.** |"; hit += 1
assert hit == 2
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-19"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** the Lean work of 03:35–05:05 UTC: from `conj12_of_remaining` (17 hypotheses) to `conj12_of_remaining6 : Remaining6 → Niceness.conj12` (27 hypotheses, eleven statements proved), each step designed first, statements audited where new hypotheses came in (no defect in either statements audit), and audited as Lean (F12S.4 CLEAN; F12S.5 CLEAN WITH REMARKS; F12S.6 CLEAN WITH REMARKS; F12S.7 CLEAN); the whole package rebuilds from empty (67 of 67 files, 05:01 UTC). Measured rate: about ninety minutes from the first design to the 27-hypothesis theorem with six audits (four Lean audits and two statements audits); usage went from 84 % at 03:24 to 90 % at 04:43 UTC (estimates). The designer's map (F12S.8): 13 hypotheses need two layers that do not exist in Lean, 14 contain computations a kernel cannot replay. Corrections recorded: XII2 §0's forced-digit sentence at a = m (C12.2, `PUSH24/XII2/CORRECTION-2026-12-20.md`); C12.43's label for L₀, L′. C12.55a–c recorded. Deviations as the notes report: short integer or rational checks by python on ivory in three legs (DESIGN-C55, DESIGN-C57, NOTES-C55n); the AUDIT-C55 auditor saw files of another prover appear during its audit and left them to AUDIT-C43; otherwise every compile on eventeo under the shared lock, nothing under /tmp.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
