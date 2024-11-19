import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../src/app.dart";
import "../src/configs/flavor_config.dart";

void mainCommon(FlavorConfig config) => runApp(
      ProviderScope(
        child: TradeLendaApp(config),
      ),
    );
