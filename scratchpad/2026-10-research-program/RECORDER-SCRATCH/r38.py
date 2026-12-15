import sys,re
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

C1222 = """## C12.22 Conjecture 12 for every base b ≥ 10^(10⁹) + 1, in Lean and audited: `F12B.conj12_large` (formalises the contributed explicit bound C12.17); `Niceness.conj12` itself is not proved (2026-12-14 21:43 – 2026-12-15 01:26 UTC; ivory and eventeo; `F12B/`)

```lean
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
```

and `conj12_above`, the pinned `Niceness.conj12` verbatim plus the one hypothesis `10 ^ (10 ^ 9) + 1 ≤ b`.

- **The package:** `F12B/conj12b/` (library `F12B`), 19 modules, 6,630 lines, integration head `83a5840`; every module
  exit 0, no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Lean v4.36.0, Mathlib v4.36.0, the
  conjectures repository pinned at `7eb2feab`, and the finished packages `LEANC/weyl-top` and `F12/conj12p` by path.
- **What it is:** a Lean proof of the contributed explicit bound C12.17. The mathematics is the contributor Lumen's
  (pull request 4, revised in pull request 9, read with the three referee reports of `contrib-checks/pr4/`); the
  contributor's `Chain.lean` and `Lift.lean` are in the package verbatim (one added credit line each). The Lean design
  (`F12B/BLUEPRINT-F12B.md`, constants re-derived, every statement compiled and tested on exact data first) was
  refereed (`F12B/REFEREE.md`, 23:39 UTC: all 47 statements in scope sound as stated, no statement wrong; two proof-route
  corrections). Proofs made here in twelve legs, 2026-12-14 23:17 to 2026-12-15 01:00 UTC; no statement of the design
  changed, no hypothesis added. Only `set_option maxHeartbeats` in two places (an elaboration limit).
- **The audit** (`F12B/conj12b/AUDIT.md`, 2026-12-15 01:03–01:26 UTC, evidence `audit/`): passed. Rebuilt on a separate
  checkout from the mirror (= integration head byte for byte), every exit 0; pinned statement files hash-identical
  to the reference copies; path dependencies byte-identical to the audited `LEANC/weyl-top/` and `F12/conj12p/`;
  keyword scan with only harmless hits; 1,030 constants, none outside `F12B` and `Lumen`. Statement audit against
  `Niceness.conj12` clause by clause: **`Niceness.conj12` is NOT proved**; the package proves it for b ≥ 10^(10⁹) + 1,
  and the auditor's `audit_conj12_reduction` (in `audit/Audit.lean`, compiled, standard axioms) reduces conjecture 12
  to the bases 2 ≤ b ≤ 10^(10⁹). `core` also covers a = c, so the full written theorem holds in Lean
  (`audit_written_theorem`). Not vacuous: an instance of the hypotheses at b = 10^(10⁹) + 1 (`audit_instance`); 69 in
  base 10 is consistent (below the threshold). The numeral `10 ^ (10 ^ 9)` is never evaluated. **Not checked:** the
  proof bodies were not read by the auditor (the kernel checks them); `BinData`'s fields compatible on paper only.
- **What it is not:** it does not cover the lower threshold of C12.19 (b − 1 ≥ 10^8,000,000), which stays a written
  proof checked twice (open item `OPEN.md` 2(j)).
- **Trust:** Lean, audited once. No human has read it.

"""
f="EXPERIMENTS.md"
s=open(P+f,encoding="utf-8").read()
i=s.index("## F12B.0 "); j=s.index("## C6R.1 ")
s=s[:i]+"## F12B.0 Conjecture 12 for every base b ≥ 10^(10⁹) + 1 in Lean: design and skeleton (state entry of 2026-12-14 23:17 UTC; superseded)\n\n- The design, skeleton and legs recorded here as work in progress were finished and audited: see **C12.22**.\n\n"+s[j:]
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
assert s.count(hdr)==1
s=s.replace(hdr,hdr+C1222)
open(P+f,"w",encoding="utf-8").write(s)

