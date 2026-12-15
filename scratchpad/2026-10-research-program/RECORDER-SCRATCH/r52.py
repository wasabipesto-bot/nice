#!/usr/bin/env python3
# Round 52: C6R.2 (F6R restricted RAM statement, Lean, audited) and C12.27 (second C12 implementation above 1e5).
import sys, pathlib
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
STAMP = sys.argv[1]  # HH:MM from date -u
files = {}
def get(p):
    if p not in files:
        files[p] = (R / p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p)
    c = t.count(old)
    if c != n:
        raise SystemExit(f"{p}: expected {n} of {old[:80]!r}, found {c}")
    files[p] = t.replace(old, new)

# ---------------- EXPERIMENTS ----------------
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C6R2 = """## C6R.2 Conjecture 6, constructive form as pinned, restricted to k ≥ 36: `F6R.conj6constructive_from36`, in Lean and audited; the pinned `conj6constructive` is NOT proved (2026-12-15 02:50–06:03 UTC; ivory and eventeo; `F6R/`)

- **Statement** (`F6R/conj6r/F6R/Main.lean`):
  `theorem conj6constructive_from36 : ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36, RAM.RunsWithin p [b]
  (C * (b : ℝ) ^ k) (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0))`. It is the pinned
  `Niceness.conj6constructive` token for token, with `powTwoFamily` replaced by `F6R.powTwoFamilyFrom 36` =
  {2ᵏ : k ≥ 36, 4 ∤ k}.
- **Witnesses:** the program `F6R.prog` (273 instructions in 17 segments, a closed term on no axioms), C = 5190,
  exponent 3. The program computes `F6A.root k` (C6A.2), whose correctness condition the audited
  `F6A.conj6_constructive` supplies.
- **Package** `F6R/conj6r` (library `F6R`): eight modules, 2,805 lines, integration head `4fa0a79`, path dependency
  `../conj6a` (= `F6A/conj6a`); no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only; 44
  `decide +kernel`, no `native_decide`.
- **How it was made:** design 02:54–04:47 UTC (`F6R/BLUEPRINT-F6R.md`, `F6R/BLUEPRINT-F6R-NOTES.md`), proving legs
  05:05–05:27, merge of 22 hunks and build 05:28–05:39, audit 05:40–06:03.
- **Audit** (`F6R/conj6r/AUDIT.md`, passed): rebuilt module by module on a separate checkout, every exit 0, no `sorry`
  (F6A not rebuilt; its sources byte-identical to the audited mirror). The statement is the pinned one token for token
  (the auditor's own transcription type-checks against it); the pinned constants are used and nothing shadows or
  redefines them. The restricted family is a subset of `powTwoFamily`, and the auditor compiled that the pinned
  statement implies the restricted one: so **the pinned `conj6constructive` is NOT proved**; the members 2ᵏ with
  k < 36 are not covered. Not vacuous: the family is infinite, the theorem has no hypotheses, the post-condition and
  the cost bound are not degenerate.
- **The auditor's own runs** (own interpreter of the pinned machine, own transcription of `F6A.root`; eventeo,
  about 2.5 CPU-minutes): at k = 14, 15, 18, 19 the output equals `F6A.root k`; at k ≤ 13 and at k = 17, 21, s = 0
  and the output is a two-term sum, not the root (the proof needs s ≥ 1, and s ≥ 2 holds for every admissible
  k ≥ 36); 4·D ≥ 3b fails at every runnable k (D/b ≤ 0.40; the theorem claims it only for k ≥ 36); the cost is at
  most 3.81·b³ (at k = 3) against 5190·b³.
- **What follows:** the program statement is proved in Lean for k ≥ 36. For k = 27–35 a root is proved in writing
  (C6A.1) and for k ≤ 26 by witnesses (C6W.1–C6W.5), but no verified program covers k < 36. The pinned statement (one
  program for all k ≥ 3, 4 ∤ k) is open. C6R.1 stands except that its sentence about the three missing roots is
  overtaken by C6W.4.
- **Trust:** Lean, audited once. No run of the program exists at any k ≥ 36, nor at any k ≡ 1 (mod 4) with s ≥ 1;
  for those the evidence is the kernel-checked proof alone.

"""
C1227 = """## C12.27 Conjecture 12: a second, independent exact search above b = 10⁵, run on 5,309 bases; no nice two-run number there, in agreement with the published record (2026-12-15 02:57–05:50 UTC; eventeo; `REVERIFY/2026-12-15-c12-second-implementation.md`, `REVERIFY/c12-second/`)

- **What it is:** an implementation of the conjecture 12 search independent of `PUSH24/XII6/bridge.c` (the only
  program above 10⁵ so far): `c12.c` (search) and `brute.c` (plain brute force), written from the pinned definitions
  only; `PUSH24/XII6/` was not opened until the program, its validation and all production runs were finished.
  Discard rules, each a proved statement: LOW (the b-adic low digits of c²/m² and −c³/m³), HIGH (the top digits of
  a²/m², a³/m³ with a proved precision margin, and the length rule), AM (a = m); survivors through the digit-sum
  congruence and an exact check of n², n³.
- **Validation:** identical to plain brute force (no filter) on every base 2–116 (both find only 69 in base 10);
  every candidate's discard reason checked digit by digit against exact n², n³ on every base 7–115 with candidates
  (88 bases, 6.79·10⁶ candidates, 0 mismatches); stratified samples on every base 116–2,000 (682,800 candidates,
  0 mismatches); b = 100,000 and 100,003 with exact roots; sanitizer builds clean.
- **Run** (measured: exact computation, run once; about 2.3 eventeo core-hours): every base 2–2,000 and 5,309 bases
  above 100,000: every base 100,000–105,999 (4,800 with a possible root length; b ≡ 1 mod 5 has none), all 419
  bases b ∈ (10⁵, 10⁶] whose b − 1 has largest prime factor ≤ 11 and is prime to 5 (164 with b − 1 7-smooth, 255 with
  largest prime factor 11), and 100 random b ∈ (10⁵, 10⁶] (b ≢ 1 mod 5).
- **Result:** no nice two-run number in any base covered, except 69 in base 10. All 5,309 bases are in the C12.9 run,
  which reports none nice there; the low-end diagnostics match exactly where the definitions coincide (1,580 of the
  1,582 common (b, c) in 101–2,000; the other two are the published program's cap at L − 1; equal at five large
  block bases); the high-end diagnostics are different quantities, not comparable value by value. No disagreement
  with the published record was found.
- **Cost:** 8–20× slower than `bridge.c` (about b^1.5 per base against about b); the whole range 10⁵–10⁶ would take
  about 1,500 eventeo core-hours with it, so it is a spot-check program.
- **What follows:** above 10⁵, these 5,309 bases now rest on two independent programs; the rest of 100,001–1,000,000
  rests on `bridge.c` alone (C12.9).
- **Trust:** measured (exact computation, run once), validated as above; the comparison with the record was made
  after the runs.

"""
rep(E, HDR, HDR + C6R2 + C1227)
rep(E, """- **Trust:** an assessment with measured kernel limits; nothing proved beyond the two small lemmas in
  `Restricted.lean`.
""", """- **Trust:** an assessment with measured kernel limits; nothing proved beyond the two small lemmas in
  `Restricted.lean`.
- **Since** (2026-12-15): the restricted statement is proved in Lean and audited (C6R.2); the sentence on the three
  missing roots k = 11, 14, 15 is overtaken by C6W.4 (roots known). The rest stands.
""")
rep(E, """  from 100,001 to 1,000,000 by the second program only, run once. For prime b − 1 the uncovered range is now
  1,000,000 < b − 1 < 6,880,923 (Theorem P above it).
""", """  from 100,001 to 1,000,000 by the second program only, run once. For prime b − 1 the uncovered range is now
  1,000,000 < b − 1 < 6,880,923 (Theorem P above it).
- **Addendum** (2026-12-15, C12.27): an independent program ran 5,309 of these bases (every base 100,000–105,999,
  the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, 100 random bases): none nice, in agreement with this run.
  The rest of 100,001–1,000,000 rests on this run alone.
""")
rep(E, """  definitions of J, K and the congruence: **the range to 100,000 now rests on two independent implementations.**
""", """  definitions of J, K and the congruence: **the range to 100,000 now rests on two independent implementations.**
  Addendum (2026-12-15, C12.27): a further independent implementation, validated by brute force on bases 2–116 and
  candidate by candidate on 7–115, agrees with `bridge.c` on 5,309 bases above 10⁵ (none nice; low-end diagnostics
  identical where defined alike).
""")

