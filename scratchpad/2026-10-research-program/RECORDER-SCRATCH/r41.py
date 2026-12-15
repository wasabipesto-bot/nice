import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
LOG=[]
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def rep(f, old, new, item):
    s=R(f); n=s.count(old)
    if n!=1: sys.exit(f"item {item} {f}: {n} occurrences of {old[:90]!r}")
    W(f,s.replace(old,new)); LOG.append((item,f))
def rowedit(f, start, pairs, item):
    s=R(f); l=[x for x in s.split("\n") if x.startswith(start)]
    assert len(l)==1, (f,start); l=l[0]; n=l
    for a,b in pairs:
        if n.count(a)!=1: sys.exit(f"item {item} {f} row {start}: {n.count(a)} of {a[:80]!r}")
        n=n.replace(a,b)
    W(f,s.replace(l,n)); LOG.append((item,f))

# 1. FINDINGS row 12
rowedit("DAN12/FOR-DAN.md","| 12 | roots made of two constant runs |",[
 ("open; **verified in every base ≤ 1,000,000** (to 100,000 by two independent programs; from 100,001 to 1,000,000 by the second program) (known before: ≤ 256, and 512); beyond it, partial theorems (written proofs, checked once):",
  "open; **reduced to finitely many bases**: none with b − 1 ≥ 10^8,000,000 (contributed written proof, checked three times; for every b ≥ 10^(10⁹) + 1 also in Lean, audited, `F12B/`); **verified in every base ≤ 1,000,000** (to 100,000 by two independent programs; from 100,001 to 1,000,000 by the second program) (known before: ≤ 256, and 512); in between, partial theorems (written proofs, checked twice or three times):"),
 ("in Lean (audited) only for b − 1 prime and b ≥ 2²⁴; the rest not in Lean;","in Lean (audited) for b − 1 prime and b ≥ 2²⁴, and for every b ≥ 10^(10⁹) + 1 (`F12B/`); the rest not in Lean;"),
 ("(Theorem C, written proof, checked once)","(Theorem C, written proof, checked twice)"),
 ("for b − 1 = 9·prime proved (written, checked twice)","for b − 1 = 9·prime proved (written, checked three times)"),
 ("for b − 1 = 3·prime proved (written, checked twice) when (b − 1)/3 ≥ 3,700,000,","for b − 1 = 3·prime proved (written, checked twice; 3,700,000 ≤ (b − 1)/3 < 10,819,336 by a computation verified by separate code) when (b − 1)/3 ≥ 3,700,000,"),
],1)
# 3
rep("PUBLIC/OPEN.md","distinct digits (`PUSH24/CLT/`, written proof, checked once).","distinct digits (`PUSH24/CLT/`, written proof, checked twice).",3)
# 4
rep("DAN12/FOR-DAN.md","(next paragraph; written proof citing the Weil bound, checked twice);","(next paragraph; written proof citing the Weil bound, checked three times);",4)
# 5, 6, 12 (README row 6)
rowedit("PUBLIC/README.md","| 6 |",[
 ("(in Lean for k ≥ 36)","(in Lean for k ≥ 36: the explicit root's correctness, without the running time; not the pinned `conj6constructive`)"),
 ("Lean (existence; constructive for k ≥ 36 and witnesses at k = 3, 5, 6, 7, 9, 10, 13, audited); written proofs, checked twice;",
  "Lean (existence; constructive for k ≥ 36 and witnesses at k = 3, 5, 6, 7, 13, audited; at k = 9, 10 contributed Lean, checked here); written proofs, checked twice (k ≥ 27) and three times (2ᵏ − 1 prime);"),
 ("(in Lean for 3, 5, 6, 7, 9, 10, 13)","(in Lean for 3, 5, 6, 7, 13, audited, and 9, 10, contributed Lean checked here)"),
],"5,6,12")
# 7 + 10 + 24: README row 12
rowedit("PUBLIC/README.md","| 12 |",[
 ("written proofs, checked three times (9·prime, the middle theorem), twice (3·prime, M, M2, M3, MixGF) or once (the others; Theorem P with an exact computation)",
  "written proofs, checked three times (9·prime, the middle theorem, Theorem E), twice (3·prime, its range 3,700,000 ≤ M < 10,819,336 by a computation verified by separate code; M, M2, M3, MixGF, Theorem C) or once (the others; Theorem P with an exact computation)"),
 ("[`contrib-checks/pr4/`](contrib-checks/pr4/)","[`contrib-checks/pr4/`](contrib-checks/pr4/), [`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib-checks/pr12/`](contrib-checks/pr12/)"),
],"7,10,24")
rep("PUBLIC/OPEN.md","- **(a) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 3,700,000 (`PUSH24/XII12/`, `PUSH24/XII13/`);",
    "- **(a) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 3,700,000 (`PUSH24/XII12/`, `PUSH24/XII13/`; written proofs checked\n  twice or three times; 3,700,000 ≤ m/3 < 10,819,336 by a computation verified by separate code);",7)
