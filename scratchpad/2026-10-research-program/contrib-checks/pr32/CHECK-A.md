# PR 32 (`cofactor-seven`, issue 31): referee A

Contribution: `~/.cache/nc-steward/pr32/contrib/lumen/cofactor-seven/` (PROOF.md, NOTES.md, Seven.lean; scripts read,
not run). Working files: `contrib-checks/pr32/A/` (FIRST.md written before the proof was read; `margins.py/.out`,
`ends.py`, `validate.out`, `classes_*.out`, Lean logs). Compile and exact tests on eventeo, `~/research/contrib-check-pr32-a/`.

## Verdict

**PROVED AS STATED** (relative to the cited, previously refereed inputs: [C12]; XII-5 Lemmas 1–8, not Theorem C;
XII-9 Theorem W; XII-7 Lemma R). I found no gap. Two slips in wording (below), neither affecting a margin.

## Statement that may be recorded

For every prime P ≥ 3,603,600 (the smallest is 3,603,619), m = 7P, b = 7P + 1: every digit 1 ≤ x ≤ m − 1 has
J(x) < m/10 and K(x) < m/10; hence base b has no nice two-run number.

- It contains (O7) of XII-14 §6 for every prime P ≥ 3,603,600 (it proves the bound for all digits, not just the
  classes q even, τ odd).
- The consequence follows directly from the closing argument of Theorem U (XII-14 §4, last paragraph: J(0) = 0,
  J(m) ≤ 1, K(m) = 2, u + v = L > m/5, m > 20). It does not need Corollary 7, and so not [X5.C]; that is a strict
  gain over "Corollary 7 + (O7)", which rests on Theorem C of XII-5 at r > 1 (XII-14 §8 item 1).
- **Open for d = 7:** the primes P < 3,603,600 not covered by exact computation. The all-digit run covers b ≤ 10⁶
  (P ≤ 142,857); after the 1.6·10⁷ run, P ≤ 2,285,714. So 2,285,714 < P < 3,603,600 stays open (142,857 < P < 3,603,600
  until that run finishes). No class is left out above the threshold.

## The proof, step by step (what I checked)

**§1.** E = ⌈m/10⌉, T = ⌊(E − 5)/2⌋; windows from XII-5 Lemma 2; P ∤ x (else m/g = 7). (1) is XII-5 Lemma 6 for any
nonnegative square weight with V(0) ≤ 1 (the h = 0 term is V(0)/2, the boundary < 8/b³ uses |U|, |V| ≤ 1): correct.
For P ∤ h: P | ℓ and P ∤ X give P | r, r ≥ P > T, |U| ≤ √r/T ≤ √m/T. **The thirteen frequencies are complete:**
h ranges over 0 < |h| < 2m = 14P, and the multiples of P there are exactly ±jP, 1 ≤ j ≤ 13. For these h/m = j/7: r = 7
(7 ∤ j, 7 ∤ x), r = 1 (j = 7, or 7 | x since then e₀ = 7), β = jX/(7m). (2) is Lemma 8 with η = 0 (r odd). The
r = 7 split (one summand at distance θ/7, six at ≥ 1/14, 6·49/T² = 294/T²): correct.

**§2.** Median choice: .161 + 13·.026 < .5 gives some j with |U(jP)| ≥ .026. Then |τ| ≤ 170.0 (7 ∤ x, r = 7), ≤ 39.5
(j = 7), and |t| ≤ 5.64 (7 | x; β = jY/P, Y = X/49, qX = 7a·m + 49t). The reduction by gcd(q, ζ) (resp. gcd(q, a))
is legitimate, and after it q even forces τ (resp. t) odd (m, P odd). **Odd-wall use:** only for reduced q odd. The
hypotheses of [X9.W] as stated in XII-9 (m = G·M, G = 7 odd, M = P an odd prime, q ≥ 1 odd, M ∤ τ, M ≥ 100Gq|τ|)
hold: the residue is τ (|τ| ≤ 180) or 49t (|49t| ≤ 245), and 100·7·13·245 = 2,229,500 ≤ P. The bound is
P/2 + 553 + √(182P) = 0.5073·P < 0.7P. **No odd wall is used for even q.** No inverse modulo 7 is used: the 7 | x case
keeps the lifted equation qY = Pa + t modulo P.

