---
name: presentation-cubit
description: Create or modify the presentation layer of a Stepstones module - Cubits (viewmodels), freezed states, screens, typed go_router routes and cubit DI registration. Use when adding a screen, a cubit/state, a route, or changing how UI talks to use cases, repositories or public APIs.
---

# Presentation layer (Cubit + passive UI)

Flow: `Screen -> Cubit -> UseCase / Service / Repository / PublicApi -> Data`. Widgets render state and forward intent; no business logic.
Related: `domain-layer`, `data-boundary` (public API, mappers), `widgetbook`, `flutter-localization-extraction`.

Reference files (profile module): `src/presentation/viewmodel/delete_profile_cubit.dart` (state, cubit, `Result` handling, `isClosed`), `src/presentation/view/screen/delete_profile_screen.dart` (screen), `src/profile_routes.dart` (routes), `src/profile_di.dart` (DI).

## 1. Layout and visibility

- `src/presentation/view/` (screens in `view/screen/`) and `src/presentation/viewmodel/`: private to the module. Default here.
- `src/public/view/` and `src/public/viewmodel/`: only for widgets/cubits another module or the app shell needs (e.g. `ProfileCubit`).
- Public cubits expose public models only (`src/public/model`), never entities. Private cubits may use entities and the data mappers (`toApi()` / `toDomain()`).
- Never import another module's `src/`.

## 2. State

- freezed `sealed class` with one named factory per state: `initial`, `loading`, `loaded(...)`, `completed`, `error`. Bind each to a public class `<Feature><Name>State` (e.g. `DeleteProfileLoadingState`) so screens can `switch` exhaustively; never to a private `_Initial`.
- Single-shape state (settings-style cubits) is fine: `const factory XState({...}) = _XState;`.
- Prefer `@freezed sealed class` over legacy `@freezed class`. Keep the state in the cubit file unless shared.

## 3. Cubit

- `extends Cubit<State> with LoggerMixin`. `Bloc` only when events help (debounce, transformers).
- Dependencies: `final`, required named constructor params, typed as interfaces (use cases, repositories, ports, `*PublicApi`, core services). Never `GetIt` inside a cubit.
- Skip a use case that would be a one-line pass-through; call the repository/service directly. Orchestration of several dependencies or rules belongs in a use case.
- Every async action: `try/catch (e, stack)` -> `crashlyticsService.recordError(exception:, stackTrace:, reason:)` (`reason` a short sentence) -> emit error state.
- For a call returning `Result`, switch over it: expected failures emit their state without being reported; unknown failures are recorded with their `cause` and the `Err`'s stack trace. Keep the catch-all for bugs (sign-in example: `docs/module_development_guidelines.md#cubits`).
- Never swallow errors or emit raw exception text; localized copy lives in the screen.
- Check `isClosed` before emitting after an `await` on something that can outlive the cubit (streams, timers, long downloads, screen popped mid-call).
- Store `StreamSubscription`s in fields; cancel them in `close()` before `super.close()`.
- One-shot flows that navigate afterwards may take `onComplete` / `onError` callbacks (`ProfileEditCubit`); prefer a terminal state + `BlocListener` in new code.
- Shared hydrated settings cubits: `HydratedCubit` with `fromJson`/`toJson` in `public/viewmodel`.
- No `BuildContext`, widgets or `Navigator`/`GoRouter` in cubits; navigate through a navigator port (`data-platform-services`).
- Methods return `Future<void>`/`void`; state is the only output.

## 4. Screens

- `<Name>Screen` only provides the cubit: `BlocProvider(create: (_) => GetIt.I.get<XCubit>()..load())`; parameters via `GetIt.I.get<X>(param1: ...)` with `registerFactoryParam`. `GetIt` is allowed only here; children use `context.read<XCubit>()`.
- `<Name>ScreenContent` (or private widgets) renders with `BlocBuilder` + exhaustive `switch (state)`. Side effects (navigation, snackbars, dialogs) go in `BlocListener`/`BlocConsumer`, never `builder`. Use `buildWhen`/`BlocSelector` when only a slice matters or the builder is expensive.
- Reuse core widgets: `DefaultScreenSetup` (+ `.loading` / `.error`), `AppErrorDisplay`, `AppLoadingDisplay`. Import `material_ui`, not `material.dart`.
- Strings via `<Module>Localizations.of(context)`; no hardcoded user-facing text (`flutter-localization-extraction`).
- Analytics from the widget: `context.services.analyticsService.logEvent(...)`; in a cubit only for domain-level event tracking.
- Stable `Key`s on screen roots and key interaction points; tests rely on them.
- `build` does no work (no repository calls, parsing, sorting large lists).
- Stateful widgets only for ephemeral UI state (controllers, animations, form keys). `initState` may trigger a load only if the cubit is provided above the screen.

## 5. Routes

Typed `go_router_builder` routes in `<m>_routes.dart`; see `packages/modules/profile/lib/src/profile_routes.dart`.

- One route class per screen; params as typed fields matching the path params (`$extra` only for non-serializable objects).
- Path camelCase with `:param` (`/profileSettings/:profileId`); name UPPER_SNAKE (`PROFILE_SETTINGS`).
- Authenticated screens extend core's `AuthGuardedRouteData`; otherwise `GoRouteData`. Comment why when a route is deliberately unguarded.
- Routes are consumed by the module's navigator (data layer) and the app router via the barrel export.
- Run `dart run build_runner build --delete-conflicting-outputs` in the package after route/state changes.

## 6. DI registration (`<m>_di.dart`)

- Cubits: `registerFactory` (or `registerFactoryParam`), typed with the concrete cubit; dependencies resolved by interface. Singleton only for intentional app-wide state (hydrated settings, auth), documented.
- Register after the use cases/repositories it needs; use one lookup style (`get<T>()` or `GetIt.I.get<T>()`) consistently within the module.

## 7. Testing

- `bloc_test` + `mocktail`; mocks in `test/<m>_mock_definitions.dart`, shared setup in `test/<m>_test_helper.dart`; cubit tests at `test/presentation/viewmodel/<name>_cubit_test.dart`.
- Per cubit method: success sequence, failure sequence with `recordError` verified, and `close()` cancelling subscriptions. Streams via `StreamController` closed in teardown; time via `clock`/`withClock`.
- Widget tests in `test/presentation/view/`: mocked cubits (`BlocProvider.value`, or `MockCubit` + `whenListen`), localization delegates and mocked `Services`; cover loading, loaded and error.
- New screens/widgets get a Widgetbook use case (`widgetbook`). Then `verify-package`.

## 8. Legacy deviations (do not copy)

- `TimerCubit` / `ChantingCubit` use a raw domain entity as state (`Cubit<TimerStateEntity>`); new cubits use their own freezed state that models loading and error.
- `TimerCubit` depends on a data mapper, takes `TimerSettings` and starts work in its constructor; prefer an explicit `start()`/`load()` from the screen.
- `TimerSettingsHistoryCubit` binds `initial()` to `_Initial`, uses `@freezed class`, and depends on a repository and another cubit (`TimerSettingsCubit`). Avoid cubit-to-cubit dependencies; pass values or use a use case.
- `ProfileSettingsScreen` keeps a commented-out `BlocBuilder`; don't leave dead code.
- `ProfileScreen` loads in `initState` and signs out through `AuthStateCubit` from its error branch; load in `BlocProvider.create` and keep such decisions in a cubit or use case.
- `core/DefaultScreenSetup` uses primary-constructor syntax (`class const X(...)`, Dart >= 3.13); don't introduce it in module code unless the file already uses it.
