# SOLID principles in this codebase

Each section names the code, shows why it holds, the design that was
avoided, and the tests that would fail if it stopped holding. Paths are
relative to the repository root.

---

## S — Single Responsibility

*A class should have one reason to change.*

Saving a transaction involves four concerns, each in its own class:

| Concern | Class | File |
|---|---|---|
| One business rule each | `TitleRule`, `PositiveAmountRule`, `NotInFutureRule`, `CategoryMatchesTypeRule`, `ActiveCategoryRule`, `DescriptionLengthRule` | `lib/features/transactions/domain/validation/transaction_rules.dart` |
| Collecting all broken rules | `TransactionValidator` | `.../validation/transaction_validator.dart` |
| Orchestration: trim, stamp times, validate, save | `SaveTransaction` | `.../usecases/save_transaction.dart` |
| Turning form text into values | `TransactionFormCubit` | `.../presentation/cubit/transaction_form_cubit.dart` |

```dart
// SaveTransaction: coordinates, decides nothing about validity itself.
final transaction = TransactionEntity(/* trimmed input, createdAt, updatedAt: _clock.now() */);
await _validator.validate(transaction);
return _writer.save(transaction);
```

Arithmetic is likewise isolated in pure calculators
(`IncomeExpenseCalculator`, `CategoryExpenseCalculator`,
`BudgetUtilizationCalculator`), which the `Watch*` use cases only feed with
streams. Storage concerns are split three ways in `data/`: queries in the
repository, conversion in `*_mapper.dart`, error translation in
`core/data/storage_guard.dart`.

**Avoided:** a `TransactionService` that parses, validates, timestamps and
persists, or a cubit that checks business rules. The second existed once:
`CategoriesCubit` validated category names. An audit moved that to the
`SaveCategory` use case.

**Tests:** each responsibility is tested alone, with fakes only:
`test/features/transactions/domain/transaction_rules_test.dart`,
`transaction_validator_test.dart`, `save_transaction_test.dart`,
`calculators_test.dart`, `test/features/dashboard/domain/report_metrics_test.dart`,
`test/features/categories/domain/save_category_test.dart`,
`test/data/mapper_test.dart`.

---

## O — Open/Closed

*Add behaviour by adding code, not by editing code that works.*

Three extension points, each a list injected in the composition root:

```dart
// lib/features/dashboard/domain/metrics/report_metric.dart
abstract interface class ReportMetric {
  String get label;
  MetricValue evaluate(ReportData data);
}

// lib/app/di/modules/dashboard_module.dart
..registerLazySingleton<List<ReportMetric>>(() => [
  const SavingsRateMetric(),
  AverageDailySpendingMetric(sl()),
  const BudgetsOverLimitMetric(),
])
```

| Extension point | Consumer that never changes |
|---|---|
| `ReportMetric` | `WatchMonthlyReport` evaluates every metric; `MetricTiles` renders any `MetricValue` (sealed: money, ratio, count, not available) and wraps tiles onto new rows |
| `TransactionRule` | `TransactionValidator`, `SaveTransaction` |
| `CategoryUsageChecker` | `DeleteCategory` (archives a category if any checker reports it in use) |

**Closed on purpose:** `TransactionType`, `AppException`, `MetricValue` and
the UI states are sealed or enums handled by exhaustive `switch`. Adding a
case there *should* make the compiler list every place to update.

**Avoided:** a `switch (metricType)` in the report use case or the widget,
and `if` chains in the validator. Both would grow with every feature.

**Limit:** a metric needing data outside `ReportData` (e.g. last month)
extends `ReportData`, which is an input change, not a workflow change.

**Tests:** `test/solid/open_closed_test.dart` registers a metric and a
validation rule that exist only in the test and shows the unchanged
workflows use them; it also fails if seven metrics would squeeze the tiles
(the original single-`Row` layout did). `delete_category_test.dart` covers
multiple checkers.

---

## L — Liskov Substitution

*Any implementation of an interface can replace another without changing
behaviour callers rely on.*

Each repository interface documents its contract: ordering, range edges,
upsert semantics, "emit immediately, then after every change", and that
failures surface as `StorageException`. For example, from
`lib/features/transactions/domain/repositories/transaction_repository.dart`:

```dart
/// * `watch` returns exactly the transactions that
///   [TransactionFilter.matches] accepts ...
/// * Results are newest `transactionDate` first; equal dates are ordered by
///   id, highest first.
/// * A storage failure is reported as a `StorageException` ...
abstract interface class TransactionReader { ... }
```

