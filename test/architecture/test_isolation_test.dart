import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Dependency Inversion, checked from the test side: domain, cubit and SOLID
/// tests run on in-memory fakes and doubles only. If a use case or cubit
/// ever needed Isar to be tested, its test would have to import it here and
/// this check would fail.
void main() {
  const isarImports = ['isar_community', 'isar_test_database.dart', '/data/'];

  bool isolatedFolder(String path) =>
      path.contains('/domain/') ||
      path.contains('/presentation/') ||
      path.startsWith('test/core/') ||
      path.startsWith('test/solid/');

  final files = Directory('test')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('_test.dart'))
      .where((f) => isolatedFolder(f.path))
      .toList();

  test('there are isolated test files to check', () {
    expect(files.length, greaterThan(10));
  });

  for (final file in files) {
    test('${file.path} runs without Isar or the data layer', () {
      final imports = RegExp(
        r'''^import\s+['"]([^'"]+)['"]''',
        multiLine: true,
      ).allMatches(file.readAsStringSync()).map((m) => m.group(1)!);
      for (final import in imports) {
        for (final forbidden in isarImports) {
          expect(
            import,
            isNot(contains(forbidden)),
            reason: '${file.path} imports $import',
          );
        }
      }
    });
  }
}
