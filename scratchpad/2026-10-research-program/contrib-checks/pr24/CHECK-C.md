# PR 24, referee C (third reading): `contrib/lumen/c12-bridge`

Referee C. I worked from 2026-12-15 05:11 UTC to about 05:30 UTC (`date -u`), alone and without subagents. I ran no contributed script and compiled no Lean.

Files are in `contrib-checks/pr24/C/`:
- `FIRST.md`. The theorem sits at the top of PROOF.md and I opened the file whole, so this note was written after one pass over the full text. It records the plan of tests made before checking any step.
- `smalltests.py`, with outputs `small1.out` and `small2.out` (two seeds).
- `ledger.py`, with output `ledger.out`.

Both scripts ran on ivory with nice 19, ionice 3, a 1.5 GB cap and a 300 s timeout. Each took a few seconds, and load was below 2.5 before every run. Nothing ran on eventeo.

I did not open `pr24/CHECK-A.md`, `CHECK-B.md`, `A/` or `B/` until every section above "Against the two earlier reports" was written.

## Verdict

**PROVED AS STATED.** I found no gap. The slips listed below change no constant and no threshold.

## Recordable statement

Let m = b − 1 ≥ 10^72,000, with no condition on how m factors, and let L = ⌈b/5⌉. Take digits 1 ≤ a ≤ m and 0 ≤ c ≤ m, where a = c, c = 0, c = m and a = m are all allowed, and lengths u, v ≥ 1 with u + v = L. Then the square and cube of n = [a]^u[c]^v together use at most (1 − 10^−12,000)·b distinct digits.

**Corollary.** In these bases no nice number has a root with at most two runs.
- A root of length l has a square and cube of b digits in total, so b lies in [5l − 3, 5l] and l = ⌈b/5⌉. When b ≡ 1 (mod 5), no l exists at all.
- A one-run root is the case a = c.

**Threshold.** My own ledger supports the argument as written for all m > 4·10^70,844. The binding inequality is the additivity of the lifts (below). If the heights are kept unrounded, it holds from about 10^70,842. I record the stated 10^72,000.

## 1. Imported lemmas and their hypotheses (point 1)

The proof cites c12-density (CD) for §§1–2 and Chain.lean for one identity. Every step that changed was re-proved in PR 24 itself, and I checked each of those afresh. For each import I give the exact place in CD, the hypothesis it needs, and whether the new use meets it.

