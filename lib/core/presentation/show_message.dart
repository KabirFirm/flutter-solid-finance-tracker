import 'package:flutter/material.dart';

extension ShowMessage on ScaffoldMessengerState {
  /// Shows [text] at once, replacing any message still on screen, so the
  /// result of the latest action is never queued behind an older one.
  void showMessage(String text) => this
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
