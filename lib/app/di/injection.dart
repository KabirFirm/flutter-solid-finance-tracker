import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';

import '../../core/domain/clock.dart';
import 'modules/budgets_module.dart';
import 'modules/categories_module.dart';
import 'modules/core_module.dart';
import 'modules/dashboard_module.dart';
import 'modules/transactions_module.dart';

/// The composition root: the only code that knows every concrete class.
///
/// Registration runs in stages, each feature contributing to each stage:
///
/// 1. database
/// 2. data sources: none. Repositories query Isar directly (see
///    docs/architectural-decisions.md, "Where abstractions were intentionally
///    avoided")
/// 3. repositories, registered against their domain interfaces
/// 4. domain: repository views, validation, metrics, use cases
/// 5. cubits (factories)
/// 6. application-level objects: money formatter, router
///
/// Everything except the database, clock and formatter is registered
/// lazily, so the stages document dependencies more than they enforce them.
/// What they guarantee is that every stage depends only on earlier ones.
void configureDependencies(
  GetIt sl, {
  required Isar database,
  required String locale,
  Clock clock = const SystemClock(),
}) {
  CoreModule.registerDatabase(sl, database);
  registerIsarStorage(sl);
  registerApplication(sl, locale: locale, clock: clock);
}

/// Stage 3 with Isar. Tests register in-memory repositories instead and
/// then call [registerApplication] unchanged.
void registerIsarStorage(GetIt sl) {
  TransactionsModule.registerStorage(sl);
  CategoriesModule.registerStorage(sl);
  BudgetsModule.registerStorage(sl);
}

/// Stages 4 to 6: everything that sits on top of the repositories. Needs
/// only the repository abstractions, so it works with any storage.
void registerApplication(
  GetIt sl, {
  required String locale,
  Clock clock = const SystemClock(),
}) {
  CoreModule.registerServices(sl, clock: clock);

  TransactionsModule.registerDomain(sl);
  CategoriesModule.registerDomain(sl);
  BudgetsModule.registerDomain(sl);
  DashboardModule.registerDomain(sl);

  TransactionsModule.registerPresentation(sl);
  CategoriesModule.registerPresentation(sl);
  BudgetsModule.registerPresentation(sl);
  DashboardModule.registerPresentation(sl);

  CoreModule.registerApplication(sl, locale: locale);
}
