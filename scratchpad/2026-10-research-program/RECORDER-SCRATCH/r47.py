import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def sub(s,a,b,tag):
    n=s.count(a)
    if n!=1: sys.exit(f"{tag}: {n} occurrences of {a[:90]!r}")
    return s.replace(a,b)
E=f"""## C6W.5 Conjecture 6, constructive form: kernel-checked witnesses at k = 11, 14, 15 against the pinned definitions, in Lean and audited (2026-12-15, audit passed 05:04 UTC; ivory and eventeo; `F6W2/`)

- **Statements** (`F6W2/conj6w2/`): `F6W.witness_11`, `F6W.witness_14`, `F6W.witness_15 : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤
  4 * Niceness.distinctLetters (2^k) n`. The roots are those of C6W.4, each a single hexadecimal literal; D = 1,580,
  12,486, 24,913. Concrete checks by `decide +kernel`, no `native_decide`; axioms `propext`, `Classical.choice`,
  `Quot.sound` only. The contributor Lumen's `Witness.lean` and `AtPin.lean` are imported verbatim, with credit.
- **Build:** compile 9 s, 21 s, 33 s with peak memory 6.6, 7.2, 8.3 GB, most of it the loaded Mathlib (the kernel check
  itself adds about 0, 0.6 and 1.7 GB).
- **Audit** (`F6W2/conj6w2/AUDIT.md`, passed): rebuilt on a separate checkout; the literals equal `C6T/witness_k<k>.txt`;
  membership and D reproduced by the auditor's own exact code; the contributed files byte-identical. **Not checked:**
  the kernel's own big-number arithmetic.
- **What it is not:** existence statements at three bases; not `conj6constructive`.
- **State:** the witness statement is in Lean for k ∈ {{3, 5, 6, 7, 9, 10, 11, 13, 14, 15}} (9, 10 contributed, checked here;
  the rest audited) and every k ≥ 36 with 4 ∤ k. **Not in Lean:** k = 17, 18, 19, 21, 22, 23, 25, 26 (witnesses verified
  by exact computation only; the kernel runs out of memory at that size) and k = 27, 29, 30, 31, 33, 34, 35 (written
  theorem only).
- **Trust:** Lean, audited once.

"""
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n","interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"+E,"hdr")
W(f,e)

f="DAN12/FOR-DAN.md"; s=R(f)
s=sub(s,"The witness statement `∃ n ∈ I (2^k), 3·2^k ≤ 4·distinctLetters (2^k) n` is in Lean (kernel-checked,\n  audited) for k = 3, 5, 6, 7, 13 (`F6W/`, 2026-12-15) and 9, 10 (contributed), and for every k ≥ 36 with 4 ∤ k (`F6A/`).",
      "The witness statement `∃ n ∈ I (2^k), 3·2^k ≤ 4·distinctLetters (2^k) n` is in Lean (kernel-checked,\n  audited) for k = 3, 5, 6, 7, 13 (`F6W/`) and 11, 14, 15 (`F6W2/`, 2026-12-15), 9, 10 (contributed, checked here), and for\n  every k ≥ 36 with 4 ∤ k (`F6A/`); not in Lean: k = 17–26 of the family (exact computation only; beyond the kernel's\n  memory) and k = 27, 29–35 (the written theorem only).","f1")
s=sub(s,"The Lean obstacles are unchanged: for k = 17–27",
      "The Lean obstacles are unchanged. A kernel-checked witness now exists at k = 3, 5, 6, 7, 9, 10, 11, 13, 14, 15\n(`F6W/`, `F6W2/`, the contributed k = 9, 10) and for k ≥ 36 the explicit root is in Lean; for k = 17–27","f2")
a="**The last three exponents, k = 11, 14, 15 (computed witnesses, each checked twice by separate exact code, 2026-12-15;\n`C6T/`).**"
s=sub(s,a,a.replace("(computed witnesses, each checked twice by separate exact code, 2026-12-15;\n`C6T/`).","(computed witnesses, each checked twice by separate exact code, 2026-12-15;\n`C6T/`; kernel-checked in Lean and audited since, `F6W2/`)."),"f3")
s=s.replace("C12.24, C6W.4,","C12.24, C6W.4, C6W.5,",1)
W(f,s)

