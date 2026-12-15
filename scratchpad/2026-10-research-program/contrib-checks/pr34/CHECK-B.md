# PR 34 (`cofactor-four`, issue 33, (O4)): referee B

Contribution: `~/.cache/nc-steward/pr34/contrib/lumen/cofactor-four/` (PROOF.md, Four.lean, NOTES.md; audit.py,
tests.py, reproduce.sh read only as text, not run). Working files: `contrib-checks/pr34/B/` (FIRST.md written before
the proof was read; constants.py/.out; exact4.py and its outputs scan.out, scan2.out, walls_arc.out, walls_small.out,
digits_validate.out). Exact tests ran on eventeo in `~/research/contrib-check-pr34-b/`, one niced process at a time.

## Verdict

**PROVED AS STATED** (four minor slips, no gap).

## Statement that may be recorded

For every prime P ≥ 36,000,000, b = 4P + 1, m = 4P: every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < P/2 + 140 if x is even
and J(x), K(x) < 3P/10 − 150 if x is odd (J, K the ends of [C12]). With XII-14 Corollary 4 (= XII-2 Lemma 5, valid for
every odd prime P) and [C12] (J(0) = 0, J(m) ≤ 1, K(m) = 2): **base 4P + 1 has no nice two-run number for every prime
P ≥ 36,000,000.** This settles (O4) of XII-14 §6, both parts, with explicit O(1) = 140 and 150, for P ≥ 36,000,000.

## Foundations first (what (O4) needs; written before reading the proof)

Corollary 4: a nice two-run word of 4P + 1 cannot have both digits even (Lemma 5: n even ⇒ n²(n + 1) ≡ 0 mod 4, but
n² + n³ ≡ m/2 ≡ 2 mod 4; re-derived, and 0 counts as even). So only (even, odd), (odd, even), (odd, odd) pairs and the
edge digits remain. With bars E_ev = P/2 + 140, E_odd = 3P/10 − 150 (strict): mixed sum < 4P/5 − 10 < L = ⌈(4P + 2)/5⌉;
odd + odd < 3P/5; a = m forces c odd with J(c) ≥ L − 2 > E_odd; c = m forces a odd with K(a) ≥ L − 1; c = 0 impossible.
So the even bar may sit far above m/10 (at the coset law m/8): even–even end-passing pairs are killed by Corollary 4
whatever their length, and the bars need only E_ev + E_odd ≤ 4P/5. The 20 end-passing pairs of the KT-0 data at d = 4
are all even–even (classes gcd(x², m) = 4). The bars are the right ones for both J and K.

## The proof, step by step (all re-derived)

- §1 (1): XII-5 Lemma 6 with nonnegative square weights of total V(0) ≤ 1: h = 0 term V(0)/2, dropped tail ≤ V(0)·ε_b
  < 8/b³. Correct (a one-line extension not stated in XII-5). Windows: low cube −E…−1, high 2…E − 5 (z₃ ≤ 2), squares
  2…E − 3 (z₂ ≤ 1). P | x is impossible (square progression has period ≤ 4). Correct.
