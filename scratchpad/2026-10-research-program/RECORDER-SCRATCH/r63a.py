import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-16"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def flex(s): return r"\s+".join(re.escape(w) for w in s.split())
def rrep(p, phrase, new, n=1):
    t = get(p); t2, c = re.subn(flex(phrase), lambda m: new, t); assert c == n, (p, phrase[:60], c); files[p] = t2
CAVEAT = ("the statement is the pinned one exactly (conjectures repository rev `7eb2feab`, unchanged at the present head\n"
          "  `2c578d2`), for the family b = 2ᵏ with k ≥ 3 and 4 ∤ k only; for the 25 exponents k < 36 the program is a table of\n"
          "  stored roots chosen from existence facts (existence only, no algorithm there, and the program cannot be printed from\n"
          "  the proof); for k ≥ 36 it is the explicit audited program of C6R.2; C = 5191, exponent 3. It is checked by the Lean\n"
          "  kernel and by independent audits, by no human. Nothing has been submitted to the conjectures' author; whether it\n"
          "  counts as resolved there is his decision")
ROWS5 = ("2^e: every e. 3^e: e ≥ 16 (e ≤ 15 inside the exact run to 16,000,000; e ≤ 12 already covered by the\n"
         "  verification to 10⁶). 4·3^j: j ≥ 14 (j ≤ 13 inside the exact run). 9·2^i: i ≥ 21 (i ≤ 20 inside the exact run).\n"
         "  3·2^i: i ≥ 23 (i ≤ 22 inside the exact run). Open: every other mixed row 2^i·3^j and smooth bases in general.")
