import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-21"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:80], c); files[p] = t.replace(old, new)
def line(p, prefix, new, n=1):
    t = get(p); c = t.count("\n" + prefix); assert c == n, (p, prefix[:60], c)
    out, k = t, 0
    while True:
        i = out.find("\n" + prefix, k)
        if i < 0: break
        j = out.index("\n", i + 1); out = out[:i + 1] + new + out[j:]; k = i + 1 + len(new)
    files[p] = out
def since(p, head, ln):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + ln + "\n\n" + t[j+1:]

src82 = (R/"RECORDER-SCRATCH/r82.py").read_text()
ns = {"R": R, "re": re, "sys": sys}
exec(src82[src82.index("src80 = "):src82.index("\nNOTP = ")], ns)
WEAK82, BASES = ns["WEAK"], ns["BASES"]
WEAK = WEAK82.replace("with 16 statements proved there by now (F12S.3–F12S.12)", "with 20 statements proved there by now (F12S.3–F12S.14)")
assert WEAK != WEAK82
NOTP = "This is not a Lean proof of conjecture 12."
LEAN = ("the derivation of conjecture 12 from recorded results is checked in Lean (`F12S/conj12s/`, F12S.2–F12S.14; 140 files, "
        "ten audits): `conj12_of_remaining11 : Remaining11 → Niceness.conj12` derives Dan's statement, imported unchanged, from "
        "20 recorded results taken as hypotheses, one of them narrowed (`c12_65o`, the ordinary part of C12.65 (b)), with 20 "
        "statements proved there; `c12_37`, `c12_58`, `c12_38`, `c12_46r` and `c12_45r` are DERIVED in Lean from six other "
        "hypotheses, which remain hypotheses; they are not proved outright; `c12_55f` (C12.55b) is NOT proved, it is no longer "
        "used; this is not a Lean proof of conjecture 12")
EXACT = ("The six are `c12_64`, `c12_65b` (rebuilt in Lean from `c12_65o`), `c12_67`, `c12_68`, `c12_69` and `c12_63i`. The "
         "written proofs and computations of the five derived rows are no longer inputs of the main theorem; they remain an "
         "independent second route outside the package.")
MAP = ("By the designers' assessment (`F12S/DESIGN-ROUND5.md` §2.4 and `F12S/DESIGN-ROUND4.md` Part 1; an assessment, not a "
       "result), of the 20 hypotheses **10 are written mathematics** (in Round 5's ranking: C12.62, C12.69, C12.64, C12.67, "
       "C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34; ranks 4 to 12 each more than eight legs away, ranks 4 to 10 "
       "needing a certified evaluator) and **10 contain computations a kernel cannot replay** (C12.1, C12.9, C12.44, C12.15 "
       "(Theorem E), C12.16, C12.13, C12.65 (b) narrowed to its ordinary part, C12.41, C12.35, C12.40).")
STATUS = ("**Settled (2026-12-19): the only nice root made of two constant runs of digits is 69 in base 10** (C12.72). "
          "Evidence: a written proof with computed parts for every base with b − 1 > 16,000,000 and an exact computation for "
          + BASES + "; every contributed step checked at least twice by independent AI referees; the chain read a third time "
          "as one argument at 10¹⁴, 9·10¹², 10⁹ and in the gap; " + LEAN + "; separately every b ≥ 10^5,592,406 + 1 in "
          "Lean (C12.24); not in Lean as a whole; not read by a person. The mathematics above 16,000,000 is mostly by the "
          "contributor Lumen (pull requests 60–106) on top of this program's XII-series. " + WEAK + ". " + MAP)
LEANB = (LEAN[0].upper() + LEAN[1:] + ". " + EXACT + " Three of the derivations come from pull requests 138, 140 and 142 "
         "(C12.82–C12.84; two AI referees each, read by no person), integrated and audited in round INT10 (F12S.14); two "
         "generated files of the package are ours (`Generated/MixedLedger.lean`, `Generated/OddCert.lean`, from the referees' "
         "own generators), because the contributor's generated files are not in the repository. C12.85 (pull request 144) "
         "compresses part of C12.65 (b)'s certificate and discharges no field. " + MAP + " A second kernel (nanoda) accepted "
         "the package's main theorem as it stood at `Remaining10`, and the other conjecture packages, with the three standard "
         "axioms (CMP.1). Separately in Lean: every b ≥ 10^5,592,406 + 1 (C12.24) and b − 1 prime with b ≥ 2²⁴. No Lean "
         "pilot of the ledgers is planned here (F12S.13 found it feasible); contributed Lean is checked, integrated and audited "
         "as it comes. Records: F12S.1–F12S.14, C12.74–C12.80, C12.82–C12.84, CMP.1.")

