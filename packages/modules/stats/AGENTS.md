# stats module

Stores and shows a user's practice over time: session counts and minutes bucketed by day, week, month and year, plus the profile stats screen and charts.

## Dependencies
- Uses: core, profile (data: `ProfileStatsUpdatedEvent` from its barrel; presentation also uses profile widgets), `bar_chart`.
- Used by: both apps; session no longer depends on stats.

## Layout
- `public/`: `StatsPublicApi`, `StatsGranularity`, `StatsBucket`, `StatsInterval`, `StatsSession`, `DayDetails`, `CalculatedStats` (totals and averages from buckets).
- Use cases: `LogSessionStats` (takes the streak as `consecutiveDaysCount`), `QuerySessionStats`.
- `data/event/ProfileStatsUpdatedHandler` (`AppEventHandler`): listens to profile's `ProfileStatsUpdatedEvent` (so it runs after profile applied the session), maps the session (same id as the session doc) and calls `LogSessionStats` with `change.after.consecutiveDays.current`. Sequential; errors go to Crashlytics. Started by the app via `startStatsEventHandlers()` on the DI extension.
- `StatsPublicApi` only exposes `queryBuckets`; `logSessionStats` and `StatsProfilePort` were removed.
- Firestore: `profiles/{id}/{days,weeks,months,years}` buckets (named after the granularity enum) and `profiles/{id}/day_details`; `FirebaseStatsDataProviderFactory` picks the bucket collection.
- Presentation: `ProfileStatsScreen` with day/week/month/year tabs and `bar_chart_page/`.

## Rules
- Buckets are queried by `startDate` range.
- The stats screen needs the app-provided `ProfileCubit`.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`stats_en.arb`, `stats_hu.arb`).
