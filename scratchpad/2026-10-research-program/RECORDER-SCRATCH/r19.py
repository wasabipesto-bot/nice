import os, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        assert s.count(old)==1,(p,old[:70],s.count(old)); s=s.replace(old,new,1)
    open(p,'w',encoding='utf-8').write(s)
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
COVER=('conjecture 12 holds, given the cited inputs, for the 55,010 bases b = 9M + 1 with M prime and 10⁶ ≤ M ≤ 1,777,777 '
 '(9,000,028 ≤ b ≤ 15,999,940), and, by the computation to 10⁶, for the bases 9M + 1 ≤ 10⁶ (M ≤ 111,111); the 67,954 '
 'bases with 111,119 ≤ M ≤ 999,983 are not run (planned). Theorem 4 alone closes no base, nothing is closed for '
 'M > 1,777,777, and the residual classes are open')
PARA=('**The bases b = 9M + 1, M prime: a reduction (written proof, checked once, 2026-12-14; Corollary 5 computed; not '
 'in Lean).** The goal set for this line, a complete theorem for every prime M ≥ M₀, was not reached. From '
 '`PUSH24/XII9/PROOF.md`, in the wording of its check (`PUSH24/XII9/CHECK.md`), with m = 9M and E = ⌈0.0885·m⌉: '
 '**Proposition A**: for M ≥ 10⁶ prime, a digit x with M ∤ x and J(x) ≥ E or K(x) ≥ E lies in one of 17 classes '
 '(q⁰; ±t) (3 | x: q⁰·x′³ ≡ t mod 3M, x = 3x′) or 78 classes (q⁰; ±τ) (3 ∤ x: q⁰·x³ ≡ τ mod m), the lists being the '
 'output of a computation that is part of the statement; **Theorem W** (walls with step G·q, m = G·M, G ≥ 3 odd, q odd, '
 'M ≥ 100·G·q·|τ|): every run of pairwise distinct cube digits has fewer than M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) '
 'elements, which is m/18 + O(√m) for G = 9 and sharp (the digit m − 3 at b = 1,000,072 has J = 55,558); **Theorem 4**: '
 'for M ≥ 10⁶ a nice two-run number in base 9M + 1 must use a digit of the residual set ℛ(m) (five classes with 3 | x, '
 '27 with 3 ∤ x, about 182 digits per base) whose own end is at least E; **Corollary 5**: for every prime '
 '1,000,000 ≤ M ≤ 1,777,777 (55,010 bases; 10,007,724 residual digits, each shown by an exhibited collision to have '
 'both ends below E) base 9M + 1 has no nice two-run number. Measured only: in a kill test over 9,357 bases with all '
 'digits, no digit outside the class 𝒦₉ had an end above 0.0645·m. An independent checker found no error and no gap '
 'that affects a statement: it reproduced the class lists by independent code (17 + 78 at 10⁶), matched the residual '
 'digit sets in 500 of the 55,010 bases (count and checksum) and found every one of their 91,554 digits to have both '
 'ends below E by exact definitional ends (largest 0.06196·m), confirmed the author\'s run complete, and found no '
 'counterexample to Proposition A or Theorem W in its samples; its two slips (a remark after Theorem W read too '
 'broadly, and the words "nearest fraction") were corrected in the text (checked version `PROOF-v1.md`). The exact '
 'consequence: '+COVER+'. What each residual class needs (the author\'s estimates, `PROOF.md` §8, not proofs): '
 'exact counting (Lemma R of `PUSH24/XII7`) for the five classes with 3 | x, from about M ≳ 10⁵–4·10⁵; for the 27 '
 'with 3 ∤ x a bound |V(jM)| ≤ 0.3 on the square sub-progressions, which would make them closable by the certificate '
 'for about M ≳ 10⁸; and a computation in between. For m = 3M, m = 8M and smooth m the author judges (§9, a judgement, '
 'not a proof) that nothing closes without a sharp end law. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII8/`)')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII8/`)','**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII9/`)'),
 ('unbalanced splits for 3M and 8M, and every other\ncofactor;','unbalanced splits for 3M and 8M, and every other\ncofactor; for 9M a reduction leaves 32 residual classes (Theorem 4), settled by computation only for\nprime 10⁶ ≤ M ≤ 1,777,777 (with M ≤ 111,111 from the run to 10⁶; 111,119 ≤ M ≤ 999,983 not run);'),
 ('C12.0–C12.11,','C12.0–C12.12,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.12 Conjecture 12, bases b = 9M + 1 (M prime): a reduction (Proposition A, Theorem W, Theorem 4), written and checked once, and Corollary 5 computed for 10⁶ ≤ M ≤ 1,777,777; the goal (every prime M ≥ M₀) was not reached (2026-12-14 07:23–10:08 UTC; ivory and eventeo; `PUSH24/XII9/`)

- **Goal set:** a complete theorem for every base 9M + 1 with M prime ≥ M₀. **Not reached.**
- **Proposition A** (classification at α = 0.0885 for m = 9M, M ≥ 10⁶): a digit x with M ∤ x and an end ≥ E =
  ⌈0.0885·m⌉ lies in one of 17 classes (q⁰; ±t) (3 | x) or 78 classes (q⁰; ±τ) (3 ∤ x); the lists (`tables.py` →
  `tables.out`, Computation T) are part of the statement.
- **Theorem W** (walls with step G·q, G ≥ 3 odd, q odd, M ≥ 100·G·q·|τ|): runs of pairwise distinct cube digits have
  fewer than M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) elements, i.e. m/18 + O(√m) for G = 9; sharp: digit m − 3 at
  b = 1,000,072 has J = 55,558.
