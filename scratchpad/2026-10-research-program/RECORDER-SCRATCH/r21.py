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
ROOT=('L = ⌊(b + 3)/5⌋, E = L − 3, h = ⌈7p/30⌉ + 4, d = ⌊p/10⌋ − 4, M = E − 3h + 3d, and in 𝔽_p A = −(3/2)h² + (3/2)h − 1/8, '
 'B = −(3/2)d² − (3/2)d − 1/8, C = 6hd + 3hE + E(E − 1)/2 + (M + 1)²/4, J = (C + B − 2A − 2)/9, T = (B − A − 1)/3 − J, '
 'with J, T ∈ [0, p) their least residues; U = ⌊b^{1/5}⌋ if k ≡ 1 (mod 4), U = ⌊b^{2/5}⌋ if k ≡ 3 (mod 4); '
 'H = h + pJ + p²U, τ = d + pT, and n_k = H·b^E + (b^E − 1)/p + τ')
WEIL=('the Weil bound for additive characters of rational functions, in the form: for a smooth projective geometrically '
 'irreducible curve of genus g over 𝔽_p and a rational function f whose poles lie at m geometric points with orders '
 'd₁, …, d_m prime to p, |Σ e(f(P)/p)| ≤ (2g − 2 + m + Σdᵢ)·√p over the 𝔽_p-points that are not poles; used on a conic '
 '(g = 0, two poles of order ≤ 2), giving 4√p')
NOTIT=('It is not the constructive form of conjecture 6, which asks for every b = 2ᵏ: it covers only the k with 2ᵏ − 1 '
 'prime (whether there are infinitely many is unknown), and the root fails for composite 2ᵏ − 1 (0.570·b at k = 15, '
 '0.534·b at k = 21); so the constructive form stays open')
PARA=('**The constructive form when 2ᵏ − 1 is prime: a theorem (written proof citing the Weil bound, checked once; four '
 'exponents by exact computation; 2026-12-14; `C6M/`; not in Lean).** In the wording of the check (`C6M/CHECK.md`): '
 'let k ≥ 13 with p = 2ᵏ − 1 prime, b = 2ᵏ, '+ROOT+'. Then n_k < b^L, its square and cube have the admissible digit '
 'lengths (n_k ∈ I_b), n_k is computable from k in time polynomial in b, and 4·D(n_k) ≥ 3b, D being the conjecture\'s '
 'count of distinct digit values of n² and n³. The proof is analytic for k ≥ 57 (the first exponent it has to cover '
 'is 61); for k = 13, 17, 19 it is an exact big-integer computation (D = 6,152, 98,670, 394,647 against 3b/4 = 6,144, '
 '98,304, 393,216) and for k = 31 a computation from the proved digit formulas with a bitmap (1,616,808,717 against '
 '1,610,612,736); these four are all the exponents with 2ᵏ − 1 prime between 13 and 56, taken from the known list. '
 'Cited, not proved here: '+WEIL+'. The error budget: margin/error 1.2692 at k = 57, 4.154 at k = 61, 0.9456 at k = 56. '
 'An independent checker re-derived every lemma, reproduced the counts at all four exponents with its own code (at '
 'k = 31 using only the exact digit lemma 2.1, not the carry rules), compared the digit formulas with true digits at '
 'k = 31 on both windows and 140,000 positions (no mismatch), recomputed the error budget, and found no error; it '
 'notes two minor gaps (range conditions checked by script rather than written out; a cubic interpolated in q), both '
 're-derived by hand, and three cosmetic slips. Not checked by it: the Weil bound itself, Lucas–Lehmer below 57, the '
 'other members of the family. The root is one member (the default) of the outside consultation\'s family (C6C.2); '
 'the prover corrected its details: the square\'s bottom digit is 2d + E − r (not E + 2d − r − 1); the middle cube '
 'string has u = p − 2, so its carry rule is y + z ≥ p − 1; the top and bottom strings have u = 1 and the rule '
 'y + z ≥ p; with these the digit formulas are exact inside clean windows of 7 and 11 positions (no O(1) '
 'exceptions). '+NOTIT+'. No human has read it.')
