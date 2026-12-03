# chanting module

Builds a chant playlist, caches chant audio and lyrics locally, plays them with synchronized lyrics, and reports completed sessions. Details: [README.md](README.md).

## Dependencies
- Uses: core, `chant_schema`, and auth, profile, social, app_events through `domain/port/chanting_app_port.dart`, adapted in `data/service/default_chanting_app_port.dart`. The `session` pubspec dependency is currently unused in code; completion goes through core `SessionNavigator`.
- Used by: home, both apps. admin_chants manages the same `chants` collection.

## Layout
- `public/`: `ChantingPublicApi` (`loadChants`, `chantsStream`, `clearCachedChants`), chant models, `ChantingSettings`, settings views, `ChantingSettingsCubit`.
- `domain/service/`: cache validator and cache services, `ChantingAudioService`, `LyricsService`.
- Data: Firestore `chants` metadata, Firebase Storage assets, Drift cache metadata (`src/drift/`), files under `chant_cache` in app documents.
- `src/audio/`: SoLoud handler split into playlist manager, resource manager and playback reporter.

## Rules
- Cache validity = entry validity + version + file exists + hash/size when given; validate downloads before marking them complete.
- Cache work is deduplicated by chant ID, but prepared resources keep playlist order and repeats.
- Clearing the cache removes files only; Drift entries are rechecked against the filesystem on reuse.
- A newer track selection supersedes pending lyrics loads.
- Leaving the player must not start audio later: `StartChantingUseCase` checks `isCancelled` before each audio step, and the handler's `stop()` abandons a setup or track load still in flight.
- `CompleteChantingUseCase` generates the single session ID and, only when signed in, publishes `SessionCompletedEvent` (with `completedChantIds`) through `ChantingAppPort.publishSessionCompleted`; playlist completion and `finishEarly` both go through it.
- Presence is best-effort: skipped when signed out or `usePresenceFeature` is off, and a failure is logged without stopping playback.
- Widgetbook previews of internal widgets are a documented exception, not public API.

## Codegen
freezed, json_serializable, drift_dev, go_router_builder, l10n (`chanting_en.arb`, `chanting_hu.arb`). Drift schema changes need a migration.
