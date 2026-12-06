import 'package:isar_community/isar.dart';

import '../domain/app_exception.dart';

const _storageFailureMessage = 'Could not access local storage.';

/// Runs [action] and turns Isar failures into a domain [StorageException],
/// so nothing above the data layer needs to know Isar exists.
Future<T> guardStorage<T>(Future<T> Function() action) async {
  try {
    return await action();
  } on IsarError catch (error) {
    throw StorageException(_storageFailureMessage, error);
  }
}

extension StorageStreamGuard<T> on Stream<T> {
  /// Stream counterpart of [guardStorage].
  Stream<T> guardStorage() => handleError(
    (Object error) => throw StorageException(_storageFailureMessage, error),
    test: (error) => error is IsarError,
  );
}
