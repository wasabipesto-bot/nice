# PR 248, referee B: FIRST.md (written before reading the contributed Lean files, check.py, or the three referee reports of C4-FW)

Read before this: IVORY-RULES, BRIEF-CHECK, ASSIGNMENTS-2026-12-29g (+ the in-force parts of -29b, -26), `W3/C4-FW.md` in
full, `W3/c4a/pinned.py`, `Basic.lean` l. 15-85 and `Statements.lean` l. 67-95 of the outside statement files, and the
statement part of the contributed NOTES.md (l. 1-60) only.

## Setting (my reading of the report §2-§3 and the pinned definitions)

b = pQ = 10s, s ≥ 1, gcd(p, Q) = 1. rootLen b = ⌊(10s+3)/5⌋ = 2s exactly, rootLen/2 = s, B = b^s.
joinWindow b x Y = [dig b (n³) (2s+i) | i < s], n = xB + Y; i.e. the low-first digits of W = ⌊n³/b^(2s)⌋ mod B.
Repeats and zeros allowed in the window; the pinned event asks only that no forced digit lies in it.
Low words: lowDigits b (n^d) s = digits 0..s-1 of n^d = of Y^d (since B | xB).
Split: 0 ≤ δ, 3δ ≤ s, k = s − δ, m = s − 3δ, M = p^(2s)·Q^(2δ); "least split": the least δ with Q^δ·p^(3δ) ≥ b·p^(2s).

## The finite statements a formalisation must contain (my own, each with hypotheses)

F-W (Lemma W, D1). Hyp: b = pQ, gcd(p,Q) = 1, 3δ ≤ s, Y = Q^k·η, ζ = η + p^s·Q^δ·x. Then n = Q^k·ζ and
  ⌊n³/b^(2s)⌋ = ⌊Q^m·ζ³/p^(2s)⌋ EXACTLY (integer division; Q^(2s) cancels because 3k − 2s = m ≥ 0), so W = that mod B.
  Locality: for 0 ≤ j ≤ s, W mod b^j is a function of (ζ mod p^(2s+j), ζ mod Q^(max(0, j−m))).
  Translation: W depends on x only through x mod M (ζ moves by p^(3s)Q^(3δ)t, G by a multiple of p^(2s)·B).
  No hypothesis on p beyond p ≥ 1 and gcd(p,Q) = 1 (CRT) should be needed here.
F-D2 (low words). Hyp: 2k ≥ s (from 3δ ≤ s), η ≡ Q^δ·y (mod p^s), d ≥ 2. Then n^d ≡ (Q^s·y)^d (mod b^s), so the low s
  digits agree, zeros and order included. FAILS for d = 1 in general (n ≢ 0 mod Q^s when δ ≥ 1). Uses only
  ζ ≡ η (mod p^s) and Q^(kd) ≡ 0 (mod Q^s).
F-a (fact (a)). Digit i of W is fixed by (W mod p^(i+1), W mod Q^(i+1), digits 0..i−1): CRT, gcd(p,Q)=1.
F-b (sweep, repaired form). Hyp: gcd(p, 3·C·ζ·Q) = 1 (C the multiplier). If ζ ↦ ζ + p^(2s+i)·C·z with ζ mod p^(2s+i) and
  W mod Q^(i+1) unchanged, then digits < i are unchanged, and as z runs over 0..p−1 digit i takes the p members of ONE
  residue class mod Q (a "bin" of {0..b−1}), each exactly once. Mod p^(2s+i+1) the change of Q^m·ζ³ is
  Q^m·3ζ²·C·z·p^(2s+i) (the z², z³ terms vanish since 2(2s+i) ≥ 2s+i+1). Primality of p NOT needed (z ↦ unit·z is a
  bijection of Z/p); p ∤ 3 needed.
F-D3 (zone L, i < m). Changing η by p^(2s+i)z leaves G mod p^(2s) fixed and Q^(i+1) | G, so W mod Q^(i+1) =
  −(G mod p^(2s))·p^(−2s) mod Q^(i+1) is fixed. C = 1. Digit i needs ζ mod p^(2s+i+1), i.e. h mod p^(s+i+1) only.
  "W mod Q^s fixed" is FALSE here (the repaired report claims only W mod Q^(i+1)).