F='DAN12/FOR-DAN.md'
edit(F,[
 ('The constructive form of conjecture 6 (`conj6constructive`) is open; a probe of explicit families is negative (below).',
  'The constructive form of conjecture 6 (`conj6constructive`) is open; it is proved when 2ᵏ − 1 is prime (k ≥ 13; written proof citing the Weil bound, checked once; below), and explicit families fail for composite 2ᵏ − 1.'),
 ('the constructive form (3b/4 for b = 2ᵏ) is open |','the constructive form (3b/4 for b = 2ᵏ) is proved when 2ᵏ − 1 is prime (k ≥ 13; written proof, checked once) and open otherwise |'),
],flex=False)
edit(F,[
 ('"For every large k with 2ᵏ − 1 prime" is a lead, being written up for an independent check, not a proof;',
  '"For every large k with 2ᵏ − 1 prime" was then proved for one member of the family (next paragraph; written proof citing the Weil bound, checked once);'),
 ('The constructive form\nremains open for every k.\n','The constructive form\nremains open in general.\n\n'+wrap(PARA)+'\n'),
],flex=True)
edit(F,[('C6C.0, C6C.1, C6C.2,','C6C.0, C6C.1, C6C.2, C6M.1,'),('LADDER.1, LOW.1–LOW.3,','LADDER.1, LOW.1–LOW.3, BX.5,')])
edit(F,[('[`DEAD-ENDS.md`](DEAD-ENDS.md) §1 (records in `PUSH24/X/`, `EXPERIMENTS.md` BX.4).',
  '[`DEAD-ENDS.md`](DEAD-ENDS.md) §1 (records in `PUSH24/X/`, `EXPERIMENTS.md` BX.4). Later (2026-12-14) the method of the 2026 worst-case\nSubset Sum algorithm in O(2^0.49n) was tested for this join and does not transfer: its per-frequency object is not a\nproduct over input coordinates here (`EXPERIMENTS.md` BX.5).')],flex=True)
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C6M.1 Conjecture 6, constructive form, proved when 2ᵏ − 1 is prime (k ≥ 13): one explicit root with 4·D ≥ 3b; written proof citing the Weil bound, checked once; four exponents by exact computation (2026-12-14 12:51–13:36 UTC; ivory and eventeo; `C6M/`)

- **Theorem** (wording of `C6M/CHECK.md`): let k ≥ 13 with p = 2ᵏ − 1 prime, b = 2ᵏ, """+ROOT+""". Then
  n_k < b^L and ℓ_b(n_k²) + ℓ_b(n_k³) = b (n_k ∈ I_b), n_k is computable from k in poly(b) bit operations, and
  4·D(n_k) ≥ 3b, D = `distinctLetters b n` of the conjectures repository. (The root is the member dh = dd = 4 of the
  64 of C6C.2.)
- **Proof:** analytic for k ≥ 57 (the first exponent it must cover is 61); exact computation at k = 13, 17, 19 (big
  integers: D = 6,152 / 98,670 / 394,647 against 3b/4 = 6,144 / 98,304 / 393,216) and k = 31 (proved digit formulas
  and a 2³¹-bit bitmap, `bitmap31.c`: |S₀ ∪ C₀| = 1,616,808,717 against 1,610,612,736, 0.752885·b); these four are
  all the k with 2ᵏ − 1 prime between 13 and 56 (known list). Cited, not proved: """+WEIL+""".
- **Error budget:** margin (13/4500)p − 34.75 against 6λ(λ + 0.2)√p + 52√p·T(0.1): ratio 0.9456 at k = 56, 1.2692
  at k = 57, 4.154 at k = 61.
- **Origin and corrections:** the construction of the 2026-12-14 consultation (C6C.2), lemma order from its third
  answer; the prover's corrections (`C6M/NOTES.md` item 1): square bottom digit 2d + E − r (not E + 2d − r − 1);
  middle cube string u = p − 2, carry rule y + z ≥ p − 1; top and bottom strings u = 1, rule y + z ≥ p; with these the
  formulas are exact inside clean windows w = 7 (square), 11 (cube), with no O(1) exceptions. Kill rules fixed
  before the first run (`killtests.py`), all passed.
