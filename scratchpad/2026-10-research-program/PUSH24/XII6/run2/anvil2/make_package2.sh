#!/bin/bash
# Build anvil-c12x.tar.gz (unpacks to anvil-c12x/) with SHA256SUMS of every file inside.  Deterministic.
#     bash make_package2.sh
# It refuses if c12x.c does not match PROGRAM.sha256.  To put in a replaced program: bash set_program.sh.
set -e
cd "$(dirname "$0")"
FILES="README.md c12x.c PROGRAM.sha256 CHECKSUMS2 CHECKSUMS2.test calib2.sbatch calib2.sh run2.sbatch runjob2.sh
       worker2.sh blocks2.py progress2.py merge2.py compare12.py ref2/run1_ref.txt ref2/wbases.txt"
sha256sum -c --quiet PROGRAM.sha256 || { echo "c12x.c does not match PROGRAM.sha256: not packaged"; exit 1; }
chmod 755 *.sh *.py; chmod 644 README.md c12x.c PROGRAM.sha256 CHECKSUMS2 CHECKSUMS2.test *.sbatch ref2/*.txt
sha256sum $FILES > SHA256SUMS; chmod 644 SHA256SUMS
tar --sort=name --mtime='2026-12-20 00:00Z' --owner=0 --group=0 --numeric-owner \
    --transform 's|^|anvil-c12x/|' -cf - $FILES SHA256SUMS | gzip -n -9 > anvil-c12x.tar.gz
sha256sum anvil-c12x.tar.gz > anvil-c12x.tar.gz.sha256
ls -l anvil-c12x.tar.gz; cat anvil-c12x.tar.gz.sha256; tar tzvf anvil-c12x.tar.gz
echo "program in the package: $(cat PROGRAM.sha256)"
