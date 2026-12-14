import os, re, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs, flex=False):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        if flex:
            pat=re.sub(r'(\\ )+', r'\\s+', re.escape(old)); m=list(re.finditer(pat,s)); assert len(m)==1,(p,old[:60],len(m))
            s=s[:m[0].start()]+new+s[m[0].end():]
        else:
            assert s.count(old)==1,(p,old[:70],s.count(old)); s=s.replace(old,new,1)
    open(p,'w',encoding='utf-8').write(s)
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
STATE=('conjecture 12 holds for every base b = 9M + 1 with M prime and M ≥ 1,000,000 (M ≥ 4,775,437 by Theorem C; '
 '1,777,778 ≤ M < 4,775,437 by Theorems A, B and the bridge; 10⁶ ≤ M ≤ 1,777,777 by Corollary 5 of `PUSH24/XII9`), and '
 'for M ≤ 111,111 by the run to 10⁶; not covered: the 67,954 bases with 111,119 ≤ M ≤ 999,983 (they need the all-digit '
 'program; a computation, not yet run), so "every base with b − 1 = 9·prime" is not yet claimed. This is the first '
 'infinite family of composite b − 1 for which the conjecture is proved from a threshold on; nothing is proved for '
 'b − 1 = 3·prime or 8·prime (the author\'s estimates in `PROOF.md` §10: exact counting would close the 3M class digits '
 'only from M ≈ 1.2·10⁹, the 8M class τ = ±24 from M ≈ 10⁵ once the lemmas are rewritten for g = 4; estimates, not '
 'proofs), for other cofactors, or for b − 1 without a large prime factor')
PARA=('**The bases b = 9M + 1, M prime ≥ 10⁶: conjecture 12 holds (written proofs, each checked once, with exact '
 'computations that are part of the result; 2026-12-14; `PUSH24/XII10/`; not in Lean).** In the wording of the check '
 '(`PUSH24/XII10/CHECK.md`), with E = ⌈177m/2000⌉: **Theorem A** (exact counting, the five residual classes with 3 | x): '
 'for a prime M ≥ M_A every digit of the class has both ends ≤ E − 1, with M_A = 1,552,263 for (2; ±3), 16,161,395 for '
 '(4; ±1), 388,061 for (4; ±3), 271,314 for (6; ±3), 136,820 for (8; ±1), except the two digits (m ± 3)/2, which need '
 '311,261. **Theorem B** (the 16 classes with 3 ∤ x still listed at M = 1,777,778): for every prime M ≥ 1,777,778 every '
 'digit of these classes has both ends ≤ E − 1, by a certificate with Hann weights and a discrepancy lemma (bound 0.46518 '
 '< ½), except a finite, completely listed set of 150,870 digits at 25,037 primes, each with an exhibited collision in '
 'both ends (a computation that is part of the theorem). **Theorem D**: for M ≥ 4,775,437 no nice word has both runs '
 'long and a digit of (4; ±1) with the other in that class or in 𝒦₉ (through the middle of the word and an integrality '
 'step). **Theorem C: for every prime M ≥ 4,775,437 the base 9M + 1 has no nice two-run number**; for 1,777,778 ≤ M < '
 '4,775,437 a nice word must contain a (4; ±1) digit with a long end, and the bridge over these 200,353 primes found '
 'every one of their 400,526 such digits to have a collision in both ends (run and verified by the checker). The '
 'checker found no error: it reproduced every constant, the class lists and both exceptional computations by its own '
 'code (301,740 and 801,052 witnesses verified by its own digit formulas), computed exact ends on 5,000 primes of the '
 'bridge (none long), searched 304 primes up to 240,209,369 (55,278 residual digits, none with a long end) and tested '
 'the discrepancy lemma on 110,592 comparisons; its two gaps (a bound for the digits (m ± 3)/2 to be read as '
 '(M − 3)/4 − 9; "exactly 25,037 primes" is a computed fact) and two slips (a constant 1.00061, not 1.0007; the witness '
 'file not kept by the script, now kept by the check) are noted at the top of `PROOF.md` (checked text `PROOF-v1.md`). '
 'Not checked: the cited inputs of XII-5, XII-7, XII-8 and XII-9 beyond their hypotheses, some Taylor constants of a '
 'lemma by hand only. The state: '+STATE+'. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII9/`)')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII9/`)','**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII10/`)'),
 ('for 9M a reduction leaves 32 residual classes (Theorem 4), settled by computation only for prime 10⁶ ≤ M ≤ 1,777,777 (with M ≤ 111,111 from the run to 10⁶; 111,119 ≤ M ≤ 999,983 not run);',
  'for 9M the conjecture is proved for every prime M ≥ 10⁶ (Theorems A–D and computations, checked once) and holds for\nM ≤ 111,111 by the run to 10⁶; the 67,954 bases with 111,119 ≤ M ≤ 999,983 are not run;'),
 ('the range 1,000,000–6,880,923 not yet covered |','the range 1,000,000–6,880,923 not yet covered; for b − 1 = 9·prime proved (written, checked once) when (b − 1)/9 ≥ 10⁶, with 111,119 ≤ (b − 1)/9 ≤ 999,983 not run |'),
 ('so the conjecture is not yet established even for every base with b − 1 prime.**','so the conjecture is not yet established even for every base with b − 1 prime; and (added 2026-12-14) for every base\nb = 9M + 1 with M prime ≥ 10⁶ (written proofs checked once, with computations; `PUSH24/XII9/`, `PUSH24/XII10/`), the bases\nwith 111,119 ≤ M ≤ 999,983 not yet run.**'),
 ('C12.0–C12.12,','C12.0–C12.13,'),
],flex=True)
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.13 Conjecture 12 for b = 9M + 1, M prime ≥ 10⁶: Theorems A, B, D and C, written and checked once, with computations; the bases 111,119 ≤ M ≤ 999,983 not run (2026-12-14 10:36–14:07 UTC; ivory and eventeo; `PUSH24/XII10/`)

