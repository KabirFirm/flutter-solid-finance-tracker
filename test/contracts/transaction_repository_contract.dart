import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/date_range.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';

import '../helpers/test_data.dart';

/// The behaviour documented on [TransactionReader] and [TransactionWriter].
///
/// Every implementation runs this same suite, so any of them can stand in
/// for another (Liskov substitution).
void transactionRepositoryContract({
  required Future<TransactionRepository> Function() create,
  Future<void> Function()? dispose,
}) {
  late TransactionRepository repository;
  final march = DateRange(start: DateTime(2026, 3), end: DateTime(2026, 4));

  setUp(() async => repository = await create());
  if (dispose != null) tearDown(dispose);

  test('save assigns an id to a new transaction', () async {
    final id = await repository.save(aTransaction(note: 'Bread'));

    final stored = await repository.getById(id);
    expect(stored, aTransaction(id: id, note: 'Bread'));
  });

  test('save with an existing id replaces that transaction', () async {
    final id = await repository.save(aTransaction(amountMinor: 1000));

    await repository.save(aTransaction(id: id, amountMinor: 2500));

    expect((await repository.getById(id))!.amount.minorUnits, 2500);
    expect(await repository.watchInRange(march).first, hasLength(1));
  });

  test('getById returns null for an unknown id', () async {
    expect(await repository.getById(999), isNull);
  });

  test('delete removes the transaction and ignores unknown ids', () async {
    final id = await repository.save(aTransaction());

    await repository.delete(id);
    await repository.delete(999);

    expect(await repository.getById(id), isNull);
  });

  test('watchInRange includes the start and excludes the end', () async {
    await repository.save(aTransaction(date: DateTime(2026, 2, 28, 23, 59)));
    final atStart = await repository.save(
      aTransaction(date: DateTime(2026, 3)),
    );
    await repository.save(aTransaction(date: DateTime(2026, 4)));

    final result = await repository.watchInRange(march).first;

    expect(result.map((t) => t.id), [atStart]);
  });

  test('watchInRange lists newest first, then highest id first', () async {
    final older = await repository.save(
      aTransaction(date: DateTime(2026, 3, 1)),
    );
    final sameDayA = await repository.save(
      aTransaction(date: DateTime(2026, 3, 9)),
    );
    final sameDayB = await repository.save(
      aTransaction(date: DateTime(2026, 3, 9)),
    );

    final result = await repository.watchInRange(march).first;

    expect(result.map((t) => t.id), [sameDayB, sameDayA, older]);
  });

  test('watchInRange emits immediately and again after changes', () async {
    final emissions = repository.watchInRange(march);

    final expectation = expectLater(
      emissions.map((list) => list.length),
      emitsInOrder([0, 1, 0]),
    );
    await pumpEventQueue();
    final id = await repository.save(aTransaction());
    await pumpEventQueue();
    await repository.delete(id);

    await expectation;
  });
}
