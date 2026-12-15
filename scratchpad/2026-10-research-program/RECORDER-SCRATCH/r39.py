import sys,re,subprocess
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
NOW=subprocess.run(["date","-u","+%H:%M"],capture_output=True,text=True).stdout.strip()
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:90]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)
def prepend_after_title(f, note):
    p=P+f; s=open(p,encoding="utf-8").read()
    i=s.index("\n")+1
    s=s[:i]+"\n"+note+"\n"+s[i:]; open(p,"w",encoding="utf-8").write(s)

# ---- proof corrections ----
f="PUSH24/XII2/PROOF3.md"
rep(f,"   G/8 − (e₀ + s′)(1 + 1/m) − s′/(2m) ≥ s′(s′ − 12)/8 + e₀(s′/4 − 1) − (e₀ + 2s′)/m > 0.",
      "   G/8 − (e₀ + s′)(1 + 1/m) − s′/(2m) ≥ s′(s′ − 12)/8 + e₀(s′/4 − 1) − (e₀ + 2s′)/m > 0\n   (the last term is small: e₀ ≤ s′ and 3s′² ≤ 4m/|τ| ≤ 4m give 3s′/m ≤ 3√(4/(3m)) < 0.5 for m ≥ 50).")
rep(f,"*Proof.* [C12] covers b ≤ 100,000, and b = 100,001 ≡ 1 (mod 5). Both digits",
      "*Proof.* [C12] covers b ≤ 100,000; for b = 100,001, m = 100,000 has 3 ∤ m, so G3(m) is empty (the first base above\n100,000 with 3 ∥ m is 100,003, M = 33,334). Both digits")
prepend_after_title(f,f"*Corrections 2026-12-15 {NOW} UTC, from the second reading `READING-B-M3.md` (proved as stated, no gap; three slips).\nNothing used elsewhere changes. (1) Lemma E′_τ step 3: the line that makes the last term small is added. (2) The proof\nof Theorem M3 no longer cites \"b = 100,001 ≡ 1 (mod 5)\": that base has 3 ∤ m, so G3 is empty there. (3) The measured\ncount of 66 end-passing G3–G3 pairs (§2) is right: `check3.out` part M reports 68 because it counts the `PAIR` lines\nof every `kt3*.out` file, and the pairs at b = 14,164 and b = 14,980 appear in both `kt3_12001_20000.out` and\n`kt3_g3_12001_20000.out` (overlapping chunks); 66 are distinct.*")

f="PUSH24/XII2/PROOF4.md"
rep(f,"- w = λ(2D) = (6M₃ + 2)/(HM₃) ≤ 6.001/H ≤ 0.2401.",
      "- w = λ(2D) = (6M₃ + 2)/(HM₃) = (6 + 2/M₃)/H ≤ (6 + 2/1,775)/25 < 0.2401 (M₃ = DH ≥ 71·25 = 1,775).")
prepend_after_title(f,f"*Correction 2026-12-15 {NOW} UTC, from the second reading `READING-B-M4.md` (proved as stated, no gap; one slip): in\n\"T3 holds for D ≥ 71, H ≥ 25\", the step \"w ≤ 6.001/H\" needed M₃ ≥ 2,000 while the lemma's hypotheses allow\nM₃ ≥ 1,775; the bound w < 0.2401 is now derived directly for M₃ ≥ 1,775. The bound and everything after it are\nunchanged.*")

f="C6M/PROOF.md"
rep(f,"π/(4(6 − π²/4)) = 0.22231… *Proof.*","π/(4(6 − π²/4)) = 0.22233… *Proof.*")
s=open(P+f,encoding="utf-8").read()
a="Note added 2026-12-14 13:35 UTC.*"
assert s.count(a)==1
s=s.replace(a,a+f"\n\n*Correction 2026-12-15 {NOW} UTC, from the third reading `CHECK-C.md` (proved as stated; one slip, also noted in\n`CHECK-B.md`): the decimal value of π/(4(6 − π²/4)) in Lemma 5.1 is 0.22233…, not 0.22231…. The computations use the\nexact expression; nothing else changes.*",1)
open(P+f,"w",encoding="utf-8").write(s)