**§3 (7 ∤ x, q even).** Non-multiples of q: θ ≥ (1 − 13·180/m)/q ≥ .0833 (gcd(q, ζ) = 1), |U| < 1.8·10⁻¹⁰. Multiples:
θ = l|τ|/m, (3) < .379 (exact .37797). q ≥ 6: 2W(6P/b) + 2W(12P/b) = .6589, total .4187 < .5. |τ| ≥ 64: .4421 < .5.
Left: q ∈ {2, 4}, |τ| ≤ 63. Separation: q²ν³ ≡ r³τ² (mod P) (from s³ ≡ X², qX ≡ τ); 16·45³ + 8³·64² = 3,555,152 < P;
v₂ mod 3 excludes equality: correct. Sine-squared weight: V(0) ≥ (1 − D_T(s/m))/2 ≥ .4904 (the separation at r = 1
gives ‖s/m‖ ≥ 46/m). I re-derived c(u) = ∫₀¹ sin²(πt)e(−ut)dt, |c(u)| = |sin πu|/(2π|u(1 − u²)|), and (4) including
the identity −hℓ/b = −hℓ/m + (h/b)(ℓ/m). The lemma Σ_p |c(λ(p − t))| < 1.5: their pieces sum to 1.4806; a grid over
λ ∈ [.999, 1], t ∈ [0, 1/2] gives at most 1.062. The change of variables h = l + p + kb, r − h/b = (m/b)(p − l/m) is
a bijection and Σ_k W = 1: Σ_h W|V| ≤ 1.5·m/T (gcd(s, m) = 1). Costs: .1195 (< .121); |V(jP)| ≤ .0352 (< .037);
final .2051 < .245.

**§4 (7 | x).** |t| ≥ 2: .4722 < .5, so |t| = 1. Square coordinates: from XII-5 Lemma 1(a),(b), with 7 | s,
N = 7u_p + ρ and [N ≥ s] = [u ≥ σ] (low), [N + s ≥ m] = [u ≥ P − s/7] (high), 1 ≤ σ < P: correct for both ends.
(5) verified by expansion (and in Lean). Choice of k₀: the class-i images form the lattice c₀ + (7/q)ℤ (gcd(a, q) = 1);
|d₀| ≤ .6370 at q = 2 (≤ .639). d⁺ − d⁻ ≤ .751; the arc interval lies strictly inside (σ, σ + P) because d⁻ ≤ 0 ≤ d⁺,
so the lift of z is the integer in the interval, and the margins 4 give the hypotheses `lo`, `hi` of the Lean
lemma. **Quadratic hits are actual digit matches**: the cube digit is 7z + ρ + [z ≥ σ] and the square digit is
7u_p + ρ + [u_p ≥ σ] with the same ρ, σ, for both ends and both signs of t (the Lean lemma has no sign condition).
Lemma R (XII-7 §6; I re-read its proof: Gauss sum √M for odd M, leading coefficient 7Yq² a unit, T_i ≤ M) with
(H, S, R) = (⌊.016P⌋, ⌊.349P⌋, ⌊.122P⌋). Separation q²ν³ ≡ 7r³ (v₇ mod 3), 144·26³ + 7·40³ = 2,978,944 < P. M ≥ .1155
(> .114). Count condition 1.2245 > 1.0042. Excluded residues 0, 1, P − 2, P − 1: ≤ 2 pairs each (p ↦ u_p injective
on 2S − 1 < P positions; a quadratic over 𝔽_P has ≤ 2 roots; |n| < H < P).

**§5.** As Theorem U.

## The threshold

