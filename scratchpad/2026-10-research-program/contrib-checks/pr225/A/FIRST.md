# PR 225, referee A: FIRST (written before reading the contribution's proofs or Lean bodies)

Sources read so far: O = offset-words/NOTES.md §2, §3.1 to §3.4; L = low-sampler/NOTES.md §2 and §3.1 to §3.2;
pr220/CHECK-C.md (R4); W3/C4-QS.md §1. Not yet read: anything in bin-signs/.

## The recorded step (O §3.3, with O §2's weight)

Data: p (large prime), R prime to p, b = pR, depth i = r + m, m = floor(i/100) (O) or floor(i/(100(A+1))) (L),
1 <= l <= h. Root y uniform mod p^i, y = 2 mod p. Words V_e (e = 2, 3), 2i digits read from the units, square
and cube interleaved; lower part = pairs 0..r-1 (2r digits, a function of x = y mod p^r), upper part = pairs
r..i-1 (2m digits = digits of W_e = floor(V_e / b^r)).

Weight (O §2 lines 71-90, L lines 129-136): w(prefix) = 0 if a digit is 0, two digits are equal (anywhere in the
2i digits, across the cut included), or some bin c (digit mod R) is used more than floor(p/2) times; otherwise
w = prod_c F_c(k_c), F_c(k) = p^k / (m_c)_k, m_0 = p - 1, m_c = p (c != 0), k_c = total count in bin c over all
2i digits. No normalising constant. O §3.3 multiplies by 1[U subset S] (S = nonzero letters not used), i.e. the
2i digits avoid U; more generally by exp(sigma t (H(S) - u)), H(S) = mass of tuples with distinct letters all in
S, 0 <= u <= 1, t >= 0 (L: |t| <= p^0.26, tuples with per-coordinate deadlines, zero always rejected).

Claim of O §3.3: for these functionals F(x, W) (x lower root, W upper words), with phi replaced by the comparison
"actual upper words vs. the top l digits of each word refreshed independently in its class mod R^l, the weight
re-evaluated on the refreshed string", |E[F(x, W) - Pi_l F(x, .)(W)]| <= 4^i 16^(2i) * (bound of (1)),
uniformly in the number of bins; and for the exponentials a further factor e^(2t). L (R4): total cost 2^(10i)
e^(2t) e^L against p^(-i/(400(A+1))) leaves p^(-i/(1000(A+1))) once log p >= 4621(A+1) (natural log).

## What would refute a formalisation of it

- K_U differs from O's w * 1[U avoided] by a string-dependent factor (a different m_0, counts per string instead
  of per union, cutoff on the total instead of per bin or "<" instead of "<=", zero allowed, repeats only within
  one string, a normalisation by (m_c)_k vs p^k swapped).
- The transfer statement needs a hypothesis on the tests that (1) of PR 223 does not give (e.g. real tests,
  or tests of the digit strings rather than of x = y mod p^r), or the lower string is not a function of x.
- The refreshed side of the Lean difference reuses the old counts or the old repeat check, or refreshes jointly.
- Deadlines in Lean indexed by a string position whose pair index convention differs from L's S_min(i, j_q)
  (pairs 0..j_q - 1, both slots), or the indicator is not 1 on tuples with deadline 0, or zero is not rejected.
- `absorb`'s condition stronger than R4's log p >= 4621(A+1) at N = A + 1 (I expect 100^(2000N) <= p^3, i.e.
  log p >= 3070.2 N: weaker, so implied), or a range of 223 (m >= 2l + 7, depth cutoffs) not met where used.

## Small exact cases

p = 2, 3, 5 with R = 1, 2; strings of 2 to 6 digits; bin of zero at its cutoff; cross repeats; empty bins.
F_c(k) <= 2^k for k <= floor(p/2): each factor p/(m_c - j) with m_c - j >= p - k >= p/2 (bin 0 too): exact.

## Where I expect the formal statement to be weakest

1. The normalisation and the zero bin (m_0 = p - 1) in `weight`; the cutoff side.
2. Whether the Lean "score" is the full weighted functional or only K_U for fixed U (exponentials go through
   `exponential`; the sum over many tests through `budget`), and whether `delta` reads digits as O does.
3. Whether the bridge instantiates PR 223's G as a function of y mod p^r (not of the root's first digits).
4. Deadlines across the cut: lower/upper factorisation, pair index of the upper string offset by r.
5. W3/C4-QS.md §1 contains no weight and no cutoff simulation of a weight (it is Proposition E and Theorem I,
   whose "simulation" is the machine run cut at T0): the assignment's pointer cannot be used as the record of the
   weight; the record is O §2 and L §2.
