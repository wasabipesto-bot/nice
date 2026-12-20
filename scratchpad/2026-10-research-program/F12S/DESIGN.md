# F12S design: conjecture 12 derived in Lean from the recorded results (package `conj12s`, library `F12S`)

Written 2026-12-20, 02:23–02:38 UTC (times from `date -u`), by one designer working alone, from
`F12S/BRIEF-DESIGN.md`. Sources read: `EXPERIMENTS.md` C12.1, C12.9, C12.13, C12.15, C12.16, C12.32, C12.34,
C12.37, C12.44, C12.59–C12.72; the referees' recordable statements in `contrib-checks/pr92, 94, 96, 98, 100, 102,
104/CHECK-A.md`; `pr104/CHECK-C.md` in full; `three-residuals/NOTES.md`; the heads of `box-descent/PROOF.md` and
`progression-grid/PROOF.md`; XII2 §0, XII5 §0–§1, XII14 §5, XII16 §1; `F12C/conj12c/` (`Main.lean`, `Defs.lean`,
`AUDIT.md`); Dan's `Basic.lean`, `Statements.lean`; Lumen's `Wall.lean`, `Check.lean`, `Integral.lean`, `Small.lean`.

**Everything in §1 and §2 type-checks.** The Lean in this file is the file `F12S/sketch/Design.lean` (247 lines).
It was compiled on eventeo in `~/research/f12s-design/` against Lean v4.36.0, Mathlib v4.36.0 and the niceness
repository at `7eb2feab`, using the resolved packages by link, with exit 0. It also holds six probe lemmas of §3,
proved. The table count gives 267 quadruples and 175 triples, as both referees of 100 and 102 found.

## 0. Findings first

**No misfit on the path of the assembly.** I wrote every hypothesis down against its recorded statement, then
followed one base of every kind through the case tree of §3. Every range meets its neighbour, and every conversion
is an identity or a finite check. Five of the joints are already proved in the sketch:
- C12.15 E → (H) of C12.16;
- 2^i > 16·10⁶ → i ≥ 24;
- the four prime ranges;
- (g, Q, t) ↦ (g; Q; g·t) on the eleven and on the three, by `decide`;
- a non-unit has g > 1.

Three things in the record need care when transcribed. None of them breaks the chain.

1. **C12.66's recorded statement is false as worded.** Both the entry in `EXPERIMENTS.md` and the
   "Recordable statement" of `pr96/CHECK-A.md` put "(g, d) is one of the seven rows" *before* the long-end
   hypothesis, so it reads as a claim about every non-unit digit. Counterexample: for any prime p ≥ 11 with p | m,
   the digit x = p has g = gcd(m, p²) ∈ {p, p²}, which is in no row. The contributor's `nonunit-box/NOTES.md`
   states the rows under the long-end hypothesis, which is correct (XII15 Lemma B(c): g ≤ 10).
   - The assembly does not use C12.66: it enters only inside C12.67 (§2.4). So it is **not** a field.
   - If a later level transcribes it, it must be under "J(x) or K(x) ≥ ⌈m/10⌉".
   - I suggest amending the wording of the record.
2. **The computations below 16·10⁶ were run only on b mod 5 ≠ 1.** C12.1 says "every base ≤ 100,000". Its
   `analyze.py` checks only bases with b % 5 ≠ 1 for completeness, and C12.9 and C12.44 say the same of their runs.
   - Each field therefore states what was computed, with b % 5 ≠ 1.
   - Lean adds Proposition V(i) for b ≡ 1 (mod 5). This is CHECK-C's slip 2, made into a checked joint.
3. **K at x = m.** XII5 §0 says "K(m) = 2 by definition", while XII2 §0 says "K ≥ 7 by convention". I follow
   XII2 §0 and referee C's `brute.py` (K = max(K, 7)). At the bar ⌈m/10⌉ ≥ 1,600,001 the difference never matters,
   and the endpoint lemma of §3 is proved for this definition.

## 1. The definitions

**Reused, byte-identical.** From Dan's repository at `7eb2feab` (as imported in `F12C`): `Niceness.conj12`,
`Niceness.Nice`, `Niceness.dig`. `F12C` proves its theorem about exactly these. Its shape is
`∀ b n u v a c, … → Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n`,
whose antecedent is `TwoRunNice` below.

No declaration of F12B/F12C is needed. `F12C.conj12_ge` covers only b ≥ 10^5,592,406 + 1, inside C12.63's range.
It could shrink C12.63's field to 10⁹ ≤ m < 10^5,592,406 at the price of a heavy dependency. I do not recommend
this: it removes nothing from what C12.63 needs.

**Choice for J and K: (a), the concrete definition, taken literally from [C12] (XII2 §0).** I do not use XII5
Lemma 1's label forms here; they come later, in stage 2 below.

- **Why concrete.**
  - The assembly never unfolds J or K. It passes `Long` from one field to the next, and the only place it looks
    inside is the endpoint lemma (x = 0, x = m). So the concrete definition costs about 60 lines of definitions
    and one lemma, not a harder proof.
  - In return, every hypothesis is a statement about the object that the papers and the computations mean. This
    is what makes discharging a field later a well-posed task.
  - The audit can test the definitions against recorded data. Referee C's `pr104/C/ends_small.out` holds 838
    exact (J, K) pairs from an independent big-integer reading of [C12]. C12.15 records that its bound fails at
    M = 619 (x′ = 477, K = 244 ≥ 242) and holds from 631, which is a sharp test of K.
- **Option (b) is kept for free.** Write the assembly section-generically over the four predicates (a `variable`).
  It then also proves "for every predicate `Long`, Inputs(Long) → conj12", and `Main` instantiates it with the
  concrete one. What (b) alone would lose:
  - The fields become statements about an unspecified predicate, so nothing ties them to the papers.
  - The endpoint facts become a 20th hypothesis instead of a lemma.
  - The audit's data tests are impossible.
- **Stage 2 (not in this package; the target for discharging C12.70 and anything that uses Lumen's engines).**
  - Prove XII5 Lemma 1(c) for these definitions: the low cube digit j of −x³/m³ and the high cube digit j ≥ 1 of
    (x/m)³ are `Wall.digit m X (−j−1)` and `Wall.digit m X (j−1)`.
  - `Wall.digit m X k = ⌊(m+1)·X(m²k(k−1)+2mk+2)/2m³⌋ mod (m+1)` is exactly Z(k) of XII16 §1, so it **is** the
    cube digit.
  - Prove Lemma 1(a), (b) against `Check.sq` (the square labels, with the k = 1 carry exception).
  - Then derive (E): no window of B consecutive pairwise-distinct Z values gives J ≤ B and K ≤ B + 6.

```lean
import Mathlib
import NicenessConjectures.Statements

