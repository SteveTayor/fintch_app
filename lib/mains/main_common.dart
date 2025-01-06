import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../firebase_options.dart";
import "../src/app.dart";
import "../src/configs/flavor_config.dart";

void mainCommon(FlavorConfig config) {
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ProviderScope(
      child: TradeLendaApp(config),
    ),
  );
}