| # | Import (CD place) | Hypotheses there | New use | Met? |
|---|---|---|---|---|
| I1 | Padded model, expansion (mn)^p, model labels F_p, margin of p+1 places per interval (51 places in all), floor protected by coprimality (CD §1, eq. (1)) | Tail ≤ 2^p b^(−p−2) from Σ\|Z_e\| ≤ (2m)^p. No size condition on m. | Same F_2, F_3, same intervals and margin | Yes |
| I2 | Phase-zero bookkeeping and the bounds missing ≤ 2δb+57, excess ≤ 2δb+61 ≤ 3δb (CD §1) | Only δb ≥ 61. CD's own δ is never used. | δ = 10^−12000 and b > 10^72000, so δb ≥ 10^60000 | Yes |
| I3 | Linear block form N_i + λ(N_i); injective on one period; total truncation cost ≤ model excess, summed over any disjoint family (CD §1) | Disjoint positions only | Anchor, all squares, split cube classes | Yes |
| I4 | Split on m \| dX into d linear classes (CD §1) | m \| dX | d = \|D\| on zero-remainder cube gaps. I re-derived it: the second difference d²X ≡ 0 and the fractional step dX/m is an integer. | Yes |
| I5 | Linear lemma ‖F̂‖_{ℓ^1.01} ≤ C_* = 2·10^6 for every truncated linear block (CD §2) | None: it is uniform in m, the step and the factorisation (checked by pr12 A/B/C) | Anchor; the norm of f summed over at most 5 + 9·10^1929 blocks | Yes |
| I6 | Forcing (CD §2) | An anchor with ≥ b/50 positions; a disjoint cube block; 3δ ≤ 1/A | Re-done in the text with anchor density 1/20, which is ≥ 1/50. I recomputed the inequality exactly (ledger): (ρ/(40C_*))^{101/99} ≥ 2ρ/10^13 at ρ = 10^−146, tightest at the low end; the long end at 1/400 also holds | Yes |
| I7 | Binning e(hd/b) = Σ c_j e((h+jb)φ) with M = m³, \|c_j\| ≤ min(1, 2/(1+\|j\|)), Σ\|c_j\| ≤ 20L_0 (CD §3) | None beyond L_0 = 10 + log₂ b | Same | Yes |
| I8 | On classes mod 2r, (p/r)P(i) is constant mod 1, the step is −2pX/m, and \|S_j\| ≤ r/\|E\| (CD §3) | E ≠ 0, which needs 2\|p\|g < m | Same: 2\|p\|g ≤ 10^25006 < m. Tested exactly (P-constancy 12,903 cases; step bound 4,580 sums) | Yes |
| I9 | Integer form of (4): t\|E\| + 2\|pτ\| < m forces tE = 2pτ (CD §3, (3)) | That inequality | Ledger: left side ≈ 10^35236.5 < m | Yes |
| I10 | X values: ends a², −c² and a³, c³; X_1 = c²(3a−2c) on [v, v+w); X_7 = a²(3c−2a) on [2L+v−w, 2L+v); coefficient sum ≤ 64 (CD §5) | None (algebra) | Same, and also used for the short-regime grouping | Yes: exact polynomial expansion for all 435 pairs (u, v) with 2 ≤ L ≤ 30. No junction lies inside the X_1/X_7 intervals, including u = v, u or v = 1 and 2v = L |
| I11 | Short-regime grouping giving X = x³, −2x³, x³ (CD §5.1) | 3v < L (v = w) or 2u < v (u = w) | Both follow from 3w < L, and w < m/10^145 gives that | Yes, tested every case with 3w < L |
| I12 | Length lemma l = ⌈b/5⌉ (CD theorem, pr2) | Niceness | Same | Yes |
| I13 | Chain identity z_{h0}·ℒ(G(P)) = 6·ℒ(D(P−P²)) (`c12-effective/Chain.lean`, `chain`) | For pairs and triples in S summing to h0: the lifts add, or ℒ of the product is 0 | Additivity is proved for exactly those, with z_0 = 0 | Yes |

**Not imported.** The new proof does not use CD's frequency lemma (2)/(3), the hypotheses G, A ≤ m^{1/12}, or the §4 obstruction with its condition H^300 ≤ m. It replaces them with (3)/(4) and §§4–5. Two old relations therefore disappear:
- CD's μ ≤ 19/20 is no longer needed, because h0 comes from the anchor and not from μ − μ².
- CD's |z_{h0}| ≥ H^−4 is replaced by §4's argument.

I looked for any old size relation used silently and found none. Every constant was recomputed at the new sizes (ledger, 77 checks, all OK).

## 2. The new inverse estimate (3)–(6) (point 4)

**(5) is correct.** The phase difference φ(i+l) − φ(i) is linear in i with slope νXl/m. This holds because P(i+l) − P(i) = lX·i + const. The rest of the derivation:
- d_j = m/gcd(νX, m) = q/gcd(h+j, q), because gcd(X/g, q) = 1.
- The multiples of d_j among the shifts number at most (N−1)/d_j, and each contributes at most N.
- Each of at most N/d_j + 1 groups contributes at most d_j(1 + ln d_j) in its nonzero classes.

This gives |Σ|² ≤ N + 2N²/d_j + 2(N + d_j)(1 + ln d_j). Since 1 + 4(1 + ln m) ≤ 5L_0, the normalised form is (5). The estimate is uniform in m and in its factorisation, because only d_j enters.

