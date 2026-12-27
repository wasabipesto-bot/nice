# PR 198, referee A: first reading (statements only, before the proofs)

- R17 (Lean, local): for every integer R >= 4, with keep(t) := (R does not divide t) and gcd(R^15, t) < R^5:
  (i) if R^15 | G, 1 <= q, j <= R^2 and keep(m), keep(d), then G does not divide 3qjmd;
  (ii) for every selection a -> m_a in [1, R^100] (a < R^210) with |6 m_a (W a)/(W R^210) - z_a| <= R^-100, z_a in Z,
       #{a < R^210 : not keep(m_a)} <= 24 R^209; #{d < R^25 : d < R^20 or not keep(d)} <= 5 R^24;
  (iii) the normalised pool term 2W B/(W R^210) + 2D/R^25 <= 58/R, and 4(32/R + 128(3y^2 + 58/R)) <= (1000y)^2
       when 1/R <= y^4, y^2 <= 1.
  Refuted by: an R >= 4 and data meeting the hypotheses with the conclusion false; at the consumer: a retained pair
  the package's consumer needs excluded and the new rule keeps (i fails), or a count above the bound.
- Low start (§3, written): one component p^a || b with (p^a)^10 > b, Q = p^ceil(a/3): Q f_k <= 3 b^k S(k,t).
- Transfer (§4, written, given TV): per step |rho_i - rho_(i-1)| <= b^-4 for i >= 1152, room s0 - 2i >= b/2, when
  every whole component exceeds b^(1/10), components at 2 and 3 allowed.
- Application (§5): Z12.15's rows on b >= 2^120000, b mod 4 != 3, b mod 5 != 1, every component^10 > b.
- Small tests: the exclusion and counts at small R (R = 4..6, small k); R = 385 example; fibres and gcd bounds of §3 at
  small prime powers including 2 and 3; the kernel divisor 6.
- Expected weak points: whether the Lean statements are the consumers' statements (quantifiers, integer vs natural
  m, d; P = W R^210); the low start at p = 2, 3 (squares mod 2^u have 4 roots; both valuations positive at 2);
  TV's hypothesis tau(P) <= b^(m/16) with many components and large exponents; rows that silently assume b odd or
  two components (small_rate's q > sqrt b in N12; R12).
