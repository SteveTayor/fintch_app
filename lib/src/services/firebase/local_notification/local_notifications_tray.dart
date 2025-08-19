import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// package-level or class-level
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // name
  description: 'Used for important notifications',
  importance: Importance.max,
);

Future<void> initLocalNotifications() async {
  const AndroidInitializationSettings androidInit =
      AndroidInitializationSettings(
          '@mipmap/ic_launcher'); // ensure this icon exists
  final DarwinInitializationSettings iosInit = DarwinInitializationSettings();

  final InitializationSettings initSettings =
      InitializationSettings(android: androidInit, iOS: iosInit);

  await flutterLocalNotificationsPlugin.initialize(initSettings,
      onDidReceiveNotificationResponse: (payload) {
    // optional: handle notification tap
  });

  // Create Android channel
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);
}
