import AuxNice3
namespace AuxNiceness.C3
open Finset
noncomputable section

theorem mod_five {s : ℕ} (hs : ¬ 4 ∣ s) : 2^s%5 ≠ 1 := by
  have e : s = 4*(s/4) + s%4 := (Nat.div_add_mod s 4).symm
  have h : s%4 ≠ 0 := fun hz => hs (Nat.dvd_of_mod_eq_zero hz)
  have hm : (2^(4*(s/4)))%5=1 := by
    rw [pow_mul,Nat.pow_mod]
    norm_num
  conv_lhs => rw [e,pow_add,Nat.mul_mod,hm]
  rcases (by omega : s%4=1 ∨ s%4=2 ∨ s%4=3) with w|w|w <;> rw [w] <;> decide

def gapFor (b s G : ℕ) := G*(b/s)
def extraFor (b s : ℕ) := 2000*(b/s)
def sqLength (b : ℕ) := 2*rootLen b - (5*rootLen b-b)/2
def cuLength (b : ℕ) := b-sqLength b

theorem parameter_room {b s G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) :
    192*blockChoice b s (extraFor b s) ≤ gapFor b s G ∧
    2*gapFor b s G ≤ rootLen b := by
  have h : s < b := by rw [he];exact Nat.lt_two_pow_self
  have hp : 0 < s := by omega
  have ht := Nat.div_add_mod b s
  have hu := Nat.mod_lt b hp
  have hn : 1 ≤ b/s := (Nat.le_div_iff_mul_le hp).mpr (by omega)
  have hc : (32*b+s-1)/s ≤ 250*(b/s) := by
    apply le_of_lt
    rw [Nat.div_lt_iff_lt_mul hp,Nat.mul_assoc,mul_comm (b/s)]
    have hq := Nat.mul_le_mul_left s hn
    rw [mul_one] at hq
    omega
  unfold gapFor extraFor blockChoice rootLen
  constructor
  · have := Nat.mul_le_mul_right (b/s) hg
    omega
  · have hz := Nat.mul_le_mul_right (b/s) hs
    rw [mul_assoc] at hz
    omega

