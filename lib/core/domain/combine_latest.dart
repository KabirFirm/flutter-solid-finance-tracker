import 'dart:async';

/// Combines the latest values of [first] and [second].
///
/// Emits once both streams have produced a value, then again whenever
/// either of them does. Closes when both streams are done. Errors from
/// either stream, or from [combiner], are forwarded.
Stream<R> combineLatest2<A, B, R>(
  Stream<A> first,
  Stream<B> second,
  R Function(A a, B b) combiner,
) {
  late final StreamController<R> controller;
  StreamSubscription<A>? firstSubscription;
  StreamSubscription<B>? secondSubscription;
  late A latestFirst;
  late B latestSecond;
  var hasFirst = false;
  var hasSecond = false;
  var completed = 0;

  void emit() {
    if (!hasFirst || !hasSecond) return;
    try {
      controller.add(combiner(latestFirst, latestSecond));
    } catch (error, stackTrace) {
      controller.addError(error, stackTrace);
    }
  }

  void onDone() {
    completed++;
    if (completed == 2) controller.close();
  }

  controller = StreamController<R>(
    onListen: () {
      firstSubscription = first.listen(
        (value) {
          latestFirst = value;
          hasFirst = true;
          emit();
        },
        onError: controller.addError,
        onDone: onDone,
      );
      secondSubscription = second.listen(
        (value) {
          latestSecond = value;
          hasSecond = true;
          emit();
        },
        onError: controller.addError,
        onDone: onDone,
      );
    },
    onPause: () {
      firstSubscription?.pause();
      secondSubscription?.pause();
    },
    onResume: () {
      firstSubscription?.resume();
      secondSubscription?.resume();
    },
    onCancel: () => Future.wait([
      if (firstSubscription != null) firstSubscription!.cancel(),
      if (secondSubscription != null) secondSubscription!.cancel(),
    ]),
  );
  return controller.stream;
}

/// Three-stream version of [combineLatest2].
Stream<R> combineLatest3<A, B, C, R>(
  Stream<A> first,
  Stream<B> second,
  Stream<C> third,
  R Function(A a, B b, C c) combiner,
) {
  final firstTwo = combineLatest2(first, second, (a, b) => (a, b));
  return combineLatest2(
    firstTwo,
    third,
    (pair, c) => combiner(pair.$1, pair.$2, c),
  );
}
