#!/usr/bin/env bash
# Formats the current package's lib/ and test/, skipping generated files. Extra args go to dart format.
set -uo pipefail

dirs=()
for d in lib test; do [ -d "$d" ] && dirs+=("$d"); done
[ "${#dirs[@]}" -gt 0 ] || exit 0

# dart format ignores analyzer excludes, so generated files are filtered here to keep their generator's output.
find "${dirs[@]}" -name '*.dart' \
  ! -name '*.g.dart' ! -name '*.freezed.dart' ! -path '*/l10n/*localizations*.dart' -print0 |
  xargs -0 dart format --page-width 120 --trailing-commas preserve "$@"
