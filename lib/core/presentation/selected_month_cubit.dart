import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/clock.dart';
import '../domain/year_month.dart';

/// The month the dashboard, transactions and budgets screens are showing.
///
/// It lives above the router so all three screens stay on the same month.
class SelectedMonthCubit extends Cubit<YearMonth> {
  SelectedMonthCubit(Clock clock) : super(YearMonth.fromDate(clock.now()));

  void next() => emit(state.next());

  void previous() => emit(state.previous());
}
