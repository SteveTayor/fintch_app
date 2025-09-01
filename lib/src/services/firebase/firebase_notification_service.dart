import "dart:async";
import "dart:convert";

import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../configs/route_config.dart";
import "../../modules/invest/invest/provider/investment_provider.dart";
import "../../modules/invest/investment_screen/investment_screen.dart";
import "../../modules/loan/loan_detail/views/loan_detail_screen.dart";
import "../api/api_service.dart";
import "../firebase/firebase_service.dart";
import "local_notification/local_notifications_tray.dart";

final firebaseNotificationServiceProvider =
    Provider<FirebaseNotificationService>((ref) {
  final apiService = ref.read(apiServiceProvider);
  final firebaseService = FirebaseService.instance;
  return FirebaseNotificationService(apiService, firebaseService, ref);
});

class FirebaseNotificationService {
  final ApiService _apiService;
  final FirebaseService _firebaseService;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final Ref _ref;

  FirebaseNotificationService(
    this._apiService,
    this._firebaseService,
    this._ref,
  );

  Future<void> initialize() async {
    await initLocalNotifications();
    // Request permission
    // for iOS: allow foreground presentation
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Request permission (iOS)
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("User granted permission");
    } else {
      print("User declined or has not accepted permission");
    }
    final apnsToken = await _firebaseMessaging.getAPNSToken();
    if (apnsToken != null) {
      print("APNs token available: $apnsToken");

      final fcmToken = await _firebaseMessaging.getToken();
      if (fcmToken != null) {
        print("FCM Token: $fcmToken");
        await _apiService.saveFcmToken(fcmToken);
      }
    } else {
      print("APNs not set yet. Will wait for onTokenRefresh...");
    }

    // Get and store FCM token
    // String? token = await _firebaseMessaging.getToken();
    // print("FCM Token: $token");
    // if (token != null) {
    //   await _apiService.saveFcmToken(token);
    // }
    // if (token != null) {
    //   await _apiService
    //       .updateFcmToken(token); // Hypothetical; implement if needed
    // }
    // Handle token refresh

    _firebaseMessaging.onTokenRefresh.listen((token) async {
      print("FCM Token refreshed: $token");
      await _apiService.saveFcmToken(token);
    });

    // Handle messages
    // register handlers
    FirebaseMessaging.onMessage.listen((msg) {
      debugPrint(
        "onMessage: messageId=${msg.messageId} notification=${msg.notification} data=${msg.data}",
      );

      _showLocalNotification(
        msg,
      ); // will show a tray item while app is foregrounded
      handleMessage(msg); // then run your routing logic
    });

    FirebaseMessaging.onMessageOpenedApp.listen((msg) {
      debugPrint(
        "onMessageOpenedApp: messageId=${msg.messageId} data=${msg.data}",
      );

      handleMessage(msg);
    });
    // FirebaseMessaging.onMessage.listen(_handleMessage);
    // FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    unawaited(
      _firebaseMessaging.getInitialMessage().then((message) {
        if (message != null) handleMessage(message);
      }),
    );
  }

  Future<void> deleteFcmToken() async {
    String? token = await _firebaseMessaging.getToken();
    if (token != null) {
      await _apiService.deleteFcmToken(token);
      await _firebaseMessaging.deleteToken();
    }
  }

  void handleMessage(RemoteMessage message) {
    _showLocalNotification(message);
    final dynamic data = message.data;
    final String? type = data["type"] as String?;
    final String? id = data["id"] as String?;

    if (type == null || id == null) {
      print("Invalid notification payload: ${message.messageId}");
      return;
    }

    switch (type.toLowerCase()) {
      case "loan":
        _handleLoanNotification(id);
        break;
      case "investment":
        _handleInvestmentNotification(id);
        break;
      // case 'transfer':
      //   _handleTransferNotification(id);
      // break;
      default:
        print("Unknown notification type: $type");
    }
  }

  void _handleLoanNotification(String id) {
    navigator.pushNamed(
      LoanDetailScreen.routeName,
      arguments: {"id": id},
    );
  }

  void _handleInvestmentNotification(String id) {
    _ref.invalidate(investmentDetailsProvider(id));

    navigator.pushNamed(
      InvestmentDetailsScreen.routeName,
      arguments: {"id": id},
    );
  }

  // void _handleTransferNotification(String id) {
  //   _ref.read(transactionReceiptProvider.notifier).initializeDataFromId(id);

  //   navigator.pushNamed(
  //     TransactionDetailsScreen.routeName,
  //     arguments: TransactionReceiptState(transactionId: id),
  //   );
  // }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    debugPrint(
      "_showLocalNotification: ${message.messageId} data=${message.data} notification=${message.notification}",
    );

    final title =
        message.notification?.title ?? message.data["title"] ?? "Notification";
    final body = message.notification?.body ?? message.data["body"] ?? "";

    await flutterLocalNotificationsPlugin.show(
      message.hashCode,
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          importance: Importance.max,
          priority: Priority.high,
          icon: "@mipmap/ic_launcher", // ensure a white icon for Android O+
        ),
        iOS: DarwinNotificationDetails(),
      ),
      payload: jsonEncode(message.data),
    );
  }
}
