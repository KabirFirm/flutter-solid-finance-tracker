# Architecture

How the app is structured and how a request flows through it. Rationale for
each choice is in [architectural-decisions.md](architectural-decisions.md).

## Scope

An offline, single-user, single-currency finance tracker for Android and
iOS. No backend, accounts or network access.

## Layers

```mermaid
flowchart TB
  subgraph Presentation["presentation/ (Flutter)"]
    P[Pages & widgets] --> C[Cubits]
  end
  subgraph Domain["domain/ (plain Dart)"]
    UC[Use cases] --> R[Repository interfaces]
    UC --> CALC[Calculators, rules, metrics]
    E[Entities & value objects]
  end
  subgraph Data["data/ (Isar)"]
    IR[Isar repositories] --> M[Mappers] --> MOD[Isar models]
  end
  C --> UC
  C --> R
  IR -. implements .-> R
  APP["app/ composition root: DI, router, theme"] --> Presentation
  APP --> Data
```

| Layer | May import | Enforced by |
|---|---|---|
| `domain/` | `dart:*`, `freezed_annotation`, `meta`, other domain code | `test/architecture/domain_purity_test.dart` |
| `data/` | its own domain, Isar | review |
| `presentation/` | domain, Flutter, `flutter_bloc`, `go_router`; never Isar, GetIt or `data/` | `test/architecture/presentation_boundary_test.dart` |
| `app/` | everything; the only place concrete classes are wired | |

**Between features** a feature imports only another feature's `domain/`, and
dependencies point one way: `transactions → categories`,
`budgets → categories, transactions`, `dashboard → all`. Categories depends on
nothing; it learns whether a category is still used through a port it owns,
`CategoryUsageChecker`, which transactions and budgets implement.

## Folder structure

```
lib/
  main.dart              runApp(await bootstrap())
  app/
    bootstrap.dart       locale, database, initializeApp
    di/                  injection.dart + one module per feature
    router.dart          GoRouter; route builders create cubits
    app.dart, app_shell.dart, theme.dart, routes.dart, database.dart
  core/
    domain/              Money, YearMonth, DateRange, Clock, AppException, combineLatest
    data/                storage_guard.dart (IsarError → StorageException)
    presentation/        formatters, colours, SelectedMonthCubit, shared widgets
  features/
    transactions/        domain / data / presentation
    categories/          domain / data / presentation
    budgets/             domain / data / presentation
    dashboard/           domain / presentation (reads other features' data)
test/
  contracts/  fakes/  helpers/          shared test infrastructure
  architecture/  solid/                 structural and SOLID tests
  core/  features/  data/  app/          unit, cubit, widget, data and workflow tests
tool/screenshots_test.dart              renders docs/screenshots
```

## Domain model

| Type | Notes |
|---|---|
| `Money` | Integer minor units (cents). Doubles appear only in ratios and display. |
| `YearMonth`, `DateRange` | Ranges include the start and exclude the end. |
| `TransactionEntity` | id, title, amount (always positive), type, categoryId, description, transactionDate, createdAt, updatedAt; `signedAmount` applies the direction. |
| `TransactionInput` | What the user submits; no timestamps, so callers cannot forge them. |
| `TransactionFilter` | Date range plus optional type, category and search text. `matches()` defines its meaning for every repository. |
| `CategoryEntity` | `iconKey` and `colorValue` instead of Flutter types; can be archived. |
| `BudgetEntity` | (categoryId, month) is the natural key; `monthlyLimit`. |
| Read models | `TransactionTotals`, `CategoryExpense`, `BudgetProgress`, `CategorizedTransaction`, `MonthlyReport`, `MonthlyTrendPoint`, sealed `MetricValue`. Calculated, never stored. |
| `AppException` | Sealed: `ValidationException` (field-level issues), `NotFoundException`, `StorageException`. |

## Use cases

Eight, each because it enforces a rule, coordinates repositories or derives
data. Plain callable classes, no base class.

| Use case | Why it exists |
|---|---|
| `SaveTransaction` | Trims input, stamps `createdAt` (kept on update) and `updatedAt` from `Clock`, runs `TransactionValidator`, saves. |
| `SaveCategory` | Name rules: trimmed, not blank, at most 30 characters. |
| `DeleteCategory` | Archives a category any `CategoryUsageChecker` reports in use; deletes it otherwise. |
| `SetBudget` | Positive limit; active expense category (`SetBudget.accepts`). |
| `CopyBudgetsFromPreviousMonth` | Copies through `SetBudget`, keeps existing budgets, reports skipped ones. |
| `WatchBudgetProgress` | Budgets + categories + spending → progress per budget. |
| `WatchMonthlyReport` | Totals, spending by category, every registered `ReportMetric`, latest transactions. |
| `WatchMonthlyTrend` | Totals for the last N months. |

Listing, deleting and restoring transactions, and removing a budget, have no
rules; cubits call the repository interface for those.

## Request flow: saving a transaction