# FOR-DAN
f="DAN12/FOR-DAN.md"
rep(f,"b − 1 ≥ 10^(10⁹) (`contrib/lumen/c12-effective/`), so conjecture 12 is reduced to finitely many bases and stays open;",
      "b − 1 ≥ 10^(10⁹) (`contrib/lumen/c12-effective/`; in Lean and audited since 2026-12-15, `F12B/`), so conjecture 12 is reduced to finitely many bases and stays open;")
LEANP=("a formaliser should use the revised text.\n"
"**In Lean, audited (2026-12-15; package `F12B/conj12b/`).** `F12B.conj12_large`: for every b ≥ 10^(10⁹) + 1, u, v ≥ 1,\n"
"a ≠ c, a ≠ 0, a, c < b, if `Nat.digits b n = List.replicate v c ++ List.replicate u a` then n is not nice; and\n"
"`conj12_above`, the repository's `Niceness.conj12` verbatim plus the hypothesis `10 ^ (10 ^ 9) + 1 ≤ b`. Nineteen\n"
"modules, 6,630 lines, no `sorry`, standard axioms only; the contributor's `Chain.lean` and `Lift.lean` are in it\n"
"verbatim; the design was refereed (no statement wrong) and the proofs were made here in twelve legs, with no\n"
"statement changed and no hypothesis added. An independent audit (`F12B/conj12b/AUDIT.md`) rebuilt it on a separate\n"
"checkout and compared the statements with `Niceness.conj12` clause by clause: **`conj12` itself is not proved**; the\n"
"auditor proved in Lean that it reduces to the bases 2 ≤ b ≤ 10^(10⁹), and that the package also gives the written\n"
"theorem with a = c allowed. The proof bodies were not read by the auditor (the kernel checks them). It does not cover\n"
"the lower threshold 10^8,000,000 below, which is a written proof.\n")
rep(f,"a formaliser should use the revised text.\n",LEANP)
rep(f,"  k = 11, 14, 15.\n- **`conj5`** is proved in Lean since 2026-12-12",
      "  k = 11, 14, 15.\n- **`conj12`** is not proved. In Lean, audited: `F12.conj12_prime` (b ≥ 2²⁴ with b − 1 prime) and `F12B.conj12_above`\n  (every b ≥ 10^(10⁹) + 1; 2026-12-15); with the latter, `conj12` reduces in Lean to the bases 2 ≤ b ≤ 10^(10⁹)\n  (`audit_conj12_reduction`, `F12B/conj12b/audit/Audit.lean`).\n- **`conj5`** is proved in Lean since 2026-12-12")
s=open(P+f,encoding="utf-8").read()
s=s.replace("C12.19, C12.20, C12.21,","C12.19, C12.20, C12.21, C12.22,",1)
open(P+f,"w",encoding="utf-8").write(s)

# DAN12 README
f="DAN12/README.md"
rep(f,"**C12.19 (contributed by Lumen, checked twice):",
      "**C12.22 (2026-12-15, Lean, audited): `F12B.conj12_large`, no nice two-run root for every b ≥ 10^(10⁹) + 1 (formalises C12.17; `conj12` itself not proved, reduced in Lean to 2 ≤ b ≤ 10^(10⁹)).** **C12.19 (contributed by Lumen, checked twice):")

# PUBLIC README
f="PUBLIC/README.md"
rep(f,"none with b − 1 ≥ 10^8,000,000 (contributed proof, checked twice; there D ≤ (1 − 10^(−700,000))·b), and at most",
      "none with b − 1 ≥ 10^8,000,000 (contributed proof, checked twice; there D ≤ (1 − 10^(−700,000))·b); in Lean for every b ≥ 10^(10⁹) + 1 (audited; formalises the contributed bound), and at most")
rep(f,"Lean (prime b − 1, b ≥ 2²⁴); written proofs, checked twice (9·prime",
      "Lean (prime b − 1, b ≥ 2²⁴; every b ≥ 10^(10⁹) + 1), audited; written proofs, checked twice (9·prime")