F-D4 (zone T, i = m + j, j < 3δ). Change h by Δ ≡ p^(s+m+j)·z (mod p^(2s)), Δ ≡ 0 (mod Q^(2δ)): ζ moves by
  p^s·Q^δ·Δ, so ζ mod p^(2s+i) and ζ mod Q^(3δ) are fixed, W mod Q^s fixed, digits < i fixed, digit i sweeps its bin
  with C = Q^δ. Higher digits (and their bins) MAY change; no claim that they do not.
F-D5. Hyp: the split inequality ⇒ (i) u < b − 1 exists with Q^k(e + p^(2s+m)u) ≡ r (mod b − 1) (Q^k·p^(2s+m) is a unit mod
  b − 1 since b ≡ 1); (ii) η = e + p^(2s+m)u < p^(2s+m)(b−1) and Y = Q^kη < B (needs Q^δp^(3δ) ≥ b·p^(2s) exactly; with
  the b factor dropped Y ≥ B can happen); (iii) p ∤ η iff p ∤ Q^δy. Size: least δ ≤ 2s/(log_p Q + 3) + 2, 3δ < s and
  2k ≥ s for s large in terms of log_p Q ≥ 6. Expect the Lean form with an integer D ≥ 6, p^D ≤ Q: by
  (D+3)δ ≥ 2s+1+D one gets δ ≤ ⌈(2s+D+1)/(D+3)⌉, 3δ < s once s ≥ 16.
F-count. Hyp: every bin mod Q has ≥ L letters of A. Suffix: given a (unit seed class) and h0 = h mod p^(s+m), the
  e < p^(2s+m), e ≡ a (mod p^(2s)), whose zone-L digits all lie in A number Σ over the tree = Π-of-bin-counts ≥ L^m
  (= c^m exactly if every bin has exactly c letters of A). Shift: for each such e, u, and each (h0, h mod Q^(2δ)), the
  fibre {H < M: H ≡ h mod p^(s+m), H ≡ h mod Q^(2δ)} has exactly p^(3δ) members (CRT) and ≥ L^(3δ) of them pass the whole
  window for every x ≡ H (mod M) (= c^(3δ) with equal bins). Edge: 0^0 = 1 (m = 0 or δ = 0) must still be true.

## The order of the quantifiers D3, D4, D6 need

∀ params, ∀ seed y (p ∤ Qy), ∀ a ≡ Q^δy (mod p^s) (any top half: step (2) draws it), ∀ r, ∀ A with the bin bound,
∀ h0 mod p^(s+m): [the suffix may depend on y, a, r, A, h0 and private coins, NOT on h's top 3δ p-digits nor (needed only
weakly) on h mod Q^(2δ)] — and for EVERY e the trial can output (every zone-L-passing e, not merely some L^m of them:
the trial draws among all passing children), the single u = u(e, r), then ∀ h ≡ h0: the fraction of passing shifts in the
fibre is ≥ (L/p)^(3δ), the pass holding for ALL x ≡ H (mod M) (the prefix chooses x after seeing h). D6 then uses
Pr ≥ min_h Pr[PRE|h]·E_h Pr[SUF⁺|h] with PRE ⟂ SUF⁺ given h. An "∃ set E of ≥ L^m e's" form is WEAKER than D3 needs unless
E is (or contains) every passing e, or the trial is redefined to draw from E. To check first in the Lean statement.

## What would refute; where I expect a formal statement to fall short

Refute: a direct-cubing case with W ≠ ⌊Q^mζ³/p^(2s)⌋ mod B; a sweep position hitting a letter twice or leaving its bin;
a lower digit moving; Y ≥ B at the least δ; a fibre with < L^(3δ) passing at an alphabet meeting the bin bound.
Weak spots expected: (1) existential E vs "every passing e" (above); (2) `passes` = window in A + low words only, NOT
the pinned JoinPasses (n ∈ A_b, nodup of forced digits, D(x)) — fine if stated as such; (3) the bin bound as a hypothesis
(the C4.44 §5/§6 concentration is not proved); (4) p prime/p > 5 vs gcd(p, 3Q) = 1 — the Lean form should be more
general, check that it is not vacuous; (5) "for every h ≡ h0" vs "every Q coordinate": e, u must be chosen before h_Q;
(6) b = 10s as a hypothesis linking rootLen to s; (7) no probability over the public draw, the prefix, D6, schedule.
Small complete cases: (p,Q,s) = (2,45,9), (2,65,13), (2,85,17) (Q odd, so gcd(2,3Q) = 1); p = 1; (7,1000,700) single paths.
