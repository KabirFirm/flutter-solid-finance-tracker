import 'dart:async';

/// Shared plumbing for the in-memory repositories: an id counter and a
/// change signal that reproduces Isar's `watch(fireImmediately: true)`.
class InMemoryStore<T> {
  final Map<int, T> items = {};
  final _changes = StreamController<void>.broadcast(sync: true);
  int _nextId = 1;

  int nextId() => _nextId++;

  /// Keeps generated ids above any id that was set explicitly.
  void reserveId(int id) {
    if (id >= _nextId) _nextId = id + 1;
  }

  void notify() => _changes.add(null);

  /// Emits `query()` on listen and after every [notify]. Subscribes to
  /// changes before the first emission so no change can slip in between.
  Stream<R> watch<R>(R Function() query) {
    StreamSubscription<void>? changes;
    // Closed implicitly: the stream ends when its listener cancels.
    // ignore: close_sinks
    late final StreamController<R> controller;
    controller = StreamController<R>(
      onListen: () {
        changes = _changes.stream.listen((_) => controller.add(query()));
        controller.add(query());
      },
      // Not returning the cancel future on purpose: it completes in the root
      // zone, which would stall `.first` inside widget tests' FakeAsync zone.
      onCancel: () {
        changes?.cancel();
      },
    );
    return controller.stream;
  }
}
