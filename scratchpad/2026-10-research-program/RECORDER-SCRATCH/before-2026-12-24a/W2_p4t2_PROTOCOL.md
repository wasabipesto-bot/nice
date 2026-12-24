# P4T2 test protocol (fixed before any run)

Written 2026-12-24 00:55 UTC (`date -u` 00:54:39 in the call that created the folder), before any P4T2 program was
written or run.

## What is tested

Two lemmas that the report `W2/P4T2-BAND-JOINT.md` intends to prove, tested before the proofs are written:

- **(T1) Lemma TOP-k** (k digits of ONE power, any levels, no separation): for n uniform on I_b, a label set J of q
  labels and a set S of k levels t₁ > … > t_k of n^e with top-distances d₁ = ℓ_e − t₁ ≥ 3,
  Pr(digit_t(n^e) ∈ J for all t ∈ S) ≤ (q/b)^k·(1 + A·b^(2−d₁)/#I_b + small), i.e. ≈ (q/b)^k.
- **(T2) Lemma JT⁺**: one position p₁ (power e₁, top-distance d) and a set S of k levels of one power e with
  top-distances ≥ d + D: Pr(all hit) ≈ (q/b)^(k+1).

Statistic: ratio = (observed frequency)/(q/b)^(#positions), with its binomial standard deviation σ.

## Runs (M4, `~/claude/w2-p4t2/`, one process, `nice -n 19`, `nohup`)

`topk.py` (Python integers): b ∈ {1002, 1003, 2003, 2004} (all four shapes b + 3 mod 5), N = 10⁶ uniform samples of
I_b per base, one random J per base with q = b/4 labels (so that k = 3 still gives enough events: (1/4)³·10⁶ ≈ 1.6·10⁴).
(T1): e ∈ {2, 3}, S = three consecutive levels, three levels spread over 6, and two levels, with d₁ ∈ {3, 5}.
(T2): p₁ at d = 3 in one power, S two consecutive levels of the other power and of the same power at d ≥ 3 + D,
D ∈ {1, 2}.

## Verdict rules

- **Refutes the lemma (do not prove it as stated):** some ratio exceeds 1 + 5σ + 2b^(−1) (the lemma's own slack).
- **Supports:** every ratio ≤ 1 + 3σ + 2b^(−1).
- Otherwise: no evidence either way. Ratios below 1 are allowed by both lemmas (they are upper bounds).
Tests at b ≈ 10³ say nothing about the proofs or about b → ∞.
