import sys
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:80]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

B12=("- **Second independent check, 2026-12-14** (`CHECK-B.md`, referee B, 21:43–22:13 UTC, written before opening `CHECK.md`; code\n"
"  and outputs `checkB/`): no ERROR, no GAP. The whole analytic part re-derived by hand (digits, windows, criterion,\n"
"  placement, hexagon, Fourier count, discrepancy, threshold); the threshold 654,387,561 recomputed exactly by its own\n"
"  code (margin ratio g(1 − E₀) = 1.0000111 at the threshold: thin, but rigorous and uniform for every larger M). Its own\n"
"  tests: 79,900 comparisons of the closed forms with literal digits, 0 failures; the torus criterion in both directions\n"
"  on 14,631 pairs, 0 disagreements; the placement lemma on 38,592 points, 0 failures; exact ends from the definitions\n"
"  for 30 class digits above the threshold, all 60 below U (largest 0.1094·m); its own exact ends on every class digit\n"
"  with M < 5,077, identical to the author's for M ≥ 23; 2,000 sampled witnesses, all verified. Four SLIPs (an\n"
"  incomplete kill-test record in §7, a safe-side \"+1\" in Lemma 6, two wordings). Not checked by it: XII-8 Theorem 3,\n"
"  the C12 reduction, the witness generator (`wit.c`, `ends.c`, `validate.c`); the full witness set only sampled (the\n"
"  first check re-verified every witness). **Label: written proof with a computation, checked twice.**\n")
B13=("- **Second independent check, 2026-12-14** (`CHECK-B.md`, referee B, 21:43–22:19 UTC; code and outputs `checkB/`):\n"
"  no ERROR, no GAP that affects a statement; four cosmetic SLIPs. §6 (the sublattice lemmas) re-derived line by line;\n"
"  the main term at h = m in Theorem B confirmed; its own implementations reproduce the class lists at 3,700,000,\n"
"  7,875,024 and 44,184,955 and every threshold to the integer, including the Hann constants of Theorem B that the\n"
"  first check had left open (its GAP 2, now closed); the sublattice count against exact digits on 196 digit-ends\n"
"  (0 violations, counts equal in 196/196); exact ends of every listed digit on 10 primes (6,490 digits: no digit\n"
"  outside 𝒮 with an end ≥ E, every 𝒦₃ end ≤ L − E) and of every digit on three primes (M = 500,009, 1,000,003,\n"
"  1,100,009; nothing outside the lists reaches m/25). It says plainly that §10 of the proof was in its context before\n"
"  it wrote its own assembly of Theorem C (which matches §10 with no missing case). Not checked by it: (H) / Theorem E\n"
"  (checked twice in C12.15), the cited inputs beyond their statements, Computation X and X₂, the bridge run and the\n"
"  prober, the recomputation of the A3 thresholds M_A, Lemma E for c = 3 by hand. Range A is not covered by either check\n"
"  (it was verified by separate code; addendum above). **Label: written proofs, checked twice; the computations are\n"
"  part of the result.**\n")

f="EXPERIMENTS.md"
rep(f,"## C12.16 Conjecture 12 for b = 3M + 1, M prime ≥ 3,700,000: Theorems R, D and C, written and checked once, with computations",
      "## C12.16 Conjecture 12 for b = 3M + 1, M prime ≥ 3,700,000: Theorems R, D and C, written and checked twice (second check 22:19 UTC), with computations")
rep(f,"- **Trust:** written proofs, each checked once; the computations are part of the result. Not in Lean. No human has\n  read it. Not published: nothing excluded except `__pycache__` and binaries.\n",
      B13+"- **Trust:** written proofs, each checked twice (the second check added 22:19 UTC); the computations are part of the result. Not in Lean. No human has\n  read it. Not published: nothing excluded except `__pycache__` and binaries.\n")
rep(f,"## C12.15 Conjecture 12, b − 1 = 3·prime: Theorem E, the end bound for the slow class 𝒦₃, written with a computation and checked once;",
      "## C12.15 Conjecture 12, b − 1 = 3·prime: Theorem E, the end bound for the slow class 𝒦₃, written with a computation and checked twice (second check 22:13 UTC);")
rep(f,"- **What it is not:** It closes no base 3M + 1: digits outside 𝒦₃, mixed pairs included, are untouched (in progress here); for b − 1 = 8·prime nothing is proved. Trust: written proof, checked once; the computation is part of the result.",
      B12+"- **What it is not:** It closes no base 3M + 1 by itself: digits outside 𝒦₃ are treated in C12.16; for b − 1 = 8·prime nothing is proved. Trust: written proof, checked twice; the computation is part of the result.")

f="DAN12/FOR-DAN.md"
rep(f,"**The end bound for the slow class of b − 1 = 3·prime (written proof with a computation that is part of it, checked\nonce, 2026-12-14;",
      "**The end bound for the slow class of b − 1 = 3·prime (written proof with a computation that is part of it, checked\ntwice, 2026-12-14;")
