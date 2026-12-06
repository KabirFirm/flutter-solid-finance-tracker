/// Source of the current time.
///
/// Domain code depends on this instead of calling `DateTime.now()` so that
/// tests can control "today".
abstract interface class Clock {
  DateTime now();
}

class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}
