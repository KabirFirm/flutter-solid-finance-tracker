/// Every failure the app expects and knows how to explain to the user.
///
/// The hierarchy is sealed on purpose: callers `switch` over it and the
/// compiler tells them when a new kind of failure is added.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Input broke a business rule. [message] is safe to show to the user.
final class ValidationException extends AppException {
  const ValidationException(super.message);
}

/// Something that should exist could not be found.
final class NotFoundException extends AppException {
  const NotFoundException(super.message);
}

/// The local database failed.
final class StorageException extends AppException {
  const StorageException(super.message, [this.cause]);

  final Object? cause;
}