**Tested exactly.** I tested the sharp unnormalised form on 5,136 sums (two seeds). The moduli were 210, 2310, 30030, 60060, 720, 5040, 1024, 729, 1000, 1155, 4096 and 997. The tests used intervals of length 1 to m, random coefficients Z_j, prescribed gcd(X, m), and ν with large gcd(ν, m). There were no failures; the worst ratio was 0.39 of the bound.

**Spacing.** Two remaining j satisfy q | d_j d_{j'} (j − j'), which is `separation` in Bridge.lean. So |j − j'| > q/m^{3/4} ≥ m^{22/100}; the text claims only m^{21/100}. This needs g ≤ m^{3/100}, which holds from m ≥ 10^70,000. I tested it exhaustively on 3.97 million pairs with q ∈ {210, 360, 1001, 2310, 4096, 30030, 7919}, all j in [−3q, 3q) with d_j ≤ √q.

**The rest of the inverse estimate.**
- The cost is 64·L_0·m^{−3/16} < 1/(2A) for all A ≤ 10^10402. This holds from about m ≥ 10^55,500.
- (6) follows with |c_j| kept.
- r | g·d_j, and |z||c_j| ≤ 4 because |h| ≤ b/2.

Both height bounds and (4) follow exactly as written.

**The length gain is real.** Only the remainder pays 1/ρ, once, through A = 10^13/ρ. The multiplier pays (Aρ)² = 10^26. At the shorter end this gives multiplier ≤ 10^246.1 and remainder ≤ 10^404.5.

## 3. The two regimes (point 2)

The regimes w < m/10^145 and w ≥ m/10^145 are exhaustive, and the boundary w = m/10^145 falls in the long regime.

**Long-regime constants hold at the boundary**, checked exactly:
- w − 4 ≥ b·10^−146, so ρ ≥ 10^−146.
- w − 3 − 3δb ≥ m/(2·10^145), so the square gcd is ≤ 2·10^145.
- (2·10^145)³ ≤ (10^218)², so the cube gcd is ≤ 10^218.
- The valuation lemma gcd(y³,m)² | gcd(y²,m)³ holds: I proved it per prime and tested it on 40,000 random pairs.

**Short regime.**
- 3w < L gives separated groups, each spanning at most 3w; this was tested.
- The omission cost is 12w/b < 12·10^−145 ≤ η/10 − 9δ.
- Only x³ enters, so a shorter digit 0 or m is harmless.
- The longer digit x is never 0 or m, because gcd(x², m) ≤ 20.

**Long regime.**
- 0 and m are excluded at both ends by gcd(y², m) ≤ 2·10^145.
- a = c gives U = V (both are below m in size), so 27U − 8V = 19U ≠ 0.
- u = v is covered: the X_1/X_7 intervals are correct when 2v = L.
- u or v = 1 always falls in the short regime.

## 4. The square anchor (point 3)

I proved (10) myself.
- On the anchor F, f = 1 − l ≤ 0 because l includes F. By Parseval, F̂(0)·μ ≤ Σ_{h≠0} |F̂(h)||f̂(h)|.
- F̂(0) ≥ 1/20, because the truncated longer square end has at least m/10 − 3 − 3δb ≥ b/20 places.
- μ ≥ (m/10 − 8)/b ≥ 1/20, because the longer cube end is retained unsplit in both regimes. In the long regime, |D|·10^218 < m.
- ‖f‖₂ ≤ 2, because ‖f−f²‖₁ ≤ 10^−3000.
- C_*^{1.01} ≤ 10^7, since (2·10^6)^101 ≤ 10^700.
- The split gives 2·10^{−3.925} + 10^{−2.85} ≤ 1.658·10^−3 < 1/400. I checked this exactly with rational upper bounds raised to integer powers.

