import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/app/theme.dart';
import 'package:personal_finance_management/core/presentation/money_formatter.dart';
import 'package:personal_finance_management/core/presentation/selected_month_cubit.dart';

import 'fixed_clock.dart';

/// Pumps one page with what every page expects above it: the money
/// formatter, the selected month (March 2026) and the app theme.
Future<void> pumpPage(
  WidgetTester tester,
  Widget page, {
  required List<BlocProvider> providers,
}) => tester.pumpWidget(
  RepositoryProvider.value(
    value: MoneyFormatter('en_US'),
    child: MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SelectedMonthCubit(FixedClock(DateTime(2026, 3, 15))),
        ),
        ...providers,
      ],
      child: MaterialApp(theme: AppTheme.light(), home: page),
    ),
  ),
);
