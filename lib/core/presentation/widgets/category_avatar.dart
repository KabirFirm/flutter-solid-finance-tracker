import 'package:flutter/material.dart';

import '../category_style.dart';

class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({
    super.key,
    required this.iconKey,
    required this.colorValue,
    this.radius = 20,
  });

  final String iconKey;
  final int colorValue;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final color = Color(colorValue);
    return CircleAvatar(
      radius: radius,
      backgroundColor: color.withValues(alpha: 0.15),
      child: Icon(CategoryStyle.iconFor(iconKey), color: color, size: radius),
    );
  }
}
