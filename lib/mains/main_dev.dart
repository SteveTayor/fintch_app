import "../src/configs/flavor_config.dart";
import "main_common.dart";

void main() {
  const config = FlavorConfig(
    appTitle: "Trade Lenda Dev",
    showDebugBanner: true,
  );

  mainCommon(config);
}
