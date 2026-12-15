import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
DYADIC = ("Together with the published verification of every base ≤ 1,000,000 (which covers e ≤ 19), the referees' exhaustive\n"
  "  runs on every digit at 20 ≤ e ≤ 22 (referee B) and the contribution for e ≥ 24, the row b − 1 = 2^e is settled for every\n"
  "  e except e = 23 (b = 8,388,609, inside the exact run in progress), where the end bound is checked by computation only\n"
  "  for the digits with 4 ∤ x. For the digits with 4 | x the contribution's §1 gives a short end by a step that does not\n"
  "  depend on e beyond the window lemma (the square period m/16 is shorter than the window; confirmed in `CHECK-A.md` §1,\n"
  "  `CHECK-B.md` §3 and `CHECK-C.md` (Lemma 2); the computed part at 24 ≤ e ≤ 29 relies on the same step), and\n"
  "  m/16 < ⌈m/10⌉ − 4 holds at e = 23; read with that step, e = 23 is settled too. No report states it at e = 23\n"
  "  explicitly, so this last inference is ours and has not been read by a referee.")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C6W7 = """## C6W.7 Conjecture 6, constructive form: kernel-checked roots at k = 21, 22, 23, 25 against the pinned definitions, in Lean and audited; the pinned `conj6constructive` now follows (C6R.3) from roots at k = 26 and 27 alone; it is still not proved (2026-12-15, audit passed 16:46 UTC; ivory and eventeo; `F6K2/`)

- **Statements** (`F6K2/conj6k2/`, library `C6K2`): `C6K2.witness_21`, `witness_22`, `witness_23`, `witness_25 : ∃ n ∈
  Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`, and the explicit-root forms `C6K2.root_spec_<k>`;
  the soundness lemmas `C6K2.chain_sound`, `chain_sound'` are proved for all inputs. Axioms `propext`,
  `Classical.choice`, `Quot.sound` only; no `sorry`.
- **Roots:** the contributed rows of C6W.1 by their block formula (no root literal in the package); margins
  D − 3b/4 = +49,684, +140,182, +365,520, +1,965,500.
- **Method** (differs from C6W.6's): a permutation network of conditional swaps driven by untrusted masks (2k − 1
  stages), with literal checkpoints between declarations so that the kernel frees memory. At k = 25 (b = 33,554,432):
  4.4 minutes of kernel time, at most 6.2 GiB, 2.7 GB of build products. Certificates and checkpoints are regenerated
  by the build, not stored, and need not be trusted: the soundness lemmas make every accepted certificate correct
  (the audit, `AUDIT.md`, "Certificates regenerated deterministically").
- **Audit** (`F6K2/conj6k2/AUDIT.md`, evidence `F6K2/conj6k2-audit/`; PASSED): rebuilt from an empty build directory on
  a separate checkout with the package's own `build.sh` (95 + 103 steps, every exit 0); `leanchecker` passes on each of
  the 95 modules, one per process; the auditor's own exact computation rebuilds each root from the contributed row
  and gives membership in I_b and the four margins; the Lean roots equal those integers. It proves four existence
  statements, not `conj6constructive`, and nothing at k = 26.
- **Consequence:** with C6R.3, the pinned `conj6constructive` now follows in Lean from roots at two exponents,
  k = 26 and k = 27; it is still not proved.
- **Trust:** Lean, audited once.

"""
C1237 = f"""## C12.37 Conjecture 12, b − 1 = 2^e: every end below (b − 1)/10 for every e ≥ 24, so no nice two-run number (e ≥ 30 written, 24 ≤ e ≤ 29 by exhaustive computation re-run here): a contributed proof (Lumen, pull request 46), checked three times here (2026-12-15; `contrib/lumen/smooth-ends/`, `contrib-checks/pr46/`)

- **Theorem** (the referees' statement): for b = 2^e + 1 with e ≥ 24, every digit 1 ≤ x ≤ m − 1 (m = 2^e) has both ends
  below ⌈m/10⌉, so base b has no nice two-run number. e ≥ 30 by the written proof; 24 ≤ e ≤ 29 by an exhaustive check of
  the digits with 4 ∤ x (the digits with 4 | x are short by §1), re-run here in full with our own program
  (`contrib-checks/pr46/RUNS-E26-E29.md`; referee A's report for e = 24, 25). It does not use the exact run.
- **Binding inequality:** (9² + 11²)·85³ = 124,053,250 < 2^27 (ratio 1.08 at e = 30); three conditions fail at e = 29.
- **Lean:** the contributed `Dyadic.lean` compiled here (`contrib-checks/pr46/LEAN-COMPILE.md`): two auxiliary lemmas,
  not the theorem.
- **New in kind:** with C12.35 and C12.36, a third row of bases whose b − 1 has no large prime factor (C12.14 concerned
  the per-base cover check, not these arguments).
- **Readings:** referees A, B and C: PROVED AS STATED for the written part, no gap.
- **Our own computations, separate from the contribution's claim:** the referees' exhaustive runs found the end bound
  true for every digit at 9 ≤ e ≤ 22 (referee B: all digits; the third reader: all digits to e = 21) and for the digits
  with 4 ∤ x at e = 23 (referee A, the third reader), and false at e ≤ 8 (long ends exist at e = 7 and 8; referees A, B,
  C). {DYADIC}
- **Trust:** a written proof by an outside contributor, read three times independently here, no gap, with an
  exhaustive computation for 24 ≤ e ≤ 29 re-run here in full; the contributed scripts were not run; not formalised (the
  contributed Lean file proves auxiliary lemmas only); no human has read it. It rests on our earlier written results
  it cites (XII5 Lemmas, XII2 §0). Contributed by Lumen.

"""
rep(E, HDR, HDR + C6W7 + C1237)
t = get(E); i = t.index("## C6R.3 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + "\n- **Since** (2026-12-15): roots at k = 21, 22, 23, 25 are kernel-checked (C6W.7); the statement now waits on k = 26, 27\n  only.\n\n" + t[j+1:]
F = "DAN12/FOR-DAN.md"
rep(F, "exponents had roots by exact computation only; with them the witness statement is in Lean for every admissible k ≤ 19.\n",
    """exponents had roots by exact computation only; with them the witness statement is in Lean for every admissible k ≤ 19.

**Kernel-checked roots at k = 21, 22, 23, 25 (in Lean, audited, 2026-12-15; `F6K2/conj6k2/`).** `C6K2.witness_21`,
`witness_22`, `witness_23`, `witness_25` and the explicit-root forms `C6K2.root_spec_<k>`, with soundness lemmas proved
for all inputs. The roots are the contributed rows by their block formula (no root literal); margins D − 3b/4 = +49,684,
+140,182, +365,520, +1,965,500. A different method: a permutation network of conditional swaps driven by untrusted
masks, with literal checkpoints so that the kernel frees memory (at k = 25, b = 33,554,432: 4.4 minutes of kernel time,
at most 6.2 GiB); the certificates are regenerated by the build and need not be trusted. An independent audit
(`F6K2/conj6k2/AUDIT.md`) rebuilt it, replayed all 95 modules with `leanchecker` and rebuilt the four roots by its own
code. With the conditional theorem below, the pinned `conj6constructive` now follows from roots at k = 26 and 27 alone;
it is still not proved.
""")
rep(F, "kernel-checked roots (every admissible k ≤ 19); six are open in Lean: 21, 22, 23, 25, 26, 27.",
    "kernel-checked roots (every admissible k ≤ 19); since the same day also 21, 22, 23, 25 (above), so two are open in Lean: 26 and 27.")
rep(F, """  checked here), so for every admissible k ≤ 19, and for every k ≥ 29 with 4 ∤ k (`F6A/` from 36, `F6X/` from 29,
  2026-12-15); not in Lean: k = 21, 22, 23, 25, 26 (exact computation only) and k = 27 (the written theorem only). With
  `F6P.conj6constructive_of_small29` (conditional, audited) the pinned `conj6constructive` follows in Lean from roots at
  exactly these six exponents; it is not proved.""", """  checked here), 21, 22, 23, 25 (`F6K2/`, 2026-12-15), so for every admissible k ≤ 25, and for every k ≥ 29 with 4 ∤ k
  (`F6A/` from 36, `F6X/` from 29, 2026-12-15); not in Lean: k = 26 (exact computation only) and k = 27 (the written
  theorem only). With `F6P.conj6constructive_of_small29` (conditional, audited) the pinned `conj6constructive` follows
  in Lean from roots at exactly these two exponents; it is not proved.""")
rep(F, "except the rows b − 1 = 3^e (e ≥ 16) and 4·3^j (j ≥ 29), contributed (below)",
    "except the rows b − 1 = 2^e (e ≥ 24), 3^e (e ≥ 16) and 4·3^j (j ≥ 29), contributed (below)")
t = get(F); i = t.index("**Two rows of bases without a large prime factor"); j = t.index("\n\n", i)
files[F] = t[:j] + """

**A third row: b − 1 = 2^e (contributed by Lumen, pull request 46; read three times independently here, no gap;
2026-12-15; `contrib/lumen/smooth-ends/`).** For e ≥ 24 every end of every digit is below (b − 1)/10, so no nice
two-run number: e ≥ 30 by the written proof, 24 ≤ e ≤ 29 by an exhaustive computation re-run here in full with our own
program (the digits with 4 | x are short by the proof's §1). **Our own computations, separate from that claim:** the
referees' exhaustive runs found the end bound true for every digit at 9 ≤ e ≤ 22, for the digits with 4 ∤ x at e = 23,
and false at e ≤ 8. """ + DYADIC.replace("\n  ", "\n") + t[j:]
rep(F, "C12.34, C6R.3, C12.35, C12.36, C8.2,", "C12.34, C6R.3, C12.35, C12.36, C6W.7, C12.37, C8.2,")
rep(F, "build notes for all twenty-three packages are in `CONTRIBUTING.md`.", "build notes for all twenty-four packages are in `CONTRIBUTING.md`.")
rep(F, "`F6W/conj6w/`, `F6K/conj6k/`,", "`F6W/conj6w/`, `F6K/conj6k/`, `F6K2/conj6k2/`,")
D = "DAN12/README.md"
rep(D, "the pinned statement reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (program for k < 36 a table of stored roots; NOT a proof of `conj6constructive`)**;",
    "the pinned statement reduced in Lean to roots at k = 21, 22, 23, 25, 26, 27 (program for k < 36 a table of stored roots; NOT a proof of `conj6constructive`)**; **C6W.7 (2026-12-15, Lean, audited): kernel-checked roots at k = 21, 22, 23, 25 (`F6K2/conj6k2/`); so in Lean every admissible k ≤ 25, and the pinned statement now follows from roots at k = 26, 27 alone; still not proved**;")
rep(D, "and for 4·3^j, j ≥ 29: the first rows without a large prime factor.**",
    "and for 4·3^j, j ≥ 29: the first rows without a large prime factor.** **C12.37 (2026-12-15, contributed by Lumen, checked three times): every end below (b − 1)/10 for b − 1 = 2^e, e ≥ 24 (24–29 by computation re-run here); with the referees' runs (end bound for every digit at 9 ≤ e ≤ 22, for 4 ∤ x at e = 23) and the verification to 10⁶, the row 2^e is settled except e = 23 (digits with 4 | x there by the proof's §1 only, our inference).**")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C6W.7, C12.37 recorded**: #6 kernel-checked roots at k = 21, 22, 23, 25 (audited), so `conj6constructive` waits on k = 26, 27 only; #12 for b − 1 = 2^e, e ≥ 24 (Lumen, PR 46, checked three times).\n")
P = "PUBLIC/README.md"
rep(P, "kernel-checked roots at every admissible k ≤ 19 (at k = 9, 10 contributed Lean, checked here); the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3; and the pinned statement is reduced in Lean to the existence of roots at k = 21, 22, 23, 25, 26, 27 (a conditional theorem; its program for k < 36 is a table of stored roots). **Open in Lean:** roots at k = 21, 22, 23, 25, 26, 27, so the pinned `conj6constructive` is not proved ",
    "kernel-checked roots at every admissible k ≤ 25 (at k = 9, 10 contributed Lean, checked here); the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3; and the pinned statement is reduced in Lean to the existence of roots at k = 26 and 27 (a conditional theorem; its program for k < 36 is a table of stored roots). **Open in Lean:** roots at k = 26, 27, so the pinned `conj6constructive` is not proved ")
rep(P, "kernel-checked roots at every admissible k ≤ 19, the conditional reduction, audited;", "kernel-checked roots at every admissible k ≤ 25, the conditional reduction, audited;")
rep(P, "[`F6K/`](F6K/), [`contrib/lumen/c6-witnesses/`]", "[`F6K/`](F6K/), [`F6K2/`](F6K2/), [`contrib/lumen/c6-witnesses/`]")
rep(P, "Two rows without a large prime factor: none for b − 1 = 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (contributed).",
    "Three rows without a large prime factor: none for b − 1 = 2^e, e ≥ 24, 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (contributed).")
rep(P, "10^72,000 and the rows 3^e, 4·3^j checked three times", "10^72,000 and the rows 2^e, 3^e, 4·3^j checked three times")
rep(P, "[`contrib/lumen/mixed-ends/`](contrib/lumen/mixed-ends/) |", "[`contrib/lumen/mixed-ends/`](contrib/lumen/mixed-ends/), [`contrib/lumen/smooth-ends/`](contrib/lumen/smooth-ends/) |")
rep(P, "(`contrib/lumen/ternary-ends/`, `contrib/lumen/mixed-ends/`, each checked three times here). All twenty-three contributed by Lumen.",
    "(`contrib/lumen/ternary-ends/`, `contrib/lumen/mixed-ends/`, each checked three times here); conjecture 12 for b − 1 = 2^e, e ≥ 24 (`contrib/lumen/smooth-ends/`, checked three times here). All twenty-four contributed by Lumen.")
rep(P, "`conj6k` for k = 17, 18, 19)", "`conj6k` for k = 17, 18, 19; `F6K2/conj6k2` for k = 21, 22, 23, 25)")
rep(P, "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6R/`, `F6P/` |", "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6K2/`, `F6R/`, `F6P/` |")
rep(P, "the pinned statement reduced to roots below 29 (`F6P/conj6p`, conditional, with `AUDIT.md`)", "the pinned statement reduced to roots below 29, now at k = 26, 27 (`F6P/conj6p`, conditional, with `AUDIT.md`)")
rep(P, "- **Lean:** twenty-three packages (", "- **Lean:** twenty-four packages (")
rep(P, "`F6K/conj6k`,", "`F6K/conj6k`, `F6K2/conj6k2`,")
rep(P, "(`F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`: their `build.sh`)", "(`F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`, `F6K2/conj6k2`: their `build.sh`)")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 6, constructive form in Lean: k = 21 to 27: in progress here.** The program part is done
  conditionally (`F6P/conj6p/`, audited: the pinned statement follows from roots at k = 21, 22, 23, 25, 26, 27). Ask
  before working on it.""", """- **(d) Conjecture 6, constructive form in Lean: k = 26 and 27: in progress here.** The program part is done
  conditionally (`F6P/conj6p/`, audited) and roots at every other admissible k ≤ 25 are kernel-checked (`F6K2/` for
  21, 22, 23, 25), so the pinned statement follows from roots at k = 26 and 27. Ask before working on it.""")
rep(O, """- **(f) Conjecture 12, the row b − 1 = 2^e: pull request 46 (the contributor Lumen) is merged and under check here.**
  (Pull requests 48 and 50, the rows 3^e and 4·3^j, are checked and recorded: C12.35, C12.36. Issues 39, 41, 43, 45,
  47 and 49 were delivered and are closed.)""", """- **(f) Nothing is under check here now.** Pull requests 46, 48 and 50 (the rows 2^e, 3^e and 4·3^j) are checked and
  recorded: C12.37, C12.35, C12.36. Issues 39, 41, 43, 45, 47 and 49 were delivered and are closed.""")
rep(O, """  for every admissible k ≥ 29 (`F6X/conj6x/`) and kernel-checked roots at every admissible k ≤ 19 (`F6W/`, `F6W2/`,
  `F6K/`, `contrib-checks/pr11/`) are done. Open in Lean: roots at k = 21, 22, 23, 25, 26, 27 (in progress here,
  section 1(d)); with them""", """  for every admissible k ≥ 29 (`F6X/conj6x/`) and kernel-checked roots at every admissible k ≤ 25 (`F6W/`, `F6W2/`,
  `F6K/`, `F6K2/`, `contrib-checks/pr11/`) are done. Open in Lean: roots at k = 26, 27 (in progress here,
  section 1(d)); with them""")
rep(O, """  `EXPERIMENTS.md` C12.14). Settled for two rows (contributed, checked three times): b − 1 = 3^e for every e ≥ 16
  (C12.35, `contrib/lumen/ternary-ends/`) and 4·3^j for every j ≥ 29 (C12.36, `contrib/lumen/mixed-ends/`). Open: 3^e for
  e ≤ 15 and 4·3^j for j ≤ 13 (inside the exact run to 16,000,000), 4·3^j for 14 ≤ j ≤ 28 (claimed, section 1(e)), the
  row 2^e (under check, section 1(f)) and the other mixed rows 2^i·3^j.""", """  `EXPERIMENTS.md` C12.14). Settled for three rows (contributed, checked three times): b − 1 = 2^e for every e ≥ 24
  (C12.37, `contrib/lumen/smooth-ends/`), 3^e for every e ≥ 16 (C12.35, `contrib/lumen/ternary-ends/`) and 4·3^j for every
  j ≥ 29 (C12.36, `contrib/lumen/mixed-ends/`). For 2^e our own runs and the verification to 10⁶ cover every e ≤ 22, and
  e = 23 is covered by the referees' runs on the digits with 4 ∤ x together with the contribution's §1 for 4 | x (an
  inference of ours, not stated by a referee at e = 23; `EXPERIMENTS.md` C12.37). Open: 3^e for e ≤ 15 and 4·3^j for
  j ≤ 13 (inside the exact run to 16,000,000), 4·3^j for 14 ≤ j ≤ 28 (claimed, section 1(e)), and the other mixed rows
  2^i·3^j.""")
rep(O, "For b − 1 without a large prime factor: two rows are settled by\n  contributed proofs (item (c)); smooth bases in general remain open;",
    "For b − 1 without a large prime factor: three rows are settled by\n  contributed proofs (item (c)); smooth bases in general remain open;")
rep(O, """  no nice two-run number for every j ≥ 29 (`contrib/lumen/mixed-ends/`; C12.36).
""", """  no nice two-run number for every j ≥ 29 (`contrib/lumen/mixed-ends/`; C12.36).
- **Conjecture 12, b − 1 = 2^e** (contributed by Lumen, pull request 46, checked three times here: `contrib-checks/pr46/`,
  with the computation for 24 ≤ e ≤ 29 re-run here): every end below (b − 1)/10, so no nice two-run number, for every
  e ≥ 24 (`contrib/lumen/smooth-ends/`; C12.37).