rep(f,"are untouched (in progress here); for b − 1 = 8·prime nothing is proved. No human has read it.",
      "are untouched here (they are treated in the next paragraph); for b − 1 = 8·prime nothing is proved. A second independent check\n"
      "(`PUSH24/XII12/CHECK-B.md`, written before the first was opened) found no error and no gap: it re-derived the whole\n"
      "analytic part, recomputed the threshold 654,387,561 exactly (margin ratio 1.0000111, thin but rigorous for every\n"
      "larger M), and tested the closed forms (79,900 comparisons), the criterion (14,631 pairs), the placement (38,592\n"
      "points), exact ends of 30 digits above the threshold (largest 0.1094·m) and 2,000 witnesses, with no failure; slips\n"
      "only; not checked by it: Theorem 3, the C12 reduction, the witness generator. No human has read it.")
rep(f,"**The bases b = 3M + 1, M prime ≥ 3,700,000: conjecture 12 holds (written proofs, each checked once, with",
      "**The bases b = 3M + 1, M prime ≥ 3,700,000: conjecture 12 holds (written proofs, each checked twice, with")
rep(f,"other cofactors, or b − 1 without a large prime factor. No human has read it.",
      "other cofactors, or b − 1 without a large prime factor. A second independent check (`PUSH24/XII13/CHECK-B.md`) found no\n"
      "error and no gap affecting a statement: it re-derived §6 in full, confirmed the main term at h = m, reproduced the\n"
      "class lists and every threshold to the integer (including the Hann constants the first check had left open), tested\n"
      "the sublattice counting on 196 digit-ends and computed exact ends on 10 primes for the listed digits and on three\n"
      "primes for every digit; four cosmetic slips. It says that it saw the author's assembly (§10) before writing its own.\n"
      "Not checked by it: (H), the cited inputs, the exceptional computations and the bridge run, the recomputation of the\n"
      "A3 thresholds. Range A is checked by neither (verified by separate code). No human has read it.")
rep(f,"for b − 1 = 3·prime proved (written, checked once) when (b − 1)/3 ≥ 3,700,000","for b − 1 = 3·prime proved (written, checked twice) when (b − 1)/3 ≥ 3,700,000")
rep(f,"3M for every prime M ≥ 3,700,000 (Theorems E, R, D, C and computations, checked once","3M for every prime M ≥ 3,700,000 (Theorems E, R, D, C and computations, checked twice")
rep(f,"for every base b = 3M + 1 with M prime ≥ 3,700,000 (written proofs checked once, with","for every base b = 3M + 1 with M prime ≥ 3,700,000 (written proofs checked twice, with")

f="DAN12/README.md"
rep(f,"C12.16 (checked once, with computations): no nice two-run root for b = 3M + 1, M prime ≥ 3,700,000**",
      "C12.16 (checked twice, with computations; C12.15 likewise checked twice): no nice two-run root for b = 3M + 1, M prime ≥ 3,700,000**")
rep(f,"Log (newest first):\n","Log (newest first):\n- 2026-12-14 22:21 UTC: **C12.15 and C12.16 checked twice**: second independent checks (`PUSH24/XII12/CHECK-B.md`, `PUSH24/XII13/CHECK-B.md`), no error, no gap; #12 for 3·prime from M ≥ 3,700,000 now rests on written proofs checked twice (range A verified by separate code).\n")

f="PUBLIC/README.md"
rep(f,"written proofs, checked twice (9·prime, the middle theorem) or once (the others) |",
      "written proofs, checked twice (9·prime, 3·prime, the middle theorem) or once (the others; Theorem P with an exact computation) |")

f="PUBLIC/OPEN.md"
rep(f,"- **(a) Third readings of the written proofs.** Checked twice: `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n  `PUSH24/XII10/`. Checked once:",
      "- **(a) Third readings of the written proofs.** Checked twice: `C6A/`, `C6M/`, `PUSH24/XII8/`, `PUSH24/XII9/`,\n  `PUSH24/XII10/`, `PUSH24/XII12/`, `PUSH24/XII13/`. Contributed, checked twice here: `contrib/lumen/c12-effective/`\n  (its §3–§4 read three times), `contrib/lumen/c12-continuity/`. Checked once:")
s=open(P+f,encoding="utf-8").read()
import re
s2=re.sub(r"^Updated 2026-12-14 \d\d:\d\d UTC\.","Updated 2026-12-14 22:21 UTC.",s,count=1,flags=re.M)
assert s2!=s; open(P+f,"w",encoding="utf-8").write(s2)

f="PUBLIC/publish.py"
rep(f,'("PUSH24/XII13", "PUSH24/XII13"),   # rangeA merged S lines (gz, 15 + 8 MB) excluded: EXCLUDE_PREFIXES; __pycache__ and binaries skipped',
      '("PUSH24/XII13", "PUSH24/XII13"),   # incl. CHECK-B.md and checkB/ (its binary endsB skipped); rangeA merged S lines (gz, 15 + 8 MB) excluded: EXCLUDE_PREFIXES; __pycache__ and binaries skipped')
rep(f,'("PUSH24/XII12", "PUSH24/XII12"),   # witness files (1.5 GB) are not in this directory; regenerated by run.sh',
      '("PUSH24/XII12", "PUSH24/XII12"),   # incl. CHECK-B.md and checkB/; witness files (1.5 GB) are not in this directory; regenerated by run.sh')
print("ok")
