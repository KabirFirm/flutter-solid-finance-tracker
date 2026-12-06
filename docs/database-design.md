# Database design

Storage is [Isar](https://github.com/isar-community/isar) through the
maintained `isar_community` 3.4 fork (the original `isar` 3.1 supports only
Dart < 3). Isar types never leave `lib/features/*/data/` and `lib/app/`.

## Collections

```mermaid
erDiagram
  CategoryModel ||--o{ TransactionModel : "categoryId"
  CategoryModel ||--o{ BudgetModel : "categoryId"
  CategoryModel {
    Id id
    String name
    String type "enum by name"
    String iconKey
    int colorValue
    bool isArchived "indexed"
    bool isDefault
  }
  TransactionModel {
    Id id
    String title
    int amountMinor
    String type "enum by name"
    int categoryId "indexed"
    String description "nullable"
    DateTime transactionDate "indexed"
    DateTime createdAt
    DateTime updatedAt
  }
  BudgetModel {
    Id id
    int categoryId "unique with monthKey"
    int monthKey "yyyymm, indexed"
    int limitMinor
  }
```

| Collection | Index | Serves |
|---|---|---|
| `TransactionModel` | `transactionDate` | the month query behind every screen |
| | `categoryId` | `IsarTransactionCategoryUsage` ("is this category used?") |
| `CategoryModel` | `isArchived` | active-only listing |
| `BudgetModel` | (`categoryId`, `monthKey`) unique, `replace: true` | one budget per category and month; `put` becomes an upsert; delete by natural key |
| | `monthKey` | the month's budgets |

## Modelling choices

* **Money** is stored as integer minor units (`amountMinor`, `limitMinor`),
  never as a double.
* **Enums by name** (`@Enumerated(EnumType.name)`), so reordering
  `TransactionType` cannot corrupt data.
* **Months as `yyyymm` integers** (`MonthKey.of` / `MonthKey.decode` in
  `budget_mapper.dart`): sortable, indexable, and exact.
* **Plain `int` foreign keys, not `IsarLink`.** Links load lazily and are
  awkward to map and fake. Isar does not enforce the references, so the
  domain does: `DeleteCategory` archives a category that any
  `CategoryUsageChecker` reports in use, and validation rejects archived or
  unknown categories for new entries.
* **Budgets have no domain id.** (category, month) is the identity; the
  Isar `Id` is an auto-increment detail that the mapper drops.
* **Models are schema only.** Conversion lives in
  `data/mappers/*_mapper.dart` as extension methods, so entities stay free
  of Isar and mapping is unit-tested without a database.

## Queries

| Need | Query |
|---|---|
| A month's transactions, optionally by type, category and search text | `filter().transactionDateBetween(start, end, includeUpper: false)` plus `.optional(...)` clauses; search is `titleContains` / `descriptionContains` with `caseSensitive: false` |
| Ordering | newest date first, then highest id, applied in Dart after the query: Isar cannot sort by its `Id` field |
| Categories | `filter().optional(!includeArchived, isArchivedEqualTo(false))`, sorted by name ignoring case in Dart |
| A month's budgets | `where().monthKeyEqualTo(MonthKey.of(month))` |
| Usage checks | `where().categoryIdEqualTo(id).isNotEmpty()` and `categoryIdEqualToAnyMonthKey(id)` |

All reads are `watch(fireImmediately: true)` streams, which is what makes the
UI reactive. `TransactionFilter.matches` is the reference meaning of a
transaction query; the in-memory fake uses it directly and the shared
contract suite proves the Isar query returns the same rows.

## Errors

Every repository call goes through `guardStorage` (futures) or
`guardStorageStream` (streams) in `lib/core/data/storage_guard.dart`. They
turn an `IsarError` into the domain's `StorageException`, keeping the Isar
error as `cause`. The stream guard also catches the error Isar throws
*synchronously* while building a query on a closed database. Errors that are
not from Isar pass through unchanged.

## Lifecycle

* `openDatabase(directory:)` in `lib/app/database.dart` opens all three
  schemas. The app passes the documents folder (`openAppDatabase`); tests
  pass a temporary folder, so they exercise the same setup.
* The Isar Inspector is requested, and Isar tree-shakes it out of profile
  and release builds.
* On first start `CategorySeeder` adds 11 default categories when the
  table is empty, archived rows included. It runs through the
  `CategoryRepository` interface, so it seeds fakes the same way.
* **Schema changes:** none have shipped yet. Isar applies additive changes
  (new collections, fields, indexes) automatically; a renamed or retyped
  field would need a migration step at startup, which does not exist today.

## Tests

* `test/contracts/*` on real Isar (temporary folder) and on the fakes.
* `test/data/mapper_test.dart`: every field both ways, without a database.
* `test/data/storage_error_handling_test.dart`: every repository and usage
  checker operation on a closed database.
* `test/app/database_failure_test.dart`: the running app on a closed
  database shows the storage message on every screen.
