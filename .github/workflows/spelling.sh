#!/usr/bin/env bash
# Spell-checks the Markdown and the workflows, as CI and the checks before a
# pull request do (RIPTIDE's, with its versions). Run from the repository's root.
set -euo pipefail
source .github/workflows/linters.sh
npx --yes -p "cspell@$CSPELL_VERSION" -p "@cspell/dict-win32@$CSPELL_DICT_WIN32_VERSION" \
  -p "@cspell/dict-scientific-terms-us@$CSPELL_DICT_SCIENTIFIC_TERMS_US_VERSION" \
  cspell -c .github/workflows/cspell.jsonc --no-progress \
  "**/*.md" ".github/**"