# ---------------- EXPERIMENTS ----------------
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C6R4 = f"""## C6R.4 Conjecture 6, constructive form: the pinned `Niceness.conj6constructive` is proved in Lean, unconditionally: `Conj6Full.conj6constructive`, audited (2026-12-15 21:01 – 2026-12-16 03:46 UTC; ivory and eventeo; `F6FULL/`)

- **Statement:** `Conj6Full.conj6constructive : Niceness.conj6constructive`, the pinned constant itself. In ordinary
  mathematics (the audit's quotable summary): there are a program p of the pinned log-cost RAM model and naturals C, e
  such that for every b = 2^k with k ≥ 3 and 4 ∤ k, p started on input [b] halts with total cost at most C·b^e and
  leaves in cell 0 a number n with n < b^(⌊(b−2)/5⌋+1), ℓ_b(n²) + ℓ_b(n³) = b, and at least 3b/4 distinct digit values
  among the base-b digits of n² and n³. Axioms `propext`, `Classical.choice`, `Quot.sound` only.
- **How:** package `F6FULL/conj6full` (2026-12-15 21:01–23:07 UTC): a case split over k < 29 handing each case to an
  existing, separately built theorem, and the conditional theorem `F6P.conj6constructive_of_small29` (C6R.3). The
  nineteen existence facts k = 3 … 27: C6W.3, C6W.5, the contributed Lean for 9 and 10, C6W.6, C6W.7, C6W.8, C6W.9;
  29–35 from C6A.3; k ≥ 36 from C6R.2. No new mathematics.
- **Audit** (`F6FULL/conj6full/AUDIT.md`, evidence `F6FULL/conj6full-audit/`; PASSED 2026-12-16 03:46 UTC, work from
  23:20): a full independent rebuild of the whole `C6K2` library (777 steps, every exit 0, 380 `leanchecker` replays,
  one module per process) and of the three small witness packages, then the assembly against those builds (`Main`,
  `Check`, `leanchecker Conj6Full.Main`: exit 0); every generated certificate, pack, root file and literal regenerated
  identically; the statement is the pinned constant, unchanged at the present upstream head `2c578d2`. **Not checked by
  it:** the kernel's GMP arithmetic (on numbers up to 3,758,096,384 bits); conj6a, conj6r, conj6x, conj6p and the
  conjectures library were used as built after source-hash checks (replayed in their own audits); the contributed
  `Witness.lean`/`AtPin.lean` certificate method; D recomputed exactly only at k = 27.
- **What a reader must know:** {CAVEAT}.
- **With the existence form** (`Niceness.conj6`, LEAN610.6): both pinned statements of conjecture 6 are now proved in
  Lean.
- **Trust:** Lean, audited once; no human has checked it.

"""
C6W9 = """## C6W.9 Conjecture 6, constructive form: a kernel-checked root at k = 27 (b = 134,217,728) against the pinned definitions, in Lean and audited (made 2026-12-15 17:45–20:59 UTC, audited with C6R.4, PASSED 2026-12-16 03:46 UTC; ivory and eventeo; `F6K2/conj6k2-27/`)

- **Statements** (`F6K2/conj6k2-27/`, library `C6K2`, an extension of `conj6k2-26`): `C6K2.witness_27 : ∃ n ∈
  Niceness.I (2^27), 3 * 2^27 ≤ 4 * Niceness.distinctLetters (2^27) n` and `C6K2.root_spec_27`. The root is a stored
  literal equal to the block-reset root `F6A.root 27` (the auditor's own construction equals it byte for byte);
  D = 101,716,160 against 3b/4 = 100,663,296.
- **Measured:** 22.5 minutes of kernel time, at most 10.1 GiB per step, about 53 GB of build products for the unified
  build of all six large exponents (`F6K2/conj6k2-27/NOTES.md`, `DIFF-FROM-26.md`); `LEAN_NAT_MAX_SIZE` raised as for
  k = 26.
- **Audit:** in `F6FULL/conj6full/AUDIT.md` (part A): the mirror matches its 1,454-line hash list; the difference from
  conj6k2-26 verified against `DIFF-FROM-26.md`; the whole library rebuilt and replayed (see C6R.4).
- **Trust:** Lean, audited once.

"""
C1241 = """## C12.41 Conjecture 12, b − 1 = 3·2^i: no nice two-run number for every i ≥ 23: a contributed proof (Lumen, pull request 58), checked twice here (2026-12-16; `contrib/lumen/three-dyadic/`, `contrib-checks/pr58/`)

- **Theorem** (the referees' statement): for every i ≥ 23, base b = 3·2^i + 1 has no nice two-run number. With
  E = ⌈.084m⌉, E′ = ⌈.116m⌉: no digit has an end ≥ E′, and a digit with an end ≥ E is of the form 3A with A odd and
  9A³ ≡ ±3 (mod m) (or, for i ≥ 58, in the d = 3 table); the surviving high-end and low-end digits are equal, so they
  form no pair. Individual ends can be long: a digit with an exact end of 0.107·m exists at i = 25.
- **How:** 23 ≤ i ≤ 57 by a necessary list plus a finite computation, re-run here at every exponent with our own
  generator and certifier (referee A: 326,663 listed digits, the contribution's number, 653,326 ends all certified;
  referee B: its own generator with the same sizes, and exact end lengths at i = 23, 24); i ≥ 58 written, with finite
  tables, all recomputed here.
- **What follows (a conditional):** i ≤ 22 lies inside the exact run to 16,000,000; once that run is complete and
  merged, the row would be closed for every i.
- **Referee A** (`CHECK-A.md`) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap.
- **Not published:** referee B's raw outputs `contrib-checks/pr58/B/e23.out`, `e24.out` (3.0 and 3.1 MB), over the size
  limit; the program that regenerates them is published beside them.
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap, with the finite
  computation re-run here at every exponent; the contributed scripts were not run; not formalised; no human has read
  it. It rests on our earlier written results it cites ([C12], XII2 §0, XII5 Lemmas). Contributed by Lumen.

"""
rep(E, HDR, HDR + C6R4 + C6W9 + C1241)
for ident, line in [("## C6R.3 ", "- **Since** (2026-12-16): the root at k = 27 is kernel-checked (C6W.9) and the pinned statement is proved\n  unconditionally (C6R.4)."),
                    ("## C6W.8 ", "- **Since** (2026-12-16): k = 27 (C6W.9) and the pinned `conj6constructive` itself (C6R.4)."),
                    ("## C6R.2 ", "- **Since** (2026-12-16): the pinned `conj6constructive` is proved for the whole family (C6R.4), with this\n  program for k ≥ 36 and a table of stored roots below.")]:
    t = get(E); i = t.index(ident); j = t.index("\n## ", i + 5)
    files[E] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]
