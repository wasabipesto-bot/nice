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
B6=('**Second independent check (2026-12-14, `C6M/CHECK-B.md`, 16:57–17:10 UTC; written before the first report was '
 'read):** no error; the theorem as stated. One gap closed by hand: the 11 window inequalities of Lemma 7.2 (per case) '
 'written out with their slopes, valid for every q ≥ 24 (the script had tested them only up to q = 10¹², while every '
 'Mersenne k ≥ 61 has q > 7·10¹⁶); the Weil citation marked as the one input it could not check offline; four cosmetic '
 'slips. Its own code (`checkB/`): D = 6,152 and 98,670 at k = 13, 17, closed forms and clean-range digits against '
 'residue arithmetic and big integers 0 mismatches, conic sums at p = 8,191 and 131,071 below 3.11√p, Lemma 7.2 set '
 'descriptions 0 discrepancies at q = 24…60, 97, 160, error budget 1.26915 at k = 57 (minimum over 57…1000). Not '
 'checked: the Weil bound and its bibliography, k = 19 and 31 (not rerun), Lemma 7.3 on exact 3-D transforms, the '
 'other 63 members. Against the first check: no disagreement.')
B9=('**Second independent check (2026-12-14, `PUSH24/XII9/CHECK-B.md`, 16:57–17:20 UTC; written before the first report '
 'was read):** no error, no gap; Proposition A, Theorem W, Theorem 4 and Corollary 5 as stated; three slips (the '
 'parenthetical after Theorem W; the integer P of the wall representation is 9(a + q⁰c)/3^i; the class gloss). Its own '
 'code (`checkB/`): Computation T re-implemented, same 17 + 78 classes; an exact scan of every residue of the '
 'certificate at three bases, 0 unlisted residues reaching ½ (nearest excluded pair (5; 86), 2.2·10⁻⁴ below the '
 'threshold); Theorem W at the edge of its hypothesis on 175 digits (largest run/bound 0.9855); exact ends on six bases, '
 'no digit outside 𝒦₉ with an end ≥ E. Not checked: the cited inputs, the probe sieve and Computation R beyond five '
 'bases, the kill test, §§8–10. Against the first check: no disagreement.')
B10=('**Second independent check (2026-12-14, `PUSH24/XII10/CHECK-B.md`, 16:57–17:30 UTC; written before the first '
 'report was read):** no error, no gap; Theorems A, B, D and C as stated; its own assembly of Theorem C agrees case by '
 'case; three wording slips. Its own code (`checkB/`): exact ends of every residual digit at nine primes from '
 '4,775,437 to 23,456,789, none ≥ E; Lemmas 2–4 and Lemma R against true collisions (58,215 congruence solutions, '
 'each an equality of real digits); Lemma 9 with the exact c on 12,784 comparisons (largest ratio 0.482, an exceptional '
 'digit); exact ends of 180 exceptional digits at 30 primes, largest 0.00053·m. Not checked: Computation X in full, '
 'the rerun of Computation T at 1,777,778, Lemma 8(b)–(d) numerically, the cited inputs. Against the first check: no '
 'disagreement of substance.')
# EXPERIMENTS: append paragraphs at end of each entry
s=open('EXPERIMENTS.md',encoding='utf-8').read()
def append_to_entry(s, head, para):
    a=s.index(head); b=s.index('\n## ',a+5)
    return s[:b]+'\n- '+textwrap.fill(para,116,subsequent_indent='  ',break_long_words=False,break_on_hyphens=False)[0:]+'\n'+s[b:]
for head,para in [('## C6M.1 ',B6),('## C12.12 ',B9),('## C12.13 ',B10)]:
    a=s.index(head); b=s.index('\n\n## ',a)
    s=s[:b]+'\n- '+textwrap.fill(para,116,subsequent_indent='  ',break_long_words=False,break_on_hyphens=False)+s[b:]
