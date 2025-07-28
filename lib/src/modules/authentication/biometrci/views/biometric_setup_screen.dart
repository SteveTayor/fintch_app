import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../provider/biometric_provider.dart";

class BiometricSetupScreen extends ConsumerWidget {
  static const routeName = "/biometric-setup";

  const BiometricSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 60),
              AppSvgImage(
                AppAssets.fullLogo,
                width: 182,
                height: 50,
              ),
              const SizedBox(height: 60),
              FutureBuilder<String?>(
                future: SecureStorageHelper().getBiometricDisplayName(),
                builder: (context, snapshot) {
                  String displayName = "User";
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Text(
                      "Welcome...",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    );
                  } else if (snapshot.hasData && snapshot.data != null) {
                    displayName = snapshot.data!;
                  }
                  return Text(
                    "Welcome $displayName",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              const Text(
                "Set up biometric authentication for quick and secure access to your account and transactions.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              AppSvgImage(
                AppAssets.biometricIcon,
                width: 80,
                height: 80,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: AppElevatedButton(
                  onPressed: () async {
                    try {
                      final password =
                          await SecureStorageHelper().getBiometricPassword();
                      final pin =
                          await SecureStorageHelper().getTransactionPin();
                      if (password == null) {
                        showErrorText(
                          "Failed to retrieve stored password. Please try logging in again.",
                        );
                        return;
                      }
                      if (pin == null) {
                        showErrorText(
                          "Transaction PIN not set. Please set your PIN to enable biometrics.",
                        );

                        // unawaited(Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (ctx) => SetTransactionPinScreen(
                        //               isConfirmation: true,
                        //             ))));
                        await navigator.pushNamed(
                          SetTransactionPinScreen.routeName,
                          arguments: true,
                        );
                        return;
                      }
                      await ref
                          .read(biometricSetupProvider)
                          .onSetupBiometric(userPassword: password);
                    } catch (e) {
                      showErrorText("Error setting up biometrics: $e");
                    }
                  },
                  text: "Setup Biometric",
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () async {
                  await ref.read(biometricSetupProvider).onSkipBiometric();
                },
                child: const Text(
                  "Skip for now",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const Spacer(),
              const Text(
                "You can always enable this later in settings",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
