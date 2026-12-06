import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/date_range.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';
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
  final march = TransactionFilter.month(march2026);

  setUp(() async => repository = await create());
  if (dispose != null) tearDown(dispose);

  test('save stores every field and assigns an id to a new one', () async {
    final transaction = aTransaction(
      title: 'Bread',
      description: 'Sourdough',
      createdAt: DateTime(2026, 3, 1, 9, 30),
      updatedAt: DateTime(2026, 3, 2, 10, 45),
    );

    final id = await repository.save(transaction);

    expect(await repository.getById(id), transaction.copyWith(id: id));
  });

  test('save with an existing id replaces that transaction', () async {
    final id = await repository.save(aTransaction(amountMinor: 1000));

    await repository.save(aTransaction(id: id, amountMinor: 2500));

    expect((await repository.getById(id))!.amount.minorUnits, 2500);
    expect(await repository.watch(march).first, hasLength(1));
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

  test('watch includes the start and excludes the end', () async {
    await repository.save(
      aTransaction(transactionDate: DateTime(2026, 2, 28, 23, 59)),
    );
    final atStart = await repository.save(
      aTransaction(transactionDate: DateTime(2026, 3)),
    );
    await repository.save(aTransaction(transactionDate: DateTime(2026, 4)));

    final result = await repository.watch(march).first;

    expect(result.map((t) => t.id), [atStart]);
  });

  test('watch lists newest first, then highest id first', () async {
    final older = await repository.save(
      aTransaction(transactionDate: DateTime(2026, 3, 1)),
    );
    final sameDayA = await repository.save(
      aTransaction(transactionDate: DateTime(2026, 3, 9)),
    );
    final sameDayB = await repository.save(
      aTransaction(transactionDate: DateTime(2026, 3, 9)),
    );

    final result = await repository.watch(march).first;

    expect(result.map((t) => t.id), [sameDayB, sameDayA, older]);
  });

  test('watch emits immediately and again after changes', () async {
    final expectation = expectLater(
      repository.watch(march).map((list) => list.length),
      emitsInOrder([0, 1, 0]),
    );
    await pumpEventQueue();
    final id = await repository.save(aTransaction());
    await pumpEventQueue();
    await repository.delete(id);

    await expectation;
  });

  test('a range with no transactions emits an empty list', () async {
    await repository.save(aTransaction());
    final empty = DateRange(start: DateTime(2020), end: DateTime(2020, 2));

    expect(
      await repository.watch(TransactionFilter(range: empty)).first,
      isEmpty,
    );
  });

  group('filtering', () {
    late int salary;
    late int groceries;
    late int dining;

    setUp(() async {
      salary = await repository.save(
        aTransaction(type: TransactionType.income, categoryId: 9),
      );
      groceries = await repository.save(aTransaction(categoryId: 1));
      dining = await repository.save(aTransaction(categoryId: 2));
      await repository.save(
        aTransaction(categoryId: 1, transactionDate: DateTime(2026, 4, 2)),
      );
    });

    Future<List<int?>> idsFor(TransactionFilter filter) async =>
        (await repository.watch(filter).first).map((t) => t.id).toList();

    test('by type', () async {
      expect(
        await idsFor(
          TransactionFilter.month(march2026, type: TransactionType.income),
        ),
        [salary],
      );
      expect(
        await idsFor(
          TransactionFilter.month(march2026, type: TransactionType.expense),
        ),
        [dining, groceries],
      );
    });

    test('by category, still limited to the range', () async {
      expect(await idsFor(TransactionFilter.month(march2026, categoryId: 1)), [
        groceries,
      ]);
    });

    test('by type and category together', () async {
      expect(
        await idsFor(
          TransactionFilter.month(
            march2026,
            type: TransactionType.income,
            categoryId: 1,
          ),
        ),
        isEmpty,
      );
    });

    test('by search text in the title or description, any case', () async {
      final rent = await repository.save(aTransaction(title: 'Monthly RENT'));
      final note = await repository.save(
        aTransaction(title: 'Transfer', description: 'rent for March'),
      );

      expect(
        await idsFor(TransactionFilter.month(march2026, search: '  rent ')),
        [note, rent],
      );
      expect(
        await idsFor(TransactionFilter.month(march2026, search: 'nothing')),
        isEmpty,
      );
    });

    test('search ignores case beyond ASCII', () async {
      final id = await repository.save(aTransaction(title: 'CAFÉ CRÈME'));
      expect(
        await idsFor(TransactionFilter.month(march2026, search: 'café crème')),
        [id],
      );
    });

    test('search treats * and ? as plain characters', () async {
      await repository.save(aTransaction(title: 'Plain title'));
      final star = await repository.save(aTransaction(title: 'Promo *50*'));
      expect(await idsFor(TransactionFilter.month(march2026, search: '*')), [
        star,
      ]);
      expect(
        await idsFor(TransactionFilter.month(march2026, search: 'P?ain')),
        isEmpty,
      );
    });

    test('search combines with the other filters', () async {
      await repository.save(aTransaction(title: 'Rent', categoryId: 3));

      expect(
        await idsFor(
          TransactionFilter.month(march2026, search: 'rent', categoryId: 1),
        ),
        isEmpty,
      );
    });

    test('a category with no transactions gives an empty list', () async {
      expect(
        await idsFor(TransactionFilter.month(march2026, categoryId: 42)),
        isEmpty,
      );
    });
  });
}
