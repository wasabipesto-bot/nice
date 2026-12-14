# F6R: how far are we from his `conj6constructive`, as pinned?

Assessment, one Opus agent, alone, 2026-12-14 22:57–23:20 UTC. No proving, no search for witnesses, no program
written. Pinned repository: `2026-11-external/dan-1130/conjectures/lean/NicenessConjectures/` at
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (read in full: `Machine.lean`, `Basic.lean`, `Checks.lean`; the
`conj6` lines of `Statements.lean`; `Lemmas.lean` headers). Lean work on eventeo in `~/research/leanc/scratch-6r/`
(mirror of the sources: `F6R/lean/`). Nothing left running.

## Answer first

| | how far | the one thing missing |
|---|---|---|
| (i) mathematics | **three exponents**: k = 11, 14, 15 have no known root; every other k ≥ 3 with 4 ∤ k has one | roots at k = 11, 14, 15 (best known 1,500/1,536; 11,260/12,288; 22,208/24,576) |
| (ii) a written resolution | **the three roots plus about three pages**: a described program with an evident cost bound | the three roots; the program description is routine (design in §3) |
| (iii) a Lean proof of the pinned statement | **not feasible at present**: no route for k = 17–27, besides the three missing roots. The restriction to k ≥ 36 is **about 6 legs (range 5–9)** | a Lean proof that a root reaches 3b/4 at k = 17, 18, 19, 21, 22, 23, 25, 26, 27 (bases 2¹⁷ to 2²⁷) |

**The paragraph.** Mathematically the constructive form is settled except at k = 11, 14 and 15. The pinned
statement quantifies over all of ℬ, so a single one of these three with no root at all would make it **false**.
Exhaustive search there is out of the question (2^(11·410) candidates at k = 11), so the statement can be proved only
if someone finds the three roots. A careful reader would accept a written resolution once they are found. That
resolution is our roots (C6A, C6M, the contributed witnesses), checked by exact computation where the proofs are
computational, together with the program of §3: about thirty routines of ordinary integer arithmetic at cost
O(k·b²) ≤ O(b³) in his model. A Lean proof of the pinned statement has a second obstacle, which does not depend on
the missing roots. For b = 2¹⁷ … 2²⁷ the only evidence that a root reaches 3b/4 is a computation over 10⁵–10⁸
digits. The kernel cannot do this: the measured limit is k = 15, and k = 17 runs out of 12 GB in 17 s. No structural
proof exists for any root in that band, because C6A starts at k = 27 and the exact union is needed there; C6M is
analytic only from k = 57. So (iii) is infeasible until one of three things happens: a new structural theorem for
the band 17–27, a kernel-scale certificate technology, or a decision to accept `native_decide`, which still does not
reach k = 33–35 by computation. The program half of (iii) is a self-contained engineering task of about
6 legs. **The strongest restricted statement clearly within reach** is the pinned statement verbatim over
{2ᵏ : k ≥ 36, 4 ∤ k}: `F6R.conj6constructive_from36` (§4), which elaborates against his definitions.

## 1. His RAM model (`Machine.lean`), exactly

