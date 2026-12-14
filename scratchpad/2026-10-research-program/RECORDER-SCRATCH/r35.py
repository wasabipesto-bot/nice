import sys
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:80]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

E="""## C6W.2 Conjecture 6, constructive form: two more contributed witnesses (k = 9, 10), verified here; best known lower bounds at k = 11, 14, 15 (2026-12-14, verified 22:55 UTC; `contrib/lumen/c6-perturb/`)

- **The witnesses** (contributed by Lumen, pull request 11, issue 7; `contrib/lumen/c6-perturb/NOTES.md`), b = 2ᵏ:
  - k = 9, b = 512: n = 6·(b^103 − 1)/511 − 182 + 511²·(4b^59 − b^57 − 468), and a second root with the correction
    10b^58 + 2b² − 468 in place of 4b^59 − b^57 − 468;
  - k = 10, b = 1024: n = (1236·b^204 − 13378)/23 + 23²·(973b^120 + 9b^175 − 5b^110 − 6b^119 − b^121 − 5b^108 − 5b^176).
    It starts from the row `C6C/variant-1214/out/k10_F.json` of the stand-in run C6C.3, with a sparse correction (the
    contributor says so).
- **Verified here** by the director directly from the formulas with separate exact integer code (22:55 UTC): both
  k = 9 roots have 0 < n < b^103, lengths 205 + 307 = 512 and D = 388 ≥ 384; the k = 10 root has 0 < n < b^205,
  lengths 410 + 614 = 1024 and D = 769 ≥ 768. No contributed code was run for this.
- **Lean:** the contribution has Lean files said to prove these by kernel reduction against the pinned definitions;
  they are being compiled here and are **not yet confirmed**.
- **Lower bounds, below target** (reported by the contribution; a recomputation here is in progress): k = 11: D = 1,500
  of 1,536 (0.7324·b); k = 14: 11,260 of 12,288 (0.6873·b); k = 15: 22,208 of 24,576 (0.6777·b). They are lower bounds
  on the best D, not evidence that 3b/4 is out of reach.
- **State:** the constructive form is proved for every k ≥ 27 with 4 ∤ k (in Lean for k ≥ 36) and for k = 13, 17, 19;
  witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26; **not settled: k = 11, 14, 15.**
- **Trust:** contributed witnesses, verified here by exact computation. Nothing about a uniform algorithm or running
  time. Contributed by Lumen.

"""
f="EXPERIMENTS.md"
hdr="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
rep(f,hdr,hdr+E)

f="DAN12/FOR-DAN.md"
rep(f,"k = 3, 5, 6, 7 and (contributed) 18, 21, 22, 23, 25, 26, not settled at k = 9, 10, 11, 14, 15;",
      "k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26, not settled at k = 11, 14, 15;")
rep(f,"with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) k = 18, 21, 22, 23, 25, 26; it is not settled at k = 9, 10, 11, 14, 15.",
      "with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) k = 9, 10, 18, 21, 22, 23, 25, 26; it is not settled at k = 11, 14, 15.")
rep(f,"with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) 18, 21, 22, 23, 25, 26, and not settled at k ∈ {9, 10, 11, 14, 15} |",
      "with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) 9, 10, 18, 21, 22, 23, 25, 26, and not settled at k ∈ {11, 14, 15} |")
rep(f,"and (contributed by Lumen) k = 18, 21, 22, 23, 25, 26; not settled: k ∈ {9, 10, 11, 14, 15} (claimed by the\ncontributor, issue 7).",
      "and (contributed by Lumen) k = 18, 21, 22, 23, 25, 26; not settled then: k ∈ {9, 10, 11, 14, 15} (claimed by the\ncontributor, issue 7; k = 9 and 10 are now settled, next paragraph but one).")
rep(f,"with witnesses at k = 3, 5, 6, 7, 18, 21, 22, 23, 25, 26, and not settled at\n  k = 9, 10, 11, 14, 15.",
      "with witnesses at k = 3, 5, 6, 7, 9, 10, 18, 21, 22, 23, 25, 26, and not settled at\n  k = 11, 14, 15.")
s=open(P+f,encoding="utf-8").read()
anchor="polynomial running time is\nnot formalised. No human has read it."
assert s.count(anchor)==1, s.count(anchor)
W=("\n\n**Two more contributed witnesses, verified here (contributed by Lumen, pull request 11, issue 7;\n"
"`contrib/lumen/c6-perturb/`; 2026-12-14).** For k = 9 (b = 512): n = 6·(b^103 − 1)/511 − 182 + 511²·(4b^59 − b^57 − 468),\n"
"and a second root with the correction 10b^58 + 2b² − 468; for k = 10 (b = 1024): n = (1236·b^204 − 13378)/23 +\n"
"23²·(973b^120 + 9b^175 − 5b^110 − 6b^119 − b^121 − 5b^108 − 5b^176), which starts from a row of our stand-in run\n"
"(`C6C/variant-1214/`) with a sparse correction (the contributor says so). Verified here from the formulas by separate\n"
"exact integer code: both k = 9 roots have 0 < n < b^103, lengths 205 + 307 = 512 and D = 388 ≥ 384; the k = 10 root\n"
"has 0 < n < b^205, lengths 410 + 614 = 1024 and D = 769 ≥ 768. The contribution also has Lean files said to prove\n"
"these by kernel reduction against the pinned definitions; they are being compiled here and are not yet confirmed. The\n"
"same contribution reports lower bounds below the target (a recomputation here is in progress): k = 11: D = 1,500 of\n"
"1,536; k = 14: 11,260 of 12,288; k = 15: 22,208 of 24,576. **The state:** the constructive form is proved for every\n"
"k ≥ 27 with 4 ∤ k (in Lean for k ≥ 36) and for k = 13, 17, 19; witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10,\n"
"18, 21, 22, 23, 25, 26; not settled: k = 11, 14, 15.")
s=s.replace(anchor,anchor+W)
s=s.replace("C6A.2, C6W.1, C6C.3,","C6A.2, C6W.1, C6W.2, C6C.3,",1)
open(P+f,"w",encoding="utf-8").write(s)

