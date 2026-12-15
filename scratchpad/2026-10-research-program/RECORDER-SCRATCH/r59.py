import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
NEWKIND = ("the first results on conjecture 12 for rows of bases whose b − 1 has no large prime factor, the part where our own\n"
           "  route was closed (C12.14; that entry's \"fails as a route\" concerned the per-base cover check, not these arguments)")
THIRD = ("the third readings opened the proofs of the cited lemmas (XII5 Lemmas 1–9, XII8 Lemmas 1–3, XII14 §2, XII2 §0) and\n"
         "  found no hidden use of primality in the parts used (XII8 Lemma 3(c) and XII14 §2 Step 2 need a prime; neither is\n"
         "  used, the second is replaced correctly)")
C6R3 = """## C6R.3 Conjecture 6, constructive form as pinned: the program part as a CONDITIONAL theorem, in Lean and audited; `conj6constructive` is equivalent to roots at nineteen exponents k < 29; the pinned `conj6constructive` is NOT proved (2026-12-15, audit passed 15:39 UTC; ivory and eventeo; `F6P/`)

- **Statements** (`F6P/conj6p/`, library `F6P`, on top of `F6R/conj6r` and `F6X/conj6x`):
  `F6P.conj6constructive_of_small`: if every member 2ᵏ of the pinned family with k < 36 (25 exponents) has a root
  n ∈ I(2ᵏ) with 3·2ᵏ ≤ 4·distinctLetters(2ᵏ, n), then `Niceness.conj6constructive`; `F6P.conj6constructive_of_small29`:
  the same with k < 29 (nineteen exponents; 29–35 discharged by C6A.3). The conclusion is the pinned constant itself.
  The audit also compiled the converse, so `conj6constructive` is **equivalent** to the existence of roots at those
  nineteen exponents. Axioms `propext`, `Classical.choice`, `Quot.sound`; no `sorry`. C = 5191, exponent 3.
- **The program** (the audit's wording): `progP (storedRoot h)`, a table of 25 stored numbers in front of F6R's audited
  program, which is unchanged and relocated to offset 203. For k < 36 the stored numbers are chosen from the
  hypothesis, so the program is a table of 25 stored roots, not a computation of them: existence only, no algorithm.
  This is within the letter of the pinned statement, which bounds nothing about the program's size. For k ≥ 36 it is
  the audited program of C6R.2, unchanged.
- **Package:** four modules (Dispatch, Main, Small29, Probe), 501 lines; build head `96963fd` (from the prover's
  log, as the audit reports it; the package's own `NOTES.md` left its build table and git head as placeholders and
  is not published).
- **Audit** (`F6P/conj6p/AUDIT.md`, evidence `F6P/conj6p-audit/`; PASSED): rebuilt on a separate checkout from an
  empty build directory, one module at a time; every module, `Check.lean` and `leanchecker` (one module per process)
  exit 0; no `sorry`; the statements are kernel-identical to the auditor's own transcriptions; conj6r, conj6x and
  conj6a not rebuilt or edited; the auditor's own interpreter ran the program with stand-in roots of the largest
  admissible size. **Not checked:** the proofs line by line (the kernel is the evidence); no run with any real root for
  k < 36; no run at any k ≥ 36.
- **What is left for the unconditional theorem:** of the nineteen exponents, thirteen have audited kernel-checked roots
  (every admissible k ≤ 19; k = 9, 10 by contributed Lean checked here); six are open in Lean: 21, 22, 23, 25, 26, 27.
- **Trust:** Lean, audited once; a conditional theorem, not `conj6constructive`; no human has read it.

"""
C1236 = f"""## C12.36 Conjecture 12, b − 1 = 4·3^j: no nice two-run number for every j ≥ 29: a contributed written proof (Lumen, pull request 50), checked three times here (2026-12-15; `contrib/lumen/mixed-ends/`, `contrib-checks/pr50/`)

- **Theorem** (the referees' statement): for every j ≥ 29 and b = 4·3^j + 1 there is no nice two-run number
  [a]^u[c]^v. Written proof only; nothing for j ≤ 28 (claimed by the contributor, issue 51; j ≤ 13 lies inside the
  exact run to 16,000,000); nothing for other rows 2^i·3^j. It does not use the exact run.
- **Binding inequality:** 7.1·36²·2592·B·1.1·10⁷ ≈ 2.62·10¹⁴ ≤ m; margin 4.6 % at j = 29; fails at j = 28.
- **New in kind:** with C12.35, {NEWKIND}.
- **Readings:** referees A, B and C: PROVED AS STATED, no gap; {THIRD}.
- **Trust:** a written proof by an outside contributor, read three times independently here, no gap; the contributed
  scripts were not run; not formalised; no human has read it. It rests on our earlier written results it cites (XII5,
  XII8, XII14 §2, XII2 §0, as above). Contributed by Lumen.

"""
C1235 = f"""## C12.35 Conjecture 12, b − 1 = 3^e: no nice two-run number for every e ≥ 16 (e ≥ 19 written, e = 16, 17, 18 by exhaustive computation re-run here): a contributed proof (Lumen, pull request 48), checked three times here (2026-12-15; `contrib/lumen/ternary-ends/`, `contrib-checks/pr48/`)

- **Theorem** (the referees' statement): if b − 1 = 3^e with e ≥ 16, base b has no nice two-run number. e ≥ 19 by the
  written proof; e = 16, 17, 18 by an exhaustive check (every unit has both ends below ⌈0.0888m⌉, every digit with
  v₃ = 1 its high end; square periods for the rest), re-run here with independent programs: e = 16 by two programs,
  e = 17 and e = 18 by one (`contrib-checks/pr48/RUNS-E17-E18.md`: at e = 18, 4 of 602,654,094 windows needed a
  larger search cap and were re-run with it; all certified). Not a short-end claim: a digit divisible by 3 exactly once
  can have a long low end (up to m/9 + 1). Nothing for e ≤ 15 (inside the exact run). It does not use the exact run.
- **Binding inequality:** 7.1·27·16·54.01·6900 ≈ 1.143·10⁹ < 3^19 (margin 1.7 %); fails at e = 18.
- **New in kind:** with C12.36, {NEWKIND}.
- **Readings:** referees A, B and C (C on the written part, e ≥ 19): PROVED AS STATED, no gap; {THIRD}.
- **Trust:** a written proof by an outside contributor, read three times independently here, no gap, with an
  exhaustive computation for e = 16, 17, 18 re-run here by independent programs (e = 17, 18 by one program each); the
  contributed scripts were not run; not formalised; no human has read it. It rests on our earlier written results it
  cites (as above). Contributed by Lumen.

"""
rep(E, HDR, HDR + C6R3 + C1236 + C1235)
t = get(E); i = t.index("## C12.14 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + "\n- **Since** (2026-12-15): the rows b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29) are settled by contributed proofs\n  (C12.35, C12.36). This entry's \"fails as a route\" concerned the per-base cover check, not those arguments.\n\n" + t[j+1:]
t = get(E); i = t.index("## C6R.2 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + "\n- **Since** (2026-12-15): the pinned statement is reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (C6R.3, a conditional\n  theorem; the program for k < 36 is a table of stored roots).\n\n" + t[j+1:]
F = "DAN12/FOR-DAN.md"
rep(F, "exponent (29 closed facts evaluated by the kernel) give the counts",
    "exponent (29 closed facts evaluated by the kernel) give the counts")
t = get(F); i = t.index("**The root property for every admissible k ≥ 29 (in Lean, audited, 2026-12-15; `F6X/conj6x/`).**"); j = t.index("\n\n", i)
files[F] = t[:j] + """

**The program part, conditionally (in Lean, audited, 2026-12-15; `F6P/conj6p/`).** `F6P.conj6constructive_of_small29`:
if every member 2ᵏ of the family with k < 29 (nineteen exponents) has a root n ∈ I(2ᵏ) with 3·2ᵏ ≤ 4·distinctLetters,
then `Niceness.conj6constructive`, the repository's statement itself (C = 5191, exponent 3); the audit compiled the
converse, so the statement is equivalent to the existence of roots at those nineteen exponents. **The pinned
`conj6constructive` is NOT proved.** For k < 36 the program is a table of 25 stored roots chosen from the hypothesis
(existence only, no algorithm); this is within the letter of the pinned statement, which bounds nothing about the
program's size. For k ≥ 36 it is the audited program above, unchanged, at an offset. An independent audit
(`F6P/conj6p/AUDIT.md`) rebuilt it and ran it with stand-in roots. Of the nineteen exponents, thirteen have audited
kernel-checked roots (every admissible k ≤ 19); six are open in Lean: 21, 22, 23, 25, 26, 27.""" + t[j:]
rep(F, """  2026-12-15); not in Lean: k = 21, 22, 23, 25, 26 (exact computation only) and k = 27 (the written theorem only), and
  the program for k < 36.""", """  2026-12-15); not in Lean: k = 21, 22, 23, 25, 26 (exact computation only) and k = 27 (the written theorem only). With
  `F6P.conj6constructive_of_small29` (conditional, audited) the pinned `conj6constructive` follows in Lean from roots at
  exactly these six exponents; it is not proved.""")
rep(F, "composite m without a large prime factor: nothing proved; a per-base cover check is measured (next paragraph).",
    "composite m without a large prime factor: nothing proved here except the rows b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29), contributed (below); a per-base cover check is measured (next paragraph).")
rep(F, "The lemmas proved in `PUSH24/XII11/PROOF-NOTES.md` are not independently checked.\n",
    """The lemmas proved in `PUSH24/XII11/PROOF-NOTES.md` are not independently checked.

**Two rows of bases without a large prime factor (contributed by Lumen, pull requests 48 and 50; each read three times
independently here, no gap; 2026-12-15).** b − 1 = 3^e: no nice two-run number for every e ≥ 16
(`contrib/lumen/ternary-ends/`; e ≥ 19 by the written proof, e = 16, 17, 18 by an exhaustive computation re-run here with
independent programs). b − 1 = 4·3^j: none for every j ≥ 29 (`contrib/lumen/mixed-ends/`; written proof only; j ≤ 28
claimed by the contributor, j ≤ 13 inside the exact run). These are the first results for rows of bases whose b − 1 has
no large prime factor, the part where our own route was closed (the per-base cover check above; its "fails as a route"
concerned that check, not these arguments). The third readings opened the proofs of the cited lemmas and found no
hidden use of primality in the parts used. Neither uses the exact run; not formalised; no human has read them.
""")
rep(F, "C12.34, C8.2,", "C12.34, C6R.3, C12.35, C12.36, C8.2,")
rep(F, "build notes for all twenty-two packages are in `CONTRIBUTING.md`.", "build notes for all twenty-three packages are in `CONTRIBUTING.md`.")
rep(F, "`F6A/conj6a/`, `F6X/conj6x/`, `F6R/conj6r/`,", "`F6A/conj6a/`, `F6X/conj6x/`, `F6R/conj6r/`, `F6P/conj6p/`,")
D = "DAN12/README.md"
rep(D, "open in Lean: k = 21, 22, 23, 25, 26, 27 and the program for k < 36**;",
    "open in Lean: k = 21, 22, 23, 25, 26, 27 and the program for k < 36**; **C6R.3 (2026-12-15, Lean, audited, conditional): `F6P.conj6constructive_of_small29`, the pinned statement reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (program for k < 36 a table of stored roots; NOT a proof of `conj6constructive`)**;")
rep(D, "the same conditional now holds for d = 8.**",
    "the same conditional now holds for d = 8.** **C12.35, C12.36 (2026-12-15, contributed by Lumen, each checked three times): no nice two-run number for b − 1 = 3^e, e ≥ 16 (e = 16–18 by computation re-run here) and for 4·3^j, j ≥ 29: the first rows without a large prime factor.**")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C6R.3, C12.35, C12.36 recorded**: #6's pinned statement reduced in Lean to roots at six exponents (conditional, audited); #12 for b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29) (Lumen, PRs 48, 50, checked three times).\n")
P = "PUBLIC/README.md"
rep(P, "the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3. **Open in Lean:** k = 21, 22, 23, 25, 26, 27 and the program for k < 36, so the pinned `conj6constructive` (one program for the whole family) is open ",
    "the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3; and the pinned statement is reduced in Lean to the existence of roots at k = 21, 22, 23, 25, 26, 27 (a conditional theorem; its program for k < 36 is a table of stored roots). **Open in Lean:** roots at k = 21, 22, 23, 25, 26, 27, so the pinned `conj6constructive` is not proved ")
rep(P, "| Lean (existence; constructive: root property for k ≥ 29, program for k ≥ 36, kernel-checked roots at every admissible k ≤ 19, audited;",
    "| Lean (existence; constructive: root property for k ≥ 29, program for k ≥ 36, kernel-checked roots at every admissible k ≤ 19, the conditional reduction, audited;")
rep(P, "[`F6R/`](F6R/), [`F6W/`](F6W/), [`F6W2/`](F6W2/), [`F6K/`](F6K/),", "[`F6R/`](F6R/), [`F6P/`](F6P/), [`F6W/`](F6W/), [`F6W2/`](F6W2/), [`F6K/`](F6K/),")
rep(P, "4, 7, 8 contributed); smaller P not all run.", "4, 7, 8 contributed); smaller P not all run. Two rows without a large prime factor: none for b − 1 = 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (contributed).")
rep(P, "(the explicit bounds and the cofactors 4, 7, 8; 10^72,000 checked three times)", "(the explicit bounds and the cofactors 4, 7, 8; 10^72,000 and the rows 3^e, 4·3^j checked three times)")
rep(P, "[`contrib/lumen/eight-bridge/`](contrib/lumen/eight-bridge/) |", "[`contrib/lumen/eight-bridge/`](contrib/lumen/eight-bridge/), [`contrib/lumen/ternary-ends/`](contrib/lumen/ternary-ends/), [`contrib/lumen/mixed-ends/`](contrib/lumen/mixed-ends/) |")
rep(P, "and that for 8·prime to 2,000,000 (`contrib/lumen/eight-bridge/`, checked twice here). All twenty-one contributed by Lumen.",
    "and that for 8·prime to 2,000,000 (`contrib/lumen/eight-bridge/`, checked twice here); conjecture 12 for b − 1 = 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (`contrib/lumen/ternary-ends/`, `contrib/lumen/mixed-ends/`, each checked three times here). All twenty-three contributed by Lumen.")
rep(P, "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6R/` |", "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6R/`, `F6P/` |")
t = get(P); i = t.index("| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6R/`, `F6P/` |"); j = t.index(" |\n", i + 60)
files[P] = t[:j] + "; the pinned statement reduced to roots below 29 (`F6P/conj6p`, conditional, with `AUDIT.md`)" + t[j:]
rep(P, "- **Lean:** twenty-two packages (", "- **Lean:** twenty-three packages (")
rep(P, "`F6X/conj6x`, `F6R/conj6r`,", "`F6X/conj6x`, `F6R/conj6r`, `F6P/conj6p`,")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 6, constructive form in Lean: k = 21 to 27 and the program for k < 36: in progress here.** Ask
  before working on it.""", """- **(d) Conjecture 6, constructive form in Lean: k = 21 to 27: in progress here.** The program part is done
  conditionally (`F6P/conj6p/`, audited: the pinned statement follows from roots at k = 21, 22, 23, 25, 26, 27). Ask
  before working on it.""")
rep(O, """- **(f) Conjecture 12, the rows b − 1 = 2^e, 3^e and 4·3^j: pull requests 46, 48 and 50 (the contributor Lumen) are
  merged and under check here.** (Issues 39, 41, 43, 45, 47 and 49 were delivered and are closed.)""",
"""- **(f) Conjecture 12, the row b − 1 = 2^e: pull request 46 (the contributor Lumen) is merged and under check here.**
  (Pull requests 48 and 50, the rows 3^e and 4·3^j, are checked and recorded: C12.35, C12.36. Issues 39, 41, 43, 45,
  47 and 49 were delivered and are closed.)""")
rep(O, "Open in Lean: k = 21, 22, 23, 25, 26, 27 and the program for k < 36 (in\n  progress here, section 1(d)), and the pinned statement itself (one program for every k ≥ 3 with 4 ∤ k).",
    "Open in Lean: roots at k = 21, 22, 23, 25, 26, 27 (in progress here,\n  section 1(d)); with them the pinned statement follows from the conditional theorem `F6P.conj6constructive_of_small29`\n  (`F6P/conj6p/`, audited), whose program for k < 36 is a table of stored roots (existence only, no algorithm).")
rep(O, """- **(c) Conjecture 12, b − 1 = 2^i·3^j.** The only other shape with long ends among the bases up to 10⁶ (24 bases;
  `EXPERIMENTS.md` C12.14). Nothing proved.""", """- **(c) Conjecture 12, b − 1 = 2^i·3^j.** The only other shape with long ends among the bases up to 10⁶ (24 bases;
  `EXPERIMENTS.md` C12.14). Settled for two rows (contributed, checked three times): b − 1 = 3^e for every e ≥ 16
  (C12.35, `contrib/lumen/ternary-ends/`) and 4·3^j for every j ≥ 29 (C12.36, `contrib/lumen/mixed-ends/`). Open: 3^e for
  e ≤ 15 and 4·3^j for j ≤ 13 (inside the exact run to 16,000,000), 4·3^j for 14 ≤ j ≤ 28 (claimed, section 1(e)), the
  row 2^e (under check, section 1(f)) and the other mixed rows 2^i·3^j.""")
rep(O, """  and the bases in that range by families. For b − 1 without a large prime factor, what the per-base cover check
  lacks:""", """  and the bases in that range by families. For b − 1 without a large prime factor: two rows are settled by
  contributed proofs (item (c)); smooth bases in general remain open; what the per-base cover check lacks:""")
rep(O, """  `contrib-checks/pr44/`): no nice two-run number for every prime P ≥ 2,000,000, pairs only (`contrib/lumen/eight-bridge/`;
  C12.34).
