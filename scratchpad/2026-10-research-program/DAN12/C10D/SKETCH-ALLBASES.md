# C10B: every integer base, not only prime powers (opened 2026-12-11 05:47 UTC)

**Aim.** C10D.1 holds for prime-power bases b = pʲ ≥ B₀(d). Remove "prime power": every integer b ≥ B₀(d).

**Where the prime power is used (my reading of `../C10S3/PROOF-PRIMES.md` §§1–2 and `PROOF.md` II.1 here).** In one
lemma only: SP Lemma 6.3ᵖ, the dichotomy for a rational r of denominator ≤ b^K against the points x_J = J/(b − 1):
either r − x_J has a denominator that is a power of p, and then bⁱr ≡ x_J from i = K + 1 on, or ‖bⁱr − x_J‖ stays
≥ b^(−K−1) for every i. The envelope, the bound ρ, the arc mass, the Dirichlet kernel, Lemma U* and the transfer
lemma are stated for every integer base (SP §1, §2.1, §2.2, §2.4).

**The idea.** For a general base call a rational b-smooth if every prime of its denominator divides b. The same
dichotomy holds with "b-smooth" for "p-adic", except that bⁱ clears a b-smooth denominator ≤ b^K only from
i ≥ K·λ_b on, where λ_b := max over primes p | b of ln b/(v_p(b)·ln p) (1 for a prime power, at most log₂ b, attained
for b = 2·(odd prime)). So the middle positions must start later: D ≥ ⌈λ_b·K₁⌉ instead of D ≥ K₁ + 1. Everything
else is monotone in D. Predicted statement: Theorem S_P and its Corollary for every integer b ≥ B₀(d), with D
replaced by D_b := D + ⌈λ_b·K₁⌉ − K₁; the thresholds B₀(d) unchanged; the clean condition "w ≥ b" survives.

**Kill criteria (written before the proof).**
- K1. Some other step of S3 / SP / NX / C10D uses that b is a prime power (an independent reader audits this).
- K2. The lemma in its b-smooth form fails a brute-force test at a composite base. Tested first (below).
- K3. With D_b the Corollary's range conditions no longer follow from "w ≥ b": then state the true condition.
- Budget: my own write-up (it is two pages), a brute-force script, one independent checker. No paid referee.