f="DAN12/README.md"; s=R(f)
s=sub(s,"**C6W.3 (2026-12-15, Lean, audited): kernel-checked witnesses at k = 3, 5, 6, 7, 13 (`F6W/`).**",
      "**C6W.3 (2026-12-15, Lean, audited): kernel-checked witnesses at k = 3, 5, 6, 7, 13 (`F6W/`); C6W.5: likewise at k = 11, 14, 15 (`F6W2/`).**","d1")
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C6W.5 recorded** (Lean witnesses k = 11, 14, 15, audited); six contributions (PRs 20–30) under check.\n","d2")
W(f,s)

f="PUBLIC/README.md"; s=R(f)
l=[x for x in s.split("\n") if x.startswith("| 6 |")][0]; n=l
n=sub(n,"(in Lean for 3, 5, 6, 7, 13, audited, and 9, 10, contributed Lean checked here)","(in Lean for 3, 5, 6, 7, 13, audited, and 9, 10, contributed Lean checked here)","r0")
n=sub(n,"computed witnesses at k = 11, 14, 15 (2026-12-15, each checked twice):","computed witnesses at k = 11, 14, 15 (2026-12-15, each checked twice; kernel-checked in Lean and audited):","r1")
n=sub(n,"witnesses at k = 3, 5, 6, 7, 13, audited;","witnesses at k = 3, 5, 6, 7, 11, 13, 14, 15, audited;","r2")
n=sub(n,"[`F6W/`](F6W/), ","[`F6W/`](F6W/), [`F6W2/`](F6W2/), ","r3")
s=s.replace(l,n)
s=sub(s,"`F6A/conj6a`, `F6W/conj6w`,","`F6A/conj6a`, `F6W/conj6w`, `F6W2/conj6w2`,","r4")
s=sub(s,"- **Lean:** seventeen packages (","- **Lean:** eighteen packages (","r5")
s=sub(s,"(`F6W/conj6w`: its `build.sh`)","(`F6W/conj6w`, `F6W2/conj6w2`: their `build.sh`)","r6")
s=sub(s,"| `F6A/`, `F6W/`, `F6R/` | conjecture 6 in Lean: the explicit root for k ≥ 36 (`conj6a`), kernel-checked witnesses (`conj6w`),",
      "| `F6A/`, `F6W/`, `F6W2/`, `F6R/` | conjecture 6 in Lean: the explicit root for k ≥ 36 (`conj6a`), kernel-checked witnesses (`conj6w`; `conj6w2` for k = 11, 14, 15),","r7")
W(f,s)