Two implementations exist for each: Isar (`lib/features/*/data/repositories/`)
and in-memory (`test/fakes/`). The same suite runs against both:

```dart
// test/data/repository_contracts_test.dart
group('Isar', () => transactionRepositoryContract(
    create: () async => IsarTransactionRepository(isar = await openTestIsar())));
group('in memory', () => transactionRepositoryContract(
    create: () async => InMemoryTransactionRepository()));
```

Writing the suites found real differences, all fixed: Isar cannot sort by
`Id`; the fake could miss a change while `watch` was starting; and the
usage-checker double always answered "not in use", so tests hard-deleted
categories the app would archive.

**Avoided:** fakes written ad hoc per test, which pass while drifting from
production behaviour.

**Tests:** `test/contracts/transaction_repository_contract.dart` (CRUD,
range edges, ordering, type/category/search filters including non-ASCII case
and literal `*`/`?`), `category_repository_contract.dart`,
`budget_repository_contract.dart`, `category_usage_checker_contract.dart`;
wired in `test/data/repository_contracts_test.dart`. Isar error semantics:
`test/data/storage_error_handling_test.dart`.

---

## I — Interface Segregation

*Clients depend only on the methods they use.*

```dart
abstract interface class TransactionReader { watch(filter); getById(id); }
abstract interface class TransactionWriter { save(t); delete(id); }
abstract interface class TransactionRepository
    implements TransactionReader, TransactionWriter {}
```

| Consumer | Depends on | Can it write? |
|---|---|---|
| `WatchMonthlyReport`, `WatchMonthlyTrend`, `WatchBudgetProgress` | `*Reader` | no |
| Validation rules | `CategoryReader`, `TransactionReader` | no |
| `SaveTransaction` | `TransactionReader` (keep `createdAt`) + `TransactionWriter` | only through the writer |
| `CategoriesCubit` | `CategoryReader` + `SaveCategory` + `DeleteCategory` | only through use cases |
| `DeleteCategory` | `CategoryUsageChecker` (one method) | — |

In DI the reader and writer resolve to the same object, so splitting costs
nothing at runtime.

**Avoided:** every consumer receiving the full repository.
`CategoriesCubit` did, which let it archive or delete without going through
`DeleteCategory`; it now receives only `CategoryReader`.

**Not split, deliberately:** `BudgetRepository`. `SetBudget` only calls
`upsert` and `BudgetsCubit` only `delete`, but a `BudgetWriter` would still
expose `upsert` to the cubit, adding an interface without removing anything
the cubit could misuse.

**Tests:** `test/solid/interface_segregation_test.dart` builds reports,
budget progress and rules from implementations that *only* have reader
methods, and `SaveTransaction` from a separate reader and writer; a wider
dependency would not compile. `categories_cubit_test.dart` ("needs only
read access") does the same for the cubit.

---

## D — Dependency Inversion

*High-level policy depends on abstractions it owns; details depend on them.*

* Repository interfaces live in `domain/`; Isar implementations in `data/`
  implement them.
* The categories feature owns `CategoryUsageChecker`; transactions and
  budgets implement it (`IsarTransactionCategoryUsage`,
  `IsarBudgetCategoryUsage`), so the dependency points into categories.
* Time is a dependency: `NotInFutureRule`, `AverageDailySpendingMetric`,
  `SaveTransaction` and `SelectedMonthCubit` take a `Clock`. The only
  `DateTime.now()` is inside `SystemClock`.
* Only `lib/app/` names concrete classes:

```dart
// lib/app/di/modules/transactions_module.dart
sl.registerLazySingleton<TransactionRepository>(
  () => IsarTransactionRepository(sl<Isar>()),
);
```

**Avoided:** use cases constructing `IsarTransactionRepository` or taking an
`Isar` instance; cubits calling `GetIt.instance`; `DateTime.now()` in rules.

**Tests:**
* `test/architecture/domain_purity_test.dart`: domain imports no Flutter,
  Isar or GetIt.
* `test/architecture/presentation_boundary_test.dart`: presentation imports
  no Isar, GetIt or `data/`.
* `test/architecture/test_isolation_test.dart`: domain, cubit and SOLID
  tests never import Isar, so use cases and cubits provably run on fakes.
* `test/app/workflows_test.dart` and `app_flow_test.dart` run the whole app
  with only the storage registration swapped for in-memory fakes.
