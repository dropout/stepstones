---
name: module-scaffold
description: Create a new feature module (package) in the Stepstones monorepo and wire it into the workspace, app DI, router, localization and Widgetbook. Use when adding a new module under packages/modules or a new top-level package.
---

# Module scaffold

First confirm the module is justified and where it sits in the hierarchy (graph: `docs/module_dependency_guidelines.md#direct-feature-module-dependencies`): it may depend only on lower-level modules, with no cycles. Layer details: `domain-layer`, `data-layer`, `presentation-cubit`.

## 1. Folder layout

Copy the structure of `packages/modules/profile` (full tree: `docs/module_development_guidelines.md#package-structure`); practice sub-modules go under `packages/modules/practice/<name>`. Create only the folders you need now. Besides `lib/` and `test/` (`<m>_mock_definitions.dart`, `<m>_test_helper.dart`, then `domain/`, `data/`, `presentation/`, `public/`), the package has `pubspec.yaml`, `analysis_options.yaml`, `l10n.yaml`, `README.md`, `CHANGELOG.md`, `LICENSE`.

## 2. pubspec.yaml, analysis_options.yaml, l10n.yaml

Copy from `profile` and rename. Keep `resolution: workspace`, `publish_to: none`, `version: 0.0.1`, `sdk: ^3.13.1`. List only dependencies actually used:
- Runtime: `flutter`, `intl`, `core: ^0.0.1`, `get_it`, `flutter_bloc`, `freezed_annotation`, `json_annotation`; `flutter_localizations` if l10n, `material_ui` if UI, `go_router` + `go_router_builder` if routes.
- Dev: `flutter_test`, `flutter_lints`, `build_runner`, `freezed`, `json_serializable`, `bloc_test`, `mocktail`.
- Another module (`auth: ^0.0.1`) only if it is lower in the hierarchy.

`l10n.yaml`: `arb-dir: lib/l10n`, `template-arb-file: <m>_en.arb`, `output-localization-file: <m>_localizations.dart`, `output-class: <M>Localizations`, `nullable-getter: false`. Keep `.arb` keys identical in `<m>_en.arb` and `<m>_hu.arb`.

## 3. Barrel `lib/<m>.dart`

Export only `l10n/<m>_localizations.dart`, `src/<m>_di.dart`, `src/<m>_routes.dart` and `src/public/**`; never `domain/`, `data/` or `presentation/`.

## 4. DI skeleton

`src/<m>_di.dart`: `extension <M>ModuleDependencyInjection on GetIt { void register<M>ModuleDependencies() {...} }`. Section order and registration styles: `data-layer` (DI wiring) and `presentation-cubit`.

## 5. Wire the module in (all required)

1. Root `pubspec.yaml` `workspace:` list: add the package path.
2. `apps/mobile_app/pubspec.yaml`: add `<m>: ^0.0.1`.
3. `apps/mobile_app/lib/bootstrap/app_di.dart`: import `package:<m>/<m>.dart` and call `register<M>ModuleDependencies()` after every module it depends on (current order: `apps/mobile_app/AGENTS.md`).
4. `apps/mobile_app/lib/bootstrap/initializer.dart`: add `...$<m>Routes` to `GoRouter.routes` (if routes exist).
5. `apps/mobile_app/lib/app.dart`: add `<M>Localizations.delegate` to `localizationsDelegates` (if l10n exists).
6. `apps/widgetbook/pubspec.yaml`: add the dependency if the module has widgets to document (delegates: `widgetbook` skill).
7. Root `AGENTS.md` repository layout: add the module.

Don't skip a step silently: a missing delegate or DI call fails only at runtime.

## 6. Bootstrap and verify

`melos bootstrap` (resolves the workspace), then in the package `dart run build_runner build --delete-conflicting-outputs` and `flutter gen-l10n`, and commit the generated files. Then `verify-package`, including `check_module_boundaries.sh packages/modules/<m>` (must be clean) and analyze of `apps/mobile_app`, since step 5 touches it.