# ---------------- FOR-DAN ----------------
F = "DAN12/FOR-DAN.md"
rep(F, "Six of the twelve are settled here and none is disproved: conjectures 5, 6 (existence form), 7 and 10 by proofs",
    "Six of the twelve are settled here and none is disproved: conjectures 5, 6 (existence and, since 2026-12-16, constructive form), 7 and 10 by proofs")
rep(F, """with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family. The pinned statement's single program with a
cost bound is verified only for k ≥ 36; no verified program covers k < 36, and the pinned statement is open.""",
"""with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family. **Since 2026-12-16 the pinned
`Niceness.conj6constructive` is proved in Lean, unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`,
audited)**, with caveats stated below: for k < 36 the program is a table of stored roots (existence only); for k ≥ 36
it is the explicit audited program.""")
t = get(F); i = t.index("**A kernel-checked root at k = 26 (in Lean, audited, 2026-12-15; `F6K2/conj6k2-26/`).**"); j = t.index("\n\n", i)
files[F] = t[:j] + """

**A kernel-checked root at k = 27, and the pinned constructive statement proved (in Lean, audited, 2026-12-16;
`F6K2/conj6k2-27/`, `F6FULL/conj6full/`).** `C6K2.witness_27` at b = 134,217,728: the root is a stored literal equal to
the block-reset root `F6A.root 27` (D = 101,716,160 against 3b/4 = 100,663,296; 22.5 minutes of kernel time, at most
10.1 GiB per step). With it, `Conj6Full.conj6constructive : Niceness.conj6constructive` assembles the conditional theorem
below with the nineteen existence facts for k < 29, the root property for 29–35 and the explicit program for k ≥ 36. An
independent audit (`F6FULL/conj6full/AUDIT.md`) rebuilt everything that carries the large exponents from scratch (777
steps, 380 replays, every certificate and literal regenerated identically) and found the statement to be the pinned
constant, unchanged at the present upstream head `2c578d2`. **What a reader must know:** """ + CAVEAT.replace("\n  ", "\n") + """.
With the existence form, both pinned statements of conjecture 6 are proved in Lean. Still worth doing: an explicit
program below 36, a human reading, Lean for the written constants (θ < 0.7793).""" + t[j:]
rep(F, "since the same day also 21, 22, 23, 25 and 26 (above), so one is open in Lean: 27.",
    "since the same day also 21, 22, 23, 25 and 26 (above), and since 2026-12-16 also 27, so the statement is proved (above).")
rep(F, """  checked here), 21, 22, 23, 25, 26 (`F6K2/`, 2026-12-15), so for every admissible k ≤ 26, and for every k ≥ 29 with
  4 ∤ k (`F6A/` from 36, `F6X/` from 29, 2026-12-15); not in Lean: k = 27 (the written theorem only). With
  `F6P.conj6constructive_of_small29` (conditional, audited) the pinned `conj6constructive` follows in Lean from a root at
  exactly this exponent; it is not proved.""", """  checked here), 21, 22, 23, 25, 26, 27 (`F6K2/`, 2026-12-15 and 2026-12-16), so for every admissible k ≤ 27, and for
  every k ≥ 29 with 4 ∤ k (`F6A/` from 36, `F6X/` from 29). **`conj6constructive` itself is proved in Lean since
  2026-12-16** (`Conj6Full.conj6constructive`, audited; for k < 36 a table of stored roots, for k ≥ 36 the explicit
  program; C = 5191, exponent 3).""")
