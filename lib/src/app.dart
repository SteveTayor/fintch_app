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
  bool _isOfflineSnackbarVisible = false;
  ConnectivityResult? _lastStatus;
  // void initState() {
  //   super.initState();

  //   Future.microtask(() async {
  //     final notificationService = ref.read(firebaseNotificationServiceProvider);
  //     await notificationService.initialize();
  //   });
  // }
  @override
  void initState() {
    super.initState();

    //   // 🔔 Initialize push notification logic
    WidgetsBinding.instance.addPostFrameCallback((_) async {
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

  void _showOfflineSnackbar(BuildContext context) {
    if (_isOfflineSnackbarVisible) return;

    _isOfflineSnackbarVisible = true;
    final messenger = ScaffoldMessenger.of(
      navigatorKey.currentContext!,
    );
    messenger
        .showSnackBar(
          SnackBar(
            content: Container(
              height: 35, // Good height for the snackbar
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.signal_wifi_off,
                    color: Colors.white,
                    size: 20,
                  ),
                  SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      "No internet connection",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            backgroundColor: Colors.red.shade600,
            duration: Duration(seconds: 4), // Auto-dismiss after 4 seconds
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height * 0.01,
              left: 16,
              right: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 6,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        )
        .closed
        .then((_) {
      _isOfflineSnackbarVisible = false;
    });
  }

  void _showOnlineSnackbar(BuildContext context) {
    final messenger = ScaffoldMessenger.of(
      navigatorKey.currentContext!,
    );

    messenger.showSnackBar(
      SnackBar(
        content: Container(
          height: 35,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.wifi,
                color: Colors.white,
                size: 20,
              ),
              SizedBox(width: 12),
              Flexible(
                child: Text(
                  "Connection restored",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.green.shade600,
        duration: Duration(seconds: 3), // Auto-dismiss after 3 seconds
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height * 0.01,
          left: 16,
          right: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 6,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final routeConfig = RouteConfig();
    final themeConfig = ThemeConfig();

    setPreferredOrientation();

    final connectivity = ref.watch(connectivityServiceProvider);

    return StreamBuilder<ConnectivityResult>(
      stream: connectivity.statusStream,
      builder: (context, snapshot) {
        final status = snapshot.data ?? ConnectivityResult.none;

        //react to status changes
        if (_lastStatus != null && _lastStatus != status) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (status == ConnectivityResult.none) {
              _showOfflineSnackbar(context);
            } else {
              _showOnlineSnackbar(context);
            }
          });
        }

        _lastStatus = status;
        return MaterialApp(
          title: "Trade Lenda",
          theme: themeConfig.lightTheme,
          navigatorKey: navigatorKey,
          navigatorObservers: [BotToastNavigatorObserver()],
          onGenerateRoute: routeConfig.onGenerateRoute,
          onUnknownRoute: routeConfig.onUnknownRoute,
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            return BotToastInit()(context, child);
          },
          // builder: (context, child) {
          //   return Stack(
          //     children: [
          //       BotToastInit()(context, child), // This wraps the whole app
          //       if (isOffline)
          //         Positioned(
          //           bottom: 0,
          //           left: 0,
          //           right: 0,
          //           child: Container(
          //             color: Colors.red,
          //             padding: const EdgeInsets.all(8.0),
          //             child: const Row(
          //               mainAxisAlignment: MainAxisAlignment.center,
          //               children: [
          //                 Icon(Icons.signal_wifi_off, color: Colors.white),
          //                 SizedBox(width: 8),
          //                 Text(
          //                   "No internet connection",
          //                   style: TextStyle(
          //                     color: Colors.white,
          //                     fontSize: 14,
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ),
          //     ],
          //   );
          // },
        );
      },
    );
  }
}
