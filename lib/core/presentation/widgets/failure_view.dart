import 'package:flutter/material.dart';

import 'empty_state.dart';

class FailureView extends StatelessWidget {
  const FailureView(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: Icons.error_outline,
    title: 'Something went wrong',
    message: message,
  );
}
