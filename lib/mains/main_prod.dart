import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../src/app.dart";
import "../src/configs/firebase/firebase_options_prod.dart";
import "../src/services/storage/key_value_storage.dart";
import 'package:device_preview/device_preview.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Handling background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await KeyValueStorage.init();

  runApp(
   DevicePreview(
      enabled: !kReleaseMode, // Enable only in debug mode
      builder: (context) => const ProviderScope(
        child: TradeLendaApp(),
      ),
    ),
  );
}
