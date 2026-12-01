---
name: widgetbook
description: "Create and maintain Flutter Widgetbook use cases in this Stepstones monorepo. Use when adding a Widgetbook use case, previewing a Flutter widget, wiring Widgetbook knobs, mocking GetIt or Bloc dependencies, handling localization, displaying modal bottom sheets, or previewing storage-backed images locally."
license: MIT
---

# Stepstones Widgetbook

Widgetbook lives in `apps/widgetbook`. Use cases are in `lib/use_case/<module>/`, one file each, discovered from `@widgetbook.UseCase` annotations into the generated `lib/main.directories.g.dart`.

## Before editing

1. Read the target widget's constructor and immediate children.
2. Import public widgets from the barrel `package:<module>/<module>.dart`. Only an unexported internal widget is imported from `src/`, with `// ignore_for_file: implementation_imports` at the top.
3. Build fixtures from real constructors (or `Profile.anonymous().copyWith(...)`).
4. Open `lib/main.dart` only when the target needs shared services, theme, localization or a mock not covered here.

Don't open neighboring use cases to rediscover formatting or annotation shape; this skill is the source of truth. Look at another case only for a dependency or interaction pattern not covered here.

## Use case shape

```dart
@widgetbook.UseCase(name: 'Default', type: ExampleWidget, path: '[Module]/public/view/')
Widget buildExampleWidget(BuildContext context) {
  final value = context.knobs.int.slider(label: 'Value', initialValue: 10, min: 0, max: 100);
  return Center(child: ExampleWidget(value: value));
}
```

- Imports: `material_ui`, the module, `widgetbook`, and `widgetbook_annotation` `as widgetbook`.
- `path` builds the navigation tree: `[Module]/public/view/...` for public widgets, `[Module]/internal/view/...` for internal ones; keep the category and module capitalization consistent.
- Knobs only for meaningful visual states, with designer-friendly labels, sensible initial values and bounded slider ranges.
- Bound the preview (`Center`, `Padding`, constraints) when the widget needs a stable size; `SingleChildScrollView` for tall screens or knob-dependent content.

## Fixtures

- Deterministic values; real public (freezed) models with only visible fields overridden. No fakes or test-only fixture dependencies.
- Profile views: `Profile.anonymous().copyWith(...)` with a stable `id`, and a non-empty `ProfileStatsReport` for statistics; add a `Show stats` knob when the widget has a stats branch.
- Profile image/avatar: deterministic `profileId`; image via `ImageProvider` (see Storage-backed images).
- `Session`: deterministic `startTime`, `endTime`, `duration` and `SessionType`.
- Internal list/grid items (e.g. history items) may be imported from `src/`, but keep the fixture model public.
- White completion-screen content: wrap in a dark `ColoredBox` to match app contrast.
- Disable optional presence/stats branches unless the case is about them.

## Localization and theme

`Widgetbook.material` in `lib/main.dart` sets the theme and a `LocalizationAddon`. When a previewed module's localizations are missing, add its `...<M>Localizations.localizationsDelegates` there. A use case normally inherits this; avoid wrapping it in a second `MaterialApp`, which hides the inherited localization and theme, unless it needs its own navigator (modals below).

## Modal bottom sheets

Framework-created modal chrome is outside the addon's `Localizations`, so a child `Localizations.override` is not enough. For a faithful modal preview, follow `lib/use_case/timer/sound_input_view_use_case.dart`:

- Local `MaterialApp` with the needed delegates and `DesignSpec().themeData`.
- Open after the first frame (`addPostFrameCallback`) and return early if `Navigator.of(context).canPop()`, so hot reload doesn't stack sheets.
- Match `DefaultOverlayService` (core): `isScrollControlled: true`, transparent background, `RoundedRectangleBorder(borderRadius: BorderRadius.zero)`, `enableDrag: false` where production uses it; but `useRootNavigator: false` so the sheet uses the local navigator.

Use a bottom-aligned static widget instead only when the case shows layout without animation or scrim.

## Mocking GetIt and Bloc dependencies

- A `BlocProvider` does not intercept a widget that calls `GetIt.I.get<C>()` itself; override the GetIt registration instead.
- Register such mock factories once at startup (called from `main()`), not in the use-case builder, to avoid registration churn on rebuild and hot reload. Unregister first if registered, then `registerFactory` a fresh `MockCubit` with `whenListen` and stubbed methods. Example: `configureOnboardingWizardUseCase()` in `lib/use_case/profile/onboarding_wizard_screen_use_case.dart`.
- Cubits read from the widget tree: `MockCubit` + `BlocProvider.value` / `MultiBlocProvider`. Stub state and every callback the preview triggers. Don't close a shared mock manually; the provider owns factory-created instances.
- Presence: wrap in `FakePresenceScope` (`lib/fake_presence_scope.dart`, knobs via `FakePresenceOptions.fromKnobs`), which registers the real social module with a fake data provider. See `use_case/social/presence_area_use_case.dart`.

## Storage-backed images

`ResourceResolver.resolveStoragePath` returns a URL that `AppCachedNetworkImage` loads through `CachedNetworkImageProvider`, so an asset key returned from the resolver is still fetched as a network URL. The Widgetbook services mock (`configureServicesForUseCase()` in `main.dart`) returns `Assets.avatarPlaceholder`: fine for placeholder states, not a loadable image.

To show a real image, pass an `ImageProvider` through the widget's image-provider parameter (e.g. `profileImageProvider: AssetImage('assets/images/avatar.jpg')`; `AppCachedNetworkImage.imageProvider` takes precedence over the resolver). Keep the production resolver path unchanged and don't invent `asset://` storage paths.

## Validation

1. `flutter analyze` the changed file.
2. In `apps/widgetbook`: `dart run build_runner build` after adding/removing use cases or editing annotations in `main.dart`; commit the regenerated `main.directories.g.dart`.
3. If generation fails on stale outputs in another package, report it and run `flutter analyze` separately; don't hand-edit generated files.