rep(F, "except the rows b − 1 = 2^e (every e), 3^e (e ≥ 16), 4·3^j (j ≥ 14) and 9·2^i (i ≥ 21), contributed (below)",
    "except the rows b − 1 = 2^e (every e), 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21) and 3·2^i (i ≥ 23), contributed (below)")
t = get(F); i = t.index("**Two more rows: b − 1 = 4·3^j from j = 14"); j = t.index("\n\n", i)
files[F] = t[:j] + """

**A fifth row: b − 1 = 3·2^i from i = 23 (contributed by Lumen, pull request 58, read twice, no gap; 2026-12-16;
`contrib/lumen/three-dyadic/`).** No nice two-run number for every i ≥ 23: 23 ≤ i ≤ 57 by a necessary list and a finite
computation re-run here at every exponent with our own generator and certifier (326,663 listed digits, the
contribution's number); i ≥ 58 written, with finite tables recomputed here. Individual ends can be long (an exact end
of 0.107·m at i = 25); the surviving pairs have equal digits. i ≤ 22 lies inside the exact run (a conditional). The rows
now stand: """ + ROWS5.replace("\n  ", "\n") + t[j:]
rep(F, "C12.38, C12.39, C12.40, C8.2,", "C12.38, C12.39, C12.40, C6W.9, C6R.4, C12.41, C8.2,")
rep(F, "build notes for all twenty-five packages are in `CONTRIBUTING.md`.", "build notes for all twenty-seven packages are in `CONTRIBUTING.md`.")
rep(F, "`F6K2/conj6k2-26/`,", "`F6K2/conj6k2-26/`, `F6K2/conj6k2-27/`, `F6FULL/conj6full/`,")
# ---------------- OPEN ----------------
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 6, constructive form in Lean: k = 27: in progress here.** The program part is done conditionally
  (`F6P/conj6p/`, audited) and roots at every other admissible k ≤ 26 are kernel-checked (`F6K2/` for 21, 22, 23, 25
  and 26), so the pinned statement follows from a root at k = 27. Ask before working on it.
- **(e) Conjecture 12, the row b − 1 = 3·2^i: claimed (issue 57, the contributor Lumen).**
- **(f) Nothing is under check here now.** Pull requests 46 to 56 are checked and recorded (C12.35 to C12.40). Issues
  39, 41, 43, 45, 47, 49, 51, 53 and 55 were delivered and are closed.""",
"""- **(d) Conjecture 12, a uniform treatment of the family b − 1 = 2^i·3^j: claimed (issue 59, the contributor Lumen,
  `contrib/lumen/smooth-interior`).**
