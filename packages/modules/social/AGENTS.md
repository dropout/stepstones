# social module

Practice presence: records who is practicing now and shows them in a screen, list, table or area.

## Dependencies
- Uses: core; profile only in `public/` (`SocialProfile`, `PresenceListItem`).
- Used by: timer, chanting, session, both apps. Timer and chanting publish presence through `SocialPublicApi`.

## Layout
- `public/`: `SocialPublicApi`, `Presence`, `SocialProfile`, presence views, `PresenceCubit`.
- Use cases: `ShowPresence`, `QueryPresence`. Port: `SocialAppPort` (application features the domain needs, e.g. presence retention from the `presence_retention_hours` Remote Config key; adapter `DefaultSocialAppPort`).
- Firestore: top-level `presence` collection (also read by admin_presence). `PresenceEntity.expireAt` (`startedAt` + `ShowPresenceUseCase.retention`: the remote value clamped to 3-24h, default 24h) is stored as a Timestamp for the TTL policy; rules require it within that range, allow owner-only writes and limit non-admin reads to entries started within ~3h.
- `src/testing/`: shared test fakes.

## Query behavior
Defaults to a three-hour window and limit 20. With a location, results within `rangeInKm` are ordered by distance, falling back to recent presence when none match. Paging via `lastDocumentId`; `ownProfileId` excludes the caller.

## Codegen
freezed, json_serializable, go_router_builder, l10n (`social_en.arb`, `social_hu.arb`).
