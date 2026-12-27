import Pool
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Adapter (ours): the contributed joint retention rule in the package's terms

The contributed modules `Retention`, `Selection`, `Pool` (namespace `Lumen.Retention`) state the
joint retention rule over naturals with the scale written `W * R^210`. The package's upper chain
(`UpperSlope.Retained`, `UpperSlope.Selection`) uses integers m, d and a natural P with
P = W * R^210. These lemmas carry the contributed statements across. Narrow imports only: all of
Mathlib brings a token `<m` that clashes with the package's text `0<m`.
-/
namespace Niceness.Fam
open Finset

/-- The contributed retention test, unfolded. -/
theorem keep_iff {R x : ℕ} :
    Lumen.Retention.keep R x ↔ (¬ R ∣ x ∧ Nat.gcd (R ^ 15) x < R ^ 5) := Iff.rfl

/-- At a power of one prime the old exclusion R ∤ n already gives the new gcd condition. -/
theorem keep_of_prime {p R : ℕ} (hp : p.Prime) (hR : ∃ e, R = p ^ e) {n : ℕ}
    (hn : ¬ R ∣ n) : Nat.gcd (R ^ 15) n < R ^ 5 := by
  obtain ⟨e, rfl⟩ := hR
  have hd : Nat.gcd ((p ^ e) ^ 15) n ∣ p ^ (e * 15) := by
    rw [pow_mul]; exact Nat.gcd_dvd_left _ _
  obtain ⟨k, -, he⟩ := (Nat.dvd_prime_pow hp).mp hd
  have hke : k < e := by
    by_contra h
    apply hn
    exact (pow_dvd_pow p (Nat.le_of_not_lt h)).trans (by rw [← he]; exact Nat.gcd_dvd_right _ _)
  rw [he]
  calc p ^ k < p ^ e := Nat.pow_lt_pow_right hp.one_lt hke
    _ ≤ (p ^ e) ^ 5 := Nat.le_self_pow (by norm_num) _

/-- The same for an integer, through `natAbs`. -/
theorem keep_of_prime_int {p R : ℕ} (hp : p.Prime) (hR : ∃ e, R = p ^ e) {m : ℤ}
    (hm : ¬ (R:ℤ) ∣ m) : Nat.gcd (R ^ 15) m.natAbs < R ^ 5 :=
  keep_of_prime hp hR (fun h => hm (Int.ofNat_dvd_left.mpr h))

/-- `Lumen.Retention.no_small` for integer m, d (the cast adapter of check A of PR 198, §1.2):
the exclusion `Retained.mode` needs, with the two gcd conditions on |m|, |d|. -/
theorem no_small_int {R G q j : ℕ} {m d : ℤ} (hr : 4 ≤ R) (hG : R ^ 15 ∣ G)
    (jp : 0 < j) (ju : j ≤ R ^ 2) (qp : 0 < q) (qu : q ≤ R ^ 2)
    (mf : ¬ (R:ℤ) ∣ m) (df : ¬ (R:ℤ) ∣ d)
    (mg : Nat.gcd (R ^ 15) m.natAbs < R ^ 5) (dg : Nat.gcd (R ^ 15) d.natAbs < R ^ 5) :
    ¬ (G:ℤ) ∣ q * (3 * (j:ℤ) * m * d) := by
  intro h
  have e : ((q:ℤ) * (3 * (j:ℤ) * m * d)).natAbs = q * 3 * j * m.natAbs * d.natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_mul]
    simp only [Int.natAbs_natCast, show (3:ℤ).natAbs = 3 from rfl]
    ring
  have h' := Int.natAbs_dvd_natAbs.mpr h
  rw [e, Int.natAbs_natCast] at h'
  exact Lumen.Retention.no_small hr hG qp qu jp ju
    ⟨fun u => mf (Int.ofNat_dvd_left.mpr u), mg⟩ ⟨fun u => df (Int.ofNat_dvd_left.mpr u), dg⟩ h'

/-- `Lumen.Retention.pooled` for the package's selection: P a natural with P = W * R^210, the
tolerance written with the cast of the natural W * a, the witness z chosen per index. -/
theorem pooled_sel {R W P : ℕ} (hr : 4 ≤ R) (hw : 0 < W) (base : P = W * R ^ 210)
    (m : ℕ → ℕ) (pos : ∀ a, 1 ≤ m a) (cap : ∀ a, m a ≤ R ^ 100)
    (approx : ∀ a, ∃ z : ℤ, |6 * (m a:ℝ) * (W * a:ℕ) / P - z| ≤ 1 / (R:ℝ) ^ 100) :
    2 * (W:ℝ) * (((range (R ^ 210)).filter (fun a => ¬ Lumen.Retention.keep R (m a))).card:ℝ)
        / (P:ℝ)
      + 2 * (((range (R ^ 25)).filter
          (fun d => d < R ^ 20 ∨ ¬ Lumen.Retention.keep R d)).card:ℝ) / (R:ℝ) ^ 25
      ≤ 58 / (R:ℝ) := by
  subst base
  choose z hz using approx
  have h := Lumen.Retention.pooled hr hw m z (fun a _ => ⟨pos a, cap a⟩) (fun a _ => by
    have e := hz a
    push_cast at e
    exact e)
  push_cast
  exact h

end Niceness.Fam
