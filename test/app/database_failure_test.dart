import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/app/bootstrap.dart';
import 'package:personal_finance_management/core/data/storage_guard.dart';

import '../helpers/fixed_clock.dart';
import '../helpers/isar_test_database.dart';

/// A real database failure, end to end: real Isar repositories, cubits and
/// screens. The database is closed under the running app, so every query
/// fails inside Isar; each screen must show the storage message instead of
/// crashing or leaking an Isar error.
void main() {
  testWidgets('every screen reports an unreadable database', (tester) async {
    final sl = GetIt.asNewInstance();
    late Isar isar;
    final app = await tester.runAsync(() async {
      isar = await openTestIsar();
      final app = await initializeApp(
        sl,
        database: isar,
        locale: 'en_US',
        clock: FixedClock(DateTime(2026, 3, 15, 12)),
      );
      await isar.close(deleteFromDisk: true);
      return app;
    });

    await tester.pumpWidget(app!);
    await tester.pumpAndSettle();
    expect(find.text(storageFailureMessage), findsOneWidget);

    for (final tab in ['Transactions', 'Budgets', 'Categories']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(find.text(storageFailureMessage), findsOneWidget, reason: tab);
      expect(find.textContaining('IsarError'), findsNothing, reason: tab);
    }

    // Adding a transaction cannot even load its categories; the form
    // opens and says why instead of failing silently.
    await tester.tap(find.text('Transactions').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text(storageFailureMessage), findsOneWidget);

    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async {
      await sl.reset();
      await closeTestIsar(isar);
    });
  });
}