- §2 even (x = 2h, Y = h³): frequencies P ∤ h have r = P (checked against XII-5's definition of r, e₀); jP has r = 1,
  |U| = D_T(jY/(2P)). Gives (3) qY = 2Pa + t, q ≤ 7, 0 < |t| ≤ 11, gcd(a, q) = 1.
- §2.1 odd q: identity (4) and F(k₋) − F(k₋ − 8q) ≡ −32tq(e + 8) + 16t/P (mod 4P) re-derived; after ×λ the distance is
  (8|t|/P)(q(e + 8) − 2λ), exceeding the failure window 2λ|t|(e + 16)/P iff 8q(e + 8) > 2λ(e + 24): 72 > 50λ, 80 > 52λ.
  Wrap cases = XII-14 Lemma W Step 3. Covering: 2(E − 7) − 252 ≥ P for E = ⌈P/2 + 140⌉. Correct.
- §2.2 even q: all cases exhausted (|t| ≥ 4; |t| = 2, q ≥ 4) leaving q = 2, Y = Pa + ε, a odd, h even. Correct.
- §2.3: F(k₀ + 2n) = 4Q(n) + ρ + 1 − σ/P + d_n holds exactly (not only mod 4P); square formula y_p = 4u_p + ρ + [u_p ≥ σ]
  and the rounding argument with the lift z ↦ z + P re-derived; d₀ choice (general .6 + 12/P, special .1 + 15/P) correct.
- §2.4: Lemma R (XII-7 §6; re-derived; also re-derived by both XII-7 readers) gives (6); M > .13 (small frequencies via
  ν³ = r³ in ℤ ⇒ s′ ≡ 1, excluded), special case M = 1 with square positions selected inside the arc; bad z ≤ 8 pairs.
- §3 odd: Cases I/II from j ≠ 4 / j = 4; the separation |(i − h)s|_m > 70 (q²ν³ = i³τ² in ℤ, 2-adic and mod-4 argument);
  smooth weight (7) with the change of variables (h, i) ↔ (l, k, u) checked; the median subcase |s|_m < 70 (≤ 4 runs);
  Case II |τ| ≥ 11 and |τ| < 11 (⇒ x ∈ {1, m − 1} or full separation); x = 1, m − 1 by explicit collisions. Correct.
- Case split exhaustive: digit parity × parity of q (even) or I/II (odd), plus P | x.

## Slips (none affects a conclusion)

1. §2.3 special choice: moving inward costs ≤ .1 + 12/P plus the 3/P of the constant, i.e. |d₀| ≤ .1 + 15/P (text
   .1 + 12/P); still < .11.
2. §3.2: the progression splits into at most 4 runs (T·70/m < 2.63), not 5; harmless.
3. §3: in Case II (r = 1) the bound is |τ| ≤ 38, not 110; harmless.
4. (1) is stated "by XII-5 Lemma 3 and the averaging step of Lemma 6" but uses weights with V(0) ≤ 1, which XII-5
   does not state; the extension is immediate (above).

## Recomputed and tested

- `B/constants.out`: every scalar margin at P = 36·10⁶ (all costs ∝ 1/√P, so P₀ is the worst case), exact Fractions
  where tight: even median .02133 < .022; odd median .11868 < .12; smooth .08901 < .09; |τ| bound 107.56 < 110; even
  |t| 11.39 < 12; 2W ≤ .9092/.5000/.0908; D_T(1/P) .811 < .84; M ≥ .1344; (H/P)(S/P)M√P = 4.86 and 7.50; c-sums 1.062
  < 1.5 and .00243 < .006; 49·70³ + 8³·110² = 23,002,200 < P; Case I .2132 < .245; Case II .2328 < .245, .4248 < .5;
  bars against L. All hold. The binding constraint for 36·10⁶ is the odd median cost .1187 < .12 (and .0890 < .09).
- `B/scan*.out` (own J, K from the [C12] definitions; validated on KT-0 data: K(m − 2) = 15,012 at P = 30,011,
  J = 10,671 for x = 85,020 at P = 42,509): all digits of 4P + 1 for P = 1009, 2003, 3001, 5003, 10007, 20011, 30011.
  Max even end = K(m − 2) = (P + 13)/2 = P/2 + 6.5 every time; max odd end .161P, .117P, .114P, .078P, .058P, .042P,
  .035P (at P = 1009 above 3P/10 − 150, outside the claimed range); end-passing pairs 2, 4, 3, 0, 1, 2, 0, **all
  even–even**; class-(5) digits (incl. 2P ± 2) have ends ≈ P/4 or less.
- `B/walls_*.out`: §2.1 at every wall in [−2P, 2P] of every even digit with odd q ≤ 7, |t| ≤ 12: neither pair 0 times for
  P = 2003 … 100,003 (only the second pair 5–11 times per P, so it is needed); one failure at P = 1009, where the
  hypothesis "shift < 1/2" is violated (shift 1.78): the control fails where it should.
- `B/walls_arc.out`: §2.3 square formula on 36,048 positions (both ends, all class-(5) digits), cube formula on 2,200
  sampled (k₀, n) meeting the rounding conditions, identity exact: 0 mismatches.

## Lean (`Four.lean`; not compiled, by assignment)

Scan for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro, syntax, native_decide, sorry,
admit, axiom, opaque: **no hit** (only `#print axioms reflect`). It states: with raw(P, Y, k) = (4P + 1)(8Yk(k − 1)P²
+ 4YkP + Y) (= 8P³·bF(k)/m, checked) and label = ⌊raw/8P³⌋ mod b (= D(k)), if qY = 2Pa + t, t(2k + qe − 1) + a = PL
and the integer size inequalities on d, f, g (the §2.1 comparisons ×8P³, checked against my derivation) hold, then
D(k) = D(k + qe) or D(k − 8q) = D(k + q(e + 8)). It proves the §2.1 collision step only; the size inequalities, the
wall choice, covering, and everything else are on paper.

## Not checked

The Lean compile (referee A's task). Exact ends at P ≥ 36·10⁶ (out of reach). No computation is part of the proof.

## What remains open for d = 4

Primes 250,000 ≤ P < 36,000,000 (bases 10⁶ < 4P + 1 < 1.44·10⁸); after the run to 1.6·10⁷, 4·10⁶ ≤ P < 3.6·10⁷.

## Rule breaches

None. While locating the State section of PLAN-2026-12-13.md (after this report's analysis was complete) its top lines,
including referee A's one-line verdict for PR 34, were displayed; I read no file of A's.
