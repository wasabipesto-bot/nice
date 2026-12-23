# Referee report on W2/P1T-HIGH-LEVELS.md (the top of the tree for b = 2q; profile) — short

*Referee of the earlier tree-bound reports, working alone, 2026-12-23. The first `date -u` of this work reads 20:29:37
UTC (the M4 run). Files: `W2/p1t-high-ref/`; M4 directory `~/claude/w2-p1t-high-ref/`. Nothing of the author's was
changed. Labels: proved here / verified by computation / my judgement.*

## 1. The three [P] statements

**Lemma 2.1: proved as stated.** I re-read it against P1T Lemma 2 and Lemma 3′.
- (a) At a unit node, d₃ is a bijection of t, so at most 2m children have d₃ free. d₂ takes the values of one parity,
  each twice, so ch ≤ 2f_{Π₂}.
- (b) With Π₂ ≠ Π₃, ch ≤ 2·min(f₀, f₁) ≤ m·2, since f₀ + f₁ = 2m.
- (c) The exact count 2·#{y ∈ F_Π : φ(y) ∈ F_Π, φ(y) ≠ y} ≤ 2f_Π. This includes the special type (φ a translation;
  w′ = 0 gives 0).

So a node can have ch > 2m only if it is an even diagonal node with f_Π > m.

**Proposition 2.2: proved as stated.**
- At m = 1, (a) and (b) give ch ≤ 2. In (c), f_Π ≤ 1 gives ch = 0.
- If f_Π = 2, then ch = 2([φ(a) = b] + [φ(b) = a]), and ch = 4 forces λ(a − b) ≡ b − a. Here a ≢ b in the coordinate
  mod q, since they are distinct letters of one parity. So λ = 3s ≡ −1, and for λ = −1, φ is an involution.
- **[V]** My own program `rq.c` (full tree, every digit by 128-bit arithmetic): every node with ch > 2 at i = q − 1 is
  even, at 3s ≡ −1, with Π₂ = Π₃, both free letters of that parity, and ch = 4. That is 4 of 4 nodes at q = 7 and 7538
  of 7538 at q = 11.

**Corollary 2.3: the mathematics is proved; repair R1 to its summary.**
- The split into units, Theorem-C classes, Y_{q−1} and R_{q−1} = X_{q−1, (q−1)/2−1} is right (q − 1 is even, 2(q − 1) < b).
- The one-for-one payment on Y_{q−1} is right: θ keeps the letters and Π₃ and flips Π₂, so the image of a swap node is
  mixed, with f_{1−Π} = 0, hence ch = 0. θ is a bijection, so each image is used once.
- The remark on r₀* (d₂ + d₃ ≡ c + c′, from 4s(3s + 1) ≡ 0 mod 2q) is correct.

But the displayed inequality Σ_{R_{q−1}}(2 − ch) ≥ 0 is **sufficient, not necessary** for level q − 1. The units and
the other classes carry slack that may be used, as in the necessary-and-sufficient forms of L3 §1 and L5 §1.

## 2. Two numbers and one profile line (verified by computation, my own program)

`rq.c` is written for this check, compiled with TMPDIR set to my folder. q = 5, 7 ran on ivory (< 1 s); q = 11 ran on
the M4 in the foreground, nice 19, 64 s (20:29:37 → 20:30:41 UTC). Outputs `rq_small.txt`, `rq_11.txt`.
- Σ_{R_{q−1}}(2 − ch) = **1136 (q = 7)** and **1006528 (q = 11)**, equal to his. At r₀* alone it is 240 and 87104,
  equal to his. On Y_{q−1} it is 1096 and 1000512.
- My T₁ … T₁₀ at q = 11 equal his table.
- **μ_i = b(1 − ρ_i) at q = 11** from my counts (`mu_11.txt`): i = 4: **8.991**, i = 6: **12.999**, i = 8: **16.998**,
  against 2i + 1 = 9, 13, 17. These equal his line.
- q = 13 was not run: the full tree is about 10¹⁰ nodes, beyond ten M4-minutes for this program.

## 3. Wording

- **"Level q − 1 reduces to one open inequality"** should be "level q − 1 *follows from* one open inequality,
  Σ_{R_{q−1}}(2 − ch) ≥ 0, whose only negative terms are at the residue 3s ≡ −1". In §0 it is placed "at the single
  residue r₀*", but the sum runs over all of R_{q−1}; only its negative terms are at r₀*.
- **§3, "intrinsic to the cap relaxation … no argument that uses only (the caps, N ≥ q − E, Lb) can pass i ≈ √(q/6)":**
  a judgement, not [C]. It extrapolates three computed thresholds (49, 143, 285) to all i. The four-cap LP is a
  per-family optimum, and arguments combining families (as the θ-pairing does) are not covered by it.
- **The `slopes.py` remark at q = 1009 "without carries":** the computed numbers are [C] for the proxy f(λ). Their use
  for the real lattice-point count, which has the carries of Lemma 8, is a judgement. It is so labelled, but the
  sentence "for slopes of large height it is equidistributed (share ≈ ¼)" in §3 and §4 reads as a fact and should carry
  [J].
- **"Plausibly reaches i ≈ c·q":** correctly [J].
- **§1 "[J] So: … tightest at the bottom … loosest at the top":** the numbers are [C]; their reading for large q is [J]
  (the author says small q cannot show this).

**Allowed in the open-problem list for the 2q line after TB.8:** "For b = 2q, Conjecture T is proved at every level
i ≲ √(q/96) (Theorem H); at the top level i = q − 1 every node with more than b − 2i children lies at the residue
3s ≡ −1, and level q − 1 follows from one inequality on the residual class R_{q−1}, which holds in the counts but is not
proved. The levels √q ≲ i ≤ q − 2 are open."

## 4. Repairs

1. **R1** (§0 and Corollary 2.3): replace "level q − 1 reduces to one inequality on the residual class R_{q−1} at the
   single residue r₀*" by "level q − 1 follows from (is implied by) Σ_{R_{q−1}}(2 − ch) ≥ 0, a sufficient condition
   whose only negative terms are at the swap nodes of the residue r₀* (3s ≡ −1)".
2. **R2** (§0 and §3): "it is intrinsic to the cap relaxation" becomes "[J] it appears intrinsic to the per-family cap
   relaxation: the exact four-cap LP thresholds at i = 3, 5, 7 grow like ≈ 5.8i²". "So no argument … can pass" becomes
   "[J] so, extrapolating, a per-family argument from these constraints alone is not expected to pass i ≈ √(q/6)".
3. **R3** (§3, §4): label "for slopes of large height it is equidistributed (share ≈ ¼)" as [J], with "[C] for the
   carry-free proxy at q = 1009".

## 5. Not checked

- q = 13 at the top level (his 55569024).
- The profile at q = 13, 17, 19 beyond what my earlier counts give (they agree for levels ≤ 6 at q = 13, 17 and ≤ 6 at
  q = 19).
- `slopes.py`, `tkfull.c`, `tkfull2.c` (read only, not run).
- The step from nice numbers to the tree.

Process: ivory runs < 1 s plus one compile, with TMPDIR set to my folder and load read first. M4: busy count in its
own call (1), one foreground run of 64 s. No sleep, no polling. Nothing of mine is running.
