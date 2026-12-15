import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def sub(s,a,b,cnt=1,tag=""):
    n=s.count(a)
    if n!=cnt: sys.exit(f"{tag}: {n} occurrences of {a[:90]!r}")
    return s.replace(a,b)
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]

# ---------- proof edits ----------
f="PUSH24/XII14/PROOF.md"; s=R(f)
s=sub(s,"With the earlier lines (d = 1: XII-7; d = 3:\nXII-12/13; d = 9: XII-9/10) and Proposition V, the cofactors for which \"conjecture 12 for b = dP + 1, P ≥ P₀(d)\" is\n**not** proved are exactly **d = 4, 7, 8**.",
      "With the earlier lines (d = 1: XII-7; d = 3:\nXII-12/13; d = 9: XII-9/10) and Proposition V, the cofactors for which \"conjecture 12 for b = dP + 1, P ≥ P₀(d)\" is\n**not** proved are exactly **d = 4, 7, 8**; d = 1 and d = 3 are proved from their own thresholds (§6), and their finite\nranges (d = 1: 10⁶ < P < 6,880,923; d = 3: 333,334 ≤ P < 3,700,000) still wait on the exact runs in progress.",tag=f)
i=s.index("\n")+1
s=s[:i]+f"\n*Correction 2026-12-15 {NOW} UTC, from the second reading `CHECK-B.md`: §0's summary said the only cofactors d ≤ 10 not\nproved are 4, 7, 8; it now says, as §6 does, that d = 1 and d = 3 are proved from their own thresholds and still have\nopen finite ranges (d = 1: 10⁶ < P < 6,880,923; d = 3: 333,334 ≤ P < 3,700,000) pending the exact runs. Two independent\nreadings (`CHECK-A.md`, `CHECK-B.md`) found the theorems proved as stated; the line \"No independent check yet\" below is\nsuperseded.*\n"+s[i:]
W(f,s)

f="PUSH24/XII13/PROOF.md"; s=R(f)
s=sub(s,"*The words.* Let n = [a]^u [c]^v be nice: u + v = L, u ≤ K(a), v ≤ J(c) ([C12]). c ≠ 0 (J(0) = 0 < v).",
      "*The words.* Let n = [a]^u [c]^v be nice: u + v = L, u ≤ K(a), v ≤ J(c) ([C12]). a ≠ 0 (n has exactly L digits in the\nsetting of [C12]). c ≠ 0 (J(0) = 0 < v).",tag=f)
s=sub(s,"## 11. The finite range (designed, implemented, validated, costed; not run)","## 11. The finite range (designed, implemented, validated, costed; not run when written: see the notes at the top)",tag=f)
s=sub(s,"| the finite range M < 44,184,955 | **open**: designed and costed, not run |","| the finite range M < 44,184,955 | **open** when written; since run for 3,700,000 ≤ M < 44,184,955 (bridge run and range A: the notes at the top); 333,334 ≤ M < 3,700,000 still open |",tag=f)
s=sub(s,"costed but **not run**: 1,956,491 primes","costed but **not run** when this was written (run since: the notes at the top): 1,956,491 primes",tag=f)
s=sub(s,"(iii) Nothing is in Lean. No independent check of this file has been made.","(iii) Nothing is in Lean. No independent check of this file had been made when it was written (three since: the notes at the top).",tag=f)
k=s.index("**What is reached.**")
s=s[:k]+f"*Third reading 2026-12-15 (`CHECK-C.md`; note added {NOW} UTC): proved as stated. Filled here: §10 now says a ≠ 0 (the\nsetting of [C12]). The sentences of §0, §11 and §12 that say the finite range was not run, or that no independent check\nexists, are marked as superseded by the notes above. The Hann constants behind Theorem B's thresholds (margin about\n3·10⁻⁷ at M_B, so M_B depends on their sixth digit) were recomputed only by the second referee (`CHECK-B.md`, experiment 2,\n`checkB/mycert.py`, from the definitions of h, h₂), who reproduced every Theorem B threshold to the integer; the first and\nthird readings did not recompute them.*\n\n"+s[k:]
W(f,s)

