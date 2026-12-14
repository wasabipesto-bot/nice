import sys
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:80]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

C6A2 = """## C6A.2 Conjecture 6, constructive form, for every k ≥ 36 with 4 ∤ k: proved in Lean and audited (`conj6_constructive`, `conj6_family`); weaker in range than C6A.1, no running-time statement, does not imply `conj6constructive` (2026-12-14 18:47–21:35 UTC; ivory and eventeo; `F6A/`)

The two theorems, verbatim from `F6A/conj6a/F6A/Main.lean`:

```lean
theorem conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)
theorem conj6_family : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n
```

- **What they are** (in the audit's words, `F6A/conj6a/AUDIT.md` Part 2): `conj6_family` is the conjectures
  repository's `conj6` verbatim with exactly one clause changed, `Admissible b` → `b ∈ powTwoFamily`; θ = 3/4 and
  B = 2³⁶ are the witnesses inside the proof. The family is inside the admissible bases (the audit proved
  `powTwoFamily ⊆ Admissible` in Lean, `audit_fam_adm`), so `conj6 ⇒ conj6_family`: **weaker than `conj6`**, and
  nothing about admissible b that are not powers of two. `conj6_constructive`'s conclusion is literally the
  post-condition of `conj6constructive` (output in I_b and 3b ≤ 4·D) for the explicit `root k`, for every b = 2ᵏ of
  the family with k ≥ 36; **it gives no program in the repository's RAM model, no cost bound, and nothing for
  k < 36: it does not imply `conj6constructive`.**
- **The root.** `F6A.root` is a closed, computable definition of the package (ℕ/ℤ arithmetic, `if` on residues of k;
  its only search is the bounded `Nat.findGreatest` for c* over at most 2ᵏ steps). The audit evaluated it
  independently (Lean `#eval` at k = 5, 6, 7, and modulo 10⁹ + 7 at k = 14, 15, 18, 19, each equal to its own Python
  transcription) and showed it equal to the written n_k of C6A.1: all parameters agree at the 303 admissible
  k ≤ 420 with a canonical member, the full integers agree at k = 14, 15, 18, 19, and an argument from the
  12-periodicity of j carries the agreement to every k ≥ 22.
- **The package:** `conj6a`, library `F6A`, nine modules, 4,551 lines, 104 statements; Lean 4 v4.36.0, Mathlib
  v4.36.0, the conjectures repository pinned at `7eb2feab`. Both theorems depend only on
  `[propext, Classical.choice, Quot.sound]`.
- **How it was made:** a design (`F6A/BLUEPRINT-F6A.md`, 18:47–20:28 UTC: every statement compiled in a scratch
  package with `sorry` and tested on exact integers before it went in); a skeleton (20:35 UTC: 104 statements, 75 with
  `sorry`, the two theorems already derived from the others); seven proving legs of 15–35 minutes each, two or more
  at a time, all handed in by 21:24 UTC (`F6A/conj6a/NOTES.md`); then the audit. No statement of the design changed
  and no hypothesis was added. The design lowered the hand threshold from 42 (the written proof) to 36 by a simpler
  count: it keeps 4/5 of the alphabet (it drops the cube lanes that the squares cover, and has no contact pairs)
  instead of 5/6. Its departures from the written proof (BLUEPRINT §9, D-1…D-9) change only the proof; D-2 replaces
  the search for j by a closed form with the same value. The root is unchanged.
- **The audit** (`F6A/conj6a/AUDIT.md`, one agent alone, from 21:25 UTC, passed 21:35 UTC; evidence `F6A/conj6a/audit/`):
  the mirror equals the integration head `604cf0b` byte for byte; a clean rebuild on a separate checkout, module by
  module, all nine modules, `F6A` and `Check.lean` exit 0, no `sorry`; the hashes of the pinned `Statements.lean` and
  `Basic.lean` equal the reference copies; the grep of step 3 finds no `sorry`, `admit`, `axiom`, `native_decide`,
  `decide`, `opaque`, `set_option` or attribute, and its hits (a `DecidablePred` instance for the package's own filter
  predicate, three `noncomputable def`s of polynomial bookkeeping inside proofs) are all harmless; the 1,102 constants
  declared are all in the namespace `F6A`; nothing is vacuous (the hypotheses hold for infinitely many k; the
  conclusion is not trivially true, e.g. `root 14` lies in I_b with D/b = 0.236). **Not checked by the audit:** the
  4,500 lines of proofs were not read (the kernel and the axiom lists are the evidence); full integers compared only
  for k ≤ 19; no proof that n_k is computable in poly(b).
- **Limits, stated plainly:** weaker in range than the written theorem C6A.1: the admissible k = 27, 29, 30, 31, 33, 34,
  35 are covered only by the written proof and its computations (and k = 31 also by C6M.1). Polynomial running time
  is not formalised. In Lean, k = 27 and 29–35 would need the full 5/6 lane bound; the design estimates about five
  more legs (`F6A/BLUEPRINT-F6A.md` §0).
- **Trust:** Lean, audited once. No human has read it.

"""

