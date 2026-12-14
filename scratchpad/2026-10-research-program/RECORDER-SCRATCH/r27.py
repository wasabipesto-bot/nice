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
ROOT=('n_k = c*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + pT_ι)·b^{E−ιm}, with b = 2ᵏ, p = b − 1, L = ⌊(b + 3)/5⌋, '
 '(μ, γ) = (5, 9) for odd k and (15, 3) for even k, j the unique j with 5 | p − γ2^{k−j} and b/216 ≤ (μ2ʲ)³ < 512b/27 '
 '(the canonical choice), m = μ2ʲ, F = (p − γ2^{k−j})/5, s = ⌊F/m⌋, E = sm, V = F − E, and the remaining parameters '
 '(J, D*, v₀, v₂, h, z, κ₀, κ₂, β, a, c, T₀, T_ι, T_s, H = (h, D*, …, D*, z), c* = ⌊b^t⌋ with t = 1/5, 3/5, 2/5 for '
 'k ≡ 1, 2, 3 mod 4) as defined in `C6A/PROOF.md` §1 (restated in full in both checks)')
SMALL=('k = 3 and 5: Lean witnesses `diverse_8` and `diverse_32` in the conjectures repository '
 '(`conjectures/lean/NicenessConjectures/Checks.lean`, proved by `native_decide`); k = 6 and 7: witnesses by '
 'computation recorded in `C6C/winners.out` (family E): n = 13·(64¹³ − 1)/63 + 19 with D = 49 ≥ 48 and '
 'n = 7·(128²⁶ − 1)/127 − 100 with D = 97 ≥ 96, both in I_b (re-counted exactly here)')
OPEN11=('k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}')
BEST=('best known values (measured; D/b exact unless marked): k = 9: 0.719 (`VIC2`); 10: 0.706 (`C6C`, `VIC2`); 11: 0.699 '
 '(`C6C`); 14: 0.683 (`C6C`); 15: 0.677 (C6C.2); 18: 0.673 (`C6C`); 21: 0.670 (`C6A` §8); 22: 0.665 (`C6A` §8); 23: 0.673 '
 '(`C6A` §8, a proved lower bound, D not computed); 25: 0.739 (consultation `c6c2`, a union count with optimised '
 'phases, not an exact D); 26: 0.7367 (canonical member, exact D), and 0.750 rounded in the consultation `c6c2` (a '
 'union count with optimised phases, not an exact D)')
READING=('The conjecture\'s page states the parent form "for every sufficiently large admissible b"; in that reading the '
 'constructive form is established; in the literal reading "for every b ∈ ℬ" it is incomplete at the eleven exponents '
 + OPEN11)
PARA=('**The constructive form for every k ≥ 27: a theorem (written proof, checked twice, 2026-12-14; `C6A/`; not in '
 'Lean; nothing cited).** In the wording of the two checks (`C6A/CHECK.md`, referee A with computation; '
 '`C6A/CHECK-B.md`, referee B, a separate reading; neither saw the other\'s report): for every k ≥ 27 with 4 ∤ k '
 '(either parity, any factorisation of 2ᵏ − 1), the explicit "block-reset" root '+ROOT+', lies in I_b (n_k < b^L and '
 'ℓ(n_k²) + ℓ(n_k³) = b), is computed from k in time polynomial in b, and the base-b digits of n_k² and n_k³ take at '
 'least 3b/4 distinct values. Proof: by hand for k ≥ 42 (the bound at k = 42 is 0.81727·b, the ideal 5/6, and the '
 'inequality is proved for every k ≥ 42); for 29 ≤ k ≤ 41 by a proved lower bound computed exactly, its hypotheses '
 'verified at each k (minimum 0.76285·b at k = 29); for k = 27 by the exact size of the proved digit set, 101,276,666 '
 'against 100,663,296. Referee A computed n² and n³ exactly at k = 26, 27, 29: the digit formulas equal the true '
 'digits at every position used (128 million at k = 27, 488 million at k = 29); exact D = 101,716,160 = 0.757844·b '
 'at k = 27, 0.736739·b at k = 26 (below 3/4: this root does not settle k = 26), 0.779941·b at k = 29; it recomputed '
 'the bounds for 29–41 and the set at 27 from its own derivation. Referee B re-derived the analytic theorem by hand, '
 'recomputed the set at 27, the lane bounds and the exact sets at k = 29, 30, and checked the formulas against true '
 'digits on every member at k ≤ 18 and at k = 22, 23. Their gaps (existence of the canonical member and the side '
 'conditions beyond k = 2000; the extended extents at the value p; the first-third margin, which needs s ≥ 18), each '
 'closed in the reports, and slips are listed at the top of `C6A/PROOF.md` (checked text `PROOF-v1.md`). The '
 'injectivity flag at two small members, (k, j) = (18, 6) and (21, 7), where a cube third is not injective, does no '
 'harm: there the hypothesis of the injectivity lemma is false, and no member the theorem uses is affected. Neither '
 'referee checked C6M or the search table for k ≤ 26. The construction started from an outside consultation '
 '(`ADVISOR/2026-12-14-c6c2.md`), several of whose formulas the prover found false or unproved and replaced '
 '(`C6A/NOTES.md`). **What it settles:** with the theorem of `C6M/` (2ᵏ − 1 prime: k = 13, 17, 19, 31, …), the '
 'constructive form holds for every base 2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19; at the small k there '
 'are '+SMALL+'. **Not settled:** '+OPEN11+'; '+BEST+'. A witness found by any search would settle each of them. '
 +READING+'. No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**A second independent check (2026-12-14, `C6M/CHECK-B.md`'); b=s.index('\n\n',a)
