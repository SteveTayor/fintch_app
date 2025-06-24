import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_asset_image.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../providers/splash_provider.dart";

class SplashScreen extends ConsumerStatefulWidget {
  static const routeName = "/";
  // static const routeName = "/splash";
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(splashProvider).goToNextPage();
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