# ---------------- FOR-DAN ----------------
F = "DAN12/FOR-DAN.md"
rep(F, "exists at every k of the family (the single program the pinned statement asks for is not written);",
    "exists at every k of the family (the single program the pinned statement asks for is verified in Lean only for k ≥ 36, C6R.2);")
rep(F, "(written proofs, checked three times; below; its correctness condition for the explicit root is in Lean, audited, for every k ≥ 36)",
    "(written proofs, checked three times; below; in Lean, audited, for every k ≥ 36: the explicit root's correctness condition and, since 2026-12-15, the pinned statement itself restricted to those k, with an explicit program)")
rep(F, """with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family. The pinned statement's single program with a
cost bound is not written.""", """with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family. The pinned statement's single program with a
cost bound is verified only for k ≥ 36; no verified program covers k < 36, and the pinned statement is open.""")
rep(F, "(written proofs, checked three times; for k ≥ 36 in Lean, audited, without the running time), with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) 9, 10, 18, 21, 22, 23, 25, 26, and at k = 11, 14, 15 (C6W.4): roots exist at every k of the family; the single program of `conj6constructive` is not written |",
    "(written proofs, checked three times; for k ≥ 36 in Lean, audited, with a program and its running time: the pinned statement restricted to k ≥ 36), with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) 9, 10, 18, 21, 22, 23, 25, 26, and at k = 11, 14, 15 (C6W.4): roots exist at every k of the family; no verified program covers k < 36, and `conj6constructive` itself is open |")
