#!/bin/bash
# Host side of the package tests on eventeo (started detached; log in ~/research/c12x-pkg/logs/):
#     bash run_tests.sh STAGE...        stages of test2_container.sh, plus "cmprun" (below), in order
# Builds ~/research/c12x-pkg/pkgtest (tarball, test2_container.sh, audit2.py, compare inputs) and runs each stage in
# a fresh container: nice -n 15, package read-only at /pkg, first run read-only at /run1, writable /work.
set -u
T=$HOME/research/c12x-pkg; IMG=localhost/anvil2-rhel8:test
mkdir -p "$T/logs" "$T/work" "$T/pkgtest"
cp "$T/src/anvil-c12x.tar.gz" "$T/src/test/test2_container.sh" "$T/src/test/audit2.py" "$T/src/test/test_lengths.py" "$T/src/test/extra_bases.txt" "$T/pkgtest/"
for s in "$@"; do
  echo "== $s start $(date -u +%FT%TZ)" >> "$T/logs/progress.log"
  if [ "$s" = cmprun ]; then   # run c12x (gcc 11, in the container) on the compare bases, one process
    [ -e "$T/pkgtest/cmp_bases.txt" ] || nice -n 15 python3 -I "$T/src/test/pick_bases.py" "$HOME/research/xii6anvil/results/run" "$T/pkgtest" > "$T/logs/pick.log" 2>&1
    nice -n 15 podman run --rm -v "$T/pkgtest:/pkg:ro" -v "$T/work:/work" "$IMG" bash -c '
      export PATH=/opt/rh/gcc-toolset-11/root/usr/bin:$PATH; cd /work && gcc -O2 -o c12x.cmp anvil-c12x/c12x.c || exit 1
      while read -r b; do ./c12x.cmp run $b $b || echo "EXIT $? at $b"; done < /pkg/cmp_bases.txt > cmp_run2.txt
      grep -c "^S " cmp_run2.txt; grep EXIT cmp_run2.txt; date -u' > "$T/logs/cmprun.log" 2>&1
  else
    nice -n 15 podman run --rm -v "$T/pkgtest:/pkg:ro" -v "$HOME/research/xii6anvil/results/run:/run1:ro" -v "$T/work:/work" \
      "$IMG" bash /pkg/test2_container.sh "$s" > "$T/logs/$s.log" 2>&1
  fi
  echo "== $s end $(date -u +%FT%TZ) exit $?" >> "$T/logs/progress.log"
done
echo "== all stages ended $(date -u +%FT%TZ)" >> "$T/logs/progress.log"
