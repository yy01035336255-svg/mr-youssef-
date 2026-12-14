#!/usr/bin/env bash
set -euo pipefail
test -f README.md
test -f docs/PRD.md
test -f supabase/migrations/0001_init.sql
test -f services/egypt-ai/main.py
test -f preview/index.html
echo "Foundation files exist."
