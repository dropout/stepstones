#!/usr/bin/env bash
# PostToolUse hook: formats each edited Dart file so agents skip a separate format step.
set -uo pipefail

file=$(jq -r '.tool_input.file_path // empty' 2>/dev/null)
[[ "$file" == *.dart && -f "$file" ]] || exit 0
# Generated files keep their generator's formatting.
case "$file" in
  *.g.dart | *.freezed.dart | */l10n/*localizations*.dart) exit 0 ;;
esac

# Flags mirror the root formatter config, which package analysis_options files do not inherit.
dart format --page-width 120 --trailing-commas preserve "$file" >/dev/null 2>&1 || true
exit 0
