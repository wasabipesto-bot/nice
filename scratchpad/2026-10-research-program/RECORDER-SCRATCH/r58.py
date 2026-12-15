import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def flex(s): return r"\s+".join(re.escape(w) for w in s.split())
def rrep(p, phrase, new, n=1):
    t = get(p); t2, c = re.subn(flex(phrase), lambda m: new, t); assert c == n, (p, phrase[:60], c); files[p] = t2
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C6A3 = """## C6A.3 Conjecture 6, constructive form: the root property for every admissible k ≥ 29 (was 36), in Lean and audited: `F6X.conj6_constructive_29`; new exponents exactly 29, 30, 31, 33, 34, 35 (2026-12-15 13:38–15:05 UTC; ivory and eventeo; `F6X/`)

- **Statement** (`F6X/conj6x/F6X/Main.lean`): `F6X.conj6_constructive_29 : ∀ k : ℕ, 29 ≤ k → ¬ 4 ∣ k → F6A.root k ∈
  Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k)`: the audited `F6A.conj6_constructive`
  (C6A.2) with the literal 36 replaced by 29 and nothing else (kernel `Expr` equality), about the same `F6A.root`.
- **How:** two more digit families on the rows of the block-reset root, and one certificate per exponent whose 29 closed
  facts the kernel evaluates (`decide +kernel`). Proved counts 0.75447, 0.78051, 0.78735, 0.75604, 0.78132, 0.79501 of b
  at k = 29, 30, 31, 33, 34, 35; the smallest margin is at k = 29: 2,399,975 digit values.
- **Package** `F6X/conj6x` (library `F6X`, six modules, 784 lines, on top of `F6A/conj6a` as a path dependency); axioms
  `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`. Design 13:38–14:26 UTC (`F6X/BLUEPRINT-F6X.md`, with its
  notes), one proving leg to 14:40 (eleven statements, none changed), audit to 15:05.
- **Audit** (`F6X/conj6x/AUDIT.md`, evidence `F6X/conj6x-audit/`; PASSED): rebuilt from an empty build directory on a
  separate checkout, every exit 0, no `sorry`; `leanchecker` replays each of the six modules; `F6A/conj6a` unchanged
  and not rebuilt. Strictly stronger than `F6A.conj6_constructive`, weaker than the written theorem (k = 27 not
  covered). The auditor's own exact computation reproduces every certified count; at k = 18, 19, 22, 23 the two new
  families give true digits of the cube; the count fails at k = 25, 26, 27, so the range is honest. **Not checked:** the
  proofs line by line (kernel, `leanchecker` and the axiom lists are the evidence); no true-digit comparison at
  k = 29–35.
- **What it is not:** k = 27 is not covered; it says nothing about the program below 36 (C6R.2 is unchanged: the
  pinned program statement is proved only for k ≥ 36); it does not prove `conj6constructive`.
- **Trust:** Lean, audited once; no human has read it.

"""
C1234 = """## C12.34 Conjecture 12, b − 1 = 8·P: no nice two-run number for every prime P ≥ 2,000,000; lowers C12.30's 200,000,000 to the boundary of the exact run: a contributed written proof (Lumen, pull request 44), checked twice here (2026-12-15; `contrib/lumen/eight-bridge/`, `contrib-checks/pr44/`)

- **Theorem** (the referees' statement): for every prime P ≥ 2,000,000 (so P ≥ 2,000,003) and b = 8P + 1 there is no
  nice two-run number. Pairs only: the individual-digit bound (O8) is not claimed for 2·10⁶ ≤ P < 2·10⁸. It does not use
  the exact run.
- **What follows (a conditional):** the exact run to 16,000,000 covers exactly P ≤ 1,999,999 for d = 8; once it is
  complete and merged, cofactor eight is closed for every prime. Until then 125,000 ≤ P < 2,000,000 is open.
- **Binding inequality** (referee A): 99³ + 6³·69² = 1,998,675 < P (closes from P = 1,998,676; margin 1,328 at
  2,000,003). Referee B names the end error of §2 as the first of its checked items to fail (about P = 1,969,554).
- **Referee A** (`CHECK-A.md`; the contributed `Pair.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED,
  no gap; expository or cosmetic slips only.
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap; the contributed scripts
  were not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests
  on the checked contributions and our earlier written results it cites (the text of pull request 36 (C12.30), the
  ±24 class bound of pull request 38 (C12.31), Lemmas 7–8 of `PUSH24/XII5/`, Corollary 8 of `PUSH24/XII14/`, §0 and
  Lemma 5 of `PUSH24/XII2/`, Theorem 2 of `PUSH24/XII8/`). Contributed by Lumen.

"""
C6W6 = """## C6W.6 Conjecture 6, constructive form: kernel-checked roots at k = 17, 18, 19 against the pinned definitions, in Lean and audited (2026-12-15, audit passed 13:15 UTC; ivory and eventeo; `F6K/`)

- **Statements** (`F6K/conj6k/`, library `C6K`): `C6K.witness_17`, `C6K.witness_18`, `C6K.witness_19 : ∃ n ∈ Niceness.I
  (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`; the soundness lemma `C6K.ok2_sound` is proved for all
  inputs. Axioms `propext`, `Classical.choice`, `Quot.sound` only; no `sorry`, no `native_decide`.
- **Roots:** the C6M roots n_17 and n_19 (C6M.1) and the contributed row of C6W.1 for k = 18; margins D − 3b/4 = +366,
  +1,091, +1,431.
- **Method:** all digits as fields of one natural number, a sorting network of word-parallel conditional swaps, an
  order check and a count, evaluated by the kernel; at most 12 s and 4.5 GB per exponent.
- **Audit** (`F6K/conj6k/AUDIT.md`, evidence `F6K/conj6k/audit/`; PASSED): rebuilt from an empty build directory on a
  separate checkout with the package's own `build.sh`, every step exit 0; `leanchecker` passes on each of the 12 modules,
  one module per process; the auditor's own exact computation, building each root from its source definition, gives
  membership in I_b and the three margins, and the Lean roots equal those integers. **Limits as the audit states them:**
  three existence statements, not `conj6constructive`; `leanchecker` crashes when given several Mathlib-importing
  modules in one process (each module passes alone); the field calculus is trusted to the kernel, not re-proved by hand.
- **State:** until today these three exponents had roots by exact computation only. With C6W.3, C6W.5 and the
  contributed k = 9, 10, the witness statement is now in Lean for every admissible k ≤ 19.
- **Trust:** Lean, audited once.

"""
rep(E, HDR, HDR + C6A3 + C1234 + C6W6)
rep(E, "- **Threshold lowered** (2026-12-15): to 7P ≥ 16,000,000 by C12.33.\n",
    "- **Threshold lowered** (2026-12-15): to 7P ≥ 16,000,000 by C12.33.\n", 1)