E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T14 = f"""## F12S.14 Conjecture 12 in Lean, round INT10: `c12_38`, `c12_46r`, `c12_45r` derived from six other hypotheses and `c12_65b` narrowed to `c12_65o` (`conj12_of_remaining11`, 20 hypotheses, one narrowed); 20 statements proved; 140 files; the tenth audit. {NOTP} ({DAY} 06:01–07:15 UTC; eventeo; `F12S/conj12s/NOTES-INT10.md`, `AUDIT-INT10.md`, `README.md`, `build-all.log`)

- **What it is:** the Lean files of pull requests 138 (`mixed-list`, C12.82), 140 (`four-three`, C12.83) and 142
  (`unit-pairs`, C12.84), copied unmodified into `Lumen/`. `Remaining11` = `Remaining10` without `c12_38`, `c12_46r`,
  `c12_45r`, and with `c12_65b` replaced in place by the weaker `c12_65o : Lumen.UnitPairs.Ordinary` (the field with
  its two enlarged ranges removed): 20 fields, 10 written and 10 others (the designers' grouping). `c12_38`, `c12_46r`
  and `c12_45r` are DERIVED in Lean from the six other hypotheses `c12_64`, `c12_65b` (rebuilt from `c12_65o`),
  `c12_67`, `c12_68`, `c12_69`, `c12_63i`, which remain hypotheses; they are not proved outright.
- **Two generated files are ours:** `Generated/MixedLedger.lean` and `Generated/OddCert.lean`, from the referees' own
  generators (referee A of 138 and of 140), which reproduce them byte for byte; the contributor's generated files are
  not in the repository, and the request to add them stays open. The ledger file takes about 135 s to compile and
  9.4 GiB.
- **Build:** full rebuild from empty, 140 of 140 files, no `sorry`, 54 of 54 axiom lines exactly [propext,
  Classical.choice, Quot.sound] (integrator 06:05:53–06:43:18 UTC; the auditor's own rebuild 06:45:50–07:04:45 UTC).
- **Audit verdict (verbatim):** "**NO DEFECT FOUND** — in the Lean, in the copies, in the two generated files, in the
  build script and wrapper, in the record-level dependency of the six fields, or in `README.md`. Remarks (§10) are not
  defects."
- **Why a missing case cannot pass the generated files (the auditor's words):** for the ledger, "a d that the `if` chain
  misses gets `[]`, and a missing r gets `getD … (0,0,0,0)`, which fails `hit` for an in-range digit, so
  `decide +kernel` fails. A missing base fails `interval_cases`"; "So coverage of every base and every digit is forced by
  Lean, and the generator carries no logical weight." For the certificates: "The statements are universal in t, so a fit
  that holds only at the sample points cannot compile"; "No case can be missing."
- **Circularity:** none in Lean (no derivation cone contains a consumer of the five row types, nor `Remaining*`,
  `Inputs`, `Rows`, `In59`, `smooth_big`); none found in the record, field by field: only C12.63 (ii), its §8, rests on
  C12.45–46 (through C12.55), and that part is not the field `c12_63i`.
- **Remarks (§10, not defects), among them:** trust moves, it does not grow (R4: the old proofs remain a second route;
  `c12_65o` is strictly weaker than `c12_65b`; `Remaining11` adds no hypothesis); a wording slip in the doc comment of
  `c12_65o` (R2); `Lumen.Mixed.c12_46` proves the full old field at all 591 bases while the package keeps `smooth_big`
  for i ≥ 11, m ≥ 10⁹ (R5); C12.63 (ii) must not be used as a hypothesis with these derivations (R7). The README's
  status wording (R1) was brought up to date after the report, at 07:15 UTC.
- **Not covered:** the truth of the 20 hypotheses; a line-by-line reading of the six proofs (about 3,000 lines); the
  mathematics of the contributed Lean beyond its compiling with standard axioms and its statements; the contributed
  generators (not run); the earlier audited files; Mathlib and the kernel (no independent replay in this audit).
- {NOTP} Ten audits now.

"""
TCMP = f"""## CMP.1 A second kernel for our Lean proofs: replay with lean4export and nanoda (a verification log) ({DAY} 05:24–06:36 UTC; eventeo; `TOOLS/CMP/REPORT.md`, recorded by the director from the replay agent's returned text; helper scripts in `TOOLS/CMP/`; exports on eventeo only)

- **Tools:** lean4export `cd26dd8cde59` and nanoda `7aa17cf6d5ac`, built on eventeo after their sources were read;
  nanoda run with exactly the three axioms permitted.
- **Accepted, each with exactly `propext`, `Classical.choice`, `Quot.sound`:** `F12S.conj12_of_remaining10` (the conjecture
  12 package as it stood before INT10; a derivation from hypotheses, not a Lean proof of conjecture 12); the `LEANC`
  packages, including the two headline corollaries; `conj10`; `conj6` (existence); `conj5` (F5 and F5B); `conj7`;
  `conj12p`, `conj12b`, `conj12c`.
- **Not replayed:** the full `Conj6Full.conj6constructive` (52.6 GB of compiled files); its reduction theorem was replayed
  and accepted.
- **Statements:** identical to Dan's pinned file on every shared declaration. A negative control (one literal of a
  `decide +kernel` certificate changed) was rejected.
- **Comparator:** `leanprover/comparator` was not built; the toolchain's own `lake comparator` accepted the nine
  conjecture theorems on exports.
- **Trust:** one agent; the harness declined its write of the report, which the director wrote from its returned text.

"""
rep(E, HDR, HDR + T14 + TCMP)
INTEG = "being integrated into the Lean package (round INT10, not yet built or audited); the package is unchanged: 23 hypotheses."
rep(E, INTEG, "integrated into the Lean package and audited in round INT10 (F12S.14; `Remaining11`, 20 hypotheses).", n=3)
since(E, "## C12.72 ", f"- **Since** ({DAY} {ST} UTC): {LEAN}. {EXACT} {MAP}")

