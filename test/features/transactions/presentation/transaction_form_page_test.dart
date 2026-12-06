import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_state.dart';
import 'package:personal_finance_management/features/transactions/presentation/pages/transaction_form_page.dart';

import '../../../helpers/test_data.dart';

class _MockFormCubit extends MockCubit<TransactionFormState>
    implements TransactionFormCubit {}

void main() {
  late _MockFormCubit cubit;
  final today = DateTime(2026, 3, 15);

  setUp(() => cubit = _MockFormCubit());

  Future<void> pumpPage(WidgetTester tester, TransactionFormState state) {
    when(() => cubit.state).thenReturn(state);
    return tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TransactionFormCubit>.value(
          value: cubit,
          child: const TransactionFormPage(),
        ),
      ),
    );
  }

  testWidgets('shows validation messages from the state', (tester) async {
    await pumpPage(
      tester,
      TransactionFormState(
        status: TransactionFormStatus.editing,
        date: today,
        latestAllowedDate: today,
        amountError: 'Enter an amount such as 12.50',
        errorMessage: 'Choose a category.',
      ),
    );

    expect(find.text('Enter an amount such as 12.50'), findsOneWidget);
    expect(find.text('Choose a category.'), findsOneWidget);
  });

  testWidgets('forwards input and Save to the cubit', (tester) async {
    when(() => cubit.submit()).thenAnswer((_) async {});
    await pumpPage(
      tester,
      TransactionFormState(
        status: TransactionFormStatus.editing,
        date: today,
        latestAllowedDate: today,
        categories: [aCategory(id: 1, name: 'Groceries')],
      ),
    );

    await tester.enterText(find.byKey(const Key('amountField')), '9.99');
    await tester.tap(find.text('Groceries'));
    await tester.tap(find.text('Save'));

    verify(() => cubit.amountChanged('9.99')).called(1);
    verify(() => cubit.categoryChanged(1)).called(1);
    verify(() => cubit.submit()).called(1);
  });

  testWidgets('disables Save while saving', (tester) async {
    await pumpPage(
      tester,
      TransactionFormState(
        status: TransactionFormStatus.saving,
        date: today,
        latestAllowedDate: today,
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });
}