C6C3 = """## C6C.3 Conjecture 6, constructive form: a requested check, run on a stand-in (the sweet-spot rational family) at b = 2ᵏ, k = 5…17; nothing reaches 3b/4 for k ≥ 9 (2026-12-14, done 21:06 UTC; eventeo; `DAN12/C6C/variant-1214/`)

- **The request** (relayed from a public discussion): brute-force "the algorithm of C6" on small bases with two edits,
  (i) no digit-sum check and (ii) d iterating over an interval. The algorithm's text is not public: it is not in the
  conjectures repository, in this program's conjecture-6 work or in the discussion.
- **The stand-in:** the sweet-spot rational family of the conjectures repository's p1 report, n = (a·bᵐ + r)/d with
  d² ∈ [0.4b, b] and an order condition, validated against that report's figures at b = 104, 200, 500 (every figure
  within the noise of the report's samples). Six variants: one fixed d, every sweet d, or every d of the interval
  without the order condition, each with and without the digit-sum sieve n ∈ A_b. Large candidate sets were sampled;
  at k = 17 the two interval variants were not run.
- **Result (measured):** nothing reaches 3b/4 for any k ≥ 9; the best D/b are 0.660, 0.714, 0.700, 0.686, 0.682,
  0.677, 0.674 at k = 9, 10, 11, 13, 14, 15, 17. The two edits gain 0.000–0.006, except where the request's fixed
  values are not sweet (125 at k = 14, 163 at k = 15: +0.013 and +0.072). 3/4 is reached only at k = 5, 6, 7, which
  already have witnesses. The best known D/b at k = 10 is now 0.7139 (D = 731; d = 23, a = 1899, r = 11245, m = 204;
  re-derived by separate code), above the earlier 0.706. Every maximum witness for k ≤ 15 was re-derived (38 of 38);
  those for k = 17 were not.
- **Trust:** measured; a stand-in, not the requested algorithm.

"""

f="EXPERIMENTS.md"
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
rep(f,hdr,hdr+C6A2+C6C3)

# FOR-DAN
f="DAN12/FOR-DAN.md"
rep(f,"2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; `C6A/`, `C6M/`), with witnesses at\nk = 3, 5, 6, 7",
      "2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; `C6A/`, `C6M/`; for k ≥ 36 also in\nLean, audited, `F6A/`), with witnesses at\nk = 3, 5, 6, 7")
rep(f,"is proved for every base 2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; below), with witnesses",
      "is proved for every base 2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; below; its correctness condition for the explicit root is in Lean, audited, for every k ≥ 36), with witnesses")
rep(f,"the constructive form (3b/4 for b = 2ᵏ) is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice),",
      "the constructive form (3b/4 for b = 2ᵏ) is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; for k ≥ 36 in Lean, audited, without the running time),")
rep(f,"`conj6constructive` is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs,\n  checked twice; `C6A/`, `C6M/`)",
      "`conj6constructive` is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs,\n  checked twice; `C6A/`, `C6M/`; in Lean, audited, only its correctness condition for the explicit root and k ≥ 36,\n  `F6A.conj6_constructive`, which does not imply `conj6constructive`)")