- **(e) Nothing is under check here now.** Pull requests 46 to 58 are checked and recorded (C12.35 to C12.41). Issues
  39, 41, 43, 45, 47, 49, 51, 53, 55 and 57 were delivered and are closed.""")
t = get(O); i = t.index("- **(b) Conjecture 6, constructive form.**"); j = t.index("- **(c) Conjecture 12, b − 1 = 2^i·3^j.**")
files[O] = t[:i] + """- **(b) Conjecture 6, constructive form: done in Lean.** The pinned `Niceness.conj6constructive` is proved in Lean,
  unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`, audited; C6R.4). What a reader must know: """ + CAVEAT + """.
  With the existence form (`Niceness.conj6`), both pinned statements of conjecture 6 are proved in Lean. Still worth
  doing, open and unclaimed: an explicit program for k < 36 (for example a proof that the greedy step of the `C6T/`
  design succeeds for every k, `C6T/NOTES.md` §4–§5); a human reading of the Lean proofs; Lean for the written
  existence constants θ < 0.7793 (contributed, `contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`).
""" + t[j:]
rep(O, "  i ≥ 21 (C12.39, C12.40, `contrib/lumen/nine-dyadic/`, `contrib/lumen/nine-bridge/`; i ≤ 20 inside the exact run).\n  Claimed: 3·2^i (section 1(e)). Open: every other mixed row 2^i·3^j and smooth bases in general.",
    "  i ≥ 21 (C12.39, C12.40, `contrib/lumen/nine-dyadic/`, `contrib/lumen/nine-bridge/`; i ≤ 20 inside the exact run);\n  3·2^i for i ≥ 23 (C12.41, `contrib/lumen/three-dyadic/`; i ≤ 22 inside the exact run). Claimed: a uniform treatment of\n  2^i·3^j (section 1(d)). Open: every other mixed row 2^i·3^j and smooth bases in general.")
rep(O, "  `EXPERIMENTS.md` C12.14). Four rows settled (contributed, checked here):", "  `EXPERIMENTS.md` C12.14). Five rows settled (contributed, checked here):")
rep(O, "For b − 1 without a large prime factor: four rows are settled by", "For b − 1 without a large prime factor: five rows are settled by")
rep(O, "  21 ≤ i ≤ 57, C12.40).\n", """  21 ≤ i ≤ 57, C12.40).
- **Conjecture 12, b − 1 = 3·2^i** (contributed by Lumen, pull request 58, checked twice here: `contrib-checks/pr58/`, with
  the computation for 23 ≤ i ≤ 57 re-run here): no nice two-run number for every i ≥ 23 (`contrib/lumen/three-dyadic/`;
  C12.41).
""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[56] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "since 2026-12-15 four rows of such bases (b − 1 = 2^e, every e; 3^e, e ≥ 16; 4·3^j, j ≥ 14; 9·2^i, i ≥ 21) are settled by\nother, contributed arguments (C12.37, C12.35, C12.38, C12.39, C12.40).",
    "since 2026-12-15 five rows of such bases (b − 1 = 2^e, every e; 3^e, e ≥ 16; 4·3^j, j ≥ 14; 9·2^i, i ≥ 21; 3·2^i, i ≥ 23)\nare settled by other, contributed arguments (C12.37, C12.35, C12.38, C12.39, C12.40, C12.41).")
# ---------------- PUBLIC README ----------------
P = "PUBLIC/README.md"
t = get(P); i = t.index("### Conjecture 6: atypically diverse roots"); j = t.index("### Conjecture 7:")
SEC6 = f"""### Conjecture 6: atypically diverse roots

- **Statement:** some root has more than (1 − 1/e)·b distinct digits among those of n² and n³; constructive form: a
  root with at least 3b/4 distinct digits in polynomial time for b = 2ᵏ (4 ∤ k).
- **Status:** both pinned statements are proved in Lean: the existence form `Niceness.conj6` and, since 2026-12-16,
  the constructive form `Niceness.conj6constructive`.
- **In Lean** (audited): the existence form as the conjectures repository's own statement `Niceness.conj6`, imported
  unchanged; best constant in Lean θ = 0.6405 for every b ≥ 2^100 with b mod 5 ≠ 1 (`Edge.theta_I`). The constructive
  form as `Conj6Full.conj6constructive : Niceness.conj6constructive` (`F6FULL/conj6full/`), assembled from a conditional
  reduction (`F6P/`), kernel-checked roots at every admissible k ≤ 27 (k = 9, 10 by contributed Lean, checked here),
  the root property for every admissible k ≥ 29, and the explicit program for k ≥ 36 (`F6R/`, C = 5190, exponent 3
  there).
- **What a reader must know about the constructive proof:** {CAVEAT.replace(chr(10)+'  ', chr(10)+'  ')}.
- **In writing** (checked three times): the constructive form for every k ≥ 27 with 4 ∤ k and for k = 13, 17, 19.
- **Contributed:** existence for every θ < 0.6707 and every θ < 1 − 3/(5e) = 0.7793 for all sufficiently large b (not
  evaluated; checked twice); constructive witnesses at k = 9, 10, 18, 21, 22, 23, 25, 26 (verified here).
- **Computed:** witnesses at k = 3, 5, 6, 7, 11, 14, 15 (k = 11, 14, 15 each checked twice); a root with at least 3b/4
  distinct digits is known at every b = 2ᵏ of the family.
- **Open:** nothing for the two pinned statements. Still worth doing: an explicit program below 36, a human reading, and
  Lean for the written constants θ < 0.7793.
- **Read:** [`LEAN610/conj6/`](LEAN610/conj6/), [`PUSH24/E/edge/`](PUSH24/E/edge/), [`C6/PROOF.md`](C6/PROOF.md),
  [`C6C/`](C6C/), [`VIC2/`](VIC2/), [`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md), [`C6M/`](C6M/), [`C6T/`](C6T/),
  [`C6A/`](C6A/), [`F6A/`](F6A/), [`F6X/`](F6X/), [`F6R/`](F6R/), [`F6P/`](F6P/), [`F6FULL/`](F6FULL/), [`F6W/`](F6W/),
  [`F6W2/`](F6W2/), [`F6K/`](F6K/), [`F6K2/`](F6K2/), [`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/),
  [`contrib-checks/pr6/`](contrib-checks/pr6/), [`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/),
  [`contrib/lumen/long-prefix/`](contrib/lumen/long-prefix/), [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).