f="DAN12/README.md"
rep(f,"C6W.1 (contributed by Lumen, verified here): witnesses at k = 18, 21, 22, 23, 25, 26, so not settled only at k ∈ {9, 10, 11, 14, 15};",
      "C6W.1 (contributed by Lumen, verified here): witnesses at k = 18, 21, 22, 23, 25, 26; **C6W.2 (contributed by Lumen, verified here): witnesses at k = 9, 10, so not settled only at k ∈ {11, 14, 15}** (contributed lower bounds 0.7324, 0.6873, 0.6777);")
rep(f,"Log (newest first):\n","Log (newest first):\n- 2026-12-14 22:58 UTC: **C6W.2 recorded**: two contributed witnesses (Lumen, PR 11) at k = 9, 10, verified here by exact integers (Lean files not yet confirmed); #6 constructive form not settled only at k = 11, 14, 15.\n")

f="PUBLIC/README.md"
rep(f,"witnesses at k = 3, 5, 6, 7 and (contributed) 18, 21, 22, 23, 25, 26; not settled at k = 9, 10, 11, 14, 15",
      "witnesses at k = 3, 5, 6, 7 and (contributed) 9, 10, 18, 21, 22, 23, 25, 26; not settled at k = 11, 14, 15")
rep(f,"[`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/), [`contrib-checks/pr6/`](contrib-checks/pr6/) |",
      "[`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/), [`contrib-checks/pr6/`](contrib-checks/pr6/), [`contrib/lumen/c6-perturb/`](contrib/lumen/c6-perturb/) |")
rep(f,"conjecture 6, constructive form, witnesses at k = 18, 21, 22, 23, 25, 26\n(`contrib/lumen/c6-witnesses/`, verified here). All three contributed by Lumen.",
      "conjecture 6, constructive form, witnesses at k = 18, 21, 22, 23, 25, 26\n(`contrib/lumen/c6-witnesses/`, verified here) and at k = 9, 10 (`contrib/lumen/c6-perturb/`, verified here). All four contributed by Lumen.")

f="PUBLIC/OPEN.md"
rep(f,"- **(c) Conjecture 1.** The base-32 count","- **(d) Conjecture 12, an explicit deficit at an explicit lower threshold: claimed (issue 10, the contributor Lumen,\n  `contrib/lumen/c12-density`).** A quantitative strengthening of the two contributed theorems (`EXPERIMENTS.md` C12.17,\n  C12.18).\n- **(c) Conjecture 1.** The base-32 count")
# fix ordering: put (d) after (c)
s=open(P+f,encoding="utf-8").read()
i=s.index("- **(d) Conjecture 12, an explicit deficit"); j=s.index("- **(c) Conjecture 1.**")
dblock=s[i:j]; s=s[:i]+s[j:]
k=s.index("- **(c) Conjecture 1.**"); kend=s.index("\n",k)+1
s=s[:kend]+dblock+s[kend:]
open(P+f,"w",encoding="utf-8").write(s)
rep(f,"  C6W.1).\n",
      "  C6W.1).\n- **Conjecture 6, constructive form, two more witnesses** (contributed by Lumen, pull request 11, verified here by exact\n"
      "  integers): explicit roots at k = 9 (two roots, D = 388 ≥ 384) and k = 10 (D = 769 ≥ 768) (`contrib/lumen/c6-perturb/`;\n"
      "  `EXPERIMENTS.md` C6W.2). Its Lean files are being compiled here, not yet confirmed.\n"
      "- **Revised texts of the two contributed conjecture 12 proofs** (pull request 9) are in `contrib/lumen/c12-revisions/`,\n"
      "  under review here.\n")
rep(f,"- **(b) Conjecture 6, constructive form, five small k: claimed (issue 7, `contrib/lumen/c6-perturb`).** Proved for",
      "- **(b) Conjecture 6, constructive form, three small k (unclaimed).** Proved for")
rep(f,"6, 7 (`C6C/winners.out`) and 18, 21, 22, 23, 25, 26 (contributed, verified). Not settled: k ∈ {9, 10, 11, 14, 15}.\n  Best known D/b (measured): 9: 0.719; 10: 0.714 (`C6C/variant-1214/`); 11: 0.699; 14: 0.683; 15: 0.677 (sources: `C6C/`, `VIC2/`,\n  `EXPERIMENTS.md` C6C.2). A witness for each of these five k would complete the constructive form for the whole family.",
      "6, 7 (`C6C/winners.out`), 9, 10 (contributed, `contrib/lumen/c6-perturb/`) and 18, 21, 22, 23, 25, 26 (contributed,\n  verified). Not settled: k ∈ {11, 14, 15}. Best known D/b (contributed lower bounds, `contrib/lumen/c6-perturb/`; a\n  recomputation here is in progress): 11: 0.7324 (1,500 of 1,536); 14: 0.6873; 15: 0.6777. A witness for each of these\n  three k would complete the constructive form for the whole family.")
rep(f,"Updated 2026-12-14 22:21 UTC.","Updated 2026-12-14 22:58 UTC.")

f="PUBLIC/publish.py"
rep(f,'"C6A.2", "C6C.3",','"C6A.2", "C6C.3", "C6W.2",')
print("ok")
