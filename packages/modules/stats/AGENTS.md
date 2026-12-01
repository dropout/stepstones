# stats module

Stores and shows a user's practice over time: session counts and minutes bucketed by day, week, month and year, plus the profile stats screen and charts.

## Dependencies
- Uses: core, profile (via `domain/port/stats_profile_port.dart`; presentation also uses profile widgets), `bar_chart`.
- Used by: session (logs stats on completion), both apps.

## Layout
- `public/`: `StatsPublicApi`, `StatsGranularity`, `StatsBucket`, `StatsInterval`, `StatsSession`, `DayDetails`, `CalculatedStats` (totals and averages from buckets).
- Use cases: `LogSessionStats`, `QuerySessionStats`.
- Firestore: `profiles/{id}/{days,weeks,months,years}` buckets (named after the granularity enum) and `profiles/{id}/day_details`; `FirebaseStatsDataProviderFactory` picks the bucket collection.
- Presentation: `ProfileStatsScreen` with day/week/month/year tabs and `bar_chart_page/`.

## Rules
- Buckets are queried by `startDate` range.
- The stats screen needs the app-provided `ProfileCubit`.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`stats_en.arb`, `stats_hu.arb`).
