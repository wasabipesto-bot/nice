import os, re, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs, flex=True):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        pat=re.sub(r'(\\ )+', r'\\s+', re.escape(old)) if flex else re.escape(old)
        m=list(re.finditer(pat,s)); assert len(m)==1,(p,old[:70],len(m))
        s=s[:m[0].start()]+new+s[m[0].end():]
    open(p,'w',encoding='utf-8').write(s)
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
STATE=('for b − 1 = 3·prime the conjecture is closed for M ≥ 10,819,336 (Theorem C with the bridge, resting on Theorem E '
 'of `PUSH24/XII12` and Theorem 3 of `PUSH24/XII8`) and for M ≤ 333,333 (the exact run to 10⁶); not covered: '
 '333,334 ≤ M < 10,819,336 (two computations: a class-restricted prober for 3,700,000 ≤ M < 10,819,336, being run now; '
 'all digits below 3,700,000, which the exact run to 16,000,000 in progress will cover up to M = 5,333,333), so "every '
 'base with b − 1 = 3·prime" is not yet claimed; nothing here for 8·prime, other cofactors, or b − 1 without a large '
 'prime factor')
PARA=('**The bases b = 3M + 1, M prime ≥ 10,819,336: conjecture 12 holds (written proofs, each checked once, with '
 'computations that are part of the result; 2026-12-14; `PUSH24/XII13/`; not in Lean).** In the wording of the check '
 '(`PUSH24/XII13/CHECK.md`), with (H) the class end bound for 𝒦₃(3M) (every class digit has J, K ≤ L − ⌈7m/100⌉; '
 'Theorem E above gives it for every prime M ≥ 631): **Theorem R.** Let M ≥ 3,700,000 be prime and assume (H); a nice '
 'two-run number in base 3M + 1 has a digit with a long end (≥ ⌈7m/100⌉ on its own side) in the listed classes; for '
 'M ≥ 10,819,336 that digit has 3 ∤ x, τ(x) = ±τ, τ ≤ 22 and M below the threshold of τ. **Theorem D.** Let '
 'M ≥ 2,000,000 be prime, a ≠ c in 𝒮(3M) = ∪_{1≤t≤6}(1; ±t) (the slow class and the classes (1; ±t), 2 ≤ t ≤ 6), '
 'u + v = L and min(u, v) ≥ ⌈7m/100⌉; then [a]^u[c]^v is not nice (through the middle of the word). **Theorem C.** '
 'For every prime M ≥ 44,184,955, under (H), base 3M + 1 has no nice two-run number; with the bridge run over every '
 'prime 10,819,336 ≤ M < 44,184,955 (1,956,491 primes, 24,414,730 digits, no digit-end undecided; run after the '
 'maintainer allowed it and audited by the checker) and the second exceptional computation, the same holds for every '
 'prime M ≥ 10,819,336. The method: the classification for cofactor 3 at 7/100; exact counting for the classes with '
 '3 | x; a weighted certificate with a discrepancy lemma for 3 ∤ x and |τ| ≥ 11; exact counting on sublattices modulo '
 '3 for |τ| ≤ 10 (new); exceptional digits by computation (199,268 and 524,508 witnesses); six special digits (1, 2, 3, '
 'm − 1, m − 2, m − 3) by a separate lemma. Measured only: on 199 bases with all digits the largest end outside the '
 'slow class is 0.0565·m. An independent checker found no error: its own case-by-case assembly of Theorem C matches '
 'the author\'s; it recomputed the class lists, the thresholds and Theorem D\'s bounds; it verified all 199,268 and '
 '524,508 witnesses with its own code; it audited the bridge (its own prime count, its own digit lists and exact ends '
 'on 6,000 primes of the range); and a counterexample search on 300 primes from 4.42·10⁷ to 9.9·10⁸ with 49,448 exact '
 'digit-ends found none (largest (K(a) + J(c))/L seen: 0.921). Its two minor gaps (the thresholds are evaluated in '
 'double precision, margins down to 1.15·10⁻⁹, each reproduced to the integer; the constants of the weighted '
 'certificate not recomputed from the transforms) and its slips are noted at the top of `PROOF.md` (checked text '
 '`PROOF-v1.md`). Not checked by it: (H) itself, the cited inputs, Theorem D on a real word (none exists in its data), '
 'the bridge run\'s internals beyond the sample, the ranges below 10,819,336. The state: '+STATE+'. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII12/`)')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII12/`)','**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII13/`)'),
 ('still open there: words with a digit outside the classes (including mixed pairs), unbalanced splits for 8M (for 3M the class end bound, Theorem E, leaves no class pair from M ≥ 367,001 on, checked once), and every other cofactor; for 9M the conjecture is proved for every prime M ≥ 10⁶ (Theorems A–D and computations, checked twice) and holds for M ≤ 111,111 by the run to 10⁶; the 67,954 bases with 111,119 ≤ M ≤ 999,983 are not run;',
  'two cofactors are now proved from a threshold: 9M for every prime M ≥ 10⁶ (Theorems A–D and computations, checked twice; M ≤ 111,111 by the run to 10⁶; the 67,954 bases with 111,119 ≤ M ≤ 999,983 not run) and 3M for every prime M ≥ 10,819,336 (Theorems E, R, D, C and computations, checked once; M ≤ 333,333 by the run to 10⁶; 333,334 ≤ M < 10,819,336 not yet computed); still open: 8M (words with a digit outside the classes and the unbalanced splits) and every other cofactor;'),
 ('with 111,119 ≤ (b − 1)/9 ≤ 999,983 not run |','with 111,119 ≤ (b − 1)/9 ≤ 999,983 not run; for b − 1 = 3·prime proved (written, checked once) when (b − 1)/3 ≥ 10,819,336, with 333,334 ≤ (b − 1)/3 < 10,819,336 not run |'),
 ('not yet run; and (added 2026-12-14) the constructive form','not yet run; and (added 2026-12-14) for every base b = 3M + 1 with M prime ≥ 10,819,336 (written proofs checked once, with\ncomputations; `PUSH24/XII12/`, `PUSH24/XII13/`), the bases with 333,334 ≤ M < 10,819,336 not yet computed; and (added\n2026-12-14) the constructive form'),
 ('C12.0–C12.15,','C12.0–C12.16,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.16 Conjecture 12 for b = 3M + 1, M prime ≥ 10,819,336: Theorems R, D and C, written and checked once, with computations; 333,334 ≤ M < 10,819,336 not yet computed (2026-12-14 17:05–19:05 UTC; ivory and eventeo; `PUSH24/XII13/`)

Hypothesis (H): every x ∈ 𝒦₃(3M) = (1; ±1) has J(x), K(x) ≤ L − ⌈7m/100⌉; Theorem E of C12.15 gives it for every
prime M ≥ 631. Builds on C12.10 (Theorem 3), C12.12, C12.13. Wording from `CHECK.md`.

- **Theorem R:** M ≥ 3,700,000 prime, (H): a nice two-run number in base 3M + 1 has a digit with a long end
  (≥ E = ⌈7m/100⌉ on its own side) in the classes (a); for M ≥ 10,819,336 that digit has 3 ∤ x, τ(x) = ±τ, τ ≤ 22
  and M below the threshold of τ (part (c) needs Computation X₂).
- **Theorem D:** M ≥ 2,000,000 prime, a ≠ c ∈ 𝒮(3M) = ∪_{1≤t≤6}(1; ±t), u + v = L, min(u, v) ≥ ⌈7m/100⌉: not nice
  (XII-8 Theorem 2 and Lemma 5 with G = 3, θ = 7/100; through the middle of the word).
- **Theorem C:** M ≥ 44,184,955 prime, (H): base 3M + 1 has no nice two-run number. **With the bridge run and X₂, the
  same for every prime M ≥ 10,819,336.** Bridge (`bridgeB.sh`, run 18:23–18:27 UTC after the maintainer allowed it):
  every prime 10,819,336 ≤ M < 44,184,955, 1,956,491 primes, 24,414,730 digits, 0 digit-ends undecided
  (`bridgeB.out`; validation sample `bridgeB.sample`: 50,248 witnesses, 0 wrong).
- **Method:** classification for cofactor 3 at 7/100 (Proposition A); exact counting for the classes with 3 | x
  (Theorem A3); a weighted certificate with a discrepancy lemma for 3 ∤ x, |τ| ≥ 11 (Theorem B); exact counting on
  sublattices modulo 3 for |τ| ≤ 10 (Theorem A1, new); exceptional digits by computation (X: 48,030 primes, 99,634
  digits, 199,268 witnesses; X₂: 126,026 primes, 262,254 digits, 524,508 witnesses); the six digits 1, 2, 3, m − 1,
  m − 2, m − 3 by Lemma E.
- **Measured only:** KT-0, 199 bases with all digits: largest end outside 𝒦₃ 0.0565·m (class (1; ±2)); no digit with
  3 ∤ x has an end ≥ m/25.
- **Check** (`CHECK.md`, an independent Opus agent, 18:15–19:05 UTC, code `check2/`): **no ERROR.** Own assembly of
  Theorem C matches §10; class lists, the thresholds of A1, A3 and D recomputed (identical); all 199,268 + 524,508
  witnesses verified by own code (0 wrong), 2,200 primes each enumerated independently; the bridge audited: own prime
  count (1,956,491), own digit lists on 6,000 primes (82,790 digits, 0 mismatches) and exact ends (largest 0.00058·m);
  counterexample search on 300 primes from 4.42·10⁷ to 9.9·10⁸, 49,448 exact digit-ends: none; largest
  (K(a) + J(c))/L over 58,696 ordered pairs of 𝒮: 0.921 (no candidate word). GAP 1: thresholds in double precision
  (margins down to 1.15·10⁻⁹, each reproduced to the integer); GAP 2: Theorem B's Hann constants not recomputed from
  the transforms (the assembly and measured values checked). SLIPs: stale "not run" and "no check" sentences; |D|
  bounds stated differently in §9 and `thresholds.out`; a step behind "λ₃M − 3" not written (noted at the top of
  `PROOF.md`, checked text `PROOF-v1.md`). Not checked: (H), the cited inputs, Hann constants, Lemma E for m − 2, m − 3
  line by line, Theorem D on a real word, the bridge internals beyond the sample, the ranges below 10,819,336.
- **State:** """+STATE+""".
- **Trust:** written proofs, each checked once; the computations are part of the result. Not in Lean. No human has
  read it. Not published: nothing excluded except `__pycache__` and binaries.

""")])
edit('PUBLIC/README.md',[
("for m = 3·prime, m/3 ≥ 367,001, none with both digits in its slow class (checked once);","and when m = 3·prime with m/3 ≥ 10,819,336 (checked once; smaller bases not all run);"),
("**Not proved:** other composite m; for m = 3·prime and 8·prime the digits outside the classes (8·prime: also unbalanced class pairs).","**Not proved:** other composite m; for m = 8·prime the digits outside the classes and unbalanced class pairs."),
("[`PUSH24/XII12/`](PUSH24/XII12/), [`F12/`](F12/) |","[`PUSH24/XII12/`](PUSH24/XII12/), [`PUSH24/XII13/`](PUSH24/XII13/), [`F12/`](F12/) |"),
],flex=False)
s=open('PUBLIC/OPEN.md',encoding='utf-8').read()
a=s.index('- **(b) Conjecture 12, b − 1 = 3·prime.**'); b=s.index('- **(c) Conjecture 12, exact computations.**')
s=s[:a]+'- **(b) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 10,819,336 (`PUSH24/XII12/`, `PUSH24/XII13/`); the\n  finite range below is being computed here.\n'+s[b:]
o="outside the classes, as in `PUSH24/XII9/` and `PUSH24/XII10/`."
assert s.count(o)==1
s=s.replace(o,"outside the classes, as in `PUSH24/XII9/`, `PUSH24/XII10/` and, for an odd cofactor, `PUSH24/XII13/` (the model\n  for 3·prime); an even cofactor makes every listed class residual (`PUSH24/XII9/PROOF.md` §9).")
s=re.sub(r'Updated 2026-12-14 \d\d:\d\d UTC\.','Updated 2026-12-14 '+T+' UTC.',s)
open('PUBLIC/OPEN.md','w',encoding='utf-8').write(s)
edit('DAN12/README.md',[
("C12.14 (measured): per-base cover check","**C12.16 (checked once, with computations): no nice two-run root for b = 3M + 1, M prime ≥ 10,819,336** (Theorems R, D, C + bridge; under Theorem E); 333,334 ≤ M < 10,819,336 not yet computed. C12.14 (measured): per-base cover check"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.16 recorded**: #12 holds for every b = 3M + 1 with M prime ≥ 10,819,336 (XII13, checked once); 333,334 ≤ M < 10,819,336 not yet computed.\n"),
],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.16 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` XII13 paragraph, head line, row 12, \"What remains\" (2); `PUBLIC/README.md` row 12; `PUBLIC/OPEN.md` 1(b), 2(a); `DAN12/README.md`; `publish.py`: XII13, C12.16). Nothing pushed.\n\n")],flex=False)
edit('PUBLIC/publish.py',[
('"C12.15", "C6A.1",','"C12.15", "C6A.1", "C12.16",'),
('    ("PUSH24/XII12", "PUSH24/XII12"),','    ("PUSH24/XII13", "PUSH24/XII13"),   # every file under 0.2 MB; __pycache__ and binaries skipped\n    ("PUSH24/XII12", "PUSH24/XII12"),'),
],flex=False)