# C12.30 pointer
t = get(E); i = t.index("## C12.30 "); j = t.index("\n## ", i + 5)
blk = t[i:j]; blk = blk.rstrip("\n") + "\n- **Threshold lowered** (2026-12-15): to P ≥ 2,000,000 by C12.34 (pairs; (O8) itself not claimed below 2·10⁸).\n\n"
files[E] = t[:i] + blk + t[j+1:]
rrep(E, "d = 8: P ≥ 200,000,000 (contributed)", "d = 8: P ≥ 2,000,000 (contributed)")
COND_OLD = "these two thresholds (P ≤ 3,999,999 for d = 4, P ≤ 2,285,714 for d = 7), so d = 4 and d = 7 would then be closed for every prime; until then 250,000 ≤ P < 4,000,000 (d = 4) and 142,857 < P < 2,285,715 (d = 7) are open."
COND_NEW = "these three thresholds (P ≤ 3,999,999 for d = 4, P ≤ 2,285,714 for d = 7, P ≤ 1,999,999 for d = 8), so d = 4, 7 and 8 would then be closed for every prime; until then 250,000 ≤ P < 4,000,000 (d = 4), 142,857 < P < 2,285,715 (d = 7) and 125,000 ≤ P < 2,000,000 (d = 8) are open."
rrep(E, COND_OLD, COND_NEW)
rep(E, "C12.28–C12.30 and, updated 15:", "C12.28–C12.30 and, updated 15:", 0) if False else None
F = "DAN12/FOR-DAN.md"
rrep(F, "d = 8: P ≥ 200,000,000 (contributed)", "d = 8: P ≥ 2,000,000 (contributed)")
rrep(F, COND_OLD, COND_NEW)
rep(F, "with 7P ≥ 16,000,000 (`contrib/lumen/seven-bridge/`), as stated in the summary above.",
    "with 7P ≥ 16,000,000 (`contrib/lumen/seven-bridge/`), and later d = 8 for every prime P ≥ 2,000,000 (`contrib/lumen/eight-bridge/`, pull request 44, read twice, no gap; pairs only, not the individual-digit bound (O8)), as stated in the summary above.")
