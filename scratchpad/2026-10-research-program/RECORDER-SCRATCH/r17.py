import os, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        assert s.count(old)==1,(p,old[:70],s.count(old)); s=s.replace(old,new,1)
    open(p,'w',encoding='utf-8').write(s)
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
CONSEQ=('for every prime M > 3, no nice two-run word has both digits in the class when m = 9M (any split); for m = 3M '
 'and m = 8M a nice word with both digits in the class needs one run longer than L − 7m/100 (about 0.13·m), or, for '
 '8M, is a pair a + c = m with τ = ±8, which Theorem M2 closes. It closes no base above 10⁶: words with a digit '
 'outside the classes (including mixed pairs), unbalanced splits for G = 3 and 8, and every other cofactor remain')
PARA=('**Theorem 3, the middle theorem (written proof, checked once, 2026-12-14; not in Lean; it closes no base above '
 '10⁶).** From `PUSH24/XII8/PROOF.md` in the wording of its check (`PUSH24/XII8/CHECK.md`): let G ∈ {3, 8, 9}, '
 'm = b − 1 = G·M with M a prime (M > 3), L = ⌈b/5⌉, n = [a]^u [c]^v with u + v = L and w = min(u, v), and a ≠ c both '
 'in the class 𝒦_G(m): for G = 3, gcd(x², m) = 3 and x³ ≡ ±9 (mod 3m); for G = 8, gcd(x², m) = 4 and x³ ≡ ±8 or ±24 '
 '(mod 4m); for G = 9, gcd(x², m) = 9 and 2x³ ≡ ±27 (mod 9m) (a and c may come from different τ). Then two digits of '
 'n² in the window of the longer end are equal, or one of them equals a digit of n³ in a designated middle cube '
 'segment, so n is not nice, (a) when a + c ≠ m, w ≥ 7m/100 and M > 343,543 (G = 3), 48,313 (G = 8), 38,183 (G = 9); '
 '(b) when a + c = m and G = 3, w ≥ 7m/100, m ≥ 1,101,000, or G = 8, τ(a) = ±24, w ≥ 7m/100, m ≥ 447,000, or G = 9, '
 'w ≥ 0.0885·m, m ≥ 949,000. The method is the certificate of Theorem P moved to the middle of the word: the digits '
 'of a middle cube segment are an explicit quadratic progression whose resonant frequencies (the multiples of M) give '
 'Fejér kernels evaluated exactly, the others are bounded by Gauss sums modulo M; generic pairs are cleared by a '
 'resonance table over every prime below the analytic range, the pairs a + c = m by a rigorous grid bound. The g = 4 '
 'pairs with m/4 prime (20,686 of the 24,235 end-passing pairs of the run to 10⁶) are already excluded by the 2-adic '
 'lemma of `PUSH24/XII2` (Lemma 5). With the computation to 10⁶ and a run of the second program on the 2,638 bases '
 'b = 3M + 1 with 10⁶ ≤ 3M < 1,101,000 (no nice word), the exact consequence is: '+CONSEQ+'. An independent checker '
 'found no error: it recomputed the resonance table in full (659,884 primes, 24,061,808 pairs, identical), bounded the '
 'grid supremum by a sharper method (0.4994, 0.4932, 0.4995 for G = 3, 8, 9, all below ½), re-ran 337 of the 2,638 '
 'gap bases (byte-identical), and tested 7,980 words on 1,300 fresh bases (a collision in each). Of its two gaps, an '
 'unproved and unused monotonicity claim in Lemma 8 was removed from the text (the checked version is kept as '
 '`PROOF-v1.md`), and the external inputs are marked as such; not re-proved: Lemmas 3–5 and 7 of `PUSH24/XII5`, the '
 'run to 10⁶ and Theorem M2. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII7/`)')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII7/`)','**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII8/`)'),
 ('so the middle of the word is needed there (a plan with data, not a proof: `PUSH24/XII7/NOTES.md` §4); this includes\nthe G3 core, the rest of G4′, g = 9 and the mixed pairs;',
  'so the middle of the word is needed there; Theorem 3 does this for the class pairs of m = 3M, 8M, 9M (M prime) with\nboth runs long (every split for 9M), while the g = 4 pairs with m/4 prime fall to the 2-adic lemma; still open there:\nwords with a digit outside the classes (including mixed pairs), unbalanced splits for 3M and 8M, and every other\ncofactor;'),
 ('C12.0–C12.9,','C12.0–C12.10,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.10 Conjecture 12: Theorem 3, the middle theorem for m = G·M (G ∈ {3, 8, 9}, M prime), written and checked once; it closes no base above 10⁶ (2026-12-14 05:44–07:20 UTC; ivory and eventeo; `PUSH24/XII8/`)

- **Statement** (`PROOF.md`, wording of `CHECK.md`): m = b − 1 = G·M, M prime (M > 3), n = [a]^u [c]^v, u + v = L,
  w = min(u, v), a ≠ c in 𝒦_G(m): G = 3: gcd(x², m) = 3, x³ ≡ ±9 (mod 3m); G = 8: gcd(x², m) = 4, x³ ≡ ±8 or ±24
  (mod 4m); G = 9: gcd(x², m) = 9, 2x³ ≡ ±27 (mod 9m). Not nice (a square digit of the longer end repeats or meets a
  digit of a designated middle cube segment) when (a) a + c ≠ m, w ≥ 7m/100, M > 343,543 / 48,313 / 38,183
  (G = 3 / 8 / 9); (b) a + c = m and G = 3, w ≥ 7m/100, m ≥ 1,101,000; G = 8, τ(a) = ±24, w ≥ 7m/100, m ≥ 447,000;
  G = 9, w ≥ 0.0885·m, m ≥ 949,000. (G = 4 is proved the same way and is redundant.) Not covered: G = 8, a + c = m,
  τ = ±8 (F–F, Theorem M2).
- **Method:** XII7's certificate moved to the middle of the word: middle cube segments are quadratic phases
  (Lemmas 1–3) whose resonant frequencies jM give exact Fejér kernels |U(jM)| = D_T(jX/(Gm)), the rest Gauss sums
  modulo M with d = G (Corollary 4′); generic pairs by Lemma A above 121,024 / 5,903,326 / 725,355 and a resonance
  table (`restab.c`) over every prime below; a + c = m by a rigorous grid supremum (`thresh.py`, Lemma 8).
- **Finding:** the g = 4 end-passing pairs with m/4 prime (20,686 of 24,235 in C12.9) have both digits even and
  v₂(m) = 2, so XII2 Lemma 5 (2-adic) already excludes them; the live g = 4 bases are m = 8M.
- **Finite range:** the unmodified XII6 `bridge` on every b = 3M + 1 with 10⁶ ≤ 3M < 1,101,000 (2,638 bases):
  12 end-passing pairs, 3 words through the congruence, none nice (`gapG3.*.out`, not published: raw per-base output;
  regenerated by `gap_run.sh` from the base lists `gapG3.*.txt`).
- **Exact consequence:** """+CONSEQ+""".
- **Check** (`CHECK.md`, an independent Opus agent, 06:49–07:19 UTC, code `check2/`): **no ERROR**. Resonance table
  recomputed in full by own code: 659,884 primes, 24,061,808 pairs, identical. Grid supremum by a sharper rigorous
  bound: 0.4994 / 0.4932 / 0.4995 (all < ½). Class completeness by brute force on 3,039 primes. 337 of the 2,638
  gap bases re-run: byte-identical. Direct test on 1,300 fresh bases, 7,980 words in scope: Φ < ½ and a collision
  in each. Two GAPs: Lemma 8's "nonincreasing in m₀" unproved (unused; removed from `PROOF.md` at 07:20 UTC,
  checked version kept as `PROOF-v1.md`); the external inputs (marked correctly in the text). Four SLIPs, none
  affecting the statement. Not re-proved: XII5 Lemmas 3–5 and 7, the run to 10⁶, Theorem M2.
