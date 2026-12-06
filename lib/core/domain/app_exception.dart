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

/// One broken rule, tied to the input field it concerns.
final class ValidationIssue {
  const ValidationIssue({required this.field, required this.message});

  /// A field name the caller understands, e.g. `title` or `amount`.
  final String field;

  /// Safe to show to the user.
  final String message;

  @override
  bool operator ==(Object other) =>
      other is ValidationIssue &&
      other.field == field &&
      other.message == message;

  @override
  int get hashCode => Object.hash(field, message);

  @override
  String toString() => 'ValidationIssue($field: $message)';
}

/// Input broke one or more business rules. Every issue is reported at once.
final class ValidationException extends AppException {
  ValidationException(this.issues)
    : assert(issues.isNotEmpty, 'a validation failure needs an issue'),
      super(issues.map((issue) => issue.message).join('\n'));

  ValidationException.single({required String field, required String message})
    : this([ValidationIssue(field: field, message: message)]);

  final List<ValidationIssue> issues;

  /// The first message for [field], or null when that field is valid.
  String? messageFor(String field) {
    for (final issue in issues) {
      if (issue.field == field) return issue.message;
    }
    return null;
  }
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