""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "since 2026-12-15 two rows of such bases (b − 1 = 3^e, e ≥ 16; 4·3^j, j ≥ 29) are settled by other, contributed\narguments (C12.35, C12.36).",
    "since 2026-12-15 three rows of such bases (b − 1 = 2^e, e ≥ 24; 3^e, e ≥ 16; 4·3^j, j ≥ 29) are settled by other,\ncontributed arguments (C12.37, C12.35, C12.36).")
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all twenty-three packages:", "Requirements, the same for all twenty-four packages:")
rep(C, "not among the twenty-three above", "not among the twenty-four above")
rep(C, "- `F6K/conj6k` (no local path;", "- `F6K2/conj6k2` (no local path; built with its `build.sh`, which regenerates the certificates; at k = 25 it needs\n  about 6.2 GiB and leaves 2.7 GB of build products);\n- `F6K/conj6k` (no local path;")
PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/ASSIGNMENTS-2026-12-15.md", "contrib-checks/ASSIGNMENTS-2026-12-15b.md", "contrib-checks/ASSIGNMENTS-2026-12-15c.md",\n                    "contrib-checks/pr46/")',
    '                    )')
rep(PP, '    ("F6K", "F6K"),', '    ("F6K", "F6K"),\n    ("F6K2", "F6K2"),   # conj6k2 (k = 21, 22, 23, 25; C6W.7) with AUDIT.md and conj6k2-audit/; without conj6k2-26/ (in progress): EXCLUDE_PREFIXES')
rep(PP, '                    "F6P/scratch/", "F6P/conj6p/NOTES.md",', '                    "F6P/scratch/", "F6P/conj6p/NOTES.md", "F6K2/conj6k2-26/",')
rep(PP, '                         "F6R/lean/",', '                         "F6K2/conj6k2/C6K2/", "F6K2/conj6k2/Check.lean", "F6K2/conj6k2/lakefile.toml",\n'
    '                         "F6K2/conj6k2/lake-manifest.json", "F6K2/conj6k2/lean-toolchain", "F6K2/conj6k2-audit/Audit.lean",\n'
    '                         "F6K2/conj6k2-audit/EvalTests.lean",\n'
    '                         "F6R/lean/",')