**Neither bound depends on B.** Only C_*, ‖f‖₂, F̂(0) and μ enter, so the bound does not depend on how many blocks were split.

**The edge cases:**
- **The longer square end is short?** Impossible: max(u, v) ≥ L/2 ≥ m/10.
- **u or v = 1:** short regime; the anchor is unaffected.
- **a = c:** the anchor is a single run, and the argument is unchanged.
- **c ∈ {0, m}:** if c is the longer digit, its square end has step 0 or m², period 1, and truncation cost ≈ m/10 > 3δb. So the case contradicts the excess bound. The text covers this through "length ≥ m/20 ⇒ gcd(x², m) ≤ 20". If c is the shorter digit, the anchor is a.

**The tiny lift.** If |z_{h0}| < 10^−16, then j = 0, since otherwise |z| ≥ b/(2m). So z = h0/m with r = m/gcd(h0, m) > 10^16. The anchor step ∓x²·p/r is non-integral modulo 1, because r ∤ x² (r > 20 ≥ gcd(x², m)). The complete periods of order r/gcd(x², r), which divides r, vanish. This gives |F̂(h0)| ≤ r/b + 2π·10^−16 < 6.4·10^−16 < 10^−15, which contradicts (10).

## 5. The exponent ledger (point 5)

`ledger.py` makes 77 checks, all OK. It covers every inequality in §§1–5 and both rows of both tables. My table values:

| | log W | log ‖P−f‖ | log ‖D‖ | log ‖P−P²‖ |
|---|---|---|---|---|
| short | 9.48 | −65.26 | 19.54 | −55.30 |
| long | 2061.38 | −4169.31 | 1995.99 | −2107.45 |

The final comparison is 10^−16·(10^−10 − 10^−43) > 6·10^−34. The short regime gives the larger right side.

**The requirements that depend on m** (least log₁₀ m):

| Requirement | Least log₁₀ m |
|---|---|
| Lift additivity, 4·10^{3·22906+2126} < b (**binding**) | 70,844.6 |
| The same, unrounded heights (r ≤ 1.6·10^22905, \|p\| ≤ 6.4·10^22905) | 70,842.0 |
| g ≤ m^{3/100} | 70,000 |
| Spacing cost < 1/(2A) | ≈ 55,500 |
| (4) integer equality | 35,236 |
| 2\|p\|g < m | 25,006 |
| \|D\|·10^218 < m | 2,147 |
| r_{h0}/b < 10^−17 | 2,143 |

All of these are monotone in m. The margin at 10^72,000 is 1,155 decimal orders on the binding inequality.

## 6. From the deficit to no nice two-run root (point 6)

A nice root has D_b(n) = b > (1 − δ)b and total length b. Total length b forces l = ⌈b/5⌉, as in §Recordable statement. At most two runs means n = [a]^u[c]^v with u, v ≥ 1, a ≥ 1 as the leading digit, and c arbitrary; a single run is a = c with u = L − 1 and v = 1. The theorem covers exactly this set. The corollary follows.

## Gaps

None.

## Slips (none changes a constant)

1. **Notation is overloaded.** s is the linear step (§1), the spacing (§2) and the cutoff exponent (§4). D is the digit count, the multiplier (§3) and the lifted sum (§5). r is a lift denominator and the X_1 multiplier. q is m/g (§2) and the product multiplier (8). W is Σ jZ_j and the coefficient mass.
2. **§2: the spacing exponent is understated.** The text claims s ≥ m^{21/100}, but s ≥ m^{22/100} holds. This is harmless.
3. **§4, "This contradicts (10)": an omitted line.** It leaves out the sum r/b + 2π·10^−16·F̂(0) ≤ 6.4·10^−16 < 10^−15. The missing line is that sum.
4. **§1: the anchor's period truncation needs one more sentence.** For a longer digit 0 or m, the truncation would cost far more than 3δb, so the excess hypothesis excludes it. The text implies this but does not say it.
5. **§4 (11): slack in the constant A.** The forced block has |Ĵ(h)| ≥ η/10 = 10^{−s−1}, so A = 10^{s+1} would do. The text takes A = 10^{s+2}, which is harmless slack.

