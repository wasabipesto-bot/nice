import Corollaries
open Niceness Niceness.Audit
-- leg C3: the old statements of the upper chain (text compared with the snapshot)
#check @UpperSlope.Retained.factor
#check @UpperSlope.Retained.no_small
#check @UpperSlope.Retained.mode
#check @UpperSlope.Window.retained
#check @UpperSlope.Blocks.dyadic_average
#check @UpperSlope.cell_energy
#check @UpperSlope.cell_mean
#check @Upper.cell_actual
#check @UpperLayout.Pick.cell
#check @UpperLayout.Pick.plenty
#check @UpperLayout.plenty
#check @UpperSlope.Selection.pool
#check @UpperSlope.discarded
#check @UpperSlope.badD
#check @UpperSlope.Selection.discard_bound
#check @UpperSlope.Selection.badD_mass
#check @Bucket.pooled
#check @Bucket.reduction
#check @UpperLayout.upper_estimate
-- the two definitions changed by the joint retention rule (expected to differ from the snapshot)
#print UpperSlope.Retained
#print Bucket.Plenty