**Program.** `abbrev Program := List Instr`: a finite list of instructions, fixed independently of the input ("a
single fixed program (uniform in the input)"). Running off the end of the list halts.

**Instructions** (cells `m[i]`, `i : ℕ`; `d x y a s` are cell numbers written in the program, `v` a constant, `t` an
instruction index):

```lean
inductive Instr
  | const (d v : ℕ)      -- m[d] := v
  | add (d x y : ℕ)      -- m[d] := m[x] + m[y]
  | sub (d x y : ℕ)      -- m[d] := m[x] - m[y]   (truncated at zero)
  | mul (d x y : ℕ)      -- m[d] := m[x] * m[y]
  | div (d x y : ℕ)      -- m[d] := m[x] / m[y]   (division by zero gives zero)
  | mod (d x y : ℕ)      -- m[d] := m[x] % m[y]
  | load (d a : ℕ)       -- m[d] := m[m[a]]       (indirect read)
  | store (a s : ℕ)      -- m[m[a]] := m[s]       (indirect write)
  | jz (x t : ℕ)         -- if m[x] = 0 jump to t, else continue
  | jmp (t : ℕ)          -- jump to t
  | halt
```

So there is multiplication, division and remainder, but no exponentiation, and there is indirect addressing. Loops
are built from `jz`/`jmp` with absolute targets. There is no bitwise instruction and no comparison other than
"= 0". `x ≤ y` is tested as `jz (x - y)`.

**Memory.** `structure State where pc : ℕ; mem : ℕ → ℕ`. Every cell holds an **arbitrary natural number**, with no
word bound. Memory is unbounded, addressed by ℕ, and zero at the start.

**Input `[b]`.** `initState input = ⟨0, fun i => input.getD i 0⟩`: pc = 0, cell 0 = b, all other cells 0.
**Output for conjecture 6**: the post-condition reads **`t.mem 0`**, the content of cell 0 in the final state. It
does not use `outputList`, the length-prefixed convention that conjectures 2 and 4 use.

**Cost: logarithmic, charged on the values.** `bits v = Nat.size v`, the binary length (bits 0 = 0).

```lean
def arith (s : State) (d x y : ℕ) (f : ℕ → ℕ → ℕ) : State × ℕ :=
  let r := f (s.mem x) (s.mem y)
  (⟨s.pc + 1, Function.update s.mem d r⟩, 1 + bits (s.mem x) + bits (s.mem y) + bits r)
```

`add/sub/mul/div/mod` cost 1 + bits(operand 1) + bits(operand 2) + bits(result). This is linear even for `mul`
and `div`, as if arithmetic were quasi-linear (stated as a deliberate choice). `const d v` costs 1 + bits v: a
constant written in the program **is charged for its length when it is written**. Only the cell names are free.
`load`/`store` cost 1 + bits(address) + bits(value), `jz x t` costs 1 + bits(m[x]), `jmp` costs 1. `step` returns
`none` at `halt` or when `p[pc]?` is `none`.

**Runs.** `RunsTo p s t c` is the inductive big-step relation: `done` if `step p s = none`, otherwise one step and
the costs add. **`RunsWithin p input T post := ∃ t c, RunsTo p (initState input) t c ∧ post t ∧ (c : ℝ) ≤ T`**:
the program **halts** on the input, in a state where `post` holds, after total cost at most T. Every step costs at
least 1, so c also bounds the number of steps. `step` is a function, so the run is unique. Nothing is required of
inputs outside ℬ: the program may diverge there.

**What is real-valued, and why.** Only the bound T : ℝ. `RunsWithin` is shared with conjecture 2, whose bound is
`b ^ ((1/2 - ε) * rootLen b + g b)` with real ε and g. In conjecture 6 the bound is `C * (b : ℝ) ^ k` with naturals C
and k, so the reals are only a cast.

**`Checks.lean`.** `diverse_8 : ∃ n ∈ I 8, 3*8 ≤ 4*distinctLetters 8 n` and `diverse_32` for 2,162,580,180 at
b = 32. Both use **`native_decide`**, so they rely on the extra axiom `Lean.ofReduceBool`. `copyProg_runs` is the
only machine fact in the repository: a three-instruction program, checked by `rfl`/`simp`. Nothing else in his
repository reasons about programs.

**What `conj6constructive` asks**, unfolded (checked by `Iff.rfl` in `F6R/lean/Restricted.lean`): one fixed program
p and naturals C, k such that for **every** b = 2ᵏ', k' ≥ 3, 4 ∤ k', p halts on [b] within cost C·b^k with
`m[0] ∈ I b` (L = ⌊(b+3)/5⌋ digits, lengths of n² and n³ summing to b) and 4·distinctLetters ≥ 3b. Polynomial
cost forbids search, because I_b has about b^L members. Finitely many bases can be special-cased by the program,
but each one still needs a proof that its output has the property.

## 2. What a proof needs, item by item

### (a) A root for every admissible k, and its Lean status

Kernel cost, measured on eventeo in `scratch-6r` (logs `s*.log`, `f17.log`). The probe was Lumen's scheme
(`expand` with fuel = `Nat.digits` below a power, a bitmask `tally` = card of the letter set, `decide +kernel`) on
a synthetic root of the right length. One Lean process, `nice -n 10`, `ulimit -v 12 GB`:

| k | b | digits of n² + n³ | bits of n³ | kernel time |
|---|---|---|---|---|
| 11 | 2,048 | 2,048 | 13.5 k | 2 s |
| 13 | 8,192 | 8,192 | 63.9 k | 5 s |
| 14 | 16,384 | 16,384 | 138 k | 8 s |
| 15 | 32,768 | 32,768 | 295 k | 16 s |
| 17 | 131,072 | 131,072 | 1.34 M | **out of memory (GMP alloc) after 17 s** |
| 17 | (divide-and-conquer digits + value-range count, my quick variant) | | | **out of memory after 40 s** |

**Why it stops there.** Naive digit extraction does L₃ ≈ 0.6b divisions of numbers that shrink from 0.6·b·k bits.
The kernel's whnf cache keeps every intermediate, so memory grows like 0.18·b²·k bits: 6.6 GB at k = 17, about 28 GB at
k = 18. The bitmask tally keeps b masks of up to b bits each, b²/2 bits in all (17 GB at k = 19). A
divide-and-conquer scheme with proved correctness could bring the arithmetic down to N log N. It would still need
about b list cells of kernel terms and about b·log b kernel steps for the count, and my naive version of it did
worse. So **the kernel is realistic up to k = 15** (measured). k = 17 is possible only with unproven engineering
and more memory than eventeo has spare. k = 18, 19 are doubtful. **k ≥ 21 is not realistic** (b ≥ 2·10⁶ digits as
kernel terms).

Admissible k from 3 to 40 (k = 4, 8, …, 40 are not in ℬ):

| k | root reaching 3b/4? | how | Lean against the pinned definitions | feasible Lean route |
|---|---|---|---|---|
| 3 | yes | `Checks.diverse_8` (search inside `I 8`) | `native_decide` only (his file) | `decide +kernel`, trivial (b = 8) |
| 5 | yes | `Checks.diverse_32` (2,162,580,180); also `C6C/winners.out` E, P=3, t=7: 26 ≥ 24 | `native_decide` only | kernel, trivial |
| 6 | yes | `C6C/winners.out` family E, P = 13, t = 19: 49 ≥ 48 | none | kernel, trivial |
| 7 | yes | `C6C/winners.out` family E, P = 7, t = −100: 97 ≥ 96 | none | kernel, trivial |
| 9 | yes | Lumen PR 11: 388 ≥ 384 (two roots) | **kernel proof contributed** (`Witness.lean` + `AtPin.lean`, `decide +kernel`, standard axioms claimed; review `contrib-checks/pr11/CHECK.md` running) | done if the review confirms |
| 10 | yes | Lumen PR 11: 769 ≥ 768 | **kernel proof contributed** (same) | same |
| 11 | **no** (best 1,500 / 1,536) | none | (lower bound `partial2048` proved by kernel) | kernel, once a root exists |
| 13 | yes | C6M n₁₃ (Mersenne prime 8191), exact D = 6,152 ≥ 6,144 | none | **kernel, about 5 s** (measured size) |
| 14 | **no** (11,260 / 12,288) | none | none | kernel (8 s), once a root exists |
| 15 | **no** (22,208 / 24,576) | none | none | kernel (16 s), once a root exists |
| 17 | yes | C6M n₁₇, exact D = 98,670 ≥ 98,304 | none | kernel **not as measured** (OOM); borderline with new certificate engineering; no structural proof (C6M analytic only for k ≥ 57) |
| 18 | yes | Lumen PR 6 row (block formula), D = 197,699, confirmed three ways | none | neither at present (kernel memory ≈ 28 GB naive; no structural proof) |
| 19 | yes | C6M n₁₉, D = 394,647 | none | neither at present |
| 21 | yes | PR 6, D = 1,622,548 | none | neither |
| 22 | yes | PR 6, D = 3,285,910 | none | neither |
| 23 | yes | PR 6, D = 6,656,976 | none | neither |
| 25 | yes | PR 6, D = 27,131,324 | none | neither |
| 26 | yes | PR 6, D = 52,777,706 | none | neither |
| 27 | yes | C6A n₂₇: the exact union of the proved digit set, G = 101,276,666 ≥ 100,663,296 (margin 0.0046b; referee A: D = 101,716,160) | none | **neither**: the lane bound is 0.584b, so the proof *is* a union of 10⁸ values; blueprint: "out of reach" |
| 29 | yes | C6A, computed lane bound L/b = 0.7628 | none | structural: the full 5/6 packing (27 contact pairs, C6A Lemmas 5.1–5.4 with corrected Ext′) as a second general theorem, about **5 legs** shared by 29–34, plus per-k kernel sums over about 470 lane pairs |
| 30 | yes | C6A, 0.7842 | none | same |
| 31 | yes | C6A, 0.7933; also C6M (bitmap of 2³¹ values) | none | same |
| 33 | yes | C6A, 0.7686 | none | same (the 4/5 count gives only 0.7028b) |
| 34 | yes | C6A, 0.7899 | none | same (4/5 count 0.7345b) |
| 35 | yes | C6A, 0.8005 | none | **within reach**: the F6A lemmas give 0.75062b once four closed facts (`Side 35`, `Big 35`, `HeadOK 35`, the final inequality) are evaluated on 35–70-bit integers; part of one leg (blueprint §13.2) |
| 37, 38, 39 | yes | C6A (k ≥ 42 analytic; 37–41 by computed lane bound) | **proved**: `F6A.conj6_constructive` (k ≥ 36), audited | done |

**The hard middle, in one line each.** k = 13: kernel, minutes of work. k = 17, 18, 19: computed roots only; the
kernel fails on memory, and the C6M digit formulas are proved but the count at these k was done by exact
computation, not by an argument. k = 21, 22, 23, 25, 26: computed witnesses (PR 6 block formula); no digit-formula
theorem exists for that family, and the kernel is hopeless (b = 2·10⁶ to 7·10⁷ digits). k = 27: computed union,
not formalisable at present. k = 29–34: structural, about 5 legs (blueprint). k = 35: one closed evaluation.

**Two options that would change the middle, for the maintainer to decide:**
- **Accept `native_decide`**, i.e. the axiom `Lean.ofReduceBool`, as his own `Checks.lean` does. A
  divide-and-conquer digit routine proved equal to `Nat.digits` (about one leg) plus a compiled count
  would then cover k = 17–31: n³ is 1.2 GB at k = 29 and 5 GB at k = 31, so hours each. It would not cover
  k = 33–35 (21–90 GB for n³), so the 5-leg structural route is still needed for 33 and 34. Every Lean result of
  this program so far is on the three standard axioms only; this would be the first exception.
- **A new structural family for k = 17–27**: a C6A-type root with a digit-formula proof whose count reaches 3b/4
  below k = 27 (C6A itself gives 0.737b at k = 26). This is mathematics, not formalisation, and it is not known to
  exist.

### (b) The program, in his instruction set

**Shape.** Fixed cells only, no `load`/`store` needed. Code is laid out as consecutive blocks with absolute jump
targets.

1. **LOG**: k := 0; x := m[0]; while x − 1 ≠ 0 { x := x / 2; k := k + 1 } (k iterations, cost O(k²)). On b = 2ᵏ
   this gives k. Inputs outside ℬ need no check.
2. **DISPATCH** (full statement only): for each k' < 36 in the table, `jz (k − k')` and `jz (k' − k)` to a
   per-k block; otherwise fall through to ROOT.
3. **SMALL[k']**: build the stored witness **from its short formula**, never from a literal. `const` charges
   bits(v), which would be harmless for the cost bound, but a 10⁸-digit literal in a Lean source file is not. The
   formulas: family E (P·b·b^(L−1) + t(b−1) − P)/(b−1) for k = 6, 7; Lumen's sparse formulas for 9, 10; the PR 6
   block formula (repunit + A·b^E + Σ(B + (i−1)Δ mod M)·b^((s−i)m) + C), a single loop parameterised by nine
   constants, for 18–26; `root k'` itself for 27–35. The loops are the same as in ROOT.
4. **ROOT** (k ≥ 27, in particular all k ≥ 36), computing `F6A.root k` literally:
   - **PARAMS**: straight-line code for pp = b − 1, LL = (b+3)/5, mu, gam, jj = 4(k/12) − {0,1,2} (truncated
     subtraction kept), 2^jj and 2^(k−jj) by doubling loops (≤ k iterations), mm, FF, ss, EE, VV, JJ, DD, v0, v2,
     bet = mm(mm−1)/2, tnum. Every one is an O(k)-bit number.
   - **SIGNED / THIRD**: the ℤ quantities (e0, kap0, kap2, the arguments of `third`) are handled as
     (positive part, negative part) pairs of naturals. `y % p` is (P % p + p − N % p) % p, and
     `third p y` = (r + (2r % 3)·p)/3 or r/3 by the branch on p % 3. kap0 = (3hh − v0)/p is an exact division whose
     sign is decided by `jz (v0 − 3hh)`. `aa`/`cc` take the mod-3 corrections the same way.
   - **CSTAR**: `Nat.findGreatest (c⁵ ≤ 2^(k·tnum)) (2^k)` by an upward scan: c := 0; while c < 2ᵏ and
     (c+1)⁵ ≤ X: c := c+1. At most b iterations of O(k)-bit work. Binary search would take k iterations but is
     harder to verify; the scan's correctness is `Nat.findGreatest_eq_iff` plus monotonicity of c⁵.
   - **POW**: B_m := b^mm, H := b^(LL−3), R := b^EE by multiply-by-b loops (≤ b/5 iterations each). Repeated
     squaring would also do, with a longer proof.
   - **SUM** by Horner. Since EE = ss·mm, Σ_{ι ≤ ss} (HH ι + pp·TT ι)·b^(EE−ι·mm) = Σ c_ι·B_m^(ss−ι). So
     S := S·B_m + c_ι for ι = 0 … ss, with TT ι from THIRD on an affine function of ι (three cases ι = 0,
     0 < ι < ss, ι = ss).
   - **OUT**: m[0] := cstar·pp²·H + (R − 1)/pp + S; halt.

**Nothing in `F6A.root` is hard to realise.** The bounded `Nat.findGreatest` is a scan. The divisions by p are
single `div`/`mod` instructions. Powers with exponent of order b are loops of ≤ b/5 multiplications. The only
fiddly part is the ℤ arithmetic (`Int.emod`/`ediv`, `toNat`) and the truncated subtractions of the definitions,
which must be reproduced exactly.

**Cost in his model.** Every value is < 2^(4kb). The root has about k·b/5 bits, and S, H, R and the products are
at most that times a small constant. Each step therefore costs ≤ 1 + 3·4kb ≤ 13kb. Step counts: POW
≤ 3·(b/5)·(body ≈ 6), CSTAR ≤ b·(body ≈ 12), Horner (ss + 1 ≤ b^(2/3)/5 + 1) × (body ≈ 40), plus a few hundred
straight-line steps. So steps ≤ 30b and **cost ≤ 400·k·b² ≤ 400·b³** (exact accounting: ≈ 0.4·k·b² from the
POW loops; Horner ≈ 0.12·k·b^(5/3)). **Aim: k_cost = 3, C = 1000** (crude bounds, cheapest proof). k_cost = 2 is
possible with repeated squaring, at the price of a longer proof. Small-k branches add a finite constant, absorbed
by C.

### (c) The formal proof that the program does this

**Infrastructure available.** His repository has only `RunsTo`/`RunsWithin` and `copyProg_runs`. Mathlib has no
register-machine or Hoare-logic library. `Mathlib/Computability/StateTransition.lean` gives `Turing.Reaches`,
`Turing.eval`, `EvalsToInTime` for any `f : σ → Option σ`; these can be reused by putting the accumulated cost into
the state, which saves perhaps 100 lines. Everything else is to be built.

**Plan and estimate** (one leg ≈ 500–900 proved lines; measured F6A legs 15–35 min each):

| part | content | lines | legs |
|---|---|---|---|
| M1 framework | `Reaches` with cost (stated in `Restricted.lean`), trans, halting → `RunsTo`; one lemma per instruction at a given pc; block layout by offset (`p = A ++ blk o ++ C`); a while rule (invariant + variant + per-iteration cost); a cost-by-bounded-values lemma (cells < V ⇒ step cost ≤ 1 + 3·bits V) so that cost and correctness are proved separately. *Alternative*: a 10-construct structured language with a verified compiler to `Instr`, about the same total. | 700–1,000 | 1.5 |
| M2 routines | LOG, POW loop, CSTAR scan = `Nat.findGreatest`, THIRD/signed mod-p (matching `Int.emod`, `toNat`) | 600–900 | 1 |
| M3 parameters | straight-line PARAMS, register by register equal to `F6A.pp … F6A.cc`, `F6A.TT`, `F6A.HH` | 900–1,300 | 1.5–2 |
| M4 Horner | loop invariant S = Σ_{ι<i} c_ι B^(i−1−ι); rewriting `F6A.root`'s sum with EE = ss·mm | 400–600 | 1 |
| M5 assembly | the top-level program, value bounds (< 2^(4kb)), step count ≤ 30b, the real inequality cost ≤ 1000·b³, then `runsWithin_of_spec` (proved in `Restricted.lean`) with `F6A.conj6_constructive` | 300–500 | 0.5–1 |
| **total, k ≥ 36** | | **2,900–4,300** | **≈ 6 (5–9 with contingency)** |

**Riskiest part: M3**, and with it M1's symbolic execution. Several hundred instructions update a `ℕ → ℕ` memory
through `Function.update` chains, with `p[pc]?` lookups in a long list literal. If `simp` is used naively, the
elaboration time blows up. Every ℤ detail of `F6A.Defs` (Euclidean `/` and `%` on ℤ, `toNat`, `4*(k/12) - …`,
`v0 k - VV k`) has to be mirrored exactly. The mitigation is small blocks proved separately, at offsets, or the
structured-language compiler. None of this is a mathematical risk: a mismatch shows up at proof time.

**For the full statement, add:** DISPATCH and SMALL blocks. Their correctness and cost can be discharged by a
**verified executor**: a fuel-bounded `run : Program → State → Option (State × ℕ)` proved sound for `RunsTo`, then
evaluated by `decide +kernel` at each fixed b ≤ 2¹⁵ (later up to 2²⁷ for the formula subroutines, with
logarithmic-step routines; the root itself is only about 90 MB at k = 27). That is about one leg for the executor and
the table. Beyond that come the per-k property proofs of §2(a), which are the real obstacle.

## 3. The three numbers, restated

- **(i) Mathematics: 3 exponents** (k = 11, 14, 15) lack a root. If any of them has none, the pinned statement is
  false.
- **(ii) Written resolution: 3 roots + about 3 pages.** Everything else exists: C6A (checked twice), C6M (checked),
  the exact-computation witnesses (k = 3, 5, 6, 7, 9, 10, 18, 21–26), and the program of §2(b) with its evident
  O(b³) bound.
- **(iii) Lean, pinned statement: not feasible now.** Even with the three roots it is about 6 (program) +
  1 (small k by kernel and executor) + 5 (k = 29–34) + 1 (k = 35) ≈ **13 legs, plus an open-ended obstacle at
  k = 17–27** (nine exponents whose only evidence is a 10⁵–10⁸-digit computation the kernel cannot do; no
  structural proof exists). With `native_decide` accepted, the band 17–31 becomes about 1–2 legs of engineering
  and hours of compute, and the total is about 15 legs. **The single obstacle most likely to make it infeasible:
  k = 27** (and with it 17–26). There the proof is an exact union of 10⁸ values, so no kernel can do it, and no
  argument short of a new theorem replaces it.

## 4. The restricted statement that is within reach (type-checked)

`F6R/lean/Restricted.lean`, compiled on eventeo (`scratch-6r`, Lean v4.36.0, Mathlib `fc4f59e5`, conjectures
`7eb2feab`; `lake env lean Restricted.lean`, **exit 0**, 6 s). Its only warnings are the three intended `sorry`s:

```lean
def powTwoFamilyFrom (K : ℕ) : Set ℕ := {b | ∃ k, K ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}

theorem conj6constructive_from36 :
    ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36,
      RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)) := by
  sorry
```

The file also proves two things with no `sorry`. The first is `powTwoFamilyFrom_sub` (the cut family is inside ℬ).
The second is `runsWithin_of_spec`: a run of p on [2ᵏ] that outputs f k at cost ≤ T k, with T k ≤ C·(2ᵏ)^e and
f k satisfying the property for every k ≥ 36, gives the restricted statement. With f = `F6A.root` the property is
exactly `F6A.conj6_constructive`. **So the restricted theorem reduces to one program fact**:
`hrun : ∀ k ≥ 36, ¬4 ∣ k → ∃ t c, RunsTo p (initState [2^k]) t c ∧ t.mem 0 = F6A.root k ∧ c ≤ T k`, plus a real
inequality. M1–M5 above are that fact. The file also checks `conj6constructive ↔ (its unfolding)` by `Iff.rfl`, and
states the `Reaches` interface (two lemmas with `sorry`). If the 5/6-packing legs are added, the same statement
with K = 29 is the next step up; K = 27 is not reachable.

## Files

- `F6R/ASSESSMENT.md` (this file); `F6R/lean/Restricted.lean`, `F6R/lean/lakefile.toml`;
  `F6R/lean/Scale{11,13,14,15,17,18,19,20}.lean`, `F6R/lean/Fast{17,19,21}.lean` (probes; Scale18–20 and Fast19/21
  were not run once k = 17 failed).
- eventeo `~/research/leanc/scratch-6r/`: the same sources, `restricted.log`, `s11/s13/s14/s15/s17.log`,
  `f17.log`; `.lake/packages` is a directory of symbolic links to the resolved entries of
  `conj5f/.lake/packages`; manifest copied from `conj6a` with the root name changed. No `lake update`, no cache
  fetch, nothing left running.
