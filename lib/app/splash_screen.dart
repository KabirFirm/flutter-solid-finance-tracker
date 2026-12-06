import 'package:flutter/material.dart';

/// Shows [SplashScreen] on the very first frame and runs [load] behind it,
/// then replaces it with the widget [load] returns.
///
/// Without this, `runApp` waits for the database and the first frame is
/// drawn only once everything is ready, so the user stares at the native
/// launch screen for the whole startup.
class AppLoader extends StatefulWidget {
  const AppLoader({super.key, required this.load});

  final Future<Widget> Function() load;

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> {
  late final Future<Widget> _app;
  bool _firstFrameDeferred = false;

  @override
  void initState() {
    super.initState();
    _app = widget.load();
    _app.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) => FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'app startup',
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Keep the native splash until its images are decoded, so the hand-over to
    // the Flutter splash does not flash an empty teal screen.
    if (_firstFrameDeferred) return;
    _firstFrameDeferred = true;
    final binding = WidgetsBinding.instance..deferFirstFrame();
    Future.wait([
      for (final image in [SplashScreen.logo, SplashScreen.name])
        precacheImage(image, context, onError: (_, _) {}),
    ]).whenComplete(binding.allowFirstFrame);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Widget>(
    future: _app,
    builder: (context, snapshot) =>
        snapshot.data ?? SplashScreen(failed: snapshot.hasError),
  );
}

/// The loading screen, laid out like the native launch screen (same colour,
/// logo and app-name images, same positions) so the hand-over is invisible;
/// it only adds a spinner under the logo.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, this.failed = false});

  static const appName = 'MyFinance';
  static const background = Color(0xFF00696E);
  static const logo = AssetImage('assets/splash/splash_logo.png');
  static const name = AssetImage('assets/splash/splash_name.png');

  /// Logo canvas size; Android 12+ draws its splash icon at 288 dp too.
  static const logoSize = 288.0;

  /// Android 12+ branding image size and its distance from the bottom.
  static const nameSize = Size(200, 80);
  static const nameBottom = 60.0;

  static const failureMessage =
      'Could not open your data.\nPlease close and reopen the app.';

  final bool failed;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: background,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Image(
              image: logo,
              width: logoSize,
              height: logoSize,
              gaplessPlayback: true,
              excludeFromSemantics: true,
            ),
            // Just below the wallet artwork.
            Transform.translate(
              offset: const Offset(0, 100),
              child: failed
                  ? const Text(
                      failureMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        decoration: TextDecoration.none,
                      ),
                    )
                  : const SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    ),
            ),
            Positioned(
              bottom: nameBottom,
              child: Image(
                image: name,
                width: nameSize.width,
                height: nameSize.height,
                gaplessPlayback: true,
                semanticLabel: appName,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
