# Personal Finance Tracker

An offline Flutter app for tracking income, expenses and monthly budgets. It is
built as a showcase of **Clean Architecture** and all five **SOLID**
principles, each one pointing at real classes rather than diagrams.

No backend, no accounts, no network: everything is stored on the device with
Isar.

## Features

* **Transactions:** add, edit and delete income or expenses, grouped by day;
  search by title or description; filter by month, type and category; a
  details screen; swipe to delete with Undo.
* **Categories:** default categories are created on first run, and you can add
  your own. A category still in use is archived instead of deleted, so history
  stays intact.
* **Budgets:** a limit per expense category for each month, with a progress
  bar, an over-budget warning and "copy last month's budgets".
* **Overview:** month totals; savings rate, average daily spending and budgets
  over limit; a spending-by-category pie chart; and a 6-month income vs
  expenses bar chart; and the month's latest transactions.
* Material 3 with light and dark themes, checked on small and large phones
  and with large text.

## Getting started

Requires Flutter 3.47 / Dart 3.13.

```bash
flutter pub get
flutter run                      # Android or iOS (Isar does not support web)
flutter test                     # the Isar tests download the Isar core library once
dart run build_runner build -d   # after changing a Freezed or Isar class
```

Generated files (`*.g.dart`, `*.freezed.dart`) are committed so the code can be
read on GitHub; CI checks that they are up to date.

## Architecture at a glance

```
lib/
  app/        composition root: DI, router, theme       ← knows everything
  core/       Money, YearMonth, Clock, errors, shared widgets
  features/
    transactions/  categories/  budgets/  dashboard/
      domain/        entities, repository interfaces, use cases (plain Dart)
      data/          Isar models and repository implementations
      presentation/  cubits, pages, widgets
```

`presentation → domain ← data`. The domain never imports Flutter, Isar or
GetIt, and a test enforces it. The full design, including trade-offs, is in
[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## SOLID in this codebase

| Principle | Where to look |
|---|---|
| **S**ingle responsibility | Validation ([rules](lib/features/transactions/domain/validation/transaction_rules.dart), [`TransactionValidator`](lib/features/transactions/domain/validation/transaction_validator.dart)), calculation ([calculators](lib/features/transactions/domain/calculators/)) and storage are separate; [`SaveTransaction`](lib/features/transactions/domain/usecases/save_transaction.dart) only coordinates them. |
| **O**pen/closed | New overview figures are [`ReportMetric`](lib/features/dashboard/domain/metrics/report_metric.dart) strategies; new rules are [`TransactionRule`](lib/features/transactions/domain/validation/transaction_rule.dart)s; new features that reference categories plug into [`DeleteCategory`](lib/features/categories/domain/usecases/delete_category.dart) as `CategoryUsageChecker`s. None of the consuming classes change. |
| **L**iskov substitution | The Isar and in-memory repositories pass the **same** [contract suites](test/contracts/), so either can replace the other. |
| **I**nterface segregation | Reports and validation depend on [`TransactionReader`](lib/features/transactions/domain/repositories/transaction_repository.dart), `CategoryReader` and `BudgetReader`, so they cannot write. |
| **D**ependency inversion | Use cases depend on interfaces the domain owns; Isar lives only in `data/` and [`injection.dart`](lib/app/di/injection.dart). The [end-to-end test](test/app/app_flow_test.dart) runs the real app on in-memory storage by swapping one registration function. |

## Testing

445 tests in 35 files, all passing. Measured line coverage of hand-written
code (generated files excluded) is 96.3%; run `flutter test --coverage` to
reproduce it.

* unit tests for value objects, validation rules, calculators, report
  metrics and use cases, all on in-memory fakes;
* `bloc_test` cubit tests: loading, empty, loaded, failure (injected with
  mocktail), user actions, filtering, and no duplicate emissions or reloads;
* repository and category-usage contract suites run against **real Isar**
  and the fakes;
* mapper tests, and error-handling tests on a closed database;
* widget tests for every screen's loading, empty, error and loaded states;
* workflows through the real router, screens and DI: add income and
  expenses, invalid input, edit, delete and undo, search, month switching,
  budgets (set, remove, copy) and categories (create, archive, delete);
* a database closed under the running app: every screen shows the storage
  message;
* every screen laid out on a 320 px phone with 1.5× text;
* SOLID tests: new strategies through unchanged workflows, consumers built
  from reader-only interfaces;
* architecture tests on the imports of `lib/` and of the isolated tests.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md#testing-strategy) for which
test proves each scenario.

## Tech

Flutter · Dart 3 · flutter_bloc (Cubit) · get_it · isar_community · freezed ·
fl_chart · go_router · mocktail · bloc_test