""", """  `contrib-checks/pr44/`): no nice two-run number for every prime P ≥ 2,000,000, pairs only (`contrib/lumen/eight-bridge/`;
  C12.34).
- **Conjecture 12, b − 1 = 3^e** (contributed by Lumen, pull request 48, checked three times here: `contrib-checks/pr48/`,
  with the computation for e = 16, 17, 18 re-run here): no nice two-run number for every e ≥ 16
  (`contrib/lumen/ternary-ends/`; C12.35).
- **Conjecture 12, b − 1 = 4·3^j** (contributed by Lumen, pull request 50, checked three times here: `contrib-checks/pr50/`):
  no nice two-run number for every j ≥ 29 (`contrib/lumen/mixed-ends/`; C12.36).
""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "usable as a pre-filter (C12.14; its lemmas are not independently checked).\n",
    "usable as a pre-filter (C12.14; its lemmas are not independently checked). This concerns the per-base cover check only:\nsince 2026-12-15 two rows of such bases (b − 1 = 3^e, e ≥ 16; 4·3^j, j ≥ 29) are settled by other, contributed\narguments (C12.35, C12.36).\n")
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all twenty-two packages:", "Requirements, the same for all twenty-three packages:")
rep(C, "not among the twenty-two above", "not among the twenty-three above")
rep(C, "ln -s ../F6A/conj6a F6X/conj6a\n", "ln -s ../F6A/conj6a F6X/conj6a\nln -s ../F6A/conj6a F6P/conj6a\nln -s ../F6R/conj6r F6P/conj6r\nln -s ../F6X/conj6x F6P/conj6x\n")
rep(C, "- `F6X/conj6x`: `conj6a` (the package `F6A/conj6a`); module by module with its `build.sh`.\n",
    "- `F6X/conj6x`: `conj6a` (the package `F6A/conj6a`); module by module with its `build.sh`.\n- `F6P/conj6p`: `conj6a`, `conj6r`, `conj6x` (whose own `../conj6a` resolve through the `F6R/` and `F6X/` links); module by module with its `build.sh`.\n")