theorem power_classes {b s G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (S : Finset ℕ) (hn : S.Nonempty) (ha : ∀ a ∈ S, a < b-1) :
    ∃ B : ℕ → LegalBand,
      (∀ a ∈ S, (B a).b=b ∧ (B a).L=rootLen b ∧ (B a).s₂=sqLength b ∧
        (B a).s₃=cuLength b ∧ (B a).step=b-1 ∧ (B a).off=a ∧ (B a).CompleteBand) ∧
      15/16 ≤ classMean S B (gapFor b s G) (extraFor b s) ∅ ∧
      ∀ A : Finset ℕ, 20*A.card ≤ b →
        classMean S B (gapFor b s G) (extraFor b s) A ≤ 20^9984+classCost := by
  have hm : b%5 ≠ 1 := he ▸ mod_five he'
  have h : s < b := by rw [he];exact Nat.lt_two_pow_self
  obtain ⟨h₁,h₂⟩ := parameter_room he hs hg
  apply union_estimates he (by omega) _ _ _ _ _ _ _ _ h₁ h₂ S hn ha
  all_goals simp only [cuLength,sqLength,rootLen]; omega
end
end AuxNiceness.C3

namespace AuxNiceness.C3
open Finset
noncomputable section
def allowedClasses (b : ℕ) := (range (b-1)).filter (DigitSumOK b 2 3)

theorem allowed_nonempty {s b : ℕ} (he : b=2^s) (hs : 2 ≤ s) :
    (allowedClasses b).Nonempty := by
  have hb : 2 ≤ b := by rw [he];exact Nat.le_self_pow (by omega) _
  have h : 2 ∣ b := by rw [he]; exact dvd_pow_self _ (by omega)
  obtain ⟨k,hk⟩ := h
  refine ⟨0,mem_filter.mpr ⟨mem_range.mpr (by omega),?_⟩⟩
  have eq : b*(b-1)/2=k*(b-1) := by
    conv_lhs => lhs;lhs;rw [hk]
    rw [mul_assoc,Nat.mul_div_cancel_left _ (by decide)]
  simp [DigitSumOK,Nat.ModEq,eq]

theorem length_iff {b n t u : ℕ} (hb : 1 < b)
    (ht : 0 < t) (hu : 0 < u) (hx : 3*(t-1) < 2*u) (hy : 2*(u-1) < 3*t) :
    len b (n^2)+len b (n^3)=t+u ↔ fitsPowers b t u n := by
  have eq (x k : ℕ) : len b x ≤ k ↔ x < b^k :=
    ⟨fun h => lt_of_lt_of_le (Nat.lt_base_pow_length_digits hb)
      (Nat.pow_le_pow_right (by omega) h),digits_short hb⟩
  have exactLen (x k : ℕ) (hk : 0 < k) :
      len b x=k ↔ b^(k-1) ≤ x ∧ x < b^k := by
    rw [← not_lt,← eq,← eq];omega
  unfold fitsPowers
  rw [← and_assoc,← exactLen _ _ ht,← exactLen _ _ hu]
  constructor
  · intro ht'
    rcases lt_trichotomy (len b (n^2)) t with e|e|e
    · have h := (eq (n^2) (t-1)).mp (by omega)
      have hr := Nat.pow_lt_pow_left h (by decide : 3 ≠ 0)
      rw [← pow_mul,← pow_mul,show 2*3=3*2 by decide,pow_mul] at hr
      have hl : n^3 < b^u := by
        by_contra! z
        exact hr.not_ge ((Nat.pow_le_pow_right (by omega) (by omega : (t-1)*3 ≤ u*2)).trans
          (by rw [pow_mul];exact Nat.pow_le_pow_left z 2))
      have := (eq _ _).mpr hl
      omega
    · omega
    · have h := (eq (n^3) (u-1)).mp (by omega)
      have hr := Nat.pow_lt_pow_left h (by decide : 2 ≠ 0)
      rw [← pow_mul,← pow_mul,show 3*2=2*3 by decide,pow_mul] at hr
      have hl : n^2 < b^t := by
        by_contra! z
        exact hr.not_ge ((Nat.pow_le_pow_right (by omega) (by omega : (u-1)*2 ≤ t*3)).trans
          (by rw [pow_mul];exact Nat.pow_le_pow_left z 3))
      have := (eq _ _).mpr hl
      omega
  · omega
end
end AuxNiceness.C3

namespace AuxNiceness.C3
open Finset
noncomputable section

theorem class_mem {b n : ℕ} (hb : 2 ≤ b) :
    n%(b-1) ∈ allowedClasses b ↔ DigitSumOK b 2 3 n := by
  have e : n%(b-1) ≡ n [MOD b-1] := Nat.mod_mod _ _
  have h := (e.pow 2).add (e.pow 3)
  rw [allowedClasses,mem_filter,mem_range,and_iff_right (Nat.mod_lt _ (by omega))]
  exact ⟨fun p => h.symm.trans p,fun p => h.trans p⟩

theorem canonical_union {b : ℕ} (hb : 8 ≤ b) (hm : b%5 ≠ 1) (B : ℕ → LegalBand)
    (good : ∀ a ∈ allowedClasses b, (B a).b=b ∧ (B a).L=rootLen b ∧
      (B a).s₂=sqLength b ∧ (B a).s₃=cuLength b ∧ (B a).step=b-1 ∧
      (B a).off=a ∧ (B a).CompleteBand) (n : ℕ) :
    n ∈ A b ↔ ∃ a ∈ allowedClasses b, ∃ i ∈ (B a).indices, (B a).root i=n := by
  have hx : len b (n^2)+len b (n^3)=b ↔ fitsPowers b (sqLength b) (cuLength b) n := by
    have h := length_iff (n:=n) (b:=b) (t:=sqLength b) (u:=cuLength b) (by omega)
      (by unfold sqLength rootLen;omega) (by unfold cuLength sqLength rootLen;omega)
      (by unfold cuLength sqLength rootLen;omega) (by unfold cuLength sqLength rootLen;omega)
    rw [show sqLength b + cuLength b=b by unfold cuLength sqLength rootLen;omega] at h
    exact h
  simp only [A,sieveRoots,lengthRoots,mem_filter,mem_range,hx]
  constructor
  · rintro ⟨⟨_,hn⟩,hd⟩
    have ha := (class_mem (by omega : 2 ≤ b)).mpr hd
    let a := n%(b-1)
    obtain ⟨e,_,t,u,c,o,h⟩ := good a ha
    have hr : (B a).root (n/(b-1))=n := by
      rw [LegalBand.root,c,o];exact Nat.mod_add_div _ _
    refine ⟨a,ha,n/(b-1),(h _).mpr ?_,hr⟩
    rw [hr,e,t,u];exact hn
  · rintro ⟨a,ha,i,hi,hr⟩
    obtain ⟨e,_,t,u,c,o,h⟩ := good a ha
    have hn := (h i).mp hi
    rw [hr,e,t,u] at hn
    refine ⟨⟨?_,hn⟩,(class_mem (by omega : 2 ≤ b)).mp ?_⟩
    · by_contra! z
      have hh : sqLength b ≤ rootBound b 2 3*2 := by unfold sqLength rootLen rootBound;omega
      have hz := Nat.pow_le_pow_left z 2
      rw [← pow_mul] at hz
      exact hn.2.1.not_ge ((Nat.pow_le_pow_right (by omega) hh).trans hz)
    · have hh := mem_range.mp (mem_filter.mp ha).1
      rw [← hr,LegalBand.root,o,c,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hh]
      exact ha

end
end AuxNiceness.C3

namespace AuxNiceness.C3
open Finset
noncomputable section

theorem canonical_estimates {b s G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s) :
    ∃ B : ℕ → LegalBand,
      (∀ a ∈ allowedClasses b, (B a).b=b ∧ (B a).L=rootLen b ∧ (B a).s₂=sqLength b ∧
        (B a).s₃=cuLength b ∧ (B a).step=b-1 ∧ (B a).off=a ∧ (B a).CompleteBand) ∧
      (∀ n, n ∈ A b ↔ ∃ a ∈ allowedClasses b, ∃ i ∈ (B a).indices, (B a).root i=n) ∧
      15/16 ≤ classMean (allowedClasses b) B (gapFor b s G) (extraFor b s) ∅ ∧
      ∀ D : Finset ℕ, 20*D.card ≤ b →
        classMean (allowedClasses b) B (gapFor b s G) (extraFor b s) D ≤ 20^9984+classCost := by
  have h : s < b := by rw [he];exact Nat.lt_two_pow_self
  have hm : b%5 ≠ 1 := he ▸ mod_five he'
  obtain ⟨B,good,lo,hi⟩ := power_classes he hs hg he' _ (allowed_nonempty he (by omega))
    (fun _ ha => mem_range.mp (mem_filter.mp ha).1)
  exact ⟨B,good,canonical_union (by omega) hm B good,lo,hi⟩
end
end AuxNiceness.C3








