import pathlib
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
def rep(p, old, new):
    t = (R/p).read_text(); assert t.count(old) == 1, (p, old[:80], t.count(old)); (R/p).write_text(t.replace(old, new))
E = "EXPERIMENTS.md"
rep(E, "Theorems MR and M hold at prime bases only (Theorem M for p ≤ 101, the\n"
       "  table's range); Lemma PC0,",
       "Theorems MR and M hold at prime bases only, and Theorem M only at a block\n"
       "  length s at which its conditions are checked by program: for p ≤ 101 at the s of the table, and for primes above 101 only\n"
       "  at the pinned block length (prime bases with e = 1 up to 3000); Lemma PC0,")
rep(E, "**Theorem M** (proved, both):\n"
       "  at a prime p ≤ 101 with K = 1000, for every s in the covered interval of the table, every (W\\*) rectangle has\n"
       "  |X||Y| ≤ 1000·b^(s+1/3), any fibres (Theorem SX up to M_SX, Theorem MR between, Theorem L of C4.17 from T₀ on; |Y| ≤ 2 trivially).\n",
       "**Theorem M** (proved, both):\n"
       "  at a prime p and a block length s at which the three ranges cover every |X| (B ≥ 171p, K³ ≥ 10376·c_p, M_SX ≥ lo, hi ≥ T₀),\n"
       "  with K = 1000, every (W\\*) rectangle has |X||Y| ≤ 1000·b^(s+1/3), any fibres (Theorem SX up to M_SX, Theorem MR between,\n"
       "  Theorem L of C4.17 from T₀ on). The conditions are checked by program: for p ≤ 101 at the s of the table, and at the pinned\n"
       "  parameters for the prime bases with e = 1 from 193 to 1753. The report's proof states the case |Y| ≤ 1 for p ≤ 101 ((p − 1)B ≤\n"
       "  1000·p^(1/3)·B); the auditor notes that it holds for every p ≤ 31,600, so also at those pinned bases.\n")
rep("PUBLIC/OPEN.md", "(C4.18; its constants are 16 to 80 times the exact maxima)", "(C4.18; its constants are 16 to 80 times the exact maxima at the tested small sets)")
print("ok")
