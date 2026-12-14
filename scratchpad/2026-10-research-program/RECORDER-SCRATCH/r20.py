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
P3=('**A third probe: an explicit root above 3/4 when 2ᵏ − 1 is prime (2026-12-14, `ADVISOR/2026-12-14-c6c.md`; measured, '
 'exact counts here; no proof).** From a consultation with an outside model: a variant of the aligned-parabola family '
 'in which the square\'s two intervals are placed where the cube\'s carry collisions are densest, so that those '
 'collisions fall on values the square already covers (an explicit rule, no search). Its 64 members (two small '
 'parameters) were counted exactly in big integers: mean D/b 0.7512 at k = 13 (49 of 64 at least 0.75), 0.7528 at '
 'k = 17 (minimum 0.7517, all 64 at least 0.75), 0.7529 at k = 19 (minimum 0.7525, all 64); the predicted limit is '
 '847/1125 = 0.75289. The gap-digit formula and the absence of collisions inside the cube strings before carries held '
 'with no exception at k = 13, 17, 19. "For every large k with 2ᵏ − 1 prime" is a lead, being written up for an '
 'independent check, not a proof; and even proved it would not settle the conjecture, which asks for every k (and it '
 'is not known whether infinitely many such k exist). For composite 2ᵏ − 1 the outside model\'s own family (an '
 'involution coefficient a² ≡ 1 on the repunit root) fails here (best 0.695, 0.690, 0.690, 0.680, 0.677 at k = 9, 10, '
 '11, 14, 15); its barrier statements (roots of simple coefficient structure capped at 0.6·b, three separated runs at '
 '0.7·b, on an explicit infinite sequence of k) are leads whose key lemmas were tested numerically here, not proofs '
 'checked here. The constructive form remains open for every k.')
F='DAN12/FOR-DAN.md'
edit(F,[
 ('carries, so the values above 3/4 are finite-size fluctuations within the O(√p·log p) equidistribution error.',
  'carries, so for this family the values above 3/4 are finite-size fluctuations within the O(√p·log p) equidistribution error (a re-placed variant, next paragraph, is measured above 3/4).'),
 ('and the constructive form stays open, with nothing proved.\n',
  'and the constructive form stays open, with nothing proved.\n\n'+wrap(P3)+'\n'),
],flex=True)
edit(F,[('C6C.0, C6C.1,','C6C.0, C6C.1, C6C.2,')])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C6C.2 Conjecture 6, constructive form: an explicit root measured above 3/4 when 2ᵏ − 1 is prime (k = 13, 17, 19); no proof; composite 2ᵏ − 1 unchanged (2026-12-14 12:30–12:48 UTC; ivory and eventeo; `ADVISOR/2026-12-14-c6c.md`)

- **Consultation:** an outside model, three turns, $1.998 (`ADVISOR/2026-12-14-c6c.md`, prompt, answers
  `.astra63-{1,2,3}.txt`; tests `ADVISOR/2026-12-14-c6c-tests/` t0–t7). Every number below is an exact big-integer
  count from the log's test tables, not from the answers.
- **Measured (prime 2ᵏ − 1):** a variant of the aligned-parabola family of C6C.1 that places the square's two
  intervals where the cube's carry collisions are densest, so that those collisions fall on values the square
  already covers (explicit rule, no search; 64 members, parameters dh, dd ∈ 2…9; `t1_positive.py`): mean D/b
  0.75121 at k = 13 (49/64 ≥ 0.75, min 0.74878, max 0.75488), 0.75281 at k = 17 (min 0.75166, 64/64), 0.75288 at
  k = 19 (min 0.75250, 64/64); predicted limit 847/1125 = 0.75289; covariance of square and cube sets −0.00791,
  −0.00837, −0.00843 as predicted (−0.00796). Every member's root lies in I_b; two digit routines agree (k = 13, 17).
  `t7_lemmas.py`: the gap-digit formula held on 1,606 / 26,182 / 104,825 positions per gap at k = 13 / 17 / 19 with 0
  mismatches, and the three cube strings had 0 repeats before carries (4,818 / 78,546 / 314,475 values). The same
  formula at other k: 0.620 (k = 5), 0.671 (7), 0.655 (9), 0.649 (11), 0.568 (15).
- **No proof:** "for every large k with 2ᵏ − 1 prime" is a lead (the conic equidistribution step is the delicate
  one; the advisor's k₀ about 80 with loose constants), being written up for an independent check. Even proved, it
  would not settle the conjecture (every k is required; whether infinitely many such k exist is not known).
- **Composite 2ᵏ − 1:** the outside model's involution-staircase family (n = H·b^E + a·R_E + t, a² ≡ 1 mod 2ᵏ − 1,
  its code; `t5_involution.py`, 22 (k, d, a) × 64) fails: pre-carry injectivity 0.85–0.96 (random-map value 0.906),
  best D/b 0.695, 0.690, 0.690, 0.680, 0.677 at k = 9, 10, 11, 14, 15. Its barrier statements (roots of simple
  coefficient structure capped at 0.6·b; three separated runs at 0.7·b; along an explicit infinite sequence of k)
  are leads whose key lemmas were tested numerically here (Lemma 3: 1,924 exact cases; Frobenius lemma: about 3,000
  random cases, 0 violations), not proofs checked here.
