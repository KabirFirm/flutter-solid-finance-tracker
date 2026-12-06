# Architectural decisions

Each entry: the context, the decision, and what it costs.

## 1. Clean Architecture, organised by feature

**Context.** The project exists to show maintainable structure, and its
business rules (validation, budgets, reports, category archiving) are
richer than its storage.

**Decision.** Each feature has `domain/`, `data/` and `presentation/`; the
domain is plain Dart and owns the interfaces that data implements.
Features rather than global layers at the top level, so a feature's code
sits together and cross-feature dependencies are visible in imports
(`budgets → categories, transactions`, never the reverse).

**Why.** Rules are testable without Flutter or a database; storage can be
replaced; architecture tests can enforce the boundaries mechanically.

**Cost.** More files and indirection than a small app strictly needs. The
dashboard has no `data/` because it owns no storage; layers are not created
for symmetry.

## 2. Cubit, not Bloc events, Riverpod or Provider

**Decision.** `flutter_bloc` Cubits, one per screen.

**Why.** Every interaction here is a direct command ("watch March", "save",
"filter by income"); event classes and transformers would add a type per
method without adding behaviour. Cubits are plain classes with constructor
injection, `bloc_test` gives concise state-sequence tests, and
`BlocBuilder`/`BlocListener`/`BlocConsumer` separate rendering from one-off
reactions (closing a screen after save).

**Cost.** No event log or event transformers (debounce, `switchMap`). The
one place that would want them, search, re-queries per keystroke and
cancels the previous subscription instead; a month of personal data is a
small indexed query.

## 3. Isar (community fork)

**Decision.** `isar_community` 3.4.

**Why.** Offline-only and object-shaped data; typed queries generated from
annotated classes; indexes including composite unique ones (budget upsert
by category and month); `watch` streams that make the UI reactive without
manual refresh; native performance with no SQL layer to maintain.

**Alternatives considered.** `sqflite`/`drift`: relational and mature, but
more schema and mapping code for three small collections. Hive: no query
language or indexes. Original `isar` 3.1: does not support Dart 3.

**Cost.** Dependence on a community-maintained fork;
`isar_community_generator` pins `analyzer` 13.x, which holds `freezed` at
4.0.1 and `build_runner` at 2.16.1. No web support. The repository
abstraction (next decision) limits a future migration to `data/` and the DI
modules.

## 4. Repository abstractions

**Decision.** The domain declares `TransactionReader/Writer/Repository`,
`CategoryReader/Repository`, `BudgetReader/Repository` and the
`CategoryUsageChecker` port; Isar classes implement them.

**Why.**
* Use cases and cubits run against in-memory fakes, so domain and cubit
  tests never open a database (enforced by an architecture test).
* A written contract plus a shared test suite makes the fake trustworthy:
  it is checked against real Isar, not assumed equivalent.
* Read-only consumers (reports, validation) receive reader interfaces and
  cannot write.
* The ports keep feature dependencies one-way.

**Cost.** One interface per repository and a contract suite to maintain.

## 5. Where abstractions were intentionally avoided

| Not added | Instead | Reason |
|---|---|---|
| A use case per CRUD call | 8 use cases, each with a rule, coordination or calculation; cubits call repository interfaces for plain reads and deletes | a pass-through class adds a file and a test and protects nothing |
| `UseCase<T, Params>` base class, `NoParams` | plain callable classes | signatures stay natural and typed |
| Data-source classes under repositories | repositories query Isar; mappers convert; `storage_guard` translates errors | a data source would forward every call unchanged |
| `Either` / fpdart | sealed `AppException` | exceptions plus exhaustive `switch` are idiomatic Dart and enough here |
| `injectable` | hand-written GetIt modules | 29 registrations in five short modules; avoids another generator |
| Interfaces for calculators, mappers, formatters | concrete classes | pure and deterministic; nothing to substitute |
| `BudgetWriter` | `BudgetRepository` | the cubit would still see `upsert`; the split would remove nothing |
| `IsarLink` relations | `int` foreign keys | links are lazy and hard to fake; integrity is a domain rule |
| Multiple packages / Melos | one package with feature folders | the boundaries are enforced by tests, not package edges |
| Interface for `GoRouter` or `MoneyFormatter` in DI | concrete registrations | application-level, not crossed by domain code |

## 6. Smaller decisions

* **GetIt only in the composition root.** Constructor injection everywhere;
  route builders are the one place cubits are resolved. Tests use
  `GetIt.asNewInstance()`.
* **Freezed** for entities and states: value equality (so identical states
  are not re-emitted), `copyWith`, sealed unions.
* **Money as integer minor units**; doubles only for ratios and display.
* **`Clock` abstraction**, so rules and reports are deterministic in tests.
* **Archive instead of delete** for categories still referenced, because
  Isar does not enforce foreign keys and history must keep its labels.
* **Budgets per month**, with "copy last month's budgets", so changing a
  limit never rewrites history.
* **Generated code is committed**, so the code reads on GitHub; CI fails if
  it is stale.

## 7. Trade-offs at a glance

| Gained | Paid |
|---|---|
| Domain and cubits testable without Flutter or Isar | interfaces, fakes and contract suites to maintain |
| Storage swappable behind contracts | Isar specifics (sorting by `Id`) handled in Dart |
| Reactive UI from `watch` streams | stream combination (`combineLatest`) and subscription management in cubits |
| Compile-time exhaustiveness for states and errors | Freezed code generation in the build |
| Boundaries enforced by tests | import-scanning tests to keep current |
| A single package, simple tooling | no package-level visibility; boundaries rely on those tests |
