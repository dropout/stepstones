# profile module

User profiles and settings, profile statistics (streaks, milestones, totals), the profile wizard and settings screens, and reusable profile widgets.

## Dependencies
- Uses: core, auth (via `domain/port/profile_auth_port.dart`), app_events (`SessionCompletedEvent`).
- Used by: session, social, stats, timer, chanting, home, both apps. `Profile` and the exported widgets are widely used; public changes ripple.

## Layout
- `public/`: `ProfilePublicApi`, models (`Profile`, `ProfileSettings`, `ProfileStatsReport`, `ConsecutiveDays`, `MilestoneProgress`), stats views, `ProfileButton`/`ProfileAvatar`/`ProfileImage`, `ProfileCubit`, `LocationPromptCubit`.
- `domain/service/`: `ProfileStatsReportUpdaterService` (streak, completed days, milestone math) and `StatsAuditService`.
- Firestore: `profiles/{id}`, audit entries in `profiles/{id}/statsAudit`, per-session before/after records in `profiles/{id}/sessionStatsChanges/{sessionId}` (create-only; same ID as the session).
- `data/event/session_completed_handler.dart`: `SessionCompletedHandler` listens for `SessionCompletedEvent`, applies it via `ApplySessionToProfileUseCase` and publishes `ProfileStatsUpdatedEvent` (public) only when applied. Started by `GetIt.startProfileEventHandlers()`.

## Rules
- Session totals reach the profile only through `SessionCompletedEvent` on the bus. With `settings.statsEnabled` off, `ApplySessionToProfileUseCase` records nothing (no profile stats, record, audit or `ProfileStatsUpdatedEvent`); the switch covers both recording and showing statistics. Session docs are still saved by session. `FirebaseSessionStatsChangeRepository` reads the profile and record from the cache and writes the updated profile plus the record in one batch; an existing record means already applied. It does not await server confirmation (offline works); commit errors go to Crashlytics.
- The profile document JSON mapping lives in `data/datasource/profile_firestore_codec.dart`; every writer of `profiles/{id}` uses it.
- The handler processes events sequentially, records errors and never throws into the bus.
- Other modules read the record through `ProfilePublicApi.watchSessionStatsChange` (null until applied).
- `StatsAuditService` writes only when `settings.statsAuditEnabled` is set and must never throw.
- Other modules navigate here via core `ProfileNavigator`, not the routes.

## Tests
Stats math lives in `test/domain/service/`; change it together with those tests.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`profile_en.arb`, `profile_hu.arb`).
