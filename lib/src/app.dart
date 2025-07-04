import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "configs/route_config.dart";
import "configs/theme/theme_config.dart";
import "reuseable/utils/set_preferred_orientations.dart";

class TradeLendaApp extends ConsumerStatefulWidget {
  const TradeLendaApp({super.key});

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
      title: "Trade Lenda Dev",
      theme: themeConfig.lightTheme,
      navigatorKey: navigatorKey,
      navigatorObservers: [BotToastNavigatorObserver()],
      builder: BotToastInit(),
      onGenerateRoute: routeConfig.onGenerateRoute,
      onUnknownRoute: routeConfig.onUnknownRoute,
      // ignore: avoid_redundant_argument_values
      debugShowCheckedModeBanner: false,
    );
  }
}
