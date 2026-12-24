import R11Eight
import R8SMiddle
import R8SPair
import R8SFinal
import R10X0Prog
import R10X1Cert
import R10X2Median
import R10X3Gauss
import R10X4Sq
import R10X5bPar
import R10X6LemR
import R10Z1Lem5
import R10E2Odd
import R10E4Dig
import R10E4Count
import R10O2CaseIa
import R10O3Coef
import R10O3Ends

/-!
# Round 11 sketch, part 4 (no `sorry` of its own): what the round reuses, by name (`R11Reuse`)

Every name of the step table of `F12S/DESIGN-ROUND11.md` Part 1 that is said to exist in Lean is checked here, and
the two definitional links of the new definitions to the old ones (`Ucube`, `Fmid`) are proved by `rfl`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- `Ucube` is `Ugen` at the end's phase -/
example (m x T : ℕ) (k₀ h : ℤ) : Ucube m x T k₀ h = Ugen m (phase m x) T k₀ h := rfl
/-- round 8's `Fmid` is `Fcut` at the cut `v` -/
example (m a c u v : ℕ) (k : ℤ) : Fmid m a c u v k = Fcut m a c u v v k := rfl
/-- a `Window` gives the `CrossWin` of its own digit -/
example {m x E : ℕ} {ε A lo hi : ℤ} (W : Window m x E ε A lo hi) : CrossWin m x E ε A (phase m x) lo hi :=
  W.disjoint
/-- the sum of the weight table (EB §1: 7.508) -/
example : ∑ j ∈ Finset.Icc (1 : ℕ) 15, wtab j = 7508 / 1000 := by decide +kernel

end F12S.R11

-- the package: [C12], the windows, the hit lemma
#check @F12S.Next.c12_0_holds
#check @Lumen.Address.high
#check @Lumen.Address.low
#check @Lumen.Address.Window.inj
#check @Lumen.Address.lemmaA
#check @Lumen.Address.cube_eq
#check @Lumen.Address.square_high
#check @Lumen.Address.square_low
#check @F12S.Next.C0.sq_key
#check @F12S.Next.C0.cu_key
#check @F12S.Next.C0.word_inj
#check @F12S.Next.C0.two_run_eq
-- round 8, track S
#check @F12S.R8.S.mid_cube_digit
#check @F12S.R8.S.middle_runs
#check @F12S.R8.S.mid_floor
#check @F12S.R8.S.mid_pow_cube
#check @F12S.R8.S.pair_X_eq
#check @F12S.R8.S.pair_Fmid_quad
#check @F12S.R8.S.not_KGe_top
#check @F12S.R8.S.not_JGe_zero
#check @F12S.R8.S.not_JGe_top
#check @F12S.R8.S.KGe_mono
#check @F12S.R8.S.JGe_mono
-- round 10: the layer
#check @F12S.R10.sq_prog
#check @F12S.R10.cert1
#check @F12S.R10.median_mass
#check @F12S.R10.median_struct
#check @F12S.R10.lemma8
#check @F12S.R10.sq_weight
#check @F12S.R10.sq_expand
#check @F12S.R10.sq_mass_par
#check @F12S.R10.lemmaR
#check @F12S.R10.xii2_lemma5
-- round 10: internals general enough to reuse
#check @F12S.R10.e2_cube_inj
#check @F12S.R10.e4_sqgen_hi
#check @F12S.R10.e4_sqgen_lo
#check @F12S.R10.e4_cube_eq
#check @F12S.R10.e4_roots
#check @F12S.R10.x6_expand
#check @F12S.R10.x6_core
#check @F12S.R10.x6_l1
#check @F12S.R10.x6_conv
#check @F12S.R10.o2_c_cube
#check @F12S.R10.o2_unscaled
#check @F12S.R10.o3_c_norm
#check @F12S.R10.o3_ends
#print axioms F12S.R11.c12_34_R11
