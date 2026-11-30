# REP.2 modeller: notes

## 0. Declared before computing (written 2026-11-30 05:47 UTC, before any code was run)

**How the factors combine at T ≠ b.** Exactly as at T = b: E(K = k) = N × P_struct(K = k) × DS_T(k), a product.

- P_struct: the fixed positions of n²‖n³ (the three lowest digits of each power; for the lead model also the top
  digit of each power) hold u distinct values with the distribution P(u) taken from the real numbers; the other
  T − f digits are iid uniform over the b symbols, so P_struct(K = k) = Σ_u P(u) · Occ(k | u present, T − f draws).
- DS_T(k) = Σ_c w_c · P_T(k | S ≡ c) / P_T(k): P_T is the exact law of (K, digit sum mod b − 1) for T iid uniform
  digits; w_c is the share of the real n in the class with n² + n³ ≡ c (mod b − 1).
- Why a product: it is what the earlier work did (and what the project's λ does at k = b), so the T = b check
  tests exactly the same model, and a held-out test must apply the *same* model to the new classes, not a
  re-fitted one. The interaction term is second order: DS_T is within a few per cent of 1 at every cell that
  matters (at T ≠ b there is no pandigital target, so the digit-sum constraint is weaker still, except at the
  edge cell (1, 0) of length b − 1, where the residue pins the missing symbol mod b − 1 and DS can be far from 1;
  that cell has E ≈ 0.1 and is not part of the test).
- Fixed positions when a power is short: positions {0, 1, 2} and, for the lead model, the top position D − 1 of
  each power of D digits, intersected with [0, D); a position is never counted twice. f = |fixed set|.
- Low-digit and class weights: exact counts of each residue n mod b³ and n mod b − 1 over the real range (this is
  the same as enumerating the actual n for short ranges and as uniform residues up to O(b³/N) for long ones).
- Leading digits: every n when the class holds ≤ 2·10⁶ numbers, otherwise 10⁶ uniform samples (Python `random`,
  seed recorded per base and class); for those n the low three digits of each power are taken from the same n,
  as `L8/models.py` does for M2_1.
- E_lead = M2_1 × DS (headline), E_nolead = M1_3 × DS.
