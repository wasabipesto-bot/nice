# F12S `conj12s`: independent audit of the package

**This package does not prove conjecture 12.** It proves the ASSEMBLY only: `conj12_of_inputs : Inputs → Niceness.conj12`,
where `Inputs` is 19 hypotheses, each the statement of one recorded result. None of those results is proved in Lean
here. Conjecture 12 follows in Lean only to the extent that all 19 records are true.

Written 2026-12-20, 02:59–03:07 UTC (times from `date -u`), by the independent auditor, working alone. I did not write
any of this package. I edited no file in `F12S/conj12s/F12S/` or any other source file. My evidence is in
`F12S/conj12s-audit/`, and my rebuild is `eventeo:~/research/f12s-audit/`.

## 0. Verdict

**CLEAN WITH REMARKS.** The package proves exactly `F12S.Inputs → Niceness.conj12`, with the axioms `propext`,
`Classical.choice` and `Quot.sound` and nothing else. `Niceness.conj12` is Dan's declaration, compiled by me from files
that are sha256-identical to `2026-11-external/dan-1130/conjectures/lean/`.

- `Defs.lean` and `Inputs.lean` differ from the audited sketch only in doc comments. The one other difference is the
  added `def Endpoints`, which is proved and is not a field.
- All 19 fields are used. Each field's hypotheses are met, by genuine case conditions, at the point where it is used.
- No defect. The remarks are in §7. None of them affects soundness or the meaning of the statement.

Printed type (my `Audit.lean`, `#check @F12S.conj12_of_inputs`):

```
F12S.conj12_of_inputs : F12S.Inputs → Niceness.conj12
```

```
def Niceness.conj12 : Prop :=
∀ (b n u v a c : ℕ),
  2 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    b.digits n = List.replicate v c ++ List.replicate u a → Niceness.Nice b n → b = 10 ∧ n = 69
def Niceness.Nice : ℕ → ℕ → Prop := fun b n => Niceness.Pandigital b (Niceness.word b 2 3 n)
def Niceness.Pandigital : ℕ → List ℕ → Prop := fun b w => w.Perm (List.range b)
def Niceness.word : ℕ → ℕ → ℕ → ℕ → List ℕ := fun b e₁ e₂ n => b.digits (n ^ e₁) ++ b.digits (n ^ e₂)
```

(Line breaks of `#print` joined.) The full `#print F12S.Inputs` is in `F12S/conj12s-audit/audit.out`.

## 1. Rebuild and axioms

**Directory.** I made a new directory, `eventeo:~/research/f12s-audit/`, in the same way as `~/research/f12s-design/`:
- `.lake/packages` holds the same links to the resolved packages.
- `lean-toolchain` is v4.36.0.
- There was no `lake update`, no `cache get` and no Mathlib build.

**Sources.**
- The package came by rsync from the ivory source of record into `src/`. The sha256 of all nine files on eventeo
  equals the ivory copy (`ivory-source.sha256`, `eventeo-checkout.sha256`).
- **Dan's files: I did not use the prebuilt niceness oleans.** I removed the niceness package from `LEAN_PATH`. I
  rsynced `2026-11-external/dan-1130/conjectures/lean/` into `dan/` and compiled `Basic`, `Machine` and `Statements`
  myself into `build/`.

**Build.** One file at a time:
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o build/<F>.olean <F>.lean`
(`audit-build.sh`, log `build.log`). Every file exits 0, 03:01:00–03:03:15 UTC:

| file | exit |
|---|---|
| Dan's `Basic`, `Machine`, `Statements` | 0 |
| `Defs`, `Inputs`, `Units`, `NonUnits`, `Assembly`, `Endpoints` | 0 |
| `Probe` (all 13 `#guard` pass) | 0 |
| `Main`, `Check` | 0 |

The only warnings are two deprecations (`if_pos` and `if_neg`) in `Probe.lean` lines 37 and 39. They are harmless.

**My own check file.** `audit/Audit.lean` (copy in the evidence directory; output in `audit.out`):