LEANP = """contributor, issue 7).

**The constructive form for k ≥ 36 in Lean (proved and audited, 2026-12-14; `F6A/`).** Two theorems, verbatim from
`F6A/conj6a/F6A/Main.lean`: `conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k → root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k
≤ 4 * Niceness.distinctLetters (2 ^ k) (root k)`, and `conj6_family`, which is your `conj6` word for word with
`Admissible b` replaced by `b ∈ powTwoFamily` (θ = 3/4 and threshold 2³⁶ as witnesses), hence weaker than `conj6` (the
audit proved in Lean that the family lies inside the admissible bases). `conj6_constructive` gives exactly the
correctness condition of your `conj6constructive` for the explicit root, for k ≥ 36, and nothing about a RAM
program, a cost bound or small b: it does not imply `conj6constructive`. `root` is a closed, computable definition
(its only search is a bounded `Nat.findGreatest`); an independent audit (`F6A/conj6a/AUDIT.md`) evaluated it at k = 5,
6, 7, 14, 15, 18, 19 and showed it equal to the written n_k above (all parameters at the 303 admissible k ≤ 420 with a
canonical member, the full integers at k = 14, 15, 18, 19, and an argument from the 12-periodicity of j for every
k ≥ 22). Package `conj6a`, library `F6A`, nine modules, 4,551 lines, 104 statements, three standard axioms; made from a
design and a skeleton by seven proving legs of 15–35 minutes, with no statement of the design changed and no
hypothesis added. The design lowered the hand threshold from 42 to 36 by a simpler count (4/5 of the alphabet instead of
5/6). The audit rebuilt it from scratch on a separate checkout (all exit 0, no `sorry`), checked the hashes of the
pinned statement files, found every grep hit harmless and nothing vacuous; it did not read the proofs (the kernel is the
evidence). **Limits:** weaker in range than the written theorem: the admissible k = 27, 29, 30, 31, 33, 34, 35 are covered
only by the written proof and its computations (k = 31 also by the Mersenne-prime theorem); polynomial running time is
not formalised. No human has read it."""
rep(f,"contributor, issue 7).",LEANP)
rep(f,"C6M.1, C6A.1, C6W.1,","C6M.1, C6A.1, C6A.2, C6W.1, C6C.3,")

# DAN12/README.md
f="DAN12/README.md"
rep(f,"C6W.1 (contributed by Lumen, verified here): witnesses at k = 18, 21, 22, 23, 25, 26, so not settled only at k ∈ {9, 10, 11, 14, 15} |",
      "C6W.1 (contributed by Lumen, verified here): witnesses at k = 18, 21, 22, 23, 25, 26, so not settled only at k ∈ {9, 10, 11, 14, 15}; **C6A.2 (2026-12-14, Lean, audited): `conj6_constructive` for every k ≥ 36 with 4 ∤ k (explicit computable root = the written n_k; no running time; k = 27, 29–35 written only; does not imply `conj6constructive`) and `conj6_family` (`conj6` on the family, weaker), `F6A/`**; C6C.3 (measured): a requested check run on a stand-in family, nothing at 3b/4 for k ≥ 9 |")
rep(f,"Log (newest first):\n","Log (newest first):\n- 2026-12-14 21:45 UTC: **C6A.2 recorded**: #6 constructive form in Lean for every k ≥ 36 with 4 ∤ k (`conj6_constructive`, `conj6_family`), audited; weaker in range than C6A.1, no running time. C6C.3 recorded (stand-in check, negative).\n")

# PUBLIC/README.md
f="PUBLIC/README.md"
rep(f,"**Constructive form:** proved for every k ≥ 27 with 4 ∤ k and for k = 13, 17, 19;",
      "**Constructive form:** proved for every k ≥ 27 with 4 ∤ k (in Lean for k ≥ 36) and for k = 13, 17, 19;")
rep(f,"| Lean (existence); written proofs, checked twice (constructive); contributed witnesses, verified here |",
      "| Lean (existence; constructive for k ≥ 36, audited); written proofs, checked twice; contributed witnesses, verified here |")
rep(f,"[`C6A/`](C6A/), [`contrib/lumen/c6-witnesses/`]","[`C6A/`](C6A/), [`F6A/`](F6A/), [`contrib/lumen/c6-witnesses/`]")