- **Check** (`CHECK.md`, an independent agent, 13:20–13:36 UTC, code `check2/`): **no ERROR, no GAP that affects the
  theorem.** Own counts at all four exponents (6,152; 98,670; 394,647; at k = 31 1,616,808,717 from a program using
  only Lemma 2.1, no carry rules); digit formulas against true digits at k = 31 on both windows and on 140,000
  positions, 0 mismatches; error budget recomputed (60-digit Decimal), identical; Weil form, hypotheses and pole count
  checked (exhaustive at p = 23, 31, 47: max |S|/√p 3.70 ≤ 4). Two minor GAPs (range conditions verified by script,
  re-derived by hand; Lemma 8.1's cubic interpolated, re-derived) and three cosmetic SLIPs. Not checked: the Weil
  bound itself, Lucas–Lehmer for k ≤ 56 (known list used), the other 63 members, composite k.
- **What it is not:** """+NOTIT+""". Not in Lean. No human has read it.

## BX.5 Conjecture 2: the method of the worst-case Subset Sum algorithm in O(2^0.49n) does not transfer to the search's join (2026-12-14 12:30–12:54 UTC; ivory and eventeo; `ADVISOR/2026-12-14-conj2alias.md`)

- **What the method needs** (read from the 2026 preprint): the solutions are the fibre over a known target of a
  homomorphism from a product domain, so each frequency of the modular checksum is a product over input coordinates
  (computable without lists), large frequencies are a near-neighbour relation between two lists, aliases are
  failures of an integer equation (R1–R5 in the log).
- **Our join:** the only exact known-target identity is over the output (digit counts all odd ⇔ nice; 2^b
  frequencies, no aliases); its per-frequency object has no product form over the digits of n (carries).
- **Kill test** (exact ranks mod 2³¹ − 1, `k1_gen.py`, `k1_rank.c`): the per-frequency parity character is **full rank
  across the split in 13 of 13 (base, split) pairs, bases 12–25** (b = 25, s = 3: 411 of 411, 90 % of the energy in
  357), as flat as an i.i.d. matrix; one-digit tests have rank exactly b^(p+1−s)/gcd(e, b) until full; the Subset Sum
  shape on the same index sets has rank P′ as it must.
- **The outside answer's two statements as tested here** (one turn, $0.581): (1) a planted-cube-collision lemma
  giving that every histogram checksum into an abelian group factors through the digit sum mod b − 1 or has separation
  rank b^Ω(L): the identity verified on 200 of 200 cases and the Hankel rank formula on 14 of 14; asymptotic only,
  vacuous at bases 60–200; (2) the rectangle-defect lattice has full rank b − 1 and index 1 (even b) or 2 (odd b):
  verified at 6 bases, 12 graphs. Its loophole (a full-rank kernel can still be cheap per frequency) is correct.
- **The loophole, priced:** even a free per-frequency oracle needs min(2^b, 16·N) evaluations: no gain at b = 64,
  at most ×160 at b = 100; a gain would need an exact near-polylog evaluation of digital functions along cubes (open).
- **Verdict:** dead for conjecture 2; no surviving lead.

""")])
edit('PUBLIC/DEAD-ENDS.md',[
("**Corrected 2026-12-14:** a variant that places the square's intervals where the cube's carry collisions are densest is measured above 3/4 at k = 13, 17, 19 (C6C.2), so for prime 2ᵏ − 1 this line is not a dead end; no proof |",
 "**Corrected 2026-12-14:** a variant that places the square's intervals where the cube's carry collisions are densest is measured above 3/4 at k = 13, 17, 19 (C6C.2), and for prime 2ᵏ − 1 one member of it is now a theorem (every k ≥ 13: C6M.1, written proof citing the Weil bound, checked once), so for prime 2ᵏ − 1 this line is not a dead end |"),
("| C6C.1, C6C.2; `VIC2/NOTES.md` |","| C6C.1, C6C.2, C6M.1; `VIC2/NOTES.md`, `C6M/` |"),
])
# DEAD-ENDS §1 row: insert after the last table row of §1 (before blank line preceding "Specific to **conjecture 4**")
s=open('PUBLIC/DEAD-ENDS.md',encoding='utf-8').read()
a=s.index('\n\nSpecific to **conjecture 4**')
row=('\n| **The Subset Sum alias-checksum method** (worst-case O(2^0.49n), 2026; tested 2026-12-14) | [M/P] The method needs the '
 'solutions to be the fibre of a homomorphism from the input product over a known target, so that each frequency is a '
 'product over input coordinates and large frequencies are a near-neighbour relation between two lists. The join\'s only '
 'exact known-target identity is over the output (digit counts all odd ⇔ nice, 2^b frequencies, no aliases); its '
 'per-frequency object is full rank and as flat as a random matrix across the split in 13 of 13 tested (base, split) '
 'pairs, bases 12–25 (b = 25: 411 of 411); one-digit tests have rank exactly b^(p+1−s)/gcd(e, b) until full; no '
 'additive quotient of the histogram separates across the split (defect lattice of index 1, or 2 at odd b, at 6 '
 'bases). An outside model\'s asymptotic no-go (every histogram checksum factors through the digit sum or has '
 'separation rank b^Ω(L)) checks here but is vacuous at bases 60–200. Even a free per-frequency oracle needs '
 'min(2^b, 16N) evaluations: no gain at b = 64, at most ×160 at b = 100 | BX.5; `ADVISOR/2026-12-14-conj2alias.md` |')
s=s[:a]+row+s[a:]
open('PUBLIC/DEAD-ENDS.md','w',encoding='utf-8').write(s)
edit('PUBLIC/README.md',[
("**Constructive form open for every k:** explicit families stay below 0.72·b when 2ᵏ − 1 is composite (k = 9, 10, 11, 14); when 2ᵏ − 1 is prime an explicit root is measured above 3/4 at k = 13, 17, 19 (no proof) |",
 "**Constructive form:** proved when 2ᵏ − 1 is prime (k ≥ 13, one explicit root); open otherwise (explicit families stay below 0.72·b for composite 2ᵏ − 1) |"),
("| Lean (existence); measured (constructive) |","| Lean (existence); written proof citing the Weil bound, checked once (constructive, 2ᵏ − 1 prime) |"),
("[`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md) |","[`ADVISOR/2026-12-14-c6c.md`](ADVISOR/2026-12-14-c6c.md), [`C6M/`](C6M/) |"),
])
edit('DAN12/README.md',[
("composite k: outside family ≤ 0.695; open for every k |","composite k: outside family ≤ 0.695; open for every k; **C6M.1 (2026-12-14, written proof citing the Weil bound, checked once): proved when 2ᵏ − 1 is prime, k ≥ 13 (one explicit root, 4·D ≥ 3b; k = 13, 17, 19, 31 computed); open for composite 2ᵏ − 1** |"),
("judged unattainable above b ≈ 2 × 10⁴ under the uniform model (a model-based remark, not a proof) |","judged unattainable above b ≈ 2 × 10⁴ under the uniform model (a model-based remark, not a proof); BX.5 (2026-12-14): the 2026 Subset Sum O(2^0.49n) method does not transfer (no product form; full rank 13 of 13) |"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C6M.1, BX.5 recorded**: #6 constructive form proved when 2ᵏ − 1 is prime, k ≥ 13 (written proof citing Weil, checked once; open otherwise); #2: the Subset Sum alias-checksum method does not transfer.\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C6M.1, BX.5 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` conjecture 6 and 2; `PUBLIC/README.md` row 6; `PUBLIC/DEAD-ENDS.md` §1, §2; `DAN12/README.md`; `publish.py`: `C6M/`, the conj2alias consultation). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C12.12", "C6C.2",','"C12.12", "C6C.2", "C6M.1", "BX.5",'),
('    ("VIC2", "VIC2"),','    ("C6M", "C6M"),   # __pycache__ and binaries skipped; every file under 0.1 MB\n    ("ADVISOR/2026-12-14-conj2alias-tests", "ADVISOR/2026-12-14-conj2alias-tests"),\n    ("VIC2", "VIC2"),'),
('    "2026-12-14-c6c.astra63-3.txt",\n','    "2026-12-14-c6c.astra63-3.txt",\n    "2026-12-14-conj2alias.md", "2026-12-14-conj2alias.prompt.txt", "2026-12-14-conj2alias.astra63-1.txt",\n'),
])
