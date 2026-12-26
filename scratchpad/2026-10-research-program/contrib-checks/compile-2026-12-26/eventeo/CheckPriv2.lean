import Permanent
import Mixed
import Mathlib.Tactic.OpenPrivate
/-! Check file (ours): the two private lemmas `apart`, opened with `open private`. -/
namespace Lumen.Dyadic
open private apart from Permanent
#print axioms apart
#check @apart
end Lumen.Dyadic
namespace Lumen.Mixed
open private apart from Mixed
#print axioms apart
#check @apart
end Lumen.Mixed