f="PUSH24/CLT/PROOF.md"
prepend_after_title(f,f"*Note 2026-12-15 {NOW} UTC: a second reading (`CHECK-B.md`) found the proof as stated, with no gap; its one slip, that\nLemma 12's coefficient 2.42 could be 1.02, is already stated in the text. The coefficient 2.42 is kept, because the\nerror budget of §4 is computed with it; nothing changes.*")

# ---- EXPERIMENTS ----
f="EXPERIMENTS.md"
e=open(P+f,encoding="utf-8").read()
def add_end(e, head, line):
    i=e.index(head); j=e.index("\n## ",i+3)+1
    return e[:j-1]+line+"\n"+e[j-1:]
e=add_end(e,"## C6M.1 ",f"- **Third reading** (2026-12-15, `C6M/CHECK-C.md`; the referee's returned text, recorded by the director; no comparison with\n  the earlier reports): proved as stated; one slip (the decimal 0.22233 of π/(4(6 − π²/4)), corrected in `PROOF.md`).\n  Label: checked three times.\n")
e=add_end(e,"## C12.5 ",f"- **Second reading** (2026-12-15, `PUSH24/XII2/READING-B-M4.md`; the referee's returned text, recorded by the director;\n  no comparison with `CHECK4.md`): MixGF proved as stated, no gap; one slip (the step w ≤ 6.001/H needs M₃ ≥ 2,000;\n  corrected in `PROOF4.md`, nothing downstream changes). Label: checked twice.\n")
e=add_end(e,"## C12.4 ",f"- **Second reading of Theorem M3** (2026-12-15, `PUSH24/XII2/READING-B-M3.md`): proved as stated, no gap; three slips,\n  corrected in `PROOF3.md` with a dated note (the measured count 66 is right; `check3.out` double-counts two pairs from\n  overlapping output files). Label for M3: checked twice; the G4′ part of this entry stays checked once.\n")
e=add_end(e,"## CLT.1 ",f"- **Second reading** (2026-12-15, `PUSH24/CLT/CHECK-B.md`): proved as stated, no gap; one harmless slip (Lemma 12's\n  coefficient 2.42 could be 1.02; already said in the text, kept). Label: checked twice.\n")
C6W3=f"""## C6W.3 Conjecture 6, constructive form: kernel-checked witnesses at k = 3, 5, 6, 7, 13 against the pinned definitions, in Lean and audited (2026-12-15, audit passed 03:02 UTC; ivory and eventeo; `F6W/`)

- **Statements** (`F6W/conj6w/`, one per base): `F6W.witness_k : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 *
  Niceness.distinctLetters (2^k) n` for k = 3, 5, 6, 7, 13; D = 6, 26, 49, 97, 6,152. Concrete checks by
  `decide +kernel`, no `native_decide`; axioms `propext`, `Classical.choice`, `Quot.sound` only. The contributor
  Lumen's `Witness.lean` and `AtPin.lean` (C6W.2) are imported verbatim, with credit.
- **Audit** (`F6W/conj6w/AUDIT.md`, passed 03:02 UTC): rebuilt on a separate checkout, every exit 0, no `sorry`; the
  pinned statement files and the contributed files hash-identical to the references; each root, its membership in I_b
  and its D reproduced by the auditor's own exact code.
- **What it is not:** five existence statements at five bases; not `conj6constructive` (no program, no cost bound).
- **State:** with C6W.2 (k = 9, 10) and C6A.2 (every k ≥ 36 with 4 ∤ k), the witness statement is in Lean for
  k ∈ {{3, 5, 6, 7, 9, 10, 13}} and every k ≥ 36 with 4 ∤ k.
- **Trust:** Lean, audited once.

"""
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
assert e.count(hdr)==1
e=e.replace(hdr,hdr+C6W3)
open(P+f,"w",encoding="utf-8").write(e)

# ---- FOR-DAN ----
f="DAN12/FOR-DAN.md"
rep(f,"- **The central limit theorem (written proof, checked once, 2026-12-12; not in Lean;",
      "- **The central limit theorem (written proof, checked twice (second reading 2026-12-15), 2026-12-12; not in Lean;")
