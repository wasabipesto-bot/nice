# TL-2Q-JC: the tail law at b = 2q above 0.085·b by the sequential measure (leg 4 of tl2q-bp)

Agent id tl2q-jc (author of `W3/TL-2Q-BP.md`). Started 2026-12-24 12:11 UTC. Brief: `W3/BRIEF-JC.md`. Labels [P]/[C]/[J]/[L].
Notation and all cited statements: `W3/TL-2Q-BP.md` ("BP"; refereed, TL.3; with the director's note D7, D8 at the head
of its State section: F = 0.004195, room from q ≥ 6,458).

## State and next step

- **Director's note, 2026-12-24 12:27 UTC (not the author's text).** The referee (`W3/TL-2Q-JC-REFEREE.md`) found
  Propositions S and G proved as stated in §§1 and 2, and three wording defects outside them, corrected here and
  left as written below: **D1** §0 gives the child count of an even node without the factor [π₃ = π₂] on D_w;
  the correct form is §1's, c(w) = 2(q − u_π₂ − u_π₃ + r(γ) − [π₃ = π₂]·D_w). **D2** the State line saying that on
  the subtree ρ₁ ≡ 0 the shift "does not depend on the new digit at all" is false: it depends on it through the
  carries (§§2, 3 say so correctly); hence the statement that the shift is not close to uniform is NOT
  established as stated: what remains is data at small q and a judgement. **D3** (SPLIT) in §5 is to be read
  with the quantifier "for q ≥ q₀(θ)". §§4 and 5 are accounting and judgement and were not refereed as proofs.

(2026-12-24 12:21 UTC, `date -u` in the same call.) **Done as far as it goes; nothing of mine runs anywhere** (M4 run1, PID 13739,
12:18:16–12:18:17 UTC, marker read once; §6). **No range above 0.085·b is proved.** Proved [P]: the exact one-step law
of the tree in the coordinates of lead 2 (Proposition S, §1) and the dependence of the shift γ on the parent's digit
(Proposition G, §2); both checked exactly by enumeration [C]. Leads checked (§3): lead 2 is right with one material
correction (K and E′ are ALL used letters of the two parities, not the square and the cube letters), lead 4's
uniformity of the shift is false as stated (on the subtree with digit 1 ≡ 0 mod q the shift does not depend on the new
digit at all), lead 1's Chernoff claim needs a statistic it does not control. The budget (§4, [J] with exact
arithmetic): the true bottleneck is the SPLIT of the children of a node by the forced parity of the next square
digit; with it fair, the crude overlap bound alone would reach y₁ ≈ 0.218; with the worst-case split, y₁ ≈ 0.184 only.
Where I stop and the missing inequality: §5. **Next:** the split statistic D(w) of §5 along the tree.

## 0. Results in short

- **Proposition S [P] (§1): the one-step law.** For a node w of depth i ≥ 1 (representative R, r₀ = R mod b,
  A = ⌊R²/b^i⌋, B = ⌊R³/b^i⌋) the children are the pairs (square residue ξ, cube parity π′) — for an even r₀ with
  multiplicity 2 and one cube parity — with ξ free in the forced square parity π₂ = A mod 2 and the cube residue
  αξ + γ free in parity π′, where α = 3r₀/2 mod q is fixed along the path and γ = B − αA mod q. Exactly:
  c(w) = Σ_{π′}(q − u_{π₂} − u_{π′} + r_{π₂π′}(γ)) − D_w (unit), 2(q − u_{π₂} − u_{π₃} + r_{π₂π₃}(γ) − D_w) (even), with
  r_{ππ′}(γ) = #{ξ ∈ U_π : αξ + γ ∈ U_{π′}} over the residues of ALL used letters of each parity. The next forced square
  parity of a child is bit 1 of A + 2r₀t − x; for a unit node the two twins (same square letter, both cube parities)
  have OPPOSITE next forced parities.
