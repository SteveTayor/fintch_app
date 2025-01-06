import "package:firebase_core/firebase_core.dart";

class FlavorConfig {
  /// the title of the application when it is minimized
  final String appTitle;
  final bool showDebugBanner;
  final FirebaseOptions firebaseOptions;

  const FlavorConfig({
    required this.appTitle,
    required this.showDebugBanner,
    required this.firebaseOptions,
  });
}
