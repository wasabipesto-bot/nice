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
C58 = """## C5.8 Conjecture 5 in Lean for every base b ≥ 20, audited: `F5C.conj5_holds : Niceness.conj5` with b₀ = 20 and `F5C.theoremA_20`; it formalises the contributed C5.5 (2026-12-15 12:01–12:40 UTC; eventeo and ivory; `F5C/conj5c/`)

- **Statements** (`F5C/conj5c/F5C/Final.lean`): `F5C.theoremA_20 : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
  Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n`; `F5C.conj5_holds : Niceness.conj5 := ⟨20, F5C.theoremA_20⟩`;
  `F5C.theoremC_20` (b ≥ 20, k ≥ `Conj5.KK b`, feasible ⇒ a k-nice n). The pinned statement and definitions are imported
  unchanged (rev `7eb2feab`). Axioms `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`. K is not evaluated.
- **In ordinary mathematics** (the audit's wording): for every integer base b ≥ 20 there is K such that for every
  k ≥ K, if some n has ℓ_b(n²) + ℓ_b(n³) = kb and n² + n³ ≡ k·b(b−1)/2 (mod b − 1), then some n has every digit
  0, …, b−1 exactly k times among the base-b digits of n² followed by those of n³.
- **What it formalises:** the contributed written proof C5.5 (Lumen, pull request 18: changed target state marginals,
  no interior condition), as a change to the audited construction (C5.4, C5.6): only `Astar` is redefined (with a
  helper `Ystar`); eight modules are copies of the earlier package differing only in their import line; the
  contributed file `Interior.lean` is included byte-identical (credited to Lumen); new modules `IC20`, `Classes20`,
  `Final`. About 530 new or changed lines; one proving leg, 12:01–12:20 UTC (`F5C/conj5c/NOTES.md`).
- **Audit** (`F5C/conj5c/AUDIT.md`, PASSED, 12:20–12:40 UTC): rebuilt on a separate checkout, every exit 0, no log
  mentions `sorry`; dependencies byte-identical to their audited mirrors and not rebuilt; `theoremA_20` is the target
  statement token for token and equivalent to the written theorem (the positive-n form compiled); it implies the
  b ≥ 216 statement of C5.6 (compiled); not vacuous: every k is feasible in base 20, so the theorem gives k-nice numbers
  in base 20 for unboundedly many k (compiled); the eight copied modules differ only in the import line;
  `Interior.lean` is sha256-identical to the contributed file. The auditor's own exact check of the new interior
  condition for 20 ≤ b ≤ 300: it holds at every base, smallest ratio 1.1107 at b = 22 (the old design fails at exactly
  the 19 bases named in pull request 18). **Not checked:** the proofs of the forked lemmas (kernel only); `Conj5.KK b`
  (not evaluated); the dependencies were not re-audited (byte identity only).
- **What follows:** conjecture 5 is in Lean for every b ≥ 20 (first from 4096, C5.4; then 216, C5.6). **The bases
  2 ≤ b < 20 are covered only by the contributed written proof C5.7 (checked three times), not in Lean**; that proof is
  a different construction, so its formalisation is a separate, larger job.
- **Trust:** Lean, audited once; no human has read it.

"""
rep(E, HDR, HDR + C58)
F = "DAN12/FOR-DAN.md"
rep(F, "b₀ = 4096, audited (`F5/conj5/`; since 2026-12-15 with b₀ = 216, audited, `F5B/conj5b/`)",
    "b₀ = 4096, audited (`F5/conj5/`; since 2026-12-15 with b₀ = 216 and then b₀ = 20, audited, `F5B/conj5b/`, `F5C/conj5c/`)")
rep(F, "and since 2026-12-15 `F5B.conj5_holds` for every b ≥ 216 (audited);",
    "and since 2026-12-15 `F5B.conj5_holds` for every b ≥ 216 and `F5C.conj5_holds` for every b ≥ 20 (audited);")
rep(F, "**In Lean from 216 (`F5B/conj5b/`, 2026-12-15; proved in Lean and audited).**",
    """**In Lean from 20 (`F5C/conj5c/`, 2026-12-15; proved in Lean and audited).** `F5C.conj5_holds : Niceness.conj5` with
b₀ = 20, and `F5C.theoremA_20`: for every b ≥ 20 there is K such that every k ≥ K with `Niceness.KFeasible b k` has an
n with `Niceness.KNice b k n`; the pinned definitions imported unchanged, the three standard axioms, no `sorry`. It
formalises the contributed change of the target state marginals (below, Lumen, pull request 18) as a change to the
audited construction: only `Astar` is redefined, eight modules are copies differing only in their import line, and
the contributed `Interior.lean` is included byte-identical (credited to Lumen); about 530 new or changed lines. An
independent audit (`F5C/conj5c/AUDIT.md`) rebuilt it on a separate checkout, found the statement token for token
the target, compiled that it implies the b ≥ 216 statement and that it is not vacuous (every k is feasible in base
20), and checked the new interior condition exactly for 20 ≤ b ≤ 300 (smallest ratio 1.1107, at b = 22). K is not
evaluated. **Not in Lean: 2 ≤ b < 20**, covered only by the contributed written proof for every b ≥ 2 (checked three
times); that proof is a different construction, so its formalisation is a separate, larger job. No human has read it.

**In Lean from 216 (`F5B/conj5b/`, 2026-12-15; proved in Lean and audited).**""")
rep(F, "Below 216 only the written proofs stand (from 20, the contributed one).",
    "Below 216 only the written proofs stood then (from 20, the contributed one); from 20 it is now in Lean (above).")
