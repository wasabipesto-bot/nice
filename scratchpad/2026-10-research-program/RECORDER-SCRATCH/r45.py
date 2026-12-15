import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def R(f): return open(P+f,encoding="utf-8").read()
def W(f,s): open(P+f,"w",encoding="utf-8").write(s)
def sub(s,a,b,tag):
    n=s.count(a)
    if n!=1: sys.exit(f"{tag}: {n} occurrences of {a[:90]!r}")
    return s.replace(a,b)
def rowsub(s,start,pairs,tag):
    l=[x for x in s.split("\n") if x.startswith(start)]; assert len(l)==1,tag; l=l[0]; n=l
    for a,b in pairs: n=sub(n,a,b,tag)
    return s.replace(l,n)

E=f"""## C12.24 Conjecture 12 for every base b ≥ 10^5,592,406 + 1, in Lean and audited (`F12C.conj12_ge`); supersedes C12.22's 10^(10⁹) + 1; `Niceness.conj12` itself is not proved (2026-12-15 02:50–04:38 UTC; ivory and eventeo; `F12C/`)

```lean
theorem conj12_ge (e : ℕ) (he : 5592406 ≤ e) : ∀ b n u v a c : ℕ, 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

and `conj12_large'` (its instance at 10^8,000,000 + 1) and `conj12_above'` (the pinned `Niceness.conj12` with the added
hypothesis 10^8,000,000 + 1 ≤ b).

- **The package:** `F12C/conj12c/` (library `F12C`), eight modules, 2,431 lines, integration head `58e83dc`; path
  dependencies `conj12b` (C12.22), `conj12p`, `weyl-top`; every module exit 0, no `sorry`; axioms `propext`,
  `Classical.choice`, `Quot.sound` only.
- **What it is, exactly:** NOT a formalisation of the contributed lower-threshold proof C12.19 (which uses a uniform
  ℓ^(101/100) estimate, stays a written proof checked three times, and remains the only source of the explicit deficit
  D ≤ (1 − 10^(−700,000))·b). It is the Lean proof of the contributed explicit bound (C12.22; mathematics by the
  contributor Lumen, pull requests 4 and 9) re-run with two changes designed here: a Frequency lemma `freq_lf` (run at
  A₁ = 48ΛA with a tightening step) and a binary obstruction with separate parameters (`BinP`,
  `binary_obstruction_p`); one scale Λ, with `Large b` meaning Λ(b − 1) ≥ 2²⁴; the ledger's largest requirement is
  Λ^440,287 ≤ m. **There is no written proof at this threshold: the Lean theorem is the statement.**
- **How it was made:** design 02:50–03:41 UTC (`F12C/BLUEPRINT-F12C.md`, with notes and `ledger_check.py`); a referee on
  paper 03:50–04:01 (`F12C/REFEREE.md`: all 39 statements sound, the threshold confirmed, 2.39 million exact ledger
  checks); four proving legs 03:50–04:06 (no statement or constant changed); merge and full build 04:07–04:20; audit
  04:21–04:38.
- **The audit** (`F12C/conj12c/AUDIT.md`, passed; evidence `audit/`): rebuilt on a separate checkout (mirror = integration
  head byte for byte); `conj12_ge` is `F12B.conj12_large` token for token with `∀ e, 5592406 ≤ e` and `10 ^ e` in place of
  `10 ^ 10 ^ 9`; it implies `F12B.conj12_large` (compiled); it is `Niceness.conj12` with one added hypothesis, so
  **`Niceness.conj12` is NOT proved**; compiled reduction: conjecture 12 for 2 ≤ b ≤ 10^5,592,406 implies it
  (`audit_conj12_reduction`); hypotheses satisfiable (an instance in Lean), the case split exhaustive, `BinP` not
  contradictory apart from the conclusion; the big numeral is never evaluated. **Not checked:** the proof bodies were not
  read line by line (the kernel checks them).
- **The auditor's observation (not a claim of the package):** `Large b` is exactly b − 1 ≥ 2^(2²⁴ − 1), about
  10^5,050,445; the stated bound 5,592,406 comes from the crude estimate Λ ≥ 3e in `large_of_pow`. The auditor compiled
  its own lemma `audit_core_exact` (no nice two-run root for b ≥ 2^(2²⁴ − 1) + 1) in `F12C/conj12c/audit/Audit.lean`; that
  file is its only support. The public claim stays 10^5,592,406 + 1.
- **State of conjecture 12:** in Lean, audited, for every b ≥ 10^5,592,406 + 1 (C12.24); in writing, with an explicit
  deficit, for b − 1 ≥ 10^8,000,000 (C12.19); the families and computations below as before; open in between.
- **Trust:** Lean, audited once. No human has read it.

"""
f="EXPERIMENTS.md"; e=R(f)
e=sub(e,"interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n","interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"+E,"hdr")
i=e.index("## C12.22 "); j=e.index("\n## ",i+3)
seg=e[i:j]
seg=seg.rstrip("\n")+"\n- **Superseded in range** (2026-12-15): C12.24 proves the same statement in Lean from 10^5,592,406 + 1.\n"
e=e[:i]+seg+e[j:]
W(f,e)