| theorem | axioms |
|---|---|
| `conj12_of_inputs` | `[propext, Classical.choice, Quot.sound]` |
| `conj12_of_inputs_E` | `[propext, Classical.choice, Quot.sound]` |
| `endpoints` | `[propext, Classical.choice, Quot.sound]` |

The probe twins `jGe_iff`, `kGe_iff`, `k3List_iff` and `long_iff` have the same three axioms (`axprobe.out`).

**Keyword scan** of all nine files (`scan.out`). There are no hits for `sorry`, `admit`, `axiom`, `native_decide`,
`opaque`, `implemented_by`, `unsafe`, `extern`, `elab`, `macro`, `syntax`, `run_cmd`, `initialize`, `partial`,
`instance`, `notation`, `set_option`, `local` or `attribute`.

The hits there are, with my judgement:
- **`decide`.**
  - `Units.lean` lines 45–46 (`eleven_conv`, `resid_conv`): kernel `decide` on two literal lists of 11 and 3 triples.
    This is sound.
  - `Probe.lean` lines 56, 205 and 336: `decide` used as a Bool coercion inside computable definitions. These are
    not proofs.
- **`private`.** Four helper theorems in `Endpoints.lean`. Their only effect is name mangling.
- **"partial".** The word appears once, in a doc comment of `Inputs.lean` ("partial re-runs").
- **`#eval` and `#guard`, `Probe.lean` only.**
  - The 6 `#eval` only print values: pure expressions, no IO and no environment change.
  - The 13 `#guard` evaluate Boolean tests with the compiler or interpreter, not the kernel. A failure would be an
    elaboration error, and the build passes.
  - `Probe` is **not imported by `Main`**, and no `Probe` declaration is reachable from `conj12_of_inputs` (§4).
    So none of this is in the trust base of the main theorem.
- **The files of the main chain** (`Defs`, `Inputs`, `Units`, `NonUnits`, `Assembly`, `Endpoints`, `Main`) contain
  no command other than declarations.
- **`lakefile.toml`** sets `autoImplicit = false`, but my build does not use lake.

## 2. Dan's statement