- **Theorem 4** (reduction): for M ≥ 10⁶ a nice two-run number in base 9M + 1 contains a digit of the residual set
  ℛ(m) — five classes with 3 | x, (2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1), and 27 with 3 ∤ x — whose own end
  (on its side) is ≥ ⌈0.0885·m⌉. Rests on Proposition A, XII8 Theorem 3 for class pairs, XII5/XII7 lemmas.
- **Corollary 5** (computed: Computation R, probe sieve of XII6 `bridge.c`, `rd/`): the 55,010 bases with
  10⁶ ≤ M ≤ 1,777,777 (9,000,028 ≤ b ≤ 15,999,940): 10,007,724 residual digits, every end below ⌈0.0885·m⌉, so no
  nice two-run number there (given the cited inputs).
- **Kill test** (measured; rule fixed in `SKETCH.md`): 9,357 bases 9M + 1 with all digits (every base with
  10⁵ < b ≤ 10⁶ and 158 bases up to 1.58·10⁷): largest end of a digit outside 𝒦₉ 0.0645·m (class (2; ±3)).
- **Check** (`CHECK.md`, an independent Opus agent, 08:39–10:08 UTC, code `check2/`): **no ERROR**, no GAP that
  affects a statement. Computation T reproduced by independent code (17 + 78 classes at 10⁶; 14 + 22 at 10⁸).
  Computation R: author's run complete (55,010 S lines = exactly the primes 1,000,003…1,777,771; cut, und = 0,
  long = 0 in each); 500 bases re-done by own code: residual sets equal (count and checksum, 500/500, 91,554 digits),
  exact ends all below E (largest 0.06196·m). Lemmas 2–6 stress-tested (629, 1,411, 199,955 cases, 0 violations).
  Counterexample search: 300 bases, 1,826,094 near-class and 6,000,000 random digits, none outside the lists with an
  end ≥ E; Theorem W on 16 configurations (7,772 digits), largest ratio to the bound 0.99783, no violation. **Two
  SLIPs**, both corrected in `PROOF.md` (checked version `PROOF-v1.md`): the remark after Theorem W read literally
  includes (5; ±1), (7; ±1) (which cannot occur for m = 9M); "nearest fraction" in the words for a class. Not
  checked: the cited inputs; the probe sieve beyond the 500 bases; Proposition A on all digits of any base; §§8–10.
- **Exact consequence:** """+COVER+""".
- **What the residual classes need** (author's estimates, `PROOF.md` §8, not proofs): 3 | x: exact counting
  (XII7 Lemma R), thresholds M ≳ 10⁵–4·10⁵; 3 ∤ x: |V(jM)| ≤ 0.3 for 9 ∤ j ("Lemma V", not written), closable by the
  certificate for M ≳ 10⁸; between, the probe sieve (a 128-bit version would reach M ≤ 4.7·10⁸). For 3M, 8M and
  smooth m (§9): a judgement, not a proof, that nothing closes without a sharp end law.
- **Verdict.** Written proof, checked once; Corollary 5 computed. Conjecture 12 is not settled.

""")])
R='PUBLIC/README.md'
edit(R,[
("(to 100,000 by two independent programs, beyond that by the second; previously known to 256, and 512)",
 "(to 10⁵ by two independent programs, beyond by one; known before: 256, 512)"),
("beyond the balanced class pairs of Theorem 3 (which closes no base above 10⁶).",
 "beyond the balanced class pairs of Theorem 3 (which closes no base above 10⁶); for m = 9·prime a reduction leaves 32 residual classes, settled by computation only for 10⁶ ≤ m/9 ≤ 1,777,777."),
("[`PUSH24/XII8/`](PUSH24/XII8/), [`F12/`](F12/) |","[`PUSH24/XII8/`](PUSH24/XII8/), [`PUSH24/XII9/`](PUSH24/XII9/), [`F12/`](F12/) |"),
])
edit('DAN12/README.md',[
("prime b − 1 still uncovered in (10⁶, 6,880,923).","prime b − 1 still uncovered in (10⁶, 6,880,923). C12.12 (checked once; Corollary 5 computed): b = 9M + 1, M prime: reduction to 32 residual classes (Theorem 4); no nice two-run root for 10⁶ ≤ M ≤ 1,777,777 (55,010 bases); 111,119 ≤ M ≤ 999,983 not run; goal (every M ≥ M₀) not reached."),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.12 recorded**: XII9 reduction for b = 9M + 1 (Prop. A, Theorem W, Theorem 4; checked once, no error); Corollary 5 closes the 55,010 bases with prime 10⁶ ≤ M ≤ 1,777,777; #12 not settled.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.12 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` XII9 paragraph and \"What remains\" (2); `PUBLIC/README.md` row 12; `DAN12/README.md`; `publish.py`: XII9 without raw dumps, C12.12). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C6C.1", "C12.10", "C12.11",','"C6C.1", "C12.10", "C12.11", "C12.12",'),
('    ("PUSH24/XII8", "PUSH24/XII8"),','    ("PUSH24/XII9", "PUSH24/XII9"),   # raw dumps excluded: EXCLUDE_PREFIXES\n    ("PUSH24/XII8", "PUSH24/XII8"),'),
('                    "PUSH24/XII8/check2/bridge_ck.out")','                    "PUSH24/XII8/check2/bridge_ck.out",\n                    # XII9: per-digit kill-test dumps, the variant-cut run rd65/, the checker\'s JSON copies of the author\'s run\n                    "PUSH24/XII9/kt_low.", "PUSH24/XII9/rd65/", "PUSH24/XII9/check2/author_rd")'),
])