# ---------- EXPERIMENTS ----------
E=f"""## C12.23 Conjecture 12 for b − 1 = d·P with every cofactor d ≥ 11 and P a prime ≥ P₀(d): Theorem U, written and checked twice; d = 2, 5, 6, 10 settled outright (Proposition V); d = 4, 7, 8 open (2026-12-15 02:50–04:20 UTC; ivory and eventeo; `PUSH24/XII14/`)

- **Theorem U** (the referees' recordable statement): let d ≥ 11 be an integer and P a prime with
  P ≥ P₀(d) = 6216·d·min(d, 168,723)^(7/4), m = dP, b = m + 1. Then every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < m/10,
  so base b has no nice two-run number. **Corollary U′:** conjecture 12 holds in every base whose b − 1 has a prime factor
  P ≥ 10.3·(b − 1)^(11/15) with cofactor (b − 1)/P ≥ 11. The smallest base in range is m = 11·P with P the first prime
  ≥ P₀(11) ≈ 4.543·10⁶, m ≈ 4.9973·10⁷.
- **Proposition V:** if 5 | m or m ≡ 2 (mod 4), base m + 1 has no nice number at all (digit count modulo 5; parity); so
  the cofactors d = 2, 5, 6, 10 are settled for every odd prime P.
- **Open:** d = 4, 7, 8 (the wall sits at m/d > m/10); the reductions proved for them (Corollaries 4, 7, 8) and the open
  statements (O4), (O7), (O8) are in `PROOF.md` §6. For d = 1 and d = 3 the earlier lines hold from their own thresholds
  and their finite ranges wait on the exact runs in progress. Small P below P₀(d) is open for every d.
- **New ingredients:** Lemma W (a reflection wall: the vertices of a slow digit's parabola recur with period P, so every
  end is ≤ P + O(qd)) and Proposition E (end bound for every cofactor d ≥ 4). Cited: [C12], and Theorem C of
  `PUSH24/XII5` at α = 1/10 (checked twice), with the new step e₀·r | d.
- **Referee A** (`CHECK-A.md`, reading from the proof; the referee's returned text, recorded by the director) and
  **referee B** (`CHECK-B.md`, reading from the foundations; the same): PROVED AS STATED, no gap; neither saw the other's
  work. Both re-derived Lemma W and the constant chase to P₀; both tested exact ends on real bases inside the range
  (the classes of Theorem C, the multiples of P and samples, not all digits; B: m = 49,972,901, 69,253,572, 203,686,064,
  largest ends 0.0495m, 0.0625m, 0.0625m); B tested Lemma W on 21 bases and 144 constructed wall points with 0 failures
  (control runs with the hypothesis broken do fail). One slip (B): §0's summary omitted the open finite ranges of d = 1,
  3; corrected in `PROOF.md` with a dated note. Scripts in `checkA/`, `checkB/`.
- **Trust:** a written proof made here, read twice independently (two referees, one from the proof, one from the
  foundations, neither saw the other's work), no error; not formalised; no human has read it; conditional on [C12] and
  on Theorem C of XII-5, **whose case r > 1 has never been tested numerically by anyone** (it is vacuous in all data).

"""
f="EXPERIMENTS.md"; e=R(f)
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
e=sub(e,hdr,hdr+E,tag="hdr")
e=add_end(e,"## C12.16 ","- **Third reading** (2026-12-15, `PUSH24/XII13/CHECK-C.md`): proved as stated; one trivial gap (§10 did not state a ≠ 0,\n  which the setting of [C12] gives) and stale sentences on the finite range, both fixed in `PROOF.md` with a dated note.\n  The Hann constants behind Theorem B's thresholds (margin about 3·10⁻⁷ at M_B) were recomputed only by the second\n  referee (`CHECK-B.md`, from the definitions of h, h₂; every threshold reproduced to the integer); the first and third\n  did not. Label: checked three times.\n")
e=add_end(e,"## C12.8 ","- **Second reading** (2026-12-15, `PUSH24/XII7/CHECK-B.md`; the referee's returned text, recorded by the director):\n  Theorem 1, Corollary P1 and Theorem P proved as stated; no gap, no slip. Label: checked twice.\n")
W(f,e)