rep(F, "count. These are existence statements at five bases, not `conj6constructive`.\n",
    """count. These are existence statements at five bases, not `conj6constructive`.

**Kernel-checked roots at k = 17, 18, 19 (in Lean, audited, 2026-12-15; `F6K/conj6k/`).** `C6K.witness_17`,
`witness_18`, `witness_19`, the same statement for these k, with a soundness lemma `C6K.ok2_sound` proved for all inputs.
The roots are n_17 and n_19 of the Mersenne-prime theorem and the contributed root at k = 18; margins D − 3b/4 = +366,
+1,091, +1,431. The method puts all digits as fields of one natural number and lets the kernel run a sorting network of
word-parallel conditional swaps, an order check and a count (at most 12 s and 4.5 GB). An independent audit
(`F6K/conj6k/AUDIT.md`) rebuilt it, replayed every module with `leanchecker` (one module per process: the tool crashes
when given several Mathlib-importing modules at once) and rebuilt the three roots from their sources. Until then these
exponents had roots by exact computation only; with them the witness statement is in Lean for every admissible k ≤ 19.

**The root property for every admissible k ≥ 29 (in Lean, audited, 2026-12-15; `F6X/conj6x/`).**
`F6X.conj6_constructive_29` is `F6A.conj6_constructive` with 36 replaced by 29, about the same root: the new exponents
are exactly 29, 30, 31, 33, 34, 35. Two more digit families on the rows of the block-reset root and one certificate per
exponent (29 closed facts evaluated by the kernel) give the counts 0.75447, 0.78051, 0.78735, 0.75604, 0.78132, 0.79501
of b (smallest margin 2,399,975 digit values, at k = 29). Design `F6X/BLUEPRINT-F6X.md`; one proving leg; an
independent audit (`F6X/conj6x/AUDIT.md`) rebuilt it, replayed it with `leanchecker`, reproduced every count by its own
exact code and found that the count fails at k = 25, 26, 27, so the range is honest. k = 27 is not covered, and nothing
here concerns the program below 36: the pinned program statement is still proved only for k ≥ 36. No human has read
either package.
""")
rep(F, """  audited) for k = 3, 5, 6, 7, 13 (`F6W/`) and 11, 14, 15 (`F6W2/`, 2026-12-15), 9, 10 (contributed, checked here), and for
  every k ≥ 36 with 4 ∤ k (`F6A/`); not in Lean: k = 17–26 of the family (exact computation only; beyond the kernel's
  memory) and k = 27, 29–35 (the written theorem only).""", """  audited) for k = 3, 5, 6, 7, 13 (`F6W/`), 11, 14, 15 (`F6W2/`), 17, 18, 19 (`F6K/`, 2026-12-15), 9, 10 (contributed,
  checked here), so for every admissible k ≤ 19, and for every k ≥ 29 with 4 ∤ k (`F6A/` from 36, `F6X/` from 29,
  2026-12-15); not in Lean: k = 21, 22, 23, 25, 26 (exact computation only) and k = 27 (the written theorem only), and
  the program for k < 36.""")
rep(F, "C12.32, C12.33, C5.8, C8.2,", "C12.32, C12.33, C5.8, C6W.6, C6A.3, C12.34, C8.2,")
rep(F, "build notes for all twenty packages are in `CONTRIBUTING.md`.", "build notes for all twenty-two packages are in `CONTRIBUTING.md`.")
rep(F, "`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). `F6A/conj6a/`, `F6R/conj6r/`, `F6W/conj6w/`,",
    "`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). `F6A/conj6a/`, `F6X/conj6x/`, `F6R/conj6r/`, `F6W/conj6w/`, `F6K/conj6k/`,")
