import C6K2.Core2
import C6K2.Split
import C6K2.FinSplit
/-! conj6k2 (k = 27 leg): the finer splits that k = 27 needs, and their glue lemmas (core only).
At k = 27 one word is about 470 MB, so the declarations that held the most kernel memory at k = 26 are cut further
into separate kernel equations against literal checkpoints. Each glue lemma below is proved for ALL inputs and
evaluates nothing: it only unfolds a definition (`pre`, `finA`, `sorted2`, `changes2`) and substitutes the checked
equations into it.
* `pre_of_parts`: `pre k l2 n = n*n + ((n*n*n) <<< (k*l2))` from three equations `n*n = q2`, `q2*n = q3`,
  `q2 + (q3 <<< (k*l2)) = d`.
* `finA_of_parts`: `finA` (six conjuncts) from `finA1` (conjuncts 1–2), `finA2` (3–4: the length of n²) and `finA3`
  (5–6: the length of n³), each the corresponding conjuncts of `finA` verbatim.
* `sorted2_of_parts`, `changes2_of_parts`: `sorted2 k w y` and the count `changes2 k w y` from the checkpoints
  `ones k w = o`, `o <<< k = g`, `prev2 k w y = pv` and the remaining expression of their definition with these
  three values put in. -/

namespace C6K2

/-- The word's first part in three equations. -/
theorem pre_of_parts {k l2 n q2 q3 d : Nat} (h2 : n * n = q2) (h3 : q2 * n = q3)
    (hd : q2 + (q3 <<< (k * l2)) = d) : pre k l2 n = d := by
  subst h2; subst h3; exact hd

/-- Conjuncts 1–2 of `finA`, verbatim. -/
def finA1 (k l2 l3 n : Nat) : Bool :=
  l2 + l3 == 2^k &&
  n < 1 <<< (k * ((2^k - 2) / 5 + 1))

/-- Conjuncts 3–4 of `finA`, verbatim (the length of n²). -/
def finA2 (k l2 n : Nat) : Bool :=
  1 <<< (k * (l2 - 1)) ≤ n * n && n * n < 1 <<< (k * l2)

/-- Conjuncts 5–6 of `finA`, verbatim (the length of n³). -/
def finA3 (k l3 n : Nat) : Bool :=
  1 <<< (k * (l3 - 1)) ≤ n * n * n && n * n * n < 1 <<< (k * l3)

/-- Glue: the three separately checked groups of conjuncts give `finA`. -/
theorem finA_of_parts {k l2 l3 n : Nat} (h1 : finA1 k l2 l3 n = true) (h2 : finA2 k l2 n = true)
    (h3 : finA3 k l3 n = true) : finA k l2 l3 n = true := by
  unfold finA1 at h1
  unfold finA2 at h2
  unfold finA3 at h3
  rw [Bool.and_eq_true] at h1 h2 h3
  unfold finA
  rw [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]
  rfl

/-- Glue: `sorted2` from the checkpoints `o`, `g`, `pv` and the rest of its definition. -/
theorem sorted2_of_parts {k w y o g pv : Nat} (ho : ones k w = o) (hg : o <<< k = g) (hp : prev2 k w y = pv)
    (h : ((((y ||| g) - pv) &&& g) == g) = true) : sorted2 k w y = true := by
  subst ho; subst hg; subst hp; exact h

/-- Glue: the count `changes2` from the checkpoints `o`, `g`, `pv` and the rest of its definition. -/
theorem changes2_of_parts {k w y o g pv : Nat} (ho : ones k w = o) (hg : o <<< k = g) (hp : prev2 k w y = pv)
    (h : 3 * 2^k ≤ 4 * (((((((y ^^^ pv) ||| g) - o) &&& g) >>> k) % ((1 <<< w) - 1)))) :
    3 * 2^k ≤ 4 * changes2 k w y := by
  subst ho; subst hg; subst hp; exact h

end C6K2
