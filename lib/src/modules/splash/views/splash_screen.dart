import "dart:async";

import "package:flutter/material.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/route_config.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_asset_image.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/utils/wait.dart";
import "../../onboarding/views/onboarding_screen.dart";

class SplashScreen extends StatefulWidget {
  static const routeName = "/";
  // static const routeName = "/splash";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goToNextPage();
  }

  Future<void> _goToNextPage() async {
    await wait(2500);
    unawaited(navigator.pushNamed(OnboardingScreen.routeName));
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: AppAssetImage(AppAssets.logoPng),
      ),
    );
  }
}
