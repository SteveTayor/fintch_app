import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../src/app.dart";
import "../src/configs/firebase/firebase_options_staging.dart";
import "../src/services/storage/key_value_storage.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await KeyValueStorage.init();
  runApp(
    const ProviderScope(
      child: TradeLendaApp(),
    ),
  );
}
