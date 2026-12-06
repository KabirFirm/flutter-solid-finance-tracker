import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Domain code must stay plain Dart: no Flutter, no database, no DI
/// container. This test reads the import lines to enforce that.
void main() {
  const allowedPackages = [
    'freezed_annotation',
    'meta',
    'personal_finance_management',
  ];
  final importPattern = RegExp(
    r'''^import\s+['"]([^'"]+)['"]''',
    multiLine: true,
  );

  final domainFiles = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where(
        (file) => file.path.contains(
          '${Platform.pathSeparator}domain${Platform.pathSeparator}',
        ),
      )
      .where((file) => file.path.endsWith('.dart'))
      .toList();

  test(
    'there are domain files to check',
    () => expect(domainFiles, isNotEmpty),
  );

  for (final file in domainFiles) {
    test(
      '${file.path} only imports dart:, pure packages and other domain code',
      () {
        final imports = importPattern
            .allMatches(file.readAsStringSync())
            .map((m) => m.group(1)!);
        for (final import in imports) {
          if (import.startsWith('dart:')) continue;
          if (import.startsWith('package:')) {
            final package = import
                .substring('package:'.length)
                .split('/')
                .first;
            expect(
              allowedPackages,
              contains(package),
              reason: '${file.path} imports $import',
            );
            if (package == 'personal_finance_management') {
              expect(
                import,
                contains('/domain/'),
                reason: '${file.path} imports $import',
              );
            }
          } else {
            // Relative import: must stay inside a domain folder.
            final target = File('${file.parent.path}/$import').absolute.uri
                .normalizePath()
                .path;
            expect(
              target,
              contains('/domain/'),
              reason: '${file.path} imports $import',
            );
          }
        }
      },
    );
  }
}
