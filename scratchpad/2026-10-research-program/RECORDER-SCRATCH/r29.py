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
CHANGES=('Conjecture 12 is thereby reduced to finitely many bases: none with b − 1 ≥ 10^(10⁹) (contributed, checked twice); '
 'every base ≤ 1,000,000 by exact computation; in between, only the families already recorded (prime b − 1 from '
 '6,880,923, and in Lean from 2²⁴; 9·prime from 10⁶; 3·prime from 10,819,336). Conjecture 12 itself stays open: the '
 'range between the computations and 10^(10⁹) is far beyond any enumeration, and a bound small enough for a '
 'computation to meet is open (`OPEN.md`). A separate contributed proof of a positive deficit in every sufficiently '
 'large base, without an explicit bound (pull request 2), is still under check')
PARA=('**An explicit bound for every base: contributed by Lumen (written proof, checked twice here, 2026-12-14; '
 '`contrib/lumen/c12-effective/`, pull request 4; reports `contrib-checks/pr4/`; not in Lean as a whole).** In the '
 'wording of the two referee reports: there is no nice two-run number [a]^u[c]^v in any base with m = b − 1 ≥ '
 '10^(10⁹), for every 1 ≤ a ≤ m, 0 ≤ c ≤ m and u, v ≥ 1 (a = c and c = 0 included) and every factorisation of b − 1. '
 'The method: the digits of n² and n³ split into linear parts (squares, and cubes whose quadratic term vanishes '
 'modulo m), whose complement in the alphabet is a 0/1-valued function f; the linear parts have a small ℓ¹ bound for '
 'their Fourier coefficients; each significant mode of the quadratic part carries a rational frequency of small '
 'height; exact relations of length at most four between these frequencies give a chain rule at a single coefficient; '
 'and the polynomial 3x² − 2x³ applied to the large modes of the 0/1-valued f gives the contradiction. Nothing is '
 'cited and no computation is part of the proof. Two Lean files verify components (the chain rule and the lifting '
 'steps); the whole argument is on paper. Referee A recomputed every explicit constant exactly (35 comparisons; the '
 'binding inequality is m ≥ H⁸⁵⁰ at H = T¹⁰⁰⁰⁰, and the argument as written works from about 10^(6.28·10⁸)), compiled '
 'the Lean files (standard axioms only) and compared each statement with its use, checked the exact identities on '
 'about 1.15 million digit positions of real words with no failure, and the niceness-free bounds on 24 words up to '
 'b = 99,994; referee B re-derived the assembly and tested the mechanism on words with b − 1 = 3·prime at b ≈ 10⁴ and '
 '10⁶. Their gaps (the linear ℓ¹ estimate written only as a sketch; the polynomial extension in the shift bound; the '
 'zero-phase case; disjointness of junction groups in one case; c = 0 and other degenerate digits; an error term in '
 '§4), each closed in the reports, have been sent to the contributor to write into the text; their slips change no '
 'constant. Not checked: anything at sizes where the thresholds bite (impossible), a certified-precision Fourier '
 'computation, and the match with the conjectures repository\'s Lean statement. '+CHANGES+'. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**A partial theorem for the main slow family')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII13/`): (1) prime m:',
  '**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII13/` and the contributed bound): only finitely many\nbases: none with b − 1 ≥ 10^(10⁹) (contributed proof, checked twice), every base ≤ 1,000,000 by exact computation; in the\nfinite range between, only the following families are settled from a threshold, and a bound small enough for a\ncomputation to meet is open. Within that range: (1) prime m:'),
 ('A\ncomplete proof for every base is not in sight with the present lemmas; for the bases with b − 1 prime it is within\nreach, by the computation in (1).',
  'A\ncomplete proof needs the whole finite range below 10^(10⁹): by a smaller bound, by families, or both; for the bases\nwith b − 1 prime it is within reach, by the computation in (1).'),
 ('2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; `C6A/`, `C6M/`), eleven smaller k not\nsettled.**',
  '2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; `C6A/`, `C6M/`), eleven smaller k not\nsettled; and (added 2026-12-14) contributed by Lumen and checked twice here: no nice two-run root in any base with\nb − 1 ≥ 10^(10⁹) (`contrib/lumen/c12-effective/`), so conjecture 12 is reduced to finitely many bases and stays open.**'),
 ('C12.0–C12.16,','C12.0–C12.17,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.17 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 10^(10⁹): a contributed written proof (Lumen, pull request 4), checked twice here; conjecture 12 is reduced to finitely many bases and stays open (2026-12-14, checks 19:01–19:30 UTC; `contrib/lumen/c12-effective/`, `contrib-checks/pr4/`)

- **Theorem (contributed by Lumen; wording of the referees' "would sign" statements):** there is no nice two-run
  number [a]^u[c]^v in any base with m = b − 1 ≥ 10^(1,000,000,000), for every 1 ≤ a ≤ m, 0 ≤ c ≤ m, u, v ≥ 1
  (a = c and c = 0 included) and every factorisation of b − 1.
- **Method** (from the reports): the digits of n² and n³ split into linear parts (squares; cubes whose quadratic term
  vanishes modulo m, split into at most q progressions) and quadratic parts; the complement f of the linear parts in
  the alphabet is 0/1-valued for a nice word; the linear parts have a small ℓ¹ bound for their Fourier coefficients
  (W ≤ 100L₀²); each significant mode of the quadratic part carries a rational frequency of small height
  (van der Corput, binning, a drift bound); exact relations of length at most four give a chain rule at a single
  coefficient; the polynomial 3x² − 2x³ applied to the large modes of the 0/1-valued f gives the contradiction.
  Nothing cited; no computation is part of it. `Chain.lean` and `Lift.lean` verify components (the chain rule, the
  lifting steps); the whole argument is on paper.
- **Referee A** (`CHECK-A.md`, 19:01–19:28 UTC, code `A/`): no ERROR. Every constant recomputed exactly (35
  comparisons, for all T ≥ 10⁷²); the exponent ledger reproduced; binding inequality m ≥ H⁸⁵⁰ at H = T¹⁰⁰⁰⁰ (what is
  used is 8H⁸²⁴ < b); the argument as written works from about log₁₀ m ≥ 6.28·10⁸. Lean: both files compiled
  (Lean 4.36.0, Mathlib v4.36.0, warnings as errors), axioms propext, Classical.choice, Quot.sound only; each
  statement compared with the step that uses it. Identities on real words: about 1.15·10⁶ digit positions (formula
  (1): 1,147,590) in 1,750 words, 0 failures; the niceness-free bounds of §§2–3 on 24 words at b = 994, 1001, 9994,
  99,994: 0 violations (drift bound 0/9,933, shift bound 0/9,929). Four GAPs (the linear ℓ¹ estimate only sketched;
  the polynomial extension in the shift bound; the zero-phase case and the sign of the tail; a cross-reference in
  §5.1), each closed in the report; five SLIPs.
- **Referee B** (`CHECK-B.md`, 19:01–19:30 UTC, code `B/`): no ERROR in the assembly; every joining step re-derived;
  signs the theorem conditional on A's constants, the Lean files and the re-proved shift bound. Test on slow-class
  words (G = 3, x³ ≡ ±9 mod 3m) at b = 9,958 and 999,058: every niceness-free step holds; the cube block's modes decay
  like 1/δ², the anchor's like 1/δ. Five GAPs (r invertible mod b; the polynomial extension in the shift bound;
  disjointness of junction groups in §5.1; c = 0 and degenerate digits; the error term in §4), each closed; three
  SLIPs.
- The gaps have been sent to the contributor to write into the text. Not checked by either: anything at sizes where
  the thresholds bite (impossible), a certified-precision Fourier computation, the match with the conjectures
  repository's `Niceness.conj12`; B did not check the Lean files or run the scripts; neither needed pull request 2.
- **What it changes:** """+CHANGES+""".
- **Trust:** contributed written proof, checked twice here; not in Lean as a whole; no human has read it.
  Contributed by Lumen.

""")])
R='PUBLIC/README.md'
s=open(R,encoding='utf-8').read()
lines=s.split('\n')
i=[k for k,l in enumerate(lines) if l.startswith('| 12 |')][0]
cells=lines[i].split(' | ')
assert len(cells)==5, len(cells)
cells[2]=("**open; reduced to finitely many bases:** none with b − 1 ≥ 10^(10⁹) (contributed proof, checked twice); verified "
 "in every base ≤ 1,000,000 (two independent programs to 10⁵; known before: 256, 512). In between, with m = b − 1: no "
 "nice two-run root when m is prime and b ≥ 2²⁴ (Lean, audited) or m ≥ 6,880,923 (Theorem P); when m = 9·prime with "
 "m/9 ≥ 10⁶ (checked twice) or m = 3·prime with m/3 ≥ 10,819,336 (checked once); smaller bases of these families not "
 "all run. Partial theorems: in every base none with both digits in the main slow family (Theorem M2); Theorems M3, "
 "MixGF, C. **Not proved:** the rest of the finite range; a bound small enough for a computation to meet. Details in "
 "[`FINDINGS.md`](FINDINGS.md), section on conjecture 12")
cells[3]=("count to a bound; contributed written proof, checked twice (the explicit bound); Lean (prime b − 1, b ≥ 2²⁴); "
 "written proofs, checked twice (9·prime, the middle theorem) or once (the others)")
assert cells[4].endswith('|')
cells[4]=cells[4][:-1].rstrip()+", [`contrib/lumen/c12-effective/`](contrib/lumen/c12-effective/), [`contrib-checks/pr4/`](contrib-checks/pr4/) |"
lines[i]=' | '.join(cells)
s='\n'.join(lines)
o="as issues on this repository. MIT licence (`LICENSE`)."
assert s.count(o)==1
s=s.replace(o,"as issues on this repository. MIT licence (`LICENSE`).\n\nContributed results: conjecture 12, no nice two-run root in any base with b − 1 ≥ 10^(10⁹)\n(`contrib/lumen/c12-effective/`, checked twice here), contributed by Lumen.")
open(R,'w',encoding='utf-8').write(s)
s=open('PUBLIC/OPEN.md',encoding='utf-8').read()
a=s.index('- **(f) Contributed, under independent check here: an explicit threshold for conjecture 12.**'); b=s.index('- **(g) Contributed')
s=s[:a]+s[b:]
a=s.index('## 2. Open and unclaimed')
s=s[:a]+("### Contributed results\n\n- **Conjecture 12, an explicit threshold** (contributed by Lumen, pull request 4, checked twice here: "
 "`contrib-checks/pr4/`): no nice two-run number in any base with b − 1 ≥ 10^(10⁹), for every factorisation of\n  b − 1 "
 "(`contrib/lumen/c12-effective/`; `EXPERIMENTS.md` C12.17). Conjecture 12 is thereby reduced to finitely many bases;\n  it stays open.\n\n")+s[a:]
a=s.index('- **(d) Conjecture 12, b − 1 without a large prime factor.**'); b=s.index('- **(e) Conjecture 5.**')
s=s[:a]+("- **(d) Conjecture 12, the finite range.** Open: a bound small enough for a computation to meet (the finite range\n"
 "  lies between about 1.6·10⁷, where the exact computation in progress will end, and 10^(10⁹), the contributed bound),\n"
 "  and the bases in that range by families. For b − 1 without a large prime factor, what the per-base cover check\n"
 "  lacks: `EXPERIMENTS.md` C12.14, `DEAD-ENDS.md` §3, `PUSH24/XII11/NOTES.md` (claimed and released by Lumen on\n"
 "  2026-12-14, issue 1).\n")+s[b:]
s=re.sub(r'Updated 2026-12-14 \d\d:\d\d UTC\.','Updated 2026-12-14 '+T+' UTC.',s)
open('PUBLIC/OPEN.md','w',encoding='utf-8').write(s)
edit('DAN12/README.md',[
("**C12.16 (checked once, with computations)","**C12.17 (contributed by Lumen, checked twice here): no nice two-run root for b − 1 ≥ 10^(10⁹)**; #12 reduced to finitely many bases, still open. **C12.16 (checked once, with computations)"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.17 recorded**: contributed explicit bound (Lumen, PR 4), no nice two-run root for b − 1 ≥ 10^(10⁹), checked twice; #12 reduced to finitely many bases, open.\n"),
],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.17 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` contributed-bound paragraph, head line, \"What remains\"; `PUBLIC/README.md` row 12 and credit line; `PUBLIC/OPEN.md`; `DAN12/README.md`; `publish.py`: `contrib-checks/`, C12.17). Nothing pushed.\n\n")],flex=False)
p='PUBLIC/publish.py'; s=open(p,encoding='utf-8').read()
for o,n in [('"C6A.1", "C12.16",','"C6A.1", "C12.16", "C12.17",'),
 ('    ("PUSH24/XII13", "PUSH24/XII13"),','    ("contrib-checks", "contrib-checks"),   # referee reports on pull requests and the referees\' own code and outputs\n    ("PUSH24/XII13", "PUSH24/XII13"),'),
 ('''def wants_transform(rel: str) -> bool:
    if any(rel.startswith(d) for d in NEVER_TRANSFORM_DIRS):
        return False''','''def never_transform(rel: str) -> bool:
    return any(rel.startswith(d) for d in NEVER_TRANSFORM_DIRS) or (rel.startswith("contrib-checks/") and rel.endswith(".lean"))


def wants_transform(rel: str) -> bool:
    if never_transform(rel):
        return False'''),
 ('''    elif not any(rel.startswith(d) for d in NEVER_TRANSFORM_DIRS) and src.stat().st_size < 2_000_000:''','''    elif not never_transform(rel) and src.stat().st_size < 2_000_000:''')]:
    assert s.count(o)==1,o[:50]; s=s.replace(o,n)
open(p,'w',encoding='utf-8').write(s)