PP = "PUBLIC/publish.py"
rep(PP, '"contrib-checks/pr46/", "contrib-checks/pr48/", "contrib-checks/pr50/"', '"contrib-checks/pr46/"')
rep(PP, '    ("F6R", "F6R"),', '    ("F6P", "F6P"),   # conj6p (conditional, C6R.3) with AUDIT.md and conj6p-audit/; without scratch/ and NOTES.md: EXCLUDE_PREFIXES\n    ("F6R", "F6R"),')
rep(PP, '                    "F6X/scratch-6x-snapshot/", "F6X/scratch-6x-logs/",',
    '                    "F6X/scratch-6x-snapshot/", "F6X/scratch-6x-logs/",\n                    "F6P/scratch/", "F6P/conj6p/NOTES.md",   # NOTES: placeholders and an internal plan')
rep(PP, '                         "F6R/lean/",', '                         "F6P/conj6p/F6P/", "F6P/conj6p/F6P.lean", "F6P/conj6p/Check.lean", "F6P/conj6p/lakefile.toml",\n'
    '                         "F6P/conj6p/lake-manifest.json", "F6P/conj6p/lean-toolchain", "F6P/conj6p-audit/Audit.lean",\n'
    '                         "F6R/lean/",')
rep(PP, '    (re.compile(r"`scratch-6k2/?`"), "another scratch directory"),\n',
    '    (re.compile(r"`scratch-6k2/?`"), "another scratch directory"),\n'
    '    (re.compile(r"\\n  - `F6K2` reports kernel-checked witnesses at 21, 22, 23 and 25 \\(PLAN state line 15:26 UTC\\), but it is \\*\\*not\\n    audited\\*\\*\\."), ""),\n'
    '    (re.compile(r"\\(F6W, F6W2, F6K, PR 11, F6K2\\)"), "(F6W, F6W2, F6K, PR 11)"),\n'
    '    (re.compile(r"- \\*\\*Two small points about `NOTES\\.md`\\.\\*\\* Its build table and git head are placeholders, as the director said; the\\n  prover\'s log fills them as above\\. Its plan for the unconditional assembly names `C6K2 \\(21–23\\)` as a source of\\n  witnesses, but that package is not audited\\."),\n'
    '     "- **About `NOTES.md`** (not published). Its build table and git head are placeholders, as the director said; the\\n  prover\'s log fills them as above."),\n')
