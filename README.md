<img src="android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" alt="App icon" width="96">

# Personal Finance Tracker

An offline Flutter app for tracking income, expenses and monthly budgets,
built as a reference implementation of **feature-first Clean Architecture**
and the five **SOLID** principles, with tests that enforce both.

No backend, no accounts, no network: data stays on the device in Isar.

## Download

**[Get the latest Android APK](https://github.com/KabirFirm/flutter-solid-finance-tracker/releases/latest)**,
open it on your phone and tap Install (allow installing unknown apps if
asked). The app is called **MyFinance** on your home screen. To update,
install a newer APK over the old one; your data is kept.

Releasing a version: bump `version:` in `pubspec.yaml`, then push a matching
tag (`git tag v1.0.0 && git push origin v1.0.0`).
`.github/workflows/release.yml` tests, builds, signs and publishes the APK.

## Features

* **Transactions:** add, edit and delete income and expenses with title,
  amount, category, date and optional description. The list is grouped by
  day, searchable by title or description, and filterable by month, type
  and category. Details screen; delete with Undo (swipe or from details).
* **Validation:** every broken rule is reported on its field at once (blank
  title, non-positive amount, future date, category of the wrong type or
  archived).
* **Categories:** 11 defaults on first start, plus custom ones. Deleting a
  category still used by transactions or budgets archives it instead, so
  history keeps its labels.
* **Budgets:** a limit per expense category per month, with progress,
  amount left, an over-budget indicator, and "copy last month's budgets".
* **Overview:** balance, income and expenses; savings rate, average daily
  spending and budgets over limit; spending by category (pie chart); latest
  transactions; income vs expenses for the last six months (bar chart).
* Material 3, light and dark themes, checked on 320 px phones with large
  text.

## Screenshots

Rendered from the real app (its widgets, router, cubits and use cases) by
[`tool/screenshots_test.dart`](tool/screenshots_test.dart) with demo data
entered through the app's own use cases. They are widget-test renders, not
device captures.

| Overview | Overview, continued | Dark theme |
|---|---|---|
| ![Overview](docs/screenshots/overview.png) | ![Spending breakdown and recent transactions](docs/screenshots/overview_charts.png) | ![Overview in dark theme](docs/screenshots/overview_dark.png) |

| Transactions | Details | Validation |
|---|---|---|
| ![Transactions](docs/screenshots/transactions.png) | ![Transaction details](docs/screenshots/transaction_details.png) | ![Field errors from the domain rules](docs/screenshots/add_transaction_validation.png) |

| Budgets | Categories |
|---|---|
| ![Budgets with one over limit](docs/screenshots/budgets.png) | ![Categories](docs/screenshots/categories.png) |

## Technology stack

| | |
|---|---|
| Framework | Flutter 3.47, Dart 3.13 |
| State | `flutter_bloc` (Cubit) |
| Storage | `isar_community` 3.4 |
| DI | `get_it`, composition root only |
| Navigation | `go_router` (`StatefulShellRoute` for the bottom bar) |
| Models | `freezed` (entities, sealed states) |
| Charts | `fl_chart` |
| Formatting | `intl` (device-locale currency and dates) |
| Tests | `flutter_test`, `bloc_test`, `mocktail` |

## Architecture overview

Each feature (`transactions`, `categories`, `budgets`, `dashboard`) has
three layers. The domain is plain Dart and owns the repository interfaces;
the data layer implements them with Isar; presentation sees only the
domain. `lib/app/` is the composition root and the only code that names
concrete classes.

```mermaid
flowchart LR
  subgraph presentation
    Pages --> Cubits
  end
  subgraph domain["domain (plain Dart)"]
    UseCases[Use cases] --> Interfaces[Repository interfaces]
    UseCases --> Rules[Rules, calculators, metrics]
  end
  subgraph data
    IsarRepos[Isar repositories] --> Isar[(Isar)]
  end
  Cubits --> UseCases
  Cubits --> Interfaces
  IsarRepos -. implements .-> Interfaces
  App["app/ (DI, router)"] --> presentation
  App --> data
```

Saving a transaction: `TransactionFormCubit` parses the input →
`SaveTransaction` trims it, stamps times from `Clock` and runs every
`TransactionRule` → `TransactionWriter.save` → Isar's `watch` stream
updates every screen that shows the month.

Details: [docs/architecture.md](docs/architecture.md).

## Folder structure

```
lib/
  app/                composition root: bootstrap, DI modules, router, theme
  core/               Money, YearMonth, Clock, errors, storage guard, shared widgets
  features/
    transactions/     domain/  data/  presentation/
    categories/       domain/  data/  presentation/
    budgets/          domain/  data/  presentation/
    dashboard/        domain/  presentation/
test/
  contracts/ fakes/ helpers/        shared test infrastructure
  architecture/ solid/              structural and SOLID tests
  core/ features/ data/ app/        unit, cubit, widget, data and workflow tests
tool/screenshots_test.dart          renders docs/screenshots
tool/generate_app_icon.py           draws the Android and iOS launcher icons
docs/                               architecture, SOLID, database, testing, decisions
```

## SOLID at a glance

| Principle | In the code | Proved by |
|---|---|---|
| Single responsibility | rules, `TransactionValidator`, `SaveTransaction` and the form cubit each do one part of saving; calculators are pure | a test file per responsibility |
| Open/closed | new `ReportMetric`, `TransactionRule` or `CategoryUsageChecker` = new class + one DI entry | `test/solid/open_closed_test.dart` |
| Liskov substitution | Isar and in-memory repositories pass the same contract suites | `test/contracts/` |
| Interface segregation | reports and rules get `*Reader` interfaces; `CategoriesCubit` gets a reader and use cases | `test/solid/interface_segregation_test.dart` |
| Dependency inversion | domain owns the interfaces and the `CategoryUsageChecker` port; only `lib/app/` names Isar classes | `test/architecture/` |

With code excerpts and the designs avoided:
[docs/solid-principles.md](docs/solid-principles.md).

## Installation

Requires Flutter 3.47 (Dart 3.13) and an Android or iOS target; Isar has no
web support.

```bash
git clone https://github.com/KabirFirm/flutter-solid-finance-tracker.git
cd flutter-solid-finance-tracker
flutter pub get
flutter run
```

Generated files are committed, so no code generation is needed to run.

## Code generation

Needed after changing a Freezed class or an Isar model:

```bash
dart run build_runner build --delete-conflicting-outputs
```

CI regenerates and fails if the committed output differs.

## Testing

```bash
flutter test               # all tests
flutter test --coverage    # writes coverage/lcov.info
flutter test tool/screenshots_test.dart --update-goldens   # re-render screenshots
```

466 tests, all passing; 96.3% line coverage of hand-written code,
measured. Isar-backed tests download the native Isar library on first run.
The suite covers domain units, cubits (`bloc_test`), every screen state,
repository contracts on real Isar and fakes, user workflows through the real
router and DI, a database failing under the running app, layouts on small
phones, and architecture rules. Scenario-by-scenario map:
[docs/testing.md](docs/testing.md).

## Known limitations

* One currency, from the device locale, with two decimal places.
* UI text is English only; numbers and dates follow the device locale.
* Android and iOS only (Isar has no web support).
* No export, backup or sync: uninstalling the app deletes the data.
* No recurring transactions, transfers or multiple accounts.
* Archived categories cannot be restored from the UI.
* Budgets are per month; a new month is empty until budgets are set or
  copied from the previous month.
* Defaults are re-created only if the category table is completely empty
  (archived categories count).
* No schema migrations yet; Isar applies additive schema changes only.
* Search matches substrings of title and description; no fuzzy matching.
* Automated tests run in the Flutter test environment; there are no
  on-device (`integration_test`) runs.

## Documentation

* [Architecture](docs/architecture.md)
* [SOLID principles](docs/solid-principles.md)
* [Database design](docs/database-design.md)
* [Testing](docs/testing.md)
* [Architectural decisions](docs/architectural-decisions.md)
