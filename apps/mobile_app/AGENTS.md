# mobile_app

The composition root: flavor entry points, startup, DI order, the combined router and the root widget. Feature logic belongs in modules, not here.

## Flavors
- Entry points `lib/main_{dev,test,staging,prod}.dart`; dev and test call `useEmulator()`, staging and prod use their Firebase projects. The iOS scheme for `test` is `qa`.
- Minimum platforms: iOS 15.6, Android API 26 (`minSdk`). Check new plugins against both.

## Startup (`lib/bootstrap/initializer.dart`)
Order matters; later steps depend on earlier ones:
1. HydratedBloc storage in the app documents directory.
2. `SoLoud.instance.init()`, then `AudioService.init` with `DefaultAppAudioHandler` (`lib/audio/`) wrapping the timer and chanting handlers; then `AudioSession` configuration.
3. `GoRouter` from the modules' `$<x>Routes`.
4. GetIt: `FirebaseProvider`, `GoRouter`, `AppAudioHandler`, then `registerDependencies()` in `lib/bootstrap/app_di.dart`.
5. Shader preloading, remote settings defaults and fetch, initial auth session.

## DI order (`app_di.dart`)
core -> auth -> profile -> social -> session -> stats -> timer -> chanting -> home -> support. A new module registers after everything it resolves at registration time.

After all registrations, `registerDependencies()` starts the app event bus handlers (`startSessionEventHandlers()`, `startProfileEventHandlers()`, `startStatsEventHandlers()`) before any UI runs; a handler that is never started misses events silently.
Then `startSupportModule()` configures RevenueCat with the flavor's `SupportConfigs` key and links purchases to the signed-in account; an empty key keeps purchases off.

## Integration tests
`integration_test/` uses journeys + robots; signed-in journeys log in with a test account. Run from `apps/mobile_app`: `flutter test integration_test/<file>.dart --flavor <flavor> --dart-define=IS_TEST=true --dart-define=TEST_USER_EMAIL=<email> --dart-define=TEST_USER_PASSWORD=<password>`.
