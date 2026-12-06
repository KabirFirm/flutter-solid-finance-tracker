# Architecture

This document records how the app is built and why. It is the reviewed design,
updated to match the code as written.

## Scope

An offline, single-user, single-currency finance tracker.

| Feature | What it does |
|---|---|
| Transactions | Add, edit and delete income or expenses. The list is grouped by day for the selected month. Swipe to delete, with Undo. |
| Categories | Default categories are created on first run; custom ones can be added. Deleting a category that is in use archives it instead. |
| Budgets | A limit per expense category **per month**, with progress, an over-budget warning, and "copy last month's budgets". |
| Overview | Income, expenses and balance; savings rate, average daily spending and budgets over limit; spending by category (pie chart); the last 6 months (bar chart). |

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
| `TransactionEntity` | id, title, amount, type, categoryId, description, transactionDate, createdAt, updatedAt. The amount is always positive; `type` gives the direction and `signedAmount` applies the sign. |
| `TransactionInput` | What the user submits. It has no timestamps: `SaveTransaction` sets them, so callers cannot forge them. |
| `CategoryEntity` | Stores `iconKey` (String) and `colorValue` (int) rather than Flutter types. Can be archived. |
| `BudgetEntity` | `categoryId` + `month` (`YearMonth`) + `monthlyLimit`. (category, month) is the natural key, so there is no separate id. |
| `TransactionTotals`, `CategoryExpense`, `BudgetProgress`, `MonthlyReport`, `MonthlyTrendPoint`, `MetricValue` | Calculated read models, never stored. |
| `AppException` | Sealed: `ValidationException` (a list of `ValidationIssue`s, each tied to a field), `NotFoundException`, `StorageException`. |

## Repository contracts

```dart
TransactionReader    { watch(TransactionFilter); getById(int); }
TransactionWriter    { save(TransactionEntity) -> int; delete(int); }
TransactionRepository implements TransactionReader, TransactionWriter
CategoryReader       { watchAll({includeArchived}); getById(int); }
CategoryRepository   implements CategoryReader { save; archive; delete; }
CategoryUsageChecker { isCategoryInUse(int); }     // port owned by categories
BudgetReader         { watchForMonth(YearMonth); }
BudgetRepository     implements BudgetReader { upsert(BudgetEntity); delete(categoryId, month); }
```

Validation rules and reports depend only on the `*Reader` interfaces.

`TransactionFilter` (a date range plus an optional type and category) is a
domain value. Its `matches` method defines what the filter means. Isar runs
the filter as a database query and the in-memory fake calls `matches`, and the
contract suite checks that both return the same results.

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
| `SaveTransaction` | Trims the input, sets `createdAt` (kept on update) and `updatedAt` from `Clock`, validates, then saves. |
| `DeleteCategory` | Archives the category if any `CategoryUsageChecker` reports it in use, otherwise deletes it. |
| `SetBudget` | The limit must be positive and the category must be an active expense category. |
| `CopyBudgetsFromPreviousMonth` | Copies last month's budgets into a month, keeping any already set. Each copy goes through `SetBudget`, so budgets for categories since archived or deleted are skipped and counted. |
| `WatchMonthlyReport` | Combines transactions, categories and budgets into totals, per-category spending and every registered `ReportMetric`. |
| `WatchMonthlyTrend` | Totals for each of the last N months. |
| `WatchBudgetProgress` | Combines the month's budgets, categories and spending. |

Use cases are plain callable classes with no `UseCase<T, Params>` base class.

### Validation, calculations and reporting are separate (SRP)

* **Validation:** each `TransactionRule` checks one thing (`TitleRule`,
  `PositiveAmountRule`, `DescriptionLengthRule`, `NotInFutureRule`,
  `CategoryMatchesTypeRule`, `ActiveCategoryRule`) and returns a
  `ValidationIssue` or null. `ActiveCategoryRule` keeps archived categories
  from receiving new entries, while an existing entry may keep the archived
  category it already has.
  `TransactionValidator` runs all of them and throws one
  `ValidationException` listing every problem, so the form marks every bad
  field at once.
