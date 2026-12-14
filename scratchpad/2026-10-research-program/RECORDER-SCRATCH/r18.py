import os, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        assert s.count(old)==1,(p,old[:70],s.count(old)); s=s.replace(old,new,1)
    open(p,'w',encoding='utf-8').write(s)
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
STMT='''theorem conj12_prime : ∀ b n u v a c : ℕ, 16777216 ≤ b → Nat.Prime (b - 1) → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n'''
STATE=('for prime m = b − 1: b ≥ 2²⁴, Lean (audited); 6,880,923 ≤ m ≤ 2²⁴ − 2, written proof checked once, with an exact '
 'computation; m ≤ 1,000,000, exact computation (every base); **still not covered: the primes 1,000,000 < m < 6,880,923** '
 '(a computation, planned), so "every base with b − 1 prime" is not yet claimed')
LEANP=('**Conjecture 12 for b − 1 prime and b ≥ 2²⁴, in Lean and audited (2026-12-14; package `F12/conj12p/`).** The '
 'theorem `F12.conj12_prime` (Lean 4 with Mathlib; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only) '
 'states:\n\n```lean\n'+STMT+'\n```\n\n')
LEANP2=('An independent audit (`F12/conj12p/AUDIT.md`) rebuilt the package from its mirror with the pinned dependencies '
 'verified and found that this is exactly `Niceness.conj12` restricted to bases b ≥ 2²⁴ with b − 1 prime; a corollary in '
 'the literal shape of `conj12` with the two extra hypotheses compiles on the same three axioms. It is not `conj12` '
 'itself (that is for every base). Against Theorem P it is weaker by design: the Lean threshold 2²⁴ is above the '
 'written 14,287,922 (rational constants instead of transcendental ones, `F12/BLUEPRINT-F12.md` §0.1), and the '
 'statement that both ends are shorter than m/10 is not a Lean statement; the written proofs\' other parts are not in '
 'Lean. The method: the two-run number is reduced to its two ends by digit formulas proved in Lean; the certificate '
 'uses an explicit cosine polynomial as minorant instead of Poisson summation; the incomplete quadratic sums are '
 'bounded by Cauchy–Schwarz and one orthogonality relation, with no complete Gauss sum. Ten modules, 3,147 lines, '
 '89 statements; no statement of the design was changed and no hypothesis added. Below 2²⁴ the exact computation of '
 'Theorem P was extended to the 150,299 primes 14,287,922 ≤ m ≤ 2²⁴ − 2 (3,909,158 digits, a collision in both ends '
 'for each; verified by separate code; `PUSH24/XII7/NOTES.md`), so Theorem P\'s finite part now covers every prime '
 '6,880,923 ≤ m ≤ 16,777,214 (the digits 1 and m − 1 by the written Lemma X). The state for prime m: '+STATE+'. No '
 'human has read the Lean statements.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**A second program for the computation, and the measured cost of going further')
