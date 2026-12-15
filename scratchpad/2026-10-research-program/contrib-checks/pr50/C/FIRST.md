# Referee C, PR 50 (mixed-ends): first notes, written before reading the proof body

Statement in my words: for every integer j >= 29, with m = 4*3^j and b = m+1, there are no digits a != c in
[0, m] (a != 0) and run lengths u, v >= 1 such that n = (a repeated u times)(c repeated v times) in base b has
n^2 followed by n^3 using each of the b digits exactly once. (Necessarily L = u+v is the nice length, ceil(b/5)
here since b = 1 mod 5? b = 4*3^j+1; 3^j mod 5 cycles, so L follows XII2 section 0.)

Refutation: one explicit two-run nice word in such a base (impossible to search directly at j >= 29), or a lemma
false on real words of the row at small j. The conjecture has been checked to b <= 10^6 (j <= 11), so the
conclusion at small j is known; what can be tested is each intermediate claim (end bounds E <= m/g + 4, the
excluded even digits, the residue test mod 6561) on real words at small and medium j.

Where a proof of this shape should be weakest: (i) every lemma cited from the prime-modulus papers (XII5, XII8,
XII14) may use that m/g has a large prime factor or that m is odd; here m = 4*3^j has only 2 and 3. (ii) Gauss /
quadratic sums modulo 4*3^j degenerate (mod 4 the sum of e(x^2/4) is 1+i, not of modulus sqrt), and the 3-part
can absorb any square factor of the digit. (iii) Digits with high 3-adic valuation give g = gcd(x^2, m) up to m
and so long ends; a case split on v_3(x) must cover every valuation, not just 0, 1, 3. (iv) The local test mod 3^8
must be exhaustive in the digit classes it claims. (v) The threshold j >= 29 must come from an explicit inequality.