P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"; O = "PUBLIC/OPEN.md"
for p in (P, D):
    line(p, "- **Where it stands:** ", "- **Where it stands:** " + STATUS)
line(P, "- **In Lean:** The derivation of conjecture 12", "- **In Lean:** " + LEANB)
line(D, "  - **In Lean (F12S.1–F12S.13, C12.74–C12.80; C12.82–C12.85 checked 2026-12-21):** ",
     "  - **In Lean (F12S.1–F12S.14, C12.74–C12.80, C12.82–C12.84, CMP.1):** " + LEANB.replace("**", ""))
rep(P, "a Lean proof of the whole (the 23 hypotheses of the package)", "a Lean proof of the whole (the 20 hypotheses of the package)")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **F12S.14, CMP.1 recorded**: #12's assembly at `Remaining11`, 20 hypotheses (`c12_38`, `c12_46r`, `c12_45r` derived from six fields; `c12_65b` narrowed), 20 statements proved, ten audits; not a Lean proof of #12. A second kernel (nanoda) accepted every replayed theorem with the three standard axioms.\n")

# FOR-DAN: one current paragraph in place of the stacked Lean paragraphs
t = get(F); a = t.index("**Since 2026-12-20: the assembly in Lean, the third recomputations, two corrections.**")
b_ = t.index("**Theorem S: a classification of long ends uniform", a)
NEWP = ("**Where conjecture 12 stands, and the assembly in Lean.** " + STATUS.replace("**", "") + " " + LEANB.replace("**", "") +
        " The ledgers of C12.64, C12.66 and C12.67 were recomputed a third time by fresh programs: all hold. C12.66's recorded "
        "sentence was false as worded (the seven rows are stated under the long-end hypothesis; corrected in EXPERIMENTS). "
        "C12.73 (2026-12-20, contributed by Lumen, pull request 108): for every prime 1,890,000 ≤ P < 200,000,000 every digit "
        "of base 8P + 1 outside 𝒦₈ has J, K < 0.5994·P; with C12.30, (O8) of XII14 §6 holds for every prime P ≥ P₀(8) "
        "(not needed for conjecture 12; `contrib/lumen/o8/`).\n\n")
files[F] = t[:a] + NEWP + t[b_:]
rep(F, "and `F12S.conj12_of_remaining10` (`F12S/conj12s/`) derives `conj12`, imported unchanged, from 23 named hypotheses",
    "and `F12S.conj12_of_remaining11` (`F12S/conj12s/`) derives `conj12`, imported unchanged, from 20 named hypotheses")
rep(F, "C2.2, C1.2, C3.2, C4.1,", "C2.2, C1.2, C3.2, C4.1, F12S.14, CMP.1,")

# OPEN.md
rep(O, "the assembly from 23 named hypotheses, which is not a Lean proof of conjecture 12 (item 2(u))",
    "the assembly from 20 named hypotheses, which is not a Lean proof of conjecture 12 (item 2(u))")
rep(O, "  Under check: nothing; pull requests 138, 140 and 142 are checked and being integrated into the Lean package (2(x)).\n",
    "  Under check: nothing. Open request: the contributor is asked to add the generated files of pull requests 138 and 140\n"
    "  to the repository (the package uses our own, made by the referees' generators).\n")
rep(O, "  b ≥ 10^5,592,406 + 1 (C12.24), local lemmas, and the assembly `F12S/conj12s/` (`conj12_of_remaining10`: Dan's statement\n"
       "  from 23 named hypotheses, 16 statements proved there, nine audits; not a Lean proof of conjecture 12). What remains is to\n"
       "  discharge the 23 hypotheses, items (x)–(x5). Unclaimed.\n",
    "  b ≥ 10^5,592,406 + 1 (C12.24), local lemmas, and the assembly `F12S/conj12s/` (`conj12_of_remaining11`: Dan's statement\n"
    "  from 20 named hypotheses, 20 statements proved there, ten audits; not a Lean proof of conjecture 12). What remains is to\n"
    "  discharge the 20 hypotheses, items (x)–(x5). Unclaimed.\n")