rep(F, """compiles with `sorry`, and a proved bridge lemma reduces it to one program fact; estimate about 6 legs; a Lean design started 2026-12-15 (`OPEN.md` 1(e)).""",
"""compiled with `sorry` at the time, and a proved bridge lemma reduced it to one program fact (estimate about 6 legs). It is now
proved (next paragraph).

**The pinned statement restricted to k ≥ 36, in Lean (proved and audited, 2026-12-15; `F6R/conj6r/`).**
`F6R.conj6constructive_from36 : ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36, RAM.RunsWithin p [b]
(C * (b : ℝ) ^ k) (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0))` is the repository's
`conj6constructive` token for token, with the family {2ᵏ : k ≥ 3, 4 ∤ k} cut to k ≥ 36. The witnesses: a fixed program
`F6R.prog` of 273 instructions in 17 segments in the repository's RAM model, which computes `F6A.root k`, with C = 5190
and exponent 3. Package `conj6r`, library `F6R`, eight modules, 2,805 lines, with `F6A/conj6a` as a path dependency;
no `sorry`, three standard axioms, 44 `decide +kernel`, no `native_decide`. Made from a design (02:54–04:47 UTC,
`F6R/BLUEPRINT-F6R.md`) by proving legs (05:05–05:27), a merge and build (05:28–05:39) and an independent audit
(05:40–06:03, `F6R/conj6r/AUDIT.md`). The audit rebuilt it on a separate checkout; found the statement equal to the
pinned one token for token, with the pinned constants and nothing shadowing them; compiled that the pinned statement
implies this one, so **the pinned `conj6constructive` is NOT proved**; and found it not vacuous. It also ran the
extracted program on its own interpreter: at k = 14, 15, 18, 19 the output is `F6A.root k`; at k ≤ 13 and at k = 17, 21
the root has no middle terms (s = 0) and the program outputs a two-term sum instead, which the theorem does not need
(s ≥ 2 at every admissible k ≥ 36); 4·D ≥ 3b fails at every k it could run (D/b ≤ 0.40; the theorem claims it only
from k = 36); the cost is at most 3.81·b³ against 5190·b³. No run exists at any k ≥ 36, nor at any k ≡ 1 (mod 4) with
s ≥ 1: there the evidence is the kernel-checked proof alone. **What follows:** the program statement is proved in Lean
for k ≥ 36. For k = 27–35 a root is proved in writing (C6A.1) and for k ≤ 26 by witnesses (C6W.1–C6W.5), but no
verified program covers k < 36. The pinned statement (one program for all k ≥ 3, 4 ∤ k) is open. No human has read
the proof.""")
rep(F, "a polynomial cost bound, a proof) is still not met for the whole family.",
    "a polynomial cost bound, a proof) is still not met for the whole family; since 2026-12-15 it is met in Lean for k ≥ 36 (C6R.2).")
