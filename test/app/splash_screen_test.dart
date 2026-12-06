import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/app/splash_screen.dart';

void main() {
  testWidgets('shows the splash while loading, then the loaded app', (
    tester,
  ) async {
    final loaded = Completer<Widget>();
    await tester.pumpWidget(AppLoader(load: () => loaded.future));

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.image(SplashScreen.name), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    loaded.complete(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Text('home'),
      ),
    );
    await tester.pump();

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('reports a failed start instead of loading forever', (
    tester,
  ) async {
    final errors = <FlutterErrorDetails>[];
    final previous = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = previous);

    await tester.pumpWidget(
      AppLoader(load: () => Future.error(StateError('disk full'))),
    );
    await tester.pump();

    expect(find.text(SplashScreen.failureMessage), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(errors.single.exception, isA<StateError>());
  });

  testWidgets('loads only once across rebuilds', (tester) async {
    var calls = 0;
    Future<Widget> load() async {
      calls++;
      return const SizedBox();
    }

    await tester.pumpWidget(AppLoader(load: load));
    await tester.pumpWidget(AppLoader(load: load));
    await tester.pump();

    expect(calls, 1);
  });
}
