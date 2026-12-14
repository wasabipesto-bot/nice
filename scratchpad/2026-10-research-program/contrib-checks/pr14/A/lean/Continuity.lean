import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
Conditional endgame of the continuity argument. The density is a finite sum
of overlaps in the single coordinate z = r - y. The inputs about empirical
interval counts, including the product law, are proved on paper only.
-/

namespace Lumen.Density
open Set Filter Topology

structure Strip where
  lo : ℝ
  hi : ℝ
  shift : ℝ
  weight : ℝ

noncomputable def strip (s : Strip) (z : ℝ) : ℝ :=
  s.weight * max 0 (min s.hi (z + s.shift + 1) - max s.lo (z + s.shift))

noncomputable def profile {ι : Type} (S : Finset ι) (s : ι → Strip) (z : ℝ) : ℝ :=
  ∑ i ∈ S, strip (s i) z

theorem profile_continuous {ι : Type} (S : Finset ι) (s : ι → Strip) :
    Continuous (profile S s) := by
  unfold profile strip
  apply continuous_finsetSum
  intro i _
  have line : Continuous (fun a : ℝ => a + (s i).shift) :=
    continuous_id.add continuous_const
  have K (c : ℝ) : Continuous (fun _ : ℝ => c) := continuous_const
  exact (K (s i).weight).mul ((K 0).max
    (((K (s i).hi).min (line.add (K 1))).sub ((K (s i).lo).max line)))

/-- The only property needed of the integral Q of the quadratic density f. -/
def Bounds (R : ℝ) (f : ℝ → ℝ) (Q : ℝ → ℝ → ℝ) : Prop :=
  ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ R → ∀ t : ℝ,
    ((∀ z ∈ Ioo a b, f z ≤ t) → Q a b ≤ t * (b - a)) ∧
    ((∀ z ∈ Ioo a b, t ≤ f z) → t * (b - a) ≤ Q a b)

/-- A cut-free interval. All counts are normalized by R/m.
The `hits` sequence counts a quadratic position once per linear block
containing its label. The sum of these counts is bounded by a fixed
multiple of the number of excess occurrences. -/
def LocalLaw (length mass : ℝ) : Prop :=
  ∃ (quad lin hits : ℕ → ℝ) (ρ : ℝ),
    Tendsto quad atTop (𝓝 mass) ∧
    Tendsto lin atTop (𝓝 (ρ * length)) ∧
    Tendsto hits atTop (𝓝 (ρ * mass)) ∧
    Tendsto (fun n => quad n + lin n) atTop (𝓝 length) ∧
    Tendsto hits atTop (𝓝 0)

theorem local_rigidity {w q : ℝ} (h : LocalLaw w q) : q = 0 ∨ q = w := by
  obtain ⟨quad, lin, hits, ρ, hq, hl, hp, ht, he⟩ := h
  have hsum := tendsto_nhds_unique (hq.add hl) ht
  rcases mul_eq_zero.mp (tendsto_nhds_unique hp he) with hr | hz
  · exact .inr (by simpa [hr] using hsum)
  · exact .inl hz

/-- A continuous density with strictly intermediate total mass takes a
strictly intermediate value, without any assumption of differentiability. -/
theorem somewhere {R : ℝ} {f : ℝ → ℝ} {Q : ℝ → ℝ → ℝ}
    (hR : 0 < R) (hc : Continuous f) (hb : Bounds R f Q)
    (hm : 0 < Q 0 R) (hl : Q 0 R < R) :
    ∃ z ∈ Icc 0 R, 0 < f z ∧ f z < 1 := by
  have hp : ∃ x ∈ Ioo 0 R, 0 < f x := by
    by_contra h
    have hx : ∀ x ∈ Ioo 0 R, f x ≤ 0 :=
      fun x hx => le_of_not_gt (fun hh => h ⟨x, hx, hh⟩)
    linarith [(hb 0 R le_rfl hR le_rfl 0).1 hx]
  have hn : ∃ y ∈ Ioo 0 R, f y < 1 := by
    by_contra h
    have hy : ∀ y ∈ Ioo 0 R, 1 ≤ f y :=
      fun y hy => le_of_not_gt (fun hh => h ⟨y, hy, hh⟩)
    linarith [(hb 0 R le_rfl hR le_rfl 1).2 hy]
  obtain ⟨x, hx, hfx⟩ := hp
  obtain ⟨y, hy, hfy⟩ := hn
  have hx' := Ioo_subset_Icc_self hx
  have hy' := Ioo_subset_Icc_self hy
  by_cases he : f x < 1
  · exact ⟨x, hx', hfx, he⟩
  by_cases he' : 0 < f y
  · exact ⟨y, hy', he', hfy⟩
  obtain ⟨z, hz, heq⟩ :=
    isPreconnected_Icc.intermediate_value hy' hx' hc.continuousOn
      (show (1/2 : ℝ) ∈ Icc (f y) (f x) from ⟨by linarith, by linarith⟩)
  exact ⟨z, hz, by linarith, by linarith⟩

/-- No profile can satisfy the quadratic and linear block limits for a
sequence approaching full coverage and having sublinear repetition. -/
theorem obstruction {ι : Type} (S : Finset ι) (s : ι → Strip)
    {R : ℝ} (hR : 0 < R) (Q : ℝ → ℝ → ℝ)
    (hb : Bounds R (profile S s) Q) (hm : 0 < Q 0 R) (hl : Q 0 R < R)
    (hloc : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ R →
      ∃ u v : ℝ, a ≤ u ∧ u < v ∧ v ≤ b ∧ LocalLaw (v-u) (Q u v)) :
    False := by
  have hc := profile_continuous S s
  obtain ⟨z, hz, hp, hn⟩ := somewhere hR hc hb hm hl
  let f := profile S s
  let l := f z / 2
  let h := (1 + f z) / 2
  have hlp : 0 < l := by unfold l f; linarith
  have hhn : h < 1 := by unfold h f; linarith
  have hz' : z ∈ closure (Ioo 0 R) := by rw [closure_Ioo hR.ne]; exact hz
  let U := f ⁻¹' Ioo l h
  have ho : IsOpen U := isOpen_Ioo.preimage hc
  have hu : z ∈ U := by
    change l < f z ∧ f z < h
    unfold l h f
    constructor <;> linarith
  have hne := mem_closure_iff.mp hz' U ho hu
  obtain ⟨a, b, hab, hs⟩ := (ho.inter isOpen_Ioo).exists_Ioo_subset hne
  have hab' := (Ioo_subset_Ioo_iff hab).mp (fun x hx => (hs hx).2 :
    Ioo a b ⊆ Ioo 0 R)
  obtain ⟨u, v, hau, huv, hvb, law⟩ := hloc a b hab'.1 hab hab'.2
  have hsub := Ioo_subset_Ioo hau hvb
  have bu := hb u v (hab'.1.trans hau) huv (hvb.trans hab'.2)
  have lo := (bu l).2 (fun _ hx => ((hs (hsub hx)).1 : _ ∈ Ioo l h).1.le)
  have hi := (bu h).1 (fun _ hx => ((hs (hsub hx)).1 : _ ∈ Ioo l h).2.le)
  rcases local_rigidity law with hzero | hfull
  · exact (mul_pos hlp (sub_pos.mpr huv)).not_ge (lo.trans hzero.le)
  · have hlt := mul_lt_mul_of_pos_right hhn (sub_pos.mpr huv)
    linarith

#print axioms obstruction
end Lumen.Density
