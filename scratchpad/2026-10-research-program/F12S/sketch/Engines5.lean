import F12S.Remaining7
import F12S.C43.ExclI
import F12S.C43.ExclH
import Exclusion
import Denominator

/-!
# Round 5, Part 1: the engine statements a prover can call today (`#check` only; nothing is proved here)

Compiled in `~/research/f12s-design5/` on eventeo against a copy of `~/research/f12s-audit7/build/`.
-/

open Lumen.FiniteSquare Lumen.Address Lumen.Fejer Lumen.Projection WeylTop

-- (a) the windows of a long end (XII15 Lemma B on the package's `Long`)
#check @Lumen.Address.long
#check @Lumen.Address.high
#check @Lumen.Address.low
#check @Lumen.Address.square_high
#check @Lumen.Address.square_low
#check @Lumen.Address.Window
#check @Lumen.Address.Window.period
#check @Lumen.Address.Window.ten
#check @Lumen.Address.square_period
#check @Lumen.Address.cube_eq
#check @Lumen.Address.square_eq
#check @Lumen.Address.lemmaA
#check @Lumen.Address.corollaryA
#check @Lumen.Address.lift
#check @Lumen.Address.Window.forbidden
-- (b) a progression of square labels
#check @Lumen.FiniteSquare.digit_mod
#check @Lumen.FiniteSquare.square_mod
#check @Lumen.FiniteSquare.flat
#check @Lumen.FiniteSquare.block
-- (c) the cyclic test and its Fourier side
#check @Lumen.FiniteSquare.G
#check @Lumen.FiniteSquare.W
#check @Lumen.FiniteSquare.W_nonneg
#check @Lumen.FiniteSquare.fourier
#check @Lumen.FiniteSquare.project
#check @Lumen.FiniteSquare.G_zero
#check @Lumen.FiniteSquare.G_nn
#check @Lumen.FiniteSquare.G_lower
#check @Lumen.FiniteSquare.inner_dist
#check @Lumen.FiniteSquare.inner_lead
#check @Lumen.FiniteSquare.B_total
#check @Lumen.FiniteSquare.translate
#check @Lumen.FiniteSquare.full_mass
-- (d) the row of multiples of m: the pairing bound
#check @Lumen.FiniteSquare.opposite
#check @Lumen.FiniteSquare.multiple
#check @Lumen.FiniteSquare.choose_step
#check @Lumen.FiniteSquare.pair_average
#check @Lumen.FiniteSquare.projected
#check @Lumen.FiniteSquare.projected_mean
#check @Lumen.FiniteSquare.gap
-- (e) the other frequencies: tails from translations, Lemma C costs
#check @Lumen.FiniteSquare.TranslationBound
#check @Lumen.FiniteSquare.box
#check @Lumen.FiniteSquare.tail
#check @Lumen.FiniteSquare.extra
#check @Lumen.FiniteSquare.root_cost
#check @Lumen.FiniteSquare.total_extra
#check @Lumen.FiniteSquare.price
#check @Lumen.FiniteSquare.off_row
#check @Lumen.FiniteSquare.denominator
#check @Lumen.FiniteSquare.spectrum
#check @Lumen.FiniteSquare.spectral_cost
#check @Lumen.Fejer.tent
#check @Lumen.Fejer.tent_identity
#check @Lumen.Fejer.rho
#check @Lumen.Fejer.rho_le
#check @Lumen.Fejer.lemmaC
#check @Lumen.Projection.red
#check @Lumen.Projection.reduce
#check @Lumen.Projection.red_dvd
#check @Lumen.Projection.reduced_phase
#check @WeylTop.linear_sum_bound
#check @F12.sum_ee_full_period
-- (f) the comparison and the grid
#check @Lumen.FiniteSquare.opposite_row
#check @Lumen.FiniteSquare.term_bound
#check @Lumen.FiniteSquare.exchange
#check @Lumen.FiniteSquare.compare
#check @Lumen.FiniteSquare.grid_eq
#check @Lumen.FiniteSquare.poly_eq
#check @Lumen.FiniteSquare.step
#check @Lumen.FiniteSquare.cube_distance
#check @Lumen.FiniteSquare.hit
#check @Lumen.FiniteSquare.miss
#check @Lumen.FiniteSquare.normalized
#check @Lumen.FiniteSquare.small_square
-- (g) the class-conditional engines, proved for every m > 16,000,000 (used by the bypass of Part 3)
#check @F12S.C57.c12_57_holds
#check @F12S.Next.C56.c12_56_holds
#check @F12S.C70.c12_70_holds
#check @F12S.C43.c12_43L0_holds
#check @F12S.C70.not_long_of_window
#check @F12S.unit_not_long
-- (h) the wall exclusions, general in (g, Q, u, D, N₀)
#check @F12S.C43.excl_I
#check @F12S.C43.excl_H
#check @F12S.C43.excl_both
#check @F12S.C43.excl_IV_odd_gen
#check @F12S.C43.excl_IV_even_gen
