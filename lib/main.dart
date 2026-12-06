import 'package:flutter/widgets.dart';

import 'app/bootstrap.dart';
import 'app/splash_screen.dart';

/// Draws the splash screen at once; [bootstrap] opens the database behind it.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AppLoader(load: bootstrap));
}
