#!/bin/bash
# RC9 build on the M4 (run in ~/claude/runs/rc9-1216).  Production: full build (all four levels),
# cc -O2 [-march=native if clang accepts it].  Validation also builds the hit-only (-DHITONLY, as the
# eventeo continuation, which used -O3) and DIAG binaries.
set -e
cd "$(dirname "$0")"
mkdir -p bin
F="-O2"
if echo 'int main(){return 0;}' | cc -O2 -march=native -x c - -o bin/.t 2>/dev/null; then F="-O2 -march=native"; fi
rm -f bin/.t
{ cc --version | head -1; echo "flags: $F"; } > build.txt
for B in 27 28 30; do
  echo "cc $F -DB=$B -o bin/cube$B cube.c" >> build.txt;            cc $F -DB=$B -o bin/cube$B cube.c
  echo "cc -O3 ${F#-O2} -DB=$B -DHITONLY -o bin/cubeH$B cube.c" >> build.txt; cc -O3 ${F#-O2} -DB=$B -DHITONLY -o bin/cubeH$B cube.c
  echo "cc $F -DB=$B -DDIAG -o bin/cube${B}d cube.c" >> build.txt;   cc $F -DB=$B -DDIAG -o bin/cube${B}d cube.c
done
shasum -a 256 cube.c bin/* >> build.txt
cat build.txt
