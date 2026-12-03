---
name: data-persistence
description: "Implement persistence in a Stepstones module's data layer: DataProvider interfaces and Firebase/Drift/Storage implementations, repository implementations of domain repository interfaces, freezed/JSON serialization, preferCache and stream behavior, and DocumentNotFoundException handling. Use when adding or changing a data provider, a repository implementation, Firestore queries, Drift table access, or stored entity shape."
license: MIT
---

# Stepstones Data Persistence

Read `data-layer` first. Covers `data/datasource/` and `data/repository/`.

`XRepository` (domain interface) <- `DefaultXRepository` (thin, delegates) -> `XDataProvider` (module-private interface) <- `FirebaseXDataProvider`.

Reference (`packages/modules/profile/lib/src/`): `data/datasource/profile_data_provider.dart`, `data/datasource/firebase_profile_data_provider.dart`, `data/repository/default_profile_repository.dart`, DI in `profile_di.dart`.

## DataProvider

- `abstract interface class XDataProvider implements DataProvider<XEntity>` (core: `create/read/readStream/update/delete/exists`) plus only module-specific queries (`query({int limit})`, `queryStream`, `queryAll({bool preferCache})`).
- Never exported from the barrel. Returns entities only: never `DocumentSnapshot`, Drift rows or public models.

## Firebase provider

- `FirebaseXDataProvider extends FirebaseDataProvider<XEntity> implements XDataProvider`; passes `collection(...).withConverter<XEntity>(fromFirestore: (s, _) => fromFireStore(s, XEntity.fromJson), toFirestore: (e, _) => e.toFireStore())` to `super`.
- The entity `implements SerializableEntity` (core) so `toFireStore()` exists.
- Queries: a private `_buildQuery(...)` on `collectionRef`, run with `buildListFromQuery(query, preferCache: ...)` / `buildStreamFromQuery(query)`.
- Sub-collections take the parent id as a constructor parameter (`FirebaseTimerSettingsHistoryDataProvider(fireStore, profileId)`).
- Missing documents throw core's `DocumentNotFoundException`; catch it only where "not found" has business meaning (create-or-update).
- `preferCache: true` reads the Firestore cache first; `filterCached: true` on streams drops cache-only snapshots. Pass both through unchanged from repository to provider.

## Serialization

- freezed/json_serializable on the entity with core converters (`DateTimeConverter`, `DurationConverter`, ...); no hand-written DTO unless the stored shape differs.
- When renaming or adding a field, check the Firebase functions in `support/firebase/` that write the same documents; some records are created server-side.
- Storage-specific fields are converted at the write site with a one-line why (`FirebaseStatsAuditRepository` writes `expireAt` as a Firestore `Timestamp` for TTL).

## Repository implementation

- Standard: `DefaultXRepository extends CrudRepositoryOps<XEntity> implements XRepository`, `required this.xDataProvider` and `: super(xDataProvider)`; add only the query delegations the interface declares.
- Logic beyond delegation (create-or-increment, batching, merging local and remote) only for storage mechanics; business rules go to the domain.
- Providers come through the constructor, never constructed in methods. A provider whose path depends on runtime data is built by an injected factory: `DefaultTimerSettingsHistoryRepository` calls `providerFactory(profileId)` per call.
- Intentional exceptions: `FirebaseStatsAuditRepository` and `FirebaseSessionStatsChangeRepository` write batches straight to Firestore behind the domain interface, since CRUD providers can't write several documents atomically. Introduce a narrow provider if reuse or substitution becomes necessary; document any new exception in `docs/known_debt.md`.
- Multi-document batch: the repository uses Firestore directly; the business rule comes in as a domain callback (`applySession(profileId, sessionId, ProfileEntity Function(ProfileEntity) apply)`), so the repository only reads, batches and writes. Reuse the document's JSON codec (`profile_firestore_codec.dart`) instead of copying the mapping.
- Offline-capable batches read from the cache and don't await the server commit; record a rejected commit to Crashlytics from the commit future.
- Create-only documents (records, audits) are enforced in `firestore.rules` (create and read only, excluded from generic subcollection rules), with rules tests; the client-side existence check only avoids a doomed write.

## Drift

- Tables and database in `src/drift/`; `DriftXDataProvider implements XDataProvider` (`chanting`'s `drift_chant_cache_data_provider.dart`). Schema changes need a migration.
- Rows are data-layer types: map with `toDomain()` / `toRow()` extensions (`data-boundary`) before leaving the repository.
- `clock.now()`, not `DateTime.now()`.

## Firebase Storage

Use core's `StorageDataProvider` (`uploadFile`, `downloadFile`, `getDownloadURL`, `deleteFile`, `deleteFolder`) and `StorageRepository`; never `FirebaseStorage` directly.

## Faker extensions

`datasource/faker_*_extension.dart` (`extension on Faker`) builds fixtures for tests and Widgetbook; update it when an entity or public model gains a required field.

## DI

Providers and repositories are `registerLazySingleton` by interface type (see `profile_di.dart`); a runtime-path provider is registered as a factory typedef (`registerLazySingleton<TimerSettingsHistoryDataProviderFactory>` in `timer_di.dart`) and injected into the repository.

## Testing

- Repository: mock the provider interface; assert delegation and create-or-update branches.
- Provider: the emulator configuration in `packages/firebase_provider/`; don't mock `Query`.
- Serialization: `toJson`/`fromJson` round trip for every stored entity.
