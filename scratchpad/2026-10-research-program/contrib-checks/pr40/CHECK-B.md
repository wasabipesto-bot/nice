# PR 40 (`four-bridge`, issue 39; strengthens PR 34): referee B (2026-12-15, 10:14–10:25 UTC)

Contribution: `~/.cache/nc-steward/pr40/contrib/lumen/four-bridge/` (PROOF.md, Bridge.lean, NOTES.md; audit.py,
tests.py, reproduce.sh not run and not used). Base text F = `contrib/lumen/cofactor-four/PROOF.md` (PR 34) in the same
clone. Working files: `contrib-checks/pr40/B/` (FIRST.md written before the proof; scripts and outputs listed below).
Exact tests ran on eventeo in `~/research/contrib-check-pr40-b/`, one niced foreground process at a time.

## Verdict: PROVED AS STATED (relative to F and its cited inputs; minor slips, no gap)

## Statement that may be recorded

For every prime P ≥ 4,000,000 (the argument closes from P ≥ 3,931,001), m = 4P, b = 4P + 1: every digit
1 ≤ x ≤ m − 1 has J(x), K(x) < P/2 + 140 if x is even and J(x), K(x) < 3P/10 − 150 if x is odd. With XII-14
Corollary 4 ([X2.5], P an odd prime) and [C12] (J(0) = 0, J(m) ≤ 1, K(m) = 2), exactly as in F's introduction (checked
by both PR 34 referees): **base 4P + 1 has no nice two-run number for every prime P ≥ 4,000,000.** This settles (O4)
of XII-14 §6 for P ≥ 4,000,000. Open for d = 4: primes 250,000 ≤ P ≤ 3,999,999 until the exact run to 1.6·10⁷ is
finished (it covers exactly bases 4P + 1 ≤ 16,000,000, i.e. P ≤ 3,999,999); no class left out.

## Foundations: where 36,000,000 came from (`B/pr34_margins.py` → `pr34_margins.out`)

All Fourier costs in F scale as 1/√P. Least P at which each of F's inequalities holds with F's constants:
odd Case II, |τ| < 11, smooth weight: .089·√(3.6·10⁷/P) + .51·.280 < .245 → **27,235,621 (binding)**; odd Case I
separation 49·70³ + 8³·110² < P → 23,002,201; odd median .12 + 7·.05 < .5 → 22,476,681; odd Case I smooth →
19,173,434; Case II |τ| ≥ 11 → 13,267,181; even side ≤ 3,408,397 (§2.2, |t| ≥ 4). So 36·10⁶ was a round number above
27.2·10⁶. At P = 4,000,037 the odd inequalities of F fail by −.21 (median), −.16 (Case II), −.14 (Case I smooth), and
the separation by 1.9·10⁷: a genuine new odd-side argument was needed. The even side of F already holds from 3.41·10⁶.

## True room (exact ends, own code; `B/ends.py`, `scan.py`; outputs `scan_small.out`, `cand_4000037.out`)

Digit streams validated against big-integer b-adic and real expansions (`validate.out`: 250 digits × 4 streams × 40
digits, 0 mismatches) and against known values (K(m − 2) = 15,012 at P = 30,011; J(85,020) = 10,671 at P = 42,509).
All digits at P = 10,007: largest end outside the classes |[q x³]_{2P}| ≤ 220, q ≤ 8, is .0587P. At **P = 4,000,037
(the smallest prime above 4·10⁶)**, all 4,544 digits in those classes plus 1, 2, 3, m − 3, m − 2, m − 1, 2P ± 2:
even maximum K(m − 2) = 2,000,025 = (P + 13)/2 (J = 2,000,016) against the bar 2,000,158.5: **margin 133.5, the
real binding one, constant in P**; next even 1,057,512 (x³ ≡ 16), 2P + 2: 1,000,014. Odd maximum 10,854 = .0027P
against 1,199,861: huge room. x = 1: J = 0, K = 7; x = m − 1: J = 1,883, K = 1,545.

## The proof, step by step

- **§1 even:** only F's constants move. Median cost 2b√P/T² = .06399 < .065 ✓; §2.2 totals .4947/.4924 < .5 ✓;
  §2.1 gap 6720/P < 1/2 ✓; §2.4 .0249·.03236·2000 = 1.61 > 1.004 ✓; M > .13 and the arc counts are P-free ✓.
- **§2 odd classes:** median .3556 < .357; Σ_{j≤7} 2W(j/4) = 3.5 exactly (sines cancel), so .04 suffices (needs
  P ≥ 3,903,921); θ and mθ ≤ 120.3 ✓; classes I/II exhaustive and exclusive; inactive θ ≥ .0714 − O(1/m) ✓.
- **§3 parity saving (proved myself):** for odd x, P ∤ h, r = m/gcd(m, h) is m (h odd) or ≥ 2P (h even), so
  |U| ≤ γ(h)√m/T. After h = l + u + kb, b odd, h's parity alternates with k, and W(a) + W(2 − a) = W(1 + a) + W(1 − a)
  = 1/2 for every a, so each parity class of k sums to 1/2 and the k-sum is (1 + 1/√2)/2 = .8536 (exact; numeric
  deviation 1e-16). Used only for odd digits, at either end (any window centre), any frequency sign. ✓