Builds on C12.10 (XII-8 Theorem 3) and C12.12 (XII-9: Proposition A, Theorem W, Theorem 4, Corollary 5). Setting
b = 9M + 1, m = 9M, M prime, E = ⌈177m/2000⌉; wording from `CHECK.md`.

- **Theorem A** (exact counting, XII-7 Lemma R, on the five residual classes with 3 | x): for prime M ≥ M_A every digit
  of the class has J, K ≤ E − 1: M_A = 1,552,263 (2; ±3), **16,161,395 (4; ±1)**, 388,061 (4; ±3), 271,314 (6; ±3),
  136,820 (8; ±1) except the two digits (m ± 3)/2, which need 311,261.
- **Theorem B** (the 16 classes with 3 ∤ x still listed at M₀ = 1,777,778: (2; ±τ), τ ∈ {7, 11, 25, 29, 43, 47, 61, 65};
  (4; ±τ), τ ∈ {5, 13, 23, 31, 41, 49, 59, 67}): for every prime M ≥ 1,777,778 every digit has J, K ≤ E − 1, (a) by a
  certificate with Hann weights and a discrepancy lemma (Theorem 1w, Lemmas 8, 9; bound 0.46518 < ½ at M₀,
  non-increasing), or (b) the digit is one of the **150,870 exceptional digits at 25,037 primes** (all ≤ 18,049,792,417;
  found as prime divisors of 129,152 integers below 1.9·10¹⁰), each with an exhibited collision in both windows
  (Computation X, part of the theorem).
- **Theorem D:** M ≥ 4,775,437 prime, a ≠ c in 𝒞₄ ∪ 𝒦₉ (𝒞₄ = (4; ±1)), not both in 𝒦₉, both runs ≥ 4m/45 − 3.8: not
  nice (XII-8 Theorem 2 in the middle of the word, and an integrality step: the congruence becomes an integer equation
  below M; (4, 2), (2, 4) impossible by 2-adic valuation; (4, 4) gives c = a or a + c = m).
- **Theorem C:** for every prime **M ≥ 4,775,437** the base 9M + 1 has no nice two-run number; for 1,777,778 ≤ M <
  4,775,437 a nice word must contain a (4; ±1) digit with an end ≥ E on its side.
- **Bridge** (`probe.c`, `bridge_run.sh`; run and verified by the checker, 12:56 UTC): the 200,353 primes 1,777,778 ≤
  M < 4,775,437: all 400,526 digits of class (4; ±1) (at 133,555 of the bases) have a collision in both windows; 0
  undecided; `bridge_merge.py` VERIFIED.
