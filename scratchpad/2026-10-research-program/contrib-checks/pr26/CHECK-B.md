# PR 26 `clt-rate`: referee B

Written 2026-12-15 05:03 UTC (`date -u`). Working files: `contrib-checks/pr26/B/` (`FIRST.md` written before the
proof was opened, after reading the foundations; `b_params.py`, `b_transfer.py` and their `*_out.txt`). No
contributed script was run; referee A's files were not read.

## Verdict: PROVED AS STATED

## Recordable statement

For every integer b ≥ 2^100 with b mod 5 ≠ 1, with n uniform on I_b = `Niceness.I b` and D(n) = `distinctLetters b n`,
sup_x |P(D(n) ≤ m(b) + xσ_b) − Φ(x)| ≤ 100(ln b)^(3/4) b^(−1/4), where m(b) = b(1 − (1 − 1/b)^b) and σ_b² is the (b, b)
occupancy variance (the same count, centring and scale as `PUSH24/CLT/PROOF.md` Corollary A). At b = 2^100 + 1 the
right side is 7.159·10⁻⁵; the proof's own terms total 85.3·u there (margin 15 %). With (1 − 1/e)b and c₀b: + 1.3/√b.

## Foundations (FIRST.md) against the proof

CLT Corollary A: 180ℒ^(2/3)b^(−1/6), limited by the deterministic edge cost η/σ with η ≈ 3.4·10⁴Ω²ℒ². A b^(−1/4) rate
needs (i) the edge of the high-order set C replaced by a concentration estimate for the increment N(C) − N(W);
(ii) joint moments with position-dependent forbidden sets, which `binom_moment` does not give; (iii) no independence
between the two good sets. The proof supplies all three: (5) is derived from `Edge.E1` directly (patterns summed
over ∏A_w, relative error 2b^(−a₀); per-word Bonferroni for non-uniform events; truncation 3(ep/j)^j ≤ 3b^(−a₀) from
j ≥ e²p, j ≥ a₀ℒ), every hypothesis of E1 met on the fibres of R_{a₀} (C ⊆ W since q > a₀). The two good sets
R_q, R_{a₀} are each paid separately on I_b (union bound, 3/b each); nothing conditions one on the other.

## Gaps / slips

None. Checked line by line: (2)–(4), the Lemma 8–9 hypotheses at ρ = q (A3 via b^(q/5) ≥ b³), Fact 1–3, (5), (6)
((2b + d)^p·5e^p b^(−2p) ≤ 1), the Doob/Hoeffding exposure order (ranges h/b then 1, Σ ≤ 2h), the moment integral
2r!h^r, Markov (3·4^(−r) ≤ 3/b), the sandwich in §4 (|·| ≤ ξ + 2√(rη) ≤ 36u√b), Lemma 12 (50η/b ≤ u), total ≤ 93u + 6/b.

## Recomputed / tested (own code)

- `b_params_out.txt`: every inequality of §§1–4 with exact ceilings, 600-digit Decimal, 30 admissible bases
  2^100 … 2^3001: all hold; total/u = 85.3 (2^100+1) → 81.6. (A 120-digit first run gave spurious failures of
  q ≥ 30Ω² at 2^1000+: precision artefact, gone at 600 digits.)
- `b_transfer_out.txt`: per-word Bonferroni with position-dependent sets (20,000 random cases); inequality (6) exactly
  (Fractions, max over all A with |A_w| ≤ p) under dependent laws (digit sum ≡ 0 mod b, sum = b exactly, two equal
  digits, random weights), b ≤ 3, |W| ≤ 4, p ≤ 4: all hold; model E|X − d|^(2r) ≤ 2r!h^r (worst ratio 0.125) and tail
  ≤ 2e^(−y²/h) (worst 0.53), exact laws b ≤ 40.

## Lean (`Transfer.lean`, read, not compiled)

Scan: only two `#print axioms`; no sorry/axiom/native_decide etc. `moment`: for a linear functional Δ, |Δ((Σc_iF_i)^p)|
≤ (Σ|c_i|)^p ε if every p-fold product has |Δ| ≤ ε. `newLabels`: if |Δ(avoid A)| ≤ ε for all A with |A_w| ≤ p, then
|Δ((N(C) − N(univ) − d)^p)| ≤ (d + 2b)^p ε. This is exactly the expansion step of (6) and nothing else (not (5), not
E1, not the CLT). Import `Mathlib.Basic.Real.Basic` looks unusual (Mathlib has `Mathlib.Data.Real.Basic`); not
verified (no Mathlib on ivory; A compiles).

## Not checked

Lean compile; Edge Lean proofs (statements only, as in the CLT reports); Feller's Esseen wording (inherited).

## Own rule breaches

None.