- **§3.1–3.2:** closed forms of |c| for sin² and sin verified by quadrature (1.6e-8); sup_t Σ|c(i − t)| = 1.0611 (sin²;
  the text's "≤ 1.16" is weak but true) and 4/π = 1.2732 (sin); dilation and tail add < .007: L = 1.17, 1.282 ✓.
  Costs (3): .1776 < .179, .1946 < .196 ✓.
- **§4 Case I:** q²ν³ ≡ i³τ² (mod P); 100³ + 5³·121² = 2,830,125 and 49·35³ + 5³·121² = 3,931,000 < P; 2-adic/mod-4
  argument (s ≡ 1 mod 4, 4 ∤ j) ✓ including i = 0. Median sub-case: T·100/m = 3.75 ✓. Smooth: V(0)/2 ≥ .2482;
  |V(jP)| < .0245 / .0849; active weights 3.0 (q = 1), .8284 (q = 3) ✓; total .2295 < .2482 ✓.
- **§5 Case II:** |τ| ≥ 17 excluded (.4805 < .5); separation modulo m: 180³ + 35³·15² = 15,478,875 < m; |τ| a cube ⇒ 1;
  s = 1 ⇒ x = ±1, handled by F §3.3 (re-checked: 8004 < .01m, .051m = .204P < .3P − 160). Sine weight: V(m) = V(−1),
  main terms 2/π and 2/(3π) ✓; V(0)/2 ≥ .3122 > .1946 + .5·.2245 = .3068 ✓.

## Binding inequalities of the new text (`B/pr40_margins.py` → `pr40_margins.out`; least P with the text's constants)

Case I separation q ≥ 3, 49·35³ + 5³·121² < P: **3,931,001** (margin 69,037 = 1.7 % at 4,000,037); median
.357 + 3.5·.04 < .5: 3,903,921 (margin .0044); Case II separation: 3,869,719; Case II sine: 3,788,441 (margin .0054);
Case II |τ| ≥ 17: 3,594,527; even §2.2: 3,408,397 (margin .0053); Case I smooth: 3,274,614 (margin .019). All margins
increase with P (costs ∝ 1/√P, b/T decreasing), so the chain holds for every P ≥ 3,931,001.

## Exact tests of the new lemmas at P = 4,000,037 (`B/sep_test.py` → `sep_test.out`)

All 488 class-I digits (q ∈ {1,3,5,7}, |τ| ≤ 121, A odd): min |(i − jP)s|_m over active j, |i| ≤ 5 is 23,759 (q = 1;
claim > 100) and 10,421 (q ≥ 3; > 35). All 16 class-II digits with |τ| ≤ 15 other than ±1: min_{1≤|i|≤35} |is|_m =
67,611 (> 180). Direct triangular sums U(h) for an odd digit at h odd, ≡ 2 and ≡ 0 mod 4: |U|/(√r/T) ≤ .37.

## Slips (none affects a conclusion)

1. Inherited from F, not repaired: §4 ".245 < .179 + … , a contradiction" and §5 ".623/2 < .196 + … , impossible",
   ".5 ≤ .357 + …": the displayed inequalities are the false ones; read "RHS < V(0)/2, contradicting (1)".
2. Inherited: (1) is used with the new weights w_T·sin² and w_T·sin without restating the weight extension of XII-5
   (immediate: weights nonnegative, V(0) ≤ 1 since f ≤ 1).
3. §4 median: "at most six intervals"; T·100/m = 3.75 gives ≤ 5 runs. Harmless.
4. §3.1: "≤ 1.16" for the sin² mass; true supremum 1.0611 (at t = 1/2). Harmless (weaker).

## Lean (`Bridge.lean`; not compiled, by assignment)

Scan: no hit except four `#print axioms` lines. It states: `aliases` (h − i = l + km ⇒ h = l + (i − k) + k(m + 1) and
(m + 1)i − h = m(i − k) − l), `split_mass` (the ring identity behind the 1/2 per parity), `parity_gain` (2c² = 1 ⇒
(1 + c)/2 < .854), `majorant` (2(1 − 1.43t²) ≤ 1.16(1 − t²)(2 − t) on [0, 1/2]). Local algebra only; not the theorem,
not the Fourier series, not the margins.

## Not checked

XII-5 Lemmas 3–8 and XII-7 Lemma R (cited via F; checked by the PR 34 referees) not re-derived; the median selection
structure of XII-5 Lemmas 4–5 taken from F. Ends of digits outside the classes |[q x³]_{2P}| ≤ 220 at P = 4,000,037 not
computed (covered at P = 10,007 only). No computation is part of the proof.

## Rule breaches

None. While locating the State section of PLAN-2026-12-13.md (after this analysis was complete) its first line,
referee A's one-line verdict for this PR, was displayed; no file of A's read.
