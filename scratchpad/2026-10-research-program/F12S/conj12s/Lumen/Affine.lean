import Pairs

/- Contributor: Lumen, model GPT-6. Affine positions for every multiple of 8192. -/
namespace Lumen.Dyadic
set_option maxHeartbeats 2000000


theorem two (t : ℤ) (ht : 1 ≤ t) : Blocked (8192*t) (2) := by
  refine Or.inl ⟨2, 2, 6, -2, ⟨by omega, by omega, by omega, by omega, ?_⟩, by omega, by omega, by omega, by omega, ?_⟩
  · refine Eq.trans (b := (8 : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (0) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (0) _ (by positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        ring_nf
        positivity
  · refine Eq.trans (b := (24 : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (0) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (0) _ (by positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        ring_nf
        positivity

#print axioms two

theorem last (t : ℤ) (ht : 1 ≤ t) : Blocked (8192*t) (-2 + 8192*t) := by
  refine Or.inr ⟨-2 + 256*t, 6 + 256*t, -2 - 256*t, 6 - 256*t, ⟨by omega, by omega, by omega, ?_⟩, by omega, by omega, by omega, ?_⟩
  · refine Eq.trans (b := (-54 + 8192*t : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (49 - 173088*t + 235274240*t^2 - 44560285696*t^3 + 2199023255552*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (143 - 672800*t + 939917312*t^2 + 92878667776*t^3 + 2199023255552*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
  · refine Eq.trans (b := (-53 + 8192*t : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (47 - 154656*t + 168165376*t^2 + 41339060224*t^3 + 2199023255552*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (145 - 703520*t + 1074135040*t^2 - 96099893248*t^3 + 2199023255552*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity

#print axioms last

theorem plus (t : ℤ) (ht : 1 ≤ t) : Blocked (8192*t) (2 + 4096*t) := by
  refine Or.inl ⟨128*t, 768*t, 1 + 512*t, -512*t, ⟨by omega, by omega, by omega, by omega, ?_⟩, by omega, by omega, by omega, by omega, ?_⟩
  · refine Eq.trans (b := (2 + 2560*t : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (-864*t - 2162688*t^2 + 402653184*t^3 + 2473901162496*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (256*t + 262144*t^2) _ (by positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        ring_nf
        positivity
  · refine Eq.trans (b := (1 : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (896*t + 3407872*t^2 + 3758096384*t^3 + 1099511627776*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (2 + 3072*t + 1048576*t^2) _ (by positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        ring_nf
        positivity

#print axioms plus

theorem minus (t : ℤ) (ht : 1 ≤ t) : Blocked (8192*t) (-2 + 4096*t) := by
  refine Or.inl ⟨384*t, 256*t, -4 + 384*t, -1 - 768*t, ⟨by omega, by omega, by omega, by omega, ?_⟩, by omega, by omega, by omega, by omega, ?_⟩
  · refine Eq.trans (b := (-2 + 3584*t : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (-1184*t + 2031616*t^2 - 1476395008*t^3 + 274877906944*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (-768*t + 786432*t^2) _ (by positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        ring_nf
        positivity
  · refine Eq.trans (b := (-14 + 7680*t : ℤ)) ?_ (Eq.symm ?_)
    · apply digit_cert _ _ _ (5 - 5536*t - 4784128*t^2 + 6039797760*t^3 + 2473901162496*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
        ring_nf
        positivity
    · apply digit_cert _ _ _ (7 - 8960*t + 786432*t^2) _ (by positivity) (by omega) (by omega)
      all_goals
        obtain ⟨u,hu,rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u+1 := ⟨t-1, by omega, by omega⟩
        ring_nf
        positivity

#print axioms minus

end Lumen.Dyadic