**Sha256-identical.** `NicenessConjectures/{Basic,Machine,Statements,Lemmas,Checks}.lean` and `NicenessConjectures.lean`
are identical in three places:
- the dan-1130 reference on ivory;
- the package `~/research/leanc/conj10/.lake/packages/niceness-conjectures` on eventeo (git HEAD
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`), which `F12C`'s audit pinned;
- my `dan/` copy.

`Statements.lean` is `4cea6a1a…` and `Basic.lean` is `eca15a04…`, as in `F12C/conj12c/AUDIT.md`.

**I compiled `Statements` myself** from the dan-1130 copy, so the `.olean` behind the theorem is from those bytes.

**Where the names live.** `Audit.lean` reads them from the environment:
- `Niceness.conj12` is declared in module `NicenessConjectures.Statements`;
- `Nice`, `Pandigital`, `word` and `dig` are declared in `NicenessConjectures.Basic`.

**Nothing shadows them.** No `F12S` file opens `namespace Niceness`, and none declares a name under `F12S.Niceness`.

**The type is literal.** A meta check in `Audit.lean` confirms that the type of `F12S.conj12_of_inputs` is
syntactically the arrow `F12S.Inputs → Niceness.conj12`, with the root `Niceness.conj12` constant (`true` in
`audit.out`).

## 3. `Defs.lean` and `Inputs.lean` against the sketch, and the five key fields

### 3.1 Textual comparison

`strip_compare.py` (output in `strip_compare.out`) strips comments and whitespace from `sketch/Design.lean` §§1–6 and
from `Defs.lean` + `Inputs.lean`, then diffs them. The only code differences are:
- the added `def Endpoints : Prop := ∀ m, 16000000 < m → ¬ Long (m + 1) 0 ∧ ¬ Long (m + 1) m` (DESIGN §4's
  definition);
- file boundaries (`end`, `import`, `namespace`, `open`).

Every definition and every field is otherwise token-identical. `Units.lean` holds the sketch's §7 joint lemmas,
identical, plus `unit_not_long`.

The doc comment of `c12_59` now cites `pr76/CHECK-C.md`. That is the citation fix the statements audit asked for, and
it is a doc comment only.

### 3.2 My own re-check of five fields

I checked these against `EXPERIMENTS.md`, the referees' statements and the sources, numeral by numeral.

**`c12_59`.**
- EXPERIMENTS C12.59 reads: "for 16,000,000 < m = b − 1 < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with
  an end ≥ ⌈m/10⌉ lies in one of the eleven classes … THEN there is no nice two-run number in that base".
- The field matches: `16000000 < m`, `m < 9 * 10 ^ 12` (both strict), and `Adm m = ¬5∣m ∧ m%4≠2`. The conclusion is
  `NoTwoRun (m+1)`.
- **Quantifier over digits.** It is `∀ x, x ≤ m → Long (m+1) x → InClasses m x`, which includes x = 0 and x = m.
  The record's reduction leaves those two to [C12]. The premise is therefore stronger and the field **weaker**, which
  is harmless. The assembly pays for it with the proved `endpoints`.
- **The class list.** `InClasses` requires `Q·x³ = g·m·A + τ`, g = gcd(m, x²), gcd(Q, A) = 1, Q ≥ 1 and
  (g, Q, |τ|) ∈ `ElevenT`. `ElevenT` = (3,1,9), (4,1,8), (4,1,16), (4,2,16), (7,1,49), (8,1,64), (9,1,27),
  (9,1,54), (9,2,27), (9,2,54), (9,3,27). This is exactly C12.63 (i)'s list, including its "gcd(A, Q) = 1".
- **Exception shapes.** C12.59 has none in its statement: it closes them inside. The field correctly has none.

**`c12_70`.**
- EXPERIMENTS C12.70 and `pr104/CHECK-A.md` (L) read: m > 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m,
  g = gcd(m, x²), Q·X = g·m·A + τ (no coprimality), and (g; Q; |τ|) ∈ {(3;1;18), (4;1;24), (9;4;27)}.
- **Exception rows.** The record excepts m = 3P for the first triple, m ∈ {4P, 8P, 2^i} for the second and m = 9P for
  the third. `Exc70` is exactly that, row by row: g = 3 with `IsGP 3`; g = 4 with `IsGP 4 ∨ IsGP 8 ∨ IsPow2`; g = 9
  with `IsGP 9`.
- The bound is strict (`16000000 < m`), and there is no upper bound, as recorded. `ResidT` = the three triples.
- The conclusion `¬Long` is "both ends < ⌈m/10⌉", the record's "hence" clause, so the field is the **weaker** ends
  form.
- One further narrowing, not in the earlier audit's table: the field takes `Q : ℕ`, where the record has "integers
  Q". The field covers fewer cases, so it is **weaker**. This is harmless, because the assembly calls it with
  Q ≥ 1 from `c12_67`.

**`c12_44`, `c12_1`, `c12_9`.**
- **`c12_44`.** EXPERIMENTS C12.44: "every base 1,000,001 … 16,000,000 with b mod 5 ≠ 1". The field has
  `1000001 ≤ b ≤ 16000000, b % 5 ≠ 1 → NoTwoRun b`: exact.
- **`c12_9`.** C12.9: "every base b ∈ [100,001, 1,000,001) with b mod 5 ≠ 1". The field has
  `100001 ≤ b ≤ 1000000, b % 5 ≠ 1`: exact.
- **`c12_1`.**
  - C12.1's wording is "every base b ≤ 100,000". I checked myself that the run skips b ≡ 1 (mod 5)
    (`DAN12/C12/halfblock.c` line 191: `if (b % 5 == 1) return;`).
  - I also checked that it starts at b = 2: the first chunk is `c_0000002_0001002.out`, and `analyze.out` says
    "bases summarised 80000; max base 100000; missing []".
  - The field `2 ≤ b ≤ 100000, b % 5 ≠ 1, TwoRunNice b n → b = 10 ∧ n = 69` therefore states what was run. The
    conclusion is the record's (10, 6, 9, 1, 1), since `Nat.digits 10 69 = [9, 6]`.
- **The ranges abut.** They join at 100,000 | 100,001 and 1,000,000 | 1,000,001. The bases b ≡ 1 (mod 5) and
  b = 16,000,001 (m = 16·10⁶) go to `propV`.
- **Brute force.** My own brute force with Dan's definition literally, over every n of every base 2 ≤ b ≤ 19
  (`small_bases.out`), finds exactly one nice two-run number: 69 in base 10. That agrees with `c12_1` there.

**`c12_63`.** EXPERIMENTS C12.63, Consequence: "no nice two-run number in any base with b − 1 ≥ 10⁹". The field has
`10 ^ 9 ≤ m → NoTwoRun (m+1)`, not strict: exact.

**`propV`.**
- XII14 §5: "If 5 | m, or m ≡ 2 (mod 4), base b = m + 1 has no nice number at all". The field has
  `2 ≤ b → (5 ∣ b−1 ∨ (b−1) % 4 = 2) → ¬ Nice b n` for every n: exact, with b ≥ 2 added.
- The proof's premise, "digits of n² and n³ together are 0 … m once each", is Dan's `Pandigital`. The case n = 0
  gives the empty word, which is not nice.
- My brute force finds no nice number in the excluded bases 3, 6, 7, 11, 15, 16, 19 (`small_bases.out`), which agrees.

### 3.3 The other fields

I accept the table of `F12S/AUDIT-STATEMENTS.md` for the remaining 13 fields: `c12_15E`, `c12_16`, `c12_32`, `c12_34`,
`c12_13`, `c12_37`, `c12_64`, `c12_65a`, `c12_65b`, `c12_67`, `c12_68` and `c12_69`, and the remaining bound checks of
the rest. Why:
- The fields it audited are token-identical to what I built (§3.1).
- Its method was the right one: entry, referee statement and source head per field, with scripted re-derivation of
  the table counts and the lists.
- Everything I re-did myself agreed with it: the five fields above, the eleven and the three, the endpoint
  convention, and the b mod 5 runs.
- What I spot-checked beyond it:
  - `c12_67` → `c12_68` → `c12_69` interlock exactly as typed (Lean checks this);
  - the gcd order (`Int.gcd A Q` in `c12_67`, `Int.gcd Q A` in `c12_68`) is bridged by `Int.gcd_comm`;
  - `ElevenU`/`ResidU` × g = `ElevenT`/`ResidT` is proved by `decide`.

I did not re-read the sources of those 13 fields myself.

## 4. Every field used; no field vacuous

**Mechanically.**
- `Audit.lean` walks every constant reachable from the value and type of `F12S.conj12_of_inputs` within the `F12S`
  namespace: 125 constants, none of them from `Probe`.
- It reports **all 19 projections `F12S.Inputs.<field>` as used** (`audit.out`).
- As a second check, I removed the field `c12_70` in a scratch copy (`~/research/f12s-audit/scratch/`, never in the
  source of record). `Inputs` and `Units` still compile, and `NonUnits` fails with "Invalid field `c12_70`"
  (`removal_c12_70.out`).

**By reading.** Each field sits in exactly one branch. Its hypotheses are produced there by real case conditions,
none of which is contradictory:

| field | branch | its hypotheses come from |
|---|---|---|
| `propV` | `b % 5 = 1`, and `¬Adm m` | the branch condition |
| `c12_1`, `c12_9`, `c12_44` | b ≤ 10⁵; 10⁵ < b ≤ 10⁶; 10⁶ < b ≤ 16·10⁶; each with b % 5 ≠ 1 | the branch conditions |
| `c12_63` | m ≥ 10⁹ | the branch condition |
| `c12_16` + `c12_15E` | m = 3P | P ≥ 3.7·10⁶ by `omega` from 3P > 16·10⁶; (H) by `hypH_of_E` |
| `c12_32`, `c12_34`, `c12_13`, `c12_37` | 4P, 8P, 9P, 2^i | `ranges`, `pow_range` (i ≥ 24) |
| `c12_59` | admissible, non-family, 16·10⁶ < m < 10⁹ | m < 9·10¹²; its digit premise from endpoints, units and non-units |
| `c12_64`, `c12_65a`, `c12_65b` | unit digits 1 ≤ x < m | the case split; signs of N are handled (`hab`) |
| `c12_67` → `c12_68` → `c12_69` → `c12_70` | non-units | g > 1 from `g_gt_one`; τ = g·u; 1 ≤ \|u\| ≤ 300 by `nlinarith`; `¬Exc70` from `¬Family` (`family_of_exc70`) |

**The non-unit chain in detail.** Its inputs are exactly the outputs of the previous step:
- `Rel`, the gcd of A and Q, and 1 ≤ Q ≤ 64;
- u ≠ 0;
- the table membership.

**Inhabited cases.** Every case of the tree is inhabited by real bases and digits. For example,
m = 16,160,691 = 3·2309·2333 with x = 5,467,911 is admissible, non-family and a non-unit (CHECK-C §1). The Lean
conditions do not contradict one another anywhere. In particular, `Adm` with 16·10⁶ < m does not contradict ¬`Family`.

**No field is unused.**

## 5. The case tree as mathematics

**It follows the written chain.** It matches `three-residuals/NOTES.md` §5 steps 1–5 and the third reading
`pr104/CHECK-C.md` §§1–2:

| leaf | written chain | Lean |
|---|---|---|
| leaf 0 | Proposition V | `propV` |
| leaf 1 | the union of the exception columns, the five families, whole-base results | `family_bases` |
| leaf 2 | C12.59 at every other base | units by C12.64 + C12.65 (c); non-units by C12.67 → 68 → 69, with the eleven giving C12.59's classes and the three closed by (L) off its rows; the endpoints |

Below the gap it uses the runs and Proposition V(i), and above it C12.63.

**Joints that the readers checked by hand and Lean now checks:**
1. `Niceness.conj12`'s antecedent is `TwoRunNice` with b = m + 1 (the bridge in `conj12_of_inputs_E`).
2. The partition of b ≤ 16·10⁶:
   - b ≡ 1 (mod 5) goes to Proposition V(i);
   - the three runs abut at 10⁵ | 10⁵ + 1 and 10⁶ | 10⁶ + 1 (this is CHECK-C's slip 2, now explicit).
3. m = 16·10⁶ goes to Proposition V (¬Adm), and from there 16·10⁶ < m.
4. The split at m = 10⁹: C12.63 above; C12.69's m < 10⁹ and C12.59's m < 9·10¹² below.
5. The forced family ranges: 3P → P ≥ 3.7·10⁶, 4P → P ≥ 4·10⁶, 8P → P ≥ 2·10⁶, 9P → P ≥ 10⁶, and
   2^i > 16·10⁶ → i ≥ 24.
6. C12.15 Theorem E gives (H) of C12.16: ⌈13m/100⌉ − 1 ≤ L − ⌈7m/100⌉ (`hypH_of_E`). The readers had this; the
   sketch proved it.
7. C12.65 (c), units: C12.64's two branches (t₀ ≤ 20 and t₀ ≥ 21), each Z ∈ {±1, ±2} and ±N, feed into 65 (a)
   or (b).
8. A non-unit has g > 1.
9. The u ↔ τ conversion: τ = g·u, |τ| = g·|u|, g ≤ |τ| ≤ 300g ⇒ 1 ≤ |u| ≤ 300, u ≠ 0, and the gcd symmetry.
10. The C12.67 → 68 → 69 interface, hypothesis for hypothesis.
11. (g, Q, t) ↦ (g; Q; g·t) on the eleven and on the three (`decide`).
12. The exception rows of (L) lie inside the families, so a non-family base meets no row. This is the "union of the
    exception columns" step of NOTES §5.2.
13. (L) applies to the coprime relation that C12.69 delivers.
14. x = 0 and x = m are never long. This is **proved** for the concrete J and K: J(0) ≤ 1, J(m) ≤ 2, and K ≥ 8 is
    impossible at either endpoint. The readers cited XII5 §0 instead.

**Not checked by Lean.** Everything inside the fields:
- the truth of all 19 records;
- C12.59's internal exception shapes (3·2^i, 7·2^i, 3^e, 9·2^i, 4·3^j, 2^i3^j);
- the window-to-ends dictionary of (L);
- the certificates and the runs.

**No trick.** No hypothesis is contradictory (§4). `Long` is not trivial:
- Its K ≥ 7 convention never fires at a bar of at least 1,600,001.
- The L − 1 cap leaves room, since ⌈m/10⌉ < ⌈(m+1)/5⌉ − 1 for large m.
- The probes show real, varying values of J and K.

No definition is unfolded to something degenerate. The theorem's force rests exactly on the 19 fields.

## 6. The probes

I ran them in my rebuild: `Probe.lean` exits 0 with every `#guard` true (`build.log`).

**What is proved, in the kernel, with the standard axioms:**
- `jGe_iff (2 ≤ b) : JGe b x E ↔ E ≤ jEnd b x` and `kGe_iff : KGe b x E ↔ E ≤ kEnd b x`, for every x.
- So the computable twins are exactly the package's J and K, and `long_iff` restates `Long` through them.

**What is tested by evaluation** (compiler, not kernel):
- **Referee C's data.** All 838 (m, x, J, K) rows of `contrib-checks/pr104/C/ends_small.out` (m = 30 … 342) agree,
  with 0 mismatches. I re-checked independently that the 838 rows embedded in `Probe.lean` are identical, row for
  row, to that file (md5 `03507a6b…`; `data_compare.out`). That file is an independent big-integer reading of [C12].
- **C12.15.** K(1431) = 244 at m = 1857 (J = 19). The kill test fails at M = 619, with exactly (1431, 19, 244), and
  is empty at M = 631.
  - 𝒦₃(3·631) is empty, so M = 631 alone tests nothing. The probe says so itself, and adds that no prime
    620 ≤ M < 1000 has a class digit with an end ≥ U, while those classes are non-empty.
  - For 101 ≤ M ≤ 619 there are 10 violations, the last at (619, 1431, K, 244), as C12.15's check records.
- **Table counts.** `rowTbl`/`InTable` gives 267 quadruples and 175 triples.

**What the probes do not establish.**
- They test finitely many digits, at m ≤ 2,991. The fields live at m > 16·10⁶.
- They show that the definitions agree with the papers' notion where it was computed independently, not that they
  agree at every m. Agreement in general rests on reading the definitions (done by the statements audit and here)
  and on the twin theorems, which hold for all inputs.
- They say nothing about the truth of any field.
- `#guard` evaluates with the compiler, outside the kernel. The probes are not imported by `Main`.

## 7. Findings and remarks (one line each)

- **No defect.**
- R1: `c12_70` takes `Q : ℕ` where the record says integer Q: a weaker field, harmless (Q ≥ 1 at use). It is not in
  the earlier table.
- R2: `c12_59`'s premise covers x = 0 and x = m (weaker field, as the earlier audit says). It is paid for by the proved
  `endpoints`, so no 20th hypothesis was needed.
- R3: The K(m) convention (XII5 "K(m) = 2" against Lean's K ≥ 7) has no effect: `endpoints` is proved for Lean's
  definition, with bar ≥ 8.
- R4: Two deprecation warnings in `Probe.lean` (`if_pos`, `if_neg`), harmless.
- R5: While I audited, two new files appeared in the source directory: `F12S/PropV.lean` (03:01:56 UTC) and
  `CheckV.lean` (03:02:53 UTC). I did not audit them.
  - They are not imported by `Main`, and the nine audited files are unchanged (hashes in `ivory-source.sha256`).
  - If they are meant to discharge `propV`, that needs its own audit.

## 8. Not checked

- The truth of any of the 19 records: proofs, ledgers, certificates and runs.
- Sources of the 13 fields of §3.3 beyond accepting the statements audit.
- The definitions of J and K against the papers at large m, beyond reading them.
- `PropV.lean` and `CheckV.lean`.
- Lean's compiler, which the `#guard` probes trust.

Nothing of mine is running on eventeo or ivory. My eventeo directory `~/research/f12s-audit/` (including `scratch/`)
is left in place. I did not touch `~/research/keep-up.*`.
