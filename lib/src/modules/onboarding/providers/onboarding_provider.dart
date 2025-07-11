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
          text: "Financial Solution & inclusion for your MSME is here!",
          keywords: ["MSME"],
          aesthetic: AppAssets.onboardingLogo,
        ),
        OnboardingModel(
          image: AppAssets.onboardingImg2,
          text: "Face the future confidently, Protect all that matters!",
          keywords: ["Protect"],
          aesthetic: AppAssets.onboardingLogo,
        ),
        OnboardingModel(
          image: AppAssets.onboardingImg3,
          text: "Make the right money moves, Lend funds and earn returns.",
          keywords: ["earn", "returns"],
          aesthetic: AppAssets.onboardingImg3Aesthetics,
        ),
      ];

  void onGetStarted() {
    navigator.pushReplacementNamed(SignUpScreen.routeName);
  }
}
