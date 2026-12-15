import sys, pathlib
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def rep(p, old, new):
    t = files.get(p) or (R/p).read_text()
    assert t.count(old) == 1, (p, old[:60], t.count(old))
    files[p] = t.replace(old, new)
E = "EXPERIMENTS.md"
rep(E, """- **Trust:** Lean, audited once. No run of the program exists at any k ≥ 36, nor at any k ≡ 1 (mod 4) with s ≥ 1;
  for those the evidence is the kernel-checked proof alone.
""", """- **Trust:** Lean, audited once; the design refereed once (no wrong statement). Runs whose output equals the root
  exist at k = 14, 15, 18, 19 (auditor and referee, literal execution) and at k = 22, 23, 25, 26, 27 (referee, power
  loops by their exact closed form). **No run exists at any k ≥ 36**; there the evidence is the kernel-checked proof
  alone.
- **Addendum** (2026-12-15, design referee, `F6R/REFEREE.md`, code and outputs in `F6R/referee/`; finished about
  06:11 UTC): no statement of `F6R/BLUEPRINT-F6R.md` is wrong; every group sound as stated (the machine read
  literally against the pinned `Machine.lean`, the compiler and loop cost, the width rules, the seventeen fact lists
  including adversarial random memories with 0 failures, the cost sum 5173 + 17 = 5190, the sizes for 36 ≤ k ≤ 400,
  the final reduction). Its own interpreter (the three power loops replaced by their exact closed form with exact
  cost, equal to literal execution for k ≤ 19) gives output = `F6A.root k` at k = 14, 15, 18, 19, 22, 23, 26, 27 and,
  the first run at an exponent k ≡ 1 (mod 4) with s ≥ 1, at k = 25 (cost 1.130·10¹⁵ = 0.0402·k·b²); at k = 5, 9, 13,
  17, 21 and every k ≤ 11, s = 0 and the output differs from the root, as the auditor found; on inputs outside the
  family the program always halts. Not checked: any full run at k ≥ 29 (k = 29 would take about 17 hours). Slips,
  none changing a statement: `root_eq_hsum` carries a hypothesis 1 ≤ s it does not need (harmless in the proved
  Lean statement); `fst_fConsts` is a tautology (harmless); the blueprint's §0 lists too few k with s = 0 (s = 0 for
  every k ≤ 11 and k = 13, 17, 21); a test running loop 7 at k ≥ 38, k ≡ 2 (mod 4) will not finish. The last two
  have a dated note in the blueprint; no Lean file was edited.
""")
F = "DAN12/FOR-DAN.md"
rep(F, """No run exists at any k ≥ 36, nor at any k ≡ 1 (mod 4) with
s ≥ 1: there the evidence is the kernel-checked proof alone.""", """A design referee (`F6R/REFEREE.md`) found no wrong
statement; its runs, with the power loops in exact closed form, give the root also at k = 22, 23, 25, 26, 27 (k = 25
the first k ≡ 1 (mod 4) with s ≥ 1). No run exists at any k ≥ 36: there the evidence is the kernel-checked proof alone.""")
B = "F6R/BLUEPRINT-F6R.md"
rep(B, "in Lean (library `F6R`)\n\n", f"""in Lean (library `F6R`)\n\n**Note (2026-12-15 {ST} UTC, recorder, from `F6R/REFEREE.md` §(b)):** two slips in this text, neither changing a
statement. (1) §0 lists too few k with s = 0: `ss k = 0` for every k ≤ 11 and for k = 13, 17, 21 (the first
k ≡ 1 mod 4 with s ≥ 1 is 25). (2) A test that runs loop 7 at k ≥ 38 with k ≡ 2 (mod 4) will not finish (up to
2^(0.6k) passes); test it at k ≡ 1, 3 (mod 4) only. The text below is unchanged.\n\n""")
P = "PUBLIC/publish.py"
rep(P, ' "F6R/referee/", "F6R/REFEREE.md", "F6R/BRIEF-LEG.md",', ' "F6R/BRIEF-LEG.md",')
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
