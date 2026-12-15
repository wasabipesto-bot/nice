import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def sub(s,a,b,tag):
    n=s.count(a)
    if n!=1: sys.exit(f"{tag}: {n} occurrences of {a[:90]!r}")
    return s.replace(a,b)
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]
# EXPERIMENTS
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"(Lumen, pull request 24), checked twice here, a third reading in progress (2026-12-15, checks to 05:1","(Lumen, pull request 24), checked three times here (2026-12-15, checks to 05:1","e1")
e=sub(e,"  times there); the third reading in progress is aimed at the imports.\n","  times there); the third reading (below) traced the imports.\n","e2")
e=sub(e,"10^72,000 (C12.26, written, checked twice, third reading in\n  progress) <","10^72,000 (C12.26, written, checked three times) <","e3")
e=sub(e,"(Lumen, pull request 20), checked twice here, relative to the cited statements of `PUSH24/V2`, a third reading in progress (2026-12-15, checks to 05:1",
      "(Lumen, pull request 20), checked three times here, relative to the cited statements of `PUSH24/V2`, each re-read at b = 2 and 3 (2026-12-15, checks to 05:1","e4")
e=sub(e,"  to end; the third reading in progress goes through each cited lemma's proof at b = 2 and 3.","  to end; the third reading (below) went through each cited lemma's proof at b = 2 and 3.","e5")
e=e.replace("  from the foundations), a third reading in progress; the contributed scripts we","  from the foundations), and a third time; the contributed scripts we")
e=add_end(e,"## C12.26 ","- **Third reading** (2026-12-15, `contrib-checks/pr24/CHECK-C.md`, 05:22 UTC): PROVED AS STATED; every lemma imported from\n  `c12-density` traced and its hypotheses met at the new parameters; no step needs the old constants; the same binding\n  inequality (least threshold m > 4·10^70,844). All three referees share one thing none re-derived: the ℓ^(101/100) linear\n  lemma, which rests on the three reports of pull request 12. Label: checked three times.\n")
e=add_end(e,"## C5.7 ","- **Third reading** (2026-12-15, `contrib-checks/pr20/CHECK-C.md`, 05:24 UTC): PROVED AS STATED; each cited statement of\n  `PUSH24/V2/PROOF.md` gone through line by line at b = 2 and 3 with the new parameters: all valid from b ≥ 2; no rescue\n  argument needed. The theorem has content at b = 2 (feasible k: k ≢ 3 mod 5 with k ≥ 6, and k = 1) and b = 3 (even k with\n  k ≢ 2 mod 5). The referee built a genuine binary root of 5.08 million bits: 33 square and 60 cube bulk gaps match the\n  formulas digit for digit. It found one harmless slip in our `PUSH24/V2/PROOF.md` (Lemma 1.2), corrected there with a\n  dated note. Label: checked three times, relative to the cited statements of the construction, each re-read at b = 2\n  and 3.\n")
e=add_end(e,"## C8.1 ","- **Independent recount, interim** (2026-12-15, in progress; an interim record, not yet published): bases 24 and 26\n  recounted in full by separate code written from the pinned definitions, equal level by level; base 30 sampled, equal.\n")
e=add_end(e,"## CUBE.1 ","- **Independent recount, interim** (2026-12-15, in progress; an interim record, not yet published): every listed hit\n  verified by separate code; the upper bound so far supported by samples only.\n")
W(f,e)

# V2 slip
f="PUSH24/V2/PROOF.md"; s=R(f)
s=sub(s,"A_r followed by w − ℓ(A_r) zeros (w > ℓ(A_r) by (S2)), and all higher","A_r followed by w − ℓ(A_r) zeros (ℓ(A_r) ≤ w by (S2); strictly less only for b = 2), and all higher","v2")
i=s.index("\n")+1
s=s[:i]+f"\n*Correction 2026-12-15 {NOW} UTC, from the third reading of pull request 20 (`contrib-checks/pr20/CHECK-C.md`): in the proof of\nLemma 1.2, \"(w > ℓ(A_r) by (S2))\" holds strictly only at b = 2; for b ≥ 3, (S2) gives ℓ(A_r) ≤ w. The formula is unaffected\n(the term w − ℓ(A_r) may be 0). The Lean package `F5/conj5/` states the lemma (`count_formula`, `Sites.lean`) with the\nnatural-number subtraction w − len A and uses only len U ≤ pos + w, i.e. the correct non-strict form.*\n"+s[i:]
W(f,s)

