# profile module

User profiles and settings, profile statistics (streaks, milestones, totals), the profile wizard and settings screens, and reusable profile widgets.

## Dependencies
- Uses: core, auth (via `domain/port/profile_auth_port.dart`).
- Used by: session, social, stats, timer, chanting, home, both apps. `Profile` and the exported widgets are widely used; public changes ripple.

## Layout
- `public/`: `ProfilePublicApi`, models (`Profile`, `ProfileSettings`, `ProfileStatsReport`, `ConsecutiveDays`, `MilestoneProgress`), stats views, `ProfileButton`/`ProfileAvatar`/`ProfileImage`, `ProfileCubit`, `LocationPromptCubit`.
- `domain/service/`: `ProfileStatsReportUpdaterService` (streak, completed days, milestone math) and `StatsAuditService`.
- Firestore: `profiles/{id}`, audit entries in `profiles/{id}/statsAudit`.

## Rules
- Session totals reach the profile only through `ProfilePublicApi.updateProfileStatsWithSession`, called by session.
- `StatsAuditService` writes only when `settings.statsAuditEnabled` is set and must never throw.
- Other modules navigate here via core `ProfileNavigator`, not the routes.

## Tests
Stats math lives in `test/domain/service/`; change it together with those tests.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`profile_en.arb`, `profile_hu.arb`).