D = "DAN12/README.md"
rep(D, "`conj6_family` (`conj6` on the family, weaker), `F6A/`**;",
    "`conj6_family` (`conj6` on the family, weaker), `F6A/`**; **C6W.6 (2026-12-15, Lean, audited): kernel-checked roots at k = 17, 18, 19 (`F6K/conj6k/`); C6A.3 (2026-12-15, Lean, audited): the root property for every admissible k ≥ 29 (`F6X/conj6x/`); so in Lean every admissible k ≤ 19 and ≥ 29; open in Lean: k = 21, 22, 23, 25, 26, 27 and the program for k < 36**;")
rep(D, "once the exact run to 16,000,000 is complete and merged, d = 4 and d = 7 would be closed for every prime.**",
    "once the exact run to 16,000,000 is complete and merged, d = 4 and d = 7 would be closed for every prime.** **C12.34 (2026-12-15, contributed by Lumen, checked twice): d = 8 lowered to P ≥ 2,000,000 (pairs only); the same conditional now holds for d = 8.**")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C6W.6, C6A.3, C12.34 recorded**: #6 kernel-checked roots at k = 17, 18, 19 and the root property in Lean from k = 29 (both audited); #12 for 8P from P ≥ 2,000,000 (Lumen, PR 44, checked twice).\n")
P = "PUBLIC/README.md"
lines = get(P).split("\n"); old6 = lines[49]; assert old6.startswith("| 6 |")
pre = old6[:old6.index("**Constructive form:**")]
new6 = (pre + "**Constructive form:** proved in writing for every k ≥ 27 with 4 ∤ k and for k = 13, 17, 19; a root with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family (witnesses at k = 3, 5, 6, 7, 11, 14, 15 and, contributed, 9, 10, 18, 21, 22, 23, 25, 26). **In Lean** (audited): the root property for every admissible k ≥ 29; kernel-checked roots at every admissible k ≤ 19 (at k = 9, 10 contributed Lean, checked here); the pinned `conj6constructive` restricted to k ≥ 36, with an explicit program, C = 5190 and exponent 3. **Open in Lean:** k = 21, 22, 23, 25, 26, 27 and the program for k < 36, so the pinned `conj6constructive` (one program for the whole family) is open "
        "| Lean (existence; constructive: root property for k ≥ 29, program for k ≥ 36, kernel-checked roots at every admissible k ≤ 19, audited; at k = 9, 10 contributed Lean, checked here); written proofs, checked three times; contributed witnesses, verified here; computed witnesses (k = 11, 14, 15), checked twice; contributed existence constants, checked twice "
        "| [`LEAN610/conj6/`](LEAN610/conj6/), [`PUSH24/E/edge/`](PUSH24/E/edge/), [`C6/PROOF.md`](C6/PROOF.md), [`C6C/`](C6C/), [`VIC2/`](VIC2/), [`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md), [`C6M/`](C6M/), [`C6T/`](C6T/), [`C6A/`](C6A/), [`F6A/`](F6A/), [`F6X/`](F6X/), [`F6R/`](F6R/), [`F6W/`](F6W/), [`F6W2/`](F6W2/), [`F6K/`](F6K/), [`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/), [`contrib-checks/pr6/`](contrib-checks/pr6/), [`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/), [`contrib/lumen/long-prefix/`](contrib/lumen/long-prefix/), [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/) |")
lines[49] = new6; files[P] = "\n".join(lines)
rep(P, "7: 2,285,741 (7P ≥ 16,000,000); 8: 200,000,000;", "7: 2,285,741 (7P ≥ 16,000,000); 8: 2,000,000;")
rep(P, "[`contrib/lumen/seven-bridge/`](contrib/lumen/seven-bridge/) |", "[`contrib/lumen/seven-bridge/`](contrib/lumen/seven-bridge/), [`contrib/lumen/eight-bridge/`](contrib/lumen/eight-bridge/) |")
rep(P, "(`contrib/lumen/four-bridge/`, `contrib/lumen/seven-bridge/`, each checked twice here). All twenty contributed by Lumen.",
    "(`contrib/lumen/four-bridge/`, `contrib/lumen/seven-bridge/`, each checked twice here), and that for 8·prime to 2,000,000 (`contrib/lumen/eight-bridge/`, checked twice here). All twenty-one contributed by Lumen.")
