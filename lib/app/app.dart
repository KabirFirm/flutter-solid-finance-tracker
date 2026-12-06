import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/domain/clock.dart';
import '../core/presentation/money_formatter.dart';
import '../core/presentation/selected_month_cubit.dart';
import 'splash_screen.dart';
import 'theme.dart';

class FinanceApp extends StatelessWidget {
  const FinanceApp({
    super.key,
    required this.router,
    required this.clock,
    required this.moneyFormatter,
  });

  final GoRouter router;
  final Clock clock;
  final MoneyFormatter moneyFormatter;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: moneyFormatter,
      child: BlocProvider(
        create: (_) => SelectedMonthCubit(clock),
        child: MaterialApp.router(
          title: SplashScreen.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          routerConfig: router,
        ),
      ),
    );
  }
}
