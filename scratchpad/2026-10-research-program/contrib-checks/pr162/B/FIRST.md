# PR 162 (all-tails), referee B: before reading the proof

Written after reading only the Result section of NOTES.md (lines 1-22), the assignments, and our P2 / TL.2 entries.

## The statement in my words

Objects: for an integer b >= 3 and 1 <= d <= floor(b/2), T_d(b) = #{v in [0, b^d) : the d low base-b digits of v^2 and the d
low digits of v^3 (zero padded) are 2d pairwise distinct digits}. M_d = (b)_{2d}/b^d (no parity or gcd weights). rho_d = T_d/M_d.
D = ceil(ln b), tau = divisor count, c(b) = largest t with t^2 | b. These are the objects of our TB/TL entries (M_d as in TL.1-TL.3
and P2's b^k (b)_{2k}/b^{2k}).

(1) There is an absolute constant C and a b_0 (not effective) such that for all integers b >= b_0 and all 1 <= d <= floor(b/2):
|rho_d - 1| <= C D^2 tau(b)^2 c(b)/b. (Whether C is absolute or depends on a cutoff is to be read.)

(2) For all b >= b_0 and all D <= d <= floor(b/2): |rho_d - rho_D| <= b^{-10}.

Corollary: for all b >= b_0 and all D <= i < floor(b/2): T_{i+1} <= (b - 2i) T_i. This follows from (2) and (1) at once:
T_{i+1}/T_i = (rho_{i+1}/rho_i)(b-2i)(b-2i-1)/b, so it suffices that rho_{i+1}/rho_i <= b/(b-2i-1) = 1 + (2i+1)/(b-2i-1), and (2)
gives rho_{i+1}/rho_i <= 1 + 2b^{-10}/rho_i. So the whole corollary rests on (2), not on the headline (1).

## What would refute it

- A family of bases b -> infinity and depths d in [D, b/2] with |rho_d - rho_D| >= b^{-10} (e.g. a per-level drift that does not
  decay with depth, of order 1/b^2 or more per level, from a persistent state such as a residue-class imbalance of the used digit
  set, which no mixing of the carries removes).
- A family where |rho_d - 1| exceeds D^2 tau^2 c/b by an unbounded factor: candidates are bases where many low residues v0 share a
  large gcd with b (b = p^a with a large, b = 2^i 3^j, primorials), at the first levels where the model ignores gcd(2v0, b) and
  gcd(3v0^2, b).
- At saturation d = b/2 (even b): the last level extends a node only if the two remaining digits are hit as an ordered pair; the
  parity / residue class of the two remaining digits is a function of the whole used set, not of the fresh digit.

## Small exact cases

- T_1 exactly: T_1 = b - prod_{p^a || b}(1 + p^{floor(a/2)}) (solutions of v^2(v-1) = 0 mod p^a), so rho_1 - 1 is about -c'(b)/b
  with c' = prod p^{floor(a/2)} = c(b)-ish. Check this against (1) family by family.
- Full T_d for all d at b up to about 22 (DFS), rho_d and the per-level ratios; the deep-level drift rho_{d+1} - rho_d at the last
  levels; Conjecture T level by level. Small bases cannot refute an asymptotic statement with an unspecified constant, but a drift
  that does not shrink with depth would show where (2) must be proved.

## Where I expect a proof of this shape to be weakest

- (2) up to saturation: our TL.2/TL.3 froze rho only for d <= b^{1-delta} (Corollary A2) and could not pass 0.085 b at b = 2q because
  of parity-unbalanced nodes (B'). A b^{-10} freeze to b/2 at every base needs exactly what we could not prove; it must be read
  line by line.
- Uniformity of the projection's error over the number of modes kept (tau(b)^2 modes, each over D levels) and the "exponential in
  the depth from one larger primary factor" when all primary factors are about ln b.
- Proposition TV used outside its hypothesis tau(P) <= b^{m/16} (for small m at bases with many prime factors).