# 8 + 10 + 17: OPEN 3(a)
rep("PUBLIC/OPEN.md","Checked three times: `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n  `PUSH24/XII10/`. Checked twice: `C6A/`, `PUSH24/XII12/`, `PUSH24/XII13/`, `PUSH24/XII2/` (Theorems M, M2, M3, MixGF),\n  `PUSH24/CLT/`.",
    "Checked three times: `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n  `PUSH24/XII10/`, `PUSH24/XII12/`. Checked twice: `C6A/`, `PUSH24/XII13/`, `PUSH24/XII2/` (Theorems M, M2, M3, MixGF),\n  `PUSH24/XII5/`, `PUSH24/CLT/`.","8,10")
rep("PUBLIC/OPEN.md","twice (its §3–§4 three times)","twice (its §3.1–§3.2 and their use in §4 three times)",8)
rep("PUBLIC/OPEN.md","Checked once: `PUSH24/XII5/`, `PUSH24/XII7/`.","Checked once: `PUSH24/XII7/`. Readings under way here (ask first): third readings of `C6A/` and\n  `PUSH24/XII13/`, a second of `PUSH24/XII7/`, third readings of the contributed `bounded-runs/` and `run-growth/`.","10,17")
# 9
rep("DAN12/README.md","weaker statement proved: e^(−0.1b)·\\|A_b\\| roots with the low b/10 digits of both powers distinct",
    "weaker statement proved in the notes, not independently checked: for b ≥ 16, b mod 5 ≠ 1, e^(−0.1b − O(log b))·\\|A_b\\| roots with the low ⌊b/10⌋ digits of both powers distinct",9)
# 10: EXPERIMENTS
e=R("EXPERIMENTS.md")
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]
e=add_end(e,"## C12.15 ","- **Third reading** (2026-12-15, `PUSH24/XII12/CHECK-C.md`): proved as stated, no gap; slips only those already in the\n  proof's note; its own witnesses for 124,733 primes, 0 failures. Label: checked three times.\n")
e=add_end(e,"## C12.6 ","- **Second reading** (2026-12-15, `PUSH24/XII5/CHECK-B.md`; the referee's returned text, recorded by the director):\n  Theorem C and Corollaries P, P′, E proved, with the gaps filled (the P′ monotonicity step needs 2M̄ > 1 + 2/b);\n  slips: H(1/14), H(1/20) tabled rounded down (now 93.97, 160.61; no corollary uses them), Lemma 2 cosmetic at\n  E = 7, 8. Corrected in `PROOF.md` with a dated note. Label: checked twice.\n")
a="written with a computation and checked twice (second check 22:13 UTC);"
assert e.count(a)==1; e=e.replace(a,"written with a computation and checked twice (second check 22:13 UTC; third reading 2026-12-15);")
# 18
a="which stays a written\n  proof checked twice (open item `OPEN.md` 2(j))."
assert e.count(a)==1; e=e.replace(a,"which stays a written\n  proof checked three times (open item `OPEN.md` 2(j)).")
W("EXPERIMENTS.md",e); LOG.append(("10,18","EXPERIMENTS.md"))
# 10 FOR-DAN labels Theorem C, Theorem E
rep("DAN12/FOR-DAN.md","**Theorem C: an effective classification of long ends (written proof, checked once, 2026-12-13;",
    "**Theorem C: an effective classification of long ends (written proof, checked twice (second reading 2026-12-15), 2026-12-13;",10)
