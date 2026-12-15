import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def sub(s,a,b,tag):
    n=s.count(a)
    if n!=1: sys.exit(f"{tag}: {n} occurrences of {a[:90]!r}")
    return s.replace(a,b)
LIST=("k = 3, 5 (`Checks.lean` of the conjectures repository; kernel-checked here, F6W), 6, 7 (`C6C/winners.out`; kernel-checked, F6W), "
      "9, 10 (contributed, C6W.2), 11, 14, 15 (C6W.4), 13, 17, 19 (C6M.1; 13 kernel-checked, F6W), 18, 21, 22, 23, 25, 26 (contributed, C6W.1)")
E=f"""## C6W.4 Conjecture 6, constructive form: explicit witnesses at k = 11, 14, 15, the three exponents that had none; a root with at least 3b/4 distinct digits is now known at every b = 2ᵏ of the family (2026-12-15 03:11–04:51 UTC; ivory and eventeo; `C6T/`)

- **The witnesses** (`C6T/witness_k11.txt`, `witness_k14.txt`, `witness_k15.txt`, one hexadecimal line each): D = 1,580
  (need 1,536), 12,486 (need 12,288), 24,913 (need 24,576); D/b = 0.7715, 0.7621, 0.7603. Each root is in I_b by the
  literal pinned test (n < b^((b−2)/5+1); lengths 410, 3,277, 6,554 digits; len(n²) + len(n³) = b: 819 + 1,229,
  6,554 + 9,830, 13,107 + 19,661).
- **Verified twice by separate exact code:** the finder's own separate script `C6T/verify.py` (shares no code with the
  generator; `witness_k<k>.verify.txt`: WITNESS=YES), and the director's independent script (2026-12-15 04:51 UTC,
  Python integers): the same D and the same membership.
- **The design** (`C6T/NOTES.md` §2, "D1"): a rational frame n₀ = (a·bᵐ + r)/d with d² ≈ b, then n = n₀ + d²·H with
  H = Σ_(t<h) x_t·bᵗ chosen digit by digit from the bottom: by two exact identities, each digit x_t fixes exactly five
  digits (positions t and m + t of n², and t, m + t, 2m + t of n³) as affine functions of x_t mod b, as long as
  3h + 7 < m (h ≈ m/3). About b/3 positions are thus made pairwise distinct; the 0.4·b frame digits stay untouched;
  0.27·b volatile digits are re-drawn over completions of the last two digits of H. Every completion drawn at k = 11,
  14, 15 was a witness. The same code gives D = 396, 781, 6,252 at k = 9, 10, 13 (calibration). Frames:
  (447·b^409 + 1159)/35, (54493·b^3276 + 10768)/107, (5383·b^6553 − 17730)/137.
- **Not proved:** that the bottom-up step always finds five new digits (a union bound covers a used fraction below 1/5;
  the runs need up to 0.68, and it held at every step at k = 11, 13, 14, 15). D1 is a checked procedure with explicit,
  verified outputs, not a theorem for all k; its model limit is about 0.7537·b, a thin margin over 3/4.
- **Why these exponents resisted** (the notes' exact computation, `C6T/collide.py` → `collide.out`): for roots
  (αb^E + β)/p the cube strings are K + aX² mod p, and with 2ᵏ − 1 = 23·89, 3·43·127, 7·31·151 one string keeps at most
  0.830, 0.673, 0.611 of its length in distinct values (squaring is 2^ω-to-one mod p). Ceilings of the earlier families
  (notes §5): aligned parabolas (C6M type) 0.706·b at k = 14 and 0.671·b at k = 15, provably; at k = 11 best measured
  0.694·b; block reset (C6A) 0.37·b, 0.62·b, 0.57·b measured at k = 11, 14, 15; a rational frame alone about 0.70·b; frame
  plus single-monomial moves scored by D (the contribution's method and C6S) stalled at 1,521 of 1,536 at k = 11.
- **What follows, exactly:** with C6W.1–C6W.3, C6M.1 and C6A.1, a root with at least 3b/4 distinct digits is now known
  at every b = 2ᵏ with k ≥ 3 and 4 ∤ k: by explicit witnesses for every admissible k ≤ 26 ({LIST}), and by the written
  theorem C6A.1 for every k ≥ 27 (in Lean for k ≥ 36). The existence of the roots is complete.
- **What is still not done:** the pinned `conj6constructive` asks for ONE program with a polynomial cost bound, and a
  proof; no such program is written for the whole family (a Lean design for the family cut at k ≥ 36 is in progress,
  `F6R/`; the assessment C6R.1 finds no Lean route for the full statement at k = 17–27). The program statement stays
  open in that sense.
- **Trust:** computed witnesses, each checked twice by separate exact code; the design's identities proved in the notes,
  its greedy step not proved; not in Lean (kernel witnesses at k = 11, 14, 15 are in progress here).

"""
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n","interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"+E,"hdr")
W(f,e)

