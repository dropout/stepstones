# session module

Records completed sitting and chanting sessions: the completion screen, session history, and fan-out to profile totals, stats and Mindful Minutes.

## Dependencies
- Uses: core, profile and stats via `domain/port/session_app_port.dart` (adapted in `data/service/default_session_app_port.dart`); social only in `public/view/signed_in_completed_view.dart`.
- Used by: chanting, both apps; timer reaches it only through core `SessionNavigator`.

## Layout
- `public/`: `SessionPublicApi`, `Session`, `UpdateProfileStatsResult`, completion views (`SignedInCompletedView`, `SignedOutCompletedView`, `SessionResult`), `SessionHistoryList`.
- Use cases: `UpdateProfileWithSession`, `SaveSessionStats`.
- Firestore: `profiles/{id}/sessions/{sessionId}`; IDs come from the `id_generators` collection.

## Completion flow
`SessionCompletedCubit` -> create session doc -> `updateProfileStatsWithSession` (profile) -> `logSessionStats` (stats) -> Mindful Minutes only when authorized. `SessionPublicApi.saveSession` persists the record only and skips this flow.

## Known debt
D1 in `docs/known_debt.md`: `SessionAppPort` still imports `package:profile` (`Profile` in `ProfileUpdateResult`); the fix is under discussion. Don't add more foreign types to the port.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`session_en.arb`, `session_hu.arb`).