rep(F, """`C6A/`, `C6M/`; in Lean, audited, only its correctness condition for the explicit root and k ≥ 36,
  `F6A.conj6_constructive`, which does not imply `conj6constructive`)""", """`C6A/`, `C6M/`; in Lean, audited, for k ≥ 36: the correctness condition for the explicit root,
  `F6A.conj6_constructive`, and since 2026-12-15 the statement itself restricted to k ≥ 36,
  `F6R.conj6constructive_from36`, with an explicit program; neither implies `conj6constructive`)""")
rep(F, "(C6W.4), so a root exists at every k of the family; the program statement is not written.",
    "(C6W.4), so a root exists at every k of the family; no verified program covers k < 36, so `conj6constructive` itself is open.")
rep(F, """`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). `F6A/conj6a/`, `F6W/conj6w/`,
`F12/conj12p/`, `F12B/conj12b/` and `F12C/conj12c/` hold the constructive conjecture 6 for k ≥ 36 (the explicit root, without the running
time), the kernel-checked witnesses,""", """`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). `F6A/conj6a/`, `F6R/conj6r/`, `F6W/conj6w/`,
`F12/conj12p/`, `F12B/conj12b/` and `F12C/conj12c/` hold the constructive conjecture 6 for k ≥ 36 (the explicit root; the
pinned statement restricted to k ≥ 36, with a program), the kernel-checked witnesses,""")
rep(F, "build notes for all seventeen packages are in `CONTRIBUTING.md`.", "build notes for all nineteen packages are in `CONTRIBUTING.md`.")
rep(F, "C12.26, C5.7, CLT.2, C10.0,", "C12.26, C5.7, CLT.2, C12.27, C6R.2, C10.0,")
rep(F, """1,000,000 by the second program only. The raw per-base outputs (91 MB) are not published; `RUN-1E6.md` gives the
commands that regenerate them.""", """1,000,000 by the second program only. The raw per-base outputs (91 MB) are not published; `RUN-1E6.md` gives the
commands that regenerate them. Addendum (2026-12-15, C12.27; `REVERIFY/2026-12-15-c12-second-implementation.md`): a
further program, written independently of `bridge.c` and validated by brute force on bases 2–116 and candidate by
candidate on 7–115 (6.79·10⁶ candidates, 0 mismatches), ran 5,309 bases above 100,000 (every base 100,000–105,999,
the 419 bases ≤ 10⁶ whose b − 1 has largest prime factor ≤ 11 and is prime to 5, and 100 random bases): none nice,
in agreement with the record, with the low-end diagnostics matching exactly. It is 8–20× slower than `bridge.c`; the
rest of 100,001–1,000,000 rests on `bridge.c` alone.""")

# ---------------- DAN12 README ----------------
D = "DAN12/README.md"
rep(D, "C6R.1 (assessment): the pinned `conj6constructive` is not provable in Lean at present (k = 17–27 beyond the kernel; k = 11, 14, 15 had no root then); restricted to k ≥ 36 about 6 legs, a Lean design started 2026-12-15;",
    "C6R.1 (assessment): the pinned `conj6constructive` is not provable in Lean at present (k = 17–27 beyond the kernel; k = 11, 14, 15 had no root then); **C6R.2 (2026-12-15, Lean, audited): `F6R.conj6constructive_from36`, the pinned statement token for token over k ≥ 36 (program `F6R.prog`, 273 instructions, C = 5190, exponent 3; `F6R/conj6r/`); the pinned `conj6constructive` is NOT proved: no verified program covers k < 36**;")
rep(D, "so a root exists at every k of the family; the single program of `conj6constructive` is not written**",
    "so a root exists at every k of the family; the single program of `conj6constructive` is verified only for k ≥ 36 (C6R.2)**")
