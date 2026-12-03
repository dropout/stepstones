# timer module

Sitting-meditation timer: settings, the running timer with audio cues, and signed-in settings history.

## Dependencies
- Uses: core, auth, profile, social, app_events, all through `domain/port/timer_app_port.dart` (auth session, presence profile, show presence, publish completion); adapted in `data/service/default_timer_app_port.dart`.
- Used by: home, both apps. Completion hands off to session via core `SessionNavigator`.

## Layout
- `public/`: `TimerPublicApi`, `TimerSettings`, `TimerSettingsHistoryRecord`, settings input views, history items, `TimerSettingsCubit`.
- `domain/service/`: `TimerService`, `TimerAudioService` (domain services, not ports), implemented in `data/service/default_*`.
- `src/audio/so_timer_audio_handler.dart`: SoLoud + audio_service background handler.
- Firestore: `profiles/{id}/timerSettingsHistory`.

## Rules
- Elapsed time comes from audio playback position so the timer keeps running in the background; don't switch it to wall-clock timers.
- `TimerSettingsCubit` is a `HydratedCubit`: local settings persist through its JSON, so changes to `TimerSettings` must stay backward compatible.
- `CompleteTimerUseCase` generates the single session ID and, only when signed in, publishes `SessionCompletedEvent` through `TimerAppPort.publishSessionCompleted`; the cubit navigates with the same ID. Profile, session and stats record it from the bus.
- Presence and settings history run after the timer starts and are best-effort: skipped when signed out or `usePresenceFeature` is off, and failures go to Crashlytics without stopping the timer.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`timer_en.arb`, `timer_hu.arb`).
