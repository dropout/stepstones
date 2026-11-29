# AGENTS.md - Contribution Guide for project Stepstones

## Scope
Stepstones is a Flutter meditation timer app (Dart) using layered architecture and Firebase.
Use this file as the default cross-agent guide. Keep instructions concise and link to docs for details.

## Critical Setup Pitfalls
- The app will not run without platform specific flavor Firebase config files.
- Keep config files in flavor folders:
	- iOS: `ios/config/<flavor>/GoogleService-Info.plist`
	- Android: `android/app/src/<flavor>/google-services.json`

## Initial setup
Run these first when working in a fresh environment:
1. Check if Flutter is available and healthy: `flutter doctor`
2. Install workspace dependencies and link packages: `melos bootstrap`
3. Static checks: `melos run analyze`
4. Run tests: `melos run test`

Generated code (`*.g.dart`, `*.freezed.dart`, l10n) is committed, so a fresh checkout or worktree needs no codegen.

In a new git worktree, run `bash support/maintenance_scripts/setup_worktree.sh` to copy the Firebase configs from the main checkout and resolve packages (Claude Code worktrees also get the configs via `.worktreeinclude`).

## Code generation
- Regenerate only in the package whose annotated sources or `.arb` files changed: `dart run build_runner build --delete-conflicting-outputs` / `flutter gen-l10n`.
- Commit generated files together with their sources.
- On merge conflicts in generated files, take either side and regenerate; never resolve them by hand.
- Workspace-wide (`melos run codegen`, `melos run codegen:l10n`) only after generator version bumps or core changes; `melos run codegen:check` before a PR fails on stale generated files.

## Run and Build
For running and building commands look at the commands documentation: [`docs/commands.md`](docs/commands.md)

## Repository Layout
- `apps/mobile_app/`: Mobile app shell.
- `apps/mobile_app/lib/bootstrap/`: Initialization and bootstrap code for the app.
- `apps/mobile_app/lib/main_<flavor_name>.dart`: Mobile app entry point for each flavor.
- `apps/mobile_app/integration_test/`: Integration tests.
- `apps/admin_app/`: macOS admin app shell (chants, presence, global stats); flavor entry points `lib/main_<flavor>.dart`.
- `packages/modules/admin/`: Admin-only feature modules; never a dependency of `mobile_app`.
- `packages/modules/admin/admin_access/`: Sign-in and admin-claim gate for the admin app.
- `packages/modules/admin/admin_chants/`: Chant catalog management (list, rename, reorder, upload, replace assets) for the admin app.
- `packages/modules/admin/admin_presence/`: Live overview of recent practice starts for the admin app.
- `packages/modules/admin/admin_stats/`: Global practice statistics dashboard for the admin app.
- `packages/core/`: Core module, including app entry point, dependency injection, and shared utilities.
- `packages/modules/`: Feature modules, each with its own layers.
- `packages/modules/auth/`: Authentication feature module.
- `packages/modules/donate/`: Donation feature module.
- `packages/modules/profile/`: Profile feature module.
- `packages/modules/stats/`: Stats feature module.
- `packages/modules/practice/timer/`: Timer feature module.
- `packages/modules/practice/chanting/`: Chanting feature module.
- `packages/modules/session/`: Session feature module.
- `packages/chant_schema/`: Shared chant catalog schema (Firestore document, asset names and Storage paths) used by `chanting` and `admin_chants`.
- `packages/firebase_provider/`: Firebase SDK provider module for the app with emulator configuration code.
- `packages/bar_chart/`: Bar chart widget module for the app.
- `packages/particle_field/`: Particle field widget module for the app.
- `packages/stepstones_lints/`: Analyzer plugin with module boundary rules for editor feedback (not enabled yet).
- `packages/*/lib/l10n/`: localization resources for the modules.
- `packages/*/test/`: Unit tests.
- `docs/`: Project-wide documentation.
- `ai/`: Agents, Skills, Prompts for AI augmented development.
- `support/firebase/`: Flavor specific Firebase backend source code and configuration.
- `support/firebase/staging/rules_test/`: Emulator tests for the Firestore and Storage security rules.
- `support/maintenance_scripts`: Maintenance and helper scripts.

## Architecture Rules
- Required data flow: Widget -> Cubit/Bloc -> Use Case / Service -> Data Layer.
- Keep dependency direction downward: upper layers depend on interfaces, not concrete implementations.
- Keep business logic out of widgets; widgets should remain declarative.
- Prefer Cubit over Bloc for simple state flows.
- Use freezed for immutable state and domain models.
- Check boundaries after changes: `bash support/maintenance_scripts/check_module_boundaries.sh [module_dir...]` (existing legacy violations are known; don't add new ones).

## Module Guidelines
- Modules are following a simplified version of Clean Architecture principles.
- Each module handles its own service configuration and dependencies internally.
- Modules are expected to encapsulate their internal logic and expose only necessary interfaces to other modules in a form of a public API layer.
- Hierarchy between modules: 
	- Higher-level modules can depend on lower-level modules, but not vice versa. (For example, the `profile` module can depend on the `auth` module, but the `auth` module should not depend on the `profile` module.)
	- Core modules should not depend on any other modules and provide foundational services and utilities for the rest of the project.

## Commenting & Verbosity Rules
- Keep all inline code comments extremely short and concise (maximum one sentence).
- Explain *why* complex logic exists, never restate *what* the code visibly does.
- Avoid conversational fluff, introductions, or verbose summaries in all outputs.

## Project-Specific Expectations


## AI Directory and Agent Customizations
- Project-specific AI assets live in `ai/`.
- Agents should inspect this folder early when starting work in this repository.

### Current layout
- `ai/skills/`: reusable workflow skills (`*/SKILL.md`) and skill references.
- `ai/prompts/`: reusable task prompts (`*.prompt.md`). Multi-package features start with `ai/prompts/feature-workflow.prompt.md`.
- `ai/hooks/`: agent hook scripts (`format_dart.sh` formats each edited Dart file; wired in `.claude/settings.json`).
- `ai/agents/`: role definitions (`architect`, `module-implementer`, `test-writer`, `reviewer`). Roles are function-based, not layer-based; layer knowledge lives in skills.

### Multi-agent guardrails
- One writer per package at a time; parallelism is across packages only.
- An agent writes only inside its assigned package. Cross-package changes go through the architect as contract changes.
- Never edit generated files (`*.g.dart`, `*.freezed.dart`, generated l10n); regenerate in the owning package and commit the output.
- Every change passes `ai/skills/verify-package` and the `reviewer` role before it is considered done.
- Keep AI assets provider-neutral in `ai/`; provider wrappers (Claude, Copilot) only point to them.

### Usage guidance for agents (Copilot, Claude, Antigravity, or other coding agents):
- Prefer matching project skills before applying generic behavior.
- When a task matches a skill description, read that skill's `SKILL.md` and follow it.
- For focused one-off tasks, check `ai/prompts/` for an existing prompt template before creating a new one.
- If a requested customization type is not present (for example hooks or subagents), propose creating it under `ai/` instead of scattering files.
- Keep new AI assets in this folder so future agents can discover and reuse them consistently.

## Feature Work Checklist


## Testing Expectations


## Source of Truth and References
- Project overview: [README.md](README.md)
- Commands for running and building: [docs/commands.md](docs/commands.md)
- Architecture overview: [docs/architecture_overview.md](docs/architecture_overview.md)
- Module development guidelines: [docs/module_development_guidelines.md](docs/module_development_guidelines.md)
- Module dependency guidelines: [docs/module_dependency_guidelines.md](docs/module_dependency_guidelines.md)