open('EXPERIMENTS.md','w',encoding='utf-8').write(s)
C14=('**The per-base cover check for bases without a large prime factor (2026-12-14; measured; fails as a route, usable '
 'as a pre-filter; `PUSH24/XII11/`, `ADVISOR/2026-12-14-c12smooth.md`, `ADVISOR/2026-12-14-c12smooth2.md`).** Measured '
 'over every base 1,001–10⁶ (the all-digit runs): a digit with an end ≥ m/10 occurs only for m = G·P with P prime and '
 'G ∈ {3, 4, 6, 8, 9}, or m = 2^i·3^j (24 bases); the 27,031 bases with largest prime factor below m^(1/3) have no '
 'end-passing pair. The cover check certifies, per base and per class of digits (g = gcd(x², m) ≤ 9), that every '
 'digit of the class has a cube–cube collision in every h − 6 consecutive positions (h = ⌈L/2⌉), so both ends are '
 'below h; if every class passes, the base has no nice two-run number. Soundness tests: no violation against the '
 '80,025 exact long ends of the bases 1,001–10⁶, none on 20.7 million digits at their minimal windows, none on 34,618 '
 'direct instances of its lemma. Coverage for 10⁶ < b ≤ 10⁷: 12.67 % of the bases outside {prime, G·P, 2^i·3^j} '
 '(3.0 % near 10⁶, 21.8 % near 10⁷), and 47 %, 59 %, 75 % in samples at 10⁸, 10⁹, 10¹²; prime and G·P bases never '
 'pass. The second consultation measured why the unit class fails (no divisor of m in about [30, √m/6]; the worst '
 'curvature; a Dirichlet j sharing a prime with m) and two added certificates raised the share near 9·10⁶ from '
 '21.4 % to 33.2 %. By the rule fixed in advance this fails as a route to the bases without a large prime factor; it '
 'remains usable as a pre-filter before the all-digit program. The lemmas proved in `PUSH24/XII11/PROOF-NOTES.md` are '
 'not independently checked.')
F='DAN12/FOR-DAN.md'
edit(F,[
 ('b = 9M + 1 with M prime ≥ 10⁶ (written proofs checked once, with computations;','b = 9M + 1 with M prime ≥ 10⁶ (written proofs checked twice, with computations;'),
 ('(k ≥ 13; written proof citing the Weil bound, checked once; below)','(k ≥ 13; written proof citing the Weil bound, checked twice; below)'),
 ('is proved when 2ᵏ − 1 is prime (k ≥ 13; written proof, checked once) and open otherwise','is proved when 2ᵏ − 1 is prime (k ≥ 13; written proof, checked twice) and open otherwise'),
 ('9·prime proved (written, checked once)','9·prime proved (written, checked twice)'),
 ('(next paragraph; written proof citing the Weil bound, checked once);','(next paragraph; written proof citing the Weil bound, checked twice);'),
 ('**The constructive form when 2ᵏ − 1 is prime: a theorem (written proof citing the Weil bound, checked once; four','**The constructive form when 2ᵏ − 1 is prime: a theorem (written proof citing the Weil bound, checked twice; four'),
 ('**The bases b = 9M + 1, M prime: a reduction (written proof, checked once, 2026-12-14;','**The bases b = 9M + 1, M prime: a reduction (written proof, checked twice, 2026-12-14;'),
 ('conjecture 12 holds (written proofs, each checked once, with exact computations','conjecture 12 holds (written proofs, each checked twice, with exact computations'),
 ('(Theorems A–D and computations, checked once)','(Theorems A–D and computations, checked twice)'),
 ('(3) composite m without a large prime factor: nothing.','(3) composite m without a large prime factor: nothing proved; a per-base cover check is measured (next paragraph but one).'),
])
# insert second-check sentences at end of the three paragraphs (before "No human has read it." of each)
s=open(F,encoding='utf-8').read()
for head,para in [('**The constructive form when 2ᵏ − 1 is prime: a theorem',B6),('**The bases b = 9M + 1, M prime: a reduction',B9),('**The bases b = 9M + 1, M prime ≥ 10⁶: conjecture 12 holds',B10)]:
    a=s.index(head); b=s.index('\n\n',a)
    s=s[:b]+'\n\n'+wrap(para.replace('**Second independent check','**A second independent check'))+s[b:]
a=s.index('**What remains of conjecture 12** (after'); b=s.index('\n\n',a)
s=s[:b]+'\n\n'+wrap(C14)+s[b:]
s=s.replace('C12.0–C12.13,','C12.0–C12.14,',1)
open(F,'w',encoding='utf-8').write(s)
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.14 Conjecture 12, bases without a large prime factor: the per-base cover check, measured; fails as a route, usable as a pre-filter (2026-12-14 13:36–14:50 UTC and two consultations; eventeo; `PUSH24/XII11/`, `ADVISOR/2026-12-14-c12smooth.md`, `ADVISOR/2026-12-14-c12smooth2.md`)

