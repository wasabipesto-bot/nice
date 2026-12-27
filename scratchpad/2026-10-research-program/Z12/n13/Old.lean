import MiddleBand
import UpperNormalize
/-! N13 pilot check (ours; names only): the two statements the pilot must leave word for word.
Compiled twice: against the working tree's build and against the snapshot of the port; outputs diffed. -/
#check @Niceness.Audit.Core.band
#check @Niceness.Audit.Core.normalize
#check @Niceness.Audit.UpperLayout.normalize
#print axioms Niceness.Audit.Core.band
