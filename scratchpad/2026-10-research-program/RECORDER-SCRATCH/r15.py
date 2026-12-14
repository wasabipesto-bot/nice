import os, re, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs, flex=False):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        pat=re.sub(r'(\\ )+', r'\\s+', re.escape(old)) if flex else re.escape(old)
        m=list(re.finditer(pat,s)); assert len(m)==1,(p,old[:70],len(m))
        s=s[:m[0].start()]+new+s[m[0].end():]
    open(p,'w',encoding='utf-8').write(s)
RUN=('**The computation to base 1,000,000 (measured: exact computation, 2026-12-13 14:45 – 2026-12-14 05:07 UTC).** '
 'The second program (`PUSH24/XII6/bridge.c`) was run once, on a second machine (six processes, 360 pieces, about 14 hours), '
 'over every base from 100,001 to 1,000,000 with b mod 5 ≠ 1 (720,000 bases; the bases with b ≡ 1 mod 5 have no nice '
 'number at all). `merge_check.py` found every piece complete and every per-base checksum recomputing: 32,380 bases '
 'needed the second pass, 24,235 pairs of digits pass both ends, 578 words pass the digit-sum congruence, and none is '
 'nice (`PUSH24/XII6/run1e6/MERGE.txt`, `RUN-1E6.md`). The end-passing pairs fall into three kinds of class '
 '(`run1e6/pairs_classes.txt`): 23,979 with both digits g = 4 and x³ ≡ τ, τ ∈ {±8, ±16, ±24} (no τ = ±32), 148 with '
 'both digits g = 3 and τ = ±9, and 108 with both digits g = 9 and 2x³ ≡ ±27 (the table prints these with large τ, '
 'since q = 2). So conjecture 12 is verified in every base ≤ 1,000,000: to 100,000 by two independent programs, from '
 '100,001 to 1,000,000 by the second program only. The raw per-base outputs (91 MB) are not published; '
 '`RUN-1E6.md` gives the commands that regenerate them.')
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
F='DAN12/FOR-DAN.md'
edit(F,[
 ('conjecture 12 checked in every base up to 100,000, (added','conjecture 12 checked in every base up to 100,000 (since 2026-12-14 up to 1,000,000), (added'),
 ('with the computation to 100,000 this leaves the bases with b − 1 prime between 100,001 and 6,880,923 uncovered',
  'with the computation to 1,000,000 this leaves the bases with b − 1 prime between 1,000,000 and 6,880,923 uncovered'),
 ('open; **verified in every base ≤ 100,000**, by two independent programs (known before: ≤ 256, and 512)',
  'open; **verified in every base ≤ 1,000,000** (to 100,000 by two independent programs; from 100,001 to 1,000,000 by the second program) (known before: ≤ 256, and 512)'),
 ('the range 100,001–6,880,923 not yet covered |','the range 1,000,000–6,880,923 not yet covered |'),
 ('## Conjecture 12: checked in every base up to 100,000 (`DAN12/C12/`)','## Conjecture 12: checked in every base up to 1,000,000 (`DAN12/C12/`, `PUSH24/XII6/`)'),
 ('the bases with b − 1 prime between 100,001 and 6,880,923 are not yet covered).**','the bases with b − 1 prime between 1,000,000 and 6,880,923 are not yet covered).**'),
 ('and for b ≤ 100,000 (computation), but the bases with b − 1 prime between 100,001 and 6,880,923 are not yet covered',
  'and for b ≤ 1,000,000 (computation), but the bases with b − 1 prime between 1,000,000 and 6,880,923 are not yet covered'),
 ('(1) prime m: only the finite range 100,001 < m < 6,880,923 remains, by computation (the validated program above reaches it; about 2,100 core-hours to 8·10⁶ measured);',
  '(1) prime m: only the finite range 1,000,000 < m < 6,880,923 remains, by computation (the validated program above reaches it; about 2,100 core-hours to 8·10⁶ measured);'),
 ('in every base it is needed together with Theorem C and the closing of every class that Theorem C names.\n',
  'in every base it is needed together with Theorem C and the closing of every class that Theorem C names.\n\n'+wrap(RUN)+'\n'),
 ('C12.0–C12.8,','C12.0–C12.9,'),
],flex=True)
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.9 Conjecture 12 verified in every base ≤ 1,000,000: the second program run over 100,001–1,000,000 (2026-12-13 14:45 – 2026-12-14 05:07 UTC; a second machine; `PUSH24/XII6/run1e6/`, `PUSH24/XII6/RUN-1E6.md`)

- **Run** (measured: exact computation): `bridge.c` (XII6, validated in C12.7), every base b ∈ [100,001, 1,000,001)
  with b mod 5 ≠ 1 (720,000 bases; b ≡ 1 mod 5 has no nice number at all), 360 cost-balanced pieces on six processes,
  about 14 hours (`pieces.txt`, `piece.sh`, `driver.sh`); all 360 pieces rc = 0.
