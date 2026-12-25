# Brief for the referee of `W3/C4-M13.md` (conjecture 4, e = 1: second differences; Identities 1 and 2; Lemmas Y3 and X3; Corollaries X3\* and Y3\*; no exponent below s + 4/3 in general)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M13-REFEREE.md`; your files: `W3/c4m13-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md`, `W3/BRIEF-C4M11-REF.md` and
`W3/BRIEF-C4M12-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most two processes of yours, the busy count read
first and no start at five or more; the PIDs of the programs themselves recorded at the start; no computation on
ivory, a fit or a text extraction included; nothing under `/tmp` or `/dev/shm` on ivory; no waiting call: runs
detached with a marker and a due time; one look when due; keep the runs to minutes; nothing copied to the M4
from outside the program directory; every tool call under ten minutes with an explicit timeout).

For your information: your report on `W3/C4-M12.md` is recorded and public (entry C4.15). The idea of this leg
is mine (`W3/BRIEF-C4M13.md`, which you may read: its two identities are the unreduced forms; its sketch of a
general bound b^(s+1/2) is NOT proved, and the author says where it breaks). I read §1 to §4 of the report once
and saw no failing step; that reading is not a check.

## What is claimed (the report is the authority; read it whole)

All [P] statements hold, by the report, at every base b ≥ 2 and every s ≥ 1 unless a hypothesis says otherwise;
none uses fibres; primality enters only through Theorem S2 in Corollary Y3\*.

- **Lemma 1** (the two forms of "same window": Bℤ + (−1, 1), and c + Bℤ + (−1, 1) for two columns of a rectangle).
- **The divided-difference weights** (β, −P, α) for three points with gaps mα, mβ, gcd(α, β) = 1, P = α + β.
- **Identity 1** (two prefixes x′ = x + d, three common columns with gaps kα, kβ):
  3d·k²αβP ∈ bB²ℤ + (−2P·bB, 2P·bB).
- **Identity 2** (a (W\*) rectangle, two columns with difference δ, three prefixes with gaps hα, hβ):
  3δ·h²αβP ∈ bBℤ + (−2P·b, 2P·b).
- **Lemma Y3** (three prefixes with gaps g₁, g₂, h = gcd, Q = g₁g₂(g₁ + g₂)/h, Λ = bB/(3Q), w = 2b/(3g₁g₂)): every
  difference of two common columns is within w of a multiple of Λ, and
  |Y′| ≤ (⌊(B − 1 + w)/Λ⌋ + 1)·⌈2w⌉ ≤ (3Q/b + 1 + 2(g₁ + g₂)/(hB))·(4b/(3g₁g₂) + 1); it "says nothing exactly when
  g₁ + g₂ ≥ hB/4".
- **Lemma X3** (three columns with gaps h₁, h₂, k = gcd, Q′ = h₁h₂(h₁ + h₂)/k, Λ′ = bB²/(3Q′), w′ = 2bB/(3h₁h₂)):
  |X′| ≤ (⌊((b − 1)B − 1 + w′)/Λ′⌋ + 1)·⌈2w′⌉; "says nothing exactly when h₁ + h₂ ≥ kB/4".
- **Corollary X3\*** (both gaps in [B^(1/3), 2B^(1/3)], B ≥ 64): |X′| ≤ (350/3)·b^(1+s/3).
- **Corollary Y3\*** (prime base, s ≥ 2, |Y| ≥ 2, X contains 2⌈b^(1/3)⌉ + 1 prefixes in an interval of length
  ℓ ≤ C₀·b^(1/3), ℓ ≤ B/2): |Y| ≤ ((3/4)C₀³ + 2)·(7/3)·b^(1/3) and |X||Y| ≤ 70·((3/4)C₀³ + 2)·b^(s+1/3).
- **Uniformity in s** (every constant absolute), **composite bases** (§1 and §2 hold; no size bound follows),
  **third differences add nothing** (§5 or where the report puts it).
- **[C]:** `id13.c`, 15 sets (b = 2 to 30; s = 1, 2, 3, 6): 0 failures of the four reduced statements; the
  largest true/bound ratio 0.25; mutants; Lemma X3 not run where B > 125. The checks against the families at
  b = 21 and b = 24 and against the record triples of leg 12 are by hand from the lemma statements.
- **Not proved, by the report itself:** no exponent below s + 4/3 for |X||Y| in general; my sketches (s + 1/2,
  s + 7/15) stay [J]; "X in an interval of length C·B" not proved; no size bound at composite bases.

## What you do

1. **Every [P] statement**, with verdict and the sentence the record may state. Attend to:
   - Lemma 1 (b): that c depends on the two columns only, for every x of X; the open interval.
   - The weights: the three sums; that the reduced form (gcd taken out) is right and is stronger than the
     unreduced one; the degenerate cases (α = β = 1; k or h equal to the gap).
   - Identities 1 and 2: the leading coefficients (3d/(bB) in y; 3δ/b in x) from n = xB + y, N = bB²; that the
     lower-order terms cancel exactly; the width 2P (sum of the absolute weights) and whether the interval is
     open; that nothing but Lemma 1 is used (no fibre, no primality, s = 1 allowed, B = b allowed, small B).
   - Lemmas Y3 and X3: the step from "every pair" to the count (the choice of y₀ = min; j ≥ 0; the number of
     values of j; at most ⌈2w⌉ integers in an OPEN interval of length 2w, also when 2w is an integer or below
     1); the second, simpler forms; the range of prefixes [B, bB − 1]; the "says nothing exactly when" clauses
     (is "exactly" right, or only "when"?).
   - Corollary X3\*: Q′ ≤ 16B; the first factor ≤ 50 from B ≥ 64; ⌈2w′⌉ ≤ (7/3)·b·B^(1/3); the comparison with
     30·b^s.
   - Corollary Y3\*: the choice z₀, z_J, z_(2J); Q ≤ ℓ³/4; each constant; where primality, s ≥ 2 and |Y| ≥ 2
     enter (Theorem S2 only?); that the hypothesis can hold (2J ≤ ℓ) and the value 3500 at C₀ = 4; whether the
     bound on |Y| alone holds at every base.
   - The uniformity in s and what it means at the pinned parameters (s of the order b/10): is Corollary Y3\*
     a statement of the form (MF) for its class of rectangles, with an absolute constant?
   - The third-difference remark: is "the double second difference of T is identically 0" right, and does it
     really leave nothing (a condition with no unknown phase)?
2. **The author's account of where my sketch breaks (§3):** is each of the three points right (the average gap
   in X from Theorem S2; the pigeonhole on Y giving 5s/3 + 1/2; the interval of length C·B)? Is "the best
   exponent I can prove in general is still s + 4/3" a fair statement of what these tools give, or do you see
   a proof of a smaller exponent from S2, F1, C2′, Y3, X3? If you see one, write it out; it then needs its own
   check.
3. **Your own programs from the pinned definitions (none of the author's code):**
   - Identities 1 and 2 and Lemmas Y3, X3 (the first, exact forms) on exhaustive small sets: every pair of
     prefixes with every triple of common columns; every triple of prefixes with every pair of common columns;
     prime and composite bases; s = 1, 2, 3; **including sets with B > 125 for Lemma X3**, where the author did
     not run it (sample the triples of columns if exhaustive is too long, and say how);
   - sharpness: the largest true/bound for Y3 and X3 over your sets, and where it is reached;
   - the two family checks by program, not by hand: b = 21, s = 2 (the triple 442, 460, 505 and the columns
     B/3, 2B/3) and b = 24, s = 2 (the columns 64, 192, 320, 448 and the 82 prefixes): the true counts against
     the bounds 809 and 328;
   - Corollary Y3\* and Corollary X3\* at the sets where their hypotheses can be met (say how many cases);
   - one mutation test each (a constant lowered, or the gcd dropped on the wrong side).
4. **Your opinion, labelled as such, one paragraph each:**
   (i) What do Lemmas Y3 and X3 give for (MF) at prime bases beyond Corollary Y3\*: which rectangles are left,
   and is the report's description of them (the last paragraph of §3) complete?
   (ii) A thought of mine, unchecked, for you to judge and not to prove at length: if Y is dense (|Y| above
   some C·B^(4/5)·b^(2/15), say), three columns inside a short window have differences that do not wrap in
   Identity 1 for every pair of prefixes with d below a bound, which would confine X without the lattice
   term; the hard region would then be sparse X with sparse Y, where both identities wrap. Is there a
   provable statement in this direction, and what is the cleanest one?
   (iii) Which single statement should leg 14 aim at?

**A failing step, a counterexample to an identity or a lemma on exact data, or a rectangle above 30·b^(s+1/3)
at a prime base: report it first.**
