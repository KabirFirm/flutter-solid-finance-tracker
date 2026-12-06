import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/year_month.dart';
import '../selected_month_cubit.dart';

/// Previous / next month control, shown under each app bar that is month-based.
class MonthSwitcher extends StatelessWidget implements PreferredSizeWidget {
  const MonthSwitcher({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    final month = context.watch<SelectedMonthCubit>().state;
    final cubit = context.read<SelectedMonthCubit>();
    return SizedBox(
      height: preferredSize.height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: 'Previous month',
            icon: const Icon(Icons.chevron_left),
            onPressed: cubit.previous,
          ),
          SizedBox(
            width: 160,
            child: Text(
              _label(month),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            tooltip: 'Next month',
            icon: const Icon(Icons.chevron_right),
            onPressed: cubit.next,
          ),
        ],
      ),
    );
  }

  static String _label(YearMonth month) =>
      DateFormat.yMMMM().format(month.start);
}
