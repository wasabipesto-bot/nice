# PR 70 referee B: FIRST (before reading the proof)

Statement (unit theorem). For every integer m ≥ 10^16 (b = m + 1) and every digit 1 ≤ x ≤ m − 1 with gcd(x, m) = 1:
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉, J, K as in [C12] (XII15 §1). No hypothesis on 5 ∤ m or on m mod 4.

Refutation: one unit digit with a long end at some m ≥ 10^16 (unreachable by direct computation); in practice a
step of the proof that fails, e.g. the three-divisor lemma failing for some m, L, or a ledger line that is not
negative at 10^16.

The new lemma (as quoted in the assignment): at fixed second index n, among L consecutive first indices l, at most
two of the gcds gcd(m, (l + nR)·X) (equivalently m / r(l, n)) exceed L·m^(1/3). Expected derivation: for three
indices l1 < l2 < l3 with G_i = gcd(m, (l_i + nR)X) (unit: = gcd(m, l_i + nR)), any two G_i, G_j have
gcd(G_i, G_j) | (l_i − l_j), so G1·G2·G3 | m·(l2−l1)(l3−l1)(l3−l2) is the claim; (l differences < L) product of
three ≤ m·L³, so not all three exceed L·m^(1/3). Need to check the lcm/product identity precisely: lcm(G1,G2,G3)
divides m, and G1G2G3 / lcm divides the product of the pairwise gcds? For three numbers, G1G2G3 =
lcm·gcd(G1,G2)gcd(G1,G3)gcd(G2,G3)/gcd(G1,G2,G3)... (per prime: a+b+c = max + (mid) + (min) and
min(a,b)+min(a,c)+min(b,c) − min = mid + min + min − min = mid + min: holds). So G1G2G3 ≤ m·Π gcd pairs /g123 ≤
m·Π|l_i − l_j|. Plausible; test small instances exhaustively.

Small exact tests: the three-divisor lemma at all m ≤ some bound and adversarial m (primorials, 2^k, CRT with
l + nR ≡ 0 mod chosen divisors); units at small m with the data files (controls only).

Expected weak points: (1) whether the lemma enters a sum where a *weight* depends on l (only an L-block count is
replaced), i.e. whether the first-pass cost bound handles the two exceptional l per block with the right weight;
(2) the reduction from "Q²" step (Q ≥ 2) — gcd with Q² factor; (3) the diagonal test at lowered threshold (r₀
bounds, Lemma R product < m at 10^16); (4) Proposition 6 threshold (10^12 claimed in XII15); (5) the §5/§6
synthesis: XII16 items derived at 2·10^17 reused at 10^16.