# OPEN.md
f="PUBLIC/OPEN.md"
rep(f,"- **(a) Conjecture 6, constructive form.** A Lean formalisation of the theorem for large k (`C6A/`) is being\n  designed.\n- **(b) Conjecture 12, b − 1 = 3·prime.**","- **(a) Conjecture 12, b − 1 = 3·prime.**")
rep(f,"- **(c) Conjecture 12, exact computations.**","- **(b) Conjecture 12, exact computations.**")
rep(f,"- **(d) Conjecture 1.** The base-32 count","- **(c) Conjecture 1.** The base-32 count")
rep(f,"Proved for\n  every k ≥ 27 (`C6A/`) and for k = 13, 17, 19 (`C6M/`);","Proved for\n  every k ≥ 27 (`C6A/`; in Lean for k ≥ 36, `F6A/`) and for k = 13, 17, 19 (`C6M/`);")
rep(f,"`EXPERIMENTS.md` C6C.2). A witness for each of these five k would complete the constructive form for the whole family.\n",
      "`EXPERIMENTS.md` C6C.2). A witness for each of these five k would complete the constructive form for the whole family.\n"
      "  Separately, not claimed: Lean for the admissible k = 27, 29–35 of the written theorem (they need the full 5/6 lane\n"
      "  bound: the design estimates about five more legs; `F6A/BLUEPRINT-F6A.md`).\n")
rep(f,"Updated 2026-12-14 20:21 UTC.","Updated 2026-12-14 21:45 UTC.")

# CONTRIBUTING
f="PUBLIC/CONTRIBUTING.md"
rep(f,"Requirements, the same for all twelve packages:","Requirements, the same for all thirteen packages:")
rep(f,"- `LEAN7/pkg` (no local path);\n","- `LEAN7/pkg` (no local path);\n- `F6A/conj6a` (no local path: its `lakefile.toml` requires only Mathlib `v4.36.0` and the conjectures repository at\n  `7eb2feab…`; `autoImplicit = false`; default target `F6A`);\n")

# DEAD-ENDS
f="PUBLIC/DEAD-ENDS.md"
anchor="| C6C.0; `C6C/NOTES.md` |\n"
rep(f,anchor,anchor+"| **The sweet-spot rational family at b = 2ᵏ, with d over an interval and no digit-sum sieve** (2026-12-14, a stand-in for a requested algorithm whose text is not public) | [M] Nothing reaches 3b/4 for k ≥ 9 (k = 5…17; best 0.660, 0.714, 0.700, 0.686, 0.682, 0.677, 0.674 at k = 9, 10, 11, 13, 14, 15, 17); the two edits gain 0.000–0.006 except where the requested fixed d is not sweet | C6C.3; `C6C/variant-1214/NOTES.md` |\n")

# publish.py
f="PUBLIC/publish.py"
rep(f,'    ("C6A", "C6A"),   # __pycache__ and binaries skipped\n',
      '    ("C6A", "C6A"),   # __pycache__ and binaries skipped\n    ("F6A", "F6A"),   # without scratch-6a-snapshot, BRIEF-LEG.md, ar-work, ct-work: EXCLUDE_PREFIXES\n')
rep(f,'"C6W.1", "C12.18",','"C6W.1", "C12.18", "C6A.2", "C6C.3",')
rep(f,'                    "PUSH24/XII13/rangeA/merged.t")',
      '                    "PUSH24/XII13/rangeA/merged.t",\n                    "F6A/scratch-6a-snapshot/", "F6A/BRIEF-LEG.md", "F6A/ar-work/", "F6A/ct-work/")')
rep(f,'"F12/conj12p/lake-manifest.json", "F12/conj12p/lean-toolchain", "F12/conj12p/audit/Audit.lean")',
      '"F12/conj12p/lake-manifest.json", "F12/conj12p/lean-toolchain", "F12/conj12p/audit/Audit.lean",\n                         "F6A/conj6a/F6A/", "F6A/conj6a/F6A.lean", "F6A/conj6a/Check.lean", "F6A/conj6a/lakefile.toml",\n                         "F6A/conj6a/lake-manifest.json", "F6A/conj6a/lean-toolchain", "F6A/conj6a/audit/Audit.lean",\n                         "F6A/conj6a/audit/Audit2.lean")')
print("ok")