## Lean (`Bridge.lean`; not compiled, by brief)

The file states three results:
- `compress`: the four congruences (9) and, internally, 3rVa ≡ Cc.
- `linearFactor`: d | m and d | 3a − 2c imply d | 27U − 8V.
- `separation`: q | r(h+i) and q | s(h+j) imply q | rs(i − j).

Each matches its use in the text. I also checked (9), the bold identity and the linear factor on 20,000 random integer cases each, with no failure.

**Scan.** The only hits are `#print axioms` on lines 68–70, which is benign. There is no `sorry`, `native_decide`, `axiom` declaration or IO.

**Scope.** These are auxiliary algebraic facts, not the theorem.

## Not checked

- **CD's linear lemma, not re-derived.** I did not re-derive the ℓ^1.01 Young-inequality proof in CD §2. I relied on the three pr12 reports, and checked that the statement used here is that one, with no hypothesis on m.
- **The digit model, not tested at small b.** I did not test it exactly on true digits of small b (A did, up to b = 80).
- **(3) end to end.** (3) cannot be exercised at a small m where its cost condition holds. I tested its components only: (5), the class-step bound, P-constancy and spacing.
- **Chain.lean, not recompiled.** I re-derived the identity by hand and read the hypotheses of `chain`.

## Against the two earlier reports

I read CHECK-A.md and CHECK-B.md after writing everything above. All three of us reach **PROVED AS STATED**. All three find the same binding inequality, lift additivity, at log₁₀ m = 70,844.6, or 70,842.0 with unrounded heights. All three record the same statement at 10^72,000.

**What they found that I missed** (none affects the verdict):
- **A:** gcd(x³, m) ≤ 89, a sharper bound than the text's 400 and my unchanged copy of it.
- **A:** the spacing needs only g ≤ m^{1/25}, which moves that row to 10^52,500. My ledger checked the equivalent condition m⁴ ≥ g^100, but I did not state the relaxed threshold.
- **A:** an exact test of the digit model against true digits for b ≤ 80.
- **B:** δ itself binds only at about 10^−10,402 (from 9δ ≤ η/10), so 1,600 decades are spare.
- **B:** a ledger of where CD's threshold came from, and why each new device (separate multipliers, the anchor, all-bin spacing, quadratic heights) is needed. I did not attempt this.

**What I found that they did not state:**
- **An import-by-import table** (§1 above). For each of the 13 imported steps it gives the exact CD place and hypothesis, and checks that the new parameters meet it.
- **Two old relations dropped.** CD's μ ≤ 19/20 and CD's H-dependent |z_{h0}| bound are no longer used. No imported lemma needs CD's δ, H or its H^300 ≤ m.
- **Slip 3.** The tiny-lift sum r/b + 2π·10^−16·F̂(0) is not written out.
- **Slip 4.** Excluding a longer digit 0 or m runs through the truncation-cost hypothesis.
- **Slip 5.** There is slack in A at modes of S.
- **(5) on larger composite moduli.** I tested it with prescribed gcd(X, m) on moduli up to 60,060, including 30,030 and 60,060 with six distinct prime factors. B went up to 2,310 and A up to 1,500.

**Shared blind spot.** None of the three reports re-derives CD's ℓ^1.01 linear lemma; all of us rely on pr12. That lemma was checked three times there, it is used here with an identical statement, and it is uniform in m. So I do not regard this as an open risk, but it is the one input this PR's checks did not re-derive.

## Rule breaches

None that I know of. Nothing was written under /tmp or /dev/shm. No process of mine remains on ivory, and I used nothing on eventeo.
