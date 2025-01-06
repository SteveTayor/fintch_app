import "../firebase_options.dart";
import "../src/configs/flavor_config.dart";
import "main_common.dart";

void main() {
  final config = FlavorConfig(
    appTitle: "Trade Lenda Staging",
    showDebugBanner: true,
    firebaseOptions: DefaultFirebaseOptions.currentPlatform,
  );

  mainCommon(config);
}