# FOR-DAN
f="DAN12/FOR-DAN.md"; s=R(f)
s=sub(s,"b − 1 ≥ 10^(10⁹) (`contrib/lumen/c12-effective/`; in Lean and audited since 2026-12-15, `F12B/`), so conjecture 12",
      "b − 1 ≥ 10^(10⁹) (`contrib/lumen/c12-effective/`; in Lean and audited since 2026-12-15, `F12B/`, and from\n10^5,592,406 + 1 by a re-run with two changes designed here, `F12C/`), so conjecture 12","fd1")
s=sub(s,"the lower threshold 10^8,000,000 below, which is a written proof.",
      "the lower threshold 10^8,000,000 below, which is a written proof.\n"
      "**In Lean from 10^5,592,406 + 1 (2026-12-15; package `F12C/conj12c/`; audited).** `F12C.conj12_ge`: for every\n"
      "e ≥ 5,592,406 the statement of `F12B.conj12_large` with 10^e + 1 ≤ b in place of 10^(10⁹) + 1 ≤ b. It is not a\n"
      "formalisation of the contributed lower threshold below (which uses a different estimate and stays a written proof);\n"
      "it is the Lean proof above re-run with two changes designed here (a Frequency lemma with a tightening step and a binary\n"
      "obstruction with separate parameters, under one scale). There is no written proof at this threshold: the Lean theorem\n"
      "is the statement. Eight modules, 2,431 lines, no `sorry`, standard axioms only; the design was refereed on paper (all\n"
      "39 statements sound, 2.39 million exact ledger checks). An independent audit (`F12C/conj12c/AUDIT.md`) rebuilt it,\n"
      "found it token for token the statement above with the new threshold, and compiled that `conj12` reduces to the bases\n"
      "2 ≤ b ≤ 10^5,592,406; `conj12` itself is not proved. The auditor observes, with its own compiled lemma as the only\n"
      "support, that the package's lemmas would reach about 10^5,050,445 (the stated bound uses a crude estimate); the claim\n"
      "stays 10^5,592,406 + 1.","fd2")
s=rowsub(s,"| 12 | roots made of two constant runs |",[
 ("open; **reduced to finitely many bases**: none with b − 1 ≥ 10^8,000,000 (contributed written proof, checked three times; for every b ≥ 10^(10⁹) + 1 also in Lean, audited, `F12B/`);",
  "open; **reduced to finitely many bases**: none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`), and with b − 1 ≥ 10^8,000,000 an explicit deficit (contributed written proof, checked three times);"),
 ("and for every b ≥ 10^(10⁹) + 1 (`F12B/`);","and for every b ≥ 10^5,592,406 + 1 (`F12C/`; first 10^(10⁹) + 1, `F12B/`);")],"fd3")
s=sub(s,"bases: none with b − 1 ≥ 10^8,000,000 (contributed proofs: 10^(10⁹), checked twice, then 10^8,000,000 with an explicit\ndeficit, checked three times),",
      "bases: none with b ≥ 10^5,592,406 + 1 (Lean, audited, `F12C/`; in writing 10^(10⁹), checked twice, then 10^8,000,000 with an\nexplicit deficit, checked three times),","fd4")
s=sub(s,"complete proof needs the whole finite range below 10^8,000,000:","complete proof needs the whole finite range below 10^5,592,406:","fd5")
s=sub(s,"- **`conj12`** is not proved. In Lean, audited: `F12.conj12_prime` (b ≥ 2²⁴ with b − 1 prime) and `F12B.conj12_above`\n  (every b ≥ 10^(10⁹) + 1; 2026-12-15); with the latter, `conj12` reduces in Lean to the bases 2 ≤ b ≤ 10^(10⁹)\n  (`audit_conj12_reduction`, `F12B/conj12b/audit/Audit.lean`).",
      "- **`conj12`** is not proved. In Lean, audited: `F12.conj12_prime` (b ≥ 2²⁴ with b − 1 prime), `F12B.conj12_above`\n  (every b ≥ 10^(10⁹) + 1) and `F12C.conj12_ge` (every b ≥ 10^5,592,406 + 1; 2026-12-15); with the last, `conj12` reduces in\n  Lean to the bases 2 ≤ b ≤ 10^5,592,406 (`audit_conj12_reduction`, `F12C/conj12c/audit/Audit.lean`).","fd6")
