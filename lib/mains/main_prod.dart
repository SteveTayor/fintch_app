import "dart:convert";

import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../src/app.dart";
import "../src/configs/firebase/firebase_options_prod.dart";
import "../src/services/firebase/local_notification/local_notifications_tray.dart";
import "../src/services/storage/key_value_storage.dart";
import 'package:device_preview/device_preview.dart';

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print("Handling background message: ${message.messageId}");
// }

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // initialize Firebase in background isolate
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // make sure flutter_local_notifications is setup in this isolate
  await initLocalNotifications();

  // Show a local notification for background message (OS may show backend notification,
  // but for data-only messages you need to show manually)
  final title =
      message.notification?.title ?? message.data['title'] ?? 'Notification';
  final body = message.notification?.body ?? message.data['body'] ?? '';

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
      ),
      iOS: DarwinNotificationDetails(),
    ),
    payload: jsonEncode(message.data),
  );

  print("Handling background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // WebViewPlatform.instance = SurfaceAndroidWebView();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await KeyValueStorage.init();

  runApp(
    const ProviderScope(
      child: TradeLendaApp(),
    ),
  );
}