3,603,600 = 100·7·13·396 is inherited from XII-14 Corollary 7; this proof does not need it in that form. Its own
binding constraints are √m/T < .004 (needs P ≳ 3.574·10⁶), 3,555,152 < P (separation) and 2,229,500 ≤ P (odd wall).
All margins recomputed at P = 3,603,619 (60-digit decimals, `margins.out`: 0 failures); each is monotone in P (they
depend on P through T/P ≥ .35 − 3/P, ⌊cP⌋/P ≥ c − 1/P, fixed integers < P, and √P). The smallest prime ≥ 3,603,600 is
3,603,619 (≡ 1 mod 3); the contributor tested at 3,603,623.

## Slips (no effect)

1. §2 justifies [X9.W] by "|τ| between 1 and 396"; the bounds actually derived are 180 and 245. True as written.
2. §1 "|U| ≤ √r/T ≤ √m/T < .004": the margin is thin (.003982 at the threshold) and holds only from P ≈ 3.574·10⁶;
   fine for the stated range.

## Exact tests (eventeo, own code `A/ends.py`, stdlib, one niced process)

- Digit formulas (XII-5 Lemma 1, D(k)) against exact b-adic and long-division digits: m = 77, 91, 707, 721 (all
  digits), 7,063 (300 digits), 40 digits each: **0 mismatches**. Incremental J, K against the brute definition of
  [C12], all 706 digits of m = 707: **0 mismatches**.
- P = 3,603,623 (m = 25,225,361) and P = 5,000,081 (m = 35,000,567): every digit of the classes the proof singles
  out (7 | x with qY ≡ t mod P, 1 ≤ q ≤ 13, |t| ≤ 5; 7 ∤ x with qX ≡ τ mod m, q even ≤ 12, τ odd, |τ| ≤ 63), plus 100
  resp. 300 random digits; 555 + 755 digit evaluations. **No end ≥ m/10.** Largest: 0.0488·m and 0.0556·m (7 | x,
  q = 1, t = ±1, an odd class under its wall P/2); largest in an even class (q even, t odd): 0.0171·m and 0.0165·m;
  in the q ∈ {2, 4} unit classes: 0.0005·m. Total CPU about 4 minutes.

## Lean

`Seven.lean` (read in full). Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: **no hits** (only `#print axioms`).
Compiled on eventeo in `~/research/contrib-check-pr32-a/` (setup copied from `pr9-11-review`, package links to the
same targets; no `lake update`, cache or build): `lake env lean -o build/Seven.olean src/Seven.lean` **exit 0**; my
`SevenAx.lean` (`#check @matched`, `#print axioms matched`) **exit 0**; axioms `[propext, Classical.choice,
Quot.sound]`. The file was identical (sha256 d5530c45…) to the contributed one.

What it proves: `Lumen.Seven.matched`: for integers with 0 < P, qY = Pa + t, 0 ≤ ρ < 7, 1 ≤ σ < P, 2 ≤ z ≤ P − 3,
z = Q(n) mod P, |drift| < P² (i.e. |dₙ| < 1), and the lifted margins (z′ − σ)P + P²dₙ ∈ [4P, P² − 4P], the cube digit
⌊(7P + 1)·{P²F(k₀ + qn)/(7P³)}⌋ with X = 49Y equals 7z + ρ + [z ≥ σ]. That is (5) and (6) of §4; I checked that
`digit` is exactly D(k) for X = 49Y, m = 7P. It does not prove the square-digit formula, the arc construction, Lemma R,
the Fourier estimates, or the theorem.

## Not checked

The cited inputs themselves (XII-5 Lemmas 1–8, XII-9 Theorem W, [C12]) beyond reading their statements and hypotheses;
those were refereed earlier. I re-read XII-7 Lemma R's proof but did not test it. No all-digit test of a base in range
(m ≥ 2.5·10⁷). The contributor's `audit.py`/`tests.py` were not run.

## Rule breaches

None. Nothing under /tmp; nothing of mine left running on ivory or eventeo.
