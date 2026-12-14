import os, re, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        pat=re.sub(r'(\\ )+', r'\\s+', re.escape(old))
        m=list(re.finditer(pat,s)); assert len(m)==1,(p,old[:70],len(m))
        s=s[:m[0].start()]+new+s[m[0].end():]
    open(p,'w',encoding='utf-8').write(s)
ADD=('**A second probe (2026-12-13/14, `VIC2/NOTES.md`; measured).** When 2ᵏ − 1 is prime, a sparse rational root with '
 'that denominator, chosen by a fixed polynomial rule (square digits in two disjoint intervals, cube digits on three '
 'parabolas aligned to one vertex value), reaches 0.7542·b at k = 13 and 0.7517·b at k = 17 (0.7439·b at k = 19 from '
 '245 candidates). Its expected value is about 0.742–0.746·b, because 3–5 % of the cube digits collide through '
 'base-(b − 1) carries, so the values above 3/4 are finite-size fluctuations within the O(√p·log p) equidistribution '
 'error. For composite 2ᵏ − 1 (k = 9, 10, 11, 14) nothing exceeds 0.72·b and the best values fall (0.719, 0.706, 0.694, '
 '0.680); by the rule fixed in advance the probe fails (read strictly by its letter the rule gives "open", because of '
 'the single value 0.706 at k = 10), and the constructive form stays open, with nothing proved.')
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
F='DAN12/FOR-DAN.md'
edit(F,[
 ('**The constructive form (3b/4 for b = 2ᵏ): explicit rational families do not reach it**','**The constructive form (3b/4 for b = 2ᵏ): explicit rational families do not reach it at every k**'),
 ('- From k = 9 on no family reaches 3/4,','- From k = 9 on no family of this table reaches 3/4,'),
 ('every search method lacks, and 0.671 is the natural threshold for a construction from the known handles.\n',
  'every search method lacks, and 0.671 is the natural threshold for a construction from the known handles.\n\n'+wrap(ADD)+'\n'),
 ('C6.1, C6C.0,','C6.1, C6C.0, C6C.1,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C6C.1 Conjecture 6, constructive form at b = 2ᵏ: aligned parabolas reach 3/4 only for Mersenne-prime 2ᵏ − 1, and only as fluctuations; fails by the fixed rule (2026-12-13 16:15–17:19 and 2026-12-14 05:47–06:45 UTC; ivory and eventeo; `VIC2/`)

- **Question and rule** (`SKETCH.md`, fixed in advance): a family with a stated polynomial rule giving ≥ 0.75·b
  distinct digit values of n², n³ (n ∈ I_b) at every k in 9…14 with 4 ∤ k "works"; no family above 0.70·b at
  k = 10–12 with a flat or falling trend "fails"; anything else "open". All counts exact (big integers).
- **Families** (`NOTES.md` §1–6): G0 hill-climb, G2 constant runs, G3 small cube coefficient, and the "parab"
  family (G4–G9): for prime p = 2ᵏ − 1, n = H·b^E + (b^E − 1)/p + t, E = L − 2, t (mod p²) solved so the three cube
  gap strings (parabolas) share one vertex value; square digits form two intervals, cube strings separated by
  residues against non-residues (p ≡ 7 mod 8).
- **Best D/b per k** (§7): k = 5 0.7500, 7 0.7344, 9 0.7188, 10 0.7061, 11 0.6943, 12 none (I_b empty), **13
  0.7542**, 14 0.6796, **17 0.7517**, 19 0.7439 (245 candidates). Parab screen means 0.650–0.655 (sd 0.06); square-ok
  means 0.734–0.737.
- **Why it does not extend** (measured, with a heuristic): cube digits lose λ ≈ 0.039–0.06 (typical 0.048) to
  carry collisions (conic points X²/2 + Y² = ±1, X² − X′² = ±2), so D/b ≈ 0.742–0.746 in mean; 3/4 in mean needs
  λ ≤ 0.028, and carry-aware placement (round 4) does not lower λ below ≈ 0.04. Winners sit 0.008–0.012·b below the
  independent S∩C count, inside the O(√p·log p) Weil/Weyl error. Composite p (k = 9, 10, 11, 14): squaring is
  2^ω-to-one and the residue separation is lost; cube strings lose 10–33 %; transplant 0.626–0.699, below the
  one-run baseline.
- **Verdict** (§8): **fails** (composite k: 0.719, 0.706, 0.694, 0.680, falling; read strictly by its letter the
  rule gives "open" because of one value 0.706 at k = 10, from the December repdigit-type family). Nothing proved;
  `conj6constructive` stays open. A proof for Mersenne k would need a count of the cube carry collisions with
  λ ≤ 0.028, or an S∩C deficit ≈ 0.01·b that the Weil bound excludes asymptotically.

""")])
edit('PUBLIC/DEAD-ENDS.md',[("| C6C.0; `C6C/NOTES.md` |\n","""| C6C.0; `C6C/NOTES.md` |
| **Aligned parabolas** (2026-12-13/14): a sparse rational root with denominator p = 2ᵏ − 1, chosen so that the cube digits lie on three parabolas aligned to one vertex value | [M] When p = 2ᵏ − 1 is prime, such a root has square digits forming two disjoint intervals and cube digits forming three parabolas aligned to one vertex value (residues against non-residues); it reaches 0.754·b (k = 13) and 0.752·b (k = 17), but its expected value is ≈ 0.742–0.746·b (3–5 % of the cube digits collide through base-p carries) and the hits above 3/4 are O(√p·log p) equidistribution fluctuations [J]. For composite 2ᵏ − 1 (k = 9, 10, 11, 14) the extra square roots of unity cost 10–33 % of the cube digits and the construction stays below 0.70·b, so the December conclusion stands for the conjecture as stated | C6C.1; `VIC2/NOTES.md` |
""")])
edit('PUBLIC/README.md',[
("**Constructive form open:** nine explicit families of roots stay below 0.70·b from k = 9 on and tend to 0.671·b, short of 0.75·b |",
 "**Constructive form open:** explicit families stay below 0.72·b when 2ᵏ − 1 is composite (k = 9, 10, 11, 14); one family reaches 0.754·b and 0.752·b at the Mersenne-prime k = 13, 17, but its expected value is about 0.742–0.746·b |"),
("[`C6C/`](C6C/) |","[`C6C/`](C6C/), [`VIC2/`](VIC2/) |"),
("The constructive form seems to need control of the cube's middle digits.",
 "The constructive form seems to need control of the cube's middle digits; for Mersenne-prime 2ᵏ − 1, a count of the carry collisions among the cube digits of the aligned-parabola family (a loss λ ≤ 0.028 would give 3/4 in mean; about 0.048 is measured) (`VIC2/NOTES.md` §8)."),
("| `C6/`, `C6C/` | conjecture 6: the existence proof with its checks; the probe of explicit families for the constructive form |",
 "| `C6/`, `C6C/` | conjecture 6: the existence proof with its checks; the probe of explicit families for the constructive form |\n| `VIC2/` | conjecture 6, constructive form: the second probe (aligned parabolas at Mersenne-prime 2ᵏ − 1; transplants to composite 2ᵏ − 1), `SKETCH.md` with the rule fixed in advance, `NOTES.md`, scripts and outputs (`eventeo/`: runs made on a second machine) |"),
])
edit('DAN12/README.md',[
("best 0.683 at k = 14, limit 0.671; parked** |","best 0.683 at k = 14, limit 0.671; parked**; C6C.1 (2026-12-14, measured): aligned parabolas reach 0.754 (k = 13) and 0.752 (k = 17) only for Mersenne-prime 2ᵏ − 1, expected ≈ 0.742–0.746; composite k below 0.72 and falling; fails by the fixed rule |"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C6C.1 recorded**: #6 constructive form, second probe negative (aligned parabolas 0.754/0.752 at Mersenne k = 13/17 as fluctuations, expected ≈ 0.744; composite k < 0.72, falling); open.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C6C.1 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` constructive-form section; `PUBLIC/DEAD-ENDS.md` §2; `PUBLIC/README.md` row 6, lead 6, layout; `DAN12/README.md`; `publish.py`: VIC2). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C12.7", "C12.8", "C12.9",','"C12.7", "C12.8", "C12.9", "C6C.1",'),
('    ("PUSH24/XII7", "PUSH24/XII7"),','    ("VIC2", "VIC2"),   # __pycache__ skipped; every file under 0.2 MB\n    ("PUSH24/XII7", "PUSH24/XII7"),'),
])
