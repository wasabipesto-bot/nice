# Working notes, referee C, pr16 (progressive; the report is ../CHECK-C.md)

## Sections 2–4 read line by line (03:15–03:40 UTC 12-15), sections 5–6 not yet read at this point

### §2 junctions, formula (2), trimming — all verified by hand
- mn = Σ_{j=0}^{L} (a_{j+1}−a_j) b^{L−j}; nonzero only at j=0, the k−1 internal changes, j=L: K=k+1 terms
  (the j=L term is −a_L and may be 0; kept as a junction anyway). Exponent multisets of (mn)^p: C(K+p−1,p) ≤ K^p.
- (2): b^j ≡ 1 + jm + C(j,2)m² (mod m³) gives phase F_p/m exactly as written. OK.
- Lower terms after trimming 2p+1 places: ≤ (Km)^p/(m^p b^{2p+2}) ≤ b^{−p−2}; times b: ≤ b^{−p−1} < 1/(b m^p). OK.
  Non-zero phase t/m^p: frac(bt/m^p) ∈ [1/m^p, 1−1/m^p] (gcd(b,m)=1). OK. Zero phase ⇒ digit 0 or m ⇒ ≤ 2
  positions in the whole output. OK.
- Losses ≤ 5K²+7K³+2 (gaps ≤ K^p, trimmed 2p+1 each). Remaining intervals ≤ K²+2, K³+2. OK.

### §2 scale choice — my own list of everything that is later compared with H
| quantity | how many | where the dichotomy "≤H or ≥H^10000" is used |
|---|---|---|
| m/l, run lengths | k | "first long run", prefix t ≤ K m/H^10000 |
| m/N, remaining square intervals | ≤ K²+2 | long ⇒ linear block; non-long ⇒ E |
| m/N, remaining cube intervals | ≤ K³+2 | long / E; the piece of the anchor gap |
| g=gcd(X,m) per cube interval | ≤ K³+2 (≤ K³ distinct) | A: g≤H; B: g≥H^10000; anchor cube g≤H² ⇒ g≤H |
| q=m/g per cube interval | ≤ K³+2 | split: q≤H; A and B: q≥H^10000 (needed by the bin lemma) |
Total ≤ k + K² + 3K³ + 8 = 3K³+K²+K+7 ≤ 5K³ for K ≥ 2 (K=2: 37 ≤ 40; K=3: 100 ≤ 135; 2K³−K²−K−7 ≥ 0 from K=2 on).
Nothing else is put through the gap in §2–§4: the split classes (≤ H² of them) are used "even short ones"; the
gcd(s,m) of linear blocks is never compared with H (the linear estimate is uniform in it); the lifts p/r are bounded
directly, not by the gap. (To re-check for §5–§6.)
The entries do not depend on H (junctions, zero-phase positions, X per gap only). OK.

Scales: log10 H_j = 4(z+1)·10^{4j}, j=0..5K³+1; the 5K³+1 open intervals (H_j, H_{j+1}), j=0..5K³, are
consecutive, pairwise disjoint (common endpoints excluded; an entry equal to H_j is in no interval and then counts
as "≤ H" for H=H_j and "≥ H^10000" for H=H_{j−1}: consistent with the text's use of closed inequalities
"length ≥ m/H", "g ≤ H", "≥ H^10000"). #intervals 5K³+1 > #entries ≤ 3K³+K²+K+7. Pigeonhole exact.
H_{5K³+1} ≤ m: 4(z+1)·10^{20K³+4} ≤ 10^{z/4}·10^{3z/4}; needs z ≥ 240 and 20K³+4 ≤ 3z/4 (z ≥ 30K³ ⇒ 22.5K³ ≥ 20K³+4
iff K³ ≥ 1.6). OK for K ≥ 2.
(3): H ≥ 10^{4(z+1)} ≥ 10^964; L_0 ≤ 10+log2(m+1) ≤ 5·10^{z+1}; 100L_0² ≤ 2.5·10^{2z+5} ≤ 10^{4z+4}. OK.
Mass of E ≤ (K²+K³+4)/H^10000 + (5K²+7K³+2)/b ≤ 12K³/H^10000 ≤ H^{−9999}. OK.

### §3
- linear block labels d = N + λ(N), λ∈{0,1} nondecreasing: verified. Period ≤ m/gcd(s,m): verified.
- split of a cube interval with q ≤ H into q classes: stride-q first difference integral (qX/m = X/g), second
  difference q²X = q·m·(X/g) ≡ 0 mod m: verified.
- trichotomy of long cube intervals: g≤H (then q ≥ m/H > H so q ≥ H^10000 by the gap) | q ≤ H | both ≥ H^10000. OK.
- anchor: first long run (digit x, length l, prefix t ≤ k·m/H^10000); the gap [pL−(t+l), pL−pt) of length
  l−(p−1)t has X = x^p (telescoping; all tuples with exponent > i are pure upper tuples). Verified, including t=0,
  t+l=L. x=0 or x=m are excluded by the period bound itself (step 0 ⇒ period 1 < m/(4H)). gcd(x³,m) | gcd(x²,m)².