- **Verdict.** Written proof, checked once. It closes the balanced class pairs (all class pairs for G = 9) and no
  base above 10⁶. Conjecture 12 is not settled.

""")])
edit('PUBLIC/README.md',[("**Not proved:** composite m, and the classes for m = g·M with g ≥ 2.",
 "**Not proved:** composite m, and the classes for m = g·M with g ≥ 2 beyond the balanced class pairs of Theorem 3 (which closes no base above 10⁶).")])
edit('DAN12/README.md',[
("prime b − 1 uncovered only in (10⁶, 6,880,923).","prime b − 1 uncovered only in (10⁶, 6,880,923). C12.10 (checked once): Theorem 3, middle theorem for m = 3M, 8M, 9M (M prime): no class pair for 9M, class pairs for 3M, 8M only with one run > L − 7m/100; closes no base above 10⁶."),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.10 recorded**: Theorem 3 (middle theorem, `PUSH24/XII8/`, checked once, no error); closes the balanced class pairs of m = 3M, 8M and every class pair of 9M; no base above 10⁶ closed; #12 not settled.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.10 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` Theorem 3 paragraph and \"What remains\"; `PUBLIC/README.md` row 12; `DAN12/README.md`; `publish.py`: XII8 without raw outputs, C12.10). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C12.8", "C12.9", "C6C.1",','"C12.8", "C12.9", "C6C.1", "C12.10",'),
('    ("PUSH24/XII7", "PUSH24/XII7"),','    ("PUSH24/XII8", "PUSH24/XII8"),   # raw per-base and per-pair outputs excluded: EXCLUDE_PREFIXES\n    ("PUSH24/XII7", "PUSH24/XII7"),'),
('"PUSH24/XII6/run1e6/b_", "PUSH24/XII6/run1e6/progress.txt")',
 '"PUSH24/XII6/run1e6/b_", "PUSH24/XII6/run1e6/progress.txt",\n                    # XII8: raw outputs (mid.*.out.gz, per-base bridge outputs, the checker\'s per-prime tables) are not published\n                    "PUSH24/XII8/mid.", "PUSH24/XII8/check2/ck_", "PUSH24/XII8/check2/rt_",\n                    "PUSH24/XII8/gapG3.0.out", "PUSH24/XII8/gapG3.1.out", "PUSH24/XII8/fresh89.out",\n                    "PUSH24/XII8/check2/bridge_ck.out")'),
])
