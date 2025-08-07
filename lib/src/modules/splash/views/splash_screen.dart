import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/app_svg_image.dart";
import "../../../services/storage/secure_storage_helper.dart";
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
    SecureStorageHelper.instance.clearAllOnVersionChange();
    ref.read(splashProvider).goToNextPage();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: AppSvgImage(
          AppAssets.whiteTradelendaFullLogo,
          width: 150,
          height: 50,
        ),
      ),
    );
  }
}