```mermaid
sequenceDiagram
  participant Page as TransactionFormPage
  participant Cubit as TransactionFormCubit
  participant UC as SaveTransaction
  participant V as TransactionValidator
  participant Repo as TransactionWriter (Isar)
  Page->>Cubit: submit()
  Cubit->>Cubit: parse amount, require a category (input format only)
  Cubit->>UC: call(TransactionInput)
  UC->>UC: trim, stamp createdAt / updatedAt
  UC->>V: validate(entity)
  V-->>UC: ValidationException (all broken rules) or ok
  UC->>Repo: save(entity)
  Repo-->>Cubit: stream update reaches every watching cubit
  Cubit-->>Page: status saved → BlocConsumer pops the route
```

Screens are reactive: repositories expose `watch` streams that emit on every
change, so the list, overview and budgets update without manual refresh.

## Presentation

| Cubit | Screen | Depends on |
|---|---|---|
| `DashboardCubit` | Overview | `WatchMonthlyReport`, `WatchMonthlyTrend` |
| `TransactionListCubit` | Transactions | `TransactionReader`, `TransactionWriter`, `CategoryReader` |
| `TransactionDetailsCubit` | Details | `TransactionReader`, `TransactionWriter`, `CategoryReader` |
| `TransactionFormCubit` | Add / edit | `SaveTransaction`, `TransactionReader`, `CategoryReader`, `Clock` |
| `BudgetsCubit` | Budgets | `WatchBudgetProgress`, `SetBudget`, `CopyBudgetsFromPreviousMonth`, `BudgetRepository`, `CategoryReader` |
| `CategoriesCubit` | Categories | `CategoryReader`, `SaveCategory`, `DeleteCategory` |
| `SelectedMonthCubit` | shared month switcher | `Clock` |

* **States** are immutable Freezed classes. Screen states are sealed unions
  (`loading`, `empty`, `loaded`, `failure`), so a page `switch` that misses a
  case does not compile.
* **Errors:** stream errors become the `failure` state; actions return a
  message instead of throwing. `errorMessageOf` shows an `AppException`'s own
  message and a generic one for anything else.
* **No redundant work:** value-equal states are not re-emitted; asking for
  the month already shown does nothing; changing a filter replaces only the
  transaction query.
* **Bloc widgets:** `BlocBuilder` to render, `BlocListener` for the month
  switcher and the search box, `BlocConsumer` where an action closes a screen
  (save, delete).

## Dependency injection

`lib/app/di/injection.dart` registers in stages; each feature module adds
its part to each stage.

| Stage | Registered | Lifetime |
|---|---|---|
| 1 Database | `Isar` | singleton |
| 2 Data sources | none (see decisions) | |
| 3 Storage | repositories against their interfaces; `List<CategoryUsageChecker>` | lazy singleton |
| 4 Domain | `Clock`, reader/writer views, validator and rules, `List<ReportMetric>`, seeder, use cases | singleton / lazy singleton |
| 5 Presentation | cubits | factory |
| 6 Application | `MoneyFormatter`, `GoRouter` | singleton / lazy singleton |

`configureDependencies` runs all stages. Tests replace stage 3 with
`registerInMemoryStorage` and call the production `registerApplication`
(stages 4–6) unchanged. GetIt is called only in `lib/app/`; the route
builders in `router.dart` are the one place that resolves cubits.

```mermaid
flowchart LR
  subgraph Presentation
    TLC[TransactionListCubit]
    TDC[TransactionDetailsCubit]
    TFC[TransactionFormCubit]
    CC[CategoriesCubit]
    BC[BudgetsCubit]
    DC[DashboardCubit]
  end
  subgraph Domain
    ST[SaveTransaction] --> TV[TransactionValidator + rules]
    SC[SaveCategory]
    DEL[DeleteCategory]
    CB[CopyBudgets] --> SB[SetBudget]
    WBP[WatchBudgetProgress]
    WMR[WatchMonthlyReport] --> RM["List&lt;ReportMetric&gt;"]
    WMT[WatchMonthlyTrend]
  end
  subgraph Interfaces["Domain interfaces"]
    TR[TransactionReader / Writer]
    CR[CategoryReader / Repository]
    BR[BudgetReader / Repository]
    UCK[CategoryUsageChecker]
  end
  subgraph Storage["Isar (or in-memory in tests)"]
    DB[(Isar)]
  end
  TLC & TDC --> TR & CR
  TFC --> ST & TR & CR
  CC --> CR & SC & DEL
  BC --> WBP & SB & CB & BR & CR
  DC --> WMR & WMT
  ST --> TR
  TV --> TR & CR
  SC & DEL --> CR
  DEL --> UCK
  SB --> BR & CR
  WBP & WMR --> TR & CR & BR
  WMT --> TR
  TR & CR & BR & UCK -. implemented by .-> DB
```

The graph has no cycles; `test/app/injection_test.dart` resolves every
registration on a real database.
