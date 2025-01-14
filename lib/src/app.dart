import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "configs/flavor_config.dart";
import "configs/route_config.dart";
import "configs/theme/theme_config.dart";
import "reuseable/utils/set_preferred_orientations.dart";

class TradeLendaApp extends ConsumerStatefulWidget {
  const TradeLendaApp(this.config, {super.key});

  final FlavorConfig config; // will need to get rid of this

  @override
  ConsumerState<TradeLendaApp> createState() => _TradeLendaAppState();
}

class _TradeLendaAppState extends ConsumerState<TradeLendaApp> {
  @override
  Widget build(BuildContext context) {
    final routeConfig = RouteConfig();
    final themeConfig = ThemeConfig();

    setPreferredOrientation();

    return MaterialApp(
      title: widget.config.appTitle,
      theme: themeConfig.lightTheme,
      navigatorKey: navigatorKey,
      navigatorObservers: [BotToastNavigatorObserver()],
      builder: BotToastInit(),
      onGenerateRoute: routeConfig.onGenerateRoute,
      onUnknownRoute: routeConfig.onUnknownRoute,
      debugShowCheckedModeBanner: widget.config.showDebugBanner,
    );
  }
}
