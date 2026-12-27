# Referee B, PR 198: first notes (written after reading NOTES.md §1-2 statements, before the test programs)

Statement (1), in my words: for every natural R >= 4, every G with R^15 | G, every 1 <= q, j <= R^2 and every
m, d with R does not divide m, d and gcd(R^15, m), gcd(R^15, d) < R^5: G does not divide 3qjmd. Counts: for every
selection a -> (m_a, z_a), a < R^210, 1 <= m_a <= R^100, |6 m_a a - z_a R^210| <= R^110 (cleared tolerance), the
number of a with not-K(m_a) is <= 24 R^209; #{d < R^25 : d < R^20 or not-K(d)} <= 5 R^24; hence
2WA/P + 2D/R^25 <= 58/R with P = W R^210.
Refuted by: a composite R >= 4 with divisors h_m, h_d of R^15 (R not dividing them, < R^5) and qj <= R^4 with
R^15 | 3qj h_m h_d; or a selection exceeding the counts. Exact small cases: the exclusion reduces to divisors of
R^15 (valuations capped at the target), so it is exhaustive at small R; the bad-value counts are exact by Moebius
sums at X = R^25 and R^100; the strip count is exhaustive on small grids.
Weakest points expected: (i) whether this is the statement R17's consumers need (signed j, z as integer, the pool
decomposition read only from N7-REFEREE §D); (ii) §3/§4 at p = 2, 3 (root counts of units mod 2^u, kernel of the
survival congruence, parity forcing at even b); (iii) §5: rows read by census only (1-13 at even b with several
components), G1.