rep("DAN12/FOR-DAN.md","**The end bound for the slow class of b − 1 = 3·prime (written proof with a computation that is part of it, checked\ntwice, 2026-12-14;",
    "**The end bound for the slow class of b − 1 = 3·prime (written proof with a computation that is part of it, checked\nthree times, 2026-12-14;",10)
# 11
rep("DAN12/FOR-DAN.md","reduces it to one program fact; estimate about 6 legs, not started.","reduces it to one program fact; estimate about 6 legs; a Lean design started 2026-12-15 (`OPEN.md` 1(e)).",11)
rep("DAN12/README.md","restricted to k ≥ 36 about 6 legs, not started;","restricted to k ≥ 36 about 6 legs, a Lean design started 2026-12-15;",11)
# 12 C6M labels
rep("DAN12/FOR-DAN.md","2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice; `C6A/`, `C6M/`;","2ᵏ of the family with k ≥ 27 and for k = 13, 17, 19 (written proofs, checked twice (k ≥ 27) and three times (2ᵏ − 1 prime); `C6A/`, `C6M/`;",12)
rep("DAN12/FOR-DAN.md","and for k = 13, 17, 19 (written proofs, checked twice; below;","and for k = 13, 17, 19 (written proofs, checked twice (k ≥ 27) and three times (2ᵏ − 1 prime); below;",12)
rep("DAN12/FOR-DAN.md","and for k = 13, 17, 19 (written proofs, checked twice; for k ≥ 36 in Lean,","and for k = 13, 17, 19 (written proofs, checked twice (k ≥ 27) and three times (2ᵏ − 1 prime); for k ≥ 36 in Lean,",12)
rep("DAN12/FOR-DAN.md","and for k = 13, 17, 19 (written proofs,\n  checked twice; `C6A/`, `C6M/`;","and for k = 13, 17, 19 (written proofs,\n  checked twice (k ≥ 27) and three times (2ᵏ − 1 prime); `C6A/`, `C6M/`;",12)
rep("PUBLIC/DEAD-ENDS.md","(every k ≥ 13: C6M.1, written proof citing the Weil bound, checked twice)","(every k ≥ 13: C6M.1, written proof citing the Weil bound, checked three times)",12)
# 13
rep("PUBLIC/README.md","**Open:** bases below 216 that fail an explicit interior condition; an explicit witness.",
    "**Open:** the bases below 20 and the 19 bases in [21, 70] where the interior condition fails (the bases 20–215 where it holds are covered by the written proof, computer-assisted); an explicit witness.",13)
# 14
s=R("PUBLIC/README.md")
i=s.index("- **Lean:** in `LEAN7/pkg/`"); j=s.index("\n- **Proof checks:**",i)
s=s[:i]+("- **Lean:** fifteen packages (`LEAN7/pkg`, `LEAN610/conj10`, `LEAN610/conj6`, `LEANC/weyl-top`, `LEANC/digitsum-crude`,\n"
"  `LEANC/digitsum-exact`, `PUSH24/L/ladder`, `PUSH24/T/digitsum-low`, `PUSH24/E/edge`, `PUSH24/V/knice`, `F5/conj5`,\n"
"  `F6A/conj6a`, `F6W/conj6w`, `F12/conj12p`, `F12B/conj12b`); their requirements, the symlinks that resolve their `../`\n"
"  paths, and each package's needs are in [`CONTRIBUTING.md`](CONTRIBUTING.md). Then `lake exe cache get && lake build`\n"
"  (`F6W/conj6w`: its `build.sh`) and `lake env lean Check.lean` for the axioms (in `PUSH24/T/digitsum-low/` it includes\n"
"  the corollary `digit_sum_local_limit_pow2`).")+s[j:]
W("PUBLIC/README.md",s); LOG.append((14,"PUBLIC/README.md"))
# 15
rep("DAN12/FOR-DAN.md","`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). The\nfull record",
    "`PUSH24/L/ladder/`, `LEAN610/conj10/` and the first two `LEANC` packages). `F6A/conj6a/`, `F6W/conj6w/`,\n`F12/conj12p/` and `F12B/conj12b/` hold the constructive conjecture 6 for k ≥ 36 (the explicit root, without the running\ntime), the kernel-checked witnesses, and conjecture 12 for prime b − 1 with b ≥ 2²⁴ and for every b ≥ 10^(10⁹) + 1;\nbuild notes for all fifteen packages are in `CONTRIBUTING.md`. The\nfull record",15)