- **Proposition G [P] (§2):** for i ≥ 3, γ of the child t′ of a node of depth i − 1 is 3r₀ρ₁t′ + κ₃(t′) − ακ₂(t′) mod q,
  with ρ₁ = digit 1 of N mod q and κ₂, κ₃ explicit carries.
- **Computed [C] (§6):** Proposition S's formula for c(w) and the parity rules hold at every node of the full trees of
  b = 10 (depth ≤ 5), 14 (≤ 4), 22 (≤ 3); Proposition G holds in 78,780 random checks; the shift is far from uniform at
  small q (one new digit hits on average 3.8 of 5, 5.7 of 7, 8.7 of 11 residues; some nodes hit only one).
- **Judgement [J] with exact arithmetic (§4):** proving (P_par) inside the tree needs control of two statistics of
  the used set along the tree, the parity SPLIT of the admissible square letters and the OVERLAP r. With both crude,
  the accounting reaches y₁ ≈ 0.184 (BP's P2.2 already gave 0.1803); with a fair split and the crude overlap, 0.218;
  with both fair and exact, every y₁ < 1/3.
- **Where I stop (§5):** the split inequality (SPLIT) of §5. Not proved.

## 1. Proposition S: the exact one-step law [P]

Notation of BP (§0, §9): b = 2q, q ≥ 5 prime; a node w of depth i is a residue mod b^i whose 2i letters (digits 0, …, i − 1
of N² and N³) are distinct; U(w) its letters; for a parity π, U_π ⊂ ℤ/q denotes the residues mod q of the used letters of
parity π (all of them, square and cube), u_π = |U_π|, F_π = ℤ/q ∖ U_π, f_π = q − u_π. A letter ℓ ∈ [0, b) is fixed by its
parity and its residue mod q; write ℓ = π + 2k with k ∈ [0, q) (its "k-coordinate").

**Proposition S.** Let w be a node of depth i ≥ 1 with representative R ∈ [0, b^i), r₀ := R mod b, A := ⌊R²/b^i⌋,
B := ⌊R³/b^i⌋. Then:
(a) the children of w are the t ∈ [0, b) for which x(t) := (A + 2r₀t) mod b and y(t) := (B + 3r₀²t) mod b are distinct and
not in U(w); and for every t, y(t) ≡ α·x(t) + γ (mod q) with α := 3r₀·2^(−1) mod q (a unit) and γ := (B − αA) mod q;
(b) r₀ is not ≡ 0 mod q. If r₀ is odd ("unit node"): x(t) has the parity π₂ := A mod 2 for all t, y(t) has the parity
(B + t) mod 2, and t ↦ (x(t) mod q, t mod 2) is a bijection of [0, b) onto ℤ/q × {0, 1}; hence, with
D_w := #{ξ ∈ F_{π₂} : (α − 1)ξ + γ ≡ 0 (mod q)},
  c(w) = Σ_{π′∈{0,1}} (q − u_{π₂} − u_{π′} + r_{π₂π′}(γ)) − D_w,  r_{ππ′}(γ) := #{ξ ∈ U_π : αξ + γ ∈ U_{π′}}.
If r₀ is even ("even node"): x(t) has the parity π₂ := A mod 2 and y(t) the parity π₃ := B mod 2 for all t, x(t) and y(t)
depend on t mod q only, and t mod q ↦ x(t) mod q is a bijection; hence c(w) = 2(q − u_{π₂} − u_{π₃} + r_{π₂π₃}(γ) − [π₃ = π₂]·D_w).
(c) (1/q)Σ_{γ∈ℤ/q} r_{ππ′}(γ) = u_π·u_{π′}/q.
(d) For i ≥ 2 and a child N = R + t·b^i (t ∈ [0, b) as an integer): the parity of digit i + 1 of N² is
((A + 2r₀t − x(t))/2) mod 2, and that of digit i + 1 of N³ is ((B + 3r₀²t − y(t))/2) mod 2. In k-coordinates
(x = π₂ + 2k_x), the next forced square parity is ((A − π₂)/2 + r₀t − k_x) mod 2: for a unit node it is
c_w ⊕ (k_x mod 2) ⊕ (t mod 2) = c′_w ⊕ (k_x mod 2) ⊕ π′ (π′ the cube parity of the child; c_w, c′_w depend on w only), for an
even node c_w ⊕ (k_x mod 2).

*Proof.* (a) ⌊N²/b^i⌋ = A + 2Rt + t²b^i for N = R + tb^i, so digit i of N² is (A + 2Rt) mod b, and 2Rt ≡ 2r₀t (mod b)
since 2(R − r₀)t ≡ 0 (mod 2b). Likewise ⌊N³/b^i⌋ = B + 3R²t + 3Rt²b^i + t³b^(2i) and R² ≡ r₀² (mod b). Reducing mod q:
x ≡ A + 2r₀t, y ≡ B + 3r₀²t, so y − αx ≡ B − αA + (3r₀² − 3r₀²)t = γ. r₀ ≢ 0 mod q: otherwise digit 0 of N² and of N³ are
both ≡ 0 mod q and of equal parity (N² ≡ N³ mod 2), i.e. equal (BP §9.1 (iii)); so α is a unit.
(b) Unit: 2r₀t is even, so x ≡ A (mod 2); 3r₀² is odd, so y ≡ B + t (mod 2); x mod q = A + 2r₀t mod q is a bijection of
t mod q (2r₀ is a unit mod q), and t ↔ (t mod q, t mod 2) (Chinese remainder). A child is a pair (ξ, π′) with ξ ∈ F_{π₂}
(the square letter (π₂, ξ) unused), αξ + γ ∈ F_{π′} (the cube letter (π′, αξ + γ) unused), and the two letters distinct,
which can fail only for π′ = π₂ and αξ + γ = ξ. Since ξ ↦ αξ + γ is a bijection, #{ξ ∈ F_{π₂} : αξ + γ ∈ F_{π′}} =
q − u_{π₂} − u_{π′} + r_{π₂π′}(γ) (inclusion–exclusion); the excluded pairs with π′ = π₂ are those ξ ∈ F_{π₂} with αξ + γ = ξ
(then αξ + γ ∈ F_{π₂} automatically), D_w of them. Even (r₀ = 2σ, q ∤ σ): 2r₀t = 4σt and 3r₀²t = 12σ²t are even and vanish
mod b for t = q, so x, y have fixed parities and depend on t mod q; t mod q ↦ A + 4σt mod q is a bijection; each pair
occurs for t and t + q. (c) Σ_γ r(γ) = Σ_{ξ∈U_π} #{γ : αξ + γ ∈ U_{π′}} = u_π u_{π′}. (d) Put Z := A + 2Rt + t²b^i, so digit i
of N² is x = Z mod b and digit i + 1 is ⌊Z/b⌋ mod b, whose parity is ⌊(Z mod 2b)/b⌋. For i ≥ 2, 2b = 4q divides t²b^i, and
2Rt ≡ 2r₀t (mod 2b); so Z mod 2b = x + b·Π with Π the wanted parity and Z ≡ A + 2r₀t (mod 2b). Reduce mod 4 (4 | 2b,
b ≡ 2 mod 4): x + 2Π ≡ A + 2r₀t (mod 4), and x ≡ A (mod 2). Cube: Z₃ := B + 3R²t + 3Rt²b^i + t³b^(2i); 3(R² − r₀²)t ≡ 0
(mod 2b) because R − r₀ ≡ 0 (mod b) and R + r₀ is even; the other terms vanish mod 2b for i ≥ 2. The k-form: substitute
x = π₂ + 2k_x; for a unit node r₀t ≡ t (mod 2) and t ≡ π′ + B (mod 2). ∎

[C] `W3/tl2q-jc/onestep.py` (plain Python, mine; output `onestep_out.txt`): at every node of the full trees of b = 10 to
depth 5 (337 nodes), b = 14 to depth 4 (3,281), b = 22 to depth 3 (4,491), the direct count of the children equals the
formula of (b); and at every child of every node of depth ≥ 2 (295, 8,586, 49,508 children) both parities of (d) equal
the actual digits. 0 failures.

## 2. Proposition G: the shift γ of a child as a function of the new digit [P]

**Proposition G.** Let w′ be a node of depth i − 1 ≥ 2 with representative R′, r₀ := R′ mod b, ρ₁ := ⌊R′/b⌋ mod q (the
residue of digit 1 of N mod q), A′ := ⌊R′²/b^(i−1)⌋, B′ := ⌊R′³/b^(i−1)⌋, and for t′ ∈ [0, b) let κ₂(t′) := ⌊(A′ + 2r₀t′)/b⌋,
κ₃(t′) := ⌊(B′ + 3r₀²t′)/b⌋. Then for i ≥ 3 the shift of the node w = R′ + t′b^(i−1) is
  γ(w) ≡ 3r₀ρ₁·t′ + κ₃(t′) − α·κ₂(t′) (mod q).
*Proof.* Write R′ = r₀ + bR₁ (R₁ ≡ ρ₁ mod q, because b ≡ 0 mod q). From R = R′ + t′b^(i−1):
⌊R²/b^(i−1)⌋ = A′ + 2R′t′ + t′²b^(i−1), so A = ⌊R²/b^i⌋ = ⌊(A′ + 2R′t′)/b⌋ + t′²b^(i−2) = κ₂(t′) + 2R₁t′ + t′²b^(i−2)
(2R′t′ = 2r₀t′ + b·2R₁t′). Likewise ⌊R³/b^(i−1)⌋ = B′ + 3R′²t′ + 3R′t′²b^(i−1) + t′³b^(2i−2) and 3R′²t′ = 3r₀²t′ + b(6r₀R₁ + 3bR₁²)t′,
so B = κ₃(t′) + (6r₀R₁ + 3bR₁²)t′ + 3R′t′²b^(i−2) + t′³b^(2i−3). For i ≥ 3 every term with a factor b^(i−2) or b vanishes mod q,
so A ≡ κ₂ + 2ρ₁t′, B ≡ κ₃ + 6r₀ρ₁t′, and γ = B − αA ≡ κ₃ − ακ₂ + (6r₀ − 2α)ρ₁t′ with 2α = 3r₀. ∎
[C] `gamcheck.py` (`gamcheck_out.txt`): 78,780 random cases (q = 5, 7, 11, 13, 101; 3 ≤ i ≤ 7): 0 failures.

**What it says.** If ρ₁ ≢ 0 the shift moves with t′ at the speed 3r₀ρ₁, perturbed by the carry difference κ₃ − ακ₂,
which takes O(r₀)-many steps of size α or 1 over t′ ∈ [0, b) — not a small perturbation. If ρ₁ ≡ 0 (digit 1 of N is 0 or q:
two of the b choices, so about 1/q of all nodes, which is NOT negligible against the q^(−K) of (P_par)) the shift depends
on t′ through the carries only, along the whole subtree. [C] At small q the spread over one new digit is far from
uniform (`onestep_out.txt`: values hit on average 3.8–4.0 of 5, 5.3–5.75 of 7, 8.6–8.7 of 11; minimum 1; largest
multiplicity b against 2 for a uniform spread); over two new digits the largest multiplicity is 52 against 20 (q = 5).

## 3. The leads, one by one

- **Lead 1** [P for the identity, J for the rest]. #{v ∈ N_j : bad} = E_seq[W·1_bad] with W = ∏ c(v_i) is exact
  (P_seq(v)·W(v) = 1 for every node v of depth j). But under P_seq the new square letter is NOT uniform on its free set:
  its PARITY is forced by the node (Proposition S (b)), and its residue ξ has probability proportional to the number of
  surviving cube twins (1 or 2). The claimed exponent λa − y ln cosh λ presumes that the forced parities form a fair
  chain under the measure that is actually used; by Proposition S (d) that is the split of §5, which is not controlled.
- **Lead 2** [P, with corrections]: α = 3r₀/2 (r₀ = N mod b, not "ρ₀" mod q only: the parity rules use r₀) and
  γ = B − αA are right; c(w) is given EXACTLY by Proposition S (b), with the diagonal D_w ≤ 1 unless α ≡ 1 (r₀ ≡ 2/3 mod q),
  when D_w = f_{π₂}·[γ = 0]. **Correction:** K and E′ are the residues of ALL used letters of the parities π₂ and π′ — square
  and cube letters together — not "the used square letters" and "the used cube letters". The mean of r is exact.
- **Lead 3** [not carried out as a proof; §4 uses its accounting]: the decisive linear statistic is the k-bit of the
  admissible square letters (it decides the next forced parity, Proposition S (d)), and for a unit node the twin
  structure flips it with the cube parity.
- **Lead 4** [P for the Parseval identity; the shift claim is false as stated]: Σ_t (r(t) − |K||E|/q)² =
  (1/q)Σ_{ξ≠0}|K̂(ξ)|²|Ê(ξ)|² is Parseval. "The shift is close to uniform given the path two levels up" fails on the subtree
  ρ₁ ≡ 0 (1/q of the tree), and elsewhere the carries of Proposition G perturb it at the scale of the leading term; the
  data of §2 show non-uniform spreads even over two new digits. A proof along lead 4 needs, in place of uniformity, a
  bound on how often the shift repeats along a path (r gets a contribution from every earlier level with the same
  shift), which I do not have.
- **Lead 5** followed.

## 4. The budget for the parity sum [J, with exact arithmetic; C: `budget.py`]

Count Σ_{v∈N_j} e^{λΔ(v)}, Δ = u₀ − u₁, level by level with Proposition S. At a node w the children carry the square sign
of the forced parity π₂(w) and the cube sign of their own π′, and
  Σ_{children} e^{λ(s(x)+s(y))} = e^{λs(π₂)}·Σ_{π′} e^{λs(π′)}·n_{π′}(w),  n_{π′}(w) = q − u_{π₂} − u_{π′} + r_{π₂π′}(γ) − [·]D_w.
Two quantities are not controlled: (O) the overlap r, crudely 0 ≤ r ≤ min(u_{π₂}, u_{π′}), which gives n_{π′} ≤ min(f_{π₂}, f_{π′})
and costs, against the model m_i = (b − 2i)(b − 2i − 1)/b, the factor q/(q − i) per level, i.e. exp(q·h(y)) in all
(h(x) = (1 − x)ln(1 − x) + x; BP's Proposition P3 paid 2h(y)); and (S) the split of the children of w by the next forced
square parity (Proposition S (d)), which decides the sign of the next square letter: crudely, at most
min((q + 1)/2, ·) admissible letters have a given k-bit, so a fraction up to 1/(2(1 − y)) of the children can be steered
to one parity. The rates, with a = amax(y₁) (φ(y₁, a) < 1/2, BP §8.1) and the split threshold of BP:
- (P3) BP's Proposition P3, for comparison: sup_λ[λa/2 − y ln cosh λ] − 2h(y) > 0 up to y₁ = 0.1756 (BP: 0.17566).
- (W) worst-case split and crude overlap, square letters only: sup_λ[λa/2 − ∫₀^y ln(p e^λ + (1 − p)e^(−λ))ds] − h(y),
  p(s) = 1/(2(1 − s)): positive up to y₁ = 0.1842. Barely above BP's P2.2 (0.1803).
- (F) fair split, crude overlap, joint statistic Δ (square and cube signs both fair): sup_λ[λa − 2y ln cosh λ] − h(y):
  positive up to y₁ = 0.2182 (a = 0.148): d ≤ 0.109·b.
- (E) fair split and exact overlap (no h(y)): sup_λ[λa − 2y ln cosh λ] > 0 for every a > 0: every y₁ < 1/3, i.e. b/6.
Table (`budget_out.txt`): at y = 0.17, 0.18, 0.19, 0.20, 0.21, 0.22, 0.25: (W) +0.0122, +0.0033, −0.0042, −0.0107, …;
(F) +0.0587, +0.0426, +0.0291, +0.0175, +0.0074, −0.0015, −0.0230.
So the true bottleneck is the split (S): with it fair, the crude overlap still reaches 0.218; with it worst-case, nothing
beyond what BP already has. For b/5 and (B‴): at y = 0.4 the admissible a is ≈ 0.02 and h(0.4) = 0.0935, so (F) fails by
far; only (E) together with the class statistics would serve, and the class letters have the same split problem at
every level h ≥ 2 [J].

## 5. Where I stop, and the missing inequality

For a node w of depth i ≥ 2 and p ∈ {0, 1} let N_p(w) be the number of children of w whose next forced square parity
(Proposition S (d)) is p, and **D(w) := N₀(w) − N₁(w)** (the split of w). For a unit node the twins of one square letter
contribute one child to each side, so D(w) is the signed k-bit sum Σ ±(−1)^(k_ξ) over the square residues ξ that have
EXACTLY ONE surviving cube twin; for an even node it is 2·Σ (−1)^(k_ξ) over all admissible ξ.

**The missing inequality (SPLIT).** For a fixed θ > 0, every λ in a compact range and every 2 ≤ i ≤ y₁q:
  Σ_{w∈N_i} e^{λΔ(w)}·|D(w)| ≤ θ·Σ_{w∈N_i} e^{λΔ(w)}·c(w).
[J] With (SPLIT) for every θ > 0 (and q ≥ q₀(θ)), the level-by-level bound of §4 runs with the fair split up to an error
e^{O(θλ)} per level and gives the rate (F) minus O(θ), hence (P_par), hence by BP's Corollary B^par the weak tail law for
d ≤ 0.109·b. I have written that reduction only as the accounting of §4 (two levels at a time: the split of w′ decides
the forced parity of its children w, whose own factor is e^{λs(π₂(w))}·f_{π₂(w)}); it is not proved here. (SPLIT) is a tilted
first-moment bound for a local statistic of the tree; I do not claim it is strictly simpler than (P_par).

**Not covered.** A proof of (SPLIT); the overlap r beyond the crude bound (needed for every y₁ > 0.218); the subtree
ρ₁ ≡ 0 of Proposition G; the classes mod 4 and 8 for (B‴); a rigorous version of the accounting of §4.

## 6. Programs, runs, hygiene

| file | what | where |
|---|---|---|
| `W3/tl2q-jc/onestep.py` → `onestep_out.txt` | Proposition S (b), (d) at every node; spread of γ | M4 run1 (also once on ivory, b = 10 to depth 3 and 4: under 0.1 s) |
| `W3/tl2q-jc/gamcheck.py` → `gamcheck_out.txt` | Proposition G, 78,780 random cases | ivory, under a second |
| `W3/tl2q-jc/budget.py` → `budget_out.txt` | the rates of §4 | M4 run1 |

M4 (`~/claude/w3-tl2q-jc/`): run1 (`run1.sh`), PID 13739, started 12:18:16 UTC (`date -u` in the starting call), busy
count 0 read in a call of its own before, `nohup nice -n 19`; marker `run1.done` = 12:18:17 UTC (the whole run took about
one second; `budget.py` reports 1.4 s), read once at 12:19:05 UTC. ivory: the small checks above under
`nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 20`, load read in the same call (0.21, 0.01). Nothing under /tmp or
/dev/shm; eventeo not used; no subagent; nothing sent or pushed. `W3/TL-2Q-BP.md` was not changed. Nothing of mine runs.
