import "dart:async";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../../../../reuseable/utils/wait.dart";
import "../../providers/biometric_login_provider.dart";
import "../login_screen.dart";

class BiometricLoginScreen extends ConsumerStatefulWidget {
  static const String routeName = "/biometric-login";

  const BiometricLoginScreen({super.key});

  @override
  ConsumerState<BiometricLoginScreen> createState() =>
      _BiometricLoginScreenState();
}

class _BiometricLoginScreenState extends ConsumerState<BiometricLoginScreen> {
  @override
  void initState() {
    super.initState();

    // Trigger biometric automatically when the screen loads
    Future.microtask(() {
      unawaited(wait(100, ref.read(globalProvider.notifier).getBanks));

      ref.read(biometricLoginProvider).onBiometricLogin();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(biometricLoginProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 60),
                AppSvgImage(
                  AppAssets.fullLogo,
                  width: 182,
                  height: 50,
                ),
                const SizedBox(height: 80),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.grey[200]!,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    CupertinoIcons.person_fill,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                ),
                const SizedBox(height: 24),
                FutureBuilder<String>(
                  future: provider.getUserDisplayName(),
                  builder: (context, snapshot) {
                    final name = snapshot.data ?? "";
                    return Text(
                      'Welcome ${name.isNotEmpty ? name : "!"}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 60),
                InkWell(
                  onTap: () =>
                      ref.read(biometricLoginProvider).onBiometricLogin(),
                  child: AppSvgImage(
                    AppAssets.biometricIcon,
                    width: 80,
                    height: 80,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Click to log in with Fingerprint",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: AppElevatedButton(
                    onPressed: () =>
                        ref.read(biometricLoginProvider).onBiometricLogin(),
                    text: "Verify Fingerprint",
                  ),
                ),
                const SizedBox(height: 50),
                // const Spacer(),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: TextButton(
                    onPressed: () =>
                        navigator.pushReplacementNamed(LoginScreen.routeName),
                    child: const Text(
                      "Login with Password",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
