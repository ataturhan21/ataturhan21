#!/usr/bin/env bash
# 1-command start: runs the offline checks of the profile page. Needs only Python 3.9 or later.
set -euo pipefail
cd "$(dirname "$0")"
python="$(command -v python3 || command -v python)" || { echo "Install Python first: https://www.python.org/downloads/" >&2; exit 1; }
"$python" -m unittest discover -s tests
echo "OK: the profile page passed its checks"