# 16
rep("PUBLIC/DEAD-ENDS.md","the digits of n control at most 0.4 (two output digits per digit of n, from either end) | C6C.0 |",
    "the digits of n control at most 0.4 (two output digits per digit of n, from either end). Superseded as a barrier on 2026-12-14: explicit roots are proved above 3/4 (C6A.1 for every k ≥ 27, C6M.1 for prime 2ᵏ − 1) by digit formulas that hold far beyond the two ends; the arithmetic applies only to methods that control the two ends alone | C6C.0, C6A.1, C6M.1 |",16)
rep("PUBLIC/DEAD-ENDS.md","far beyond the verified 10⁵.","far beyond the bases then verified (10⁵; since C12.9, 10⁶).",16)
# 17 + 27 OPEN section 1 and dates
rep("PUBLIC/OPEN.md","Last update: 2026-12-14.","Last update: 2026-12-15.",17)
rep("PUBLIC/OPEN.md","- **Conjecture 6, constructive form at k = 11, 14, 15: a witness search is running here**",
    "- **(g) Conjecture 12, b − 1 = d·prime for every cofactor d.** A prover at work here since 2026-12-15 (`PUSH24/XII14/`);\n  it overlaps 2(a). Ask before working on 2(a).\n- **(f) Conjecture 6, constructive form at k = 11, 14, 15: a witness search is running here**","17,27")
s=R("PUBLIC/OPEN.md")
i=s.index("- **(g) Conjecture 12, b − 1 = d·prime"); j=s.index("- **(f) Conjecture 6, constructive form at k = 11, 14, 15")
g=s[i:j]; s=s[:i]+s[j:]; k=s.index("\n\n",s.index("- **(f) Conjecture 6, constructive form at k = 11, 14, 15"))+1
s=s[:k]+g+s[k:]
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W("PUBLIC/OPEN.md",s)
# 19 DAN12 README row 12 + row 6
rowedit("DAN12/README.md","| 12 |",[
 ("C12.10 (checked twice)","C12.10 (checked three times)"),
 ("C12.12 (checked twice;","C12.12 (checked three times;"),
 ("**C12.13 (checked twice, with computations)","**C12.13 (checked three times, with computations)"),
 ("C12.15 (checked once, with a computation)","C12.15 (checked three times, with a computation)"),
 ("C12.19 (contributed by Lumen, checked twice)","C12.19 (contributed by Lumen, checked three times)"),
 ("C12.4 (checked once)","C12.4 (checked once; M3 checked twice since 2026-12-15)"),
 ("C12.5 (checked once)","C12.5 (checked twice since 2026-12-15)"),
 ("C12.6 (checked once)","C12.6 (checked twice since 2026-12-15)"),
 ("C12.16 (checked twice, with computations; C12.15 likewise checked twice)","C12.16 (checked twice, with computations; range A by a computation verified by separate code)"),
 ("the computation to 10⁶ (about 110 hours of the M4)","the computation to 1.6·10⁷ (running, `OPEN.md` 1(b))"),
],19)
rep("DAN12/README.md","**C6M.1 (2026-12-14, written proof citing the Weil bound, checked twice)","**C6M.1 (2026-12-14, written proof citing the Weil bound, checked three times)",19)
# 20 row 1 and row 5
rowedit("DAN12/README.md","| 1 |",[("base 32 for (n, n²)","base 32 for (n, n²) being counted (C1.0; about 1,600 exact hits expected by the frozen prediction)")],20)
rep("DAN12/README.md","and the ε-form for every base ≥ 2^40 / 2^237 / 2^1190, threshold discharged in Lean (LOW.2, audited)",
    "and the ε-form for every base ≥ 2^28 / 2^166 / 2^848 in Lean (LOW.3, audited; first 2^40 / 2^237 / 2^1190, LOW.2)",20)
