import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';

import '../../../helpers/fixed_clock.dart';
import '../../../helpers/test_data.dart';

class _MockReader extends Mock implements TransactionReader {}

class _MockWriter extends Mock implements TransactionWriter {}

class _MockValidator extends Mock implements TransactionValidator {}

void main() {
  final now = DateTime(2026, 3, 20, 18, 30);
  late _MockReader reader;
  late _MockWriter writer;
  late _MockValidator validator;
  late SaveTransaction saveTransaction;

  setUpAll(() => registerFallbackValue(aTransaction()));

  setUp(() {
    reader = _MockReader();
    writer = _MockWriter();
    validator = _MockValidator();
    saveTransaction = SaveTransaction(
      reader,
      writer,
      validator,
      FixedClock(now),
    );
    when(() => validator.validate(any())).thenAnswer((_) async {});
    when(() => writer.save(any())).thenAnswer((_) async => 7);
  });

  TransactionEntity savedTransaction() =>
      verify(() => writer.save(captureAny())).captured.single
          as TransactionEntity;

  test('a new transaction gets both timestamps set to now', () async {
    final id = await saveTransaction(anInput(title: 'Lunch'));

    expect(id, 7);
    final saved = savedTransaction();
    expect(saved.title, 'Lunch');
    expect(saved.createdAt, now);
    expect(saved.updatedAt, now);
    verifyNever(() => reader.getById(any()));
  });

  test('an update keeps createdAt and refreshes updatedAt', () async {
    final created = DateTime(2026, 3, 1, 9);
    when(() => reader.getById(3))
        .thenAnswer((_) async => aTransaction(id: 3, createdAt: created));

    await saveTransaction(anInput(id: 3, amountMinor: 999));

    final saved = savedTransaction();
    expect(saved.id, 3);
    expect(saved.amount.minorUnits, 999);
    expect(saved.createdAt, created);
    expect(saved.updatedAt, now);
  });

  test('updating a transaction that no longer exists fails', () async {
    when(() => reader.getById(3)).thenAnswer((_) async => null);

    await expectLater(
      saveTransaction(anInput(id: 3)),
      throwsA(isA<NotFoundException>()),
    );
    verifyNever(() => writer.save(any()));
  });

  test('trims the title and description, dropping a blank one', () async {
    await saveTransaction(anInput(title: '  Coffee ', description: '   '));

    final saved = savedTransaction();
    expect(saved.title, 'Coffee');
    expect(saved.description, isNull);
  });

  test('validates the final entity and saves nothing when invalid', () async {
    when(() => validator.validate(any())).thenThrow(
      ValidationException.single(field: 'title', message: 'Enter a title.'),
    );

    await expectLater(
      saveTransaction(anInput(title: '')),
      throwsA(isA<ValidationException>()),
    );
    verifyNever(() => writer.save(any()));
  });
}