s=sub(s,"`F12/conj12p/` and `F12B/conj12b/` hold the constructive conjecture 6","`F12/conj12p/`, `F12B/conj12b/` and `F12C/conj12c/` hold the constructive conjecture 6","fd7")
s=sub(s,"and conjecture 12 for prime b − 1 with b ≥ 2²⁴ and for every b ≥ 10^(10⁹) + 1;","and conjecture 12 for prime b − 1 with b ≥ 2²⁴ and for every b ≥ 10^(10⁹) + 1, then 10^5,592,406 + 1;","fd8")
s=s.replace("build notes for all fifteen packages are in `CONTRIBUTING.md`.","build notes for all seventeen packages are in `CONTRIBUTING.md`.",1)
s=s.replace("C5.6, C12.23,","C5.6, C12.23, C12.24,",1)
W(f,s)

# DAN12 README
f="DAN12/README.md"; s=R(f)
s=sub(s,"**C12.22 (2026-12-15, Lean, audited):","**C12.24 (2026-12-15, Lean, audited): `F12C.conj12_ge`, no nice two-run root for every b ≥ 10^5,592,406 + 1 (a re-run of C12.22 with two changes; not a formalisation of C12.19; `conj12` reduced in Lean to 2 ≤ b ≤ 10^5,592,406).** **C12.22 (2026-12-15, Lean, audited; superseded in range by C12.24):","d1")
s=sub(s,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C12.24 recorded**: #12 in Lean for every b ≥ 10^5,592,406 + 1 (F12C, audited); `conj12` reduced in Lean to 2 ≤ b ≤ 10^5,592,406.\n","d2")
W(f,s)

# PUBLIC README
f="PUBLIC/README.md"; s=R(f)
s=rowsub(s,"| 12 |",[
 ("**open; reduced to finitely many bases:** none with b − 1 ≥ 10^8,000,000 (contributed proof, checked three times; there D ≤ (1 − 10^(−700,000))·b); in Lean for every b ≥ 10^(10⁹) + 1 (audited; formalises the contributed bound), and at most",
  "**open; reduced to finitely many bases:** none with b ≥ 10^5,592,406 + 1 (Lean, audited); for b − 1 ≥ 10^8,000,000 moreover D ≤ (1 − 10^(−700,000))·b (contributed proof, checked three times); and at most"),
 ("Lean (prime b − 1, b ≥ 2²⁴; every b ≥ 10^(10⁹) + 1), audited;","Lean (prime b − 1, b ≥ 2²⁴; every b ≥ 10^5,592,406 + 1), audited;"),
 ("[`F12B/`](F12B/), ","[`F12C/`](F12C/), [`F12B/`](F12B/), ")],"r1")
s=sub(s,"| `F12/`, `F12B/` | conjecture 12 in Lean: prime b − 1 with b ≥ 2²⁴ (`conj12p`) and every b ≥ 10^(10⁹) + 1 (`conj12b`), each with `AUDIT.md` |",
      "| `F12/`, `F12B/`, `F12C/` | conjecture 12 in Lean: prime b − 1 with b ≥ 2²⁴ (`conj12p`), every b ≥ 10^(10⁹) + 1 (`conj12b`) and every b ≥ 10^5,592,406 + 1 (`conj12c`), each with `AUDIT.md` |","r2")
s=sub(s,"`F12/conj12p`, `F12B/conj12b`); their requirements","`F12/conj12p`, `F12B/conj12b`, `F12C/conj12c`); their requirements","r3")
s=sub(s,"- **Lean:** sixteen packages (","- **Lean:** seventeen packages (","r4")
W(f,s)

# OPEN
f="PUBLIC/OPEN.md"; s=R(f)
s=sub(s,"- **(d) Three Lean designs, under way here; ask before working on any of them:** the contributed lower threshold of\n  conjecture 12 (C12.19; item 2(j)); the pinned RAM statement of conjecture 6 restricted to k ≥ 36; the Lean extension\n  of the constructive form to k = 29–35 (the two Lean items of 2(b)).",
      "- **(d) A Lean design under way here; ask before working on it:** the pinned RAM statement of conjecture 6 restricted\n  to k ≥ 36 (an item of 2(b)). The Lean extension of the constructive form to k = 29–35 (the other Lean item of 2(b)) is\n  not started.","o1")
s=sub(s,"- **(j) Conjecture 12, the lower threshold in Lean: claimed here (a design is under way, section 1(d)).** A Lean formalisation of C12.19 (b − 1 ≥ 10^8,000,000,\n  `contrib/lumen/c12-density/`). The Lean proof done here (`F12B/`, `EXPERIMENTS.md` C12.22) has the threshold 10^(10⁹) + 1,\n  the proof of pull request 4.",
      "- **(j) Conjecture 12 in Lean, beyond C12.24.** Done here: every b ≥ 10^5,592,406 + 1 (`F12C/`, `EXPERIMENTS.md` C12.24).\n  Open and unclaimed: (1) a Lean statement and proof of the contributed deficit theorem C12.19 (D ≤ (1 − 10^(−700,000))·b\n  for b − 1 ≥ 10^8,000,000; `contrib/lumen/c12-density/`), which the Lean proof does not give; (2) a lower Lean\n  threshold: by the auditor's observation the exact limit of this proof is about 10^5,050,445 (`F12C/conj12c/AUDIT.md`);\n  anything below needs a new idea.","o2")
s=sub(s,"and 10^8,000,000, the contributed bound),","and 10^5,592,406, the Lean bound),","o3")
s=s.replace("claimed here (designs under way, section 1(d)): the admissible k = 29–35","claimed here in part (section 1(d): the RAM statement; the k = 29–35 extension not started): the admissible k = 29–35",1)
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
W(f,s)

# CONTRIBUTING
f="PUBLIC/CONTRIBUTING.md"; s=R(f)
s=sub(s,"Requirements, the same for all sixteen packages:","Requirements, the same for all seventeen packages:","c1")
s=sub(s,"ln -s ../F12/conj12p F12B/conj12p\n","ln -s ../F12/conj12p F12B/conj12p\nln -s ../LEANC/weyl-top F12C/weyl-top\nln -s ../F12/conj12p F12C/conj12p\nln -s ../F12B/conj12b F12C/conj12b\n","c2")
s=sub(s,"- `F12B/conj12b`: `weyl-top`, `conj12p` (the latter's own `../weyl-top` resolves through `F12/weyl-top`).\n",
      "- `F12B/conj12b`: `weyl-top`, `conj12p` (the latter's own `../weyl-top` resolves through `F12/weyl-top`).\n- `F12C/conj12c`: `weyl-top`, `conj12p`, `conj12b` (whose own `../` paths resolve through the `F12B/` links).\n","c3")
s=sub(s,"(statements with `sorry`; not among the sixteen above)","(statements with `sorry`; not among the seventeen above)","c4")
W(f,s)

# publish.py
f="PUBLIC/publish.py"; s=R(f)
s=sub(s,'"C5.6", "C12.23",','"C5.6", "C12.23", "C12.24",',"p1")
s=sub(s,'    ("F12B", "F12B"),','    ("F12C", "F12C"),   # Lean from 10^5,592,406 + 1 (C12.24); without scratch-12c-snapshot, BRIEF-LEG.md, ASSESSMENT.md (internal planning): EXCLUDE_PREFIXES\n    ("F12B", "F12B"),',"p2")
s=sub(s,'"F12B/scratch-12b-snapshot/", "F12B/BRIEF-LEG.md",','"F12B/scratch-12b-snapshot/", "F12B/BRIEF-LEG.md",\n                    "F12C/scratch-12c-snapshot/", "F12C/BRIEF-LEG.md", "F12C/ASSESSMENT.md",',"p3")
s=sub(s,'"F5B/conj5b/lake-manifest.json", "F5B/conj5b/lean-toolchain", "F5B/conj5b/audit/Audit.lean")',
      '"F5B/conj5b/lake-manifest.json", "F5B/conj5b/lean-toolchain", "F5B/conj5b/audit/Audit.lean",\n                         "F12C/conj12c/F12C/", "F12C/conj12c/F12C.lean", "F12C/conj12c/Check.lean", "F12C/conj12c/lakefile.toml",\n                         "F12C/conj12c/lake-manifest.json", "F12C/conj12c/lean-toolchain", "F12C/conj12c/audit/Audit.lean")',"p4")
W(f,s)
print("ok",NOW)