- **Verification** (`merge_check.py 100001 1000001`, `run1e6/MERGE.txt`, exit 0): every piece ends with its `DONE`
  line, one `S` line per base, every FNV-1a checksum recomputes. **Bases 720,000; pass-2 bases 32,380; end-passing
  pairs 24,235; words through the congruence 578 (`words.txt`, all "not"); NICE words: 0; VERIFIED.**
- **Classes of the end-passing pairs** (`pairs_classes.txt`, CLS4 convention; q = 2 classes printed with large τ):
  23,979 pairs with both digits g = 4, τ ∈ {±8, ±16, ±24} (largest cells (−8, −8) 6,900, (8, −8) 3,778, (−8, 8)
  3,629; no τ = ±32); 148 with both digits g = 3, τ = ±9; 108 with both digits g = 9, 2x³ ≡ ±27 (q = 2, singletons and
  pairs in the table). Nothing else.
- **Not published:** the 360 raw per-base files `b_*.out` (91 MB) and `progress.txt`; `RUN-1E6.md` has the commands
  that regenerate them. `pairs.txt` (0.8 MB) is published.
- **Verdict.** Conjecture 12 holds in every base ≤ 1,000,000: to 100,000 by two independent programs (C12.1, C12.7),
  from 100,001 to 1,000,000 by the second program only, run once. For prime b − 1 the uncovered range is now
  1,000,000 < b − 1 < 6,880,923 (Theorem P above it).

""")])
R='PUBLIC/README.md'
edit(R,[
("**verified in every base ≤ 100,000**, by two independent programs (previously known to 256, and 512).",
 "**verified in every base ≤ 1,000,000** (to 100,000 by two independent programs, from 100,001 to 1,000,000 by the second; previously known to 256, and 512)."),
("the bases with b − 1 prime between 100,001 and 6,880,923 are not yet covered, so the conjecture",
 "the bases with b − 1 prime between 1,000,000 and 6,880,923 are not yet covered, so the conjecture"),
("[`PUSH24/XII6/NOTES.md`](PUSH24/XII6/NOTES.md),","[`PUSH24/XII6/NOTES.md`](PUSH24/XII6/NOTES.md), [`PUSH24/XII6/RUN-1E6.md`](PUSH24/XII6/RUN-1E6.md),"),
("(1) Prime m: only the finite range 100,001 < m < 6,880,923 remains, by","(1) Prime m: only the finite range 1,000,000 < m < 6,880,923 remains, by"),
],flex=True)
edit('DAN12/README.md',[
("for b − 1 = g·M the sharp end law is measured only.",
 "for b − 1 = g·M the sharp end law is measured only. C12.9 (measured: exact computation): **verified in every base ≤ 1,000,000** (100,001–1,000,000 by the second program only: 720,000 bases, 24,235 end-passing pairs in the classes g = 4 τ ∈ {±8, ±16, ±24}, g = 3 τ = ±9, g = 9 2x³ ≡ ±27; 578 words through the congruence, none nice); prime b − 1 uncovered only in (10⁶, 6,880,923)."),
("the primes 100,001 < b − 1 < 6,880,923 not yet covered;","the primes 100,001 < b − 1 < 6,880,923 not yet covered (since C12.9: 10⁶ < b − 1 < 6,880,923);"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.9 recorded**: #12 verified in every base ≤ 1,000,000 (second program, 720,000 bases, 578 words, none nice); prime b − 1 open only in (10⁶, 6,880,923).\n"),
])
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.9 recorded** (verified bound 1,000,000 in EXPERIMENTS, `DAN12/FOR-DAN.md`, `PUBLIC/README.md`, `DAN12/README.md`; `publish.py` publishes the run's summary files, not the raw `b_*.out`). Nothing pushed.\n\n")])
edit('PUBLIC/publish.py',[
('"C12.6", "C12.7", "C12.8",','"C12.6", "C12.7", "C12.8", "C12.9",'),
("""                    # the run 100,001-1,000,000 in progress: not published until it is recorded
                    "PUSH24/XII6/run1e6", "PUSH24/XII6/RUN-1E6.md", "PUSH24/XII6/pieces.txt",
                    "PUSH24/XII6/piece.sh", "PUSH24/XII6/driver.sh", "PUSH24/XII6/pairs_classes.py")""",
"""                    # the run 100,001-1,000,000 (C12.9): only its summary files are published, not the
                    # 360 raw per-base outputs (91 MB; RUN-1E6.md regenerates them) nor the progress log
                    "PUSH24/XII6/run1e6/b_", "PUSH24/XII6/run1e6/progress.txt")"""),
])
