#!/usr/bin/env bash
set -euo pipefail

# JavaScript needs no compile step; "build" installs dependencies
# (none yet) and syntax-checks the entry point.
npm install
npm run build