rep(f,"**Theorem M3 and the g = 4 digits outside F(m) (written proofs, checked once, 2026-12-12; not in Lean; they rely on",
      "**Theorem M3 and the g = 4 digits outside F(m) (written proofs, checked once; M3 checked twice since 2026-12-15, slips\ncorrected in `PROOF3.md`; 2026-12-12; not in Lean; they rely on")
rep(f,"**Theorem MixGF (written proof, checked once, 2026-12-12; not in Lean; it relies on",
      "**Theorem MixGF (written proof, checked twice (second reading 2026-12-15), 2026-12-12; not in Lean; it relies on")
rep(f,"**The constructive form when 2ᵏ − 1 is prime: a theorem (written proof citing the Weil bound, checked twice; four",
      "**The constructive form when 2ᵏ − 1 is prime: a theorem (written proof citing the Weil bound, checked three times; four")
rep(f,"  `F6A.conj6_constructive`, which does not imply `conj6constructive`) with witnesses at k = 3, 5, 6, 7, 9, 10, 18, 21, 22, 23, 25, 26, and not settled at\n  k = 11, 14, 15.",
      "  `F6A.conj6_constructive`, which does not imply `conj6constructive`) with witnesses at k = 3, 5, 6, 7, 9, 10, 18, 21, 22, 23, 25, 26, and not settled at\n  k = 11, 14, 15. The witness statement `∃ n ∈ I (2^k), 3·2^k ≤ 4·distinctLetters (2^k) n` is in Lean (kernel-checked,\n  audited) for k = 3, 5, 6, 7, 13 (`F6W/`, 2026-12-15) and 9, 10 (contributed), and for every k ≥ 36 with 4 ∤ k (`F6A/`).")
s=open(P+f,encoding="utf-8").read()
a="with no structural proof. The statement restricted to k ≥ 36"
assert s.count(a)==1
i=s.index(a); j=s.index("\n\n",i)
s=s[:j]+"\n\n**Kernel-checked witnesses at k = 3, 5, 6, 7, 13 (in Lean, audited, 2026-12-15; `F6W/`).** For each of these k,\n`∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n`, proved by `decide +kernel` (no\n`native_decide`) against the pinned definitions, standard axioms only (D = 6, 26, 49, 97, 6,152); the contributor's\n`Witness.lean` and `AtPin.lean` are imported verbatim. An independent audit rebuilt it and reproduced every root and\ncount. These are existence statements at five bases, not `conj6constructive`."+s[j:]
s=s.replace("C12.21, C12.22,","C12.21, C12.22, C6W.3,",1)
open(P+f,"w",encoding="utf-8").write(s)

# ---- DAN12 README ----
f="DAN12/README.md"
rep(f,"**C6W.2 (contributed by Lumen, verified here; Lean files checked here, standard axioms):",
      "**C6W.3 (2026-12-15, Lean, audited): kernel-checked witnesses at k = 3, 5, 6, 7, 13 (`F6W/`).** **C6W.2 (contributed by Lumen, verified here; Lean files checked here, standard axioms):")
rep(f,"Log (newest first):\n",f"Log (newest first):\n- 2026-12-15 {NOW} UTC: **C6W.3 recorded** (Lean witnesses k = 3, 5, 6, 7, 13, audited); second readings of MixGF, M3, the CLT and a third of C6M (all proved as stated; slips corrected with dated notes).\n")

