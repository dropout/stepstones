# core

Shared foundation used by every module and app; it depends on no feature module (only `assets`, `firebase_provider`).

## What lives here
- Cross-module navigation contracts: `src/navigator/<x>_navigator.dart`. Each owning module implements its own in `data/service/default_<x>_navigator.dart`; modules navigate to each other only through these. `chanting_navigator.dart` is an empty placeholder.
- `Services` (`src/util/services.dart`): the UI-facing service container read via `context.services`.
- Service interfaces in `src/service/`, implementations in `src/infrastructure/{firebase,platform}/`.
- Shared base types: `DataProvider`/`FirebaseDataProvider`, `CrudRepository`, JSON converters, `Location`/`LatLng`, `SessionType`, `Sound`, `SharedPreferencesKey`, `Result`, `LoggerMixin`.
- Shared UI kit in `src/presentation/view/` (`App*` widgets, dialogs, inputs, transitions) and `AuthStateCubit`/`RemoteSettingsCubit`.
- Test helpers in `src/testing/` (mocks, go_router mock); `testing.dart` exports `setTestViewport` and the fake image cache manager for widget tests.

## City search
`FirebaseFunctionsService` calls the `call-citysearch` and `call-getcitylocation` callables (source: `support/firebase/staging/functions/src/call/`). citysearch returns an empty list for an empty query or no matches, `invalid-argument` for a non-string query, and a sanitized `internal` error when Places fails (details only in Cloud Functions logs). The client records failures to Crashlytics and rethrows so the selector shows its error state.

## Rules
- Public files are exported from `core.dart` (test-only helpers from `testing.dart`); keep the barrels in sync when adding files.
- Add here only what two or more modules need; a feature-specific type belongs in its module.
- Changes ripple to every package: run `melos run analyze` and `melos run test`, not just this package.

## Codegen
freezed, json_serializable, l10n (`core_en.arb`, `core_hu.arb`).