- **Correction to C6C.1:** the aligned-parabola family's expected value stays below 3/4 (its hits above are
  fluctuations), but the re-placed variant is measured above 3/4 at every prime case tested. The constructive form
  remains open for every k.

""")])
edit('PUBLIC/DEAD-ENDS.md',[
("and the hits above 3/4 are O(√p·log p) equidistribution fluctuations [J]. For composite 2ᵏ − 1 (k = 9, 10, 11, 14) the extra square roots of unity cost 10–33 % of the cube digits and the construction stays below 0.70·b, so the December conclusion stands for the conjecture as stated | C6C.1; `VIC2/NOTES.md` |\n",
 "and that family's hits above 3/4 are O(√p·log p) equidistribution fluctuations [J]. For composite 2ᵏ − 1 (k = 9, 10, 11, 14) the extra square roots of unity cost 10–33 % of the cube digits and the construction stays below 0.70·b. **Corrected 2026-12-14:** a variant that places the square's intervals where the cube's carry collisions are densest is measured above 3/4 at k = 13, 17, 19 (C6C.2), so for prime 2ᵏ − 1 this line is not a dead end; no proof | C6C.1, C6C.2; `VIC2/NOTES.md` |\n| **Involution staircase for composite 2ᵏ − 1** (2026-12-14, an outside model's family): n = H·b^E + a·R_E + t with a² ≡ 1 (mod 2ᵏ − 1), which keeps the square intervals | [M] The cube strings behave like random maps (0.85–0.96 injective before carries, random-map value 0.906); best 0.695, 0.690, 0.690, 0.680, 0.677·b at k = 9, 10, 11, 14, 15. The same consultation's barrier statements (roots of simple coefficient structure capped at 0.6·b, three separated runs at 0.7·b, along an explicit infinite sequence of k) are leads whose key lemmas were tested numerically here, not proofs checked here | C6C.2; `ADVISOR/2026-12-14-c6c.md` |\n"),
])
edit('PUBLIC/README.md',[
("**Constructive form open:** explicit families stay below 0.72·b when 2ᵏ − 1 is composite (k = 9, 10, 11, 14); one family reaches 0.754·b and 0.752·b at k = 13, 17 (2ᵏ − 1 prime), but its expected value is about 0.742–0.746·b |",
 "**Constructive form open for every k:** explicit families stay below 0.72·b when 2ᵏ − 1 is composite (k = 9, 10, 11, 14); when 2ᵏ − 1 is prime an explicit root is measured above 3/4 at k = 13, 17, 19 (no proof) |"),
("[`VIC2/`](VIC2/) |","[`VIC2/`](VIC2/), [`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md) |"),
])
edit('DAN12/README.md',[
("composite k below 0.72 and falling; fails by the fixed rule |","composite k below 0.72 and falling; fails by the fixed rule; C6C.2 (2026-12-14, measured, no proof): a re-placed variant has mean D/b 0.7512, 0.7528, 0.7529 at k = 13, 17, 19 (prime 2ᵏ − 1; limit 847/1125); composite k: outside family ≤ 0.695; open for every k |"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C6C.2 recorded**: #6 constructive, an explicit root measured above 3/4 at k = 13, 17, 19 (2ᵏ − 1 prime), no proof; composite k unchanged; open.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C6C.2 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` constructive form: second paragraph corrected, third added; `PUBLIC/DEAD-ENDS.md` §2; `PUBLIC/README.md` row 6; `DAN12/README.md`; `publish.py`: the 12-14 c6c consultation). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C12.11", "C12.12",','"C12.11", "C12.12", "C6C.2",'),
('    "2026-12-12-conj5min.astra63-1.txt", "2026-12-12-conj5min.astra63-2.txt",\n',
 '    "2026-12-12-conj5min.astra63-1.txt", "2026-12-12-conj5min.astra63-2.txt",\n    "2026-12-14-c6c.md", "2026-12-14-c6c.prompt.txt", "2026-12-14-c6c.reply-2.txt", "2026-12-14-c6c.reply-3.txt",\n    "2026-12-14-c6c.astra63-1.txt", "2026-12-14-c6c.astra63-1.sent.txt", "2026-12-14-c6c.astra63-2.txt",\n    "2026-12-14-c6c.astra63-3.txt",\n'),
('    ("ADVISOR/2026-12-12-c12-round3-tests", "ADVISOR/2026-12-12-c12-round3-tests"),\n',
 '    ("ADVISOR/2026-12-12-c12-round3-tests", "ADVISOR/2026-12-12-c12-round3-tests"),\n    ("ADVISOR/2026-12-14-c6c-tests", "ADVISOR/2026-12-14-c6c-tests"),   # __pycache__ skipped\n'),
])