* **Calculations:** these are pure classes with no I/O.
  `IncomeExpenseCalculator` (totals, monthly totals),
  `CategoryExpenseCalculator` (per-category totals and shares) and
  `BudgetUtilizationCalculator` (limit vs spent). Money is always an integer
  number of minor units.
* **Reporting:** a `ReportMetric` is a strategy, `evaluate(ReportData) ->
  MetricValue`. `WatchMonthlyReport` builds one `ReportData` snapshot per
  change and evaluates every registered metric. `MetricValue` is sealed
  (money, ratio, count, not available), so the screen renders any metric
  generically.

## Database (Isar)

| Collection | Fields | Indexes |
|---|---|---|
| `TransactionModel` | id, title, amountMinor, type (by name), categoryId, description, transactionDate, createdAt, updatedAt | `categoryId`, `transactionDate` |
| `CategoryModel` | id, name, type, iconKey, colorValue, isArchived, isDefault | `isArchived` |
| `BudgetModel` | id, categoryId, monthKey (`yyyymm`), limitMinor | (`categoryId`, `monthKey`) unique + replace (so `put` is an upsert); `monthKey` |

* **Plain `int` foreign keys, not `IsarLink`.** Links load lazily and are
  awkward to map and fake. Nothing in the database enforces the reference;
  `DeleteCategory` keeps it valid.
* Enums are stored by name, so reordering them is safe.
* Isar cannot sort by its `Id` field, so the transaction ordering (date, then
  id) is applied in Dart after the query.
* **Mapping** lives in `data/mappers/*_mapper.dart`, separate from the models,
  which are schema only. Mappers are tested field by field without a
  database, and the contract tests then check a real Isar round trip.
* **Errors:** every repository call goes through `guardStorage` (futures) or
  `guardStorageStream` (streams). Both turn `IsarError` into a domain
  `StorageException` that keeps the Isar error as its `cause`. The stream
  guard also catches errors Isar throws while a query is being built, which is
  what happens on a closed database. Tests run every repository operation
  against a closed database to check this.
* **Opening the database:** `openDatabase(directory:)` is used by both the app
  (`openAppDatabase`) and the tests, so tests exercise the real setup.
* **No separate data-source classes:** the repository owns the queries, the
  mapper owns the conversion, and the guard owns error translation. A
  data-source class would only pass calls through.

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
* Rules check, `TransactionValidator` collects, `SaveTransaction` orchestrates
  (timestamps, normalisation, save). `TransactionFormCubit` only turns form
  text into values; `TransactionFormPage` only renders.
* The calculators do arithmetic; the `Watch*` use cases only connect streams
  to them.
* `TransactionModel` is the storage shape; `MoneyFormatter` only formats.

### Open/Closed
* **Reporting:** a new overview figure is a new `ReportMetric` class plus one
  line in the DI list. `WatchMonthlyReport` and `MetricTiles` never change. A
  test adds a metric that exists only in the test to prove it.
* **Validation:** `TransactionValidator(List<TransactionRule>)`: a new rule is
  a new class plus one line in DI.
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
* Reporting and progress (`WatchMonthlyReport`, `WatchMonthlyTrend`,
  `WatchBudgetProgress`) and the validation rules depend on `TransactionReader`,
  `CategoryReader` and `BudgetReader`, so they cannot write.
* `SaveTransaction` reads the existing entry (to keep `createdAt`) through
  `TransactionReader` and writes through `TransactionWriter`.
* `CategoryUsageChecker` has one method, so a feature exposes "is this
  category used?" and nothing else.
* **Not applied where it would only be for show:** there is no separate
  `CategoryWriter` or `BudgetWriter`. The only clients that write also read.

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
* Budgets are per month; a new month starts empty until the user sets
  budgets or copies last month's.
* If every category is deleted, the defaults are created again on the next
  launch.