# ---------- FOR-DAN ----------
f="DAN12/FOR-DAN.md"; s=R(f)
s=sub(s,"(written proof, checked once, with an exact computation; `PUSH24/XII7/`; and, added 2026-12-14,","(written proof, checked twice, with an exact computation; `PUSH24/XII7/`; and, added 2026-12-14,",tag="fd1")
s=sub(s,"**Theorem P: conjecture 12 when b − 1 is a prime ≥ 6,880,923 (written proof, checked once, with an exact computation","**Theorem P: conjecture 12 when b − 1 is a prime ≥ 6,880,923 (written proof, checked twice (second reading 2026-12-15), with an exact computation",tag="fd2")
s=sub(s,"6,880,923 (written proof, checked once, with a computation) and for b ≤ 1,000,000","6,880,923 (written proof, checked twice, with a computation) and for b ≤ 1,000,000",tag="fd3")
s=sub(s,"6,880,923 ≤ m ≤ 2²⁴ − 2, written proof checked once, with an exact computation;","6,880,923 ≤ m ≤ 2²⁴ − 2, written proof checked twice, with an exact computation;",tag="fd4")
s=sub(s,"(Theorem P, written proof, checked once, with an exact computation)","(Theorem P, written proof, checked twice, with an exact computation)",tag="fd5")
s=sub(s,"and 6,880,923 ≤ m ≤ 2²⁴ − 2 is a written proof checked once, with an exact computation;","and 6,880,923 ≤ m ≤ 2²⁴ − 2 is a written proof checked twice, with an exact computation;",tag="fd6")
s=sub(s,"**The bases b = 3M + 1, M prime ≥ 3,700,000: conjecture 12 holds (written proofs, each checked twice, with","**The bases b = 3M + 1, M prime ≥ 3,700,000: conjecture 12 holds (written proofs, each checked three times (Theorems R, D,\nC; Theorem E three times as well), with",tag="fd7")
# Theorem U paragraph before "**What remains of conjecture 12**"
a="**What remains of conjecture 12**"
TU=("**Every cofactor d ≥ 11 when b − 1 = d·P with a large prime P: Theorem U (written proof, checked twice, 2026-12-15;\n"
"`PUSH24/XII14/`; not in Lean).** In the wording of the two readings: let d ≥ 11 and P a prime with\n"
"P ≥ P₀(d) = 6216·d·min(d, 168,723)^(7/4), m = dP; then every digit has J, K < m/10, so base dP + 1 has no nice two-run\n"
"number. Corollary U′: this covers every base whose b − 1 has a prime factor P ≥ 10.3·(b − 1)^(11/15) with cofactor at\n"
"least 11. Proposition V: d = 2, 5, 6, 10 have no nice number at all (parity; the digit count modulo 5). The new\n"
"ingredient is a reflection wall (Lemma W): a slow digit repeats a cube digit by reflection about a vertex of its\n"
"parabola, and the vertices recur with period P, so no end is longer than P + O(qd) = m/d + O(d²); this beats m/10\n"
"exactly when d ≥ 11. It rests on [C12] and on Theorem C of `PUSH24/XII5` at α = 1/10 (checked twice), whose case r > 1\n"
"has never been tested numerically by anyone. Open: d = 4, 7, 8 (reductions and the open statements (O4), (O7), (O8) in\n"
"the proof's §6), and small P below P₀(d) for every d. The smallest base in range is about 5.0·10⁷; the finite range\n"
"below the analytic threshold is still open in general, and this theorem covers within it exactly the bases its\n"
"statement names. Two referees (one from the proof, one from the foundations, neither seeing the other's work) found\n"
"it proved as stated, with exact ends tested on real bases inside the range (classes and samples, not all digits).\n"
"No human has read it.\n\n")
s=sub(s,a,TU+a,tag="fd8")
s=sub(s,"(3) composite m without a large prime factor: nothing","(3) m = d·P with d ≥ 11 and P ≥ P₀(d) is closed by Theorem U above (d = 4, 7, 8 and small P open); composite m without a large prime factor: nothing",tag="fd9")
l=[x for x in s.split("\n") if x.startswith("| 12 | roots made of two constant runs |")][0]; n=l
n=sub(n,"(Theorem P, written proof, checked once, with an exact computation)","(Theorem P, written proof, checked twice, with an exact computation)",0,"row12") if "(Theorem P, written proof, checked once, with an exact computation)" not in n else n.replace("(Theorem P, written proof, checked once, with an exact computation)","(Theorem P, written proof, checked twice, with an exact computation)")
n=sub(n,"when (b − 1)/3 ≥ 3,700,000, with 333,334 ≤ (b − 1)/3 < 3,700,000 not run","when (b − 1)/3 ≥ 3,700,000, with 333,334 ≤ (b − 1)/3 < 3,700,000 not run; for b − 1 = d·P with d ≥ 11 and P ≥ 6216·d·min(d, 168,723)^(7/4) proved (Theorem U, written, checked twice); d = 4, 7, 8 open",tag="row12b")
s=s.replace(l,n)
s=s.replace("C5.5, C5.6,","C5.5, C5.6, C12.23,",1)
W(f,s)