s=open(P+f,encoding="utf-8").read()
line=[l for l in s.split("\n") if l.startswith("| 12 |")][0]
assert "[`C12/`](C12/), " in line
newline=line.replace("[`C12/`](C12/), ","[`C12/`](C12/), [`F12B/`](F12B/), ",1)
s=s.replace(line,newline)
rep_old="`PUSH24/E/edge/`, `PUSH24/V/knice/` or `F5/conj5/`\n"
assert s.count(rep_old)==1
s=s.replace(rep_old,"`PUSH24/E/edge/`, `PUSH24/V/knice/`, `F5/conj5/` or `F12B/conj12b/` (for its `../` paths see\n  [`CONTRIBUTING.md`](CONTRIBUTING.md))\n")
open(P+f,"w",encoding="utf-8").write(s)

# OPEN
f="PUBLIC/OPEN.md"
s=open(P+f,encoding="utf-8").read()
i=s.index("- **Conjecture 12, the explicit bound in Lean.**"); j=s.index("- **(a) Conjecture 12, b − 1 = 3·prime.**")
s=s[:i]+s[j:]
s=s.replace("The formalisation in progress here (section 1) keeps its target 10^(10⁹) + 1, the\n  proof of pull request 4.",
            "The Lean proof done here (`F12B/`, `EXPERIMENTS.md` C12.22) has the threshold 10^(10⁹) + 1,\n  the proof of pull request 4.",1)
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.","Updated 2026-12-15 HHMM UTC.",s,count=1,flags=re.M)
open(P+f,"w",encoding="utf-8").write(s)

# CONTRIBUTING
f="PUBLIC/CONTRIBUTING.md"
rep(f,"Requirements, the same for all thirteen packages:","Requirements, the same for all fourteen packages:")
rep(f,"ln -s ../L/ladder PUSH24/V/ladder\n```","ln -s ../L/ladder PUSH24/V/ladder\nln -s ../LEANC/weyl-top F12B/weyl-top\nln -s ../F12/conj12p F12B/conj12p\n```")
rep(f,"- `F12/conj12p`: `weyl-top`.\n","- `F12/conj12p`: `weyl-top`.\n- `F12B/conj12b`: `weyl-top`, `conj12p` (the latter's own `../weyl-top` resolves through `F12/weyl-top`).\n")
rep(f,"**Unfinished (statements with `sorry`; not among the thirteen above):** `F12B/conj12b` (in progress; needs\n`../weyl-top` and `../conj12p`: `ln -s ../LEANC/weyl-top F12B/weyl-top` and `ln -s ../F12/conj12p F12B/conj12p`) and\n`F6R/lean`",
      "**Unfinished (statements with `sorry`; not among the fourteen above):** `F6R/lean`")

# publish.py
f="PUBLIC/publish.py"
rep(f,'"C12.19", "C12.20", "C12.21",','"C12.19", "C12.20", "C12.21", "C12.22",')
rep(f,'    ("F12B", "F12B"),   # IN PROGRESS (statements with sorry); without scratch-12b-snapshot, BRIEF-LEG.md, referee: EXCLUDE_PREFIXES\n',
      '    ("F12B", "F12B"),   # finished and audited (C12.22); incl. REFEREE.md, referee/, conj12b/AUDIT.md and audit/; without scratch-12b-snapshot, BRIEF-LEG.md: EXCLUDE_PREFIXES\n')
rep(f,'"F12B/scratch-12b-snapshot/", "F12B/BRIEF-LEG.md", "F12B/referee/")','"F12B/scratch-12b-snapshot/", "F12B/BRIEF-LEG.md")')
rep(f,'"F12B/conj12b/lake-manifest.json", "F12B/conj12b/lean-toolchain")','"F12B/conj12b/lake-manifest.json", "F12B/conj12b/lean-toolchain",\n                         "F12B/conj12b/audit/Audit.lean")')
print("ok")
