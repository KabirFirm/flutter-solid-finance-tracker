import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/app/theme.dart';
import 'package:personal_finance_management/core/presentation/category_style.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

/// Category icons must stay readable in both themes: WCAG asks for 3:1
/// between an icon and what is behind it. The dark theme failed this for
/// brown, purple and dark-blue categories before icons were lightened.
void main() {
  for (final theme in [AppTheme.light(), AppTheme.dark()]) {
    final brightness = theme.brightness;
    // Avatars sit on cards and list rows.
    final surfaces = {
      'surface': theme.colorScheme.surface,
      'card': theme.colorScheme.surfaceContainerLow,
    };

    for (final value in CategoryStyle.colors) {
      final color = Color(value);
      test(
        '${brightness.name}: 0x${value.toRadixString(16)} icons reach 3:1',
        () {
          for (final MapEntry(key: name, value: surface) in surfaces.entries) {
            final behind = Color.alphaBlend(
              CategoryStyle.backgroundFor(color),
              surface,
            );
            expect(
              _contrast(CategoryStyle.foregroundFor(color, brightness), behind),
              greaterThanOrEqualTo(3),
              reason: 'on $name',
            );
          }
        },
      );
    }
  }
}