# FOR-DAN
f="DAN12/FOR-DAN.md"; s=R(f)
s=sub(s,"k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26, not settled at k = 11, 14, 15;",
      "k = 3, 5, 6, 7, 11, 14, 15 (the last three since 2026-12-15, C6W.4) and (contributed) 9, 10, 18, 21, 22, 23, 25, 26, so a root\nexists at every k of the family (the single program the pinned statement asks for is not written);","f1")
s=sub(s,"(contributed, verified here) k = 9, 10, 18, 21, 22, 23, 25, 26; it is not settled at k = 11, 14, 15.",
      "(contributed, verified here) k = 9, 10, 18, 21, 22, 23, 25, 26, and since 2026-12-15 at k = 11, 14, 15 (C6W.4): a root\nwith at least 3b/4 distinct digits is known at every b = 2ᵏ of the family. The pinned statement's single program with a\ncost bound is not written.","f2")
s=sub(s,"(contributed, verified here) 9, 10, 18, 21, 22, 23, 25, 26, and not settled at k ∈ {11, 14, 15} |",
      "(contributed, verified here) 9, 10, 18, 21, 22, 23, 25, 26, and at k = 11, 14, 15 (C6W.4): roots exist at every k of the family; the single program of `conj6constructive` is not written |","f3")
s=sub(s,"and not settled at\n  k = 11, 14, 15. The witness statement","and at k = 11, 14, 15\n  (C6W.4), so a root exists at every k of the family; the program statement is not written. The witness statement","f4")
s=sub(s,"It is not provable in Lean at present: k = 11, 14, 15 have\nno known root (if one of them has none, the statement is false), and for k = 17–27",
      "It is not provable in Lean at present. When this assessment was made, k = 11, 14, 15 had no known root (so the\nstatement could have been false); since 2026-12-15 they have explicit witnesses (C6W.4, next paragraph), so it is no\nlonger at risk of being false through them. The Lean obstacles are unchanged: for k = 17–27","f5")
a="**Kernel-checked witnesses at k = 3, 5, 6, 7, 13 (in Lean, audited, 2026-12-15; `F6W/`).**"
P6=("**The last three exponents, k = 11, 14, 15 (computed witnesses, each checked twice by separate exact code, 2026-12-15;\n"
"`C6T/`).** D = 1,580, 12,486, 24,913 against 1,536, 12,288, 24,576, each root in I_b by the pinned test. The design: a\n"
"rational frame n₀ = (a·bᵐ + r)/d with d² ≈ b, perturbed by d²·H with the digits of H chosen from the bottom so that each\n"
"fixes five digits of n² and n³ exactly; about a third of the positions are made distinct, the frame digits stay, and\n"
"the rest are re-drawn; every completion drawn was a witness. That the greedy step always succeeds is not proved: a\n"
"checked procedure, not a theorem for all k. Why the earlier families failed there: for roots (αb^E + β)/p squaring is\n"
"many-to-one modulo the composite 2ᵏ − 1, so one cube string keeps at most 0.830, 0.673, 0.611 of its length in distinct\n"
"values. With these, a root with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family: by explicit\n"
"witnesses for every admissible k ≤ 26 and by the theorem for every k ≥ 27. The pinned `conj6constructive` (one program,\n"
"a polynomial cost bound, a proof) is still not met for the whole family.\n\n")
s=sub(s,a,P6+a,"f6")
s=s.replace("C12.23, C12.24,","C12.23, C12.24, C6W.4,",1)
W(f,s)

# DAN12 README
f="DAN12/README.md"; s=R(f)
s=sub(s,"witnesses at k = 9, 10, so not settled only at k ∈ {11, 14, 15}**","witnesses at k = 9, 10**; **C6W.4 (2026-12-15): witnesses at k = 11, 14, 15 (C6T design, each checked twice by separate code), so a root exists at every k of the family; the single program of `conj6constructive` is not written**","d1")
s=sub(s,"is not provable in Lean at present (k = 11, 14, 15 open; k = 17–27 beyond the kernel)","is not provable in Lean at present (k = 17–27 beyond the kernel; k = 11, 14, 15 had no root then)","d2")
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C6W.4 recorded**: witnesses at k = 11, 14, 15; a 3b/4 root now exists at every b = 2ᵏ of the family; the program statement stays open.\n","d3")
W(f,s)

