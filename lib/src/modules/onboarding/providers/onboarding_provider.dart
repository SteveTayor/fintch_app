import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/route_config.dart";
import "../../authentication/sign_up/views/sign_up_screen.dart";
import "../models/onboarding_model.dart";

final onboardingProvider = StateNotifierProvider<OnboardingProvider, int>(
  (ref) => OnboardingProvider(0),
);

class OnboardingProvider extends StateNotifier<int> {
  OnboardingProvider(super._state) {
    pageController.addListener(_listenToPageEvents);
  }

  final pageController = PageController();

  void _listenToPageEvents() {
    state = pageController.page?.round() ?? 0;
  }

  List<OnboardingModel> get models => <OnboardingModel>[
        OnboardingModel(
          image: AppAssets.onboardingImg1,
          text: "#1 Financial Solution & inclusion for MSME",
          keywords: ["MSME"],
          aesthetic: AppAssets.onboardingLogo,
        ),
        OnboardingModel(
          image: AppAssets.onboarding2,
          text: "Connect To Your Digital Finance plug For Commerce",
          keywords: [""],
          aesthetic: AppAssets.onboardingLogo,
        ),
        // OnboardingModel(
        //   image: AppAssets.onboardingImg3,
        //   text: "Make the right money moves, Lend funds and earn returns.",
        //   keywords: ["earn", "returns"],
        //   aesthetic: AppAssets.onboardingImg3Aesthetics,
        // ),
      ];

  void onGetStarted() {
    navigator.pushReplacementNamed(SignUpScreen.routeName);
  }
}
