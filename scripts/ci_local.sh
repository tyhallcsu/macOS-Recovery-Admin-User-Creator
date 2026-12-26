#!/usr/bin/env bash
# Local gate: syntax-check the shell scripts and run the offline unit tests.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo "==> bash -n create_adminuser.sh check_adminuser.sh"
bash -n create_adminuser.sh check_adminuser.sh

echo "==> python3 -m unittest discover -s tests -v"
python3 -m unittest discover -s tests -v

echo "OK: all local checks passed"