rep(P, "| `F6A/`, `F6W/`, `F6W2/`, `F6R/` | conjecture 6 in Lean: the explicit root for k ≥ 36 (`conj6a`), kernel-checked witnesses (`conj6w`; `conj6w2` for k = 11, 14, 15), each with `AUDIT.md`;",
    "| `F6A/`, `F6X/`, `F6W/`, `F6W2/`, `F6K/`, `F6R/` | conjecture 6 in Lean: the explicit root for k ≥ 36 (`conj6a`) and from k = 29 (`conj6x`, with its design `F6X/BLUEPRINT-F6X.md`), kernel-checked witnesses (`conj6w`; `conj6w2` for k = 11, 14, 15; `conj6k` for k = 17, 18, 19), each with `AUDIT.md`;")
rep(P, "- **Lean:** twenty packages (", "- **Lean:** twenty-two packages (")
rep(P, "`F6A/conj6a`, `F6R/conj6r`, `F6W/conj6w`, `F6W2/conj6w2`,", "`F6A/conj6a`, `F6X/conj6x`, `F6R/conj6r`, `F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`,")
rep(P, "(`F6W/conj6w`, `F6W2/conj6w2`: their `build.sh`)", "(`F6W/conj6w`, `F6W2/conj6w2`, `F6K/conj6k`: their `build.sh`)")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, cofactor 8 down to P ≥ 2,000,000 (8P ≥ 16,000,000): claimed (issue 43, the contributor Lumen,
  branch `contrib/lumen/eight-bridge`).** Item 2(m). (Issues 39 and 41, cofactors 4 and 7, were delivered as pull
  requests 40 and 42, checked, and closed.)""", """- **(d) Conjecture 6, constructive form in Lean: k = 21 to 27 and the program for k < 36: in progress here.** Ask
  before working on it.
