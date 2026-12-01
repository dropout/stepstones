# social module

Practice presence: records who is practicing now and shows them in a screen, list, table or area.

## Dependencies
- Uses: core; profile only in `public/` (`SocialProfile`, `PresenceListItem`).
- Used by: timer, chanting, session, both apps. Timer and chanting publish presence through `SocialPublicApi`.

## Layout
- `public/`: `SocialPublicApi`, `Presence`, `SocialProfile`, presence views, `PresenceCubit`.
- Use cases: `ShowPresence`, `QueryPresence`. No ports.
- Firestore: top-level `presence` collection (also read by admin_presence).
- `src/testing/`: shared test fakes.

## Query behavior
Defaults to a three-hour window and limit 20. With a location, results within `rangeInKm` are ordered by distance, falling back to recent presence when none match. Paging via `lastDocumentId`; `ownProfileId` excludes the caller.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`social_en.arb`, `social_hu.arb`).