f="PUBLIC/OPEN.md"; s=R(f)
s=sub(s," In progress here: Lean kernel witnesses at k = 11, 14, 15 (a leg\n  started 2026-12-15 04:52 UTC).\n","\n","o1")
s=sub(s,"(Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10,\n  13 are done: `F6W/`, `contrib-checks/pr11/`.)","(Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10,\n  11, 13, 14, 15 are done: `F6W/`, `F6W2/`, `contrib-checks/pr11/`.)","o2")
s=sub(s,"  not started.\n","  not started.\n- **(e) The RAM-statement formalisation for k ≥ 36: five proving legs at work here** (`F6R/`, started 2026-12-15 05:05 UTC).\n- **(f) Conjecture 12, cofactor 7: claimed (issue 31, the contributor Lumen, `contrib/lumen/cofactor-seven`).** The open\n  statement (O7) of `PUSH24/XII14/PROOF.md` §6 (item 2(m)).\n\n### Submitted, under check (not established)\n\nMerged as submitted on 2026-12-15 04:57 UTC; two independent referees each started 04:58 UTC; reports will be in\n`contrib-checks/pr20/` … `pr30/`. Nothing here is a result until the reports are in.\n\n"
"- **Pull request 20** (`contrib/lumen/c5-small`, item 2(e)): conjecture 5 in every base b ≥ 2: for all sufficiently large\n  k, a k-nice number exists exactly when kb ≢ 1 (mod 5) and k is even if b ≡ 3 (mod 4).\n"
"- **Pull request 22** (`contrib/lumen/run-deficit`, items 2(k), 2(l)): explicit ε = δ = 1/Z and B = Z + 1 in the\n  bounded-runs theorem (K = k + 1, R = C(K+2, 3), Z = (10^(10K))^(10000^R)), and the run-growth constant 30 lowered to 9/4.\n"
"- **Pull request 24** (`contrib/lumen/c12-bridge`, item 2(d)): every two-run root of length ⌈b/5⌉ has D ≤ (1 − 10^(−12,000))·b\n  when b − 1 ≥ 10^72,000, every factorisation; hence no nice two-run number there.\n"
"- **Pull request 26** (`contrib/lumen/clt-rate`, item 2(f)): the central limit theorem for the number of distinct digits\n  with Kolmogorov distance at most 100·(ln b)^(3/4)·b^(−1/4), for every b ≥ 2^100 with b mod 5 ≠ 1.\n"
"- **Pull request 28** (`contrib/lumen/long-prefix`, item 2(h)): conjecture 6 existence for θ < 1 − (3/5)·e^(−3/5) ≈ 0.6707,\n  for all large b with b mod 5 ≠ 1, in every residue class modulo b − 1, with a long distinct low prefix.\n"
"- **Pull request 30** (`contrib/lumen/middle-alphabet`, items 2(g), 2(h); depends on pull request 28): a partial result on\n  conjecture 3 (a prescribed cube middle) and conjecture 6 existence for every θ < 1 − 3/(5e) ≈ 0.7793, for all large b with\n  b mod 5 ≠ 1 (no algorithm, no threshold).\n","o3")
# section 2 items: claimed; submission under check
for a,b in [("- **(d) Conjecture 12, the finite range.** Open:","- **(d) Conjecture 12, the finite range.** A lower threshold: claimed; submission under check (pull request 24). Open:"),
            ("The bases below 20 (claimed: issue 19, the contributor Lumen,\n  `contrib/lumen/c5-small`).","The bases below 20: claimed; submission under check (pull request 20, `contrib/lumen/c5-small`)."),
            ("A better rate than b^(−1/6) in that theorem.","A better rate than b^(−1/6) in that theorem: claimed; submission under check (pull request 26)."),
            ("- **(g) Conjectures 1–4.** Open. Read `DEAD-ENDS.md` §1 first.","- **(g) Conjectures 1–4.** Open. Read `DEAD-ENDS.md` §1 first. Conjecture 3, a partial result: claimed; submission under\n  check (pull request 30)."),
            ("- **(h) Conjecture 6, existence form.**","- **(h) Conjecture 6, existence form.** A larger θ: claimed; submissions under check (pull requests 28, 30)."),
            ("- **(k) Explicit constants for the bounded-runs theorem**","- **(k) Explicit constants for the bounded-runs theorem** (claimed; submission under check, pull request 22)"),
            ("- **(l) A smaller constant in the run-growth bound**","- **(l) A smaller constant in the run-growth bound** (claimed; submission under check, pull request 22)")]:
    s=sub(s,a,b,"sec2 "+a[:30])
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)

f="PUBLIC/CONTRIBUTING.md"; s=R(f)
s=sub(s,"Requirements, the same for all seventeen packages:","Requirements, the same for all eighteen packages:","c1")
s=sub(s,"- `F6W/conj6w` (no local path:","- `F6W2/conj6w2` (no local path; built like `F6W/conj6w`, file by file with its `build.sh`; the k = 15 file needs\n  about 8.3 GB of memory, most of it the loaded Mathlib);\n- `F6W/conj6w` (no local path:","c2")
s=sub(s,"(statements with `sorry`; not among the seventeen above)","(statements with `sorry`; not among the eighteen above)","c3")
W(f,s)

f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"contrib-checks/pr28/", "contrib-checks/pr30/", "contrib-checks/ASSIGNMENTS-2026-12-15.md",\n                    "F6W2/")',
      '"contrib-checks/pr28/", "contrib-checks/pr30/", "contrib-checks/ASSIGNMENTS-2026-12-15.md")',"p1")
s=sub(s,'"C12.24", "C6W.4",','"C12.24", "C6W.4", "C6W.5",',"p2")
s=sub(s,'    ("F6W", "F6W"),','    ("F6W2", "F6W2"),   # conj6w2 (AUDIT.md, audit/) and work/; the k = 15 file is one long line, never transformed\n    ("F6W", "F6W"),',"p3")
s=sub(s,'"F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean",','"F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean",\n                         "F6W2/conj6w2/src/", "F6W2/conj6w2/Check.lean", "F6W2/conj6w2/lakefile.toml", "F6W2/conj6w2/lake-manifest.json",\n                         "F6W2/conj6w2/lean-toolchain", "F6W2/conj6w2/audit/Audit.lean",',"p4")
W(f,s)
print("ok",NOW)