- **(e) Conjecture 12, the row b − 1 = 4·3^j below j = 29: claimed (issue 51, the contributor Lumen).**
- **(f) Conjecture 12, the rows b − 1 = 2^e, 3^e and 4·3^j: pull requests 46, 48 and 50 (the contributor Lumen) are
  merged and under check here.** (Issues 39, 41, 43, 45, 47 and 49 were delivered and are closed.)""")
rep(O, """- **(a) Conjecture 12, b − 1 = 8·prime below 200,000,000.** Settled for every prime P ≥ 200,000,000 (contributed,
  C12.30). Open: 125,000 ≤ P < 2·10⁸ ((O8) of `PUSH24/XII14/PROOF.md` §6 for P ≥ P₀(8) ≈ 1.89·10⁶; P < 2,000,000 inside
  the exact run to 16,000,000; 2,000,000 ≤ P < 2·10⁸ claimed, section 1(d)).""", """- **(a) Conjecture 12, b − 1 = 8·prime: (O8) below 200,000,000.** No nice two-run number for every prime P ≥ 2,000,000
  (contributed: C12.30 from 2·10⁸ with (O8), C12.34 from 2·10⁶, pairs only); the primes P < 2,000,000 are inside the
  exact run to 16,000,000 (section 1(b)). Open: the individual-digit bound (O8) of `PUSH24/XII14/PROOF.md` §6 for
  P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸ (no longer needed for conjecture 12 once that run is merged).""")
rep(O, """  family: proved for every k ≥ 27 (`C6A/`; in Lean for k ≥ 36, `F6A/`) and for k = 13, 17, 19 (`C6M/`); witnesses at""",
    """  family: proved for every k ≥ 27 (`C6A/`; in Lean for k ≥ 29, `F6X/`) and for k = 13, 17, 19 (`C6M/`); witnesses at""")
rep(O, """  Separately, in Lean: the pinned RAM statement restricted to k ≥ 36 is done (`F6R/conj6r/`,
  `conj6constructive_from36`, audited). Open: a verified program for k < 36 (the Lean extension of `F6A/` to the
  admissible k = 29–35 of the written theorem is not started; it needs the full 5/6 lane bound, about five more legs by
  `F6A/BLUEPRINT-F6A.md`; k = 27 is out of reach; by the design `F6R/BLUEPRINT-F6R.md`, lowering the threshold K of the
  restricted statement needs only facts on the `F6A` side), and the pinned statement itself (one program for every
  k ≥ 3 with 4 ∤ k). (Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10, 11, 13, 14, 15 are done: `F6W/`, `F6W2/`,
  `contrib-checks/pr11/`.)""", """  Separately, in Lean (audited): the pinned RAM statement restricted to k ≥ 36 (`F6R/conj6r/`), the root property
  for every admissible k ≥ 29 (`F6X/conj6x/`) and kernel-checked roots at every admissible k ≤ 19 (`F6W/`, `F6W2/`,
  `F6K/`, `contrib-checks/pr11/`) are done. Open in Lean: k = 21, 22, 23, 25, 26, 27 and the program for k < 36 (in
  progress here, section 1(d)), and the pinned statement itself (one program for every k ≥ 3 with 4 ∤ k).""")
rep(O, """  exact run to 16,000,000 (section 1(b)), so closed for every prime once that run is complete and merged; d = 8:
  125,000 ≤ P < 200,000,000 (P < 2,000,000 inside that run; 2,000,000 ≤ P < 2·10⁸ claimed, section 1(d); item (a));""",
    """  exact run to 16,000,000 (section 1(b)), so closed for every prime once that run is complete and merged; d = 8:
  125,000 ≤ P < 2,000,000, likewise inside that run (pairs settled from 2,000,000 by C12.34; (O8) itself open below
  2·10⁸, item (a));""")
rep(O, "are done for P ≥ 4,000,000 (d = 4), 7P ≥ 16,000,000 (d = 7) and P ≥ 200,000,000 (d = 8) (contributed, checked twice:\n  C12.32, C12.33, C12.30).",
    "are done for P ≥ 4,000,000 (d = 4), 7P ≥ 16,000,000 (d = 7) and P ≥ 200,000,000 (d = 8) (contributed, checked twice:\n  C12.32, C12.33, C12.30); for d = 8 the pairs are settled from P ≥ 2,000,000 (C12.34).")
rep(O, """  `contrib-checks/pr42/`): no nice two-run number for every prime P ≥ 2,285,741 (`contrib/lumen/seven-bridge/`; C12.33).
""", """  `contrib-checks/pr42/`): no nice two-run number for every prime P ≥ 2,285,741 (`contrib/lumen/seven-bridge/`; C12.33).
- **Conjecture 12, b − 1 = 8·prime down to 2,000,000** (contributed by Lumen, pull request 44, checked twice here:
  `contrib-checks/pr44/`): no nice two-run number for every prime P ≥ 2,000,000, pairs only (`contrib/lumen/eight-bridge/`;
  C12.34).
""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "Requirements, the same for all twenty packages:", "Requirements, the same for all twenty-two packages:")
rep(C, "not among the twenty above", "not among the twenty-two above")
rep(C, "- `F6W/conj6w` (no local path:", "- `F6K/conj6k` (no local path; built with its `build.sh`, one module at a time under memory caps; it needs about\n  11 GB of free memory);\n- `F6W/conj6w` (no local path:")
rep(C, "ln -s ../F6A/conj6a F6R/conj6a\n", "ln -s ../F6A/conj6a F6R/conj6a\nln -s ../F6A/conj6a F6X/conj6a\n")
rep(C, "- `F6R/conj6r`: `conj6a` (the package `F6A/conj6a`); default target `F6R`, or module by module with its `build.sh`.\n",
    "- `F6R/conj6r`: `conj6a` (the package `F6A/conj6a`); default target `F6R`, or module by module with its `build.sh`.\n- `F6X/conj6x`: `conj6a` (the package `F6A/conj6a`); module by module with its `build.sh`.\n")