rep(F, "and with b₀ = 216\n  since 2026-12-15 (`F5B.conj5_holds`, audited);",
    "and with b₀ = 216\n  since 2026-12-15 (`F5B.conj5_holds`, audited), then with b₀ = 20 (`F5C.conj5_holds`, audited; b < 20 in writing only);")
rep(F, "packages); `F5/conj5/` proves `Niceness.conj5` (it needs",
    "packages); `F5/conj5/` proves `Niceness.conj5` (`F5B/conj5b/` from 216 and `F5C/conj5c/` from 20 beside it; it needs")
rep(F, "build notes for all nineteen packages are in `CONTRIBUTING.md`.", "build notes for all twenty packages are in `CONTRIBUTING.md`.")
rep(F, "C12.32, C12.33, C8.2,", "C12.32, C12.33, C5.8, C8.2,")
D = "DAN12/README.md"
rep(D, "**C5.6 (2026-12-15): in Lean with b₀ = 216 (`F5B.conj5_holds`, audited)**;",
    "**C5.6 (2026-12-15): in Lean with b₀ = 216 (`F5B.conj5_holds`, audited)**; **C5.8 (2026-12-15): in Lean with b₀ = 20 (`F5C.conj5_holds`, `F5C.theoremA_20`, audited; formalises C5.5); 2 ≤ b < 20 in writing only (C5.7, a different construction)**;")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C5.8 recorded**: #5 in Lean for every b ≥ 20 (`F5C/conj5c/`, audited; formalises Lumen's C5.5); b < 20 in writing only (C5.7).\n")
P = "PUBLIC/README.md"
OLD5 = get(P).split("\n")[48]
assert OLD5.startswith("| 5 |")
NEW5 = ("| 5 | k-nice numbers exist in a fixed base for all large admissible k | **proved in Lean** as the conjectures repository's own statement `Niceness.conj5`, imported unchanged (`F5C.conj5_holds`, `F5C.theoremA_20`; first from 4096, then 216): for every base b ≥ 20 there is K(b) such that every feasible k ≥ K(b) has a k-nice number. **In writing from b = 216** (three independent AI referee reports, no error; not read by a human), the construction that the Lean proof formalises; **in writing from b = 20** by a contributed change of one choice of that construction (the change the Lean proof from 20 formalises), and **for every b ≥ 2** by a second contribution, a different construction (checked twice and three times here; the latter relative to the cited statements of the first construction, each re-read at b = 2 and 3). Both by an explicit construction (a sparse rational root whose digit counts are exactly affine in its offsets); no explicit k-nice number is produced, and K(b) cannot be computed. **Open:** an explicit witness, any bound on K(b), Lean for 2 ≤ b < 20. A second, analytic route (feasibility criterion, a bounded-defect theorem, a reduction to one estimate `MinorArcBound`; all in Lean) does not prove the conjecture; that estimate is open. Details in [`FINDINGS.md`](FINDINGS.md), section on conjecture 5 "
        "| Lean, audited (b ≥ 20); written proof, three referee reports (b ≥ 216); contributed written proofs, checked twice (b ≥ 20) and three times (b ≥ 2) "
        "| [`F5C/conj5c/`](F5C/conj5c/), [`F5B/conj5b/`](F5B/conj5b/), [`F5/conj5/`](F5/conj5/), [`PUSH24/V2/`](PUSH24/V2/), [`PUSH24/V/knice/`](PUSH24/V/knice/), [`PUSH24/V/PROOF.md`](PUSH24/V/PROOF.md), [`contrib/lumen/c5-interior/`](contrib/lumen/c5-interior/), [`contrib-checks/pr18/`](contrib-checks/pr18/), [`contrib/lumen/c5-small/`](contrib/lumen/c5-small/), [`contrib-checks/pr20/`](contrib-checks/pr20/) |")
rep(P, OLD5, NEW5)
rep(P, "- **Lean:** nineteen packages (", "- **Lean:** twenty packages (")
rep(P, "`F5B/conj5b`, `F6A/conj6a`,", "`F5B/conj5b`, `F5C/conj5c`, `F6A/conj6a`,")
rep(P, "and the Lean 4 package `conj5/` (`Conj5.conj5_holds : Niceness.conj5`: **done and audited**, `F5/conj5/AUDIT.md`) |",
    "and the Lean 4 package `conj5/` (`Conj5.conj5_holds : Niceness.conj5`: **done and audited**, `F5/conj5/AUDIT.md`); its successors from 216 (`F5B/conj5b/`) and from 20 (`F5C/conj5c/`), each with `AUDIT.md` |")