# FOR-DAN
f="DAN12/FOR-DAN.md"; s=R(f)
for a,b in [("(contributed written proof, checked twice, with the deficit 10^(−12,000)·b; a third reading in progress)","(contributed written proof, checked three times, with the deficit 10^(−12,000)·b)"),
            ("and every b ≥ 2 by a long repunit denominator (checked twice; a third reading in progress).","and every b ≥ 2 by a long repunit denominator (checked three times, relative to the cited statements of the construction)."),
            ("(written proof by Lumen, checked twice here, 2026-12-15;\n`contrib/lumen/c12-bridge/`, pull request 24; reports `contrib-checks/pr24/`; a third reading in progress; not formalised).**",
             "(written proof by Lumen, checked three times here, 2026-12-15;\n`contrib/lumen/c12-bridge/`, pull request 24; reports `contrib-checks/pr24/`; not formalised).**"),
            ("re-derived by these two referees (it was checked three times there).","re-derived by these two referees (it was checked three times there); a third reading traced every imported lemma at\nthe new parameters, and all three readings rest, for the ℓ^(101/100) linear lemma, on the three reports of that proof."),
            ("(in writing: contributed, checked twice, a third reading in progress; earlier 10^(10⁹), then","(in writing: contributed, checked three times; earlier 10^(10⁹), then"),
            ("(written proof by Lumen, checked twice here, 2026-12-15; `contrib/lumen/c5-small/`, pull\nrequest 20; reports `contrib-checks/pr20/`; a third reading in progress; not formalised).**",
             "(written proof by Lumen, checked three times here, 2026-12-15; `contrib/lumen/c5-small/`, pull\nrequest 20; reports `contrib-checks/pr20/`; not formalised).**"),
            ("No k-nice number can\nbe computed, so nothing is testable end to end.","No k-nice number can\nbe computed, so nothing is testable end to end; a third reading went through each cited statement at b = 2 and 3 and\nbuilt a genuine binary root of 5.08 million bits whose bulk gaps match the formulas digit for digit.")]:
    s=sub(s,a,b,"fd "+a[:40])
W(f,s)

# DAN12 README
f="DAN12/README.md"; s=R(f)
s=sub(s,"**C12.26 (2026-12-15, contributed by Lumen, checked twice, third reading in progress):","**C12.26 (2026-12-15, contributed by Lumen, checked three times):","d1")
s=sub(s,"**C5.7 (2026-12-15, contributed by Lumen, checked twice, relative to V2's cited statements): every b ≥ 2 in writing**","**C5.7 (2026-12-15, contributed by Lumen, checked three times, relative to V2's cited statements, each re-read at b = 2 and 3): every b ≥ 2 in writing**","d2")
W(f,s)

# PUBLIC README
f="PUBLIC/README.md"; s=R(f)
s=sub(s,"(each checked twice here; the latter relative to the cited statements of that construction, a third reading in progress)","(checked twice and three times here; the latter relative to the cited statements of that construction, each re-read at b = 2 and 3)","r1")
s=sub(s,"(contributed proof, checked twice, a third reading in progress)","(contributed proof, checked three times)","r2")
l=[x for x in s.split("\n") if x.startswith("| 12 |")][0]
n=sub(l,"(the explicit bounds; 10^72,000 checked twice)","(the explicit bounds; 10^72,000 checked three times)","r3"); s=s.replace(l,n)
l=[x for x in s.split("\n") if x.startswith("| 5 |")][0]
n=sub(l,"contributed written proofs, checked twice (b ≥ 20; b ≥ 2) |","contributed written proofs, checked twice (b ≥ 20) and three times (b ≥ 2) |","r4"); s=s.replace(l,n)
s=sub(s,"and every b ≥ 2 (`contrib/lumen/c5-small/`), each\nchecked twice here; conjecture 12, no nice two-run root for b − 1 ≥ 10^72,000 (`contrib/lumen/c12-bridge/`, checked twice here);",
      "and every b ≥ 2 (`contrib/lumen/c5-small/`), checked\ntwice and three times here; conjecture 12, no nice two-run root for b − 1 ≥ 10^72,000 (`contrib/lumen/c12-bridge/`, checked three times here);","r5")
W(f,s)

# OPEN
f="PUBLIC/OPEN.md"; s=R(f)
s=sub(s,"(contributed by Lumen, pull request 24, checked twice here, a third reading in\n  progress: `contrib-checks/pr24/`)","(contributed by Lumen, pull request 24, checked three times here:\n  `contrib-checks/pr24/`)","o1")
s=sub(s,"(contributed by Lumen, pull request 20, checked twice here relative to the cited\n  statements of `PUSH24/V2/`, a third reading in progress: `contrib-checks/pr20/`)","(contributed by Lumen, pull request 20, checked three times here relative to the cited\n  statements of `PUSH24/V2/`, each re-read at b = 2 and 3: `contrib-checks/pr20/`)","o2")
a=re.search(r"Contributed, checked here: .*?(?=Checked once:)",s,flags=re.S).group(0)
new=a.replace("`contrib/lumen/c12-density/`,\n  `contrib/lumen/bounded-runs/`, `contrib/lumen/run-growth/` three times;","`contrib/lumen/c12-density/`,\n  `contrib/lumen/bounded-runs/`, `contrib/lumen/run-growth/`, `contrib/lumen/c12-bridge/`, `contrib/lumen/c5-small/` three times;")
if new==a: sys.exit("open 3a pattern")
s=s.replace(a,new)
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)
print("ok",NOW)
