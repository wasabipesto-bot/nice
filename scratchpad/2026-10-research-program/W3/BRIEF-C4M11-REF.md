# Brief for the referee of `W3/C4-M11.md` (conjecture 4, e = 1, prime bases: Theorem S2, a rectangle with two columns has at most 30·b^s prefixes; (S2p); (MF) from (NF) alone; Proposition U)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M11-REFEREE.md`; your files: `W3/c4m11-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` and `W3/BRIEF-C4M10-REF.md` (M4 folder
`~/claude/w3-c4m-ref/`, at most two processes; the PIDs of the programs themselves recorded at the start; no
computation on ivory, text extraction included; no waiting call: runs detached with a marker and a due time;
one look when due; keep the runs to minutes).

**One rule from your last job:** do not copy your session transcript, or any file from outside the program
directory, to the M4. To see that nothing else of a refereed text changed, compare the file with the public
copy of the previous state (the public repository's working copy on ivory, `~/projects/niceness-conjectures/W3/`,
is the state you refereed: a plain `diff` of two files on ivory is not a computation).

For your information: your report on `W3/C4-M10.md` is recorded and public (entry C4.13).

## What is claimed (the report is the authority; read it whole)

This is a claimed theorem with a new method in this line (an exponential-sum count), so it gets a full check.

- **Dated notes in `W3/C4-M10.md`** (four, from your report).
- **[P] Theorem S2:** b = p prime, s ≥ 2: every (W\*) rectangle at e = 1 with two columns has
  |X| ≤ (π²/4)(N_x/K + 2√2·γ_p·N_x/√q + 2√(N_x(9 + 6 ln pB))) ≤ 30·b^s, with N_x = (p − 1)B, K = ⌊B/2⌋,
  q = pB/gcd(3δ, pB), δ the difference of the columns; no hypothesis on fibres. Its four steps: Step 1 (the phase
  f(x) = (3δ/(pB))x² + (3δσ/(pB²))x within 1/B of a fixed point modulo 1, from Lemma 2C); Step 2 (the Fejér
  kernel, F_K ≥ 4K/π² on ‖θ‖ ≤ 1/(2K)); Step 3 (Lemma W2: |S_h|² ≤ 2N_x²/q′_h + N_x(9 + 6 ln pB), by one differencing,
  the geometric sum and the complete-block Lemma Q); Step 4 (Lemma G: Σ_{h≤H} √gcd(2h, q) ≤ γ_p·H).
- **[P] Corollaries:** (S2p) holds (with b^s in place of b^(s+1/3)); with Proposition R9 and Theorem F1 (a), (NF)
  with c₀ gives |X||Y| ≤ max(2|Y|, 30c₀·b^s) for rectangles meeting two fibres and
  |X||Y| ≤ (2 + 30c₀ + 102 + 264.6·b^(1/3))·b^s for all rectangles with both sides at least 2, at prime bases, s ≥ 2.
- **[P, partial] Lemma V, Proposition U:** unconditionally at prime bases,
  |X||Y| ≤ min(30|Y|, 2p|Y|/b^s + 34p + 88.2·p^(4/3))·b^s ≤ 124.2·b^(s+4/3).
- **Not proved, by the author's statement:** the count for the columns of a pair (Lemma Q fails there); the
  two-phase reading for three columns [J]; the composite-base remarks [J].
- **[C]:** Theorem S2 against the exact two-column count at 19 prime sets, largest count/bound 0.085.

## What you do

1. The four notes at their places; nothing else of `W3/C4-M10.md` changed (by the comparison described above).
2. **Every step of Theorem S2**, with verdict and the sentence the record may state. Attend to:
   - **Step 1 without trusting Lemma 2C:** derive from the pinned definition of the window that for two columns
     y < y′ of a (W\*) rectangle the quantity 3δx(Bx + σ) modulo pB² lies in one arc of length 2pB for all x ∈ X
     (open or closed? the exact length); then compare with what Lemma 2C of `W3/C4-M8.md` states. Is 1/B strict?
   - **Step 2:** the identity for the Fejér kernel, the lower bound and its range, K = ⌊B/2⌋, and the passage
     from the majorant to Σ|S_h| (the weights, h = 0, the conjugate pairs).
   - **Step 3:** the differencing identity and the count of d; the bound for a geometric sum over an interval;
     **Lemma Q in every case** (q′ = 1, q′ = 2, the number of blocks, "at most two r for each j", the term for the
     residue 0); the constants 9 and 6; where q′ ≤ pB and N_x ≥ pB/2 are used.
   - **Step 4:** the identity for √gcd(h, p^m), the count of multiples, the sum of the series, p = 2.
   - **The assembly:** √(a + b) ≤ √a + √b, Σ_h 1/√q′_h, and the three uniform cases (p = 2; p = 3 with q = 3^(s−v) ≥ 3;
     p ≥ 5): every number, the claim "largest at (2, 2)" and the monotonicity behind it, and where s ≥ 2 is used.
     Is 30 right? What is the best constant the argument gives?
   - **The corollaries:** exactly what Proposition R9 and Theorem F1 (a) need and give; the term 2|Y|; the
     constants. **Proposition U:** Lemma V; that Theorem C2′ applies to each class part; the number 124.2.
3. **Your own programs from the pinned definitions (none of the author's code):**
   - The exact two-column count S₂(δ, σ) = the number of valid x with the phase in the arc (maximised over the
     arc's position) for every pair of columns at several prime sets, against the bound with the proved
     constants, by v = v_p(δ); and the true largest |X| of a (W\*) rectangle with |Y| ≥ 2 at these sets. How far
     below 30·b^s are they, and is the order b^s attained at v = s − 1?
   - Lemma W2 for every h < K at some sets (the Weyl sums themselves, in floating point with a stated error
     margin), Lemma G for every H, the Fejér step; one mutation test each.
   - p = 3 separately.
4. If the theorem holds: say in one paragraph, labelled as your opinion, whether Steps 1 to 3 use that b is
   prime at all, and what the same count gives at a composite base for a pair of columns with gcd(3δ, bB)
   small. Not your task: proving (NF), the pair count, or anything at composite bases.

**A failing step, or a rectangle with two columns and more than 30·b^s prefixes at a prime base: report it
first.**
