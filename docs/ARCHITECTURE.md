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

All wiring lives in `lib/app/di/`. `injection.dart` runs the stages, and
`modules/*_module.dart` holds each feature's registrations for each stage.
No other code calls GetIt, except the route builders in `router.dart`, which
create a cubit per screen. Every class receives its dependencies through its
constructor.

### Stages

| # | Stage | Registered | Lifetime |
|---|---|---|---|
| 1 | Database | `Isar` | singleton (opened before registration) |
| 2 | Data sources | none: repositories query Isar directly | |
| 3 | Storage | `TransactionRepository`, `CategoryRepository`, `BudgetRepository` (Isar implementations); `List<CategoryUsageChecker>` | lazy singleton |
| 4 | Domain | `Clock`; reader/writer views of the repositories; `TransactionValidator` and its rules; `List<ReportMetric>`; `CategorySeeder`; every use case | singleton / lazy singleton |
| 5 | Presentation | every cubit | factory: a new one per screen |
| 6 | Application | `MoneyFormatter`, `GoRouter` | singleton / lazy singleton |

`configureDependencies` runs all six stages for the app. `registerIsarStorage`
is stage 3 on its own, and `registerApplication` covers stages 4 to 6. Tests
replace stage 3 with `registerInMemoryStorage` (in `test/helpers/`) and then
call the real `registerApplication`, so the rest of the graph under test is
the production graph.

### Graph

Arrows point from a class to what it needs. Everything to the right of the
storage layer sees only domain interfaces.

```mermaid
flowchart LR
  subgraph Presentation
    TLC[TransactionListCubit]
    TFC[TransactionFormCubit]
    CC[CategoriesCubit]
    BC[BudgetsCubit]
    DC[DashboardCubit]
  end
  subgraph Domain
    ST[SaveTransaction]
    TV[TransactionValidator + rules]
    SC[SaveCategory]
    DEL[DeleteCategory]
    SB[SetBudget]
    CB[CopyBudgetsFromPreviousMonth]
    WBP[WatchBudgetProgress]
    WMR[WatchMonthlyReport]
    WMT[WatchMonthlyTrend]
    RM["List&lt;ReportMetric&gt;"]
    CLK[Clock]
  end
  subgraph Contracts["Domain interfaces"]
    TR[TransactionReader / Writer]
    CR[CategoryReader / Repository]
    BR[BudgetReader / Repository]
    UC["List&lt;CategoryUsageChecker&gt;"]
  end
  subgraph Storage["Storage (Isar or in-memory)"]
    ITR[IsarTransactionRepository]
    ICR[IsarCategoryRepository]
    IBR[IsarBudgetRepository]
    IUC[Isar usage checkers]
    DB[(Isar)]
  end

  TLC --> TR & CR
  TFC --> ST & TR & CR & CLK
  CC --> CR & SC & DEL
  SC --> CR
  BC --> WBP & SB & CB & BR & CR
  DC --> WMR & WMT

  ST --> TR & TV & CLK
  TV --> CR & TR & CLK
  DEL --> CR & UC
  SB --> BR & CR
  CB --> BR & SB
  WBP --> BR & CR & TR
  WMR --> TR & CR & BR & RM
  WMT --> TR
  RM --> CLK

  TR -.implemented by.-> ITR
  CR -.implemented by.-> ICR
  BR -.implemented by.-> IBR
  UC -.implemented by.-> IUC
  ITR & ICR & IBR & IUC --> DB
```

There are no cycles. Every arrow points down a stage or stays inside the
domain, and the only domain-to-domain links are `CopyBudgets → SetBudget`
and `SaveTransaction → TransactionValidator`. `test/app/injection_test.dart`
resolves every registration, which would fail on a cycle.

### What the tests check

* Every registration resolves on real Isar.
* Repositories are the Isar implementations, and each reader/writer view is
  the same object as its repository.
* Use cases are shared, and cubits are new on every request.
* Test doubles: in-memory storage, a fixed `Clock` and mock usage checkers
  each reach the code that uses them.
* `initializeApp` wires everything and seeds categories only on the first
  start.
* The real app starts and renders on a real database.

`injectable` is not used: with about 25 registrations, writing them by hand
in feature modules is short and readable, and it avoids another code
generator.

## Presentation state (Cubits)

One cubit per screen, each with one job:

| Cubit | Job | Depends on |
|---|---|---|
| `TransactionListCubit` | the month's transactions, searched and filtered by type and category, grouped by day; delete and undo | `TransactionReader`, `TransactionWriter`, `CategoryReader` |
| `TransactionDetailsCubit` | one transaction, read-only; delete and undo | `TransactionReader`, `TransactionWriter`, `CategoryReader` |
| `TransactionFormCubit` | create and edit one transaction | `SaveTransaction`, `TransactionReader`, `CategoryReader`, `Clock` |
| `CategoriesCubit` | list, add, rename, delete categories | `CategoryReader`, `SaveCategory`, `DeleteCategory` |
| `BudgetsCubit` | the month's budgets: set, remove, copy from last month | `WatchBudgetProgress`, `SetBudget`, `CopyBudgetsFromPreviousMonth`, `BudgetRepository`, `CategoryReader` |
| `DashboardCubit` | the month's report and the six-month trend | `WatchMonthlyReport`, `WatchMonthlyTrend` |

A single `TransactionCubit` is split into a list cubit and a
form cubit: the two screens share no state, and one cubit doing both would
mix filtering with field editing.

**Use cases or repositories.** Cubits never see a concrete repository or
Isar; `test/architecture/presentation_boundary_test.dart` fails if any
presentation file imports Isar, GetIt or a data-layer file. Where an action
has business rules (saving a transaction, deleting a category, setting or
copying a budget, building reports) the cubit calls a use case. Plain reads
and deletes go to the domain interface directly, because a use case that
only forwards the call adds a class and a test and protects nothing.

**States.** Every state is an immutable Freezed class. Screen states are
sealed unions with `loading`, `empty`, `loaded` and `failure` cases, so a
page `switch`es over them and the compiler rejects a page that forgets one.
`TransactionListState` keeps the active filters next to a sealed `view`,
because the filter chips stay on screen while the list loads or fails; its
empty view says whether filters caused it, so the page can offer "Clear
filters". The form uses a status enum, because its fields must survive
every status change.

**Asynchronous errors.** Stream errors become the `failure` state. Actions
(save, delete, copy) return an error message for a snackbar, or keep the
form open with the message, instead of throwing. Both go through
`errorMessageOf`: an `AppException` shows its own message, anything else a
generic one, so internal error text never reaches the screen.

**No duplicate emissions or reloads.**

* Freezed states have value equality and Cubit skips a state equal to the
  current one, so an identical database update causes no rebuild.
* `watchMonth` with the month already shown does nothing; a cubit can be
  asked again safely after a rebuild.
* The transaction list watches categories once and replaces only the
  transaction query when the month or a filter changes; a filter equal to
  the active one starts no new query.

## Screens

| Screen | Shows | Bloc widgets |
|---|---|---|
| Overview | balance, income and expense cards; report metrics; spending pie chart (fl_chart); recent transactions; 6-month trend | `BlocBuilder` for the report, `BlocListener` for the month switcher |
| Transactions | search, type chips, category menu, day-grouped list with signed and coloured amounts, month totals | `BlocBuilder`; the search box uses a `BlocListener` to empty itself when filters are cleared |
| Transaction details | amount, type, category, date, description, added/edited times; Edit and Delete | `BlocConsumer`: the listener closes the screen and offers Undo once deleted |
| Add / edit transaction | title, amount, income/expense, category, date, description, inline validation | `BlocConsumer`: the listener closes the form once saved |
| Budgets | per-category limits for the month, progress bar, amount left, over-budget warning | `BlocBuilder` |
| Categories | defaults (marked) and custom categories, grouped by type | `BlocBuilder` |

Pages only render state and forward taps to their cubit. Grouping by day,
joining categories, totals and the empty/filtered decision all happen in
cubits or the domain, never in `build`. Search is part of the domain
`TransactionFilter`, so the Isar query and the in-memory fake must agree on
it; the shared contract suite checks that.

Search re-queries on every keystroke without a debounce. A month of
personal transactions is a small indexed query, and the previous
subscription is cancelled first, so late results never overwrite newer
ones.

**Responsive layout.** Screens use scrolling lists and `Expanded`/`Wrap`
instead of fixed widths. `test/app/app_flow_test.dart` opens every screen
on a 320×568 phone with 1.5× text and on a 430×932 phone, and a layout
overflow fails the test (it already caught one in the budget card).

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
| Value objects, rules, calculators, metrics | `flutter_test` | `test/core`, `test/features/*/domain` |
| Use cases | fakes for state, `mocktail` for interactions | `test/features/*/domain` |
| Cubits | `bloc_test`, fakes, `mocktail` to inject failures | `test/features/*/presentation` |
| Repository and usage-checker contracts | one suite, two implementations (real Isar in a temp folder + in-memory) | `test/contracts`, `test/data` |
| Mappers, storage errors | real Isar | `test/data` |
| Widgets | `MockCubit`, every screen in every state | `test/features/page_states_test.dart` |
| Workflows | real router, screens, cubits, use cases and DI; in-memory storage | `test/app/workflows_test.dart`, `app_flow_test.dart` |
| Real database end to end | startup, seeding, and a database closed under the running app | `test/app/injection_test.dart`, `database_failure_test.dart` |
| SOLID | new strategies, focused interfaces | `test/solid` |
| Architecture | reads imports of `lib/` and of the isolated tests | `test/architecture` |

