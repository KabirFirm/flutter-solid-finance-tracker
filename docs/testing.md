# Testing

## Running

```bash
flutter test                              # whole suite
flutter test test/contracts test/data     # storage only (real Isar)
flutter test --coverage                   # writes coverage/lcov.info
flutter test tool/screenshots_test.dart --update-goldens   # re-render docs/screenshots
```

The Isar-backed tests call `Isar.initializeIsarCore(download: true)`, which
downloads the native Isar library for the host once (network needed the
first time). CI (`.github/workflows/ci.yml`) runs code generation and fails
on a diff, then checks formatting, `flutter analyze` and `flutter test
--coverage`.

**Current result:** 466 tests in 36 files, all passing. Line
coverage of hand-written code (generated `*.g.dart` / `*.freezed.dart`
excluded), measured from `lcov.info`: 96.3%.

## Layout

| Folder | What | Tools |
|---|---|---|
| `test/core`, `test/features/*/domain` | value objects, rules, calculators, metrics, use cases | `flutter_test`, fakes, `mocktail` |
| `test/features/*/presentation` | cubits | `bloc_test`, fakes, `mocktail` for injected failures |
| `test/features/page_states_test.dart` | every screen in its loading, empty, error and loaded state | `MockCubit` |
| `test/contracts` + `test/data` | shared repository and usage-checker contracts; mappers; storage errors | real Isar in a temp folder + in-memory fakes |
| `test/app` | workflows through the real router, screens, cubits and DI; startup and DI wiring on real Isar; database failure end to end; layout on small and large phones | `flutter_test` |
| `test/solid` | new strategies through unchanged workflows; reader-only consumers | `flutter_test` |
| `test/architecture` | import rules for `lib/` and for isolated tests | file scanning |
| `test/fakes`, `test/helpers` | in-memory repositories, test data builders, fixed clock, DI helper, page harness | |

## Conventions

* **Fakes for state, mocks for interactions.** In-memory repositories (which
  pass the same contracts as Isar) answer "what is stored now?";
  `mocktail` checks calls and injects failures.
* **Assert what is observable:** stored data, emitted states, text on
  screen. Call-count checks exist only where the requirement is about calls
  (no re-query when the same month or filter is requested).
* **Time is fixed** with `FixedClock`; nothing depends on the real date.
* **Production wiring in tests:** `registerInMemoryStorage` replaces only
  the storage stage; `registerApplication` is the app's own.

## Scenario map

| Scenario | Proved by |
|---|---|
| Adding income / expenses | `transaction_form_cubit_test.dart`; `workflows_test.dart` "add income"; `app_flow_test.dart` "add an expense" |
| Updating | `save_transaction_test.dart` (keeps `createdAt`); form cubit edit; workflow "update" |
| Deleting, with Undo | list and details cubit tests; workflows "delete by swiping, then undo"; app flow "search, open details, delete and undo" |
| Invalid input | `transaction_rules_test.dart`, `transaction_validator_test.dart`; form cubit; workflow "invalid input" |
| Monthly calculations | `calculators_test.dart`, `dashboard_usecases_test.dart`; workflow "monthly filtering" |
| Category calculations | `calculators_test.dart` (`CategoryExpenseCalculator`: ranking, shares, unknown categories) |
| Budget limits | `budget_domain_test.dart` (within, over, exactly at the limit); workflows "set a limit", "copy last month's budgets" |
| Empty database | contract "no match gives an empty list"; empty state of every cubit and screen; app start on an empty Isar (`injection_test.dart`) |
| Database failures | `storage_error_handling_test.dart`; cubit failure tests; `database_failure_test.dart` |
| Loading and error states | every cubit test; `page_states_test.dart` |
| Interchangeable implementations | `test/contracts/*` via `test/data/repository_contracts_test.dart` |
| Responsive layout | `app_flow_test.dart`: every screen at 320×568 with 1.5× text and at 430×932; an overflow fails |
| Readable colours | `test/core/presentation/category_style_test.dart`: every category colour reaches 3:1 contrast in both themes |

SOLID-specific tests are described per principle in
[solid-principles.md](solid-principles.md).

## Not covered

`bootstrap()` and `openAppDatabase()` need a device (platform locale,
documents folder). Everything they call runs in `injection_test.dart`
through `initializeApp` on a real database. No test runs on a device or
emulator.
