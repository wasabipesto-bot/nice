import Fam.Low
import LowStart

/- N13 side leg B2s: statements and axioms of the leg's lemmas (ours). -/
#check @Fam.comp_low
#check @Fam.comp_low_scale
#check @Fam.comp_low_sharp
#check @Fam.comp_low_factor
#check @Fam.comp_low_size
#check @Fam.comp_low_le
#print axioms Fam.comp_low
#print axioms Fam.comp_low_scale
#print axioms Fam.comp_low_sharp
#print axioms Fam.comp_low_factor
#print axioms Fam.comp_low_size
#print axioms Fam.comp_low_le

/- The shape match with the consumers: `good F (lowWord b k n)` and `startCost k F.card`
of the package unfold to the predicate and the cost of `comp_low`. -/
example {b p a : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hp3 : p ≠ 3) (ha : 1 ≤ a)
    (hd : p^a ∣ b) (hb : 0 < b) (F : Finset ℕ) (k : ℕ) :
    p^((a+2)/3) / 4 * Niceness.C3.failures (b^k) (fun n => Niceness.Audit.Low.good F (Niceness.C3.lowWord b k n)) ≤
      2 * (b^k * Niceness.Audit.Low.startCost k F.card) :=
  Fam.comp_low hp hp2 hp3 ha hd hb F k
