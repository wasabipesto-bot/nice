p='Conj6/Params.lean'
s=open(p).read()
card='''/-- the number of good positions (helper for `params_ok`) -/
theorem card_good (b : ℕ) :
    (good b).card = (2 * LL b - kap - 4 + 1 - (ss b + lam b)) + (3 * LL b - kap - 5 + 1 - (ss b + lam b)) := by
  unfold good
  rw [card_union_of_disjoint]
  · simp only [card_product, card_singleton, Nat.card_Icc, one_mul]
  · rw [disjoint_left]
    intro p hp hq
    simp only [mem_product, mem_singleton] at hp hq
    omega

/-- everything `Main` needs to know about the parameters -/
theorem params_ok'''
s=s.replace('/-- everything `Main` needs to know about the parameters -/\ntheorem params_ok',card,1)
p1='''      7999 * b + 30000 ≤ 10000 * (good b).card ∧ 10 * (good b).card ≤ 8 * b := sorry'''
r1='''      7999 * b + 30000 ≤ 10000 * (good b).card ∧ 10 * (good b).card ≤ 8 * b := by
  have h := big_b hb
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  rw [card_good]
  unfold TT ss LL lam kap
  unfold ell at *
  generalize Nat.log 2 b = l at *
  omega'''
assert p1 in s; s=s.replace(p1,r1)
p2='''      (∀ i ∈ P2 b, i < 2 * LL b - 1) ∧ (∀ i ∈ P3 b, i < 3 * LL b - 2) := sorry'''
r2='''      (∀ i ∈ P2 b, i < 2 * LL b - 1) ∧ (∀ i ∈ P3 b, i < 3 * LL b - 2) := by
  have h := big_b hb
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  simp only [good, P2, P3, mem_union, mem_product, mem_singleton, mem_Icc, mem_Ico]
  unfold TT ss LL lam kap
  unfold ell at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, ?_, ?_, ?_⟩
  · rintro ⟨e, t⟩ hp
    simp only at hp ⊢
    omega
  · intro i hi; omega
  · intro i hi; omega'''
assert p2 in s; s=s.replace(p2,r2)
s=s.replace("Milestone S6. Proved at S0 (copied from `scratch-6`): `big_ell`, `big_b`, `numerics`.","Milestone S6. Proved at S0 (copied from `scratch-6`): `big_ell`, `big_b`, `numerics`; at S6: `params_ok`,\n`good_spec` (both `omega` with `ℓ = Nat.log 2 b` as an atom and `big_b`), helper `card_good`.")
open(p,'w').write(s)