t = get(PP); ls = t.split("\n"); keep = []; dropped = 0
for l in ls:
    if l.startswith('    (re.compile(r"\\n  - `F6K2` reports') or l.startswith('    (re.compile(r"\\(F6W, F6W2, F6K, PR 11, F6K2') or l.startswith('    (re.compile(r"- \\*\\*Two small points') or l.startswith('     "- **About `NOTES.md`**'):
        dropped += 1; continue
    keep.append(l)
assert dropped == 4, dropped
files[PP] = "\n".join(keep)
rep(PP, '"C6R.3", "C12.35", "C12.36",', '"C6R.3", "C12.35", "C12.36", "C6W.7", "C12.37",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **2026-12-15 {ST} UTC: kernel-checked roots at k = 21, 22, 23, 25 (C6W.7, audited): `conj6constructive` now waits on roots at k = 26, 27 only.** |"
    if l.startswith("| XII-3 |"):
        lines[i] = l.replace("(except the rows 3^e, e ≥ 16, and 4·3^j, j ≥ 29, contributed: C12.35, C12.36)", "(except the rows 2^e, e ≥ 24, 3^e, e ≥ 16, and 4·3^j, j ≥ 29, contributed: C12.37, C12.35, C12.36)")
        assert lines[i] != l
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.rindex("- **Then (recorder,", 0, t.index("## 2026-12-14, 05:45 UTC")); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {ST} UTC):** C6W.7 (`F6K2/conj6k2/`, audited 16:46): kernel-checked roots at k = 21, 22, 23, 25, so with C6R.3 the pinned `conj6constructive` waits on roots at k = 26 and 27 only (not proved). C12.37 (Lumen, PR 46, checked three times): b − 1 = 2^e for e ≥ 24; with the referees' own runs and the verification to 10⁶ the dyadic row is settled except e = 23, which we read as covered by the contribution's §1 for 4 | x (our inference, not a referee's). Nothing under check now." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C6W.7, C12.37 recorded** (recorder): FINDINGS, both READMEs (rows 6, 12; twenty-four packages; twenty-four contributed), OPEN (1(d) k = 26, 27; 1(f) nothing under check; 2(b), 2(c), 2(d), contributed list), DEAD-ENDS sentence, CONTRIBUTING, publish.py (F6K2 without conj6k2-26/; pr46 and the three assignment files published; the round-59 F6K2 rules removed), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
