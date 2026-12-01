# Known debt

The baseline of code that breaks a project rule today. It is meant for both humans and agents:
- **Don't copy** these patterns, and don't add new cases.
- **Don't fix** them as a side effect of unrelated work.
- **Do update** this file when you fix one (delete its row) or knowingly add one (add a row and say why).

The boundary script (`support/maintenance_scripts/check_module_boundaries.sh`) currently reports no violations. Its tolerances are listed below.

## Debt

| ID | Where | Rule broken | Notes |
|---|---|---|---|
| D1 | `session/lib/src/domain/port/session_app_port.dart` | Domain stays free of other modules, ports included | `ProfileUpdateResult` exposes `Profile`; the completion views need whole profiles. Fix under discussion: a generic port, or move the profile update out of the session domain. |
| D2 | `check_module_boundaries.sh`, `stepstones_lints` (`domain_import_path_rules.dart`) | Same as D1 | Both still accept other-module imports in `domain/port/`, only for D1. Remove the tolerance once D1 is fixed. |
| D3 | `packages/stepstones_lints` | Boundaries checked while editing | The analyzer plugin exists but isn't enabled; the script is the source of truth. |
| D4 | `practice/chanting/pubspec.yaml` | No unnecessary dependencies | Declares `session` but never imports it; completion goes through core `SessionNavigator`. |
| D5 | `core/lib/src/navigator/chanting_navigator.dart` | No dead code | Empty file, still exported from `core.dart`. |
| D6 | `practice/timer`: `domain/service/timer_service.dart`, `data/service/default_timer_service.dart` | No dead code | Old timer kept "for reference"; not registered in DI but still tested in `test/service/`. |
| D7 | `practice/chanting/lib/src/data/service/chant_asset_downloader.dart` | Rules and state live in the domain; data holds primitives | Mixes download orchestration with cache-entry state through `ChantCacheRepository`. Split as `ChantCacheValidator` already is. |
| D8 | `TimerCubit`, `ChantingCubit` | Cubits use their own freezed state | Use a raw domain entity as state (`Cubit<TimerStateEntity>`). |
| D9 | `TimerCubit` | Cubits don't depend on data; screens start work | Depends on a data mapper, takes `TimerSettings` and starts work in its constructor. |
| D10 | `TimerSettingsHistoryCubit` | Sealed freezed states; no cubit-to-cubit dependencies | `initial()` bound to `_Initial`, `@freezed class`, depends on a repository and on `TimerSettingsCubit`. |
| D11 | `ProfileScreen` | Load in `BlocProvider.create`; decisions in cubits or use cases | Loads in `initState` and signs out through `AuthStateCubit` from its error branch. |
| D12 | `ProfileSettingsScreen` | No dead code | Commented-out `BlocBuilder`. |
| D13 | `profile/lib/src/presentation/view/settings/profile_settings_reset_onboarding.dart` | Widget -> Cubit -> use case | The widget resolves `ResetOnboardingUseCase` through GetIt and calls it directly. |
| D14 | Non-`Screen` widgets resolving cubits through GetIt | GetIt only in DI and `Screen` widgets | `admin_access_gate.dart`, `admin_chant_upload_dialog.dart`, `chanting_settings_view.dart`, `timer_settings_history_sheet.dart`, `timer_settings_view.dart`, `form_builder_profile_image_picker.dart`, `location_prompt_card.dart`, `presence_area.dart`, the stats `*_tab.dart` files; also `timer_routes.dart` and `profile_routes.dart`. |

## Tolerated exceptions

These are intentional, so they aren't scheduled for removal. Don't widen them.

- **`flutter/foundation.dart` in domain:** allowed for freezed entities; the script ignores it.
- **`Default*Navigator`:** may import its own module's `*_routes.dart` from `data/service/`.
- **`FirebaseStatsAuditRepository` (profile):** writes its audit batch straight to Firestore instead of through a CRUD data provider. Add a narrow provider if reuse appears.
- **Widgetbook:** `apps/widgetbook` imports chanting and profile `src/` files to preview internal widgets. These previews are not public API.
- **`core/DefaultScreenSetup`:** uses primary-constructor syntax (`class const X(...)`). Don't introduce it elsewhere unless the file already uses it.
