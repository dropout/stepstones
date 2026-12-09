# AGENTS.md - Contribution Guide for project Stepstones

Stepstones is a Flutter meditation timer app (Dart) built as feature modules following a pragmatic Clean Architecture, backed by Firebase. This is the default cross-agent guide; details live in the linked docs.

## Setup
1. `flutter doctor`
2. `melos bootstrap`
3. `melos run analyze`
4. `melos run test`

- Generated code (`*.g.dart`, `*.freezed.dart`, l10n) is committed; a fresh checkout or worktree needs no codegen.
- New git worktree: `bash support/maintenance_scripts/setup_worktree.sh` copies the Firebase configs from the main checkout and runs pub get (Claude Code worktrees also get them via `.worktreeinclude`).
- Crashlytics collection is disabled in debug builds (`firebase_provider`); debug errors only reach the console.
- Running an app needs the gitignored flavor Firebase configs: `ios/config/<flavor>/GoogleService-Info.plist` and `android/app/src/<flavor>/google-services.json`. Analyze and tests do not.
- Run, build and release commands: [docs/commands.md](docs/commands.md).

## Code generation
- Regenerate only in the package whose annotated sources or `.arb` files changed: `dart run build_runner build --delete-conflicting-outputs` / `flutter gen-l10n`.
- Commit generated files together with their sources.
- On merge conflicts in generated files, take either side and regenerate; never resolve them by hand.
- Workspace-wide (`melos run codegen`, `melos run codegen:l10n`) only after generator version bumps or core changes; `melos run codegen:check` before a PR fails on stale generated files.

## Repository Layout
- `apps/mobile_app/`: mobile app shell; flavor entry points `lib/main_<flavor>.dart`, DI and routes in `lib/bootstrap/`, `integration_test/`.
- `apps/admin_app/`: macOS admin app shell. `apps/widgetbook/`: widget catalog.
- `packages/core/`: shared foundation (app entry point, DI, utilities); depends on no other module.
- `packages/modules/`: feature modules: `auth`, `app_events`, `home`, `profile`, `session`, `social`, `stats`, `support`, `practice/timer`, `practice/chanting`.
- `packages/modules/admin/`: admin-app-only modules (`admin_access`, `admin_chants`, `admin_presence`, `admin_stats`); never a dependency of `mobile_app`.
- `packages/`: shared libraries `chant_schema`, `firebase_provider` (incl. emulator config), `assets`, `bar_chart`, `particle_field`, `stepstones_lints` (boundary lint plugin, not enabled yet).
- `support/firebase/`: per-flavor backend source and config; `staging/rules_test/` tests the security rules.
- `support/maintenance_scripts/`: helper and release scripts. `docs/`: project docs. `ai/`: AI assets.

## Architecture Rules
- Each module has three layers: `domain` (entities, use cases, repository contracts, ports), `data` (implements domain contracts), `presentation` (widgets, cubits).
- Dependency rule: `presentation` and `data` depend on `domain`; `domain` depends on neither and stays free of Flutter UI, Firebase, Drift, routing and DI.
- Call flow: Widget -> Cubit/Bloc -> Use Case / Service -> repository contract, implemented in `data`. Widgets stay declarative; no business logic in them.
- A domain needing another module's capability declares a port (`domain/port/<x>_port.dart`); `data/service/default_<x>_port.dart` adapts the other module's public API to it.
- Cross-module reactions go through core's `AppEventBus`: the domain publishes via its port; an event lives with its publisher, or in `app_events` when a listener sits below the publisher; handlers live in `data/event/` and are started from `mobile_app` after DI registration.
- Prefer Cubit over Bloc for simple flows; use freezed for state and domain models.
- Modules wire their own DI and expose only their public API (the package barrel).
- Higher-level modules may depend on lower-level ones, never the reverse (`profile` -> `auth`, not back). `core` depends on no module.
- Check boundaries after changes: `bash support/maintenance_scripts/check_module_boundaries.sh [module_dir...]` ; known debt and tolerated exceptions are in [docs/known_debt.md](docs/known_debt.md): don't copy them or add new ones.
- Module-specific notes: `apps/mobile_app`, `core`, `auth`, `profile`, `session`, `social`, `stats`, `timer` and `chanting` have their own `AGENTS.md`; read it before changing that package.
- Layer rules: skills `domain-layer`, `data-layer`, `data-boundary`, `presentation-cubit`, `module-scaffold`. New cross-module dependency: check the [module graph](docs/module_dependency_guidelines.md#direct-feature-module-dependencies) and [contract ownership](docs/module_dependency_guidelines.md#where-should-a-contract-live).

## Comments and Output
- Inline comments: one short sentence max, explaining *why*, never restating *what*.
- No conversational fluff, introductions or verbose summaries.

## AI Assets
- `ai/skills/`: workflow skills (`*/SKILL.md`), exposed via the `.claude/skills` symlink. Read the matching skill before applying generic behavior.
- `ai/prompts/`: task prompts (`*.prompt.md`), symlinked as `.github/prompts` for Copilot; multi-package features start with `feature-workflow.prompt.md`.
- `ai/agents/`: function-based roles (`architect`, `module-implementer`, `test-writer`, `reviewer`), symlinked into `.claude/agents/` (Claude Code and VS Code Copilot load both folders); only for multi-package work (`feature-workflow.prompt.md`). Layer knowledge lives in skills.
- `ai/hooks/`: hook scripts (`format_dart.sh` formats each edited Dart file; wired in `.claude/settings.json`).
- New AI assets (skills, prompts, hooks, subagents) go in `ai/` and stay provider-neutral; provider folders (`.claude/`, Copilot) only point to them.

## Multi-agent Guardrails
- One writer per package at a time; parallelism is across packages only.
- An agent writes only inside its assigned package. Cross-package changes go through the architect as contract changes.
- Never edit generated files; regenerate in the owning package and commit the output.
- Every change passes `ai/skills/verify-package` and the `reviewer` role before it is considered done.