- W(J) ≤ 100L_0² for one linear block: constants rechecked (variation π+4; envelope 6/(1+|j|); Σ ≤ 50L_0;
  per-j sum ≤ 3+ln M ≤ 2L_0). No dependence on the number of blocks. W(C) ≤ 1+(H+H²)H ≤ H⁴ carries K through
  K²+2 ≤ H, K³+2 ≤ H.
- (6): 0 = ⟨F,A⟩ ⇒ max_{h≠0}|Â(h)| ≥ F̂(0)Â(0)/W(F) ≥ 1/(4H³). OK.

### §4
- c_j, Σ|c_j| ≤ 20L_0, d_j = q/gcd(h+j,q): verified.
- large-d_j bins: van der Corput with V⁴ shifts: |S_j| ≤ V^{−2}+2V⁴/m (needs N ≤ 3L ≤ m, true for b ≥ 7). OK.
- small-d_j bins: ≤ V⁸ classes mod q; tails |j|>V^11; two survivors impossible as q ≥ H^10000 > 2V^19. OK
  (needs V ≤ H^142: V^19 ≤ H^2698).
- lift p/r = ν/m, r | g·d_j, |p/r| ≤ 2(1+|j|) ≤ 8V, |p/r||c_j| ≤ 4; e_0 ≠ 0 when g ≤ H; stride-2r geometric sum
  ⇒ |S_j| ≤ r/e_0. Verified (binomial identity checked).
- (9): t=2|p| ≤ 16H^21, |τ|=e_0 ≤ 2H^21, both ≤ H^22; te = 2pτ exactly since 18H^23V^5 < m. OK.
- (10): number of B-blocks ≤ K³+2 ≤ H is used (H^{−141}/H). l+Rj = P exactly since 4H^2000·V^15 = 4H^4130 < q.
  e_0 nonzero multiple of g ≥ H^10000 ⇒ |Ĵ(h)| ≤ 2H^2000/H^10000. OK.

### My own derivation of the §5–§6 mechanism before reading them (03:35 UTC)
Abstract lemma (any finite abelian group; here Z/b). A, C functions with A·C = A pointwise. S = −S ∋ 0 finite set
of frequencies, P = Σ_{h∈S} Â(h) e_h. θ a constant. Hypotheses: (i) |Â(u)| ≤ η for every u ∉ S;
(ii) |(C−A−θ)^(h)| ≤ η for every h ∈ 3S = S+S+S. Then with c = 1−θ and Q = P² − cP:
 Q = P(P+θ−C) + (P−A)C + (A−P)  (pointwise identity; uses only AC=A),
 supp Q̂ ⊂ 2S, and for h ∈ 2S: |Q̂(h)| ≤ 2η·W(P) + η·W(C) + η.
Proof: (C−P−θ)^ = (C−A−θ)^ + (A−P)^ is ≤ 2η on 3S; first term: Σ_{u∈S} P̂(u)(P+θ−C)^(h−u), h−u ∈ 2S−S = 3S;
second: Σ_{u∉S} (P−A)^(u) Ĉ(h−u) ≤ η W(C); third ≤ η.
What is projected: multiplication by the indicator C is an orthogonal projection of L²(Z/b); A is in its range.
Compressing "multiply by C" to the span of the characters in S (and reading the output on 2S) it acts on P as
multiplication by P+θ up to 2η per coefficient, because Ĉ = Â + B̂ + Ê and on 3S∖{0} B̂ is ≤ H^{−141} by (10)
(every triple sum of modes with small lifts has a small lift), Ê ≤ H^{−9998} everywhere. So P ≈ P(P+θ) on 2S.
Chain: if z is additive on S (z(u+v) = z(u)+z(v) whenever u,v,u+v are in the relevant sets) the operator
D e_h = z_h e_h is a derivation on the products involved; DQ = (2P−c)DP and (2P−c)² = 4Q + c² give
 c²·DP = (2P−c)·DQ − 4Q·DP,
all spectra inside 3S. Coefficient at h_0: c²|z_{h_0}||Â(h_0)| ≤ (2W(P)+c)·max|z on 2S|·‖Q̂‖_∞·|…| + 4‖Q̂‖_∞·W(DP).
So the proof needs: W(P), W(DP) = Σ_{S}|z_h||Â(h)|, max|z| on 2S polynomial in H; η super-polynomially small
relative to those (η = H^{−141}-ish), c = 1−θ bounded below (θ = mean of B+E ≤ 1 − Â(0) − F̂(0) ⇒ c ≥ 1/H).
