import '../domain/app_exception.dart';

/// The text to show the user for a failure.
String errorMessageOf(Object error) => switch (error) {
  AppException(:final message) => message,
  _ => 'Something went wrong. Please try again.',
};