t = get(O); a = t.index("- **(x) The 23 remaining hypotheses"); b_ = t.index("- **(x1) Lean, layer F:", a)
files[O] = t[:a] + (
    "- **(x) The 20 remaining hypotheses of `F12S/conj12s/` (`Remaining11`).** By the designers' grouping (an assessment,\n"
    "  `F12S/DESIGN-ROUND5.md` §2.4, `F12S/DESIGN-ROUND4.md` Part 1): 10 written (in Round 5's ranking: C12.62, C12.69, C12.64,\n"
    "  C12.67, C12.68, C12.63 (i), C12.55c, C12.39, C12.32, C12.34) and 10 containing computations a kernel cannot replay\n"
    "  (C12.1, C12.9, C12.44, C12.15 (Theorem E), C12.16, C12.13, C12.65 (b) narrowed to its ordinary part, C12.41, C12.35,\n"
    "  C12.40); what is trusted in place of those computations is listed in `F12S/DESIGN-ROUND4.md` Part 1. Five rows are\n"
    "  derived in Lean from six of these hypotheses (C12.79, C12.80, C12.82, C12.83; F12S.12, F12S.14). Open to contributions.\n") + t[b_:]
rep(O, "- **(x3) The 11 written hypotheses** need (x1) and (x2)", "- **(x3) The 10 written hypotheses** need (x1) and (x2)")
rep(O, "  walls (its targets `c12_45r`, `c12_46r` and `c12_38` are derived from six other hypotheses by C12.82 and C12.83, being\n  integrated);",
    "  walls (its targets `c12_45r`, `c12_46r` and `c12_38` are now derived from six other hypotheses, C12.82, C12.83,\n  F12S.14);")
t = get(O); t2, n = re.subn(r"Updated 2026-12-(1[6-9]|2[01]) \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

PP = "PUBLIC/publish.py"
rep(PP, '"F12S/audit7-work/", "F12S/audit8-work/", "F12S/audit9-work/",   # the INT7/INT8/INT9 auditors\' evidence',
    '"F12S/audit7-work/", "F12S/audit8-work/", "F12S/audit9-work/", "F12S/audit10-work/",   # the INT7–INT10 auditors\' evidence\n'
    '                    "AGENDA/", "PUSH24/XII6/run2/sample1pct/",   # in progress')
rep(PP, '"F12S.12", "F12S.13",', '"F12S.12", "F12S.13", "F12S.14", "CMP.1",')
rep(PP, '    ("L7/PLATFORMS-2026-12-21.md", "L7/PLATFORMS-2026-12-21.md"),',
    '    ("L7/PLATFORMS-2026-12-21.md", "L7/PLATFORMS-2026-12-21.md"),\n'
    '    ("TOOLS/CMP", "TOOLS/CMP"),   # the second-kernel replay: report and helper scripts (exports stay on eventeo)')

Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| F12S |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: F12S.14 (INT10): `conj12_of_remaining11`, 20 hypotheses (10 written, 10 others), one narrowed (`c12_65o`); `c12_38`, `c12_46r`, `c12_45r` derived from six fields; two generated files ours; 140 files, 20 statements proved, ten audits; audit: no defect found. Not a Lean proof of #12. CMP.1: a second kernel (nanoda) accepted every replayed theorem with the three standard axioms (the #12 package as at `Remaining10`); a further replay is running. Since round 82: an integrator, an auditor, a replay agent, a sampler, a designer on the larger model (running). Usage estimate 31 % / 28 % at 07:16 UTC.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("\n## ") + 1; j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** F12S.14 (INT10 built and audited: `Remaining11`, 20 hypotheses, one narrowed; "
    "`c12_38`, `c12_46r`, `c12_45r` derived from six fields; two generated files are ours, from the referees' generators; audit: no "
    "defect found) and CMP.1 (the second-kernel replay: nanoda accepted every replayed theorem with the three standard axioms; the "
    "conjecture 12 package as at `Remaining10`; a further replay is running and is not recorded). The harness declined the replay "
    "agent's write of its report; the director wrote `TOOLS/CMP/REPORT.md` from the returned text. Not a Lean proof of conjecture 12. "
    "Status documents rewritten to the current state (package line: 20 hypotheses, `Remaining11`). Since round 82: an integrator, an "
    "auditor, a replay agent, a sampler, a designer on the larger model (running). Usage estimate 31 % / 28 % at 07:16 UTC.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
