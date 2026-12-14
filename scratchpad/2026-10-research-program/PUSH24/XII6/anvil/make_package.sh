#!/bin/bash
# Build anvil-c12.tar.gz (unpacks to anvil-c12/): sources, scripts, reference outputs, README. Deterministic.
set -e
cd "$(dirname "$0")"
FILES="README.md bridge.c SHA256SUMS CHECKSUMS CHECKSUMS.test calib.sbatch calib.sh run.sbatch runjob.sh worker.sh
       blocks.py progress.py merge.py ref/val_bases.txt ref/val_ref.txt"
sha256sum -c --quiet SHA256SUMS
chmod 755 *.sh *.py; chmod 644 README.md bridge.c SHA256SUMS CHECKSUMS* *.sbatch ref/*
tar --sort=name --mtime='2026-12-14 00:00Z' --owner=0 --group=0 --numeric-owner \
    --transform 's|^|anvil-c12/|' -cf - $FILES | gzip -n -9 > anvil-c12.tar.gz
sha256sum anvil-c12.tar.gz > anvil-c12.tar.gz.sha256
ls -l anvil-c12.tar.gz; cat anvil-c12.tar.gz.sha256; tar tzvf anvil-c12.tar.gz