# ---------- DAN12 README ----------
f="DAN12/README.md"; s=R(f)
s=sub(s,"C12.8 (checked once, with an exact computation)","C12.8 (checked twice, with an exact computation)",tag="d1")
s=sub(s,"C12.16 (checked twice, with computations; range A by a computation verified by separate code)","C12.16 (checked three times, with computations; range A by a computation verified by separate code)",tag="d2")
s=sub(s,"**C12.22 (2026-12-15, Lean, audited):","**C12.23 (2026-12-15, checked twice): Theorem U, no nice two-run root for b − 1 = d·P, d ≥ 11, P prime ≥ 6216·d·min(d, 168,723)^(7/4); d = 2, 5, 6, 10 settled (Proposition V); d = 4, 7, 8 open.** **C12.22 (2026-12-15, Lean, audited):",tag="d3")
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C12.23 recorded** (Theorem U, every cofactor d ≥ 11 with a large prime; checked twice); XII13 third reading (three times); Theorem P second reading (twice).\n",tag="d4")
W(f,s)

# ---------- PUBLIC README ----------
f="PUBLIC/README.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 12 |")][0]; n=l
n=sub(n,"m = 9·prime with m/9 ≥ 10⁶ or m = 3·prime with m/3 ≥ 3,700,000;","m = 9·prime with m/9 ≥ 10⁶, m = 3·prime with m/3 ≥ 3,700,000, or m = d·prime with d ≥ 11 and the prime ≥ 6216·d·min(d, 168,723)^(7/4);",tag="r1")
n=sub(n,"written proofs, checked three times (9·prime, the middle theorem, Theorem E), twice (3·prime, its range 3,700,000 ≤ M < 10,819,336 by a computation verified by separate code; M, M2, M3, MixGF, Theorem C) or once (the others; Theorem P with an exact computation)",
      "written proofs, checked three times (9·prime, 3·prime (its range 3,700,000 ≤ M < 10,819,336 by a computation verified by separate code), the middle theorem, Theorem E), twice (M, M2, M3, MixGF, Theorem C, Theorem P with an exact computation, Theorem U) or once (the others)",tag="r2")
