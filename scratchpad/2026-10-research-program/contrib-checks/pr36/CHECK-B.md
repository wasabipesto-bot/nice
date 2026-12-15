# PR 36 (`cofactor-eight`, issue 35): referee B (2026-12-15, 09:27–09:41 UTC)

**Verdict: PROVED AS STATED** (the end bound). Two wording slips, no gap that changes anything. With XII-14
Corollary 8(c) it gives, **unconditionally** (relative only to the cited chain behind Corollary 8), no nice two-run
number in base 8P + 1 for every prime P ≥ 200,000,000. It does not need the inside-class (τ = ±24) question of PR 38.

## Statement that may be recorded
For every prime P ≥ 200,000,000, m = 8P, and every digit 0 ≤ x ≤ m outside
𝒦₈(m) = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)}: J(x) < 0.5999·P, and K(x) < 0.5999·P for x ≥ 1
(x = 0, m from [C12]: J(0) = 0, J(m) ≤ 1, K(m) = 2).
Rests on: XII-5 Lemmas 1–8 (digit forms, windows, minorant, median split, mass, certificate, Gauss expansion,
two bounds), XII-7 Lemma R (rectangle count over a prime field). Not on XII-5 Theorem C, not on PRs 32/34.

## Foundations first (written before the proof: `B/FIRST.md`)
- **Corollary 8 of XII-14** (P ≥ P₀(8) ≈ 1.892·10⁶): (a) every digit 1 ≤ x ≤ m − 1, inside 𝒦₈ or not, has
  J, K ≤ m/8 + 1,029 (Proposition E: [X5.C] + Lemma W); (b) both digits in 𝒦₈ is impossible: (a) gives
  min(u, v) ≥ L − m/8 − 1,029 ≥ 7m/100, and XII-8 Theorem 3 (generic pairs; a + c = m with τ = ±24 by 3(b) at
  m ≥ 447,000; a + c = m with τ = ±8 by [M2]) excludes the word; (c) hence a nice word has a ∉ 𝒦₈ with
  K(a) ≥ L − m/8 − 1,029 or c ∉ 𝒦₈ with J(c) ≥ L − m/8 − 1,029. (Its proof also handles a = m and c ∈ {0, m}.)
- **(O8)** asks exactly: every x ∉ 𝒦₈ has J, K < L − m/8 − 1,029. "Applicable end": K for the leading digit, J for
  the trailing one; the contribution bounds both ends of every outside digit, which is more.
- **XII-10 §10** (estimates, not proofs) treats the analogous 9M class by a middle theorem, and for 8M estimates
  the τ = ±24 class at m/12, calling a 0.13·m bound for it the "wall lemma XII-9 §9 asked for". That need predates
  XII-14: Corollary 8(b) now gets the split condition from Proposition E for every class digit, so **no
  class-specific end bound is used anywhere in Corollary 8**.
- **The tension resolved.** Inside–inside words: (b). Mixed or outside–outside words: (c), whose outside digit is
  ruled out by this contribution. So for P ≥ 2·10⁸ the exclusion is unconditional; the τ = ±24 end bound (PR 38)
  is not needed and its fate cannot change this conclusion. The contributor's "remains open" for ±24 is about an end
  bound inside 𝒦₈, which nothing here requires.
- **Bar, exact:** L ≥ (8P + 1)/5, so L − P − 1,029 ≥ 0.6P − 1,028.8 ≥ 0.5999P iff P ≥ 10,288,000; margin at
  P = 2·10⁸ is 18,971. Also E − 1 < 0.5999P with E = ⌈0.5999P⌉, so "end ≤ E − 1" is the strict claim. P₀(8) < 2·10⁸.

## The proof, step by step (all re-derived; constants in `B/consts.py`, output `B/consts.out`, 176 checks, 0 fail,
at P = 200,000,033, 2·10⁸, 10⁹, 10¹²)
- §1: windows, certificate (1) = XII-5 Lemma 6 with general nonnegative square weights (valid: only Ψ ≤ 0 per pair
  and |V| ≤ 1 are used); median costs 0.035567 < .036 (odd), 0.012575 < .013 (even); (2) = XII-5 Lemma 8 with
  rβ = jX/(8m)·r, e₀ = 1 (odd) or r = 1 (even); θ bounds; 15·.03 + .036 < .5. P | x excluded by square period ≤ 8.
- §2: relation QY = 8PA + t, |t| < 49.04 → ≤ 50; Q ∤ j inactive; |t| ≥ 16 cost .4798 < .5; g = 8: t = ±8, Q ≤ 7
  (2W = .5000, D_T(1/P) = .737); g = 4: (q, a, v) reduction exact, q ≡ v (mod 2); q = 1 ⇒ |v| ≥ 5 is exactly
  "x ∉ 𝒦₈" (q = 1, v ∈ {±1, ±3} ⇔ x³ ≡ ±8, ±24 mod 4m). Case split (P | x; odd; g = 4; g = 8 odd/even q) exhaustive.
- §2.1 (g = 8, odd q): both difference formulas re-derived mod 8P; distance (32q(e+8) − 64c)/P ∈ (8ce′/P, 1/2) for
  all q ≤ 7, e ∈ {1, 2}; fit 2(E − 7) − 252 > P. Same logic as XII-14 Lemma W Steps 3–6, at half period.
