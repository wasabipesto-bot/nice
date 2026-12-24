# Splice the generated endsSmall block into Probe.lean at the marker line (text only).
import sys
probe, data = sys.argv[1], sys.argv[2]
s = open(probe).read()
d = open(data).read().rstrip("\n")
marker = "-- ENDS_SMALL_DATA"
assert s.count(marker) == 1
open(probe, "w").write(s.replace(marker, marker + "\n" + d))
