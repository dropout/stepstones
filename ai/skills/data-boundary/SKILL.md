---
name: data-boundary
description: "Implement the module boundary in a Stepstones data layer: `Default*PublicApi` classes that expose a module to others, `Default*Port` adapters that consume other modules' public APIs, and the extension-method mappers (entity <-> public model, entity <-> Drift row, SDK type -> entity). Use when adding a public API method, a public model, a port adapter, or any `*_mapper.dart`."
license: MIT
---

# Stepstones Data Boundary

Read `data-layer` first. Outbound: `<Module>PublicApi` (interface in `public/api`) implemented by `data/service/Default<Module>PublicApi`. Inbound: `<X>Port` (declared in `domain/port`, see `domain-layer`) implemented by `data/service/Default<X>Port`, which calls other modules' public APIs. Mappers serve both.

## Public API (outbound)

- Interface `src/public/api/<module>_public_api.dart`, exported from the barrel; implementation `src/data/service/default_<module>_public_api.dart`.
- Public models in `src/public/model/` (freezed, no domain types) are the only model types other modules see. Keep them separate from entities even when identical: they are a compatibility contract.
- Each method runs a use case (or a repository call for trivial reads), then maps with `.toApi()`; incoming models map with `.toDomain()`; streams use `.map((e) => e.toApi())`. No business rules.
- Inject use cases through the constructor; don't construct them per call.
- Expected failures: return `Result` with a sealed per-operation failure type in `public/types/`, built with `Result.guard` and a data-layer mapper (`auth`'s `public/types/auth_public_failure.dart`, `data/mapper/auth_public_failure_mapper.dart`). Members without expected failures stay plain. Source: `docs/module_development_guidelines.md#results-at-module-boundaries`.
- Keep the surface small: add methods only for confirmed cross-module needs, and check the hierarchy (a lower module must never need a higher one).

## Port adapters (inbound)

- `class DefaultXPort implements XPort` in `data/service/`, receiving `<Other>PublicApi`s as required named constructor params (`DefaultTimerAppPort(authPublicApi:, profilePublicApi:, socialPublicApi:)`), each with a one-line doc comment on what the port uses it for.
- Translate and delegate only, reshaping to the port's primitives/records (`getAuthSession` -> `({String? userId, bool isAuthenticated})`). No business branching, no caching. Map another module's `Result` failures with `mapError`; never turn an `Err` back into an exception.
- The adapter is the only code that imports the other module.

## Mappers

`data/mapper/<entity>_mapper.dart`, always extension methods, never mapper classes.

| Kind | Methods | Example |
|---|---|---|
| Entity <-> public model | `Entity.toApi()` / `PublicModel.toDomain()` | `profile/.../profile_mapper.dart` |
| Entity <-> Drift row | `Row.toDomain()` / `Entity.toRow()` | `chanting/.../chant_cache_mapper.dart` |
| SDK type -> entity | `SdkType.toDomain()` | `timer/.../playback_state_mapper.dart` |

- One extension pair per file; extension names unique within the module so imports don't clash. Prefix conflicting imports (`as domain`, `as api`).
- Nested models have their own mapper, called from the parent (`settings.toApi()`).
- Enums: exhaustive `switch` (`profile_session_mapper.dart`) so a new case breaks compilation; `values.byName(...)` only for persisted names guaranteed to match.
- Pure: no I/O, `DateTime.now()` or logging.
- Import public models from `src/public/model/...`, not from re-export files like `timer`'s `src/timer_module.dart`.

## DI and tests

- Register public APIs and ports with `registerLazySingleton` by interface type (`profile_di.dart`, `timer_di.dart`).
- Mappers: round trips and one case per enum value. Public API: mock use cases/repositories, assert public models come back. Port adapters: mock the other `*PublicApi`, assert delegation and reshaping.
