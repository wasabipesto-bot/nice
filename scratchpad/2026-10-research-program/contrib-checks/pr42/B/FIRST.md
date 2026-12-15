# PR 42 (`seven-bridge`), referee B: before reading the proof

**Statement (own words).** For every prime P with 7P ≥ 16,000,000 (i.e. P ≥ 2,285,715), with m = 7P, b = m + 1:
for every digit x with 1 ≤ x ≤ m − 1, both J(x) < m/10 and K(x) < m/10 (J, K the ends of [C12]). Consequence:
no nice two-run number in base 7P + 1 (closing argument of XII-14 Theorem U: u + v = L > m/5, u ≤ K(a), v ≤ J(c),
plus J(0) = 0, J(m) ≤ 1, K(m) = 2). Claimed to need no computation of smaller bases.

**What refutes it.** One prime P ≥ 2,285,715 and one digit x with an end ≥ m/10 (≥ 1.6·10⁶ digits). Or a step of the
S7 (PR 32) chain whose margin fails at P in [2,285,715, 3,603,600) without a valid replacement.

**Foundations (PR 32 = S7) at the new size, my own account (margins computed in `margins.py`).** At P ≈ 2.29·10⁶ the
following inequalities of S7, with S7's constants, FAIL and must each be replaced:
1. §1–2 cost of the frequencies P ∤ h, 2b√m/T² + 8/b³ < .161 (needs P ≳ 3.53·10⁶; value ≈ .200 at the new end).
   Consequently the τ, t bounds derived from η = .026 must be redone, and with them the odd-wall hypothesis
   P ≥ 100·7·q·|res| (q ≤ 13 odd): needs |res| ≤ 251 at P = 2,285,715 (S7 had 245 = 49·5 for 7 | x: if |t| ≤ 6 is
   allowed it breaks).
2. §3 separation for q ∈ {2,4}: 16·45³ + 8³·63² = 3,490,128 (S7 used 64: 3,555,152) < P. Fails.
3. §4 |t| ≥ 2 exclusion: C1 + 1.5·(.911/2)² < .5 needs C1 < .189. Fails with C1 ≈ .20.
4. §4 separation for the mass: 144·26³ + 7·40³ = 2,978,944 < P. Fails.
5. §4 Lemma R count (H/P)(S/P)M√P > 1 + 8/√P: about .95 at P = 2.29·10⁶ with S7's H, S, R, M. Fails.
6. Thin margin |d₀| ≤ .639 (2.5·10⁻⁴), essentially independent of P; a larger H (to rescue item 5) eats it.
Items that survive: (3) of S7 (.379, P-free), q ≥ 6 and |τ| ≥ 64 eliminations in §3 (C1 < .242 and < .219), odd-wall
end bound (553/P + √(182/P) < .2), §3 final count (cost ≈ .150 + 6·.379·.037 < .245).

**Small exact tests.** Margins at P = 2,285,741 (assignment), at the smallest prime ≥ 2,285,715, and the least P
where each closes. Real ends J, K at bases 7P + 1 for such P: all digits of the singled-out classes (7 | x with
qY ≡ t mod P; 7 ∤ x with qX ≡ τ mod m, q even, τ odd small; odd q) plus random digits.

**Where I expect weakness.** The "W mass" reduction: using Σ 2W(jP/b) ≈ 6.5 in place of 13 is legitimate only if
|V(jP)| ≤ 1 for every j (median choice: yes) and if the conclusion is per-j (some j with |U(jP)| ≥ η) — fine; but the
later eliminations that sum over multiples of q must keep the same weighted form. Sign/edge: W(jP/b) vs W(j/7)
(jP/b slightly less than j/7: W larger). The separation arguments: shortening the r-range raises the tail term;
check the tail bound. Lemma R count: a larger H or R cuts into |d₀| and the arc length condition.
