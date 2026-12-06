import 'package:personal_finance_management/core/domain/clock.dart';

class FixedClock implements Clock {
  FixedClock(this.value);

  final DateTime value;

  @override
  DateTime now() => value;
}