# ---- PUBLIC README ----
f="PUBLIC/README.md"
s=open(P+f,encoding="utf-8").read()
l6=[l for l in s.split("\n") if l.startswith("| 6 |")][0]
n6=l6.replace("witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26;","witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26 (in Lean for 3, 5, 6, 7, 9, 10, 13);",1)
assert n6!=l6
n6=n6.replace("Lean (existence; constructive for k ≥ 36, audited)","Lean (existence; constructive for k ≥ 36 and witnesses at k = 3, 5, 6, 7, 9, 10, 13, audited)",1)
n6=n6.replace("[`F6A/`](F6A/), ","[`F6A/`](F6A/), [`F6W/`](F6W/), ",1)
assert n6.count("F6W")==1 and "witnesses at k = 3, 5, 6, 7, 9, 10, 13, audited" in n6
s=s.replace(l6,n6)
l12=[l for l in s.split("\n") if l.startswith("| 12 |")][0]
n12=l12.replace("written proofs, checked twice (9·prime, 3·prime, the middle theorem) or once (the others;","written proofs, checked twice (9·prime, 3·prime, the middle theorem, M3, MixGF) or once (the others;",1)
assert n12!=l12; s=s.replace(l12,n12)
a="and convergence of every fixed moment: written proof, checked once, not in Lean"
assert s.count(a)==1; s=s.replace(a,"and convergence of every fixed moment: written proof, checked twice, not in Lean")
a="`F5/conj5/` or `F12B/conj12b/` (for its `../` paths see"
assert s.count(a)==1; s=s.replace(a,"`F5/conj5/`, `F6W/conj6w/` (built file by file with its `build.sh`) or `F12B/conj12b/` (for its `../` paths see")
open(P+f,"w",encoding="utf-8").write(s)

# ---- OPEN ----
f="PUBLIC/OPEN.md"
rep(f,"compiles with `sorry`, reduced to one program fact, about 6 legs); kernel-checked witnesses for the small exponents\n  k = 3, 5, 6, 7, 13 against the pinned definitions (k = 9, 10 done, `contrib-checks/pr11/`).\n",
      "compiles with `sorry`, reduced to one program fact, about 6 legs). (Kernel-checked witnesses at k = 3, 5, 6, 7, 9, 10,\n  13 are done: `F6W/`, `contrib-checks/pr11/`.)\n")
rep(f,"- **(a) Third readings of the written proofs.** Checked twice: `C6A/`, `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n  `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`.",
      "- **(a) Third readings of the written proofs.** Checked three times: `C6M/`. Checked twice: `C6A/`, `PUSH24/XII8/`,\n  `PUSH24/XII9/`, `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`, `PUSH24/XII2/` (Theorems M3, MixGF), `PUSH24/CLT/`.")
rep(f,"Checked once: `PUSH24/XII2/` (Theorems M, M2, M3, MixGF), `PUSH24/XII5/`, `PUSH24/XII7/`,\n  `PUSH24/CLT/`.",
      "Checked once: `PUSH24/XII2/` (Theorems M, M2), `PUSH24/XII5/`, `PUSH24/XII7/`.")
s=open(P+f,encoding="utf-8").read()
s=re.sub(r"^Updated 20\d\d-\d\d-\d\d \d\d:\d\d UTC\.",f"Updated 2026-12-15 {NOW} UTC.",s,count=1,flags=re.M)
open(P+f,"w",encoding="utf-8").write(s)

# ---- CONTRIBUTING ----
f="PUBLIC/CONTRIBUTING.md"
rep(f,"Requirements, the same for all fourteen packages:","Requirements, the same for all fifteen packages:")
rep(f,"- `F6A/conj6a` (no local path:","- `F6W/conj6w` (no local path: its `lakefile.toml` requires only Mathlib `v4.36.0` and the conjectures repository at\n  `7eb2feab…`, as in `contrib-checks/pr11/`; it has no `lean_lib`: compile the files of `src/` one at a time in the\n  order of its `NOTES.md` with `lake env lean -o build/<m>.olean`, `build/` on `LEAN_PATH`, as its `build.sh` does);\n- `F6A/conj6a` (no local path:")
rep(f,"(statements with `sorry`; not among the fourteen above)","(statements with `sorry`; not among the fifteen above)")

# ---- publish.py ----
f="PUBLIC/publish.py"
rep(f,'"C12.22",','"C12.22", "C6W.3",')
rep(f,'    ("F6R", "F6R"),','    ("F6W", "F6W"),   # conj6w (with AUDIT.md, audit/) and work/\n    ("F6R", "F6R"),')
rep(f,'                         "F12B/conj12b/audit/Audit.lean")','                         "F12B/conj12b/audit/Audit.lean",\n                         "F6W/conj6w/src/", "F6W/conj6w/Check.lean", "F6W/conj6w/lakefile.toml", "F6W/conj6w/lake-manifest.json",\n                         "F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean")')
print("ok", NOW)