s=s[:a]+wrap(LEANP.split('\n\n```')[0])+'\n\n```lean\n'+STMT+'\n```\n\n'+wrap(LEANP2)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('(written proof, checked once, with an exact computation; `PUSH24/XII7/`); with the computation to 1,000,000 this leaves',
  '(written proof, checked once, with an exact computation; `PUSH24/XII7/`; and, added 2026-12-14, for b ≥ 2²⁴ in Lean and\naudited, `F12/conj12p/`); with the computation to 1,000,000 this leaves'),
 ('| not in Lean; Theorem M2 rests on the computation to base 100,000','| in Lean (audited) only for b − 1 prime and b ≥ 2²⁴; the rest not in Lean; Theorem M2 rests on the computation to base 100,000'),
 ('(1) prime m: only the finite range 1,000,000 < m < 6,880,923 remains, by computation (the validated program above reaches it; about 2,100 core-hours to 8·10⁶ measured);',
  '(1) prime m: only the finite range 1,000,000 < m < 6,880,923 remains, by computation (the validated program above reaches it; about 2,100 core-hours to 8·10⁶ measured); above it, b ≥ 2²⁴ is in Lean (audited) and 6,880,923 ≤ m ≤ 2²⁴ − 2 is a written proof checked once, with an exact computation;'),
 ('C12.0–C12.10,','C12.0–C12.11,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.11 Conjecture 12 for b − 1 prime and b ≥ 2²⁴ proved in Lean 4 and audited (`F12.conj12_prime`); Theorem P's exact computation extended to 2²⁴ − 2 (2026-12-14 06:56–09:40 UTC; ivory and eventeo; `F12/`, `PUSH24/XII7/`)

**Part 1: Lean.**

```lean
"""+STMT+"""
```

- **What it is** (`F12/conj12p/AUDIT.md`, comparison (i)): exactly `Niceness.conj12` restricted to bases b ≥ 2²⁴
  with b − 1 prime; a corollary in the literal shape of `conj12` with the two extra hypotheses
  (`audit_conj12_large_prime`) compiles. Axioms `propext`, `Classical.choice`, `Quot.sound`; the statement mentions
  only Lean core, Mathlib (`Nat.Prime`, `Nat.digits`) and his `Niceness.Nice`. Package `conj12p`, library `F12`, ten
  modules (Defs, Digits, Forms, Bridge, Trig, Split, Expsum, Cert, Endgame, Main), 3,147 lines (mirror), 89
  statements.
- **Method:** the two-run number is reduced to its two ends by digit formulas proved in Lean (no C12 input); the
  certificate uses an explicit cosine polynomial (`Psi`, closed form by telescoping) as minorant instead of Poisson
  summation; the Fejér-weighted incomplete quadratic sums are bounded by Cauchy–Schwarz and one orthogonality
  relation, with no complete Gauss sum (`F12/BLUEPRINT-F12.md` §6, departures D-1 to D-10).
- **How it was made** (PLAN State lines): line opened 06:56 UTC; design `BLUEPRINT-F12.md` done 08:28 (no kill
  criterion met; `blueprint_check.py`: 29 groups, 0 failures), accepted 08:37; skeleton (89 statements, 82 with
  `sorry`) 08:37; six legs (BRIDGE, CERT, EXPSUM, TRIG, DIGITS, ENDGAME) handed in 08:53–09:23, 14–30 minutes each;
  all in 09:25 (integration `ab57825`); audit 09:24–09:40. No statement of the design changed, no hypothesis added.
- **Audit** (an independent Opus agent; evidence `F12/conj12p/audit/`): **passes.** Mirror = `ab57825` byte for
  byte (15 files, sha256 in `audit/mirror-sha256.txt`); rebuilt on a separate checkout, every module exit 0, no
  `sorry`; pinned dependencies verified (conjectures repository at `7eb2feab…`, clean; `Basic.lean`,
  `Statements.lean` byte-identical to the reference copies); forbidden-token hits all harmless (one `by decide` on
  a closed fact, `autoImplicit = false`, three `noncomputable def`s); 835 constants, none outside `F12.`; no package
  definition enters the statement. Nothing vacuous: hypotheses satisfiable at b = 16,777,260 by an n that passes
  the length and digit-sum conditions. Comparisons: (i) conj12 restricted, as above; (ii) the literal reading;
  (iii) against Theorem P **weaker** by design (threshold 2²⁴ against 14,287,922; the ends statement "J, K < m/10"
  is not stated in Lean; the consequence is equivalent on the common range). Not checked: the written proofs, the
  range 6,880,923 ≤ m < 2²⁴ − 1 outside Lean, the claim that a ≠ c is unused, whether nice numbers exist at all in
  bases ≥ 2²⁴.
- **Limits:** not his `conj12` (that is for every base); Lean threshold 2²⁴, above the written 14,287,922 by design;
  "both ends shorter than m/10" is not a Lean statement; the written proofs' other parts are not in Lean.

**Part 2: the exact computation of `PUSH24/XII7` §4 extended to 2²⁴ − 2** (`PUSH24/XII7/NOTES.md`, last section;
08:39–08:48 UTC on eventeo): `gap.py` on the 150,299 primes 14,287,922 ≤ m ≤ 2²⁴ − 2 (two halves, 323 s and 337 s):
3,909,158 digits (x³ ≡ τ, 1 ≤ |τ| ≤ 12, x ∉ {1, m − 1}), a collision in both ends for each, none undecided
(`gap_14287922_16777214.out`). Verified by separate code (`ext24/`): own sieve (150,299 primes, first 14,287,961,
last 16,777,213), per-block prime and digit counts exact; `ends.c` (direct division) agrees with the probe on all
6,682 digits of the primes 1,000–3,000 and finds a collision in both ends for 200 random (m, x) of the new range,
each re-checked by closed forms, 0 failures. So Theorem P's finite part covers every prime 6,880,923 ≤ m ≤
16,777,214; the digits 1 and m − 1 there rest on the written Lemma X.

**State for prime m = b − 1:** b ≥ 2²⁴: Lean, audited. 6,880,923 ≤ m ≤ 2²⁴ − 2: written proof checked once, with an
exact computation. m ≤ 1,000,000: exact computation (every base). **Still not covered: the primes 1,000,000 < m <
6,880,923** (a computation, planned). "Every base with b − 1 prime" is not yet claimed.

""")])
edit('PUBLIC/README.md',[
("no nice two-run root in any base with m a prime ≥ 6,880,923 (Theorem P; the prime m between 1,000,000 and 6,880,923 are not yet covered);",
 "no nice two-run root when m is prime and b ≥ 2²⁴ (in Lean, audited) or m ≥ 6,880,923 (Theorem P, written); the prime m between 10⁶ and 6,880,923 are open;"),
("| count to a bound; written proofs, each checked once (Theorem P with an exact computation); not in Lean |",
 "| count to a bound; Lean (prime b − 1, b ≥ 2²⁴); written proofs, each checked once (Theorem P with an exact computation) |"),
("[`PUSH24/XII8/`](PUSH24/XII8/) |","[`PUSH24/XII8/`](PUSH24/XII8/), [`F12/`](F12/) |"),
])
edit('DAN12/README.md',[
("closes no base above 10⁶.","closes no base above 10⁶. C12.11: **Lean, audited** (`F12.conj12_prime`): no nice two-run root for b ≥ 2²⁴ with b − 1 prime (his conj12 restricted); Theorem P's computation extended to 2²⁴ − 2; prime b − 1 still uncovered in (10⁶, 6,880,923)."),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.11 recorded**: `F12.conj12_prime` (Lean, audited: conj12 for b ≥ 2²⁴, b − 1 prime); XII7 computation to 2²⁴ − 2; prime b − 1 in (10⁶, 6,880,923) not covered; #12 not settled.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.11 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` Lean paragraph, head line, row 12, \"What remains\" (1); `PUBLIC/README.md` row 12; `DAN12/README.md`; `publish.py`: `F12/` (Lean sources untransformed), C12.11). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C6C.1", "C12.10",','"C6C.1", "C12.10", "C12.11",'),
('    ("F5/conj5", "F5/conj5"),\n','    ("F5/conj5", "F5/conj5"),\n    ("F12/conj12p", "F12/conj12p"),\n    ("F12/BLUEPRINT-F12.md", "F12/BLUEPRINT-F12.md"), ("F12/BLUEPRINT-F12-NOTES.md", "F12/BLUEPRINT-F12-NOTES.md"),\n    ("F12/blueprint_check.py", "F12/blueprint_check.py"), ("F12/blueprint_check.out", "F12/blueprint_check.out"),\n    ("F12/extract_statements.py", "F12/extract_statements.py"),   # not scratch-12-snapshot/, eg-work/, BRIEF-LEG.md\n'),
('"F5/conj5/lake-manifest.json", "F5/conj5/lean-toolchain")','"F5/conj5/lake-manifest.json", "F5/conj5/lean-toolchain",\n                         "F12/conj12p/F12", "F12/conj12p/Check.lean", "F12/conj12p/lakefile.toml",\n                         "F12/conj12p/lake-manifest.json", "F12/conj12p/lean-toolchain", "F12/conj12p/audit/Audit.lean")'),
])
