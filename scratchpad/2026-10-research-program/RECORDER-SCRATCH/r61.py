import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
ROW2 = ("the row b − 1 = 2^e is settled for every e: e ≤ 19 by the verification of every base ≤ 1,000,000; e = 20, 21, 22 by\n"
        "referee B's all-digit exhaustive computation of the end bound; e = 23 by the same program run by the coordinator on\n"
        "every digit (one program, one run; `contrib-checks/pr46/RUN-E23-ALL.md`: all 8,388,607 digits, every residue modulo 4,\n"
        "no long low or high end, the longest about m/16); 24 ≤ e ≤ 29 by the contribution's computation re-run here; e ≥ 30 by\n"
        "the contributed written proof.")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C6W8 = """## C6W.8 Conjecture 6, constructive form: a kernel-checked root at k = 26 (b = 67,108,864) against the pinned definitions, in Lean and audited; the pinned `conj6constructive` now follows (C6R.3) from a root at k = 27 alone; it is still not proved (2026-12-15, audit passed 18:49 UTC; ivory and eventeo; `F6K2/conj6k2-26/`)

- **Statements** (`F6K2/conj6k2-26/`, library `C6K2`, an extension of the audited `F6K2/conj6k2` by one exponent):
  `C6K2.witness_26 : ∃ n ∈ Niceness.I (2^26), 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) n` and `C6K2.root_spec_26`; a
  new glue lemma `C6K2.fin_of_parts` (the final check is done in three kernel declarations), proved for all inputs.
  Axioms `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`.
- **Root:** the contributed row of C6W.1 by its block formula; margin D − 3b/4 = +2,446,058 (the auditor's own exact
  count: D = 52,777,706).
- **Measured:** 10.8 minutes of kernel time, at most 8.6 GiB per step, 8.6 GB of build products. A resource setting of
  the kernel (`LEAN_NAT_MAX_SIZE`) must be raised for numbers of this size; the audit shows that without it the kernel
  refuses with an error; it never changes a truth value.
- **Audit** (`F6K2/conj6k2-26/AUDIT.md`, evidence `F6K2/conj6k2-26-audit/`; PASSED): an audit of the difference from
  `F6K2/conj6k2` (`DIFF-FROM-25.md`, verified file by file) plus a full rebuild of k = 21 and 26 from an empty build
  directory on a separate checkout (41 + 160 steps, 78 of them `leanchecker` replays, one module per process; every
  exit 0); the auditor's own exact computation of the root (bit length 348,966,088) and the kernel's bit length and
  residues agree. It proves one more existence statement, not `conj6constructive`.
- **Consequence:** with C6R.3 and C6W.7, the pinned `conj6constructive` now follows in Lean from a root at one
  exponent, k = 27; it is still not proved.
- **Trust:** Lean, audited once.

"""
rep(E, HDR, HDR + C6W8)
t = get(E); i = t.index("## C12.37 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + (f"\n- **Addendum** ({ST} UTC, 2026-12-15): the inference above about e = 23 (the digits with 4 | x by the contribution's §1) is\n"
  "  replaced by a computation. The coordinator ran referee B's program (`contrib-checks/pr46/B/ends3.c`, unchanged) on every\n"
  "  digit at e = 23 (`contrib-checks/pr46/RUN-E23-ALL.md`: all 8,388,607 digits, every residue modulo 4, no long low or high\n"
  "  end, the longest about m/16; one program, one run). So " + ROW2.replace("\n", "\n  ") + "\n\n") + t[j+1:]
t = get(E); i = t.index("## C6W.7 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + "\n- **Since** (2026-12-15): the root at k = 26 is kernel-checked (C6W.8); the statement now waits on k = 27 only.\n\n" + t[j+1:]
F = "DAN12/FOR-DAN.md"
rep(F, "code. With the conditional theorem below, the pinned `conj6constructive` now follows from roots at k = 26 and 27 alone;\nit is still not proved.\n",
    """code. With the conditional theorem below, the pinned `conj6constructive` then followed from roots at k = 26 and 27 alone.

**A kernel-checked root at k = 26 (in Lean, audited, 2026-12-15; `F6K2/conj6k2-26/`).** `C6K2.witness_26` and
`C6K2.root_spec_26` at b = 67,108,864, an extension of the package above by one exponent, with a new glue lemma
`C6K2.fin_of_parts` proved for all inputs. The root is the contributed row by its block formula; margin D − 3b/4 =
+2,446,058 (D = 52,777,706 by the auditor's own count). 10.8 minutes of kernel time, at most 8.6 GiB per step; a
resource setting of the kernel (`LEAN_NAT_MAX_SIZE`) must be raised for numbers of this size (without it the kernel
refuses with an error; it never changes a truth value). An independent audit (`F6K2/conj6k2-26/AUDIT.md`) checked the
difference file by file and rebuilt k = 21 and 26 from scratch. With it, the pinned `conj6constructive` follows from a
root at one exponent, k = 27; it is still not proved.
""")
rep(F, "since the same day also 21, 22, 23, 25 (above), so two are open in Lean: 26 and 27.",
    "since the same day also 21, 22, 23, 25 and 26 (above), so one is open in Lean: 27.")
rep(F, """  checked here), 21, 22, 23, 25 (`F6K2/`, 2026-12-15), so for every admissible k ≤ 25, and for every k ≥ 29 with 4 ∤ k
  (`F6A/` from 36, `F6X/` from 29, 2026-12-15); not in Lean: k = 26 (exact computation only) and k = 27 (the written
  theorem only). With `F6P.conj6constructive_of_small29` (conditional, audited) the pinned `conj6constructive` follows
  in Lean from roots at exactly these two exponents; it is not proved.""", """  checked here), 21, 22, 23, 25, 26 (`F6K2/`, 2026-12-15), so for every admissible k ≤ 26, and for every k ≥ 29 with
  4 ∤ k (`F6A/` from 36, `F6X/` from 29, 2026-12-15); not in Lean: k = 27 (the written theorem only). With
  `F6P.conj6constructive_of_small29` (conditional, audited) the pinned `conj6constructive` follows in Lean from a root at
  exactly this exponent; it is not proved.""")
t = get(F)
a = t.index("and false at e ≤ 8. Together with the published verification of every base ≤ 1,000,000 (which covers e ≤ 19)")
b = t.index("explicitly, so this last inference is ours and has not been read by a referee.") + len("explicitly, so this last inference is ours and has not been read by a referee.")
files[F] = t[:a] + "and false at e ≤ 8. " + ROW2[0].upper() + ROW2[1:] + " (An earlier version of this paragraph covered the digits with 4 | x at\ne = 23 by an inference from the contribution's §1; the run replaced it.)" + t[b:]
rep(F, "C6W.7, C12.37, C8.2,", "C6W.7, C12.37, C6W.8, C8.2,")
rep(F, "build notes for all twenty-four packages are in `CONTRIBUTING.md`.", "build notes for all twenty-five packages are in `CONTRIBUTING.md`.")
rep(F, "`F6K2/conj6k2/`,", "`F6K2/conj6k2/`, `F6K2/conj6k2-26/`,")
D = "DAN12/README.md"
rep(D, "so in Lean every admissible k ≤ 25, and the pinned statement now follows from roots at k = 26, 27 alone; still not proved**;",
    "so in Lean every admissible k ≤ 25, and the pinned statement then followed from roots at k = 26, 27 alone**; **C6W.8 (2026-12-15, Lean, audited): a kernel-checked root at k = 26 (`F6K2/conj6k2-26/`); so in Lean every admissible k ≤ 26, and the pinned statement now follows from a root at k = 27 alone; still not proved**;")
rep(D, "the row 2^e is settled except e = 23 (digits with 4 | x there by the proof's §1 only, our inference).**",
    f"the row 2^e was then settled except e = 23.** **Since {ST} UTC: e = 23 by an all-digit run of referee B's program by the coordinator (`contrib-checks/pr46/RUN-E23-ALL.md`; replaces the earlier inference), so the row 2^e is settled for every e.**")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C6W.8 recorded** (#6 kernel-checked root at k = 26, audited; `conj6constructive` waits on k = 27 only); C12.37 corrected: e = 23 of the row 2^e by an all-digit run, so the row is settled for every e.\n")
P = "PUBLIC/README.md"
rep(P, "kernel-checked roots at every admissible k ≤ 25 (at k = 9, 10 contributed Lean, checked here); the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3; and the pinned statement is reduced in Lean to the existence of roots at k = 26 and 27 (a conditional theorem; its program for k < 36 is a table of stored roots). **Open in Lean:** roots at k = 26, 27, so the pinned `conj6constructive` is not proved ",
    "kernel-checked roots at every admissible k ≤ 26 (at k = 9, 10 contributed Lean, checked here); the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3; and the pinned statement is reduced in Lean to the existence of a root at k = 27 (a conditional theorem; its program for k < 36 is a table of stored roots). **Open in Lean:** a root at k = 27, so the pinned `conj6constructive` is not proved ")
rep(P, "kernel-checked roots at every admissible k ≤ 25, the conditional reduction, audited;", "kernel-checked roots at every admissible k ≤ 26, the conditional reduction, audited;")
rep(P, "Three rows without a large prime factor: none for b − 1 = 2^e, e ≥ 24, 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (contributed).",
    "Three rows without a large prime factor: none for b − 1 = 2^e for every e (e ≥ 24 contributed, the rest by our computations), 3^e, e ≥ 16, and 4·3^j, j ≥ 29 (contributed).")
rep(P, "`F6K2/conj6k2` for k = 21, 22, 23, 25)", "`F6K2/conj6k2` for k = 21, 22, 23, 25, and its extension `F6K2/conj6k2-26` for k = 26)")
rep(P, "the pinned statement reduced to roots below 29, now at k = 26, 27 (`F6P/conj6p`", "the pinned statement reduced to roots below 29, now at k = 27 alone (`F6P/conj6p`")
rep(P, "- **Lean:** twenty-four packages (", "- **Lean:** twenty-five packages (")
rep(P, "`F6K2/conj6k2`, `F12/conj12p`", "`F6K2/conj6k2`, `F6K2/conj6k2-26` (an extension of `F6K2/conj6k2`), `F12/conj12p`")
rep(P, "(`F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`, `F6K2/conj6k2`: their `build.sh`)", "(`F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`, `F6K2/conj6k2`, `F6K2/conj6k2-26`: their `build.sh`)")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 6, constructive form in Lean: k = 26 and 27: in progress here.** The program part is done
  conditionally (`F6P/conj6p/`, audited) and roots at every other admissible k ≤ 25 are kernel-checked (`F6K2/` for
  21, 22, 23, 25), so the pinned statement follows from roots at k = 26 and 27. Ask before working on it.""",
"""- **(d) Conjecture 6, constructive form in Lean: k = 27: in progress here.** The program part is done conditionally
  (`F6P/conj6p/`, audited) and roots at every other admissible k ≤ 26 are kernel-checked (`F6K2/` for 21, 22, 23, 25
  and 26), so the pinned statement follows from a root at k = 27. Ask before working on it.""")
rep(O, """  for every admissible k ≥ 29 (`F6X/conj6x/`) and kernel-checked roots at every admissible k ≤ 25 (`F6W/`, `F6W2/`,
  `F6K/`, `F6K2/`, `contrib-checks/pr11/`) are done. Open in Lean: roots at k = 26, 27 (in progress here,
  section 1(d)); with them""", """  for every admissible k ≥ 29 (`F6X/conj6x/`) and kernel-checked roots at every admissible k ≤ 26 (`F6W/`, `F6W2/`,
  `F6K/`, `F6K2/`, `contrib-checks/pr11/`) are done. Open in Lean: a root at k = 27 (in progress here,
  section 1(d)); with it""")
rep(O, """  j ≥ 29 (C12.36, `contrib/lumen/mixed-ends/`). For 2^e our own runs and the verification to 10⁶ cover every e ≤ 22, and
  e = 23 is covered by the referees' runs on the digits with 4 ∤ x together with the contribution's §1 for 4 | x (an
  inference of ours, not stated by a referee at e = 23; `EXPERIMENTS.md` C12.37). Open:""", """  j ≥ 29 (C12.36, `contrib/lumen/mixed-ends/`). The row 2^e is closed for every e: e ≤ 19 by the verification to 10⁶,
  20 ≤ e ≤ 23 by all-digit exhaustive runs of the end bound (e = 20–22 referee B; e = 23 the same program run by the
  coordinator, `contrib-checks/pr46/RUN-E23-ALL.md`), e ≥ 24 by the contribution. Open:""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all twenty-four packages:", "Requirements, the same for all twenty-five packages:")
rep(C, "not among the twenty-four above", "not among the twenty-five above")
rep(C, "- `F6K2/conj6k2` (no local path;", "- `F6K2/conj6k2-26` (no local path; the extension of `F6K2/conj6k2` by k = 26, built like it; at k = 26 it needs\n  about 8.6 GiB per step, leaves 8.6 GB of build products, and needs `LEAN_NAT_MAX_SIZE` raised, as in its `build.sh`\n  and `AUDIT.md`);\n- `F6K2/conj6k2` (no local path;")
PP = "PUBLIC/publish.py"
rep(PP, '    ("F6K", "F6K"),\n    ("F6K2", "F6K2"),   # conj6k2 (k = 21, 22, 23, 25; C6W.7) with AUDIT.md and conj6k2-audit/; without conj6k2-26/ (in progress): EXCLUDE_PREFIXES   # conj6k (k = 17, 18, 19; C6W.6) with AUDIT.md and audit/',
    '    ("F6K", "F6K"),   # conj6k (k = 17, 18, 19; C6W.6) with AUDIT.md and audit/\n    ("F6K2", "F6K2"),   # conj6k2 (k = 21, 22, 23, 25; C6W.7) and conj6k2-26 (k = 26; C6W.8), each with AUDIT.md and its audit evidence; without conj6k2-27/ (in progress): EXCLUDE_PREFIXES')
rep(PP, '"F6K2/conj6k2-26/",', '"F6K2/conj6k2-27/",')
rep(PP, '                         "F6K2/conj6k2-audit/EvalTests.lean",\n',
    '                         "F6K2/conj6k2-audit/EvalTests.lean",\n'
    '                         "F6K2/conj6k2-26/C6K2/", "F6K2/conj6k2-26/Check.lean", "F6K2/conj6k2-26/Check26.lean",\n'
    '                         "F6K2/conj6k2-26/lakefile.toml", "F6K2/conj6k2-26/lake-manifest.json", "F6K2/conj6k2-26/lean-toolchain",\n'
    '                         "F6K2/conj6k2-26-audit/Audit26.lean", "F6K2/conj6k2-26-audit/EvalTests21.lean",\n'
    '                         "F6K2/conj6k2-26-audit/EvalTests26.lean",\n')
rep(PP, '"C6W.7", "C12.37",', '"C6W.7", "C12.37", "C6W.8",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **2026-12-15 {ST} UTC: kernel-checked root at k = 26 (C6W.8, audited): `conj6constructive` now waits on a root at k = 27 only. Row 2^e of #12 settled for every e (C12.37 with the coordinator's all-digit run at e = 23).** |"
    if l.startswith("| XII-3 |"):
        lines[i] = l.replace("(except the rows 2^e, e ≥ 24,", "(except the rows 2^e, every e,")
        assert lines[i] != l
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.rindex("- **Then (recorder,", 0, t.index("## 2026-12-14, 05:45 UTC")); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {ST} UTC):** C6W.8 (`F6K2/conj6k2-26/`, audited 18:49): a kernel-checked root at k = 26, so with C6R.3 the pinned `conj6constructive` waits on a root at k = 27 only (not proved). C12.37 corrected: the coordinator's all-digit run of referee B's program at e = 23 replaces the earlier inference, so the row b − 1 = 2^e is settled for every e." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C6W.8 recorded, C12.37 corrected** (recorder): FINDINGS, both READMEs (row 6; row 12 row 2^e every e; twenty-five packages), OPEN (1(d) k = 27; 2(b); 2(c) row 2^e closed), CONTRIBUTING, publish.py (conj6k2-26 published, conj6k2-27 excluded), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