- §3: phase identity re-derived (also the Lean `phase`); (4) re-derived (arc ⊂ [σ, σ + N), B′ ∈ (−1, g + 1), margin
  4/N); drift/lattice spacing g/q checked for g = 4 with q odd (a = 2A) and even; widths: worst g = 8 is 0.902000
  (q = 2) < .903, worst g = 4 is 0.750500 (q = 2, |v| = 2) < .76 over every admissible (q, v); arc room, window fit;
  Z(n) an integer binomial polynomial with leading coefficient Y(λq)² ≢ 0; Lemma R hypotheses met (T's ≤ P, P ∤ s′);
  M ≥ R/P − (P/2SV)² − P²/(4RJ²S) re-derived (Σ_r D_S(r/P) = P/S); M ≥ .04713 / .10782; final
  (H/P)(S/P)M√P = 1.2455 / 1.4200 > 1 + 8/√P (this is where 2·10⁸ comes from: √P ≥ 14,142); excluded z cost 8HSR.
  §3.3 separation re-derived (2-adic for g = 8; rational-cube argument for g = 4, leaving only q = 2, v = ±2,
  y = 2P ± 1).
- §3.4 re-derived: (c, ρ, σ), Y/(8P²), a = 4P² + 6Pε + 3, R(i) and its increments 30 + 32i … 58 + 32i, sweep,
  rounding windows for all four (end, ε).
- §4: cases I/II and their exclusivity; c(u) closed form (checked against numerical integrals); Σ|c(a(i − t))| ≤ 1.0622
  (< 1.5) on a grid, tail ≤ .0024 (< .006); (6) and the l, u, k regrouping; costs .026676 < .027, .1542 + .027 < .245;
  half-shift mod-8 argument; run argument; case II incl. x = 1, m − 1 (digit identities checked by hand).

## Slips (no effect)
1. §4.3: "If |τ| < 11 and |is|ₘ ≤ 70 for 1 ≤ |i| ≤ 8" should read "for **some** 1 ≤ |i| ≤ 8"; the complementary
   branch (all i) is the one that uses §4.1.
2. §3.1: the class-offset of the drift (k₀ restricted to one class mod q) can add a second |v|/P to the bound on
   |d₀|; the width margin (≥ .001) absorbs it many times over.

## Exact tests (own code `B/ends8.py`; never ran the contributed scripts)
- Digit formulas validated against long division and b-adic big-integer expansions: 258,440 comparisons at m = 8P,
  P ∈ {11, 13, 101, 103}, 0 mismatches (`validate.out`); a mutated copy gives 81,455 mismatches (test can fail).
- P = 200,000,033 (≡ 2 mod 3), 70 constructed digits (g = 4 classes (q, v) incl. q = 1, |v| = 5, 7, 15; g = 8, q = 1…7;
  odd classes I and II incl. x = 1, m − 1; four 𝒦₈ controls), both ends: for every outside digit an exhibited
  square–cube equality inside the windows (verified digit by digit), giving end ≤ max position < 0.5999P
  (`run33.out`, `stride33.out`); largest exhibited bound 0.599881·P. For g = 8, odd q (5 digits incl. m/2 ± 4,
  m − 4) the §2.1 wall: at every wall point one of the two pairs collides (`refl33.out`). Control x = m − 2 ∈ 𝒦₈:
  no collision found in 100,000 samples per end (its K = P + 7 > E), so the test discriminates.
- P = 200,000,083 (≡ 1 mod 3): all six digits of the class (q, v) = (2, ±2) (the two exceptional y = 2P ± 1 and
  four generic ones), both ends: exhibited collisions, ends < 0.513·P (`stride83.out`).
- §3.4 construction itself at both primes, both ε, both ends: k = η(j + 4i), i ≤ √P, hits with p in the stated
  ranges: 111–308 hits for the right parity of j, none for the other (as the proof's parity choice predicts).
These are upper bounds on ends from exhibited equalities, not exact ends: they test the conclusion and the
constructions, not the uniform estimates of §§1, 3, 4.

## Lean (`Eight.lean`, read, not compiled)
States: `lift_mod`/`lift_hit` (δ + lZ mod lP = δ + l(Z mod P), and the lifted hit), `phase` (the polynomial identity of
§3 for the numerator 8P²F), `matched` (the floor identity (4) under explicit margin hypotheses). Scan: only the three
`#print axioms` commands; no sorry/admit/axiom declaration/native_decide/IO/extern/macro. Auxiliary algebra only;
none of the analytic estimates, the counting or the theorem is in Lean.

## What follows, and what remains open at cofactor eight
- From this result alone + Corollary 8(c): conjecture 12 for b = 8P + 1, every prime P ≥ 2·10⁸, unconditional
  (beyond Corollary 8's own inputs: [X5.C] for composite m and Lemma W via Proposition E; XII-8 Theorem 3; [M2]).
- Open: (O8) for primes P₀(8) ≤ P < 2·10⁸ (and 125,000 < P < P₀(8) until the exact run to 1.6·10⁷ finishes; bases
  ≤ 10⁶ are done). No class is left out for P ≥ 2·10⁸. The τ = ±24 end bound (PR 38) is not on the path.

## Not checked
Lean not compiled (A's task). XII-5 Lemmas 1–8, XII-7 Lemma R and Corollary 8's inputs taken as refereed (their
statements and hypotheses matched to each use). The uniform estimates were tested only through their conclusion on
~90 constructed digits at two primes, not on all digits of any base ≥ 2·10⁸ (1.6·10⁹ digits: out of reach).

## Rule breaches
None. Nothing under /tmp; all eventeo runs one niced foreground process (< 10 min each, ≈ 25 CPU-minutes total) in
`~/research/contrib-check-pr36-b/`. A `ps` listing on ivory incidentally displayed another agent's command line
(referee A's running ssh command); no file of referee A was read.