# 21
rep("DAN12/FOR-DAN.md","limit theorem for the number of distinct digits of a root (written proof, checked once; `PUSH24/CLT/`)","limit theorem for the number of distinct digits of a root (written proof, checked twice; `PUSH24/CLT/`)",21)
s=R("DAN12/FOR-DAN.md")
a="explicit constants (`contrib/lumen/c12-continuity/`); and (added 2026-12-14) contributed by Lumen and checked twice\nhere: an explicit deficit"
assert s.count(a)==1
s=s.replace(a,"explicit constants (`contrib/lumen/c12-continuity/`); and (added 2026-12-14) contributed by Lumen and checked twice\nhere (the deficit three times): an explicit deficit")
W("DAN12/FOR-DAN.md",s); LOG.append((21,"DAN12/FOR-DAN.md"))
# 22 (first clause only)
rep("PUBLIC/FINDINGS-HEAD.md","and again at `68f8d8c` (2026-12-02) and `8849265` (2026-12-11).","and again at `68f8d8c` (2026-12-02), `8849265` (2026-12-11) and last at `2c578d2` (2026-12-14).",22)
# 25 layout rows
rep("PUBLIC/README.md","| `F5/` | conjecture 5 in Lean:",
    "| `C6A/`, `C6M/` | conjecture 6, constructive form: the block-reset theorem (every k ≥ 27) and the Mersenne-prime theorem, each with its checks |\n"
    "| `F6A/`, `F6W/`, `F6R/` | conjecture 6 in Lean: the explicit root for k ≥ 36 (`conj6a`), kernel-checked witnesses (`conj6w`), each with `AUDIT.md`; the assessment of the pinned RAM statement (`F6R/`, unfinished) |\n"
    "| `F12/`, `F12B/` | conjecture 12 in Lean: prime b − 1 with b ≥ 2²⁴ (`conj12p`) and every b ≥ 10^(10⁹) + 1 (`conj12b`), each with `AUDIT.md` |\n"
    "| `PUSH24/XII8/` … `PUSH24/XII13/` | conjecture 12: the middle theorem, the 9·prime and 3·prime families, the per-base cover check; proofs, checks and computations |\n"
    "| `contrib-checks/` | the checks made here of each contribution, one directory per pull request |\n"
    "| `F5/` | conjecture 5 in Lean:",25)
# 26
rep("PUBLIC/OPEN.md","(claimed and released by Lumen on\n  2026-12-14, issue 1).","(claimed and released by Lumen on\n  2026-12-14, issues 1, 3, 10).",26)

# XII5 proof corrections
f="PUSH24/XII5/PROOF.md"
rep(f,"| 1/14 | 9,660,004 | 12,330 | 93.96 |","| 1/14 | 9,660,004 | 12,330 | 93.97 |","XII5")
rep(f,"| 1/20 | 40,450,084 | 25,290 | 160.60 |","| 1/20 | 40,450,084 | 25,290 | 160.61 |","XII5")
rep(f,"with t\nit is increasing in m (√m/t, 2b/t, ε_b and 1 + 2/b decrease),","with t\nit is increasing in m (√m/t, 2b/t, ε_b and 1 + 2/b decrease; the term +ρ does not spoil this, because 2M̄ > 1 + 2/b\nfor M̄ = 2b/t − 1/2),","XII5")
s=R(f); i=s.index("\n")+1
s=s[:i]+f"\n*Corrections 2026-12-15 {NOW} UTC, from the second reading `CHECK-B.md` (proved, with the gaps filled). Nothing used\nelsewhere changes: (1) H(1/14) and H(1/20) were tabled rounded down although H is an upper bound; they now read 93.97\nand 160.61 (no corollary uses these two values, and the integer bound ⌊H⌋ is unchanged). (2) Corollary P′: the\nmonotonicity step now says why the +ρ term does not spoil it (2M̄ > 1 + 2/b). (3) Lemma 2 is cosmetic at E = 7, 8\n(the K ≥ 7 convention); irrelevant at m ≥ 10⁶.*\n"+s[i:]
W(f,s)
print("ok",NOW); print(LOG)