"""
files[P] = t[:i] + SEC6 + t[j:]
rep(P, "| proved in Lean (existence); constructive form reduced to k = 27 |", "| proved in Lean (existence and constructive forms) |")
rrep(P, "9·2^i: i ≥ 21 (i ≤ 20 inside the exact run). Claimed by the contributor: 3·2^i. Open: every other mixed row 2^i·3^j and smooth bases in general.",
     "9·2^i: i ≥ 21 (i ≤ 20 inside the exact run). 3·2^i: i ≥ 23 (i ≤ 22 inside the exact run). Claimed by the contributor:\n  a uniform treatment of 2^i·3^j. Open: every other mixed row 2^i·3^j and smooth bases in general.")
rep(P, "the row 9·2^i twice,\n  its finite table a third time)", "the rows 9·2^i and 3·2^i twice,\n  the finite table of 9·2^i a third time)")
rep(P, "[`contrib/lumen/nine-bridge/`](contrib/lumen/nine-bridge/); checks:", "[`contrib/lumen/nine-bridge/`](contrib/lumen/nine-bridge/), [`contrib/lumen/three-dyadic/`](contrib/lumen/three-dyadic/); checks:")
rep(P, "and `contrib-checks/pr32/`\n  to `contrib-checks/pr56/`.", "and `contrib-checks/pr32/`\n  to `contrib-checks/pr58/`.")
rep(P, "All twenty-seven contributed by Lumen.", "; conjecture 12 for b − 1 = 3·2^i, i ≥ 23 (`contrib/lumen/three-dyadic/`, checked twice here). All twenty-eight contributed by Lumen.".lstrip("; ").join(["", ""]) if False else "All twenty-seven contributed by Lumen.")
t = get(P); old = "checked twice here). All twenty-seven contributed by Lumen."
assert t.count(old) == 1
files[P] = t.replace(old, "checked twice here); conjecture 12 for b − 1 = 3·2^i, i ≥ 23 (`contrib/lumen/three-dyadic/`, checked twice here). All twenty-eight contributed by Lumen.")
rep(P, "- **Lean:** twenty-five packages (", "- **Lean:** twenty-seven packages (")
rep(P, "`F6K2/conj6k2-26` (an extension of `F6K2/conj6k2`),", "`F6K2/conj6k2-26` and `F6K2/conj6k2-27` (extensions of `F6K2/conj6k2`), `F6FULL/conj6full`,")
rep(P, "`F6K2/conj6k2`, `F6K2/conj6k2-26`: their `build.sh`)", "`F6K2/conj6k2`, `F6K2/conj6k2-26`, `F6K2/conj6k2-27`, `F6FULL/conj6full`: their `build.sh`)")
rep(P, "and its extension `F6K2/conj6k2-26` for k = 26)", "and its extensions `F6K2/conj6k2-26` for k = 26 and `F6K2/conj6k2-27` for k = 27)")
rep(P, "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6K2/`, `F6R/`, `F6P/` |", "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6K2/`, `F6R/`, `F6P/`, `F6FULL/` |")
rep(P, "the pinned statement reduced to roots below 29, now at k = 27 alone (`F6P/conj6p`, conditional, with `AUDIT.md`)",
    "the pinned statement reduced to roots below 29 (`F6P/conj6p`, conditional, with `AUDIT.md`); the pinned `conj6constructive` itself (`F6FULL/conj6full`, with `AUDIT.md` and `conj6full-audit/`)")
# ---------------- DAN12 README ----------------
D = "DAN12/README.md"
rep(D, "| proved in Lean (existence); constructive form reduced to k = 27 |", "| proved in Lean (existence and constructive forms) |")
rep(D, "- **Status:** proved in Lean (existence); constructive form reduced to k = 27.", "- **Status:** proved in Lean (existence and constructive forms).")
t = get(D); i = t.index("### Conjecture 6:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + f"  - **C6W.9, C6R.4 (2026-12-16, Lean, audited): a kernel-checked root at k = 27 (`F6K2/conj6k2-27/`), and the pinned `Niceness.conj6constructive` proved unconditionally (`Conj6Full.conj6constructive`, `F6FULL/conj6full/`); for k < 36 a table of stored roots (existence only), for k ≥ 36 the explicit program; C = 5191, exponent 3; checked by the kernel and audits, by no human; nothing submitted to Dan; with `conj6`, both pinned statements of #6 are proved in Lean**\n" + t[j:]
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **C12.41 (2026-12-16, contributed by Lumen, checked twice): 3·2^i for i ≥ 23 (23 ≤ i ≤ 57 by a computation re-run here at every exponent; i ≤ 22 inside the exact run). Rows now: 2^e every e; 3^e from 16; 4·3^j from 14; 9·2^i from 21; 3·2^i from 23; a uniform treatment of 2^i·3^j claimed (issue 59).**\n" + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C6W.9, C6R.4, C12.41 recorded**: #6's pinned `conj6constructive` proved in Lean, unconditionally, audited (with `conj6`, both #6 statements); #12 row 3·2^i from i = 23 (Lumen, PR 58).\n")
# ---------------- CONTRIBUTING ----------------
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all twenty-five packages:", "Requirements, the same for all twenty-seven packages:")
rep(C, "not among the twenty-five above", "not among the twenty-seven above")
rep(C, "- `F6K2/conj6k2-26` (no local path;", "- `F6FULL/conj6full` (no lakefile: its `build.sh` compiles the assembly against the built `F6A/conj6a`, `F6R/conj6r`,\n  `F6X/conj6x`, `F6P/conj6p`, `F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k` and `F6K2/conj6k2-27` through an explicit search\n  path; see its `NOTES.md` and `AUDIT.md`);\n- `F6K2/conj6k2-27` (no local path; the extension of `F6K2/conj6k2-26` by k = 27, built like it; about 10.1 GiB per\n  step and about 53 GB of build products for all six large exponents; `LEAN_NAT_MAX_SIZE` raised);\n- `F6K2/conj6k2-26` (no local path;")
# ---------------- publish.py ----------------
PP = "PUBLIC/publish.py"
rep(PP, '"F6K2/conj6k2-27/", "contrib-checks/ASSIGNMENTS-2026-12-16.md", "contrib-checks/pr58/", "F6FULL/",', '')
t = get(PP)
t = t.replace('"contrib-checks/pr58/", ', '').replace('"contrib-checks/ASSIGNMENTS-2026-12-16.md", ', '')
t = t.replace(', "contrib-checks/pr58/"', '').replace(', "contrib-checks/ASSIGNMENTS-2026-12-16.md"', '')
files[PP] = t
rep(PP, '"contrib-checks/pr54/B/c_17.txt",', '"contrib-checks/pr54/B/c_17.txt",\n                    "contrib-checks/pr58/B/e23.out", "contrib-checks/pr58/B/e24.out",   # 3.0, 3.1 MB raw outputs (C12.41)')
rep(PP, '    ("F6K2", "F6K2"),', '    ("F6FULL", "F6FULL"),   # conj6full (C6R.4) with AUDIT.md, conj6full-audit/, the mirror list and unified-22-23-25-26/\n    ("F6K2", "F6K2"),')
rep(PP, '                         "F6K2/conj6k2-26-audit/EvalTests26.lean",\n',
    '                         "F6K2/conj6k2-26-audit/EvalTests26.lean",\n'
    '                         "F6K2/conj6k2-27/C6K2/", "F6K2/conj6k2-27/Check.lean", "F6K2/conj6k2-27/Check26.lean", "F6K2/conj6k2-27/Check27.lean",\n'
    '                         "F6K2/conj6k2-27/lakefile.toml", "F6K2/conj6k2-27/lake-manifest.json", "F6K2/conj6k2-27/lean-toolchain",\n'
    '                         "F6FULL/conj6full/Conj6Full/", "F6FULL/conj6full/Check.lean", "F6FULL/conj6full/lean-toolchain",\n'
    '                         "F6FULL/conj6full-audit/",\n')
rep(PP, 'HOME_RULES = [\n', 'HOME_RULES = [\n    (re.compile(r"ASSESS/[A-Za-z0-9_./-]*[A-Za-z0-9_/-]"), "an internal note (not published)"),\n')
rep(PP, '"C6W.8", "C12.38", "C12.39", "C12.40",', '"C6W.8", "C12.38", "C12.39", "C12.40", "C6W.9", "C6R.4", "C12.41",')
# ---------------- LEDGER, JOURNAL, PLAN ----------------
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: the pinned `conj6constructive` proved in Lean, unconditionally, audited (C6R.4, with C6W.9 at k = 27); both #6 statements in Lean.** |"
    if l.startswith("| XII-3 |"):
        lines[i] = l.replace("9·2^i, i ≥ 21, contributed: C12.37, C12.35, C12.38, C12.39, C12.40)", "9·2^i, i ≥ 21, and 3·2^i, i ≥ 23, contributed: C12.37, C12.35, C12.38, C12.39, C12.40, C12.41)")
        assert lines[i] != l
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.rindex("- **Then (recorder,", 0, t.index("## 2026-12-14, 05:45 UTC")); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {DAY} {ST} UTC):** C6W.9 (k = 27) and C6R.4: **the pinned `Niceness.conj6constructive` is proved in Lean, unconditionally** (`Conj6Full.conj6constructive`, audited 03:46; for k < 36 a table of stored roots, for k ≥ 36 the explicit program; C = 5191, exponent 3; no human has checked it; nothing submitted to Dan). With `conj6`, both #6 statements are in Lean. C12.41 (Lumen, PR 58): 3·2^i from i = 23. FINDINGS and the doc moved to the compact status table." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C6W.9, C6R.4, C12.41 recorded** (recorder): `conj6constructive` proved in Lean (audited); EXPERIMENTS, FINDINGS (compact table), both READMEs (#6 section and table line; #12 rows), OPEN (1(d) issue 59, 1(e); 2(b) done; 2(c)), DEAD-ENDS, CONTRIBUTING (twenty-seven packages), publish.py (F6FULL and conj6k2-27 published; pr58 and ASSIGNMENTS-16 published; pr58/B/e23, e24 excluded by size; ASSESS rewrite for non-doc text files), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
