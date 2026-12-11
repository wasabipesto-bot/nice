# Brief: independent check of `PROOF-ALLBASES.md` (C10B)

You are a referee with a computer. Work alone: spawn no subagents. You see only the proofs: read
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10D/PROOF-ALLBASES.md` (two pages, written
by one author and read by nobody else yet) and the proofs it cites: `PROOF.md` in the same directory ("D"),
`../C10S3/PROOF-PRIMES.md` ("SP"), `../C10S3/PROOF.md` ("S3"), `../C10S3/PROOF-NX.md` ("NX"), `../C10/PROOF.md`,
`../C10S/PROOF.md`. **Do not read** any `NOTES*.md`, `SKETCH*.md`, `BRIEF*.md` (other than this one), `check*.py`,
`check*_out.txt`, `director_w.py`, `probe*`, `PROOF-v1.md`, or any `check2/`, `check3/`, `check4/` directory
anywhere: your value is that you have not seen them.

You may write scratch programs and their outputs ONLY in
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10D/check5/` (create it), **with the
file-editing tool, not with shell redirection or heredocs**. Do not write a report file: your final message is the
report. Python only (`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**, exact
integers or Fractions where a claim is exact). Touch no git repository, contact no website, never kill a process.
**If the harness declines a tool call, stop that step and say so in your report; do not do the same thing by
another tool.**

## What the document claims

D proves a local limit theorem for the base-b digit sum of P(n) (P an integer polynomial of degree d ≥ 2) in
prime-power bases b ≥ B₀(d). `PROOF-ALLBASES.md` claims the same theorem for EVERY integer base b ≥ B₀(d), with one
parameter changed: the number D of edge positions becomes D_b = D + ⌈λ_bK₁⌉ − K₁, where
λ_b = max over primes p | b of ln b/(v_p(b)·ln p). Its only new lemma is Lemma 6.3^b, a dichotomy for rationals of
denominator ≤ b^K against the points J/(b − 1), with "every prime of the denominator divides b" in place of
"the denominator is a power of p".

## What to do, in this order of importance

1. **The audit claim (its §2.1) is the most doubtful point.** It says that in D, SP, S3 and NX the hypothesis
   "b is a prime power" (or "b is a power of two", or "b is even/odd") is used only in SP Lemma 6.3ᵖ. Go through
   S3 §§2–8, SP in full, NX §§1–4 and D Part II, and list EVERY lemma or step whose statement or proof uses
   anything about the arithmetic of b beyond "b is an integer ≥ some number": prime power, parity, gcd with
   something, p-adic valuations, "dyadic", divisibility of denominators by b, the digit expansion of rationals.
   Pay special attention to: the arc-mass lemma (S3 Lemma 5.1*, and C10 Lemma 5.1's counting it reuses) and
   whatever it assumes about rationals and base-b digit prefixes; C10S Lemma 6.2′ and C10 Lemma 6.2 as cited;
   the envelope lemmas; Lemma U*; the Dirichlet-kernel lemma. For each place say whether it holds for a composite
   base such as b = 6, 10, 12, 2p, and why. One missed place is a real gap: name the line.
2. **Lemma 6.3^b from scratch.** Before reading its proof, prove or refute the four parts yourself; in particular
   find the exact least index from which bⁱy is an integer when y is b-smooth with denominator ≤ b^K, and compare
   with "i ≥ λ_bK". Then read the proof line by line. Brute-force it with your own program at composite bases
   (every reduced r with denominator ≤ b^K, every J; include bases of the form 2p and bases with unequal prime
   exponents such as 12, 18, 24, 72).
3. **The use of the lemma (§2.3) against S3 §7.2 and D's 7.2^P:** in each of the three cases, which part of the
   lemma is used at which indices, and does D_b ≥ λ_bK₁ suffice? Is the case distinction exhaustive for a
   composite base (a rational whose difference from x_J is b-smooth but "not yet cleared" at small i: can it hurt
   at any index that the proof uses)? Is the Dirichlet-kernel step valid with the single index i = D_b?
4. **Monotonicity in D (§2.2):** go through D II.4–II.6 and S3 §8 and find every inequality in which D occurs;
   check that each survives replacing D by a larger D_b when w ≥ 2D_b + (K₁ + 2)⌈c₁L⌉, including the redone §8.4
   and (iii). Is there any place where a LARGER D hurts and the document does not account for it?
5. **The Corollary's chain (§3)**: recompute every constant two digits further and say whether each rounding is
   in the safe direction; compute the derivative yourself; check the claim that "w ≥ b" still suffices, and the
   stated numbers (D_b = 370 for b = 10ʲ; 83,440 in the worst case at d = 3).
6. **Experiments of your own** at toy scale in composite bases (6, 10, 12, 15): the exact identities (product
   formula, the model's inversion) and a check that the edge-aware model improves as the number of edge digits
   grows, for one or two polynomials.

## Report (your final message, at most 350 words)

Verdict first: "no error found", or the errors, each with its line and whether it is repairable and how. Then
the result of item 1 as a short list; slips with their repairs; what you could not check. Do not pad.
