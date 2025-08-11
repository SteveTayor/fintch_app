import "package:bot_toast/bot_toast.dart";
import "package:connectivity_plus/connectivity_plus.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "configs/route_config.dart";
import "configs/theme/theme_config.dart";
import "connectivity_service.dart";
import "reuseable/components/no_internet_service.dart";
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
    final connectivity = ref.watch(connectivityStatusProvider);

    return MaterialApp(
      title: "Trade Lenda",
      theme: themeConfig.lightTheme,
      navigatorKey: navigatorKey,
      navigatorObservers: [BotToastNavigatorObserver()],
      onGenerateRoute: routeConfig.onGenerateRoute,
      onUnknownRoute: routeConfig.onUnknownRoute,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Stack(
          children: [
            BotToastInit()(context, child), // This wraps the whole app
            connectivity.when(
              data: (status) {
                final isOffline = status == ConnectivityResult.none;
                return isOffline
                    ? Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          color: Colors.red,
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.signal_wifi_off,
                                  color: Colors.white),
                              SizedBox(width: 8),
                              Text(
                                'No internet connection',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink();
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const NoInternetScreen(),
            ),
          ],
        );
      },
    );
  }
}
