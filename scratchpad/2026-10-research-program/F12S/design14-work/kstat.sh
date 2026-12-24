#!/bin/bash
# usage: kstat.sh KRUNLOG
# Totals of the kernel-run log written by krun14.sh: modules, failures, wall and CPU seconds, the longest
# module, the largest peak, separately for the modules of TD (5) (R14Run5_*) and of TD (6) (R14Run6_*).
awk '
/^END R14Run/ {
  k = ($2 ~ /^R14Run5/) ? "run5" : "run6"
  n[k]++; w[k] += $6; u[k] += $8
  if ($4 != 0) bad++
  if ($6 > mx[k]) { mx[k] = $6; mm[k] = $2 }
  if ($10 > pk[k]) { pk[k] = $10; pm[k] = $2 }
  if (mn[k] == "" || $6 < mn[k]) { mn[k] = $6; mi[k] = $2 }
}
END {
  for (k in n) printf "%s: modules %d wall_s %.1f cpu_s %.1f shortest %.1f (%s) longest %.1f (%s) peak_rss_MB %d (%s)\n", k, n[k], w[k], u[k], mn[k], mi[k], mx[k], mm[k], pk[k], pm[k]
  printf "all: modules %d wall_s %.1f cpu_s %.1f core_hours %.3f failures %d\n", n["run5"] + n["run6"], w["run5"] + w["run6"], u["run5"] + u["run6"], (u["run5"] + u["run6"]) / 3600, bad + 0
}' "$1"