- **Measured fact** (every base 1,001–10⁶, the all-digit runs; first consultation's log): 37,093 bases have a digit
  with an end ≥ m/10, every one with m = G·P (P prime, G ∈ {3, 4, 6, 8, 9}) or m = 2^i·3^j (24 bases); every base
  with an end-passing pair has G ∈ {3, 4, 6, 8, 9}; the 27,031 bases with P(m) < m^(1/3) have no end-passing pair.
- **What the cover check certifies** (`PROOF-NOTES.md`, Lemma 0, 1A, 1B, Theorem 2; **not independently checked**):
  per base, per class d = gcd(x³, m) of the digits with g ≤ 9, a pass at N = h − 6 proves that every digit of the
  class has a cube–cube collision in every h − 6 consecutive positions, so J ≤ h − 7 and K ≤ h − 1; if every class
  passes, the base has no nice two-run number (g ≥ 11 by the square period; g = 10 impossible).
- **Soundness tests:** A1, every base 1,001–10⁶ (799,200 bases) against the 80,025 exact E lines: 0 violations;
  B, 414 bases, 20,694,504 digits at their minimal windows: 0 violations (largest run/N* 0.40); Lemma 1A directly
  on 54 bases, 34,618 instances: 0 failures (the bound attained); `val_cover.py` against the C code: 0 mismatches.
- **Coverage 10⁶ < b ≤ 10⁷** (7,200,000 bases): prime and G·P (G ≤ 9) 0 %; 2^i·3^j 0 %; the rest (5,568,270 bases)
  **12.67 %** closed (P(m) > m^(2/3) 33.3 %, between 3.5 %, P(m) < m^(1/3) 0.02 %), rising from 3.0 % near 10⁶ to
  21.8 % near 10⁷; samples of 3,000 random bases per decade: 47 % (10⁸), 59 % (10⁹), 75 % (10¹²). No treated digit
  had an end ≥ h.
- **Mechanism of failure** (second consultation, exact): of the rest bases failing the unit class at 9·10⁶, 28 % have
  no divisor of m in about [30, √m/6] (A), 16 % have a usable divisor but the worst curvature too small (B), 56 % a
  Dirichlet j sharing a prime with m (C). Two added certificates (diamond, determinant-one neighbour) raise the
  closed share near 9·10⁶ from 21.4 % to 33.2 %.
- **Verdict** (rule fixed in `SKETCH.md` before any run): **fails** as a route (below half of the bases closed);
  usable as a pre-filter before the all-digit program. Reflection-progression certificates cannot reach m with no
  divisor in about [30, √m/6].

""")])
s=open('PUBLIC/DEAD-ENDS.md',encoding='utf-8').read()
a=s.index('\n## 3a. Conjecture 3')
para=("[M] A per-base cover check for the bases whose b − 1 has no large prime factor (2026-12-14; `PUSH24/XII11/`, "
 "two consultations `ADVISOR/2026-12-14-c12smooth.md`, `…c12smooth2.md`): reflection-progression certificates prove "
 "cube–cube collisions class by class; sound in every test, but over 10⁶ < b ≤ 10⁷ they close only 12.67 % of the bases "
 "outside {prime, G·P, 2^i·3^j} (47–75 % in samples at 10⁸–10¹²) and never a prime or G·P base, because the unit class "
 "needs a divisor of m in about [30, √m/6], a large enough curvature and a Dirichlet j coprime to m; two added "
 "certificates raise the share near 9·10⁶ only from 21.4 % to 33.2 %. Fails as a route by the rule fixed in advance; "
 "usable as a pre-filter (C12.14; its lemmas are not independently checked).\n")
s=s[:a]+'\n'+wrap(para)+'\n'+s[a:]
open('PUBLIC/DEAD-ENDS.md','w',encoding='utf-8').write(s)
edit('PUBLIC/DEAD-ENDS.md',[('C6M.1, written proof citing the Weil bound, checked once','C6M.1, written proof citing the Weil bound, checked twice')])
R='PUBLIC/README.md'
edit(R,[
("| **written proof, checked once** |","| **written proof, checked twice** | a complete proof document, read by two independent agents, each seeing only the proof and running its own exact experiments, the second writing its findings before reading the first report; every numerical step tested by a script; no outside referee; **not formalised and not read by a human** |\n| **written proof, checked once** |"),
("| Lean (existence); written proof citing the Weil bound, checked once (constructive, 2ᵏ − 1 prime) |","| Lean (existence); written proof citing the Weil bound, checked twice (constructive, 2ᵏ − 1 prime) |"),
("(written, checked once; 67,954 smaller bases not yet run)","(written, checked twice; 67,954 smaller bases not yet run)"),
("| count to a bound; Lean (prime b − 1, b ≥ 2²⁴); written proofs, each checked once (Theorem P with an exact computation) |","| count to a bound; Lean (prime b − 1, b ≥ 2²⁴); written proofs, checked twice (9·prime) or once (the others; Theorem P with an exact computation) |"),
])
edit('DAN12/README.md',[
("C6M.1 (2026-12-14, written proof citing the Weil bound, checked once)","C6M.1 (2026-12-14, written proof citing the Weil bound, checked twice)"),
("C12.12 (checked once; Corollary 5 computed)","C12.12 (checked twice; Corollary 5 computed)"),
("C12.13 (checked once, with computations)","C12.13 (checked twice, with computations)"),
("111,119 ≤ M ≤ 999,983 not run.","111,119 ≤ M ≤ 999,983 not run. C12.14 (measured): per-base cover check for bases without a large prime factor closes 12.67 % of the rest over 10⁶–10⁷; fails as a route, usable as a pre-filter; lemmas not independently checked."),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **second checks recorded** (C6M.1, C12.12, C12.13 now checked twice, no disagreement); **C12.14** cover check measured, fails as a route; L7 note on arXiv 2601.11376 (not applicable; watch O6).\n"),
])
edit('L7/WATCH.md',[("| O6 | Effective Ridout / Subspace with usable constants | A speculative tie to conjecture 12's cores (slopes in ℤ[ω, ∛3]) | Record the constants; act only if they land below 10¹² |",
 "| O6 | Effective Ridout / Subspace with usable constants | A speculative tie to conjecture 12's cores (slopes in ℤ[ω, ∛3]) | Record the constants; act only if they land below 10¹². **2026-12-14:** arXiv 2601.11376 (effective Roth and Ridout constants for cube roots from an effective abc) read in full: not applicable, since the G3-core obstruction is a mod-P question (a prime dividing a small value of the norm form 3j³ − t·z³), not the approximation of a fixed algebraic number, and the paper is conditional on an effective abc (`L7/2026-12-14-arxiv-2601.11376.md`) |")])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: round 23** (second checks of C6M.1, C12.12, C12.13 recorded, labels \"checked twice\"; C12.14 cover check measured, fails as a route; L7 note 2601.11376, WATCH O6; `publish.py`: CHECK-B/checkB, XII11, c12smooth consultations, the L7 note). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C6M.1", "BX.5", "C12.13",','"C6M.1", "BX.5", "C12.13", "C12.14",'),
('    ("C6M", "C6M"),','    ("PUSH24/XII11", "PUSH24/XII11"),   # binary cover skipped\n    ("ADVISOR/2026-12-14-c12smooth-tests", "ADVISOR/2026-12-14-c12smooth-tests"),   # ev/ raw outputs excluded\n    ("ADVISOR/2026-12-14-c12smooth2-tests", "ADVISOR/2026-12-14-c12smooth2-tests"),   # ev/ raw outputs excluded\n    ("L7/2026-12-14-arxiv-2601.11376.md", "L7/2026-12-14-arxiv-2601.11376.md"),\n    ("C6M", "C6M"),'),
('    "2026-12-14-conj2alias.md", "2026-12-14-conj2alias.prompt.txt", "2026-12-14-conj2alias.astra63-1.txt",\n',
 '    "2026-12-14-conj2alias.md", "2026-12-14-conj2alias.prompt.txt", "2026-12-14-conj2alias.astra63-1.txt",\n    "2026-12-14-c12smooth.md", "2026-12-14-c12smooth.prompt.txt", "2026-12-14-c12smooth.reply2.txt",\n    "2026-12-14-c12smooth.reply3.txt", "2026-12-14-c12smooth.astra63-1.txt", "2026-12-14-c12smooth.astra63-2.txt",\n    "2026-12-14-c12smooth.astra63-3.txt",\n    "2026-12-14-c12smooth2.md", "2026-12-14-c12smooth2.prompt.txt", "2026-12-14-c12smooth2.reply2.txt",\n    "2026-12-14-c12smooth2.reply3.txt", "2026-12-14-c12smooth2.astra63-1.txt", "2026-12-14-c12smooth2.astra63-2.txt",\n    "2026-12-14-c12smooth2.astra63-2.sent.txt", "2026-12-14-c12smooth2.astra63-3.txt",\n'),
('                    "PUSH24/XII10/check2/out/near.")','                    "PUSH24/XII10/check2/out/near.",\n                    "ADVISOR/2026-12-14-c12smooth-tests/ev/", "ADVISOR/2026-12-14-c12smooth2-tests/ev/")'),
],flex=False)
