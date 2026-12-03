---
name: domain-layer
description: "Design and write the domain layer of a Stepstones module following Clean Architecture: entities, repository interfaces, use cases, ports, and shared domain services/managers. Use when adding or changing anything under a module's `lib/src/domain/`, creating a use case, defining a repository or port contract, or deciding where business logic should live."
license: MIT
---

# Stepstones Domain Layer

Business rules plus the contracts the module needs from outside. Reference modules: `profile` (entities, repositories, services, use cases, `failure/`), `practice/timer` and `practice/chanting` (ports, services), `auth` (minimal use cases).

```text
lib/src/domain/
  entity/  enum/  failure/  port/  repository/  service/  usecase/
```

## Allowed imports

1. Own module's `package:<m>/src/domain/...`.
2. `package:core/core.dart` (entities, `CrudRepository`, `SerializableEntity`, `Result`, `LoggerMixin`, `IdGeneratorService`, ...): the only direct cross-package dependency.
3. Pure Dart packages (`freezed_annotation`, `clock`, `meta`, `dart:async`).
4. Another module's barrel: never, not even in `domain/port/`.

Nothing from `data/`, `presentation/`, Flutter widgets, Firebase, `get_it` or `drift`. Checked by `check_module_boundaries.sh` (`verify-package`).

## Entities

- `@freezed abstract class XEntity with _$XEntity` with `const XEntity._()`; file `*_entity.dart`.
- Business data plus small derived getters/invariants (`displayName`, `consecutiveDaysProgressCheck`); no I/O, logging or framework types.
- Stored entities are serialized by freezed directly (`fromJson`, `@JsonSerializable(explicitToJson: true)`, core converters, `implements SerializableEntity`); details in `data-persistence`. No parallel DTO unless the stored shape differs.
- Who may use entities: the data layer, and the module's own private cubits/widgets. Never other modules: anything in `src/public/` is a separate public model mapped with `toApi()` / `toDomain()` (`data-boundary`).
- Comment when a stored shape is mirrored elsewhere (e.g. Firebase functions create the initial profile record).

## Repositories (persistence contracts)

- `abstract interface class XRepository` in `domain/repository/`, typed with entities; extend core's `CrudRepository<XEntity>` when the CRUD shape fits and add only module-specific queries.
- Implemented in `data/repository/default_*_repository.dart`.

## Ports (every non-persistence outside need)

Another module, a platform capability, an SDK, audio, network: the use case talks to a port.

- Narrow `abstract interface class` in `domain/port/<name>_port.dart` (`TimerAppPort`, `ChantingAppPort`), shaped by what the domain needs, not mirroring the external API; split it when responsibilities diverge.
- Methods in domain terms: primitives, records or own entities (`getAuthSession()` returns `({String? userId, bool isAuthenticated})`; `getPresenceProfile` returns a `PresenceProfile` record). Never another module's types, even its public models; the adapter maps them.
- Adapter: `data/service/default_<name>_port.dart` (`data-boundary`).
- Publishing an event: a port method in domain terms (`TimerAppPort.publishSessionCompleted(sessionId: ..., ...)`); the adapter builds the event and publishes it on `AppEventBus`. Event types never appear in the domain.
- Expected failures of a wrapped `Result` API: the port returns `Result` with failures defined once in `domain/failure/` (`profile`'s `auth_failure.dart`); source: `docs/module_development_guidelines.md#ports`.

## Use cases

One class = one business workflow with meaningful orchestration.

- File `<verb>_<noun>_use_case.dart`, class `<Verb><Noun>UseCase`; single public `execute(...)`.
- Required named `final` constructor deps: repository interfaces, ports, domain services. No cross-module type except through a port.
- Return an entity, a record for several results (`({ProfileEntity originalProfile, ProfileEntity updatedProfile})`), `void`, or a `Stream` (`LoadProfileStreamUseCase`).
- `clock.now()`, never `DateTime.now()`.
- Orchestrate, don't compute: rules live in entities or services.
- No use case for trivial pass-through CRUD; the cubit calls the repository. Don't add more one-line forwarders like `SignoutUseCase` unless they provide a stable seam.
- Non-blocking side effects (audit, analytics) may be `unawaited`, with an optional dependency (`StatsAuditService?`).
- Let exceptions propagate unless the use case adds business meaning; pass port `Result` failures on unchanged.

## Services and managers (shared logic)

Rules needed by two or more use cases are extracted, never duplicated or chained through use cases.

- **Service** (stateless rules): `<Subject><Action>Service` in `domain/service/` (`ProfileStatsReportUpdaterService`); entities in, entities out, no repository calls.
- **Manager** (state, coordination, long-lived resources, caching): `<Subject>Manager`; may depend on repositories and ports and owns its state.
- Use cases depend on services/managers, never the reverse; use cases never call other use cases.
- An external capability a service needs is a domain interface (`TimerAudioService`, `ChantingAudioService`) implemented in `data/service/`.
- `LoggerMixin` is allowed.

## Where does it go?

| Need | Put it in |
|---|---|
| Business data and invariants | Entity |
| Read/write stored data | Repository interface |
| Another module, SDK, platform | Port |
| Tell other modules something happened | Port method; the adapter publishes the event |
| One workflow orchestrating the above | Use case |
| Pure rule shared by 2+ use cases | Service |
| Shared logic with state or coordination | Manager |
| Trivial fetch-and-show | Cubit calls repository directly |

## Wiring and tests

- Register everything in `src/<m>_di.dart`, interfaces bound to `Default*` implementations (`data-layer`). Domain classes are never exported from the barrel.
- Unit-test use cases with mocked repositories and ports (`practice/timer/test/timer_mock_definitions.dart`); services and entity getters as pure functions, time via `withClock`. No Flutter bindings or Firebase in domain tests.
