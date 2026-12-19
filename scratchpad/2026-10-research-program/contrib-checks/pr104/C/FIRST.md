# Referee C (pr104), first notes before reading the chain in detail (2026-12-19, 11:55 UTC)

Statement under reading: for every m = b − 1 with 16,000,000 < m < 10⁹ there is no nice two-run number in base b;
with C12.44 (b ≤ 16,000,000) and C12.63 (m ≥ 10⁹): conjecture 12 in every base.

Case tree I expect to have to close, base by base:
- 0. 5 | m or m ≡ 2 (mod 4): Proposition V (no size condition). Includes m = 16,000,000 and m = 10⁹.
- 1. m ∈ {3P, 4P, 8P, 9P, 2^i}: whole-base results, forced range of P / i against the recorded range.
- 2. every other m: C12.59 (range 16·10⁶ < m < 9·10¹²) needs: every digit with an end ≥ ⌈m/10⌉ in the eleven classes.
  - 2a. x = 0, x = m: [C12] / XII5 §0.
  - 2b. units: C12.64 + C12.65 (m ≥ 16·10⁶, any factorisation; certificate for m < 10⁹).
  - 2c. non-units: C12.66 (rows (g, d)) → C12.67 (relation, Q ≤ 64, t ≤ 300, gcd(Q, A) = 1) → C12.68 (table)
        → C12.69 (m < 10⁹: eleven or three residuals) → 104 (L) excludes the residuals outside 3P/4P/8P/2^i/9P.
  - C12.59 internally uses C12.56/57 and the whole-base rows (3·2^i, 7·2^i, 3^e, 9·2^i, 4·3^j, 2^i3^j).

Where I expect it to be weakest:
- notation joints: τ vs u = τ/g vs t; (g; Q; |τ|) vs (g, Q, t); A coprime to Q or not; d = gcd(m, X) rows;
- the exception columns of (L) against the set aside in §5 (a shape that is an exception for (L) but is not one of
  the whole-base families, or a whole-base family whose recorded range does not reach the forced P);
- ranges: "≥ 16,000,000" vs "> 16,000,000"; "< 10⁹" vs "≤ 10⁹"; the run's last base;
- whole-base results whose range below some threshold is a computation (trust label);
- the end dictionary (49/500 vs 1/10; +5 on the high end).

Refutation would be: a base in the gap closed by no leaf; or a digit with a long end at a non-exceptional base
falling outside the eleven classes after the chain; small exact controls can test the chain's predictions at real
moduli just above 16·10⁶.