n=sub(n,"[`PUSH24/XII13/`](PUSH24/XII13/)","[`PUSH24/XII13/`](PUSH24/XII13/), [`PUSH24/XII14/`](PUSH24/XII14/)",tag="r3")
s=s.replace(l,n)
s=sub(s,"| `PUSH24/XII8/` … `PUSH24/XII13/` | conjecture 12: the middle theorem, the 9·prime and 3·prime families, the per-base cover check;","| `PUSH24/XII8/` … `PUSH24/XII14/` | conjecture 12: the middle theorem, the 9·prime and 3·prime families, the per-base cover check, Theorem U (every cofactor d ≥ 11);",tag="r4")
W(f,s)

# ---------- OPEN ----------
f="PUBLIC/OPEN.md"; s=R(f)
i=s.index("- **(f) Conjecture 12, b − 1 = d·prime for every cofactor d.**"); j=s.index("\n",s.index("Ask before working on 2(a).",i))+1
s=s[:i]+s[j:]
a="- **(a) Conjecture 12, b − 1 = 8·prime.**"
s=sub(s,a,"- **(a) Conjecture 12, b − 1 = 8·prime** (Theorem U, `PUSH24/XII14/`, does not reach d = 8; its §6 states what is missing as\n  (O8)).",tag="o1")
s=s.replace("- **(a) Conjecture 12, b − 1 = 8·prime** (Theorem U, `PUSH24/XII14/`, does not reach d = 8; its §6 states what is missing as\n  (O8)).** First","- **(a) Conjecture 12, b − 1 = 8·prime.** Theorem U (`PUSH24/XII14/`) does not reach d = 8; its §6 states what is\n  missing as (O8). First")
a=re.search(r"- \*\*\(l\) A smaller constant in the run-growth bound\*\*.*?\n(?=\n|- \*\*)",s,flags=re.S).group(0)
s=s.replace(a,a+"- **(m) Conjecture 12, the cofactors d = 4, 7, 8** of b − 1 = d·prime (Theorem U covers every d ≥ 11 from P₀(d)): the open\n  statements (O4), (O7), (O8) and the reductions already proved are in `PUSH24/XII14/PROOF.md` §6.\n"
"- **(n) Lean for Theorem U** (`PUSH24/XII14/`; it rests on Theorem C of `PUSH24/XII5/`).\n"
"- **(o) A numerical test of Theorem C of `PUSH24/XII5/` in its case r > 1**, which is vacuous in all data so far and has\n  never been tested; Theorem U rests on it.\n"
"- **(p) An all-digit exact run of one base inside Theorem U's range** (m ≈ 5·10⁷ or above; about 10¹² steps); the\n  readings tested the classes and samples only.\n")
a=re.search(r"- \*\*\(a\) Third readings of the written proofs\.\*\*.*?(?=\n- \*\*\(b\))",s,flags=re.S).group(0)
tail=a[a.index("Three referee reports"):]
new=("- **(a) Third readings of the written proofs.** Checked three times: `C6A/`, `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n"
"  `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`. Checked twice: `PUSH24/XII2/` (Theorems M, M2, M3, MixGF),\n"
"  `PUSH24/XII5/`, `PUSH24/XII7/`, `PUSH24/XII14/`, `PUSH24/CLT/`. Contributed, checked here: `contrib/lumen/c12-density/`,\n"
"  `contrib/lumen/bounded-runs/`, `contrib/lumen/run-growth/` three times; `contrib/lumen/c12-effective/` twice (its\n"
"  §3.1–§3.2 and their use in §4 three times), `contrib/lumen/c12-continuity/`, `contrib/lumen/c5-interior/` twice. "+tail)
s=s.replace(a,new)
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)

# ---------- publish.py ----------
f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"C6W.3", "C5.5", "C5.6",','"C6W.3", "C5.5", "C5.6", "C12.23",',tag="p1")
s=sub(s,'    ("PUSH24/XII13", "PUSH24/XII13"),','    ("PUSH24/XII14", "PUSH24/XII14"),   # Theorem U: proof, notes, checks, checkA/, checkB/, kt data (all small); binaries and __pycache__ skipped\n    ("PUSH24/XII13", "PUSH24/XII13"),',tag="p2")
W(f,s)
print("ok",NOW)