s=s[:b]+'\n\n'+wrap(PARA)+s[b:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('The constructive form of conjecture 6 (`conj6constructive`) is open; it is proved when 2ᵏ − 1 is prime (k ≥ 13; written proof citing the Weil bound, checked twice; below), and explicit families fail for composite 2ᵏ − 1.',
  'The constructive form of conjecture 6 (`conj6constructive`) is proved for every base 2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; below), with witnesses at k = 3, 5, 6, 7; it is not settled at eleven smaller k.'),
 ('the constructive form (3b/4 for b = 2ᵏ) is proved when 2ᵏ − 1 is prime (k ≥ 13; written proof, checked twice) and open otherwise |',
  'the constructive form (3b/4 for b = 2ᵏ) is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice), with witnesses at k = 3, 5, 6, 7, and not settled at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} |'),
 ('The constructive form\nremains open in general.','The constructive form\nwas then still open in general (it is now proved for every k ≥ 27; below).'),
 ('so the constructive form stays open. No human has\nread it.','so this root alone leaves the constructive form open (the block-reset theorem below covers every k ≥ 27). No human\nhas read it.'),
 ('`conj6constructive` is open.','`conj6constructive` is proved for every k ≥ 27 and for k = 13, 17, 19 (written proofs,\n  checked twice; `C6A/`, `C6M/`) and not settled at eleven smaller k.'),
 ('with 111,119 ≤ M ≤ 999,983 not yet run.**','with 111,119 ≤ M ≤ 999,983 not yet run; and (added 2026-12-14) the constructive form of conjecture 6 for every base\n2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; `C6A/`, `C6M/`), eleven smaller k not\nsettled.**'),
 ('C6C.0, C6C.1, C6C.2, C6M.1,','C6C.0, C6C.1, C6C.2, C6M.1, C6A.1,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C6A.1 Conjecture 6, constructive form, proved for every b = 2ᵏ of the family with k ≥ 27: the block-reset root; written proof, checked twice (2026-12-14 15:40–18:47 UTC; ivory and eventeo; `C6A/`, `ADVISOR/2026-12-14-c6c2.md`)

- **Theorem** (wording of `CHECK.md` and `CHECK-B.md`): for every k ≥ 27 with 4 ∤ k, b = 2ᵏ (either parity of k, any
  factorisation of 2ᵏ − 1), """+ROOT+""", lies in I_b (n_k < b^L, ℓ(n_k²) + ℓ(n_k³) = b), is computed from k in
  poly(b) bit operations, and the base-b digits of n_k² and n_k³ take at least 3b/4 distinct values. Nothing cited.
- **Covered:** k ≥ 42 by hand (Theorem 7.1: L ≥ 5p/6 − 45b/m − 342s − 162m² − 279m − 438; 0.81727·b at k = 42; the ideal
  5/6; the final inequality proved for every k ≥ 42); 29 ≤ k ≤ 41 by a proved lower bound L(k) computed exactly with
  its hypotheses verified at each k (minimum 0.76285·b at k = 29; `lanebound.py`); k = 27 by the exact size of the
  proved digit set, G = 101,276,666 against 3b/4 = 100,663,296 (`union2.py`).
- **Referee A** (`CHECK.md`, 18:14–18:30 UTC, code `check2/`): no error. n² and n³ computed exactly at k = 26, 27, 29
  (GMP): formulas equal to the true digits at every position used (128,040,751 at k = 27, 487,889,799 at k = 29);
  exact D = 101,716,160 = 0.757844·b at k = 27, 0.736739·b at k = 26, 0.779941·b at k = 29; L(k) for 29–41 and G at
  27 recomputed from its own derivation; k = 18, 21 members reproduced. Four GAPs, all closed (existence of the
  canonical j beyond k = 2000; Ext′ must be enlarged by one per reduced piece because the digit value p exists;
  hypothesis H1b of Lemma 5.1 is redundant, H1c is the operative one; the true-digit check at k = 26, 27 done) and
  five SLIPs. Not checked: §8, the selection branch, C6M, Lemma 1.2/3.2 by a sweep beyond the k run.
- **Referee B** (`CHECK-B.md`, 18:14–18:47 UTC, code `checkB/`): no error. Theorem 7.1 re-derived by hand; G(27) =
  101,276,666 recomputed; L(k) for 25–47 equal to six digits; exact G at k = 29, 30 (0.773507, 0.793241, each ≥ 3/4 by
  itself); formulas against true digits on every member at k ≤ 18 and at k = 22, 23 (all used positions), prefix
  residues at k = 26, 27; side conditions for every canonical member 22 ≤ k ≤ 400. Three minor GAPs, closed (side
  conditions beyond k = 2000; the first-third margin needs s ≥ 18; existence of the canonical j) and six SLIPs (among
  them: k = 3, 5 are settled by Lean witnesses). Not checked: C6M, §8 beyond k ≤ 18, true digits of thirds 0 and 1 at
  k ≥ 26, the exact D at 27.
- **Injectivity flag:** at (k, j) = (18, 6) and (21, 7) a cube third is not injective; there the hypothesis of
  Lemma 5.1 (H1c) is false, so the lemma does not apply; neither member is used, and for every member the theorem uses
  the hypothesis is proved (k ≥ 42) or verified (29 ≤ k ≤ 41); k = 27 does not use the lemma.
- **Origin:** the 2026-12-14 consultation `c6c2` (block-reset root, synchronisation target −3, packing 5/6); the
  prover found several of its formulas false or unproved and replaced them (`NOTES.md`, "What in the outside answers
  was false or unproved").
- **What it settles:** with C6M.1, the constructive form holds for every base 2ᵏ of the family with k ≥ 27 and for
  k = 13, 17, 19; """+SMALL+""". **Not settled: """+OPEN11+"""**; """+BEST+""". """+READING+""".
- **Trust:** written proof, checked twice. Not in Lean. No human has read it.

""")])
s=open('PUBLIC/DEAD-ENDS.md',encoding='utf-8').read()
o="are leads whose key lemmas were tested numerically here, not proofs checked here | C6C.2; `ADVISOR/2026-12-14-c6c.md` |"
assert s.count(o)==1
s=s.replace(o,"are leads whose key lemmas were tested numerically here, not proofs checked here. **Note 2026-12-14:** those leads concern roots of bounded rational complexity (a bounded number of active sites of bounded residue); the block-reset root of C6A.1, proved above 3/4 for every k ≥ 27 including composite 2ᵏ − 1, has about b^(2/3)/20 reset blocks and lies outside that class, so the leads do not bound constructions in general | C6C.2, C6A.1; `ADVISOR/2026-12-14-c6c.md` |")
open('PUBLIC/DEAD-ENDS.md','w',encoding='utf-8').write(s)
edit('PUBLIC/README.md',[
("**Constructive form:** proved when 2ᵏ − 1 is prime (k ≥ 13, one explicit root); open otherwise (explicit families stay below 0.72·b for composite 2ᵏ − 1) |",
 "**Constructive form:** proved for every k ≥ 27 with 4 ∤ k (one explicit root) and for k = 13, 17, 19; not settled at eleven smaller k |"),
("| Lean (existence); written proof citing the Weil bound, checked twice (constructive, 2ᵏ − 1 prime) |","| Lean (existence); written proofs, checked twice (constructive) |"),
("[`C6M/`](C6M/) |","[`C6M/`](C6M/), [`C6A/`](C6A/) |"),
],flex=False)
s=open('PUBLIC/OPEN.md',encoding='utf-8').read()
a=s.index('- **(a) Conjecture 6, constructive form, every large k with 4 ∤ k.**'); b=s.index('- **(b) Conjecture 12, b − 1 = 3·prime.**')
s=s[:a]+'- **(a) Conjecture 6, constructive form.** A Lean formalisation of the theorem for large k (`C6A/`) is being\n  designed.\n'+s[b:]
a=s.index('- **(b) Conjecture 6, constructive form, small admissible k.**'); b=s.index('- **(c) Conjecture 12, b − 1 = 2^i·3^j.**')
newb=('- **(b) Conjecture 6, constructive form, eleven small k.** Proved for every k ≥ 27 (`C6A/`) and for k = 13, 17, 19\n'
 '  (`C6M/`); witnesses at k = 3, 5 (Lean, in the conjectures repository) and 6, 7 (`C6C/winners.out`). Not settled:\n'
 '  k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}. Best known D/b (measured; exact unless marked): 9: 0.719; 10: 0.706;\n'
 '  11: 0.699; 14: 0.683; 15: 0.677; 18: 0.673; 21: 0.670; 22: 0.665; 23: 0.673 (proved lower bound); 25: 0.739 (union\n'
 '  count, `ADVISOR/2026-12-14-c6c2.md`); 26: 0.7367 (and 0.750 rounded as a union count in the same consultation).\n'
 '  Sources: `C6A/PROOF.md` §8, `C6C/`, `VIC2/`, `EXPERIMENTS.md` C6C.2, C6A.1. A witness (a root in I_b with at least\n'
 '  3b/4 distinct digit values) for each of these eleven k would complete the constructive form for the whole family.\n')
s=s[:a]+newb+s[b:]
s=re.sub(r'Updated 2026-12-14 \d\d:\d\d UTC\.','Updated 2026-12-14 '+T+' UTC.',s)
open('PUBLIC/OPEN.md','w',encoding='utf-8').write(s)
edit('DAN12/README.md',[
("open for composite 2ᵏ − 1** |","open for composite 2ᵏ − 1**; **C6A.1 (2026-12-14, written proof, checked twice): proved for every k ≥ 27 (block-reset root, any factorisation)**; with C6M and the witnesses at k = 3, 5, 6, 7, not settled only at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} |"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C6A.1 recorded**: #6 constructive form proved for every b = 2ᵏ with k ≥ 27 (checked twice); with C6M and witnesses, eleven small k remain.\n"),
],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C6A.1 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` constructive-form paragraph, head lines, row 6, earlier sentences corrected; `PUBLIC/README.md` row 6; `PUBLIC/DEAD-ENDS.md` §2; `PUBLIC/OPEN.md` 1(a), 2(b); `DAN12/README.md`; `publish.py`: C6A, c6c2 consultation, C6A.1). Nothing pushed.\n\n")],flex=False)
edit('PUBLIC/publish.py',[
('"C12.14", "C12.15",','"C12.14", "C12.15", "C6A.1",'),
('    ("C6M", "C6M"),','    ("C6A", "C6A"),   # __pycache__ and binaries skipped\n    ("ADVISOR/2026-12-14-c6c2-tests", "ADVISOR/2026-12-14-c6c2-tests"),\n    ("C6M", "C6M"),'),
('    "2026-12-14-c12sharp.md",','    "2026-12-14-c6c2.md", "2026-12-14-c6c2.prompt.txt", "2026-12-14-c6c2.reply-2.txt", "2026-12-14-c6c2.reply-3.txt",\n    "2026-12-14-c6c2.astra63-1.txt", "2026-12-14-c6c2.astra63-1.sent.txt", "2026-12-14-c6c2.astra63-2.txt",\n    "2026-12-14-c6c2.astra63-3.txt",\n    "2026-12-14-c12sharp.md",'),
],flex=False)
