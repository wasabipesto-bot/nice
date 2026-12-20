#!/bin/bash
# The one step for a replaced program:   bash set_program.sh NEW_c12x.c SHA256
# Checks that NEW_c12x.c has the given sha256, copies it to c12x.c, writes the one line of PROGRAM.sha256 and
# rebuilds the tarball (make_package2.sh).  No other file of the package changes.
set -e
cd "$(dirname "$0")"
[ $# -eq 2 ] || { echo "usage: bash set_program.sh NEW_c12x.c SHA256"; exit 2; }
got=$(sha256sum "$1" | cut -d' ' -f1)
[ "$got" = "$2" ] || { echo "the file has sha256 $got, not $2: nothing changed"; exit 1; }
cp "$1" c12x.c.new && mv c12x.c.new c12x.c
echo "$2  c12x.c" > PROGRAM.sha256
bash make_package2.sh