PP = "PUBLIC/publish.py"
rep(PP, '"contrib-checks/pr44/", "contrib-checks/pr46/"', '"contrib-checks/pr46/"')
rep(PP, '    ("F6R", "F6R"),', '    ("F6K", "F6K"),   # conj6k (k = 17, 18, 19; C6W.6) with AUDIT.md and audit/\n    ("F6X", "F6X"),   # conj6x (k ≥ 29; C6A.3), its design and notes, the audit evidence conj6x-audit/; without the scratch: EXCLUDE_PREFIXES\n    ("F6R", "F6R"),')
rep(PP, ' "F6R/scratch-6rb-snapshot/", "F6R/scratch-6rb-logs/",', ' "F6R/scratch-6rb-snapshot/", "F6R/scratch-6rb-logs/",\n                    "F6X/scratch-6x-snapshot/", "F6X/scratch-6x-logs/",')
rep(PP, '                         "F6R/lean/",', '                         "F6K/conj6k/C6K/", "F6K/conj6k/Check.lean", "F6K/conj6k/lakefile.toml", "F6K/conj6k/lake-manifest.json",\n'
    '                         "F6K/conj6k/lean-toolchain", "F6K/conj6k/audit/Audit.lean", "F6K/conj6k/audit/EvalTests.lean",\n'
    '                         "F6X/conj6x/F6X/", "F6X/conj6x/F6X.lean", "F6X/conj6x/Check.lean", "F6X/conj6x/lakefile.toml",\n'
    '                         "F6X/conj6x/lake-manifest.json", "F6X/conj6x/lean-toolchain", "F6X/conj6x-audit/Audit.lean",\n'
    '                         "F6X/conj6x-audit/Diag-elaborator-limit.lean",\n'
    '                         "F6R/lean/",')
rep(PP, '    (re.compile(r"`ASSESS/CONJ5-ALL\\.md`"), "an internal assessment (not published)"),\n',
    '    (re.compile(r"`ASSESS/CONJ5-ALL\\.md`"), "an internal assessment (not published)"),\n'
    '    (re.compile(r"\\(`ASSESS/[A-Za-z0-9_./-]+`(?:, `ASSESS/[A-Za-z0-9_./-]+`)*\\)"), "(an internal note, not published)"),\n'
    '    (re.compile(r"`?ASSESS/[A-Za-z0-9_./-]*[A-Za-z0-9_/-]`?"), "an internal note (not published)"),\n'
    '    (re.compile(r"`scratch-6k2/?`"), "another scratch directory"),\n')
rep(PP, '"C6W.5",', '"C6W.5", "C6W.6", "C6A.3", "C12.34",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        assert l.endswith(" |"); lines[i] = l[:-2] + f" **2026-12-15 {ST} UTC: conjecture 6 constructive in Lean at every admissible k ≤ 19 (C6W.6) and for the root property from k = 29 (C6A.3), both audited; open in Lean 21–27 and the program below 36.** |"
    if l.startswith("| XII-3 |"):
        lines[i] = l.replace("8P from P ≥ 2·10⁸); open: small primes for every d (4P and 7P inside the run to 1.6·10⁷; 8P down to 2·10⁶ claimed, issue 43),",
                             "8P from P ≥ 2·10⁶ (C12.34, pairs)); open: small primes for every d (4P, 7P and 8P inside the run to 1.6·10⁷),")
        assert lines[i] != l
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("- **Then (recorder,"); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {ST} UTC):** C6W.6 (kernel-checked roots at k = 17, 18, 19, `F6K/conj6k/`, audited 13:15), C6A.3 (the root property in Lean for every admissible k ≥ 29, `F6X/conj6x/`, audited 15:05; k = 27 and the program below 36 not covered) and C12.34 (Lumen, PR 44, checked twice: 8P from P ≥ 2,000,000, pairs). With the exact run to 1.6·10⁷ merged, cofactors 4, 7 and 8 would be closed for every prime. Pull requests 46, 48, 50 under check; issue 51 claimed." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C6W.6, C6A.3, C12.34 recorded** (recorder): FINDINGS, both READMEs (rows 6, 12; twenty-two packages; twenty-one contributed), OPEN (1(d) conj 6 Lean in progress, 1(e) issue 51, 1(f) PRs 46/48/50 under check; 2(a), 2(b), 2(m)), CONTRIBUTING, publish.py (F6K, F6X; scratch-6x excluded; pr44 published; ASSESS and scratch-6k2 rewrite rules), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
