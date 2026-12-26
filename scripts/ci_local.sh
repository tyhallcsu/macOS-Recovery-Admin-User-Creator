#!/usr/bin/env bash
# Local gate: syntax-check the shell scripts and run the offline unit tests.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

# `bash -n a b` parses only `a` (b becomes $1), so check each file separately.
for f in create_adminuser.sh check_adminuser.sh; do
  echo "==> bash -n $f"
  bash -n "$f"
done

echo "==> python3 -m unittest discover -s tests -v"
python3 -m unittest discover -s tests -v

echo "OK: all local checks passed"
