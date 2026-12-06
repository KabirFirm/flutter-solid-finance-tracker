import 'package:isar_community/isar.dart';

import '../domain/app_exception.dart';

const storageFailureMessage = 'Could not access local storage.';

StorageException _translate(IsarError error) =>
    StorageException(storageFailureMessage, error);

/// Runs [action] and turns Isar failures into a domain [StorageException],
/// so nothing above the data layer needs to know Isar exists.
Future<T> guardStorage<T>(Future<T> Function() action) async {
  try {
    return await action();
  } on IsarError catch (error) {
    throw _translate(error);
  }
}

/// Stream counterpart of [guardStorage]. Covers both failures: Isar
/// throwing while the query is built (for example on a closed database)
/// and errors emitted later by the stream.
Stream<T> guardStorageStream<T>(Stream<T> Function() open) {
  try {
    return open().handleError(
      (Object error) => throw _translate(error as IsarError),
      test: (error) => error is IsarError,
    );
  } on IsarError catch (error) {
    return Stream.error(_translate(error));
  }
}