namespace F12S
open Niceness

/-! ### The statement -/

/-- exactly the antecedent of `Niceness.conj12` -/
def TwoRunNice (b n : ℕ) : Prop :=
  ∃ u v a c : ℕ, 1 ≤ u ∧ 1 ≤ v ∧ a ≠ c ∧ a ≠ 0 ∧ a < b ∧ c < b ∧
    Nat.digits b n = List.replicate v c ++ List.replicate u a ∧ Nice b n
def NoTwoRun (b : ℕ) : Prop := ∀ n, ¬ TwoRunNice b n
def cdiv (p q : ℕ) : ℕ := (p + q - 1) / q          -- ⌈p/q⌉
def Lw (b : ℕ) : ℕ := cdiv b 5                      -- L = ⌈b/5⌉
def bar (m : ℕ) : ℕ := cdiv m 10                    -- ⌈m/10⌉

/-! ### The ends of [C12] (XII2 §0), m = b − 1 -/

/-- low end, length v: the low v b-adic digits of x²/m² (residue y) and of −x³/m³ (residue z) are 2v distinct values -/
def LowOK (b x v : ℕ) : Prop :=
  ∃ y z : ℕ, y < b ^ v ∧ z < b ^ v ∧
    (b : ℤ) ^ v ∣ (y : ℤ) * ((b : ℤ) - 1) ^ 2 - (x : ℤ) ^ 2 ∧
    (b : ℤ) ^ v ∣ (z : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 ∧
    ((List.range v).map (dig b y) ++ (List.range v).map (dig b z)).Nodup
/-- digit j ≥ 1 after the point of p/q -/
def fracDig (b p q j : ℕ) : ℕ := b ^ j * p / q % b
/-- leading zeros after the point, capped at 2 (z₂ ≤ 1, z₃ ≤ 2 for x ≥ 1) -/
def lead0 (b p q : ℕ) : ℕ := if q ≤ b * p then 0 else if q ≤ b ^ 2 * p then 1 else 2
/-- high end, length u: the forced digits z₂+1 … u−3 of (x/m)² and z₃+1 … u−4 of (x/m)³ are distinct -/
def HighOK (b x u : ℕ) : Prop :=
  ((List.Ico (lead0 b (x ^ 2) ((b - 1) ^ 2) + 1) (u - 2)).map (fracDig b (x ^ 2) ((b - 1) ^ 2)) ++
   (List.Ico (lead0 b (x ^ 3) ((b - 1) ^ 3) + 1) (u - 3)).map (fracDig b (x ^ 3) ((b - 1) ^ 3))).Nodup
def JGe (b x E : ℕ) : Prop := ∃ v, E ≤ v ∧ v ≤ Lw b - 1 ∧ LowOK b x v           -- J(x) ≥ E
def KGe (b x E : ℕ) : Prop := E ≤ 7 ∨ ∃ u, E ≤ u ∧ u ≤ Lw b - 1 ∧ HighOK b x u -- K(x) ≥ E, K ≥ 7
def JLe (b x N : ℕ) : Prop := ¬ JGe b x (N + 1)
def KLe (b x N : ℕ) : Prop := ¬ KGe b x (N + 1)
/-- an end ≥ ⌈m/10⌉ -/
def Long (b x : ℕ) : Prop := JGe b x (bar (b - 1)) ∨ KGe b x (bar (b - 1))

/-! ### Arithmetic -/

def gN (m x : ℕ) : ℕ := Nat.gcd m (x ^ 2)     -- g
def dN (m x : ℕ) : ℕ := Nat.gcd m (x ^ 3)     -- d
/-- Q·x³ = g·m·A + τ -/
def Rel (m x g Q : ℕ) (A τ : ℤ) : Prop := (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + τ
def ElevenT : List (ℕ × ℕ × ℕ) :=   -- (g; Q; |τ|), C12.59 / C12.63 (i)
  [(3,1,9), (4,1,8), (4,1,16), (4,2,16), (7,1,49), (8,1,64), (9,1,27), (9,1,54), (9,2,27), (9,2,54), (9,3,27)]
def ResidT : List (ℕ × ℕ × ℕ) := [(3,1,18), (4,1,24), (9,4,27)]          -- (g; Q; |τ|), C12.70
def ElevenU : List (ℕ × ℕ × ℕ) :=   -- (g, Q, t), t = |u|, τ = g·u, C12.69
  [(3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3)]
def ResidU : List (ℕ × ℕ × ℕ) := [(3,1,6), (4,1,6), (9,4,3)]               -- (g, Q, t), C12.69
/-- in one of the eleven classes (coprime form, as C12.63 (i) states the classes) -/
def InClasses (m x : ℕ) : Prop :=
  ∃ (Q : ℕ) (A τ : ℤ), 1 ≤ Q ∧ Rel m x (gN m x) Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧
    (gN m x, Q, τ.natAbs) ∈ ElevenT
/-- the table of C12.68 = the input table of C12.69 (identical heads of both PROOF.md): step, bounds at Q = 1, 2, … -/
def rowTbl : ℕ → ℕ → Option (ℕ × List ℕ)
  | 3, 3 => some (3, [24, 15, 9])
  | 4, 4 => some (2, [28, 22, 16, 10])
  | 4, 8 => some (2, [30, 24, 18, 10])
  | 7, 7 => some (7, [28, 21, 21, 14, 14, 7, 7, 7])
  | 8, 8 => some (8, [24, 24, 16, 16, 16, 8, 8, 8])
  | 9, 9 => some (3, [27, 24, 21, 18, 18, 15, 12, 9, 9, 6])
  | 9, 27 => some (3, [42, 36, 33, 30, 27, 24, 21, 15, 12, 9, 6])
  | _, _ => none
def InTable (g d Q t : ℕ) : Prop :=
  (g = 4 ∧ (d = 4 ∨ d = 8) ∧ Q = 6 ∧ t = 12) ∨
  ∃ s bs, rowTbl g d = some (s, bs) ∧ 1 ≤ Q ∧ Q ≤ bs.length ∧ 0 < t ∧ s ∣ t ∧ t ≤ bs.getD (Q - 1) 0

/-! ### Base shapes -/

def IsGP (G m : ℕ) : Prop := ∃ P, P.Prime ∧ m = G * P
def IsPow2 (m : ℕ) : Prop := ∃ i, m = 2 ^ i
def Family (m : ℕ) : Prop := IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m ∨ IsPow2 m
def Adm (m : ℕ) : Prop := ¬ 5 ∣ m ∧ m % 4 ≠ 2
/-- C12.70's exception column, row by row -/
def Exc70 (g m : ℕ) : Prop :=
  (g = 3 ∧ IsGP 3 m) ∨ (g = 4 ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)) ∨ (g = 9 ∧ IsGP 9 m)

/-! ### Units, 𝒦₃ and (H) -/

def t0 (m x : ℕ) : ℕ := min (x ^ 3 % m) (m - x ^ 3 % m)            -- m‖x³/m‖
def HZ (m x : ℕ) (Z : ℤ) : ℕ := m / Int.gcd (m : ℤ) ((x : ℤ) - Z)    -- m/gcd(m, x − Z)
def K3 (P x : ℕ) : Prop :=                                         -- 𝒦₃(3P), C12.15
  ∃ x' : ℕ, x = 3 * x' ∧ 0 < x' ∧ x' < P ∧
    ((P : ℤ) ∣ 3 * (x' : ℤ) ^ 3 - 1 ∨ (P : ℤ) ∣ 3 * (x' : ℤ) ^ 3 + 1)
def HypH (P : ℕ) : Prop :=                                         -- (H) of C12.16
  ∀ x, K3 P x → JLe (3 * P + 1) x (Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100) ∧
    KLe (3 * P + 1) x (Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100)
```

**Notes on fidelity** (the audit should re-derive each):

- **`LowOK`.** m ≡ −1 (mod b) is a b-adic unit. So the low v digits of x²/m² are the digits of the unique
  y < b^v with y·m² ≡ x² (mod b^v), and likewise for z with −x³. Referee C's `brute.py` reads the same digits
  from n = x(b^V − 1)/m.
- **`HighOK`.** The forced digits are positions z₂+1 … u−3 of the square and z₃+1 … u−4 of the cube
  (XII2 §0, XII5 Lemma 2). `List.Ico a (u−2)` is a … u−3.
- **`lead0`.** It is exact for 1 ≤ x ≤ m, because b²x² > m² and b³x³ > m³. For x = 0 it is a convention, and
  a ≠ 0 there.
- **`JGe` and `KGe` are stated as "there is a length ≥ E".** J and K are maxima, so no monotonicity lemma is
  needed. J and K are capped at L − 1 as in [C12].
- **`Long` is "J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉".** This is the reading of C12.59, C12.64–C12.70 and 104 §5. A nice
  word has u + v = L, so max(u, v) ≥ ⌈L/2⌉ ≥ ⌈m/10⌉.
- **`InClasses` carries gcd(Q, A) = 1.** C12.56 and C12.57 do not need it, so this makes C12.59's field
  *weaker*. That is the safe direction, and the chain delivers coprimality anyway.
- **The u-form "Q·X/g = m·A + u" is written `Q·x³ = g·(m·A + u)`.** The two are equivalent since g | x³, and
  the second has no division in it.

## 2. The hypotheses (fields of `structure Inputs : Prop`)

### 2.1 Conventions and list of fields

- **Indexing.** Every field is indexed by m = b − 1 or by b, exactly as its record is, and every numeral is the
  recorded one.
- **Evidence label.** Each field's doc comment gives its record ID, its source file and the evidence. The label is
  copied into the comment as in the table, for example: "C12.69; `contrib/lumen/progression-grid/PROOF.md`,
  `contrib-checks/pr102/CHECK-A.md` §Statement; written proof with a computed ledger and an exact certificate,
  checked twice; not in Lean."
- **Count.** There are **19 fields**. A 20th, `endpoints`, is used only if leg 3 fails (§4).

```lean
structure Inputs : Prop where
  /-- C12.1 (`DAN12/C12/`): exact computation, two programs (C12.1, C12.7), b % 5 ≠ 1 as run -/
  c12_1 : ∀ b n, 2 ≤ b → b ≤ 100000 → b % 5 ≠ 1 → TwoRunNice b n → b = 10 ∧ n = 69
  /-- C12.9 (`PUSH24/XII6/run1e6/`): exact computation, one program; 5,309 bases re-run by C12.27 -/
  c12_9 : ∀ b, 100001 ≤ b → b ≤ 1000000 → b % 5 ≠ 1 → NoTwoRun b
  /-- C12.44 (`PUSH24/XII6/anvil/RESULT.md`): exact computation, one cluster run; partial re-runs -/
  c12_44 : ∀ b, 1000001 ≤ b → b ≤ 16000000 → b % 5 ≠ 1 → NoTwoRun b
  /-- Proposition V (XII14 §5; C12.23): written, elementary -/
  propV : ∀ b n, 2 ≤ b → (5 ∣ b - 1 ∨ (b - 1) % 4 = 2) → ¬ Nice b n
  /-- C12.15 Theorem E (`PUSH24/XII12/`): written with a computation (136,035,453 witnesses), checked twice + third reading -/
  c12_15E : ∀ P, P.Prime → 631 ≤ P → ∀ x, K3 P x →
    JLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1) ∧ KLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1)
  /-- C12.16 (`PUSH24/XII13/`): written with computations (range A, bridge, X, X₂), checked three times; conditional on (H) -/
  c12_16 : ∀ P, P.Prime → 3700000 ≤ P → HypH P → NoTwoRun (3 * P + 1)
  /-- C12.32 (`contrib/lumen/four-bridge/`): contributed, written, checked twice -/
  c12_32 : ∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1)
  /-- C12.34 (`contrib/lumen/eight-bridge/`): contributed, written, checked twice (pairs form) -/
  c12_34 : ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)
  /-- C12.13 (`PUSH24/XII10/`, XII9 Cor. 5 below 1,777,778): written with computations, checked three times -/
  c12_13 : ∀ P, P.Prime → 1000000 ≤ P → NoTwoRun (9 * P + 1)
  /-- C12.37 (`contrib/lumen/smooth-ends/`): e ≥ 30 written, 24 ≤ e ≤ 29 exhaustive computation re-run; checked three times -/
  c12_37 : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1)
  /-- C12.64 (`contrib/lumen/unit-list/`, `pr92/CHECK-A.md`): written with a ledger, checked twice. The
  form recorded in EXPERIMENTS (not A's sharpening t₀ ∈ {1, 8}, gcd(H_Z, 10) = 1). -/
  c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
    (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
        (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
    (21 ≤ t0 m x →
      (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
      (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64))
  /-- C12.65 (a) (`contrib/lumen/unit-residuals/`, `pr94/CHECK-A.md`): written, checked twice -/
  c12_65a : ∀ m x (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → 1 ≤ |d| → |d| ≤ 5 →
    (m : ℤ) ∣ (x : ℤ) ^ 2 - d → 21 ≤ t0 m x → ¬ Long (m + 1) x
  /-- C12.65 (b): written with an exact certificate (68,027,880 rows) run twice; inside: Lemma T, C12.60, C12.62 -/
  c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
     (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
    ¬ Long (m + 1) x
  /-- C12.67 (`contrib/lumen/phase-box/`, `pr98/CHECK-A.md`): written with a ledger, checked twice; uses C12.66 inside -/
  c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
      (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ)
  /-- C12.68 (`contrib/lumen/box-descent/`, `pr100/CHECK-A.md`): written with a calculation, checked twice -/
  c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
    Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
    InTable (gN m x) (dN m x) Q u.natAbs
  /-- C12.69 (`contrib/lumen/progression-grid/`, `pr102/CHECK-A.md`): written, ledger + certificate, checked twice -/
  c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU
  /-- C12.70 = 104 (L) (`contrib/lumen/three-residuals/`, `pr104/CHECK-A.md`): engines in Lean, rest written,
  checked twice; ends form of (L) -/
  c12_70 : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x
  /-- C12.59 (`contrib-checks/pr80/CHECK-A.md`, `CHECK-B.md`; third reading pr76 C): conditional reduction,
  derived by two referees; ONE hypothesis here, split in Appendix A -/
  c12_59 : ∀ m, 16000000 < m → m < 9 * 10 ^ 12 → Adm m →
    (∀ x, x ≤ m → Long (m + 1) x → InClasses m x) → NoTwoRun (m + 1)
  /-- C12.63 (ii) (`contrib/lumen/spaced-lifts/`, `pr90/`, third reading pr88 C): conditional synthesis,
  checked twice; ONE hypothesis here, split in Appendix A -/
  c12_63 : ∀ m, 10 ^ 9 ≤ m → NoTwoRun (m + 1)
```

### 2.2 Each field against its record (the audit's first table)

| field | recorded statement (where) | as transcribed | deliberate differences |
|---|---|---|---|
| `c12_1` | "every base b ≤ 100,000: only 69 in base 10" (C12.1) | 2 ≤ b ≤ 10⁵, b % 5 ≠ 1 | the residue restriction is what the run covered (`analyze.py`); C12.7 (second program) is the evidence, not a field |
| `c12_9` | every b ∈ [100,001, 1,000,001) with b mod 5 ≠ 1 (C12.9) | same | C12.27 is a re-run, not a field |
| `c12_44` | every b ∈ 1,000,001 … 16,000,000 with b mod 5 ≠ 1 (C12.44) | same | none |
| `propV` | "5 \| m or m ≡ 2 (mod 4): no nice number at all" (XII14 §5) | for every n | b ≥ 2 added (m ≥ 1) |
| `c12_15E` | P ≥ 631 prime, x ∈ 𝒦₃(3P): J, K ≤ ⌈13m/100⌉ − 1 (C12.15) | same, 𝒦₃ as recorded | none |
| `c12_16` | P ≥ 3,700,000 prime, (H): no nice two-run number in 3P + 1 (C12.16; 104 §5 table) | same, (H) a premise | split from C12.15 so that Lean checks the joint (proved: `hypH_of_E`) |
| `c12_32` | P ≥ 4,000,000 prime: no nice two-run number in 4P + 1 (C12.32) | same | the end bounds of the record are not needed |
| `c12_34` | P ≥ 2,000,000 prime: no nice two-run number in 8P + 1 (C12.34) | same | "pairs only" concerns (O8), not the conclusion |
| `c12_13` | P ≥ 10⁶ prime: no nice two-run number in 9P + 1 (C12.13 exact state, CHECK-C §1) | same | none |
| `c12_37` | e ≥ 24: ends < ⌈m/10⌉, so no nice two-run number in 2^e + 1 (C12.37) | the conclusion | the end form is not needed |
| `c12_64` | as in `pr92/CHECK-A.md` and the entry, unit = gcd(x, m) = 1, 1 ≤ x < m | same | the sharpenings of A are not transcribed (weaker field) |
| `c12_65a`, `c12_65b` | `pr94/CHECK-A.md` (a), (b) | same | (c) is proved by Lean from 64, 65a, 65b |
| `c12_67` | `pr98/CHECK-A.md`; "1 ≤ \|τ\|/g ≤ 300 (g \| τ)" | g \| τ ∧ g ≤ \|τ\| ≤ 300g | division-free, equivalent |
| `c12_68` | `pr100/CHECK-A.md`; QX/g = mA + u | Q·x³ = g(mA + u) | equivalent since g \| x³; table = `rowTbl` |
| `c12_69` | `pr102/CHECK-A.md`; m < 10⁹, table a hypothesis | same | none (the certificate also covers m = 10⁹; not needed) |
| `c12_70` | `pr104/CHECK-A.md` (L): window form "hence J ≤ ⌈49m/500⌉ − 1, K ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉" | ends form (¬Long) | the window form and (E) are the next level (Appendix A) |
| `c12_59` | C12.59 entry: 16·10⁶ < m < 9·10¹², 5 ∤ m, m ≢ 2 (4), every long digit in the eleven → no nice two-run | same; "every digit" = every 0 ≤ x ≤ m | `InClasses` with coprimality (weaker field) |
| `c12_63` | C12.63 (ii): no nice two-run number for b − 1 ≥ 10⁹ | same | none |

### 2.3 Inputs not fields, and why

These are recorded results that the assembly does not need as fields:
- **C12.7, C12.27.** They are second programs for C12.1 and C12.9. They count as evidence, so they go in the doc
  comments.
- **C12.66.** It is used only inside C12.67, whose record says so. Its recorded wording is false as stated
  (finding 1).
- **C12.71.** A second route at the prime shapes, which 104 §5 does not use.
- **C12.62, C12.60, XII15 Lemma T.** They are inside C12.65(b) and C12.63.
- **The [C12] reduction.** It is inside every whole-base result and inside C12.59. The assembly needs only its
  endpoint part, which is proved (§3).

## 3. The proof plan

```
conj12_of_inputs (I : Inputs) : Niceness.conj12
  intro b n u v a c …; get hT : TwoRunNice b n          -- bridge, ~15 lines
  m := b − 1
  ├─ b ≤ 16,000,000:  b % 5 = 1 → propV (5 | m);  else c12_1 / c12_9 / c12_44 by range     (~30)
  ├─ m ≥ 10⁹: c12_63                                                                        (~5)
  └─ 16,000,000 ≤ m < 10⁹:
     ├─ ¬Adm m → propV          (m = 16,000,000 lands here: 5 | m)                          (~10)
     ├─ Family m: 3P → P ≥ 3.7·10⁶ by omega, c12_16 with hypH_of_E (c12_15E);  4P → c12_32;
     │            8P → c12_34;  9P → c12_13;  2^i → pow_range, c12_37                       (~60)
     └─ otherwise c12_59 m, needs ∀ x ≤ m, Long → InClasses:                                 
          x = 0, x = m: endpoint lemma (not Long, 16·10⁶ < m)                              (leg 3)
          unit: units_short — C12.65 (c) from c12_64, c12_65a, c12_65b, case split
                on t₀ ≤ 20 and on Z ∈ {±1, ±2} → contradiction                            (~100)
          non-unit: g_gt_one; c12_67 → (Q, A, τ); u := τ / g, τ = g·u, |τ| = g·|u|;
                c12_68 → InTable; c12_69 → ElevenU ++ ResidU;
                ElevenU → InClasses by eleven_conv;  ResidU → resid_conv, ¬Family → ¬Exc70,
                c12_70 → ¬Long, contradiction                                              (~150)
```

**Proved already in the sketch.** `jle_mono`, `kle_mono`, `hypH_of_E` (by `omega` on ⌈·⌉), `pow_range`,
`eleven_conv` and `resid_conv` (by `decide`), `ranges` (the four prime families), `g_gt_one`. Total 60 lines.

**Mathlib facts needed:**
- `Nat.Coprime` and `Nat.gcd` divisibility;
- `dvd_pow_self`;
- `Int.ediv_mul_cancel` and `Int.natAbs_mul`;
- `Int.gcd_comm`;
- `Nat.pow_le_pow_right`;
- `List.mem_cons`, with `simp` on the four-element Z list;
- `omega` for every range.

Primality is never case-split. `P.Prime` is only carried from `Family` to the field.

**Where it could get stuck:**
1. **The endpoint lemma** (`¬ Long (m+1) 0`, `¬ Long (m+1) m` for m > 16·10⁶). For x = 0: b^v | y·m² with
   gcd(b, m) = 1 forces y = 0. For x = m: y = 1 and z = b^v − 1, all of whose digits are m. For the high end,
   `fracDig` is 0 for j ≥ 1 at x = 0 and at x = m. This means b-adic coprimality in ℤ, `Nat.digits`-free
   arithmetic with `dig`, and `List.Nodup` of a list with two equal entries. Estimate 120–250 lines; it is the
   only part with real proof content.
2. **Casts.** The ℕ/ℤ casts between `Rel`, the u-form and `natAbs`. Routine, but the most likely place to lose
   an hour.
3. **List membership after `C12.69`.** Destructure the 14 cases with `simp [ElevenU, ResidU]` into equations,
   or keep the membership and use the two `decide` lemmas, which is what I recommend.

**Size.**
- `Defs.lean`: about 130 lines, as compiled.
- `Inputs.lean`: about 170 lines with doc comments.
- Assembly proofs: 400–550 lines.
- Endpoint lemma: 120–250 lines.
- `Check.lean` and the twins (below): about 120 lines.
- **Total about 950–1,250 lines.** Measured leg rates (proving 300–900 lines per leg of 10–40 minutes) give
  **three legs, a few hours in all.** It needs eventeo; no human or other hardware.

## 4. Legs and audit

**Leg 1: statements** (`F12S/Defs.lean`, `F12S/Inputs.lean`, `F12S/Probe.lean`, `Check.lean`; compiled, no
`sorry`):
- §1 and §2, with the full doc comments of §2.1.
- `Probe.lean`:
  - computable twins `jEnd b x` and `kEnd b x` (as in `pr104/C/brute.py`), with proofs of
    `JGe b x E ↔ E ≤ jEnd b x` for 1 ≤ x ≤ m (est. 60–120 lines);
  - `#eval` comparisons against `contrib-checks/pr104/C/ends_small.out` (838 digits);
  - K at m = 1857, x = 1431 (expect 244, C12.15) and the table counts 267 and 175.
- If the twin equivalence is not done in leg 1, the twins test only themselves; then they go to leg 3.

**Pre-audit of statements**, before leg 2. One independent reader checks the table of §2.2 field by field against
the record. This matters more than the proof: the statements are the whole value.

**Leg 2: assembly** (`F12S/Units.lean`, `F12S/NonUnits.lean`, `F12S/Assembly.lean`). The main theorem is
`conj12_of_inputs_E (I : Inputs) (E : Endpoints) : Niceness.conj12`, where
`Endpoints : Prop := ∀ m, 16000000 < m → ¬ Long (m+1) 0 ∧ ¬ Long (m+1) m`. Proofs of §3 except the endpoint lemma.

**Leg 3: endpoints and the final theorem** (`F12S/Endpoints.lean`, `F12S/Main.lean`; in parallel with leg 2,
disjoint files):
- `endpoints : Endpoints`;
- `conj12_of_inputs (I : Inputs) : Niceness.conj12`;
- the twins' equivalence if leg 1 left it.

Kill criterion: if the endpoint lemma is not done within the leg, `Endpoints` becomes a 20th field, labelled
"[C12], XII5 §0 / XII16 §1: written, read many times", and `Main` takes it from `Inputs`.

**The independent audit must check:**
- **Rebuild and axioms.** Rebuild on a separate checkout and print the axioms of `conj12_of_inputs`: exactly
  `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, `native_decide`, `axiom`, `opaque` or `implemented_by`.
- **Dan's statement.** `Niceness.conj12` comes from Dan's files, sha-identical to
  `2026-11-external/dan-1130/conjectures/lean/`.
- **Each field against its record.** Use §2.2, the EXPERIMENTS entry and the referees' recordable statement,
  numeral by numeral: ranges, strict or not strict, which shapes are excepted, which lists. Above all:
  - `c12_59`'s quantifier over every 0 ≤ x ≤ m;
  - `c12_70`'s exception rows;
  - the table against both PROOF.md heads;
  - the eleven against C12.63 (i) and C12.69;
  - the three against C12.69 and C12.70.
- **The definitions against the papers.** `LowOK` and `HighOK` against XII2 §0 and XII5 Lemma 2 (positions
  z₂+1 … u−3, z₃+1 … u−4), and the L − 1 cap and the K ≥ 7 convention. Run the `Probe` comparisons, including
  the C12.15 kill test at M = 619 and M = 631.
- **No field is vacuous by its form.** Each field's hypotheses must be satisfiable where it is used. For example,
  `Adm` with `16000000 < m` cannot contradict `Family`'s complement. A field that cannot fire would make the
  assembly prove nothing about those bases.
- **The assembly applies every field inside its recorded range.** This is checked by Lean, but the auditor reads
  the case tree.

## 5. Inventory: what discharging each field would take

Words are the field's own written source. "Cited" names what it rests on that is not itself a field. "Beyond
the kernel" means a computation that Lean's kernel cannot replay in any realistic time; such a field can only be
discharged by a verified checker plus a certificate, or not at all. All estimates are first guesses; legs as in
§3.

| field | own source (words) | finite computations | in Lean already | discharge guess |
|---|---|---|---|---|
| `propV` | ≈ 200 (XII14 §5) | none | the digit-count half is in F12 (`nice_len`); Mathlib has `Nat.modEq_digits_sum` | **1 leg, 150–300 lines. Recommended first.** |
| `c12_1` | run notes (DAN12/C12) | 10⁵ bases, about 10⁴ CPU-s | none | beyond the kernel; stays a trusted computation |
| `c12_9` | `RUN-1E6.md` | 720,000 bases, about 84 process-hours | none | beyond the kernel |
| `c12_44` | `RESULT.md` | 1.2·10⁷ bases, a cluster run | none | beyond the kernel |
| `c12_15E` | about 12,600 (XII12) | 136,035,453 collision witnesses (about 1.5 GB) for 101 ≤ M < 6.5·10⁸; exact ends 631–5,077 | none | analytic part from 6.5·10⁸: unknown, several legs; witnesses beyond the kernel |
| `c12_16` | about 31,000 (XII13) | range A (one run), the bridge (1.96·10⁶ primes, 2.4·10⁷ digits), X, X₂ | none | beyond the kernel (computations); written part unknown, ≥ 10 legs |
| `c12_13` | about 26,000 (XII10) | X: 150,870 digits; bridge: 400,526 digits | none | beyond the kernel; written part unknown, ≥ 10 legs |
| `c12_32` | 1,500 own + cited (pr34 text, XII5 L3–8, XII7 L.R, XII14 Cor. 4) | none (binding inequality) | auxiliary identities only (36 lines) | Fourier-analytic; unknown; guess 5–15 legs, comparable to F12B |
| `c12_34` | 4,000 own + cited (pr36, pr38, XII5, XII14, XII2, XII8) | none | auxiliary (120 lines) | as above, unknown |
| `c12_37` | 3,300 own | e = 24–29: every digit with 4 ∤ x, about 10⁹ digits | 2 auxiliary lemmas | written part (e ≥ 30) unknown; computed part beyond the kernel |
| `c12_64` | 2,500 own + XII15, TL | ledger: 865 phase cases in interval arithmetic (sinc, π) | spacing bounds (76 lines) | ledger with transcendental bounds in the kernel: possible in principle, unknown cost; 5–10 legs |
| `c12_65a` | part of 2,000 own | margin at 16·10⁶ (exact rationals) | 7 identities (87 lines) | written; probably 2–4 legs once ends are concrete |
| `c12_65b` | part of 2,000 own + C12.60, C12.62, Lemma T | certificate: 68,027,880 rows, 4.66·10⁹ shift bits | none of the certificate | beyond the kernel |
| `c12_67` | 1,800 own + C12.66 (1,700) + SL, XII15 | ledger: 2,666 triples, interval arithmetic | separation lemma, determinant pieces | unknown; ≥ 5 legs; transcendental ledger |
| `c12_68` | 1,800 own + NB | 43,456 inputs | auxiliary | unknown; the calculation may fit the kernel only with a checker |
| `c12_69` | 2,100 own + SL §5, XII15 | 199 margins + certificate of 6,416 cases | auxiliary algebra | certificate maybe kernel-sized (exact integers, 6,416 cases: unknown); margins transcendental |
| `c12_70` | 2,400 (§§1–4) | none (no sampling enters) | **the engines `placed`, `translate8`, `shortTranslate8` (322 lines, audited statements)** | **the most dischargeable: stage 2 (XII5 Lemma 1(c) for the concrete ends, then (E)) + §4's factor choices; 2–4 legs, 800–1,500 lines** |
| `c12_59` | pr80 A, B (assembly) + C12.56, C12.57 + 11 whole-base rows | C12.35, C12.40, C12.46, C12.58 computations | pieces of C12.56/57 (936 lines) | beyond the kernel through its computed rows; the conditional logic itself is like this package (1–2 legs) |
| `c12_63` | 3,200 own + C12.62 (2,500), C12.55 chain, C12.59 | two ledgers (354 cases; 19,720 combinations + a 2,826-triple grid) | algebraic lemmas only; separately F12C proves every b ≥ 10^5,592,406 + 1 | unknown; many legs; the range 10⁹ … 10^5,592,406 is the obstacle |

**Sober summary.**
- About 7 of the 19 fields contain computations beyond the kernel (`c12_1`, `c12_9`, `c12_44`, `c12_15E`,
  `c12_16`, `c12_13`, `c12_65b`), and `c12_37` and `c12_59` contain such parts too. A full discharge in Lean is not
  in sight.
- What is in reach:
  - the package itself (three legs);
  - `propV` (one leg);
  - `c12_70` (stage 2 plus §4; 2–4 legs);
  - possibly `c12_65a`.
- With these, Lean would check the whole assembly and the residual triples. The remaining trust would sit, by name,
  in 16–17 recorded results.

## Appendix A. The fields that are assemblies, and their next level (not designed)

**`c12_59` (C12.59)** would split into:
- [C12] (u + v = L, v ≤ J(c), u ≤ K(a));
- C12.56 (g = 9 classes, outside 9P and m/9 = 2^i3^j);
- C12.57 (g = 3, 4, 7, 8 classes, outside its exception table);
- Proposition V;
- the whole-base rows inside 16·10⁶ < m < 9·10¹²:
  - C12.16 (3P), C12.32 (4P), C12.34 (8P), C12.13 (9P);
  - C12.37 (2^e, e ≥ 24), C12.41 (3·2^i, i ≥ 23);
  - C12.35 (3^e, e ≥ 16), C12.39 + C12.40 (9·2^i, i ≥ 21);
  - C12.38 (4·3^j, j ≥ 14), C12.46 (2^i3^j with i, j ≥ 3, below 10¹⁶);
  - C12.58 (7·2^i, 22 ≤ i ≤ 43).

**`c12_63` (C12.63 (ii))** would split into:
- C12.62 (no long unit from 10⁹);
- C12.63 (i) (long non-units in the eleven from 10⁹);
- C12.59 restricted to [10⁹, 9·10¹²);
- C12.55 (m ≥ 9·10¹², itself an assembly: C12.54 with C12.59-type logic and the whole-base rows above 9·10¹²);
- Proposition V and [C12].

**`c12_70` (104 (L))** would split into:
- the window statement "every [a, a + 49m/500) holds i < j with Z(i) = Z(j)", from `placed`, `translate8` and
  `shortTranslate8` and the §4 factor choice;
- (E) from XII5 Lemma 1(c) (stage 2).

**`c12_16`** would split into C12.16's Theorems R, D and C, range A, the bridge and X₂. **`c12_13`** into
Theorems A, B, D and C, Computation X, the bridge and XII9 Corollary 5. Both are named here only.

## Appendix B. What I was unsure of

- **Whether C12.1's halfblock run started at b = 2.** `analyze.py` checks completeness over `range(2, B + 1)`,
  which suggests it did. If it did not, the bases below its start need a `decide` lemma; this is tiny for
  b ≤ 6, but I did not check how far up that stays cheap.
- **The convention for K.** K = max(K, 7) follows XII2 §0 and referee C; it is irrelevant at the bar.
- **Whether `lead0`'s cap at 2 is right for x = 0.** It is irrelevant, since a ≠ 0 and the lemma for J(0) uses
  `LowOK` only.
- **The discharge estimates in §5.** They are guesses, except for `propV`, `c12_70` and the package itself, which
  rest on measured leg rates and on code that exists.
- **The niceness package on eventeo.** For the sketch I used `~/research/leanc/conj10/.lake/packages/niceness-conjectures`
  at `7eb2feab`, the revision F12C's audit names. I did not re-hash its files against `dan-1130`.
