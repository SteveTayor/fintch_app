import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import 'package:device_preview/device_preview.dart';
import "configs/route_config.dart";
import "configs/theme/theme_config.dart";
import "reuseable/components/inactivity_wrapper.dart";
import "reuseable/utils/set_preferred_orientations.dart";
import "services/firebase/firebase_notification_service.dart";
import "services/inactivity/inactivity_service.dart";

class TradeLendaApp extends ConsumerStatefulWidget {
  const TradeLendaApp({super.key});

  @override
  ConsumerState<TradeLendaApp> createState() => _TradeLendaAppState();
}

class _TradeLendaAppState extends ConsumerState<TradeLendaApp> {
  @override
  void initState() {
    super.initState();

    // 🔔 Initialize push notification logic
    Future.microtask(() async {
      final notificationService = ref.read(firebaseNotificationServiceProvider);
      await notificationService.initialize();
    });
  }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final routeConfig = RouteConfig();
    final themeConfig = ThemeConfig();

    setPreferredOrientation();

    // return InactivityWrapper(
    //   child: MaterialApp(
    //     title: "Trade Lenda Dev",
    //     theme: themeConfig.lightTheme,
    //     navigatorKey: navigatorKey,
    //     navigatorObservers: [BotToastNavigatorObserver()],
    //     builder: BotToastInit(),
    //     onGenerateRoute: routeConfig.onGenerateRoute,
    //     onUnknownRoute: routeConfig.onUnknownRoute,
    //     debugShowCheckedModeBanner: false,
    //   ),
    // );
    return InactivityWrapper(
      child: MaterialApp(
        title: "Trade Lenda Dev",
        theme: themeConfig.lightTheme,
        navigatorKey: navigatorKey,
        navigatorObservers: [BotToastNavigatorObserver()],
        builder:
            // (context, child) {
            //   child =
            BotToastInit(),
        //   (context, child);
        //   child = DevicePreview.appBuilder(context, child);
        //   return child;
        // },
        onGenerateRoute: routeConfig.onGenerateRoute,
        onUnknownRoute: routeConfig.onUnknownRoute,
        debugShowCheckedModeBanner: false,
        // locale: DevicePreview.locale(context),
      ),
    );
  }
}