rep(D, "by two independent programs since 2026-12-13 (C12.7)**;",
    "by two independent programs since 2026-12-13 (C12.7)**; above 10⁵, 5,309 bases also by an independent program (C12.27, 2026-12-15: every base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, 100 random; none nice);")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {STAMP} UTC: **C6R.2, C12.27 recorded**: #6's `conj6constructive` restricted to k ≥ 36 in Lean, audited (`F6R/conj6r/`; the pinned statement NOT proved, no verified program for k < 36); #12 re-run by an independent program on 5,309 bases above 10⁵, none nice, agreeing with C12.9.\n")

# ---------------- PUBLIC README ----------------
P = "PUBLIC/README.md"
rep(P, "(in Lean for k ≥ 36: the explicit root's correctness, without the running time; not the pinned `conj6constructive`)",
    "(in Lean for k ≥ 36, audited: the pinned `conj6constructive` restricted to those k, with an explicit program, C = 5190 and exponent 3)")
rep(P, "the single polynomial-time program that `conj6constructive` asks for is not written for the whole family | Lean (existence; constructive for k ≥ 36 and",
    "no verified program covers k < 36, so the pinned `conj6constructive` (one program for the whole family) is open | Lean (existence; constructive for k ≥ 36 with a program and",)
rep(P, "[`F6A/`](F6A/), [`F6W/`](F6W/),", "[`F6A/`](F6A/), [`F6R/`](F6R/), [`F6W/`](F6W/),")
rep(P, "verified in every base ≤ 1,000,000 (two programs to 10⁵).",
    "verified in every base ≤ 1,000,000 (two programs to 10⁵; above 10⁵ a second program on 5,309 bases: every base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, and 100 random bases).")
rep(P, "[`PUSH24/XII6/`](PUSH24/XII6/), [`PUSH24/XII7/`]", "[`PUSH24/XII6/`](PUSH24/XII6/), [`REVERIFY/c12-second/`](REVERIFY/c12-second/), [`PUSH24/XII7/`]")
rep(P, "the assessment of the pinned RAM statement (`F6R/`, unfinished) |",
    "the pinned RAM statement restricted to k ≥ 36 (`F6R/conj6r`, with `AUDIT.md`), its design (`F6R/BLUEPRINT-F6R.md`) and the earlier assessment (`F6R/ASSESSMENT.md`; its scratch package `F6R/lean` is unfinished) |")
rep(P, "- **Lean:** eighteen packages (", "- **Lean:** nineteen packages (")
rep(P, "`F5B/conj5b`, `F6A/conj6a`, `F6W/conj6w`,", "`F5B/conj5b`, `F6A/conj6a`, `F6R/conj6r`, `F6W/conj6w`,")

# ---------------- OPEN ----------------
O = "PUBLIC/OPEN.md"
t = get(O)
import re
t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {STAMP} UTC.", t)
assert n == 1; files[O] = t2
rep(O, """- **(d) Conjecture 6 in Lean, the pinned RAM statement restricted to k ≥ 36** (an item of 2(b)): designed here; its proving
  legs are (e). Ask before working on it. The Lean extension of the constructive form to k = 29–35 (the other Lean item of 2(b)) is
  not started.
- **(e) The RAM-statement formalisation for k ≥ 36: five proving legs at work here** (`F6R/`, started 2026-12-15 05:05 UTC).
- **(f) Conjecture 12, cofactor 7""", """- **(d) Conjecture 12, cofactor 7""")
rep(O, """  Separately, in Lean (`F6R/ASSESSMENT.md`), claimed here in part (section 1(d): the RAM statement; the k = 29–35 extension not started): the admissible k = 29–35 of the written theorem
  (they need the full 5/6 lane bound: the design estimates about five more legs; `F6A/BLUEPRINT-F6A.md`; k = 27 is out
  of reach); the pinned RAM statement restricted to k ≥ 36 (`F6R/lean/Restricted.lean`, `conj6constructive_from36`:
  compiles with `sorry`, reduced to one program fact, about 6 legs). (Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10,
  11, 13, 14, 15 are done: `F6W/`, `F6W2/`, `contrib-checks/pr11/`.)""", """  Separately, in Lean: the pinned RAM statement restricted to k ≥ 36 is done (`F6R/conj6r/`,
  `conj6constructive_from36`, audited). Open: a verified program for k < 36 (the Lean extension of `F6A/` to the
  admissible k = 29–35 of the written theorem is not started; it needs the full 5/6 lane bound, about five more legs by
  `F6A/BLUEPRINT-F6A.md`; k = 27 is out of reach; by the design `F6R/BLUEPRINT-F6R.md`, lowering the threshold K of the
  restricted statement needs only facts on the `F6A` side), and the pinned statement itself (one program for every
  k ≥ 3 with 4 ∤ k). (Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10, 11, 13, 14, 15 are done: `F6W/`, `F6W2/`,
  `contrib-checks/pr11/`.)""")
