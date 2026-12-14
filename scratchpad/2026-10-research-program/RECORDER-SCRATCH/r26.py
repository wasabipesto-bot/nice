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
NOT=('It closes no base 3M + 1: digits outside 𝒦₃, mixed pairs included, are untouched (in progress here); for '
 'b − 1 = 8·prime nothing is proved')
PARA=('**The end bound for the slow class of b − 1 = 3·prime (written proof with a computation that is part of it, '
 'checked once, 2026-12-14; `PUSH24/XII12/`; not in Lean; it closes no base).** In the wording of the check '
 '(`PUSH24/XII12/CHECK.md`): **Theorem E.** For every prime M ≥ 631, m = 3M, and every x ∈ 𝒦₃(m) = {3x′ : 0 < x′ < M, '
 '3x′³ ≡ ±1 (mod M)} (equivalently gcd(x², m) = 3 and x³ ≡ ±9 (mod 9M)), the ends satisfy J(x), K(x) ≤ ⌈13m/100⌉ − 1; '
 'it is false at M = 619 (x′ = 477: K = 244 against the bound 242). It is assembled from an analytic part for '
 'M ≥ 654,387,561 (digit lemma, windows, an exact torus criterion for a square–cube collision, a placement lemma, a '
 'hexagon count, a discrepancy bound using only the trivial bound for a Gauss sum; nothing cited), a collision '
 'witness for both ends of every class digit of every prime 101 ≤ M < 654,400,000 (34,010,340 primes, 68,017,748 '
 'digits, 136,035,453 witnesses; used for 5,077 ≤ M < 654,387,561), and exact ends for 631 ≤ M < 5,077. '
 '**Corollary.** With Theorem 3 above and the reduction of `C12`, for every prime M ≥ 367,001 no nice two-run number '
 'in base 3M + 1 has both digits in 𝒦₃(3M). An independent checker found no error and no gap: it re-derived every '
 'lemma, recomputed the threshold (the same 654,387,561), re-verified all 136,035,453 witnesses with its own code and '
 'its own sieve (prime counts matched block by block), enumerated the class digits independently on 25,879 primes, '
 'accounted for the 43 digit-ends without a witness (10 genuine violations at M ≤ 619, 33 window artefacts, all at '
 'M ≤ 5,059 and covered by exact ends) and computed exact ends from the definitions on 520 digits in [10⁷, 10⁸) and 26 '
 'above 5.1·10⁸ (largest 0.1109·m); its slips (stale sections, a docstring, a harmless +1) are noted at the top of '
 '`PROOF.md` (checked text `PROOF-v1.md`). Not checked by it: the C12 reduction, Theorem 3 itself (its tables are in '
 'double precision), the consultation\'s certificate route (not used), the judgement in §10. The route started from '
 'an outside consultation (`ADVISOR/2026-12-14-c12sharp.md`; measured there: 1,348 class digit-ends on 359 primes, '
 'longest 0.1084·m for m ≥ 10⁶, never above m/9 for m ≥ 10⁵; ends are ended by a square–cube coincidence at the exit '
 'from a free arc or earlier at a wall); two of its statements were found false by the prover and replaced (the '
 'high-end windows, and the low cube position 2), and its certificate step is not used. '+NOT+'. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII10/`)')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII10/`)','**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII12/`)'),
 ('unbalanced splits for 3M and 8M, and every other\ncofactor;','unbalanced splits for 8M (for 3M the class end bound, Theorem E, leaves no class pair from M ≥ 367,001 on, checked\nonce), and every other cofactor;'),
 ('C12.0–C12.14,','C12.0–C12.15,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.15 Conjecture 12, b − 1 = 3·prime: Theorem E, the end bound for the slow class 𝒦₃, written with a computation and checked once; it closes no base (2026-12-14 16:10–18:00 UTC; ivory and eventeo; `PUSH24/XII12/`, `ADVISOR/2026-12-14-c12sharp.md`)

- **Theorem E** (wording of `CHECK.md`): for every prime M ≥ 631, m = 3M, and every x ∈ 𝒦₃(m) = {3x′ : 0 < x′ < M,
  3x′³ ≡ ±1 (mod M)} (gcd(x², m) = 3, x³ ≡ ±9 (mod 9M)), J(x), K(x) ≤ ⌈13m/100⌉ − 1. False at M = 619 (x′ = 477:
  K = 244 ≥ U = 242).
- **Assembled from:** an analytic part for M ≥ 654,387,561 (digit lemma, windows, an exact torus criterion for a
  square–cube collision, a placement lemma, a hexagon count, a discrepancy bound using only the trivial bound for a
  Gauss sum; nothing cited); **a collision witness for both ends of every class digit of every prime
  101 ≤ M < 654,400,000** (34,010,340 primes, 68,017,748 digits, 136,035,453 witnesses; `wit.c` generates, `wver.c`
  verifies, `merge.py` certifies completeness; used for 5,077 ≤ M < 654,387,561; a computation that is part of the
  theorem); exact ends for 631 ≤ M < 5,077 (`ends.c`). The witness files (about 1.5 GB) are not published; they are
  regenerated by `bash run.sh 0` and `bash run.sh 1` in `PUSH24/XII12/` (two workers, about an hour on one machine;
  `blocks.ver` lists the per-block counts and checksums).
- **Corollary:** with Theorem 3 of `PUSH24/XII8` (C12.10) and the reduction of `C12`, for every prime M ≥ 367,001 no
  nice two-run number in base 3M + 1 has both digits in 𝒦₃.
- **Measured before the proof** (the consultation's log): 359 primes, m to 1.58·10⁷, 1,348 class digit-ends; longest
  0.1084·m for m ≥ 10⁶, never above m/9 for m ≥ 10⁵; of 1,028 ends at m ≥ 10⁶, 925 are ended by a square–cube
  coincidence (at the exit from the free arc, median 0.80√m after it) and 103 by a cube–cube coincidence at a wall.
  The prover found two of the consultation's statements false and replaced them (the high-end windows; the low cube
  position 2); its certificate step is not used.
- **Check** (`CHECK.md`, an independent agent, 17:26–17:55 UTC, code `check2/`): **no ERROR, no GAP.** Every lemma
  re-derived; threshold recomputed (654,387,561); **all 136,035,453 witnesses re-verified** by its own code with its
  own sieve (34,010,340 primes, every block equal to `blocks.ver`); class digits enumerated independently on 25,879
  primes (0 disagreements); the 43 digit-ends without a witness accounted for (10 genuine violations at M ≤ 619, 33
  window artefacts, all at M ≤ 5,059 and covered by exact ends); exact ends from the definitions on 520 digits in
  [10⁷, 10⁸) and 26 above 5.1·10⁸, none ≥ U (largest 0.1109·m); `check.py` sections run, 0 failures. Slips: stale
  §7/§9, a docstring, a harmless +1 in Lemma 6, the wording on the 43 (noted at the top of `PROOF.md`; checked text
  `PROOF-v1.md`). Not checked: the C12 reduction, XII-8 Theorem 3 (its tables in double precision), the consultation's
  certificate route, §10.
- **What it is not:** """+NOT+""". Trust: written proof, checked once; the computation is part of the result. Not in
  Lean. No human has read it.

""")])
edit('PUBLIC/README.md',[
("in every base, none with both digits in the main slow family (Theorem M2); Theorems M3, MixGF close more pairs;",
 "in every base, none with both digits in the main slow family (Theorem M2); for m = 3·prime, m/3 ≥ 367,001, none with both digits in its slow class (written, checked once); Theorems M3, MixGF close more pairs;"),
("for m ≥ 7,940,196 every digit with a long end lies in an explicit slow class, with a short list only when m/g is prime (Theorem C).",
 "for m ≥ 7,940,196 long ends lie in explicit slow classes (Theorem C)."),
("[`PUSH24/XII10/`](PUSH24/XII10/), [`F12/`](F12/) |","[`PUSH24/XII10/`](PUSH24/XII10/), [`PUSH24/XII12/`](PUSH24/XII12/), [`F12/`](F12/) |"),
],flex=False)
edit('PUBLIC/OPEN.md',[
("- **(b) Conjecture 12, b − 1 = 3·prime.** The end bound for the slow class is written and under independent check;\n  the digits outside the class are in progress. Records: [`FINDINGS.md`](FINDINGS.md), conjecture 12 section.",
 "- **(b) Conjecture 12, b − 1 = 3·prime.** The end bound for the slow class is proved and checked (`PUSH24/XII12/`);\n  the digits outside the class are in progress. Records: [`FINDINGS.md`](FINDINGS.md), conjecture 12 section."),
("An end-bound method for 3·prime is under check and will appear as `PUSH24/XII12`; it should carry over with\n  a parity reduction. Estimates and pointers: `PUSH24/XII10/PROOF.md` §10, `PUSH24/XII9/PROOF.md` §9.",
 "The end-bound method for 3·prime (`PUSH24/XII12/`; its §10 has the author's judgement on 8·prime) should\n  carry over with a parity reduction. Estimates and pointers: `PUSH24/XII10/PROOF.md` §10, `PUSH24/XII9/PROOF.md` §9."),
("Updated 2026-12-14 17:47 UTC.","Updated 2026-12-14 "+T+" UTC."),
],flex=False)
edit('DAN12/README.md',[
("C12.14 (measured): per-base cover check","C12.15 (checked once, with a computation): Theorem E, for m = 3·prime the slow-class digits have both ends < 0.13·m (M ≥ 631); with Theorem 3 no nice root with both digits in 𝒦₃ for M ≥ 367,001; closes no base. C12.14 (measured): per-base cover check"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.15 recorded**: XII12 Theorem E (𝒦₃ end bound for 3·prime, M ≥ 631; 136,035,453 witnesses; checked once, no error); closes no base.\n"),
],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.15 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` Theorem E paragraph and \"What remains\" (2); `PUBLIC/README.md` row 12; `PUBLIC/OPEN.md` 1(b), 2(a); `DAN12/README.md`; `publish.py`: XII12, c12sharp consultation, C12.15). Nothing pushed.\n\n")],flex=False)
edit('PUBLIC/publish.py',[
('"C12.13", "C12.14",','"C12.13", "C12.14", "C12.15",'),
('    ("PUSH24/XII11", "PUSH24/XII11"),','    ("PUSH24/XII12", "PUSH24/XII12"),   # witness files (1.5 GB) are not in this directory; regenerated by run.sh\n    ("ADVISOR/2026-12-14-c12sharp-tests", "ADVISOR/2026-12-14-c12sharp-tests"),\n    ("PUSH24/XII11", "PUSH24/XII11"),'),
('    "2026-12-14-c12smooth.md",','    "2026-12-14-c12sharp.md", "2026-12-14-c12sharp.prompt.txt", "2026-12-14-c12sharp.reply2.txt",\n    "2026-12-14-c12sharp.reply3.txt", "2026-12-14-c12sharp.astra63-1.txt", "2026-12-14-c12sharp.astra63-2.txt",\n    "2026-12-14-c12sharp.astra63-2.sent.txt", "2026-12-14-c12sharp.astra63-3.txt",\n    "2026-12-14-c12smooth.md",'),
],flex=False)