rep(PP, '"C6W.6", "C6A.3", "C12.34",', '"C6W.6", "C6A.3", "C12.34", "C6R.3", "C12.35", "C12.36",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **2026-12-15 {ST} UTC: the pinned `conj6constructive` reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (C6R.3, conditional, audited).** |"
    if l.startswith("| XII-3 |"):
        lines[i] = l.replace("composite m without a large prime factor", "composite m without a large prime factor (except the rows 3^e, e ≥ 16, and 4·3^j, j ≥ 29, contributed: C12.35, C12.36)", 1)
        assert lines[i] != l
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.rindex("- **Then (recorder,", 0, t.index("## 2026-12-14, 05:45 UTC")); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {ST} UTC):** C6R.3 (`F6P/conj6p/`, audited 15:39): the pinned `conj6constructive` is equivalent in Lean to roots at the nineteen exponents k < 29, so it now waits only on roots at k = 21, 22, 23, 25, 26, 27 (the program for k < 36 is a table of stored roots; not proved). C12.35, C12.36 (Lumen, PRs 48, 50, each checked three times): no nice two-run number for b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29), the first rows without a large prime factor. Pull request 46 under check." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C6R.3, C12.35, C12.36 recorded** (recorder): FINDINGS, both READMEs (rows 6, 12; twenty-three packages; twenty-three contributed), OPEN (1(d), 1(f), 2(b), 2(c), 2(d), contributed list), DEAD-ENDS (one clarifying sentence on the cover check), CONTRIBUTING, publish.py (F6P without scratch/ and NOTES.md; pr48, pr50 published; AUDIT rewrite rules for unaudited-package mentions), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
