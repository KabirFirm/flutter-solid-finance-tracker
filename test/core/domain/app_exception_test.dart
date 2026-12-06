import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';

void main() {
  test('ValidationException joins messages and finds them by field', () {
    final exception = ValidationException(const [
      ValidationIssue(field: 'title', message: 'Enter a title.'),
      ValidationIssue(field: 'amount', message: 'Too small.'),
    ]);

    expect(exception.message, 'Enter a title.\nToo small.');
    expect(exception.messageFor('amount'), 'Too small.');
    expect(exception.messageFor('date'), isNull);
  });

  test('ValidationException.single wraps one issue', () {
    final exception = ValidationException.single(field: 'f', message: 'm');

    expect(exception.issues, [const ValidationIssue(field: 'f', message: 'm')]);
  });

  test('a validation exception needs at least one issue', () {
    expect(() => ValidationException(const []), throwsA(isA<AssertionError>()));
  });
}