rep(O, """- **(b) A second, independent implementation of the conjecture 12 exact search above b = 10⁵.** One program
  (`PUSH24/XII6/bridge.c`) covers everything beyond that.""", """- **(b) A second, independent implementation of the conjecture 12 exact search above b = 10⁵.** Partly done: an
  independent program (`REVERIFY/c12-second/`, `REVERIFY/2026-12-15-c12-second-implementation.md`) agrees on 5,309
  bases (every base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, 100 random bases), but
  is 8–20× slower. Remaining: the full range above 10⁵ by a second program; `PUSH24/XII6/bridge.c` alone covers the rest.""")

# ---------------- CONTRIBUTING ----------------
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all eighteen packages:", "Requirements, the same for all nineteen packages:")
rep(C, "ln -s ../F5/conj5 F5B/conj5f\n```", "ln -s ../F5/conj5 F5B/conj5f\nln -s ../F6A/conj6a F6R/conj6a\n```")
rep(C, "- `F5/conj5`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice`.\n",
    "- `F5/conj5`: `weyl-top`, `digitsum-crude`, `conj10`, `ladder`, `knice`.\n- `F6R/conj6r`: `conj6a` (the package `F6A/conj6a`); default target `F6R`, or module by module with its `build.sh`.\n")
rep(C, "not among the eighteen above", "not among the nineteen above")

# ---------------- publish.py ----------------
PP = "PUBLIC/publish.py"
rep(PP, """ "F6R/BLUEPRINT-F6R", "F6R/scratch-6rb-snapshot/", "F6R/scratch-6rb-logs/",
                    "F6R/conj6r/", "F6R/referee/", "F6R/REFEREE.md", "F6R/extract_statements.py",""",
    """ "F6R/scratch-6rb-snapshot/", "F6R/scratch-6rb-logs/",
                    "F6R/referee/", "F6R/REFEREE.md", "F6R/BRIEF-LEG.md",""")
rep(PP, """                         "F6R/lean/",\n""", """                         "F6R/lean/", "F6R/s0-work/", "F6R/conj6r/F6R/", "F6R/conj6r/F6R.lean", "F6R/conj6r/Check.lean",
                         "F6R/conj6r/lakefile.toml", "F6R/conj6r/lake-manifest.json", "F6R/conj6r/lean-toolchain",
                         "F6R/conj6r/audit/Audit.lean", "F6R/conj6r/audit/Extract.lean",\n""")
rep(PP, """    ("REVERIFY/2026-12-15-conj6-witnesses.md", "REVERIFY/2026-12-15-conj6-witnesses.md"), ("REVERIFY/c6w", "REVERIFY/c6w"),   # c12-second/, c89/: not recorded yet""",
    """    ("REVERIFY/2026-12-15-conj6-witnesses.md", "REVERIFY/2026-12-15-conj6-witnesses.md"), ("REVERIFY/c6w", "REVERIFY/c6w"),
    ("REVERIFY/2026-12-15-c12-second-implementation.md", "REVERIFY/2026-12-15-c12-second-implementation.md"),
    ("REVERIFY/c12-second", "REVERIFY/c12-second"),   # c89/: not recorded yet""")
rep(PP, '"C6R.1"', '"C6R.1", "C6R.2"')
rep(PP, '("F6R", "F6R"),   # the assessment and its scratch Lean package (Restricted.lean with sorry, probes)',
    '("F6R", "F6R"),   # the assessment, its scratch Lean package (Restricted.lean with sorry, probes), the design and conj6r (C6R.2)')

for p, t in files.items():
    (R / p).write_text(t)
print("wrote", sorted(files))
