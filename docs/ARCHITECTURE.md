# Architecture

This document records how the app is built and why. It is the reviewed design,
updated to match the code as written.

## Scope

An offline, single-user, single-currency finance tracker.

| Feature | What it does |
|---|---|
| Transactions | Add, edit and delete income or expenses. The list is grouped by day for the selected month. Swipe to delete, with Undo. |
| Categories | Default categories are created on first run; custom ones can be added. Deleting a category that is in use archives it instead. |
| Budgets | One monthly limit per expense category, with progress and an over-budget warning. |
| Overview | Income, expenses and balance for the month; spending by category (pie chart); the last 6 months (bar chart). |

**Out of scope on purpose:** accounts, transfers, recurring transactions,
multi-currency, export, sync. Each could be added as a new feature folder
without changing existing code.

## Stack

| Package | Why |
|---|---|
| `flutter_bloc` (Cubit) | Simple state holders; `bloc_test` makes them easy to test. |
| `get_it` | Service locator, used only in the composition root (`lib/app`). |
| `isar_community` | Local database. The original `isar` 3.1 only supports Dart `<3.0`, so the maintained community fork is used. |
| `freezed` | Immutable entities and sealed UI states, generated `==` and `copyWith`. |
| `fl_chart` | Pie and bar charts. |
| `go_router` | Declarative routes and a `StatefulShellRoute` for the bottom navigation. |
| `mocktail`, `bloc_test` | Test doubles and cubit tests. |

`isar_community_generator` pins `analyzer` 13.x, which holds `freezed` at 4.0.1
and `build_runner` at 2.16.1. Everything works; they are one patch release
behind the newest versions.

## Layers and folders

```
lib/
  main.dart            locale, database, DI, seeding, runApp
  app/                 composition root: DI, router, shell, theme, database
  core/
    domain/            Money, YearMonth, DateRange, Clock, AppException, combineLatest
    data/              guardStorage (Isar errors -> StorageException)
    presentation/      formatters, colours, SelectedMonthCubit, shared widgets
  features/
    transactions/      domain / data / presentation
    categories/        domain / data / presentation
    budgets/           domain / data / presentation
    dashboard/         domain / presentation (no data of its own)
```

### Dependency direction

```
presentation ──▶ domain ◀── data
        ▲                   ▲
        └──── app/ (composition root) ────┘
```

* **Domain** is plain Dart. It may import `dart:*`, `freezed_annotation`,
  `meta` and other domain code, and nothing else.
  `test/architecture/domain_purity_test.dart` enforces this.
* **Data** implements interfaces that the domain owns.
* **Presentation** knows cubits and domain types, never Isar.
* **Between features:** a feature may import another feature's `domain/`
  only. Dependencies point one way:
  `transactions → categories`, `budgets → categories, transactions`,
  `dashboard → everything`. Categories depends on nothing, so it uses a port
  (`CategoryUsageChecker`) to learn whether other features still use a
  category.

## Domain model

| Type | Notes |
|---|---|
| `Money` | An integer amount in minor units (cents). Never a `double` for arithmetic; `major` is for display only. |
| `YearMonth`, `DateRange` | Ranges include the start and exclude the end. |
| `TransactionEntity` | The amount is always positive; `type` gives the direction and `signedAmount` applies the sign. |
| `Category` | Stores `iconKey` (String) and `colorValue` (int) rather than Flutter types. Can be archived. |
| `Budget` | `categoryId` + `limit`. The category id is the natural key, so there is no separate id. The limit applies to every month. |
| `TransactionTotals`, `MonthlyReport`, `CategorySpending`, `MonthlyTrendPoint`, `BudgetProgress` | Calculated read models, never stored. |

## Repository contracts

```dart
TransactionReader   { watchInRange(DateRange); getById(int); }
TransactionWriter   { save(TransactionEntity) -> int; delete(int); }
TransactionRepository implements TransactionReader, TransactionWriter
CategoryRepository  { watchAll({includeArchived}); getById; save; archive; delete; }
CategoryUsageChecker{ isCategoryInUse(int); }      // port owned by categories
BudgetRepository    { watchAll(); upsert(Budget); deleteForCategory(int); }
```

The ordering, range edges, upsert rules and "emit immediately, then on every
change" are documented on each interface. Shared suites in `test/contracts/`
check them against both the Isar and the in-memory implementations.

## Use cases: only where they earn it

A use case exists only if it **enforces a business rule**, **coordinates more
than one repository**, or **calculates derived data**. Otherwise the cubit
calls the repository directly (listing, deleting a transaction, saving a
category or a budget).

| Use case | Reason |
|---|---|
| `SaveTransaction` | Runs a list of `TransactionRule`s, then saves. |
| `DeleteCategory` | Archives the category if any `CategoryUsageChecker` reports it in use, otherwise deletes it. |
| `WatchMonthlyReport` | Combines transactions and categories into totals and per-category spending. |
| `WatchMonthlyTrend` | Totals for each of the last N months. |
| `WatchBudgetProgress` | Combines budgets, categories and the month's spending. |

The arithmetic is in `TransactionAggregator`, a pure class shared by the
dashboard and budgets. Use cases are plain callable classes with no
`UseCase<T, Params>` base class.

## Database (Isar)

