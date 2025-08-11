import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/route_config.dart";
import "../../../reuseable/providers/global_provider.dart";
import "../../../reuseable/utils/wait.dart";
import "../../../services/storage/secure_storage_helper.dart";
import "../../onboarding/views/onboarding_screen.dart";

final splashProvider = Provider((ref) => SplashProvider(ref));

class SplashProvider {
  final Ref _ref;
  SplashProvider(this._ref);

  Future<void> goToNextPage() async {
    unawaited(wait(100, _ref.read(globalProvider.notifier).getBanks));
    await wait(2500);
    unawaited(navigator.pushReplacementNamed(OnboardingScreen.routeName));
  }
}
