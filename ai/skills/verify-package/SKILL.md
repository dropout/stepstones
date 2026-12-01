---
name: verify-package
description: Verify changes in one Stepstones package - codegen, format, analyze, tests and layer/boundary import checks - with the smallest commands that cover the change. Use after editing a module or before handing work to review.
---

# Verify a package

Scope verification to the packages you changed. Run from the package directory unless stated.

## 1. Commands (in order)

| Step | When | Command |
|---|---|---|
| Codegen | freezed/json/routes/DI-annotated files changed | `dart run build_runner build --delete-conflicting-outputs` (narrow with `--build-filter="lib/src/<area>/**"`) |
| Localization | `.arb` changed | `flutter gen-l10n` |
| Format | only without the Claude format hook (`ai/hooks/format_dart.sh`) | `dart format --page-width 120 --trailing-commas preserve lib test` |
| Analyze | always | `flutter analyze --no-pub` |
| Tests | always | `flutter test --no-pub -r failures-only` (single file: append `test/path/x_test.dart`; pure Dart packages: `dart test -r failures-only`) |
| Dependents | public API / barrel / core changed | `flutter analyze --no-pub` in each dependent package (grep pubspecs for the name) and in `apps/mobile_app` |

`--no-pub` skips dependency resolution; drop it only after a `pubspec.yaml` change. `-r failures-only` prints just failing tests. `LoggerMixin` logs below warning are muted under `flutter test`; add `--dart-define=TEST_LOGS=true` to see them.

Generated files are committed: skip codegen when no annotated source or `.arb` changed, and commit regenerated files with their sources.

Workspace-wide (slow; use for core changes or before a PR): `melos run codegen:check`, `melos run analyze`, `melos run test`.

If tests fail only in a package you didn't touch, re-run once on a clean tree to separate pre-existing failures from yours; report them without fixing.

## 2. Boundary checks

Run `bash support/maintenance_scripts/check_module_boundaries.sh packages/modules/<m>` (no args = all modules). It automates the greps below for domain isolation, cross-package `src` imports, data->presentation, public entity leaks and barrel exports. Exit code 1 means violations; compare against pre-existing ones (the repo currently has legacy hits, see below) and report only new ones.

Manual equivalents:

Replace `<m>` with the module dir.

- **Domain isolation:** `grep -rn "^import" packages/modules/<m>/lib/src/domain` must show only: `dart:*`, pure packages, `package:core/core.dart`, `package:<m>/src/domain/...`. Another module's barrel is not allowed, not even in `domain/port/` (only the known `SessionAppPort` debt). No `flutter`, `cloud_firestore`, `firebase_*`, `drift`, `data/`, `presentation/`.
- **No cross-module `src`:** `grep -rn "package:[a-z_]*/src/" packages/modules/<m>/lib | grep -v "package:<m>/src/"` must be empty (core's `src` is also off-limits; use `package:core/core.dart`).
- **Data -> presentation:** `grep -rn "presentation" packages/modules/<m>/lib/src/data` must be empty.
- **Presentation -> data:** presentation may import data only for mappers (`data/mapper`); no repositories/providers/services implementations.
- **Public leakage:** `grep -rn "domain/entity" packages/modules/<m>/lib/src/public` must be empty (public models only), and the barrel must not export `domain/`, `data/`, `presentation/`.
- **GetIt:** `grep -rn "GetIt" packages/modules/<m>/lib/src` should hit only `*_di.dart`, `Screen` widgets and legacy files.
- **Hardcoded strings:** new user-facing text in widgets must be in `.arb` files.

Known: the `stepstones_lints` analyzer plugin is for editor feedback only and is not enabled yet, so the script is the source of truth for boundaries. The script tolerates `package:flutter/foundation.dart` in domain and other-module imports in `domain/port/` files (only for the known `SessionAppPort` debt; flag any new one); it reports existing legacy violations in donate, profile, social, stats, chanting and session.

## 3. Layer-specific tests expected

- Domain: unit tests per use case/service with mocked repositories/ports (`test/domain/`).
- Data: repository/provider/mapper tests (`test/data/`), fakes for SDKs.
- Presentation: `bloc_test` for cubits, widget tests for loading/loaded/error (`test/presentation/`).
- Public API: `test/public/`.

Details: `domain-layer`, `data-layer`, `presentation-cubit`.

## 4. Report format

Return concisely: packages checked, commands run with pass/fail, boundary-check findings (file:line), pre-existing failures (separately), and anything not run with the reason.

## 5. Checklist

- [ ] Codegen current and committed (no stale `.freezed.dart`/`.g.dart`/l10n).
- [ ] Format, analyze, tests pass in each changed package.
- [ ] Dependents analyzed when public surface changed.
- [ ] Boundary greps clean.
- [ ] Pre-existing failures reported, not fixed.