# PUBLIC README
f="PUBLIC/README.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 6 |")][0]; n=l
n=sub(n,"; not settled at k = 11, 14, 15 |","; computed witnesses at k = 11, 14, 15 (2026-12-15, each checked twice): a root with at least 3b/4 distinct digits is known at every b = 2ᵏ of the family; the single polynomial-time program that `conj6constructive` asks for is not written for the whole family |","r1")
n=sub(n,"; contributed witnesses, verified here |","; contributed witnesses, verified here; computed witnesses (k = 11, 14, 15), checked twice |","r2")
n=sub(n,"[`C6M/`](C6M/), ","[`C6M/`](C6M/), [`C6T/`](C6T/), ","r3")
s=s.replace(l,n); W(f,s)

# OPEN
f="PUBLIC/OPEN.md"; s=R(f)
i=s.index("- **(e) Conjecture 6, constructive form at k = 11, 14, 15: a witness search is running here**")
j=s.index("- **(f) Conjecture 12",i) if "- **(f) Conjecture 12" in s[i:i+2000] else s.index("\n\n",i)+1
seg=s[i:j]
s=s[:i]+s[j:]
s=s.replace("- **(f) Conjecture 12, b − 1 = d·prime","- **(e) Conjecture 12, b − 1 = d·prime",1)
a=re.search(r"- \*\*\(b\) Conjecture 6, constructive form, three small k \(unclaimed\)\.\*\*.*?(?=  Separately, in Lean)",s,flags=re.S).group(0)
new=("- **(b) Conjecture 6, constructive form.** A root with at least 3b/4 distinct digits is now known at every b = 2ᵏ of the\n"
"  family: proved for every k ≥ 27 (`C6A/`; in Lean for k ≥ 36, `F6A/`) and for k = 13, 17, 19 (`C6M/`); witnesses at\n"
"  k = 3, 5 (Lean, in the conjectures repository), 6, 7 (`C6C/winners.out`), 9, 10 (contributed, `contrib/lumen/c6-perturb/`),\n"
"  11, 14, 15 (`C6T/`, 2026-12-15) and 18, 21, 22, 23, 25, 26 (contributed, verified). What `conj6constructive` asks\n"
"  for, one program with a polynomial cost bound and a proof, is not written for the whole family. Open and unclaimed:\n"
"  a proof that the greedy step of the `C6T/` design succeeds for every k (a second constructive theorem with a simple\n"
"  polynomial-time procedure; `C6T/NOTES.md` §4–§5). In progress here: Lean kernel witnesses at k = 11, 14, 15 (a leg\n"
"  started 2026-12-15 04:52 UTC).\n")
s=s.replace(a,new)
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)
print("removed:",seg[:80])

# DEAD-ENDS
f="PUBLIC/DEAD-ENDS.md"; s=R(f)
anchor="| C6C.0; `C6C/NOTES.md` |\n"
s=sub(s,anchor,anchor+"| **Beam search over single-monomial moves** (2026-12-15, `C6S/`): structured rational seeds n₀ = (a·bᵐ + r)/d plus a beam over moves n += u·d²·bⁱ, scored by the exact D | [M] Reproduces k = 9, 10 (396, 771) but stalls at 1,521 of 1,536 at k = 11; plateau/b 0.773, 0.753, 0.743, 0.710 at k = 9, 10, 11, 13. Each move re-draws the volatile digits, whose noise hides the few it controls; the design that worked (`C6T/`, C6W.4) fixes five digits exactly per step instead of scoring moves | C6W.4; `C6S/NOTES.md`, `C6T/NOTES.md` |\n","de")
W(f,s)

# publish.py
f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"C12.23", "C12.24",','"C12.23", "C12.24", "C6W.4",',"p1")
s=sub(s,'    ("F5B", "F5B"),','    ("C6T", "C6T"), ("C6S", "C6S"),   # conjecture 6 witnesses at k = 11, 14, 15 (C6W.4) and the earlier search; all small\n    ("F5B", "F5B"),',"p2")
W(f,s)
print("ok",NOW)