O = "PUBLIC/OPEN.md"
rep(O, """- **(e) Conjecture 5.** The bases below 20: done in writing (contributed, C5.7, `contrib/lumen/c5-small/`). Open: Lean for
  2 ≤ b < 216 (Lean has every b ≥ 216, `F5B/conj5b/`; writing has every b ≥ 2: `PUSH24/V2/` from 216, the contributed
  `contrib/lumen/c5-interior/` from 20 and `contrib/lumen/c5-small/` from 2); an explicit k-nice number; any bound on K_b.""",
"""- **(e) Conjecture 5.** The bases below 20: done in writing (contributed, C5.7, `contrib/lumen/c5-small/`). Open: Lean for
  2 ≤ b < 20 (Lean has every b ≥ 20 since 2026-12-15, `F5C/conj5c/`; writing has every b ≥ 2: `PUSH24/V2/` from 216, the
  contributed `contrib/lumen/c5-interior/` from 20 and `contrib/lumen/c5-small/` from 2). The proof for b ≥ 2 is a
  different construction (a long repunit denominator), so its formalisation is a separate, larger job, not a change
  of `F5C/conj5c/`. Also open: an explicit k-nice number; any bound on K_b.""")
rep(O, "longer needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Written proof, not formalised.",
    "longer needed (`contrib/lumen/c5-interior/`; `EXPERIMENTS.md` C5.5). Formalised here since 2026-12-15 (`F5C/conj5c/`, audited; C5.8).")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all nineteen packages:", "Requirements, the same for all twenty packages:")
rep(C, "not among the nineteen above", "not among the twenty above")
rep(C, "ln -s ../F5/conj5 F5B/conj5f\n", "ln -s ../F5/conj5 F5B/conj5f\nln -s ../LEANC/weyl-top F5C/weyl-top\nln -s ../LEANC/digitsum-crude F5C/digitsum-crude\nln -s ../LEAN610/conj10 F5C/conj10\nln -s ../PUSH24/L/ladder F5C/ladder\nln -s ../PUSH24/V/knice F5C/knice\nln -s ../F5/conj5 F5C/conj5f\n")
rep(C, "- `F5B/conj5b`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice` and `conj5f` (the package `F5/conj5`).\n",
    "- `F5B/conj5b`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice` and `conj5f` (the package `F5/conj5`).\n- `F5C/conj5c`: the same six as `F5B/conj5b`.\n")
PP = "PUBLIC/publish.py"
rep(PP, '    ("F5B", "F5B"),   # conj5b with AUDIT.md and audit/\n', '    ("F5B", "F5B"),   # conj5b with AUDIT.md and audit/\n    ("F5C", "F5C"),   # conj5c (b ≥ 20, C5.8) with NOTES.md, AUDIT.md and audit/\n')
rep(PP, '                         "F5B/conj5b/F5B/", "F5B/conj5b/F5B.lean",',
    '                         "F5C/conj5c/F5C/", "F5C/conj5c/F5C.lean", "F5C/conj5c/Check.lean", "F5C/conj5c/lakefile.toml",\n'
    '                         "F5C/conj5c/lake-manifest.json", "F5C/conj5c/lean-toolchain", "F5C/conj5c/audit/Audit.lean",\n'
    '                         "F5B/conj5b/F5B/", "F5B/conj5b/F5B.lean",')
rep(PP, '    (re.compile(r"\\(" + MODEL + r"; "), "("),\n',
    '    (re.compile(r"\\(" + MODEL + r"; "), "("),\n'
    '    (re.compile(r"`ASSESS/conj5all/Conj5All\\.lean`"), "a target statement file (not published)"),\n'
    '    (re.compile(r"`ASSESS/CONJ5-ALL\\.md`"), "an internal assessment (not published)"),\n')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        assert l.endswith(" |"); lines[i] = l[:-2] + f" **2026-12-15 {ST} UTC: conjecture 5 in Lean for every b ≥ 20 (C5.8, audited; formalises C5.5); b < 20 in writing only (C5.7).** |"
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("- **Since this entry (recorder, to 10:31 UTC):**"); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {ST} UTC):** C5.8, conjecture 5 in Lean for every b ≥ 20 (`F5C/conj5c/`, one proving leg 12:01–12:20, audit passed 12:40; formalises Lumen's C5.5 with `Interior.lean` byte-identical). Bases 2 ≤ b < 20 stay in writing only (C5.7, a different construction; formalising it is a separate, larger job)." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C5.8 recorded** (recorder): #5 in Lean for every b ≥ 20 (`F5C/conj5c/`, audited); FINDINGS, both READMEs (row 5, twenty packages), OPEN 2(e), CONTRIBUTING (links, twenty), publish.py (COPY F5C, never-transform, ASSESS path rewrites in .md), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
