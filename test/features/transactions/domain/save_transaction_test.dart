import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/transaction_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';

import '../../../helpers/test_data.dart';

class _MockWriter extends Mock implements TransactionWriter {}

class _MockRule extends Mock implements TransactionRule {}

void main() {
  late _MockWriter writer;
  late _MockRule firstRule;
  late _MockRule secondRule;
  late SaveTransaction saveTransaction;

  setUpAll(() => registerFallbackValue(aTransaction()));

  setUp(() {
    writer = _MockWriter();
    firstRule = _MockRule();
    secondRule = _MockRule();
    saveTransaction = SaveTransaction(writer, [firstRule, secondRule]);
    when(() => firstRule.enforce(any())).thenAnswer((_) async {});
    when(() => secondRule.enforce(any())).thenAnswer((_) async {});
    when(() => writer.save(any())).thenAnswer((_) async => 7);
  });

  test('checks every rule, then saves and returns the id', () async {
    final id = await saveTransaction(aTransaction(note: 'Lunch'));

    expect(id, 7);
    verifyInOrder([
      () => firstRule.enforce(aTransaction(note: 'Lunch')),
      () => secondRule.enforce(aTransaction(note: 'Lunch')),
      () => writer.save(aTransaction(note: 'Lunch')),
    ]);
  });

  test('saves nothing when a rule fails', () async {
    when(() => secondRule.enforce(any()))
        .thenThrow(const ValidationException('no'));

    await expectLater(
      saveTransaction(aTransaction()),
      throwsA(isA<ValidationException>()),
    );

    verifyNever(() => writer.save(any()));
  });

  test('trims the note and drops it when blank', () async {
    await saveTransaction(aTransaction(note: '  Coffee  '));
    await saveTransaction(aTransaction(note: '   '));

    final saved = verify(() => writer.save(captureAny())).captured
        .cast<TransactionEntity>();
    expect(saved.map((t) => t.note), ['Coffee', null]);
  });
}