| Collection | Fields | Indexes |
|---|---|---|
| `TransactionModel` | id, amountMinor, type (by name), categoryId, date, note | `categoryId`, `date` |
| `CategoryModel` | id, name, type, iconKey, colorValue, isArchived, isDefault | `isArchived` |
| `BudgetModel` | id, categoryId, limitMinor | `categoryId` unique + replace (so `put` is an upsert) |

* **Plain `int` foreign keys, not `IsarLink`.** Links load lazily and are
  awkward to map and fake. Nothing in the database enforces the reference;
  `DeleteCategory` keeps it valid.
* Enums are stored by name, so reordering them is safe.
* Isar cannot sort by its `Id` field, so the transaction ordering (date, then
  id) is applied in Dart after the query.
* Models map to entities with `toEntity()` / `toModel()`, and Isar errors
  become `StorageException` through `guardStorage`.

## Dependency injection

`lib/app/di/injection.dart` is the only file that knows every concrete class.

| Registration | Lifetime |
|---|---|
| `Isar`, `Clock` | singleton |
| Repositories, usage checkers, use cases | lazy singleton. `TransactionRepository` is also exposed as `TransactionReader` and `TransactionWriter`. |
| Cubits | factory, created in GoRouter route builders through `BlocProvider` |

Registration is split into `registerIsarStorage` and `registerApplication`. The
end-to-end test (`test/app/app_flow_test.dart`) registers in-memory storage and
calls the real `registerApplication` unchanged. `injectable` is not used: with
about 15 registrations, writing them by hand is short and readable, and it
avoids another code generator.

## SOLID, class by class

### Single Responsibility
* `SaveTransaction` enforces rules and saves. `TransactionFormCubit` only turns
  form text into values; `TransactionFormPage` only renders.
* `TransactionAggregator` does arithmetic; the `Watch*` use cases only connect
  streams to it.
* `TransactionModel` is the storage shape; `MoneyFormatter` only formats.

### Open/Closed
* `SaveTransaction(writer, List<TransactionRule>)`: adding a rule
  (`PositiveAmountRule`, `NotInFutureRule`, `CategoryMatchesTypeRule`, …) is a
  new class plus one line in DI. The use case never changes.
* `DeleteCategory(repository, List<CategoryUsageChecker>)`: a future feature
  that references categories adds its own checker.
* **Closed on purpose:** `TransactionType` and the sealed `AppException` and
  UI state types use exhaustive `switch`. Adding a case should make the
  compiler point at every place that handles them.

### Liskov Substitution
* `IsarTransactionRepository` and `InMemoryTransactionRepository` (and the
  category and budget pairs) both pass the same contract suite in
  `test/contracts/`. Writing those suites found two real differences: Isar
  cannot sort by `Id`, and the fake could miss a change that happened while
  `watch` was starting. Both were fixed until the implementations behaved the
  same.

### Interface Segregation
* `WatchMonthlyReport`, `WatchMonthlyTrend` and `WatchBudgetProgress` depend on
  `TransactionReader`, so they cannot write. `SaveTransaction` depends on
  `TransactionWriter` only.
* `CategoryUsageChecker` has one method, so a feature exposes "is this
  category used?" and nothing else.
* **Not applied where it would only be for show:** `CategoryRepository` and
  `BudgetRepository` are not split, because their clients use most of each
  interface.

### Dependency Inversion
* Use cases depend on interfaces the domain owns; Isar appears only in `data/`
  and `app/`.
* `NotInFutureRule` and `SelectedMonthCubit` depend on `Clock`, not
  `DateTime.now()`.
* Categories owns the `CategoryUsageChecker` port; transactions and budgets
  implement it (`IsarTransactionCategoryUsage`, `IsarBudgetCategoryUsage`).
* **What it buys:** if `isar_community` stops being maintained, moving to
  another database changes `data/` and `injection.dart` only.

## Testing strategy

| Level | Tools | Location |
|---|---|---|
| Value objects, rules, aggregator, stream helper | `flutter_test` | `test/core`, `test/features/*/domain` |
| Use cases | `mocktail` for interactions, fakes for state | `test/features/*/domain` |
| Cubits | `bloc_test`, fakes | `test/features/*/presentation` |
| Repository contracts | one suite, two implementations (real Isar in a temp folder + in-memory) | `test/contracts`, `test/data` |
| Widgets | `MockCubit` | `test/features/transactions/presentation` |
| End to end | real router and DI, in-memory storage | `test/app` |
| Architecture | reads domain imports | `test/architecture` |

Mocks are used to check that something was called (did `SaveTransaction` skip
`save` when a rule failed?). Fakes are used to check resulting state.

## Overengineering avoided

| Temptation | Choice |
|---|---|
| A use case per CRUD call | Five use cases in total. |
| A `UseCase<T, Params>` base class and `NoParams` | Plain callable classes. |
| A data source class plus a repository that forwards to it | The repository talks to Isar directly. |
| `Either`/fpdart | A sealed `AppException`. |
| `injectable` | Manual GetIt. |
| Splitting every repository | Only transactions, where there are distinct reader and writer clients. |
| Interfaces for formatters and mappers | Interfaces only at layer boundaries, plus `Clock`. |
| Isar links | Integer foreign keys. |
| Melos or multiple packages | One package. |

## Known limitations

* One currency, taken from the device locale, with two decimal places.
* A budget applies to every month, so changing its limit changes past months
  too.
* If every category is deleted, the defaults are created again on the next
  launch.
