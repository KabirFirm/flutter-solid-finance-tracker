import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/combine_latest.dart';

void main() {
  test('emits once both streams have a value, then on every change', () async {
    final letters = StreamController<String>();
    final numbers = StreamController<int>();
    final combined = combineLatest2(
      letters.stream,
      numbers.stream,
      (letter, number) => '$letter$number',
    );

    final expectation = expectLater(
      combined,
      emitsInOrder(['a1', 'b1', 'b2', emitsDone]),
    );
    letters.add('a');
    numbers.add(1);
    letters.add('b');
    numbers.add(2);
    await letters.close();
    await numbers.close();

    await expectation;
  });

  test('forwards errors from the combiner', () async {
    final combined = combineLatest2<int, int, int>(
      Stream.value(1),
      Stream.value(0),
      (a, b) => throw StateError('boom'),
    );

    await expectLater(combined, emitsError(isA<StateError>()));
  });

  test('combineLatest3 combines three streams', () async {
    final combined = combineLatest3(
      Stream.value(1),
      Stream.value(2),
      Stream.value(3),
      (a, b, c) => a + b + c,
    );

    expect(await combined.first, 6);
  });

  test('cancelling cancels the source subscriptions', () async {
    var cancelled = 0;
    StreamController<int> source() =>
        StreamController<int>(onCancel: () => cancelled++);
    final first = source();
    final second = source();
    addTearDown(first.close);
    addTearDown(second.close);

    final subscription = combineLatest2(
      first.stream,
      second.stream,
      (a, b) => a + b,
    ).listen((_) {});
    await subscription.cancel();

    expect(cancelled, 2);
  });
}