Mocks check that something was called (did `SaveTransaction` skip `save`
when a rule failed?). Fakes check resulting state. Tests assert what a user
or caller can observe (stored data, emitted states, text on screen), not
private fields or call order inside a class.

### Mandatory scenarios

| Scenario | Where it is proved |
|---|---|
| Adding income / expenses | form cubit tests; workflows "add income" and app flow "add an expense" |
| Updating | `SaveTransaction` (keeps `createdAt`); form cubit edit; workflow "update" |
| Deleting | list and details cubits; workflows "delete by swiping, then undo", "search, open details, delete and undo" |
| Invalid input | rule and validator tests; form cubit; workflow "invalid input" through the real stack |
| Monthly calculations | `IncomeExpenseCalculator`, `WatchMonthlyTrend`; workflow "monthly filtering" |
| Category calculations | `CategoryExpenseCalculator` (ranking, shares, archived categories) |
| Budget limits | `BudgetProgress` (within, over, exactly at the limit); workflow "set a limit" |
| Empty database | contract "no match gives an empty list"; empty states of every cubit and screen; app start on an empty Isar |
| Database failures | every Isar operation on a closed database; cubit failure states; `database_failure_test.dart` end to end |
| Loading and error states | every cubit test; `page_states_test.dart` |
| Interchangeable implementations | `test/contracts`, run on Isar and in-memory |

### SOLID, as tests

* **SRP:** each calculator, rule, metric and use case has its own test
  file with no other collaborator than fakes.
* **OCP:** `test/solid/open_closed_test.dart` registers a metric and a
  validation rule that exist only in the test; the unchanged workflows use
  them.
* **LSP:** the contract suites run every implementation through the same
  behavioural tests.
* **ISP:** `test/solid/interface_segregation_test.dart` builds reports,
  budget progress and rules from reader-only implementations, and
  `SaveTransaction` from a separate reader and writer.
* **DIP:** `test/architecture/test_isolation_test.dart` fails if a domain,
  cubit or SOLID test imports Isar or the data layer, so use cases and
  cubits provably run on fakes.

Not covered by automated tests: `bootstrap()` and `openAppDatabase()`,
which need a device (platform locale, app documents folder). Everything
they call is tested through `initializeApp` on a real database.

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

## SOLID audit (December 2026)

An audit of the code (not the docs) found and fixed four problems; each has
a regression test.

| Principle | Problem found | Fix | Regression test |
|---|---|---|---|
| SRP | `CategoriesCubit` validated category names (blank, 30 characters): a business rule in presentation | `SaveCategory` use case | `save_category_test.dart` |
| ISP | `CategoriesCubit` received the full `CategoryRepository` but only read and saved, so it could archive or delete around `DeleteCategory` | depends on `CategoryReader` + `SaveCategory` + `DeleteCategory` | `categories_cubit_test.dart` ("needs only read access") |
| SRP | `BudgetsCubit` re-implemented "which categories can have a budget", duplicating `SetBudget` | `SetBudget.accepts` is the single rule, used by both | `budget_domain_test.dart` |
| LSP | the usage-checker test double was `const []` ("never in use"), so tests hard-deleted categories the app would archive; the real checkers' answers were untested | in-memory checkers + one contract run on Isar and in-memory | `category_usage_checker_contract.dart`, `injection_test.dart` |
| OCP | metric tiles shared one row: a 5th metric shrank each to 59 px on a small phone, so adding a metric meant changing the widget | tiles keep a minimum width and wrap | `open_closed_test.dart` (fails with the old widget: 42 px) |

Kept on purpose, after review:

* `SetBudget` depends on `BudgetRepository` but only calls `upsert`, and
  `BudgetsCubit` uses it only for `delete`. A `BudgetWriter` would still
  expose `upsert` to the cubit, so it would add an interface without
  removing the bypass; removing a budget has no rule to bypass.
* `TransactionListCubit` and `TransactionDetailsCubit` restore a deleted
  transaction with `TransactionWriter.save`, not `SaveTransaction`: Undo
  must put back the exact record, timestamps included, even if its category
  has since been archived.
* A metric that needs data outside `ReportData` (for example last month)
  means extending `ReportData`. That is a change to the input, not to the
  workflow, and is not worth anticipating.

## Known limitations

* One currency, taken from the device locale, with two decimal places.
* Budgets are per month; a new month starts empty until the user sets
  budgets or copies last month's.
* If every category is deleted, the defaults are created again on the next
  launch.
