import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Feature presentation code (cubits, states, pages, widgets) sees only the
/// domain: no Isar, no data layer, no DI container. Cubits receive use cases
/// and repository interfaces through their constructors.
void main() {
  final importPattern = RegExp(
    r'''^import\s+['"]([^'"]+)['"]''',
    multiLine: true,
  );
  const forbiddenPackages = ['isar_community', 'get_it'];

  final files = Directory('lib/features')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.contains('/presentation/'))
      .where((file) => file.path.endsWith('.dart'))
      .where((file) => !file.path.endsWith('.freezed.dart'))
      .toList();

  test('there are presentation files to check', () {
    expect(files, isNotEmpty);
  });

  for (final file in files) {
    test('${file.path} does not reach storage or the container', () {
      final imports = importPattern
          .allMatches(file.readAsStringSync())
          .map((m) => m.group(1)!);
      for (final import in imports) {
        for (final package in forbiddenPackages) {
          expect(
            import,
            isNot(startsWith('package:$package/')),
            reason: '${file.path} imports $import',
          );
        }
        expect(
          import,
          isNot(contains('/data/')),
          reason: '${file.path} imports $import',
        );
      }
    });
  }
}