- **Check** (`CHECK.md`, an independent Opus agent, 12:49–14:07 UTC, code `check2/`): **no ERROR.** Every constant
  reproduced by own code (lists at M₀: 17 + 49 classes, the 16; thresholds M_A and 311,261; totals of Theorem B, largest
  0.46518; Theorem D bounds 0.41011 and 0.27397). Computation X re-done independently (same 30,213 triples, 25,037 primes,
  150,870 digits; **301,740 witnesses** correct by own digit formulas). Bridge: own lists byte-identical for all 200,353
  primes; **801,052 witnesses** correct; exact ends on **5,000 primes** (9,928 digits), none ≥ E (largest 0.0382·m).
  Counterexample search: **304 primes up to 240,209,369, 55,278 residual digits**, no end ≥ E. Lemma 9 at exact values on
  **110,592 comparisons** (108,000 + 2,592), largest ratio 0.4286. Two GAPs (the bound for (m ± 3)/2 is (M − 3)/4 − 9, the
  profile still valid; "exactly 25,037 primes" is a computed fact, reproduced both ways) and two SLIPs (Lemma 8(c)
  factor 1.00061, not 1.0007; `compX.sh` deletes the witness file, regenerated identically): recorded as a note at the
  top of `PROOF.md` (checked text `PROOF-v1.md`). Not checked: the cited inputs beyond their hypotheses (XII-7 Lemma R
  re-proved); Lemma 8(d)'s Taylor constants only roughly; nothing below 10⁶.
- **Exact state:** """+STATE+""".
- **Trust:** written proofs, each checked once; the computations are part of the result. Not in Lean. No human has
  read it.

""")])
R='PUBLIC/README.md'
edit(R,[
("or m ≥ 6,880,923 (Theorem P, written); the prime m between 10⁶ and 6,880,923 are open;",
 "or m ≥ 6,880,923 (Theorem P, written); the prime m between 10⁶ and 6,880,923 are open; and when m = 9·prime with m/9 ≥ 10⁶ (written, checked once; 67,954 smaller bases not yet run);"),
("two further families and one mixed pair partly closed (Theorems M3, MixGF);","Theorems M3, MixGF close more pairs;"),
("(which closes no base above 10⁶); for m = 9·prime a reduction leaves 32 residual classes, settled by computation only for 10⁶ ≤ m/9 ≤ 1,777,777.",
 "(which closes no base above 10⁶)."),
("[`PUSH24/XII9/`](PUSH24/XII9/), [`F12/`](F12/) |","[`PUSH24/XII9/`](PUSH24/XII9/), [`PUSH24/XII10/`](PUSH24/XII10/), [`F12/`](F12/) |"),
])
edit('DAN12/README.md',[
("goal (every M ≥ M₀) not reached.","goal (every M ≥ M₀) not reached. **C12.13 (checked once, with computations): no nice two-run root for b = 9M + 1, M prime ≥ 10⁶** (Theorem C from 4,775,437; Theorems A, B and the bridge below; Corollary 5 to 1,777,777); 111,119 ≤ M ≤ 999,983 not run."),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.13 recorded**: #12 holds for every b = 9M + 1 with M prime ≥ 10⁶ (XII10 Theorems A, B, C, D + bridge; checked once); 111,119 ≤ M ≤ 999,983 not run; first infinite composite family.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.13 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` XII10 paragraph, head line, row 12, \"What remains\" (2); `PUBLIC/README.md` row 12; `DAN12/README.md`; `publish.py`: XII10 without raw outputs, C12.13). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C6M.1", "BX.5",','"C6M.1", "BX.5", "C12.13",'),
('    ("PUSH24/XII9", "PUSH24/XII9"),','    ("PUSH24/XII10", "PUSH24/XII10"),   # raw outputs excluded: EXCLUDE_PREFIXES; binaries skipped\n    ("PUSH24/XII9", "PUSH24/XII9"),'),
('"PUSH24/XII9/kt_low.", "PUSH24/XII9/rd65/", "PUSH24/XII9/check2/author_rd")',
 '"PUSH24/XII9/kt_low.", "PUSH24/XII9/rd65/", "PUSH24/XII9/check2/author_rd",\n                    # XII10: raw per-prime and per-digit outputs (the inputs/outputs of Computation X and the bridge, the checker\'s raw dumps)\n                    "PUSH24/XII10/exc_digits.in", "PUSH24/XII10/exc.out", "PUSH24/XII10/exc_probe.S.out",\n                    "PUSH24/XII10/check2/out/br_c41", "PUSH24/XII10/check2/out/C1.out", "PUSH24/XII10/check2/out/C2.out",\n                    "PUSH24/XII10/check2/out/ends.out", "PUSH24/XII10/check2/out/fac.out", "PUSH24/XII10/check2/out/myexc_digits",\n                    "PUSH24/XII10/check2/out/near.")'),
])
