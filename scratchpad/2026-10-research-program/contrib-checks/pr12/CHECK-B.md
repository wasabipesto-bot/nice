# Pull request 12 (`contrib/lumen/c12-density`): referee B

Referee B, 2026-12-14, 23:20–23:35 UTC (times from `date -u`). Read alone; referee A's files not read. No
contributed script run (`audit.py`, `tests.py`, `reproduce.sh` not opened beyond their names). No Lean compiled
(referee A's part). My files: `B/FIRST.md` (statement, written before the proof), `B/ledger.py` + `B/ledger.out`
(exact exponent ledger, 82 checks), `B/smallcases.py` + `B/smallcases.out` (lemma tests). Both scripts ran on
ivory under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 300`, about 1 s of CPU each; nothing on eventeo.

## 1. Verdict

**PROVED AS STATED.** I re-derived every step of §§1–5 and every constant. I found no gap that needs an
argument beyond the text. The slips I found (§4 below) only make constants generous and change nothing.

**Recordable statement.** Let b be a base with m = b − 1 ≥ 10^8,000,000, and let n = [a]^u[c]^v with 1 ≤ a ≤ m,
0 ≤ c ≤ m, u, v ≥ 1, u + v = ⌈b/5⌉; a = c is allowed and no condition is put on the factorisation of m. Then the
number D of distinct digits of n² and n³ together satisfies D ≤ (1 − 10^−700,000)·b. **Hence no nice number in
such a base has a root made of at most two runs.** Niceness gives D = b and a total of b digits. The total for a
root of length l lies in [5l − 3, 5l], so l = ⌈b/5⌉. This is the same as `pr2/CHECK-B.md` and `pr4/CHECK-B.md`, and I
re-derived it in `B/FIRST.md`. The ledger actually closes from m ≥ 10^7,692,000 (H^300 ≤ m with H = T^2564 is the
binding condition), so the stated threshold has slack.

## 2. The attack points

- **§2, uniform linear estimate.** w_h = e((h/b)(λ − y/m)) has cyclic variation of at most π + 4. Summation by
  parts with |1 − e(j/m)| ≥ 4|j|_m/m gives |ŵ_h(j)| ≤ (π+4)/(4|j|) ≤ 6/(1+|j|). The envelope does not depend on h,
  so taking it before summation is legitimate. The geometric sum over a truncated block (N ≤ M) is at most
  M/(b(1+l)) ≤ V, with V's distances replicated g times on Z/m (s/g is a unit mod M). Σ(1+|j|)^(−r*) ≤ 1 + 2/(r*−1)
  = 403 exactly, and g^(1−r*) ≤ 1. Young on Z/m with 2/r* = 1 + 1/p* holds, and the duplicated residue (b → m)
  costs a factor 2^(1/p*) ≤ 2. 2·6·403² = 1,948,908 < C*. Test: domination |Â(h)| ≤ (K∗V)(h mod m) held on 400
  random blocks (worst ratio 0.10; largest ℓ^1.01 norm 3.2).
- **Forcing.** ⟨B, J⟩ = 0, and B̂(0) ≥ 1/50 because the anchor has at least m/20 ≥ b/50 positions. Hölder (101/100, 101) together with
  Σ|Ĵ|^101 ≤ max^99·γ is correct. Each position removed from C is a non-first occurrence of a label in a global
  order that puts B first, so the loss is at most the excess ≤ 3δb. Both table rows were checked exactly:
  (γ/(50C*))^101 ≥ (2/A)^99, and 3δ ≤ 1/A.
- **§3, spacing before the cutoff.** d_j = n*/gcd(ν, n*) because b ≡ 1 (mod m) and gcd(X/g, n*) = 1. Two
  survivors with |j| ≤ m^½ would differ by a non-integer (j − j′)/n* of size at most 2m^(−5/12) < m^(−2/5). The
  discards total at most 40L₀m^(−1/10) + 4m^(−1/10) + 12L₀m^(−31/60) < ½m^(−1/12) ≤ 1/(2A). L₀ ~ log b is the only
  m-dependent quantity in the proof, and it is absorbed here. 200L₀ < m^(1/60) holds at the threshold and stays
  true above it, since L₀ grows like log m. Inequality (4) was re-derived: over m consecutive starting points the
  cross terms are full sums of nontrivial m-th roots of unity, because 0 < |t − t′| < J ≤ d_j. It was tested on
  231,249 (phase, J) pairs with 0 failures. The (p/r)P(k) periodicity mod 2r comes from
  C(x−2r,2) − C(x,2) = r(2r+1−2x), which I checked. In (3) the integer equality qe₀ = 2pτ needs
  288KGA³ < m, and τ ≠ 0 is forced because e₀ ≠ 0.
- **The two choices of H, and truncations across all blocks.** Truncating a block removes only non-first
  occurrences of labels within that block, and blocks have disjoint positions. So Σ_blocks (N − M)₊ ≤ global
  excess ≤ 3δb, whatever the number of blocks (5 + 9T^2562 in §5.2). The idempotence error is
  Σ_y l²(l−1)² ≤ H³·Σ(l−1)₊ ≤ H³·excess. This needs only l ≤ #blocks ≤ H, and
  3H³δ ≤ H^(−22) ⇔ 3H^25 ≤ 10^700,000. With H = 10^25,640 this holds (H^25 = 10^641,000). The number of edits is
  therefore bounded by the deficit alone, uniformly in m.
- **Does any constant depend on m?** No. T, δ, C*, A, G, K and H are all absolute (powers of 10). The only
  m-dependence is L₀, and it is absorbed as described above.
- **§5 algebra.** The intervals [v, v+w) and [2L+v−w, 2L+v) have no interior junction, and their X equals
  c²(3a−2c) and a²(3c−2a). The end values are a³, c³, a², −c². I checked all of this against the symbolic
  expansion (3000 random cases). gcd(X₁, m) divides V²(27U−8V), via 27a³ − 8c³ = (3a−2c)(9a²+6ac+4c²). The four
  lift identities hold mod m in 20,000 random cases. The §5.1 grouping gives (x b^L − x)³ in both cases, with gap
  X values x³, −2x³, x³, and the 12w cost is correct. The c = 0 and c = m cases are excluded by the gcd bounds
  themselves under the hypothesis.
- **Formula (1)** with margin p + 1: 4,333 positions in bases 3–40 (including zero and equal digits), 0
  mismatches at nonzero phase, and every zero-phase position held a true digit of 0 or m.

## 3. Ledger

All 82 exact comparisons in `B/ledger.py` pass. They cover §1 (δb ≥ 61), §2, §3 (at the threshold), §4 at both
H = T and H = T^2564 (every power, including H^(−0.178) ≤ 19/400 and ½H^(−5.2) > 6H^(−6)), and §§5.1–5.2: B′, C,
D, Z, entries ≤ 9T^2560, E ≤ 64T^2562, |D|T^51 < m, G = T^799 with G^12 ≤ m, and the block count and norm ≤ H.

## 4. Slips (none affects anything)

- §1: the model excess is at most 2δb + 10, not 2δb + 61.
- §5.2: |D| ≤ 9T^2560 ≤ T^2561, and the entries are ≤ 9T^2560. The stated T^2562 is correct but loose.
- §5.1 says "replacing b^v by … b^L" for the u = w case. Precisely, summing a group by i + j replaces b^v by b^L
  in the exponent iL + jv. The text reads correctly with that meaning.
- §2: the factor for the duplicated residue is 2^(1/p*), not 2. The bound used is generous.

## 5. Lean (`Density.lean`, read in full, not compiled)

The file contains four results:

- `spacing`: for integers, if n | (h+i)r, n | (h+j)s, |i|, |j| ≤ J, 0 < r, s ≤ D and 2JD² < n, then i = j.
- `defect` and `defect_sum`: ((1−l) − (1−l)²)² ≤ H³·(l − 1)₊ for l ≤ H, and its sum over a Finset.
- `edit`: |1 − (a − d)| ≤ (1 − a)₊ + (a − 1)₊ + d.

These are the elementary inequalities of §§3 and 5. No Fourier estimate, assembly step or main theorem is stated.
The scan found only the three `#print axioms` lines (the "axiom" pattern). No `sorry`, `native_decide`, `IO`,
macros, or the like.

## 6. Not checked

- The Lean compile (referee A).
- The cited `Chain.lean` and `Lift.lean` correspondence. The §4 contradiction and the §5.2 algebra were
  re-derived on paper and by test instead.
- Real-digit tests at large b, which are infeasible. The general analytic lemmas rest on my derivations above.

## 7. Rule breaches

None. Nothing was written under `/tmp`. No subagents. No contributed code was run.
